local _, ns = ...

--[[
	ForeverShield.lua — WoW Forever: a small bar under your player frame while one of your own shields is up: its name,
	how many seconds are left (the bar runs down), and how much it still absorbs when the game lets MH show that.
	Rob via Sparring 16-12 (16 Dec 2026), letterlijk: "ja doe maar" (idea from MageKit, Sparring's job 2).
	Only the IDEA comes from MageKit (aydinfurkan, All Rights Reserved): no code, no data.

	The shields (GEMETEN 16 Dec 2026, Forever DB2 build 1.60.1.71427: SpellName by name, then SkillLineAbility = the
	ranks a player learns, ClassMask 16 Priest / 128 Mage / 256 Warlock; SpellMisc.DurationIndex -> SpellDuration:
	index 3 = 60000 ms, index 9 = 30000 ms; RangeIndex 1 on all but Power Word: Shield, which has 5):
	  Priest  Power Word: Shield 17, 592, 600, 3747, 6065, 6066, 10898, 10899, 10900, 10901 — 30 s, can go on others
	  Mage    Ice Barrier 11426, 13031, 13032, 13033 — 60 s
	          Mana Shield 1463, 8494, 8495, 10191, 10192, 10193 — 60 s
	          Fire Ward 543, 8457, 8458, 10223, 10225 — 30 s
	          Frost Ward 6143, 8461, 8462, 10177, 28609 — 30 s
	  Warlock Shadow Ward 6229, 11739, 11740, 28610 — 30 s
	  NOT in the list: the Voidwalker's Sacrifice (a pet spell; its aura on you is not measured).

	How MH knows (two doors, because Forever hides your own buffs in a fight — GEMETEN 2 Dec 2026, Battle Shout,
	fix 86fb891; your own cast's spell id IS readable in a fight, ForeverBuffs logs casts "IN A FIGHT"):
	  1. Your own cast (UNIT_SPELLCAST_SUCCEEDED, player): the shield starts with its measured duration. Power Word:
	     Shield only when UNIT_SPELLCAST_SENT named YOU as the target (you can shield someone else).
	  2. Out of a fight the buff itself (C_UnitAuras.GetPlayerAuraBySpellID): its real end time, and when it is gone the
	     bar goes too. In a fight a "nothing" from that call means "cannot read", not "gone" (ns.Aura's rule), so the bar
	     then keeps running on the clock. A shield that breaks early in a fight therefore stays on the bar until its time
	     runs out or the fight ends — the game does not tell MH sooner. The diagnosis says so.
	  How much it still absorbs: UnitGetTotalAbsorbs("player") is SecretReturns = true in Forever's own API docs
	  (Gethe/wow-ui-source forever 1.60.1 (71427), UnitDocumentation.lua, read 16 Dec). MH never compares it; it only
	  hands it to the text (a secret number may be shown, not read). Whether Forever allows that: NOT MEASURED — /mh
	  shield says whether the text took it.

	NOT MEASURED in the Forever client (16 Dec 2026): that the buff id equals the cast id (AFGELEID, classic), that
	UNIT_SPELLCAST_SENT names the target readably, and the secret amount on the text. /mh shield prints each, and a reading
	with a shield is kept in MidnightHelperDB.foreverShieldProbe (in / out of a fight).

	When it shows (decision + reason: /mh shield):
	  - switch on (Quiet helpers, ns.db.foreverShield == true; OFF by default until Rob has tested it),
	  - one of your shields is running (own cast, or the buff read out of a fight).
	/mh shield test = show the bar now for 20 s with what the game says this moment (also "no shield"), switch on or off.
	/mh shield on|off = the switch.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local WHITE = "Interface\\Buttons\\WHITE8x8"
local BAR_W = 168

local SHIELDS = {
	{ class = "PRIEST", name = "Power Word: Shield", dur = 30, others = true,
		ids = { 17, 592, 600, 3747, 6065, 6066, 10898, 10899, 10900, 10901 }, color = { 1, 0.95, 0.6 } },
	{ class = "MAGE", name = "Ice Barrier", dur = 60, ids = { 11426, 13031, 13032, 13033 }, color = { 0.5, 0.8, 1 } },
	{ class = "MAGE", name = "Mana Shield", dur = 60, ids = { 1463, 8494, 8495, 10191, 10192, 10193 },
		color = { 0.6, 0.6, 1 } },
	{ class = "MAGE", name = "Fire Ward", dur = 30, ids = { 543, 8457, 8458, 10223, 10225 }, color = { 1, 0.5, 0.2 } },
	{ class = "MAGE", name = "Frost Ward", dur = 30, ids = { 6143, 8461, 8462, 10177, 28609 }, color = { 0.4, 0.9, 1 } },
	{ class = "WARLOCK", name = "Shadow Ward", dur = 30, ids = { 6229, 11739, 11740, 28610 }, color = { 0.75, 0.45, 1 } },
}
local BY_ID = {}
for _, s in ipairs(SHIELDS) do
	for _, id in ipairs(s.ids) do
		BY_ID[id] = s
	end
end

local bar
local why = "not checked yet"
local forceUntil = 0
local ticker
local active -- { shield, id, name, ends, dur, from = "cast" / "buff" }
local sentSelf = {} -- castGUID or spellID -> true when UNIT_SPELLCAST_SENT named you
local log = {} -- the last few things that happened, for /mh shield
local amountState = "not tried"

function ns.IsForeverShieldOn()
	return type(ns.db) == "table" and ns.db.foreverShield == true
end

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

local function Ask(fn, ...)
	if type(fn) ~= "function" then
		return nil, "missing"
	end
	local ok, v = pcall(fn, ...)
	if not ok then
		return nil, "error"
	end
	if Secret(v) then
		return v, "secret"
	end
	return v, "ok"
end

local function InFight()
	local c, st = Ask(UnitAffectingCombat, "player")
	return ((st == "ok" and c) or (InCombatLockdown and InCombatLockdown())) and true or false
end

local function Note(text)
	table.insert(log, 1, (date and date("%H:%M:%S") or "?") .. " " .. text .. (InFight() and " (in a fight)" or ""))
	log[7] = nil
end

--- Out of a fight: your class's shield buff, read from the game. @return shield, id, aura or nil; state text
local function ReadBuff()
	local get = C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID
	if type(get) ~= "function" then
		return nil, nil, nil, "GetPlayerAuraBySpellID missing"
	end
	local _, cls = UnitClass("player")
	local counts = {}
	for _, s in ipairs(SHIELDS) do
		if s.class == cls then
			for _, id in ipairs(s.ids) do
				local a, st = Ask(get, id)
				counts[st] = (counts[st] or 0) + 1
				if st == "ok" and type(a) == "table" then
					return s, id, a, "found " .. s.name
				end
			end
		end
	end
	local parts = {}
	for k, n in pairs(counts) do
		parts[#parts + 1] = ("%s %d"):format(k, n)
	end
	return nil, nil, nil, "no shield buff (answers: " .. (#parts > 0 and table.concat(parts, ", ")
		or "your class has no shield in MH's list") .. ")"
end

local buffWhy = "not read yet"

--- Bring `active` up to date. Out of a fight the buff decides; in a fight the clock.
local function Refresh()
	local now = GetTime()
	-- ns.Aura's rule: a read is only believed when the game says auras are not secret now.
	local trusted = not InFight() and not (ns.Aura and ns.Aura.Trusted and not ns.Aura.Trusted())
	if trusted then
		local s, id, a, st = ReadBuff()
		buffWhy = st
		if s then
			local exp = a.expirationTime
			local dur = a.duration
			local ends = (type(exp) == "number" and not Secret(exp) and exp > 0) and exp or (now + s.dur)
			local full = (type(dur) == "number" and not Secret(dur) and dur > 0) and dur or s.dur
			local nm = (type(a.name) == "string" and not Secret(a.name)) and a.name or s.name
			active = { shield = s, id = id, name = nm, ends = ends, dur = full, from = "buff",
				started = active and active.started or now }
		elseif active and now - (active.started or 0) > 1.5 then
			-- (A cast that just landed may not have its buff yet: give it 1.5 s.)
			Note(active.name .. " gone (buff no longer on you)")
			active = nil
		end
	elseif not InFight() then
		buffWhy = "the game says auras are secret right now: the clock decides"
	else
		buffWhy = "in a fight: the game hides your own buffs, so the clock decides"
	end
	if active and now >= active.ends then
		Note(active.name .. " ran out (time)")
		active = nil
	end
end

local function Build()
	if bar then
		return bar
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverShield", UIParent)
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FSHIELD_SW" }) end -- right-click: switch this off
	f:SetSize(BAR_W + 2, 16)
	f:SetFrameStrata("MEDIUM")
	f:SetFrameLevel(20)
	local bg = f:CreateTexture(nil, "BACKGROUND")
	bg:SetColorTexture(0, 0, 0, 0.6)
	bg:SetAllPoints(f)
	local fill = f:CreateTexture(nil, "ARTWORK")
	fill:SetTexture(WHITE)
	fill:SetPoint("TOPLEFT", 1, -1)
	fill:SetPoint("BOTTOMLEFT", 1, 1)
	fill:SetWidth(BAR_W)
	f.fill = fill
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.text:SetPoint("LEFT", f, "LEFT", 5, 0)
	f.amount = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.amount:SetPoint("RIGHT", f, "RIGHT", -5, 0)
	f:EnableMouse(true)
	f:Hide()
	bar = f
	return f
end

local placedAt = "not placed"

local function Place(f)
	f:ClearAllPoints()
	local pf = rawget(_G, "PlayerFrame")
	if type(pf) == "table" and pf.IsVisible and pf:IsVisible() then
		f:SetPoint("TOP", pf, "BOTTOM", 20, 18)
		return "under the player frame"
	end
	f:SetPoint("CENTER", UIParent, "CENTER", 0, -170)
	return "fixed spot under the middle of the screen (the game's player frame is hidden, probably by another addon)"
end

--- The absorb amount on the right of the bar. Never compared: a plain number is shown as is, a secret one is only
--- handed to SetText (allowed or not: amountState says).
local function ShowAmount(f)
	local v, st = Ask(UnitGetTotalAbsorbs, "player")
	if st == "ok" and type(v) == "number" then
		f.amount:SetText(tostring(math.floor(v + 0.5)))
		amountState = "plain number " .. tostring(math.floor(v + 0.5))
	elseif st == "secret" then
		local ok = pcall(f.amount.SetText, f.amount, v)
		amountState = ok and "secret number, shown on the bar (the game allowed it)"
			or "secret number, the game refused it on the text"
		if not ok then
			f.amount:SetText("")
		end
	else
		f.amount:SetText("")
		amountState = "UnitGetTotalAbsorbs: " .. st
	end
end

local function Probe()
	if type(ns.db) ~= "table" or not active then
		return
	end
	local p = ns.db.foreverShieldProbe
	if type(p) ~= "table" then
		p = {}
		ns.db.foreverShieldProbe = p
	end
	p[InFight() and "inFight" or "outOfFight"] = {
		at = date and date("%Y-%m-%d %H:%M:%S") or "?",
		shield = active.name, from = active.from, left = math.floor((active.ends - GetTime()) * 10 + 0.5) / 10,
		amount = amountState, buff = buffWhy, log = log,
	}
end

local function Update()
	local forced = GetTime() < forceUntil
	if not ns.IsForeverShieldOn() and not forced then
		why = "switched off (Quiet helpers or /mh shield off)"
		if bar then
			bar:Hide()
		end
		return
	end
	Refresh()
	if not active and not forced then
		why = "no shield running — " .. buffWhy
		if bar then
			bar:Hide()
		end
		return
	end
	local f = Build()
	placedAt = Place(f)
	if active then
		local left = math.max(0, active.ends - GetTime())
		local c = active.shield.color
		-- Seconds in the client's own words (GlobalStrings SECONDS_ABBR "%d |4Sec:Sec;", GEMETEN 16 Dec 2026, Forever 71427).
		local secs = rawget(_G, "SECONDS_ABBR")
		local okS, st = pcall(string.format, type(secs) == "string" and secs or "%d s", math.floor(left + 0.5))
		f.text:SetText(active.name .. "  ·  " .. (okS and st or tostring(math.floor(left + 0.5))))
		f.fill:SetVertexColor(c[1], c[2], c[3], 0.75)
		f.fill:SetWidth(math.max(1, BAR_W * math.min(1, left / math.max(1, active.dur))))
		f.fill:Show()
		ShowAmount(f)
		Probe()
		why = forced and "test (/mh shield test) — " .. active.name or ("showing " .. active.name .. " (from your "
			.. (active.from == "cast" and "own cast" or "buff") .. ")")
	else
		f.text:SetText(ns:L("FSHIELD_NONE"))
		f.fill:Hide()
		ShowAmount(f)
		why = "test (/mh shield test) — no shield running; " .. buffWhy
	end
	f:Show()
end

local function StartTicker()
	if ticker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	ticker = C_Timer.NewTicker(0.2, function()
		Update()
		if not (bar and bar:IsShown()) then
			ticker:Cancel()
			ticker = nil
		end
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
pcall(ev.RegisterUnitEvent, ev, "UNIT_AURA", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_ABSORB_AMOUNT_CHANGED", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_SPELLCAST_SENT", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_SPELLCAST_SUCCEEDED", "player")
ev:SetScript("OnEvent", function(_, e, unit, a2, a3, a4)
	if e == "UNIT_SPELLCAST_SENT" then
		-- (unit, target name, castGUID, spellID): remember whether YOU were the target of a shield that can go on others.
		local spellID = a4
		if Secret(spellID) or not BY_ID[spellID] or not BY_ID[spellID].others then
			return
		end
		-- 28 Dec 2026: Forever gives the whole name here, first name + surname (GEMETEN, foreverRankLimit: 16 casts, all
		-- with a space). Only the first name was compared, so a shield on yourself by name was "someone else".
		local me, _, whole = UnitName("player"), nil, nil
		if ns.ForeverNamesOf then
			_, _, whole = ns.ForeverNamesOf("player")
		end
		if Secret(a2) then
			Note(BY_ID[spellID].name .. ": the target's name is secret, MH cannot tell if it was you")
			return
		end
		sentSelf[spellID] = (a2 == nil or a2 == "" or a2 == me or (whole and whole[a2])) and GetTime() or nil
		return
	end
	if e == "UNIT_SPELLCAST_SUCCEEDED" then
		local spellID = a3
		if Secret(spellID) then
			return
		end
		local s = BY_ID[spellID]
		if not s then
			return
		end
		if s.others then
			local t = sentSelf[spellID]
			sentSelf[spellID] = nil
			if not (t and GetTime() - t < 10) then
				Note(s.name .. " cast on someone else (or the target was not readable): not your shield")
				return
			end
		end
		local name = s.name
		if C_Spell and C_Spell.GetSpellName then
			local okN, nm = pcall(C_Spell.GetSpellName, spellID)
			if okN and type(nm) == "string" and not Secret(nm) and nm ~= "" then
				name = nm -- the client's own name, in the player's language
			end
		end
		active = { shield = s, id = spellID, name = name, ends = GetTime() + s.dur, dur = s.dur, from = "cast",
			started = GetTime() }
		Note(("%s cast (%d): %d s on the clock"):format(s.name, spellID, s.dur))
	end
	if not ns.IsForeverShieldOn() and GetTime() >= forceUntil then
		return
	end
	Update()
	if bar and bar:IsShown() then
		StartTicker()
	end
end)

function ns.SetForeverShield(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverShield = on and true or false
	Update()
	if bar and bar:IsShown() then
		StartTicker()
	end
end

--- /mh shield [test | on | off]
function ns.ForeverShieldSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverShield(arg == "on")
		print(P .. ns:L(arg == "on" and "FSHIELD_ON" or "FSHIELD_OFF"))
		return
	end
	if arg == "test" then
		forceUntil = GetTime() + 20
		Update()
		StartTicker()
		if C_Timer and C_Timer.After then
			C_Timer.After(20.5, Update)
		end
	else
		Update()
	end
	local shown = bar and bar:IsShown()
	print(P .. ("shield bar: %s — %s"):format(shown and "showing" or "hidden", why))
	local _, cls = UnitClass("player")
	print(("  switch %s; in a fight: %s; class %s"):format(ns.IsForeverShieldOn() and "on" or "off",
		tostring(InFight()), tostring(cls)))
	print("  buff: " .. buffWhy)
	print("  amount: " .. amountState)
	if active then
		print(("  running: %s, %.1f s left, from your %s"):format(active.name, math.max(0, active.ends - GetTime()),
			active.from == "cast" and "own cast" or "buff"))
	end
	if shown then
		print("  place: " .. placedAt)
	end
	for _, l in ipairs(log) do
		print("  " .. l)
	end
	print("  In a fight the game hides your buffs: a shield that breaks early stays on the bar until its time runs out.")
	print("  A reading with a shield is saved in foreverShieldProbe; /reload writes it. /mh shield test · /mh shield on|off")
end
