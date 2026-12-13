local _, ns = ...

--[[
	ForeverPull.lua — WoW Forever: a pull light on top of your target's nameplate (else the target frame). Green = you can take it, orange = careful,
	red = risky. Hover it for the WHY, one line per reason.
	Rob via Sparring 11-12 (11 Dec 2026), letterlijk: "1, 2 en 7." (job 1 of Sparring's idea list: "pull-stoplicht").
	Only the IDEA comes from Scoutkin's PullCheck (GPL-3): no code, no data. MH only asks Scoutkin, through its public
	module switch (Pfadfinder.ModulAn("pull_check")), whether its own light is on: then MH steps aside.

	The rules (all from the client, our own thresholds):
	  - level: target 3+ levels above you or "??" = red; 1-2 above = orange.
	  - kind: world boss = red; elite = red alone, orange in a group; rare = orange.
	  - enemies close to you: hostile, alive, not a player, not your target, on an enemy nameplate and within ~28 yd
	    (CheckInteractDistance index 4). 1 = orange, 2+ = red. Enemy nameplates off = MH cannot count; the tooltip says so.
	  - your health: under 35% = red, under 60% = orange. Your mana (mana users only): under 25% = orange.
	  The light takes the worst colour of all reasons.

	When it shows (decision + reason: /mh pull):
	  - switch on (Quiet helpers, ns.db.foreverPull == true; OFF by default since 12 Dec 2026, see IsForeverPullOn),
	  - Scoutkin's own pull check is not on,
	  - you are NOT in a fight (in a fight the game decides, not a forecast),
	  - your target is a living monster you can attack (not a player, not someone else's tapped mob).
	Secret values (12.x): never compared; a secret level or kind = no light, and /mh pull says why.
	/mh pull test = show it now for 20 s on your real target, also next to Scoutkin or with the switch off (the same
	Update as in play; nothing is made up). /mh pull on|off = the switch.
	Nameplate unit tokens, GetNamePlateForUnit("target"), CheckInteractDistance on hostile units and TargetFrame's place on Forever are NOT measured in
	the Forever client (AFGELEID from the classic API); /mh pull prints what it found.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local WHITE = "Interface\\Buttons\\WHITE8x8"
local GREEN, ORANGE, RED = 1, 2, 3
local COLOR = {
	[GREEN] = { 0.25, 0.9, 0.3 },
	[ORANGE] = { 1, 0.6, 0.1 },
	[RED] = { 1, 0.2, 0.15 },
}
local WORD = { [GREEN] = "FPULL_GREEN", [ORANGE] = "FPULL_ORANGE", [RED] = "FPULL_RED" }

local lamp
local why = "not checked yet"
local forceUntil = 0
local lastLevel, lastReasons = nil, {}
local ticker

-- 12 Dec 2026 (Rob via Sparring 12-12, letterlijk: "Kan je dat standaard uitzetten als mensen dat krijgen, en dat we
-- gewoon een melding gaan maken van: 'Hey, dit is nieuw. Wil je het aan of wil je het uit hebben?'"): OFF by default.
-- On = ns.db.foreverPull == true (set by the switch, /mh pull on, or the New choices card). Before this, "on" was
-- stored as nil, so a player who switched it on cannot be told apart from the default; the light was never released.
function ns.IsForeverPullOn()
	return type(ns.db) == "table" and ns.db.foreverPull == true
end

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

--- A call that may fail or return a secret: nil then.
local function Safe(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, v = pcall(fn, ...)
	if not ok or Secret(v) then
		return nil
	end
	return v
end

--- Scoutkin's own pull light: on? Asks its public switch; Scoutkin loaded but the answer unreadable = assume on.
local function ScoutkinPull()
	local fn = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
	local loaded = fn and Safe(fn, "Scoutkin")
	if not loaded then
		return false, "Scoutkin not loaded"
	end
	local W = rawget(_G, "Pfadfinder")
	if type(W) == "table" and type(W.ModulAn) == "function" then
		local ok, on = pcall(W.ModulAn, "pull_check")
		if ok then
			return on and true or false, "Scoutkin's pull check is " .. (on and "on" or "off")
		end
	end
	return true, "Scoutkin is loaded, its pull check switch could not be read (assumed on)"
end

local function InGroup()
	return (IsInGroup and IsInGroup()) or (IsInRaid and IsInRaid()) or false
end

--- Enemies close to you. @return count or nil (cannot count), reasonKey when nil
local function EnemiesClose()
	local cv = GetCVar and Safe(GetCVar, "nameplateShowEnemies")
	if cv ~= nil and tostring(cv) ~= "1" then
		return nil, "FPULL_R_NOPLATES"
	end
	if not (C_NamePlate and C_NamePlate.GetNamePlates and CheckInteractDistance) then
		return nil, "FPULL_R_NOCOUNT"
	end
	local ok, plates = pcall(C_NamePlate.GetNamePlates)
	if not ok or type(plates) ~= "table" then
		return nil, "FPULL_R_NOCOUNT"
	end
	local n = 0
	for _, plate in ipairs(plates) do
		local u = plate and (plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit))
		if type(u) == "string" and Safe(UnitExists, u) and not Safe(UnitIsUnit, u, "target")
			and not Safe(UnitIsPlayer, u) and not Safe(UnitIsDead, u) and Safe(UnitCanAttack, "player", u)
			and not Safe(UnitIsTapDenied, u) then
			local reaction = Safe(UnitReaction, u, "player")
			if type(reaction) == "number" and reaction <= 3 and Safe(CheckInteractDistance, u, 4) then
				n = n + 1
			end
		end
	end
	return n
end

--- The verdict on the current target. @return level (GREEN/ORANGE/RED) or nil, reasons {text...}, whyNot
local function Judge()
	local reasons = {}
	local function Add(lvl, key, ...)
		reasons[#reasons + 1] = { lvl = lvl, text = select("#", ...) > 0 and ns:L(key):format(...) or ns:L(key) }
	end
	local tl = Safe(UnitLevel, "target")
	local pl = Safe(UnitLevel, "player")
	local cls = Safe(UnitClassification, "target")
	if type(tl) ~= "number" or type(pl) ~= "number" or type(cls) ~= "string" then
		return nil, reasons, "the game keeps the target's level or kind secret (or it could not be read)"
	end
	-- level
	if tl < 0 then
		Add(RED, "FPULL_R_SKULL")
	elseif tl - pl >= 3 then
		Add(RED, "FPULL_R_HIGHER", tl, tl - pl)
	elseif tl - pl >= 1 then
		Add(ORANGE, "FPULL_R_HIGHER", tl, tl - pl)
	else
		Add(GREEN, "FPULL_R_LEVELOK", tl)
	end
	-- kind
	local group = InGroup()
	if cls == "worldboss" then
		Add(RED, "FPULL_R_BOSS")
	elseif cls == "elite" or cls == "rareelite" then
		if group then
			Add(ORANGE, "FPULL_R_ELITE_GROUP")
		else
			Add(RED, "FPULL_R_ELITE")
		end
	elseif cls == "rare" then
		Add(ORANGE, "FPULL_R_RARE")
	end
	-- enemies close to you
	local n, noKey = EnemiesClose()
	if n == nil then
		reasons[#reasons + 1] = { lvl = nil, text = ns:L(noKey) }
	elseif n >= 2 then
		Add(RED, "FPULL_R_ADDS", n)
	elseif n == 1 then
		Add(ORANGE, "FPULL_R_ADD1")
	else
		Add(GREEN, "FPULL_R_NOADDS")
	end
	-- your health and mana
	local hp, hpMax = Safe(UnitHealth, "player"), Safe(UnitHealthMax, "player")
	if type(hp) == "number" and type(hpMax) == "number" and hpMax > 0 then
		local pct = math.floor(hp / hpMax * 100 + 0.5)
		if pct < 35 then
			Add(RED, "FPULL_R_HP", pct)
		elseif pct < 60 then
			Add(ORANGE, "FPULL_R_HP", pct)
		end
	end
	local ptype = Safe(UnitPowerType, "player")
	if ptype == 0 then
		local mp, mpMax = Safe(UnitPower, "player", 0), Safe(UnitPowerMax, "player", 0)
		if type(mp) == "number" and type(mpMax) == "number" and mpMax > 0 then
			local pct = math.floor(mp / mpMax * 100 + 0.5)
			if pct < 25 then
				Add(ORANGE, "FPULL_R_MANA", pct)
			end
		end
	end
	local worst = GREEN
	for _, r in ipairs(reasons) do
		if r.lvl and r.lvl > worst then
			worst = r.lvl
		end
	end
	return worst, reasons
end

--- Should the light show now, and why (for /mh pull). The forced test skips only the switch and Scoutkin gates.
local function Decide()
	local forced = GetTime() < forceUntil
	if not ns.IsForeverPullOn() and not forced then
		return false, "switched off (Quiet helpers or /mh pull off)"
	end
	local sk, skWhy = ScoutkinPull()
	if sk and not forced then
		return false, skWhy .. ": that light does the job, MH stays quiet"
	end
	if not Safe(UnitExists, "target") then
		return false, "no target"
	end
	if Safe(UnitAffectingCombat, "player") or (InCombatLockdown and InCombatLockdown()) then
		return false, "you are in a fight: the game decides now, not a forecast"
	end
	if Safe(UnitIsDead, "target") then
		return false, "your target is dead"
	end
	if Safe(UnitIsPlayer, "target") then
		return false, "your target is a player"
	end
	if not Safe(UnitCanAttack, "player", "target") then
		return false, "your target is not something you can attack"
	end
	if Safe(UnitIsTapDenied, "target") then
		return false, "someone else already fights your target"
	end
	return true, forced and "test (/mh pull test)" or "a monster you can attack, out of a fight"
end

local function Round(f, t)
	pcall(function()
		local m = f:CreateMaskTexture()
		m:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
		m:SetAllPoints(t)
		t:AddMaskTexture(m)
	end)
end

local function ShowTip(self)
	if not (GameTooltip and lastLevel) then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	local c = COLOR[lastLevel]
	GameTooltip:SetText(ns:L(WORD[lastLevel]), c[1], c[2], c[3])
	for _, r in ipairs(lastReasons) do
		local rc = r.lvl and COLOR[r.lvl] or { 0.7, 0.7, 0.7 }
		GameTooltip:AddLine("• " .. r.text, rc[1], rc[2], rc[3], true)
	end
	GameTooltip:AddLine(ns:L("FPULL_TIP_FOOT"), 0.5, 0.5, 0.5, true)
	GameTooltip:Show()
end

local function Build()
	if lamp then
		return lamp
	end
	-- Parent UIParent, only ANCHORED to TargetFrame: a frame that a secure unit frame does not parent stays unprotected.
	local f = CreateFrame("Frame", "MidnightHelperForeverPull", UIParent)
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FPULL_SW" }) end -- right-click: switch this off
	f:SetSize(16, 16)
	f:SetFrameStrata("MEDIUM")
	f:SetFrameLevel(20)
	local rim = f:CreateTexture(nil, "ARTWORK", nil, 1)
	rim:SetTexture(WHITE)
	rim:SetVertexColor(0.05, 0.04, 0.03, 0.9)
	rim:SetAllPoints(f)
	Round(f, rim)
	local fill = f:CreateTexture(nil, "ARTWORK", nil, 2)
	fill:SetTexture(WHITE)
	fill:SetPoint("TOPLEFT", 2, -2)
	fill:SetPoint("BOTTOMRIGHT", -2, 2)
	Round(f, fill)
	f.fill = fill
	f.word = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.word:SetPoint("LEFT", f, "RIGHT", 3, 0)
	f:EnableMouse(true)
	f:SetScript("OnEnter", ShowTip)
	f:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f:Hide()
	lamp = f
	return f
end

--- Where the light sits. Rob, 11 Dec 2026, letterlijk: "die hangt midden in mijn scherm, terwijl ik hem eigenlijk dan
--- liever bovenop mijn target heb." So: 1) on top of your target's nameplate (it walks along with the monster, so you
--- see WHICH one you judge); 2) no nameplate showing -> above the game's target frame; 3) only then a fixed spot.
--- The plate moves by itself; NAME_PLATE_UNIT_ADDED/REMOVED re-place it (a recycled plate never keeps the lamp).
local function Place(f)
	f:ClearAllPoints()
	local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and Safe(C_NamePlate.GetNamePlateForUnit, "target")
	if type(plate) == "table" and plate.IsVisible and plate:IsVisible()
		and pcall(f.SetPoint, f, "BOTTOM", plate, "TOP", -8, 2) then
		return "on top of your target's nameplate"
	end
	f:ClearAllPoints()
	local cv = GetCVar and Safe(GetCVar, "nameplateShowEnemies")
	local noPlate = (cv ~= nil and tostring(cv) ~= "1")
		and "your target has no nameplate: enemy nameplates are off (V, or the game's options)"
		or "your target has no nameplate showing (too far, or behind you)"
	local tf = rawget(_G, "TargetFrame")
	if type(tf) == "table" and tf.IsVisible and tf:IsVisible() then
		f:SetPoint("BOTTOMLEFT", tf, "TOPLEFT", 12, -6)
		return "above the target frame — " .. noPlate
	end
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 180)
	return "fixed spot above the middle of the screen — " .. noPlate
		.. ", and the game's target frame is hidden (probably by another addon)"
end

local placedAt = "not placed"

local function Update()
	local show, reason = Decide()
	why = reason
	if not show then
		lastLevel, lastReasons = nil, {}
		if lamp then
			lamp:Hide()
		end
		return
	end
	local lvl, reasons, whyNot = Judge()
	lastLevel, lastReasons = lvl, reasons
	if not lvl then
		why = whyNot
		if lamp then
			lamp:Hide()
		end
		return
	end
	local f = Build()
	placedAt = Place(f)
	local c = COLOR[lvl]
	f.fill:SetVertexColor(c[1], c[2], c[3], 1)
	f.word:SetText(ns:L(WORD[lvl]))
	f.word:SetTextColor(c[1], c[2], c[3])
	f:Show()
	if GameTooltip and GameTooltip:IsOwned(f) then
		ShowTip(f)
	end
end

-- Enemies walk in and out of range and you walk too: while there is a target, look again every second.
local function StartTicker()
	if ticker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	ticker = C_Timer.NewTicker(1, function()
		Update()
		if not Safe(UnitExists, "target") then
			ticker:Cancel()
			ticker = nil
		end
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD",
	"NAME_PLATE_UNIT_ADDED", "NAME_PLATE_UNIT_REMOVED", "GROUP_ROSTER_UPDATE", "PLAYER_LEVEL_UP" }) do
	pcall(ev.RegisterEvent, ev, e)
end
pcall(ev.RegisterUnitEvent, ev, "UNIT_HEALTH", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_LEVEL", "target")
ev:SetScript("OnEvent", function(_, e)
	Update()
	-- A removed plate may still answer GetNamePlateForUnit during its own event: look again next frame.
	if e == "NAME_PLATE_UNIT_REMOVED" and C_Timer and C_Timer.After then
		C_Timer.After(0, Update)
	end
	if Safe(UnitExists, "target") then
		StartTicker()
	end
end)

function ns.SetForeverPull(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverPull = true
	else
		ns.db.foreverPull = false
	end
	Update()
end

--- /mh pull [test | on | off]
function ns.ForeverPullSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverPull(arg == "on")
		print(P .. (arg == "on" and ns:L("FPULL_ON") or ns:L("FPULL_OFF")))
		return
	end
	if arg == "test" then
		forceUntil = GetTime() + 20
		Update()
		StartTicker()
		if C_Timer and C_Timer.After then
			C_Timer.After(20.5, Update)
		end
		print(P .. ns:L(lamp and lamp:IsShown() and "FPULL_SHOWN" or "FPULL_TEST_NONE"))
		print("  " .. why)
		return
	end
	Update()
	local shown = lamp and lamp:IsShown()
	print(P .. ("pull light: %s — %s"):format(shown and ("showing " .. ns:L(WORD[lastLevel])) or "hidden", why))
	local _, skWhy = ScoutkinPull()
	print(("  switch %s; %s; in group: %s; target: %s"):format(ns.IsForeverPullOn() and "on" or "off", skWhy,
		tostring(InGroup()), tostring(Safe(UnitName, "target") or "none")))
	if shown then
		print("  place: " .. placedAt)
	end
	for _, r in ipairs(lastReasons) do
		print(("  [%s] %s"):format(r.lvl == RED and "red" or r.lvl == ORANGE and "orange" or r.lvl == GREEN and "green"
			or "info", r.text))
	end
	print("  /mh pull test = show it now for 20 s on your target · /mh pull on|off")
end
