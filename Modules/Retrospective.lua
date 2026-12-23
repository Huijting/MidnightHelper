--[[
	Midnight Helper — death recap (retrospective, beginner half of Spec 12).
	When you die inside an instance, turn "what just hit me" into one gentle lesson
	("you took heavy damage from X — next time interrupt or step out") instead of a
	silent respawn.

	How it reads the cause (Spec 12 plan B): 12.x's C_DeathInfo does NOT expose the
	death cause (only corpse/graveyard/resurrect — confirmed via /mh death), so we keep
	a TINY ring buffer of the last few damage events that hit YOU. Per Spec 11 the heavy
	COMBAT_LOG_EVENT_UNFILTERED is registered ONLY in dungeons (party, incl. M+) and raids
	(off in the open world / cities) and only records damage where destGUID == the player.
	Restricted content — ritual sites (scenario) and delves — FORBIDS registering CLEU
	(ADDON_ACTION_FORBIDDEN) and hides the log fields as SECRET, so we stay out there and
	leave those deaths to Blizzard's own Death Recap. See inTrackedInstance().

	Toggle with ns.db.deathRecap (default on). /mh death is the API/buffer probe.
]]

local _, ns = ...

local COOLDOWN = 12 -- seconds between auto-lessons, so a wipe doesn't spam
local RING = 8
local lastShown = 0
local dmgRing = {}
local playerGUID

local DMG_SUB = {
	SWING_DAMAGE = true,
	SPELL_DAMAGE = true,
	SPELL_PERIODIC_DAMAGE = true,
	RANGE_DAMAGE = true,
	ENVIRONMENTAL_DAMAGE = true,
}

local function isSecret(v)
	return issecretvalue and issecretvalue(v) == true
end

--- Should the combat log be registered at all?
---
--- Back to one consumer as of 6 Aug: interrupt attribution was removed, because
--- the registration below is refused to every addon on Midnight and the feature
--- could therefore never produce a line. `IsInterruptAnnounceEnabled` now returns
--- false and the call is left standing only so this reads as what it is — a
--- deliberate removal rather than a forgotten branch.
local function autoEnabled()
	if ns.IsInterruptAnnounceEnabled and ns.IsInterruptAnnounceEnabled() then
		return true
	end
	return not (ns.db and ns.db.deathRecap == false)
end

-- Death recap only where COMBAT_LOG_EVENT_UNFILTERED may actually be registered — a
-- WHITELIST of combat-log-friendly difficulties (regular/heroic/mythic/keystone dungeons,
-- timewalking, and raids: where meters work). Restricted content — delves (208), follower
-- dungeons, ritual scenarios — is NOT in the list, so we never hit the ADDON_ACTION_FORBIDDEN
-- that RegisterEvent throws there (which "party"/"raid" kind-matching kept missing: rituals
-- AND follower dungeons both slipped through). Fail-CLOSED: an unknown/new difficulty is just
-- not tracked (no recap, never a crash). The runtime kill-switch below is the backstop.
local SAFE_DIFFICULTY = {
	[1] = true,  -- Dungeon Normal
	[2] = true,  -- Dungeon Heroic
	[8] = true,  -- Mythic Keystone (M+)
	[23] = true, -- Mythic 0
	[24] = true, -- Timewalking dungeon
	[14] = true, -- Raid Normal
	[15] = true, -- Raid Heroic
	[16] = true, -- Raid Mythic
	[17] = true, -- Raid LFR
}
-- ⛔ UPDATE 2026-08-05: THE WHITELIST IS A FICTION. Nobody may register CLEU.
--
-- Rob ran Windrunner Spire, difficulty 1 — Dungeon Normal, the most whitelisted
-- content there is — and got ADDON_ACTION_FORBIDDEN again. Every attempt this file
-- has ever recorded is a refusal: Timewalking three times, and now a normal
-- dungeon. There is not one measurement of a successful registration.
--
-- The premise underneath all of it was wrong, and it is written a few lines below
-- in my own words: "DBM registers COMBAT_LOG_EVENT_UNFILTERED (DBM-Core.lua:2499)
-- and was announcing bosses in that very dungeon, so the combat log is plainly
-- usable". DBM does not. `DBM-Core.lua:1680`:
--
--     --Events that must be blocked from registering on Midnight+
--     --Because they check UnitHealth, UnitPower, UnitAura, UnitGUID, or CLEU
--     local restrictedEvents = { COMBAT_LOG_EVENT_UNFILTERED = true, ... }
--
-- and at 2532 it registers them only `if not DBM:IsPostMidnight()`. DBM announces
-- bosses WITHOUT the combat log. I inferred its success from the feature working
-- and never read the code.
--
-- Consequences, both bigger than the retry logic they sit in:
--   • the damage ring that gives this file a death CAUSE can never fill, so the
--     recap has been falling back to "unknown" since 12.0 — a shipped feature that
--     silently cannot do the thing it is named for;
--   • Modules/InterruptScore.lua's `/mh kicks who` cannot work anywhere.
-- Blizzard's own Death Recap still works and we already open it in restricted
-- content; that is the route, not this one.
--
-- Do not "fix" the whitelist. There is nothing to whitelist.
--
-- ⚠️ EARLIER (2026-08-03), kept because it shows how the wrong premise survived:
-- difficulty 24 is not a fluke. Three refusals now, three
-- different Timewalking dungeons, three different days — Dire Maul and Zul'Farrak
-- on 25 July, The Shattered Halls tonight, all ADDON_ACTION_FORBIDDEN. The
-- reasoning below about a transient mid-loading-screen refusal is refuted for
-- Timewalking specifically; the retry logic is still right for everything else.
--
-- DBM's success in the same content remains unexplained and is now the sharper
-- question. Note that 24 also reports hasSecretRestrictions = true, which the
-- whitelisted difficulties that DO work do not.
--
-- Consequence worth knowing before promising anything: interrupt credit
-- (Modules/InterruptScore.lua) cannot work in Timewalking.
--
-- Difficulties that refused us THIS SESSION. Deliberately not saved.
--
-- It used to be persisted, and that made things worse: one transient refusal in a
-- Timewalking dungeon disabled the death recap there forever. Proof it was transient --
-- DBM registers COMBAT_LOG_EVENT_UNFILTERED (DBM-Core.lua:2499) and was announcing bosses
-- in that very dungeon, so the combat log is plainly usable at difficulty 24. Persisting a
-- one-off failure turned "we were refused once, probably mid-loading-screen" into "this
-- content is banned", and the symptom was silence: no error, no recap, nothing to notice.
-- The attempt cap below is what stops spam; this only avoids retrying within a session.
local blockedDiff = {}

