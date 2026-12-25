local _, ns = ...

--[[
	ForeverThreat.lua — WoW Forever: a small threat meter. Who in your group has how much threat on your target.
	Rob via Sparring 11-12 (11 Dec 2026), letterlijk: "nee maak hem maar" — about a threat meter like Scoutkin's (his
	screenshot: window "Threat", the target's name, per group member a bar in class colour with %, » at the one the monster
	attacks). Only the IDEA comes from Scoutkin_Kampf (GPL-3): no code.

	How (the game's own numbers): UnitDetailedThreatSituation(unit, "target") for player, pet, party1-4 (+ their pets) or
	raid1-40 -> isTanking, status, scaledPercentage, rawPercentage, threatValue. Sorted high to low; » = isTanking.
	Your own bar turns red at 90% or more while you are not the one it attacks (you are about to pull it).
	Secret values (12.x; Scoutkin's note of 21 Nov: in instances GUID and threat values can be secret): never compared;
	the window then says so in one line (FTHREAT_SECRET) instead of showing wrong numbers.

	When it shows (decision + reason: /mh threat):
	  - switch on (Quiet helpers, ns.db.foreverThreat ~= false; on by default),
	  - no other threat meter loaded (ThreatClassic2, Omen, Details_TinyThreat): then MH stays quiet,
	  - you are in a group, and your target is something you can attack.
	/mh threat show = show it now for 20 s on your real target, also alone or next to another meter (the same Update as
	in play; nothing is made up). /mh threat on|off = the switch.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local W, ROW_H, MAX_ROWS = 220, 16, 10
-- 11 Dec 2026 (day plan job 4, "netjes opzij gaan"): + Scoutkin_Kampf. GEMETEN in its toc (Rob's Forever AddOns folder):
-- "## Notes: Threat display, damage meter, nameplates and boss warnings". Only its name is checked; nothing of Scoutkin
-- (GPL) is used. Whether its threat display is on cannot be read: /mh threat names it, /mh threat show still shows ours.
local OTHER_METERS = { "ThreatClassic2", "Omen", "Details_TinyThreat", "Scoutkin_Kampf" }

local win
local why = "not checked yet"
local forceUntil = 0
local ticker

function ns.IsForeverThreatOn()
	return not (type(ns.db) == "table" and ns.db.foreverThreat == false)
end

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

local function OtherMeter()
	local fn = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
	if not fn then
		return nil
	end
	for _, name in ipairs(OTHER_METERS) do
		local ok, loaded = pcall(fn, name)
		if ok and loaded then
			return name
		end
	end
	return nil
end

local function Units()
	local out = { "player" }
	if UnitExists("pet") then
		out[#out + 1] = "pet"
	end
	if IsInRaid and IsInRaid() then
		out = {}
		for i = 1, 40 do
			local u = "raid" .. i
			if UnitExists(u) then
				out[#out + 1] = u
				if UnitExists(u .. "pet") then
					out[#out + 1] = u .. "pet"
				end
			end
		end
	elseif IsInGroup and IsInGroup() then
		for i = 1, 4 do
			local u = "party" .. i
			if UnitExists(u) then
				out[#out + 1] = u
				if UnitExists("partypet" .. i) then
					out[#out + 1] = "partypet" .. i
				end
			end
		end
	end
	return out
end

local function ClassColor(unit)
	local ok, _, token = pcall(UnitClass, unit)
	local c = ok and token and not Secret(token) and RAID_CLASS_COLORS and RAID_CLASS_COLORS[token]
	if c then
		return c.r, c.g, c.b
	end
	return 0.6, 0.6, 0.6 -- pets and unknown
end

--- The list for the current target. @return rows {name, pct, tanking, me, r,g,b}, secret(bool), targetName
local function Read()
	local rows, secret = {}, false
	if not UnitExists("target") then
		return rows, false, nil
	end
	local tname = UnitName("target")
	if Secret(tname) then
		tname = nil
	end
	for _, u in ipairs(Units()) do
		local ok, isTanking, _, scaled, _, value = pcall(UnitDetailedThreatSituation, u, "target")
		if ok and (Secret(isTanking) or Secret(scaled) or Secret(value)) then
			secret = true
		elseif ok and scaled ~= nil then
			local name = UnitName(u)
			if Secret(name) or not name then
				name = "?"
			end
			local r, g, b = ClassColor(u)
			rows[#rows + 1] = { name = name, pct = scaled, value = value or 0, tanking = isTanking and true or false,
				me = UnitIsUnit(u, "player"), r = r, g = g, b = b }
		end
	end
	table.sort(rows, function(a, b)
		if a.pct ~= b.pct then
			return a.pct > b.pct
		end
		return a.value > b.value
	end)
	return rows, secret, tname
end

--- Should the meter show now, and why (for /mh threat). The forced test skips only the group and other-meter gates.
local function Decide()
	local forced = GetTime() < forceUntil
	if not ns.IsForeverThreatOn() and not forced then
		return false, "switched off (Quiet helpers or /mh threat off)"
	end
	local other = OtherMeter()
	if other and not forced then
		return false, other .. " is loaded: that meter does the job, MH stays quiet"
	end
	if not (IsInGroup and IsInGroup()) and not forced then
		return false, "not in a group"
	end
	if not UnitExists("target") then
		return forced, "no target"
	end
	if not (UnitCanAttack and UnitCanAttack("player", "target")) then
		return forced, "your target is not something you can attack"
	end
	return true, forced and "test (/mh threat show)" or "in a group with an attackable target"
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverThreat", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FTHREAT_SW" }) end -- right-click: switch this off
	f:SetSize(W, 40)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.85)
	f:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	local pos = type(ns.db) == "table" and ns.db.foreverThreatPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -280, -60)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rp, x, y = self:GetPoint(1)
			ns.db.foreverThreatPos = { p, rp, x, y }
		end
	end)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.title:SetPoint("TOPLEFT", 8, -6)
	f.title:SetPoint("RIGHT", f, "RIGHT", -8, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)
	f.note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.note:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
	f.note:SetWidth(W - 16)
	f.note:SetJustifyH("LEFT")
	f.rows = {}
	for i = 1, MAX_ROWS do
		local bar = CreateFrame("StatusBar", nil, f)
		bar:SetSize(W - 16, ROW_H - 2)
		bar:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4 - (i - 1) * ROW_H)
		bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
		bar:SetMinMaxValues(0, 100)
		bar.bg = bar:CreateTexture(nil, "BACKGROUND")
		bar.bg:SetAllPoints()
		bar.bg:SetColorTexture(0, 0, 0, 0.4)
		bar.name = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		bar.name:SetPoint("LEFT", 3, 0)
		bar.name:SetPoint("RIGHT", bar, "RIGHT", -40, 0)
		bar.name:SetJustifyH("LEFT")
		bar.name:SetWordWrap(false)
		bar.pct = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		bar.pct:SetPoint("RIGHT", -3, 0)
		bar:Hide()
		f.rows[i] = bar
	end
	-- Shift+scroll = size, as every MH window; NOT RegisterMidnightDialogPopup: a meter beside the game must not join
	-- the one-window-at-a-time stack or close on Escape.
	if ns.MakeMidnightWindowScalable then
		ns.MakeMidnightWindowScalable(f, "MidnightHelperForeverThreat")
	end
	f:Hide()
	win = f
	return f
end

local function Update()
	local show, reason = Decide()
	why = reason
	if not show then
		if win then
			win:Hide()
		end
		return
	end
	local f = Build()
	local rows, secret, tname = Read()
	f.title:SetText(ns:L("FTHREAT_TITLE") .. (tname and (": " .. tname) or ""))
	local note
	if not UnitExists("target") then
		note = ns:L("FTHREAT_NOTARGET")
	elseif secret and #rows == 0 then
		note = ns:L("FTHREAT_SECRET")
	elseif #rows == 0 then
		note = ns:L("FTHREAT_EMPTY")
	end
	f.note:SetText(note or "")
	f.note:SetShown(note ~= nil)
	local n = 0
	for i = 1, MAX_ROWS do
		local bar, r = f.rows[i], rows[i]
		if r and not note then
			n = i
			bar:SetValue(math.max(0, math.min(100, r.pct)))
			if r.me and not r.tanking and r.pct >= 90 then
				bar:SetStatusBarColor(0.9, 0.15, 0.1) -- you are about to pull it
			else
				bar:SetStatusBarColor(r.r, r.g, r.b)
			end
			bar.name:SetText((r.tanking and "» " or "") .. r.name)
			bar.pct:SetText(("%d%%"):format(math.floor(r.pct + 0.5)))
			bar:Show()
		else
			bar:Hide()
		end
	end
	local h = 6 + (f.title:GetStringHeight() or 12) + 4
	if note then
		h = h + (f.note:GetStringHeight() or 12) + 6
	else
		h = h + n * ROW_H + 4
	end
	f:SetHeight(math.max(30, h))
	f:Show()
end

local function StartTicker()
	if ticker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	ticker = C_Timer.NewTicker(0.5, function()
		Update()
		local inFight = UnitAffectingCombat and UnitAffectingCombat("player")
		if not (win and win:IsShown()) and not inFight and GetTime() >= forceUntil then
			ticker:Cancel()
			ticker = nil
		end
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_TARGET_CHANGED", "UNIT_THREAT_LIST_UPDATE", "UNIT_THREAT_SITUATION_UPDATE",
	"GROUP_ROSTER_UPDATE", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event)
	Update()
	if event == "PLAYER_REGEN_DISABLED" or (win and win:IsShown()) then
		StartTicker()
	end
end)

function ns.SetForeverThreat(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverThreat = nil
	else
		ns.db.foreverThreat = false
	end
	Update()
end

--[[ 14 Dec 2026 (idea 1 of the 9 Forever ideas, Rob via Sparring 14-12: "Ehm, alle 9"; the idea from Forever Coop's
	TankWatch, no code): a tank alarm "a monster left the tank" needs the threat of EVERY monster around you, not only
	your target. Whether Forever gives that inside a dungeon is NOT measured (nameplate units, secret values there:
	Scoutkin's note above). So first a silent measurement, nothing on screen: /mh threat tankprobe reads every
	nameplate once a second for 30 s and keeps the counts + up to 30 samples in ns.db.foreverTankProbe (SavedVariables),
	then prints a summary. Rob runs it while tanking a pull in a dungeon; the build waits for that answer. ]]
local probe, probeTimer -- the timer stays out of `probe`: probe is saved in SavedVariables
local PROBE_TOKENS = { "target", "focus", "mouseover", "targettarget", "party1target", "party2target", "party3target",
	"party4target" }
local function ProbeTick()
	if not probe then
		return
	end
	local inst, itype = false, nil
	if IsInInstance then
		inst, itype = IsInInstance()
	end
	probe.inInstance, probe.instanceType = inst and true or false, itype
	probe.ticks = probe.ticks + 1
	for i = 1, 40 do
		local u = "nameplate" .. i
		if UnitExists(u) then
			local c = probe.counts
			c.plates = c.plates + 1
			local okA, attack = pcall(UnitCanAttack, "player", u)
			if okA and attack and not Secret(attack) then
				c.attackable = c.attackable + 1
				local okC, comb = pcall(UnitAffectingCombat, u)
				if okC and comb and not Secret(comb) then
					c.inCombat = c.inCombat + 1
				end
				local okT, isTanking, status = pcall(UnitDetailedThreatSituation, "player", u)
				local tState
				if not okT then
					tState = "error"
				elseif isTanking == nil and status == nil then
					tState = "nil"
				elseif Secret(isTanking) or Secret(status) then
					tState = "secret"
				else
					tState = "ok"
				end
				c["threat_" .. tState] = (c["threat_" .. tState] or 0) + 1
				local okU, onMe = pcall(UnitIsUnit, u .. "target", "player")
				local tgt = (not okU and "error") or (Secret(onMe) and "secret") or (UnitExists(u .. "target") and "ok" or "none")
				c["target_" .. tgt] = (c["target_" .. tgt] or 0) + 1
				if #probe.samples < 30 then
					probe.samples[#probe.samples + 1] = ("t%d %s: threat %s (tanking %s, status %s), target %s%s"):format(
						probe.ticks, u, tState, tState == "ok" and tostring(isTanking) or "-",
						tState == "ok" and tostring(status) or "-", tgt,
						(tgt == "ok" and onMe ~= nil and not Secret(onMe)) and (onMe and " = you" or " = not you") or "")
				end
			end
		end
	end
	-- 15 Dec 2026 (measurement 2, Rob via Sparring 15-12: "voor de volgende keer 2a"): the nameplate tokens were 100%
	-- secret in a dungeon, yet the threat meter showed bars there (UnitDetailedThreatSituation via "target"). So the same
	-- two questions through the other tokens, counted per token: threat ok / secret / nil / error (+ tanking yes/no when
	-- ok) and "does it attack you" ok / secret / none / error (+ = you / = not you when ok).
	for _, x in ipairs(PROBE_TOKENS) do
		if UnitExists(x) then
			local tc = probe.tokens[x]
			tc.seen = tc.seen + 1
			local okT, isTanking, status = pcall(UnitDetailedThreatSituation, "player", x)
			local tState = (not okT and "error") or ((isTanking == nil and status == nil) and "nil")
				or ((Secret(isTanking) or Secret(status)) and "secret") or "ok"
			tc["threat_" .. tState] = (tc["threat_" .. tState] or 0) + 1
			if tState == "ok" then
				local k = isTanking and "tanking_yes" or "tanking_no"
				tc[k] = (tc[k] or 0) + 1
			end
			local okU, onMe = pcall(UnitIsUnit, x .. "target", "player")
			local tgt = (not okU and "error") or (Secret(onMe) and "secret") or (UnitExists(x .. "target") and "ok" or "none")
			tc["target_" .. tgt] = (tc["target_" .. tgt] or 0) + 1
			if tgt == "ok" then
				local k = onMe and "onMe_yes" or "onMe_no"
				tc[k] = (tc[k] or 0) + 1
			end
			if #probe.tokenSamples < 60 then
				probe.tokenSamples[#probe.tokenSamples + 1] = ("t%d %s: threat %s (tanking %s, status %s), target %s%s"):format(
					probe.ticks, x, tState, tState == "ok" and tostring(isTanking) or "-",
					tState == "ok" and tostring(status) or "-", tgt,
					tgt == "ok" and (onMe and " = you" or " = not you") or "")
			end
		end
	end
	-- And the player's overall threat state, without a monster.
	local okS, sit = pcall(UnitThreatSituation, "player")
	local sState = (not okS and "error") or (sit == nil and "nil") or (Secret(sit) and "secret") or ("ok_" .. tostring(sit))
	probe.overall[sState] = (probe.overall[sState] or 0) + 1
	if probe.ticks >= 30 then
		probe.done = date and date("%Y-%m-%d %H:%M") or true
		-- One line per token that was seen (silence rule: the summary says what was measured, also when it was nothing).
		for _, x in ipairs(PROBE_TOKENS) do
			local tc = probe.tokens[x]
			if tc.seen > 0 then
				print(("  %s: seen %d; threat ok %d (tanking %d) / secret %d / nil %d / error %d; target ok %d (= you %d) / secret %d / none %d"):format(
					x, tc.seen, tc.threat_ok or 0, tc.tanking_yes or 0, tc.threat_secret or 0, tc.threat_nil or 0,
					tc.threat_error or 0, tc.target_ok or 0, tc.onMe_yes or 0, tc.target_secret or 0, tc.target_none or 0))
			end
		end
		local parts = {}
		for k, v in pairs(probe.overall) do
			parts[#parts + 1] = k .. " " .. v
		end
		table.sort(parts)
		print("  your threat state (no monster): " .. (#parts > 0 and table.concat(parts, ", ") or "nothing"))
		local c = probe.counts
		print(P .. ("tank probe done (%s): %d ticks, nameplates %d, attackable %d, in combat %d; threat ok %d / secret %d / nil %d / error %d; their target ok %d / secret %d / none %d. Saved in SavedVariables (foreverTankProbe): /reload, then send the file."):format(
			probe.inInstance and ("in " .. tostring(probe.instanceType)) or "outside an instance", probe.ticks, c.plates,
			c.attackable, c.inCombat, c.threat_ok or 0, c.threat_secret or 0, c.threat_nil or 0, c.threat_error or 0,
			c.target_ok or 0, c.target_secret or 0, c.target_none or 0))
		if probeTimer then
			probeTimer:Cancel()
		end
		probeTimer = nil
		probe = nil
	end
end

local function StartTankProbe()
	if probe then
		print(P .. "tank probe already running (" .. probe.ticks .. "/30 s).")
		return
	end
	probe = { ticks = 0, counts = { plates = 0, attackable = 0, inCombat = 0 }, samples = {}, started = date and date("%Y-%m-%d %H:%M"),
		version = 2, tokens = {}, tokenSamples = {}, overall = {} }
	for _, x in ipairs(PROBE_TOKENS) do
		probe.tokens[x] = { seen = 0 }
	end
	if type(ns.db) == "table" then
		ns.db.foreverTankProbe = probe -- the same table: it fills while it runs
	end
	probeTimer = C_Timer.NewTicker(1, ProbeTick)
	print(P .. "tank probe: 30 s, reading every nameplate once a second. Tank a pull now (best in a dungeon). Nothing shows on screen.")
end

--------------------------------------------------------------------------------
-- Tank alarm (16 Dec 2026). Rob via Sparring 16-12, verbatim: "beide ja" (on the advice after tank probe 2).
-- GEMETEN (Rob's foreverTankProbe, dungeon, 16 Dec 11:43): only the token "target" gives threat (28 of 29 readable:
-- tanking true 21x, false 7x, status 3/2/0); nameplates, partyNtarget, targettarget and mouseover are nil or secret,
-- and "is its target me" is secret everywhere. So the alarm watches YOUR OWN target only:
--   status 3 -> 2 = "you are losing it"   (the client's own words COMBAT_THREAT_DECREASE_2 "Losing Threat")
--   status 2/3 -> 0/1 = "it is not on you" (COMBAT_THREAT_DECREASE_1 "Changed Target!")
-- GEMETEN in Forever DB2 GlobalStrings 71427: those two strings and the nameplate option UNIT_NAMEPLATES_THREAT_DISPLAY
-- "Aggro Display" with UNIT_NAMEPLATES_THREAT_DISPLAY_HEALTHBAR_COLOR "Health Bar Color" (the tip for the other enemies).
-- Only for a tank; off until the player chooses (Rob: new things are asked first, the New choices card, NewChoices.lua).
-- The alert goes through ns.FireAccessibleAlert (text in the middle + the raid warning sound); /mh threat alarm test
-- uses the same Fire(). /mh threat alarm = the decision and why (silence rule).
--------------------------------------------------------------------------------
local alarmWhy, alarmLast, alarmPrev, alarmTicker = "not checked yet", nil, nil, nil

local function Client(key, fallback)
	local v = rawget(_G, key)
	return (type(v) == "string" and v ~= "") and v or fallback
end

--- nil = not chosen yet (off), true / false = the player's choice.
function ns.ForeverTankAlarmChoice()
	if type(ns.db) ~= "table" then
		return nil
	end
	return ns.db.foreverTankAlarm
end

function ns.IsForeverTankAlarmOn()
	return type(ns.db) == "table" and ns.db.foreverTankAlarm == true
end

--- Is this character a tank? true / false, and why.
function ns.ForeverIsTank()
	if UnitGroupRolesAssigned then
		local ok, r = pcall(UnitGroupRolesAssigned, "player")
		if ok and not Secret(r) and r == "TANK" then
			return true, "group role Tank"
		end
	end
	local _, token = UnitClass("player")
	-- Warrior: Protection is tree 3 (AFGELEID from the tree order Arms, Fury, Protection). Since 25 Dec 2026
	-- ForeverMainStats has a tank row for it too; this check stays for its own reason text.
	if token == "WARRIOR" and ns.GetForeverDirection then
		local okD, band = pcall(ns.GetForeverDirection)
		if okD and band == 3 then
			return true, "Warrior, direction Protection"
		end
	end
	if token and ns.ForeverStatDef then
		local okS, _, role = pcall(ns.ForeverStatDef, token)
		if okS and role == "tank" then
			return true, "direction: tank (Protection Paladin or Feral as a bear)"
		end
	end
	return false, "not a tank (no Tank group role, no tank direction)"
end

--- The tip for the enemies MH cannot see: the game's own nameplate option, in this client's words.
function ns.ForeverTankAlarmTip()
	return ns:L("FTANKALARM_TIP_FMT"):format(Client("UNIT_NAMEPLATES_THREAT_DISPLAY", "Aggro Display"),
		Client("UNIT_NAMEPLATES_THREAT_DISPLAY_HEALTHBAR_COLOR", "Health Bar Color"))
end

--- The one door to the screen, for the real alarm and for /mh threat alarm test.
local function Fire(kind)
	local msg = kind == "losing" and Client("COMBAT_THREAT_DECREASE_2", "Losing Threat")
		or Client("COMBAT_THREAT_DECREASE_1", "Changed Target!")
	local fired = ns.FireAccessibleAlert and ns.FireAccessibleAlert(msg, true, 1.5)
	alarmLast = { kind = kind, at = GetTime(), fired = fired and true or false }
end

local function AlarmTick()
	if not ns.IsForeverTankAlarmOn() then
		alarmWhy = ns.ForeverTankAlarmChoice() == nil and "not chosen yet, so off (the New choices card asks tanks)"
			or "switched off (/mh threat alarm on)"
		alarmPrev = nil
		return
	end
	local tank, tw = ns.ForeverIsTank()
	if not tank then
		alarmWhy, alarmPrev = tw, nil
		return
	end
	local okC, can = pcall(UnitCanAttack, "player", "target")
	if not UnitExists("target") or not okC or Secret(can) or not can then
		alarmWhy, alarmPrev = "no enemy targeted", nil
		return
	end
	local ok, _, status = pcall(UnitDetailedThreatSituation, "player", "target")
	if not ok or Secret(status) or type(status) ~= "number" then
		alarmWhy = "the threat on your target is not readable now (" .. (not ok and "error" or (Secret(status) and "secret"
			or "nil")) .. "): silent"
		return
	end
	if alarmPrev and alarmPrev >= 3 and status == 2 then
		Fire("losing")
	elseif alarmPrev and alarmPrev >= 2 and status <= 1 then
		Fire("lost")
	end
	alarmPrev = status
	alarmWhy = ("watching your target (threat status %d; 3 = firmly on you)"):format(status)
end

do
	local aev = CreateFrame("Frame")
	aev:RegisterEvent("PLAYER_REGEN_DISABLED")
	aev:RegisterEvent("PLAYER_REGEN_ENABLED")
	aev:RegisterEvent("PLAYER_TARGET_CHANGED")
	aev:SetScript("OnEvent", function(_, event)
		alarmPrev = nil -- a new target or a new fight: only a drop on the same target counts
		if event == "PLAYER_REGEN_DISABLED" then
			if ns.IsForeverTankAlarmOn() and not alarmTicker and C_Timer and C_Timer.NewTicker then
				alarmTicker = C_Timer.NewTicker(0.25, AlarmTick)
			end
			AlarmTick()
		elseif event == "PLAYER_REGEN_ENABLED" then
			if alarmTicker then
				alarmTicker:Cancel()
				alarmTicker = nil
			end
		end
	end)
end

function ns.SetForeverTankAlarm(on)
	if type(ns.db) == "table" then
		ns.db.foreverTankAlarm = on and true or false
	end
	if not on and alarmTicker then
		alarmTicker:Cancel()
		alarmTicker = nil
	end
	alarmPrev = nil
end

local function AlarmSlash(sub)
	if sub == "on" or sub == "off" then
		ns.SetForeverTankAlarm(sub == "on")
		print(P .. ns:L(sub == "on" and "FTANKALARM_ON" or "FTANKALARM_OFF"))
		if sub == "on" then
			print(P .. ns.ForeverTankAlarmTip())
		end
		return
	end
	if sub == "test" then
		Fire("losing")
		print(P .. "tank alarm test: \"" .. Client("COMBAT_THREAT_DECREASE_2", "Losing Threat")
			.. "\" through the same door as the real alarm" .. (alarmLast and alarmLast.fired and "" or " (it waited: another alert was just shown)"))
		return
	end
	if sub == "reset" then
		if type(ns.db) == "table" then
			ns.db.foreverTankAlarm = nil
		end
		print(P .. "tank alarm: back to \"not chosen yet\" (off); /mh new shows the card again for a tank.")
		return
	end
	AlarmTick()
	local c = ns.ForeverTankAlarmChoice()
	local tank, tw = ns.ForeverIsTank()
	print(P .. ("tank alarm: %s — %s"):format(ns.IsForeverTankAlarmOn() and "on" or "off", alarmWhy))
	print(("  choice: %s; tank: %s (%s); watching in a fight: %s"):format(c == nil and "not chosen yet" or tostring(c),
		tank and "yes" or "no", tw, alarmTicker and "yes" or "no"))
	if alarmLast then
		print(("  last alarm: %s, %.0f s ago%s"):format(alarmLast.kind == "losing" and "losing it" or "not on you",
			GetTime() - alarmLast.at, alarmLast.fired and "" or " (not shown: another alert was just up)"))
	else
		print("  last alarm: none since the /reload")
	end
	print("  " .. ns.ForeverTankAlarmTip())
	print("  /mh threat alarm on|off|test|reset")
end

--------------------------------------------------------------------------------
-- Party target probe (16 Dec 2026, Party Target Master idea 2; Rob via Sparring 16-12: "beide ja"). ONLY a measurement:
-- for party1-4target, once a second for 30 s: does it exist, is UnitName readable / secret / nil, is GetRaidTargetIndex
-- readable / secret, in or out of a fight. And: does a FontString show the name when it is secret (SetText of the
-- value itself, never compared or joined)? A small box at the top of the screen shows the four names for those 30 s,
-- so Rob can SEE it. Everything goes to ns.db.foreverPartyTargetProbe (/reload writes it to disk).
--------------------------------------------------------------------------------
local ptProbe, ptTimer, ptBox

local function Kind(v)
	-- Secret first: even `v == nil` must not touch a secret value.
	if Secret(v) then
		return "secret"
	end
	if v == nil then
		return "nil"
	end
	return "ok"
end

local function PtBox()
	if ptBox then
		return ptBox
	end
	local f = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	f:SetSize(260, 98)
	f:SetPoint("TOP", UIParent, "TOP", 0, -120)
	f:SetFrameStrata("HIGH")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
	f:SetBackdropColor(0, 0, 0, 0.7)
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.head:SetPoint("TOP", 0, -6)
	f.head:SetText("MH probe: party targets (30 s)")
	f.rows = {}
	for i = 1, 4 do
		local label = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		label:SetPoint("TOPLEFT", 8, -8 - i * 18)
		label:SetText("party" .. i .. "target:")
		local val = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		val:SetPoint("LEFT", label, "RIGHT", 6, 0)
		val:SetWidth(160)
		val:SetJustifyH("LEFT")
		f.rows[i] = val
	end
	f:Hide()
	ptBox = f
	return f
end

local function PtTick()
	local pr = ptProbe
	if not pr then
		return
	end
	pr.ticks = pr.ticks + 1
	local fight = InCombatLockdown and InCombatLockdown() and "fight" or "calm"
	local box = PtBox()
	for i = 1, 4 do
		local u = "party" .. i .. "target"
		local c = pr.units[u]
		local okE, ex = pcall(UnitExists, u)
		local exists = okE and not Secret(ex) and ex and true or false
		if exists then
			local okN, name = pcall(UnitName, u)
			local nk = okN and Kind(name) or "error"
			c[fight .. "_name_" .. nk] = (c[fight .. "_name_" .. nk] or 0) + 1
			local okR, ri = pcall(GetRaidTargetIndex, u)
			local rk = okR and Kind(ri) or "error"
			c[fight .. "_icon_" .. rk] = (c[fight .. "_icon_" .. rk] or 0) + 1
			-- Show it: SetText with the value itself (a secret is never compared or joined to other text).
			local okT = okN and nk ~= "nil" and pcall(box.rows[i].SetText, box.rows[i], name)
			c["settext_" .. (okT and "ok" or "failed")] = (c["settext_" .. (okT and "ok" or "failed")] or 0) + 1
			if not okT then
				box.rows[i]:SetText(nk)
			end
			if #pr.samples < 40 then
				pr.samples[#pr.samples + 1] = ("t%d %s %s: name %s, icon %s, SetText %s"):format(pr.ticks, fight, u, nk, rk,
					okT and "ok" or "failed")
			end
		else
			c[fight .. "_none"] = (c[fight .. "_none"] or 0) + 1
			box.rows[i]:SetText("-")
		end
	end
	if pr.ticks >= 30 then
		if ptTimer then
			ptTimer:Cancel()
		end
		ptTimer = nil
		pr.done = date and date("%Y-%m-%d %H:%M")
		box:Hide()
		print(P .. "party target probe done. Did you see the names in the box? Tell us, then /reload (foreverPartyTargetProbe).")
		ptProbe = nil
	end
end

local function StartPartyTargetProbe()
	if ptProbe then
		print(P .. "party target probe already running (" .. ptProbe.ticks .. "/30 s).")
		return
	end
	ptProbe = { ticks = 0, units = {}, samples = {}, started = date and date("%Y-%m-%d %H:%M") }
	for i = 1, 4 do
		ptProbe.units["party" .. i .. "target"] = {}
	end
	if type(ns.db) == "table" then
		ns.db.foreverPartyTargetProbe = ptProbe -- the same table: it fills while it runs
	end
	PtBox():Show()
	ptTimer = C_Timer.NewTicker(1, PtTick)
	print(P .. "party target probe: 30 s, once a second. Best in a group, first out of a fight, then in one. A small box at the top shows what the game gives.")
end

--- /mh threat [show | on | off | tankprobe | alarm … | partyprobe]
function ns.ForeverThreatSlash(arg)
	arg = (arg or ""):lower()
	if arg == "tankprobe" then
		StartTankProbe()
		return
	end
	if arg == "partyprobe" then
		StartPartyTargetProbe()
		return
	end
	local sub = arg:match("^alarm%s*(.*)$")
	if sub then
		AlarmSlash(sub)
		return
	end
	if arg == "on" or arg == "off" then
		ns.SetForeverThreat(arg == "on")
		print(P .. (arg == "on" and ns:L("FTHREAT_ON") or ns:L("FTHREAT_OFF")))
		return
	end
	if arg == "show" then
		forceUntil = GetTime() + 20
		Update()
		StartTicker()
		print(P .. ns:L("FTHREAT_SHOWN"))
		return
	end
	Update()
	local rows, secret = Read()
	print(P .. ("threat meter: %s — %s"):format(win and win:IsShown() and "showing" or "hidden", why))
	print(("  switch %s; other meter loaded: %s; in group: %s; target: %s"):format(
		ns.IsForeverThreatOn() and "on" or "off", tostring(OtherMeter() or "none"),
		tostring(IsInGroup and IsInGroup() or false), tostring(UnitExists("target") and UnitName("target") or "none")))
	print(("  %d unit(s) with threat on your target; secret values seen: %s"):format(#rows, secret and "yes" or "no"))
	print("  /mh threat show = show it now for 20 s · /mh threat on|off · /mh threat tankprobe = 30 s measurement for the tank alarm")
end