-- ...and the same knowledge kept ACROSS sessions, scoped to the client build.
--
-- Session-only was the right call in July on the evidence then: one refusal looked
-- transient, DBM registers CLEU at difficulty 24, so banning the content forever was
-- wrong. Rob's BugGrabber has since counted EIGHTEEN SESSIONS of the identical refusal
-- in Timewalking. That is not transient. DBM can register there and MH cannot, and the
-- error says why: "while execution tainted by MidnightHelper". So the refusal is a
-- property of us, not a fluke, and re-testing it every single session buys nothing but
-- one more error in the player's log.
--
-- Keyed on the interface build so it is remembered but never permanent: a patch clears
-- the memory and we measure again. That answers the objection that sank the first
-- attempt — "banned forever" — while ending the per-session spam.
local function PersistedBlocked()
	if not ns.db then
		return nil
	end
	local build = (GetBuildInfo and select(4, GetBuildInfo())) or 0
	local t = ns.db.cleuBlockedDiff
	if type(t) ~= "table" or t.build ~= build then
		t = { build = build, diffs = {} }
		ns.db.cleuBlockedDiff = t
	end
	t.diffs = t.diffs or {}
	return t
end

local function IsPersistedBlocked(diffID)
	local t = PersistedBlocked()
	return (t and diffID and t.diffs[diffID]) and true or false
end

local function RememberBlocked(diffID)
	local t = PersistedBlocked()
	if t and diffID then
		t.diffs[diffID] = true
	end
end

--- 🔴 STOP TRYING ONCE THIS BUILD HAS PROVEN CLOSED. Rob, 29 aug 2026, option B.
---
--- Remembering refusals per difficulty ended the per-session spam for a difficulty we had
--- already met, and it still costs one visible ADDON_ACTION_FORBIDDEN for every NEW one —
--- Timewalking was the twenty-third session, on a difficulty this table had not seen.
---
--- The measurement that settles it is in his SavedVariables: `cleuBlockedDiff` holds a
--- refusal for build 120100 and `cleuAllowed` is **empty**. Registration has not succeeded
--- once on this build, in any instance, at any difficulty. That matches what was measured on
--- 5 aug — the combat log is closed to every addon on Midnight, DBM included.
---
--- So the question stops being "which difficulties refuse us" and becomes "does this build
--- allow it at all". One refusal with zero successes answers it, and every further attempt
--- buys nothing but another error in the player's log.
---
--- ⚠️ NOT PERMANENT, and that is the whole point. Both tables are keyed on the interface
--- build, so a patch wipes them and we measure again from scratch. And the very first
--- refusal on a new build still costs one attempt — without it we could never discover that
--- a patch reopened the door.
local function PersistedAllowed()
	if not ns.db then
		return nil
	end
	local build = (GetBuildInfo and select(4, GetBuildInfo())) or 0
	local t = ns.db.cleuAllowed
	-- ⚠️ Rebuilt when the build differs: a success recorded on 12.0.7 says nothing about
	-- 12.1, and carrying it over would keep us trying forever on the strength of old news.
	if type(t) ~= "table" or t.build ~= build then
		t = { build = build, diffs = {} }
		ns.db.cleuAllowed = t
	end
	t.diffs = t.diffs or {}
	return t
end

--- @return boolean true when this build has refused us and never once allowed us
local function CLEUProvenClosedThisBuild()
	local blocked = PersistedBlocked()
	local allowed = PersistedAllowed()
	if not (blocked and allowed) then
		return false
	end
	return next(blocked.diffs) ~= nil and next(allowed.diffs) == nil
end

local function inTrackedInstance()
	if not (IsInInstance and GetInstanceInfo) then
		return false
	end
	if not IsInInstance() then
		return false
	end
	-- Ask the group system directly BEFORE trusting the difficulty. On a /reload inside an
	-- instance GetInstanceInfo() briefly reports stale info, so difficulty 205 can read as a
	-- plain dungeon for a moment; this API describes the LFG session and is right immediately.
	if C_LFGInfo and C_LFGInfo.IsInLFGFollowerDungeon then
		local ok, isFollower = pcall(C_LFGInfo.IsInLFGFollowerDungeon)
		if ok and isFollower then
			return false
		end
	end
	local diffID = select(3, GetInstanceInfo())
	if diffID and (blockedDiff[diffID] or IsPersistedBlocked(diffID)) then
		return false
	end
	if not (diffID and SAFE_DIFFICULTY[diffID]) then
		return false -- delve / follower dungeon / ritual scenario / unknown → stay out
	end
	if ns.IsDelveInstanceInProgress and ns.IsDelveInstanceInProgress() then
		return false -- extra safety
	end
	return true
end

-- Record only damage that landed on the player. Cheap early-outs first; secret
-- fields are dropped (unreadable ≠ absent) so we never index/format a secret.
local function OnCombatLog()
	local t = { CombatLogGetCurrentEventInfo() }
	local sub = t[2]

	-- Interrupt attribution rides along on the registration this file already owns.
	--
	-- Rob asked why EllesmereUI can name the interrupter when we cannot. The cheap
	-- route is measured and shut: UNIT_SPELLCAST_INTERRUPTED's `interruptedBy` comes
	-- back SECRET whenever the interrupted caster is hostile (see the note in
	-- Modules/InterruptScore.lua). SPELL_INTERRUPT names it outright — in exactly the
	-- content this file is already allowed to listen in.
	--
	-- Deliberately NOT a second RegisterEvent. The whitelist here took two rounds to
	-- get right, knows which difficulties refuse us, and fails closed; a parallel
	-- registration elsewhere would be a second chance to get that wrong.
	--
	-- Positions: 5 sourceName, 9 destName, 16 extraSpellName (the spell that was
	-- stopped; 13 is the kick itself).

	if not DMG_SUB[sub] then
		return
	end
	playerGUID = playerGUID or UnitGUID("player")
	if t[8] ~= playerGUID then
		return -- not damage to us
	end
	local srcName = t[5]
	local amount, spell, env
	if sub == "SWING_DAMAGE" then
		amount = t[12]
	elseif sub == "ENVIRONMENTAL_DAMAGE" then
		env, amount = t[12], t[13]
	else
		spell, amount = t[13], t[15] -- SPELL/PERIODIC/RANGE: p2 name, p4 amount
	end
	if isSecret(amount) then
		amount = nil
	end
	dmgRing[#dmgRing + 1] = {
		amount = tonumber(amount) or 0,
		source = (not isSecret(srcName)) and srcName or nil,
		spell = (not isSecret(spell)) and spell or nil,
		env = (not isSecret(env)) and env or nil,
	}
	while #dmgRing > RING do
		table.remove(dmgRing, 1)
	end
end

--- "Lava", "Drowning", "Falling"... are fixed codes, the same on every client. Blizzard's own Death Recap turns them into
--- words this way. MEASURED 23 Dec 2026 (GlobalStrings 12.1.7.71586): the English words are the codes themselves.
local function EnvironmentName(code)
	local text = _G["ACTION_ENVIRONMENTAL_DAMAGE_" .. code:upper()]
	return type(text) == "string" and text ~= "" and text or code
end

-- Pick the biggest blow from the buffer → { label, environmental } or nil.
local function DeathCauseFromLog()
	local best, bestAmt
	for i = 1, #dmgRing do
		local r = dmgRing[i]
		if (r.amount or 0) >= (bestAmt or 0) and (r.amount or 0) > 0 then
			bestAmt, best = r.amount, r
		end
	end
	if not best then
		return nil
	end
	if best.env then
		return { label = EnvironmentName(best.env), environmental = true }
	end
	local label = best.spell or best.source
	if not label then
		return nil -- all secret / unknown
	end
	return { label = label, environmental = false }
end

-- 10 Oct 2026 (Rob: "bouw de Death Recap-les maar"): read Blizzard's OWN recap. C_DeathRecap exists in 12.1
-- (DeathRecapDocumentation.lua) and Rob MEASURED it readable after a fall outside an instance: 18 fields,
-- 0 secret, events newest first (event 1 = the killing blow). Inside dungeons/delves the fields may still be
-- secret (NOT measured): every field is checked, and anything unreadable makes this return nil, so the
-- old behaviour (point at Blizzard's recap) stays the fallback. Never a guess.
-- @return { fall = true } | { top = label, topSrc = name|nil, hits = n, last = label|nil } | nil
local function DeathCauseFromRecap(deathAt)
	if not (C_DeathRecap and C_DeathRecap.GetRecapEvents) then
		return nil
	end
	local ok, events = pcall(C_DeathRecap.GetRecapEvents)
	if not ok or isSecret(events) or type(events) ~= "table" or #events == 0 then
		return nil
	end
	local function txt(v)
		if v == nil or isSecret(v) or type(v) ~= "string" or v == "" then
			return nil
		end
		return v
	end
	local function num(v)
		if v == nil or isSecret(v) or type(v) ~= "number" then
			return nil
		end
		return v
	end
	-- 12 Oct 2026, Rob's card said "Pulse from Anna" -- his own name. MEASURED (probe + wago): Glazer's Pulse
	-- (214893, Vault of the Wardens) targets the player it touches as its caster, so the recap's source GUID is the
	-- player's own. A source that is you names nothing useful; leave it out.
	local myGUID = UnitGUID and UnitGUID("player")
	local function Label(e)
		local env = txt(e.environmentalType)
		if env then
			return EnvironmentName(env), nil, true
		end
		local spell = txt(e.spellName)
		local srcGUID = txt(e.sourceGUID)
		local src = (e.hideCaster ~= true and not (myGUID and srcGUID == myGUID)) and txt(e.sourceName) or nil
		if spell then
			return spell, src, false
		end
		local ev = txt(e.event)
		if ev and ev:find("SWING", 1, true) then
			return ns:L("DEATH_RECAP_MELEE"), src, false
		end
		return nil
	end
	-- The killing blow first: a fall is its own, plain lesson.
	local kb = events[1]
	if type(kb) ~= "table" then
		return nil
	end
	local kbLabel, _, kbEnv = Label(kb)
	if kbEnv and txt(kb.environmentalType) == "Falling" then -- the code, not the translated word
		return { fall = true }
	end
	-- No hit at the moment of death: something killed instantly (Rob jumped into the Twisting Nether,
	-- 10 Oct 2026, and the card blamed the lava and melee from the fight before). The recap's timestamp
	-- is epoch seconds like time() (MEASURED in deathRecapProbe: 1791635234 = that afternoon).
	local kbAt = num(kb.timestamp)
	if deathAt and kbAt and deathAt - kbAt > 3 then
		return { instant = true }
	end
	-- What did the most damage over the whole recap, and how many hits.
	-- avoidable (12 Oct 2026): the recap carries Blizzard's own "avoidable" flag per hit (MEASURED in Rob's probe:
	-- a readable boolean). Only a TRUE counts; false or unreadable says nothing, so it never drives the tip alone.
	local sum, hits, srcOf, avoidable = {}, {}, {}, {}
	for _, e in ipairs(events) do
		if type(e) == "table" then
			local label, src = Label(e)
			local amt = num(e.amount)
			if label and amt then
				sum[label] = (sum[label] or 0) + amt
				hits[label] = (hits[label] or 0) + 1
				srcOf[label] = srcOf[label] or src
				if not isSecret(e.avoidable) and e.avoidable == true then
					avoidable[label] = true
				end
			end
		end
	end
	local top, topAmt
	for label, amt in pairs(sum) do
		if not topAmt or amt > topAmt then
			top, topAmt = label, amt
		end
	end
	if not top then
		return nil
	end
	return { top = top, topSrc = srcOf[top], hits = hits[top], last = (kbLabel ~= top) and kbLabel or nil,
		melee = (top == ns:L("DEATH_RECAP_MELEE")), avoidable = avoidable[top] or false }
end

--- Which "Next time" line fits this death (12 Oct 2026, Rob: "klopt het dat de next time tip altijd hetzelfde is?").
--- Only from fields the recap MEASURABLY gives: melee or not, Blizzard's avoidable flag, how often the same thing hit.
--- No "interrupt it": whether an enemy cast can be interrupted is not readable in 12.1 (enemy casts are secret).
local function DeathTipKey(cause)
	if cause.melee then
		return "DEATH_RECAP_TIP_MELEE"
	elseif cause.avoidable then
		return "DEATH_RECAP_TIP_AVOID"
	elseif (cause.hits or 1) >= 3 then
		return "DEATH_RECAP_TIP_REPEAT"
	end
	return "DEATH_RECAP_TIP_BIG"
end

local SKULL_ICON = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_8" -- the skull marker

-- Open Blizzard's own Death Recap (its addon is load-on-demand). recapID 1 = most recent,
-- mirroring how the C_DeathInfo probe reads GetDeathRecapLinks(1). All guarded — if the API
-- is absent this is a harmless no-op (Rob confirms in-game whether the click opens it).
-- Open Blizzard's Death Recap. The addon loads on demand, so pull it in first, then try
-- the known entry points — each type-guarded, so we only ever call what actually exists
-- on this client (no guessing). Returns true only when something really fired.
-- Rob 16 jul: the old version called OpenDeathRecap() only, which does NOT exist on
-- 12.0.7 — clicking the death toast silently did nothing.
local function OpenBlizzardRecap()
	if ns.LoadBlizzardAddOn then
		ns.LoadBlizzardAddOn("Blizzard_DeathRecap")
	end
	-- 10 Oct 2026 (mh-research, wow-ui-source live 12.1.0): Blizzard's own death popup calls
	-- OpenDeathRecapUI() with no id = the latest recap. The two globals below are not defined
	-- in 12.1, and recap id 1 may be the session's first death rather than the last.
	if type(OpenDeathRecapUI) == "function" and pcall(OpenDeathRecapUI) then
		return true
	end
	if type(OpenDeathRecap) == "function" and pcall(OpenDeathRecap, 1) then
		return true
	end
	if type(DeathRecapFrame_OpenRecap) == "function" and pcall(DeathRecapFrame_OpenRecap, 1) then
		return true
	end
	if type(DeathRecapFrame) == "table" then
		-- 12.0.7: the frame EXISTS but neither global opener does (Rob's /mh death probe),
		-- so the entry point is a method on the frame. Try the populating one first —
		-- a bare :Show() would risk an empty/stale window.
		if type(DeathRecapFrame.OpenRecap) == "function" and pcall(DeathRecapFrame.OpenRecap, DeathRecapFrame, 1) then
			return true
		end
		if type(DeathRecapFrame.Show) == "function" and pcall(DeathRecapFrame.Show, DeathRecapFrame) then
			return true
		end
	end
	-- Nothing worked: say so instead of failing silently under the player's click.
	print(("|cffffcc00%s|r %s"):format(ns:L("PRINT_PREFIX"), ns:L("DEATH_RECAP_OPEN_FAILED")))
	return false
end

-- The visible card (reuses the Midnight toast: title + body + skull icon + click-to-open the
-- Death Recap). Carola died twice in a ritual not knowing why — a card beats a chat line she
-- scrolls past.
--- How long the death card stays, in seconds. 10 Oct 2026 (Rob): a setting, default 20 (was a fixed 10).
function ns.GetDeathCardSeconds()
	local n = tonumber(ns.db and ns.db.deathCardSec)
	return (n and n >= 5 and n <= 60) and n or 20
end

local function ShowDeathPopup(body)
	if ns.QueueMidnightToast then
		ns.QueueMidnightToast({
			id = "mh_deathrecap",
			icon = SKULL_ICON,
			title = ns:L("DEATH_RECAP_HEAD"),
			body = body,
			-- a death lesson needs reading (+ time to click through to Blizzard's recap); the default 4.25s was too
			-- quick (Rob 16 jul), 10 s still too quick for the longer lesson (Rob 10 Oct) -> a setting.
			displaySec = ns.GetDeathCardSeconds(),
			onClick = OpenBlizzardRecap,
			-- Own hover hint; without it the toast falls back to the delve-bounty
			-- text ("set a waypoint"), which is wrong on a death card.
			clickHintKey = "DEATH_RECAP_OPEN_HINT",
		})
	end
end

-- Readable content (dungeons/raids/M+): name the biggest blow + a lesson, in chat AND a popup.
local function ShowLesson()
	if GetTime() - lastShown < COOLDOWN then
		return
	end
	lastShown = GetTime()
	local prefix = ("|cffffcc00%s|r"):format(ns:L("PRINT_PREFIX"))
	local head = ("|cff8fd3ff%s|r"):format(ns:L("DEATH_RECAP_HEAD"))
	local cause = DeathCauseFromLog()
	local body
	if not cause then
		body = ns:L("DEATH_RECAP_GENERIC") -- couldn't read → point at Blizzard's recap, no guess
	elseif cause.environmental then
		body = (ns:L("DEATH_RECAP_ENV_FMT")):format(cause.label)
	else
		body = (ns:L("DEATH_RECAP_LESSON_FMT")):format(cause.label)
	end
	print(("%s %s %s"):format(prefix, head, body))
	ShowDeathPopup(body .. "\n|cff9d9d9d" .. ns:L("DEATH_RECAP_OPEN_HINT") .. "|r")
	dmgRing = {} -- fresh for the next life
end

-- Restricted content (delves / follower dungeons / rituals): we never read the combat log
-- there (it's forbidden/secret), so we can't name the cause — point at Blizzard's Death
-- Recap, which is not subject to the addon restriction and CAN show it.
-- Auto-open Blizzard's recap in restricted content? Default ON: there we cannot name the
-- cause ourselves, so the recap is the ONLY explanation — and a true beginner (the whole
-- reason this exists: Carola died twice in a ritual not knowing why) will not think to
-- click a popup. In readable dungeons we already print the cause, so we never auto-open
-- there. /mh death auto toggles it off for anyone who just wants to release and move on.
local function autoOpenEnabled()
	return not (ns.db and ns.db.deathRecapAutoOpen == false)
end

-- Ask ONCE, the first time we actually auto-open something. Default-on would be pushy
-- without an escape, and default-off means the beginner this exists for never finds it
-- (Rob 16 jul). So: help by default, then hand them the off-switch the moment they see
-- what it does. Re-enabling later lives in the native Settings panel.
StaticPopupDialogs["MIDNIGHTHELPER_DEATH_AUTOOPEN"] = {
	text = "%s",
	button1 = OKAY, -- replaced with the localized labels at show time
	button2 = CANCEL,
	OnAccept = function()
		ns.db = ns.db or {}
		ns.db.deathRecapAutoOpen = true
	end,
	OnCancel = function()
		ns.db = ns.db or {}
		ns.db.deathRecapAutoOpen = false
	end,
	timeout = 0,
	whileDead = true, -- you are, definitionally, dead when this fires
	hideOnEscape = true,
	preferredIndex = 3,
}

local function MaybeAskAboutAutoOpen()
	if ns.db and ns.db.deathRecapAutoOpenAsked then
		return
	end
	ns.db = ns.db or {}
	ns.db.deathRecapAutoOpenAsked = true
	local d = StaticPopupDialogs["MIDNIGHTHELPER_DEATH_AUTOOPEN"]
	if not (d and StaticPopup_Show) then
		return
	end
	d.button1 = ns:L("DEATH_AUTOOPEN_KEEP")
	d.button2 = ns:L("DEATH_AUTOOPEN_STOP")
	StaticPopup_Show("MIDNIGHTHELPER_DEATH_AUTOOPEN", ns:L("DEATH_AUTOOPEN_ASK"))
end

--- Is the Death Recap auto-opened in restricted content? (native Settings bridge)
function ns.IsDeathRecapAutoOpenEnabled()
	return autoOpenEnabled()
end

--- Set it from the Settings panel. An explicit choice means we never ask again.
function ns.SetDeathRecapAutoOpenEnabled(v)
	ns.db = ns.db or {}
	ns.db.deathRecapAutoOpen = v and true or false
	ns.db.deathRecapAutoOpenAsked = true
end

local function ShowRestrictedDeathLesson()
	if GetTime() - lastShown < COOLDOWN then
		return
	end
	lastShown = GetTime()
	ShowDeathPopup(ns:L("DEATH_RECAP_RESTRICTED") .. "\n|cff9d9d9d" .. ns:L("DEATH_RECAP_OPEN_HINT") .. "|r")
	if autoOpenEnabled() and C_Timer and C_Timer.After then
		-- Small delay: at PLAYER_DEAD the recap is not populated yet, so opening
		-- immediately would risk an empty window.
		C_Timer.After(1, function()
			local function open()
				local opened = false
				pcall(function()
					opened = OpenBlizzardRecap()
				end)
				-- Only ask about a behaviour the player actually just saw happen.
				if opened then
					MaybeAskAboutAutoOpen()
				end
			end
			-- 15 Dec 2026 (Rob via Sparring 15-12: "B"): no window in a fight. Dead usually means out of the fight already
			-- (AFGELEID, not measured); if not, the recap opens right after it.
			if ns.AfterFight then
				ns.AfterFight("death recap", open, "Blizzard's Death Recap")
			else
				open()
			end
		end)
	end
end

--- The lesson from Blizzard's recap (DeathCauseFromRecap). @return true when it could be read and was shown;
--- false leaves the caller's older path (combat-log lesson / restricted card / nothing) to run.
local function ShowRecapLesson(deathAt)
	local ok, cause = pcall(DeathCauseFromRecap, deathAt)
	if not ok or not cause then
		return false
	end
	if GetTime() - lastShown < COOLDOWN then
		return true
	end
	lastShown = GetTime()
	local body
	if cause.fall then
		body = ns:L("DEATH_RECAP_FALL")
	elseif cause.instant then
		body = ns:L("DEATH_RECAP_INSTANT")
	else
		-- One hit reads "(1 hit)", not "(1 hits)" (Rob's screenshot, 12 Oct 2026).
		local one = (cause.hits or 1) == 1
		if cause.topSrc then
			body = one and (ns:L("DEATH_RECAP_TOP_SRC_ONE_FMT")):format(cause.top, cause.topSrc)
				or (ns:L("DEATH_RECAP_TOP_SRC_FMT")):format(cause.top, cause.topSrc, cause.hits)
		else
			body = one and (ns:L("DEATH_RECAP_TOP_ONE_FMT")):format(cause.top)
				or (ns:L("DEATH_RECAP_TOP_FMT")):format(cause.top, cause.hits)
		end
		if cause.last then
			-- One hit reads "a melee hit", not "melee hits" (Rob's screenshot, 10 Oct 2026).
			local last = cause.last
			if last == ns:L("DEATH_RECAP_MELEE") then
				last = ns:L("DEATH_RECAP_MELEE_ONE")
			end
			body = body .. " " .. (ns:L("DEATH_RECAP_LAST_FMT")):format(last)
		end
		body = body .. "\n" .. ns:L(DeathTipKey(cause))
	end
	print(("|cffffcc00%s|r |cff8fd3ff%s|r %s"):format(ns:L("PRINT_PREFIX"), ns:L("DEATH_RECAP_HEAD"),
		(body:gsub("\n", " "))))
	ShowDeathPopup(body .. "\n|cff9d9d9d" .. ns:L("DEATH_RECAP_OPEN_HINT") .. "|r")
	return true
end

-- /mh death auto — toggle the auto-open above (the popup itself always stays).
function ns.ToggleDeathRecapAutoOpen()
	ns.db = ns.db or {}
	ns.db.deathRecapAutoOpen = not autoOpenEnabled()
	print(("|cffffcc00%s|r %s"):format(
		ns:L("PRINT_PREFIX"), ns:L(autoOpenEnabled() and "DEATH_AUTOOPEN_ON" or "DEATH_AUTOOPEN_OFF")
	))
	return autoOpenEnabled()
end

-- Register the heavy combat-log event ONLY while inside a tracked instance.
local clog = CreateFrame("Frame")
local clogOn = false
local cleuBlocked = false -- set if a RegisterEvent is ever forbidden (see the backstop)
clog:SetScript("OnEvent", OnCombatLog)

-- Hard cap on RegisterEvent attempts per session. The kill-switch below is smarter, but
-- it is also the part that has now failed twice in a row (13x, then 14x with the "fixed"
-- version). A dumb counter cannot fail: whatever else is wrong, MidnightHelper can never
-- again produce more than this many of these errors in one session.
-- ⚠️ SPOOR (2026-07-25, Rob's /mh death na een Timewalking-run) — nog niet gefixt.
-- De meting: "in tracked instance: false" en toch "HasSecretRestrictions() right here:
-- true". Die vlag staat dus ook BUITEN een instance aan, precies zoals gevreesd toen
-- hij als kandidaat-poort werd opgeschreven (Platynator leest hem eenmalig bij het
-- laden). Als poort is hij daarmee vrijwel afgeschreven: hij onderscheidt niets.
--
-- Het echte spoor staat in de foutmelding zelf: "while execution tainted by
-- 'MidnightHelper'". Onze eigen notities houden vast dat DBM WEL CLEU registreert op
-- difficulty 24. Kan DBM het daar en wij niet, dan weigert de CONTENT het niet — dan
-- is het onze eigen taint. En MH is nu juist de addon die secret values leest
-- (CombatSafety). Volgende vraag is dus niet "welke content blokkeert" maar "wat
-- taint ons, en gebeurt dat vóór de registratie".
--
-- Wat nog ontbreekt om dit rond te maken: een cleuAllowed-monster uit content waar de
-- registratie WEL lukt (normale dungeon/raid). Zonder die helft is er niets te
-- vergelijken.
local MAX_CLOG_ATTEMPTS = 3
local clogAttempts = 0

--- Record that this content refuses us, and say so once. Called straight from the
--- registration path, so it does NOT depend on ADDON_ACTION_FORBIDDEN being delivered.
local function StandDownCLEU(reason)
	cleuBlocked = true
	local iname, itype, diffID, diffName
	if GetInstanceInfo then
		local ok, a, b, c, d = pcall(GetInstanceInfo)
		if ok then
			iname, itype, diffID, diffName = a, b, c, d
		end
	end
	if diffID then
		blockedDiff[diffID] = true
		RememberBlocked(diffID) -- survives the reload, cleared by the next patch
	end

	-- MEASURE, do not guess. Three fixes have now failed here (13x, 14x, 17x), each
	-- one a theory about WHICH content refuses us. C_Secrets.HasSecretRestrictions()
	-- is the obvious candidate gate -- DBM and JustAC both read C_Secrets to decide
	-- what they may touch -- but Platynator reads it ONCE at load, which would mean
	-- it is a client-wide flag and useless for "am I in restricted content now".
	-- Gating on it before knowing which it is would repeat the difficulty-blacklist
	-- mistake: the recap silently dead everywhere.
	--
	-- So: record the candidate signals at the exact moment we are refused, in
	-- SavedVariables (a session table would be wiped by the reload Rob does to pick
	-- up the next build -- that cost three test rounds in July). If the flag is TRUE
	-- here and FALSE in content where the recap works, it is the gate. If it is TRUE
	-- everywhere, it is not, and we stop considering it.
	local function readFlag(fn)
		if type(fn) ~= "function" then
			return "n/a"
		end
		local ok, v = pcall(fn)
		return ok and tostring(v) or "error"
	end
	ns.db = ns.db or {}
	ns.db.cleuRefusals = ns.db.cleuRefusals or {}
	local log = ns.db.cleuRefusals
	log[#log + 1] = {
		at = (time and time()) or 0,
		reason = tostring(reason),
		instance = tostring(iname),
		itype = tostring(itype),
		diffID = diffID,
		diffName = tostring(diffName),
		hasSecretRestrictions = readFlag(C_Secrets and C_Secrets.HasSecretRestrictions),
		aurasSecret = readFlag(C_Secrets and C_Secrets.ShouldAurasBeSecret),
	}
	-- Keep the last 10; this is evidence, not a growing file.
	while #log > 10 do
		table.remove(log, 1)
	end
	print(("|cffffcc00%s|r combat log refused here (%s) — %s (%s), difficultyID %s (%s). Death recap off here; tell Rob."):format(
		ns:L("PRINT_PREFIX"), tostring(reason),
		tostring(iname), tostring(itype), tostring(diffID), tostring(diffName)
	))
	if clogOn then
		clog:UnregisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
		clogOn = false
		dmgRing = {}
	end
end

local function DoClogRegistration()
	local want = not cleuBlocked and autoEnabled() and inTrackedInstance()
	if want and not clogOn then
		--- ⚠️ SILENTLY, and on purpose. A player who has met this once does not need a line
		--- about it in every instance for the rest of the patch; `/mh death` says it on
		--- demand instead. The one thing that must not happen is another RegisterEvent.
		if CLEUProvenClosedThisBuild() then
			cleuBlocked = true
			return
		end
		if clogAttempts >= MAX_CLOG_ATTEMPTS then
			StandDownCLEU("attempt cap reached")
			return
		end
		clogAttempts = clogAttempts + 1
		clog:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
		-- Ask whether it actually took. A forbidden RegisterEvent is not a Lua error, so the
		-- old code happily set clogOn = true and believed itself, then relied on the
		-- ADDON_ACTION_FORBIDDEN event to undo that. Reading the state back is synchronous
		-- and needs nothing to be delivered -- if the event is not registered, we were
		-- refused, full stop.
		if clog:IsEventRegistered("COMBAT_LOG_EVENT_UNFILTERED") then
			clogOn = true
			-- The other half of the comparison. A refusal log alone cannot tell us
			-- whether HasSecretRestrictions() distinguishes anything -- we need its
			-- value where registration SUCCEEDS too. One row per instance is enough.
			local allowed = PersistedAllowed()
			if allowed then
				local okI, iname, itype, diffID = pcall(GetInstanceInfo)
				local okFlag, flag = pcall(function()
					return C_Secrets and C_Secrets.HasSecretRestrictions and C_Secrets.HasSecretRestrictions()
				end)
				allowed.diffs[tostring(okI and diffID or "?")] = {
					instance = tostring(okI and iname or "?"),
					itype = tostring(okI and itype or "?"),
					hasSecretRestrictions = okFlag and tostring(flag) or "error",
					at = (time and time()) or 0,
				}
			end
		else
			StandDownCLEU("RegisterEvent did not take")
			return
		end
	elseif not want and clogOn then
		clog:UnregisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
		clogOn = false
		dmgRing = {}
	end
end

-- Coalesce zone-event bursts into ONE deferred check. On a load / reload,
-- PLAYER_ENTERING_WORLD + ZONE_CHANGED_NEW_AREA can fire several times while
-- GetInstanceInfo() briefly returns a stale/"safe" difficulty before it settles.
-- Reacting per event made us register/unregister CLEU repeatedly, and in content
-- that forbids CLEU registration (a reload inside a delve/ritual) that produced a
-- BURST of ADDON_ACTION_FORBIDDEN errors before the kill-switch could latch (Rob,
-- 15 jul: 12x). A short debounce lets the instance info stabilise first, so in
-- restricted content the difficulty reads correctly (not whitelisted) and we never
-- call RegisterEvent at all. Guarded so overlapping bursts collapse to one check.
local clogCheckQueued = false
local function UpdateClogRegistration()
	if clogCheckQueued then
		return
	end
	if C_Timer and C_Timer.After then
		clogCheckQueued = true
		-- 0.1s was NOT enough: on a /reload inside an instance GetInstanceInfo() had not
		-- settled yet, so a follower dungeon still read as a plain dungeon and we registered
		-- anyway (Rob, 19 jul: 13x, one per reload). Waiting longer costs nothing -- combat
		-- start re-checks below, and nobody pulls within 1.5s of the loading screen.
		C_Timer.After(1.5, function()
			clogCheckQueued = false
			DoClogRegistration()
		end)
	else
		DoClogRegistration()
	end
end
ns.UpdateDeathRecapClog = UpdateClogRegistration -- so the /mh death toggle can re-check

-- Backstop: if the whitelist ever lets us try RegisterEvent in restricted content anyway (a
-- difficulty we did not know about), ADDON_ACTION_FORBIDDEN fires. It is NOT a catchable Lua
-- error, so pcall can't suppress it — the only cure is to stop calling RegisterEvent. Catch
-- the event, stand the capture down for this session, and never retry. Caps any slip at a
-- single error instead of 10x spam.
local forbiddenWatch = CreateFrame("Frame")
forbiddenWatch:RegisterEvent("ADDON_ACTION_FORBIDDEN")
forbiddenWatch:SetScript("OnEvent", function(_, _, who, func)
	-- Secondary net only. The registration path now detects refusal by reading the state
	-- back, so this no longer has to be delivered for us to stop -- which matters, because
	-- whether it was being delivered at all is exactly what could not be established while
	-- the spam was happening.
	if who == "MidnightHelper" and type(func) == "string" and func:find("RegisterEvent", 1, true) then
		if not cleuBlocked then
			StandDownCLEU("ADDON_ACTION_FORBIDDEN")
		end
	end
end)

local zone = CreateFrame("Frame")
zone:RegisterEvent("PLAYER_ENTERING_WORLD")
zone:RegisterEvent("ZONE_CHANGED_NEW_AREA")
zone:RegisterEvent("PLAYER_REGEN_DISABLED") -- combat start: instance info is settled by now
zone:RegisterEvent("PLAYER_DEAD")
zone:SetScript("OnEvent", function(_, ev)
	if ev == "PLAYER_DEAD" then
		if not autoEnabled() then
			return
		end
		-- 10 Oct 2026: Blizzard's own recap first, everywhere except PvP (it is a PvE lesson). It is
		-- filled a moment after PLAYER_DEAD, hence the 1 s wait (same as the auto-open below). Only when it
		-- cannot be read (absent, secret, empty) do the older paths run.
		local inInst0, instType0 = false, nil
		if IsInInstance then
			inInst0, instType0 = IsInInstance()
		end
		if not (inInst0 and (instType0 == "pvp" or instType0 == "arena")) and C_DeathRecap and C_Timer and C_Timer.After then
			local deathAt = time and time() or nil
			C_Timer.After(1, function()
				local shown = false
				pcall(function()
					shown = ShowRecapLesson(deathAt)
				end)
				if shown then
					return
				end
				if inTrackedInstance() then
					pcall(ShowLesson)
				elseif inInst0 and (instType0 == "party" or instType0 == "scenario" or instType0 == "raid") then
					pcall(ShowRestrictedDeathLesson)
				end
			end)
			return
		end
		if inTrackedInstance() then
			-- readable content: tiny delay so the final blow's log event is in the buffer.
			if C_Timer and C_Timer.After then
				C_Timer.After(0.2, function()
					pcall(ShowLesson)
				end)
			else
				pcall(ShowLesson)
			end
		elseif IsInInstance then
			-- restricted PvE instance (delve/follower/ritual): we can't read the cause here, so
			-- point at Blizzard's Death Recap instead of showing nothing (Carola's rituals).
			-- Gate on the instanceType: ONLY PvE ("party"/"scenario"/"raid"). Battlegrounds and
			-- arenas are also IsInInstance()==true but their combat log is NOT restricted and
			-- this is a PvE feature — without this, every PvP death popped the restricted lesson.
			local inInst, instType = IsInInstance()
			if inInst and (instType == "party" or instType == "scenario" or instType == "raid") then
				pcall(ShowRestrictedDeathLesson)
			end
		end
		return
	end
	playerGUID = UnitGUID("player")
	-- Housekeeping: drop the persisted blacklist the previous build wrote. Nothing reads it
	-- any more, so this changes no behaviour -- it just stops a retracted idea's data from
	-- sitting in everyone's SavedVariables forever. Done here because ns.db does not exist
	-- yet while this file is being loaded.
	if ns.db and ns.db.deathRecapBlockedDiff ~= nil then
		ns.db.deathRecapBlockedDiff = nil
	end
	UpdateClogRegistration()
end)

-- Legacy C_DeathInfo probe kept for /mh death (some future build may expose a recap).
local function ReadRecapAPICause()
	if type(C_DeathInfo) ~= "table" or type(C_DeathInfo.GetDeathRecapLinks) ~= "function" then
		return nil
	end
	local ok, links = pcall(C_DeathInfo.GetDeathRecapLinks, 1)
	if not ok or type(links) ~= "table" or #links == 0 then
		return nil
	end
	for _, link in ipairs(links) do
		if type(link) == "string" then
			local label = link:match("%[(.-)%]")
			if label and label ~= "" then
				return label
			end
		end
	end
	return nil
end

-- 10 Oct 2026: can MH read Blizzard's own recap (C_DeathRecap, documented in 12.1) after a
-- death, so it can say in plain words what killed you without the combat log? Unknown whether
-- the fields are secret. This writes, per field of the newest three events: its type and
-- whether it is secret, plus in-combat / in-instance, into ns.db.deathRecapProbe (/reload to
-- read). Returns a one-line summary for chat.
local function ProbeDeathRecapAPI()
	if type(C_DeathRecap) ~= "table" then
		return "C_DeathRecap: not on this client"
	end
	local isSecret = issecretvalue or function() return false end
	local probe = {
		at = date and date("%Y-%m-%d %H:%M:%S") or "?",
		inCombat = InCombatLockdown and InCombatLockdown() or false,
		inInstance = IsInInstance and select(1, IsInInstance()) or false,
	}
	local okH, has = pcall(C_DeathRecap.HasRecapEvents)
	probe.hasEvents = okH and (isSecret(has) and "SECRET" or tostring(has)) or "error"
	local okM, maxHP = pcall(C_DeathRecap.GetRecapMaxHealth)
	probe.maxHealth = okM and (isSecret(maxHP) and "SECRET" or tostring(maxHP)) or "error"
	local okE, events = pcall(C_DeathRecap.GetRecapEvents)
	if not okE then
		probe.events = "error: " .. tostring(events)
	elseif isSecret(events) then
		probe.events = "SECRET table"
	elseif type(events) ~= "table" then
		probe.events = type(events)
	else
		probe.count = #events
		probe.events = {}
		local secretFields, readable = 0, 0
		-- Every event, not the newest three (12 Oct 2026): Rob's card said "Pulse from Anna" -- his own name as
		-- the source -- and the hit that did it was not among the newest three, so the probe could not show it.
		for i = 1, math.min(20, #events) do
			local e, row = events[i], {}
			if type(e) == "table" then
				for k, v in pairs(e) do
					if isSecret(v) then
						row[tostring(k)] = "SECRET"
						secretFields = secretFields + 1
					else
						row[tostring(k)] = type(v) .. ": " .. tostring(v)
						readable = readable + 1
					end
				end
			else
				row.value = type(e)
			end
			probe.events[i] = row
		end
		probe.summary = ("%d events; first %d: %d readable fields, %d secret"):format(#events, math.min(20, #events),
			readable, secretFields)
	end
	ns.db.deathRecapProbe = probe
	return ("C_DeathRecap: has events %s, max health %s, %s (in combat %s, instance %s) - /reload to save the fields"):format(
		probe.hasEvents, probe.maxHealth, probe.summary or tostring(probe.events),
		tostring(probe.inCombat), tostring(probe.inInstance))
end

-- /mh death — show what we can read: the combat-log buffer (plan B) + the C_DeathInfo
-- surface. Die once in an instance, then run this.
function ns.PrintDeathRecapDiagnostics()
	local prefix = ("|cffffcc00%s|r"):format(ns:L("PRINT_PREFIX"))
	print(("%s Death recap probe"):format(prefix))
	print("   " .. ProbeDeathRecapAPI())
	-- What the death card would say for the last recap (so it can be checked without dying again).
	local okC, c = pcall(DeathCauseFromRecap)
	if okC and c then
		print(("   lesson: %s"):format(c.fall and "fall" or ("top=%s src=%s hits=%s last=%s melee=%s avoidable=%s tip=%s"):format(
			tostring(c.top), tostring(c.topSrc), tostring(c.hits), tostring(c.last), tostring(c.melee),
			tostring(c.avoidable), (c.instant and "-") or DeathTipKey(c))))
		-- How long ago the killing blow was: more than 3 s before a death = "killed instantly" on the card.
		local okE, ev = pcall(C_DeathRecap.GetRecapEvents)
		local ts = okE and type(ev) == "table" and type(ev[1]) == "table" and ev[1].timestamp
		if type(ts) == "number" and not isSecret(ts) and time then
			print(("   last hit was %d s ago"):format(math.floor(time() - ts)))
		end
	else
		print("   lesson: none (no readable recap) - the card falls back to 'open the Death Recap'")
	end
	print(("   in tracked instance: %s   combat-log capture: %s"):format(
		tostring(inTrackedInstance()), clogOn and "on" or "off"
	))
	-- Live value of the candidate gate, next to the two histories below. The whole
	-- question is whether this flag differs between content that allows the combat
	-- log and content that refuses it.
	if C_Secrets and C_Secrets.HasSecretRestrictions then
		local ok, v = pcall(C_Secrets.HasSecretRestrictions)
		print(("   C_Secrets.HasSecretRestrictions() right here: %s"):format(ok and tostring(v) or "error"))
	else
		print("   C_Secrets.HasSecretRestrictions: not available on this client")
	end
	local refusals = ns.db and ns.db.cleuRefusals
	if type(refusals) == "table" and #refusals > 0 then
		print("   |cffff8080REFUSED here (survives reloads):|r")
		for _, r in ipairs(refusals) do
			-- Timestamp included: without it you cannot tell a refusal from an hour ago
			-- from one that just happened, and this log deliberately survives reloads.
			-- Rob hit exactly that on 2026-07-25 -- four entries, two of them stale.
			local when = (date and type(r.at) == "number" and r.at > 0) and date("%H:%M", r.at) or "??:??"
			print(("      [%s] %s (%s) diff %s (%s)  secretRestrictions=%s  auras=%s  [%s]"):format(
				when,
				tostring(r.instance), tostring(r.itype), tostring(r.diffID), tostring(r.diffName),
				tostring(r.hasSecretRestrictions), tostring(r.aurasSecret), tostring(r.reason)
			))
		end
	end
	-- cleuAllowed is { build = n, diffs = { [diff] = entry } } (PersistedAllowed). This loop read the
	-- top level and hit `build` (a number): an error on every /mh death (Rob, 10 Oct 2026).
	local allowedRoot = ns.db and ns.db.cleuAllowed
	local allowed = type(allowedRoot) == "table" and type(allowedRoot.diffs) == "table" and allowedRoot.diffs or nil
	if allowed and next(allowed) then
		print("   |cff40c040ALLOWED here:|r")
		for diff, a in pairs(allowed) do
			if type(a) == "table" then
				print(("      %s (%s) diff %s  secretRestrictions=%s"):format(
					tostring(a.instance), tostring(a.itype), tostring(diff), tostring(a.hasSecretRestrictions)
				))
			end
		end
	end
	if type(refusals) == "table" and #refusals > 0 and type(allowed) == "table" and next(allowed) then
		print("   |cffffd966Compare the two secretRestrictions columns: differ = that is the gate; same = it is not.|r")
	end
	-- Instance/difficulty context — so a slip (e.g. a follower dungeon reporting a
	-- whitelisted difficulty) can be diagnosed exactly and excluded (never guessed).
	if IsInInstance and IsInInstance() and GetInstanceInfo then
		local name, itype, diffID, diffName = GetInstanceInfo()
		print(("   instance: %s  type: %s  difficultyID: %s (%s)"):format(
			tostring(name), tostring(itype), tostring(diffID), tostring(diffName)
		))
	end
	-- Difficulties that refused us this session (cleared on reload — see blockedDiff).
	do
		local ids = {}
		for id in pairs(blockedDiff) do
			ids[#ids + 1] = id
		end
		table.sort(ids)
		print(("   refused this session: %s"):format(
			#ids > 0 and table.concat(ids, ", ") or "none"
		))
	end
	-- What we remember across sessions, and until when. Shown as difficulty IDs, the
	-- same units as the line above.
	do
		local t = ns.db and ns.db.cleuBlockedDiff
		local kept = {}
		if type(t) == "table" and type(t.diffs) == "table" then
			for id in pairs(t.diffs) do
				kept[#kept + 1] = tostring(id)
			end
			table.sort(kept)
		end
		print(("   remembered as refused (build %s): %s%s"):format(
			tostring(t and t.build or "?"),
			#kept > 0 and table.concat(kept, ", ") or "none",
			#kept > 0 and "  |cff8a8f98(cleared by the next patch, or /mh death reset)|r" or ""
		))
	end
	-- 🔴 The stand-down that says nothing in play has to say it here, or "we stopped trying"
	-- and "it silently broke" look identical from outside — the failure this file exists to
	-- prevent. Both halves of the verdict are printed, not just the conclusion.
	do
		local allowed = PersistedAllowed()
		local n = 0
		if allowed then
			for _ in pairs(allowed.diffs) do
				n = n + 1
			end
		end
		print(("   registrations that SUCCEEDED on this build: %d"):format(n))
		if CLEUProvenClosedThisBuild() then
			print("   |cffff9040Not attempting at all on this build.|r Refused at least once, "
				.. "never once allowed — so every further attempt would only add an error to "
				.. "your log. |cff8a8f98A patch clears this and we measure again.|r")
		end
	end
	print(("   damage-buffer entries: %d"):format(#dmgRing))
	for i = 1, #dmgRing do
		local r = dmgRing[i]
		print(("     [%d] %d  %s"):format(
			i, r.amount or 0, r.env and ("env:" .. r.env) or (r.spell or r.source or "?")
		))
	end
	local cause = DeathCauseFromLog()
	print(("   biggest blow: %s"):format(cause and ("|cff8fd3ff" .. cause.label .. "|r") or "nil"))
	if type(C_DeathInfo) == "table" then
		local fns = {}
		for k, v in pairs(C_DeathInfo) do
			if type(v) == "function" then
				fns[#fns + 1] = k
			end
		end
		table.sort(fns)
		print(("   C_DeathInfo: %s"):format(#fns > 0 and table.concat(fns, ", ") or "none"))
		print(("   C_DeathInfo recap: %s"):format(ReadRecapAPICause() or "nil (no recap API on this client)"))
	end
	-- Open-path probe (plan item 2: can we point/auto-open Blizzard's Death Recap?).
	-- Just reports what exists — never calls it here. Die once, then check these:
	-- if OpenDeathRecap is a function and/or DeathRecapFrame exists, the skull-click
	-- open-path works and auto-opening is on the table for restricted content.
	-- LOAD the on-demand addon first, else we only measure "not loaded yet" and learn
	-- nothing about which entry point actually exists (Rob 16 jul: clicking the toast
	-- did nothing, and the un-loaded probe had hidden why).
	if ns.LoadBlizzardAddOn then
		ns.LoadBlizzardAddOn("Blizzard_DeathRecap")
	end
	print(("   open-path (after loading the addon): OpenDeathRecap=%s  DeathRecapFrame_OpenRecap=%s  DeathRecapFrame=%s  loaded=%s"):format(
		type(OpenDeathRecap) == "function" and "|cff40c040function|r" or "|cffff5040nil|r",
		type(DeathRecapFrame_OpenRecap) == "function" and "|cff40c040function|r" or "|cffff5040nil|r",
		type(DeathRecapFrame) == "table" and "|cff40c040table|r" or "|cffff5040nil|r",
		(C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("Blizzard_DeathRecap")) and "yes" or "no"
	))
	-- The frame exists but the global openers don't, so the real entry point is a method
	-- ON it. List its own (non-inherited) functions rather than guessing a name.
	if type(DeathRecapFrame) == "table" then
		local own = {}
		local ok = pcall(function()
			for k, v in pairs(DeathRecapFrame) do
				if type(v) == "function" then
					own[#own + 1] = tostring(k)
				end
			end
		end)
		table.sort(own)
		print(("   DeathRecapFrame methods: %s"):format(
			(ok and #own > 0) and table.concat(own, ", ") or "none readable"
		))
	end
end

--- /mh death reset — forget which difficulties refused us, and try them again.
--- Needed once the taint that causes the refusal is actually fixed: without this the
--- build-scoped memory would keep us out until the next patch, long after the reason
--- disappeared.
--- Is the combat log actually registered right now?
---
--- Exposed for the interrupt probe, which otherwise cannot tell "nobody kicked
--- anything" apart from "we were never listening". Those look identical from the
--- outside and the difference is the whole diagnosis: Rob's Timewalking run
--- produced no interrupt lines because difficulty 24 has been on the blocked list
--- since 25 July, not because the feature was broken.
function ns.IsCombatLogRegistered()
	return clogOn == true
end

function ns.ResetDeathRecapBlocks()
	if ns.db then
		ns.db.cleuBlockedDiff = nil
	end
	wipe(blockedDiff)
	cleuBlocked = false
	clogAttempts = 0
	print(("|cffffcc00%s|r death recap: forgot every refusal; it will try again."):format(ns:L("PRINT_PREFIX")))
end
