local _, ns = ...

--[[
	ForeverProc.lua — WoW Forever: a large icon while you have a proc, with the seconds left under it.
	Rob via Sparring 02-01, 2 Jan 2027: "Ik volg je advies. Maak er wat echt van." OFF by default until Rob likes it.
	Why: the game shows a proc only as a small icon between all your other buffs; new players miss it.

	How: one Blizzard AuraContainer per proc, filtered on the buff's spell id. The engine fills and empties it, also in a
	fight, where MH cannot read your buffs (GEMETEN 2 Jan 2027, Rob's Druid: every buff secret, reading gives nil). So MH
	never KNOWS that you have a proc: no sound and no link with What to press.
	Without the buff there is nothing: Blizzard hides the slot frame when no buff matches (read in their source, branch
	forever: Blizzard_CustomAuraButton.lua ApplyVisibility, no exception for a fight), and everything we draw — icon, edge,
	number — is a child of that slot.

	The frame that holds the containers may be protected in a fight: it is only built, shown, hidden, moved and sized
	outside one. The example for placing it is a separate frame on UIParent, which may always be hidden.
	Measurement before this: ForeverProcProbe.lua (/mh proctest).

	/mh proc            what it does and why you see nothing
	/mh proc on|off     the switch (Quiet helpers)
	/mh proc move       the example: drag it, Shift+scroll = size (also part of /mh move)
	/mh proc reset      back to the standard place and size
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local CELL, GAP, TEXT_H = 44, 12, 22
local DEF_X, DEF_Y = 0, 140

-- { buff id, seen = true when Rob saw it in the game }. Ids, names and texts: wago DB2 1.60.1.71619 (2 Jan 2027).
-- Only procs whose own text says they change your NEXT spell or ability, or make a button usable. Left out on purpose:
-- buffs that only make you stronger for a while (Flurry, Enrage, Vengeance, Redoubt, Spirit Tap, Quick Shots, Quick
-- Strikes, Focused Casting, Nature's Grace, Elemental Devastation): nothing to press, and some are up all the time.
-- Also left out: Poised (1328826, 1328827), which comes at full Energy outside a fight; and the second Fingers of Frost
-- buff (400669), which has the flag "hidden" in the DB2, where 400670 has not.
local PROCS = {
	MAGE = { { 400589 }, { 12536 }, { 400625 }, { 400670 } }, -- Missile Barrage, Clearcasting, Heating Up, Fingers of Frost
	WARLOCK = { { 17941 }, { 440873 } }, -- Shadow Trance, Decimation
	WARRIOR = { { 1289681 }, { 402975 } }, -- Bloodthrill, Victorious (after a kill: Victory Rush can be used)
	PALADIN = { { 437063 } }, -- Infusion of Light
	HUNTER = { { 1310726 }, { 415407 } }, -- Expose Prey, Rapid Killing
	ROGUE = { { 14143 }, { 1329285 } }, -- Remorseless, Boot Knife
	PRIEST = { { 1284536 } }, -- Holy Purpose
	SHAMAN = { { 16246 }, { 408505 } }, -- Clearcasting, Maelstrom Weapon
	DRUID = { { 16870, seen = true }, { 408255 } }, -- Clearcasting (seen 2 Jan 2027), Eclipse
}

local holder, sample
local cells = {} -- { id, seen, container, state }
local active = false -- the containers are running
local buildWhy = "not built yet (the switch is off)"
local waiting = false -- a change that has to wait for the end of the fight

local function InFight()
	return (InCombatLockdown and InCombatLockdown()) and true or false
end

local function Class()
	local ok, _, token = pcall(UnitClass, "player")
	return ok and token or "UNKNOWN"
end

local function SpellName(id)
	local ok, n = pcall(C_Spell and C_Spell.GetSpellName or function() end, id)
	return ok and type(n) == "string" and not (issecretvalue and issecretvalue(n)) and n or tostring(id)
end

local function SpellIcon(id)
	local ok, t = pcall(C_Spell and C_Spell.GetSpellTexture or function() end, id)
	return ok and t or 136170 -- 136170 = the icon of Clearcasting (DB2)
end

function ns.IsForeverProcOn()
	return type(ns.db) == "table" and ns.db.foreverProc == true
end

--------------------------------------------------------------------------------
-- Drawing
--------------------------------------------------------------------------------

--- Icon with a dark edge and the number under it. Everything hangs on `parent`, so it goes when `parent` goes.
local function Draw(parent)
	local edge = parent:CreateTexture(nil, "BACKGROUND")
	edge:SetPoint("TOPLEFT", -2, 2)
	edge:SetPoint("BOTTOMRIGHT", 2, -2)
	edge:SetColorTexture(1, 0.82, 0.1, 0.95)
	local icon = parent:CreateTexture(nil, "ARTWORK")
	icon:SetAllPoints()
	icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	local time = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	time:SetPoint("TOP", parent, "BOTTOM", 0, -4)
	local count = parent:CreateFontString(nil, "OVERLAY", "NumberFontNormalLarge")
	count:SetPoint("BOTTOMRIGHT", -2, 2)
	return icon, time, count
end

--- Called by Blizzard's container with the slot frame (hidden by the engine while you do not have the buff).
local function Paint(cell, spot)
	return function(slot)
		if slot.EnableMouse then
			pcall(slot.EnableMouse, slot, false)
		end
		local canvas = CreateFrame("Frame", nil, slot)
		canvas:SetAllPoints(spot)
		canvas:EnableMouse(false)
		local icon, time, count = Draw(canvas)
		local okI, whyI = pcall(slot.SetIcon, slot, icon)
		local okT, whyT = pcall(slot.SetDurationText, slot, time)
		if not okT then
			okT, whyT = pcall(slot.SetDurationText, slot, time, {})
		end
		-- Stacks (Heating Up, Maelstrom Weapon): only a number above 1 is shown. Optional: no number if it is refused.
		local okC = slot.SetApplicationCount and (pcall(slot.SetApplicationCount, slot, count)
			or pcall(slot.SetApplicationCount, slot, count, {}))
		cell.state = ("ready (icon %s, seconds %s, stacks %s)"):format(okI and "ok" or ("refused: " .. tostring(whyI)),
			okT and "ok" or ("refused: " .. tostring(whyT)), okC and "ok" or "no")
	end
end

local function Spot(parent, i)
	local s = CreateFrame("Frame", nil, parent)
	s:SetSize(CELL, CELL)
	s:SetPoint("TOPLEFT", parent, "TOPLEFT", (i - 1) * (CELL + GAP), 0)
	return s
end

local function BuildCell(i, p)
	local cell = { id = p[1], seen = p.seen }
	cells[i] = cell
	local spot = Spot(holder, i)
	local okC, c = pcall(CreateFrame, "AuraContainer", nil, spot, "CustomAuraContainerTemplate")
	if not okC or not c then
		cell.state = "no container: " .. tostring(c)
		return
	end
	if not (c.SetUnit and c.AddAuraSlot and c.SetEnabled) then
		cell.state = "container without SetUnit/AddAuraSlot/SetEnabled"
		return
	end
	pcall(c.SetAllPoints, c, spot)
	pcall(c.SetUnit, c, "player")
	cell.state = "slot made, not painted yet"
	local okS, why = pcall(c.AddAuraSlot, c, "mhProcIcon" .. i, "HELPFUL",
		{ initializeFrame = Paint(cell, spot), candidateFilters = { includeSpellIDs = { [p[1]] = true } } })
	if not okS then
		cell.state = "AddAuraSlot refused: " .. tostring(why)
		return
	end
	cell.container = c
end

--------------------------------------------------------------------------------
-- Place and size
--------------------------------------------------------------------------------

local function Place()
	local pos = type(ns.db) == "table" and ns.db.foreverProcPos
	holder:SetScale(type(ns.db) == "table" and tonumber(ns.db.foreverProcScale) or 1)
	holder:ClearAllPoints()
	if type(pos) == "table" and pos[1] then
		holder:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		holder:SetPoint("CENTER", UIParent, "CENTER", DEF_X, DEF_Y)
	end
end

local dragging = false

local function DragStart()
	if holder and not InFight() then
		dragging = true
		holder:StartMoving()
	end
end

local function DragStop()
	if not (holder and dragging) or InFight() then
		return
	end
	dragging = false
	holder:StopMovingOrSizing()
	local p, _, rp, x, y = holder:GetPoint()
	if p and type(ns.db) == "table" then
		ns.db.foreverProcPos = { p, rp, x, y }
	end
end

local function Build()
	if holder then
		return true
	end
	local list = PROCS[Class()]
	if not list then
		buildWhy = "no procs known for class " .. tostring(Class())
		return false
	end
	if not (C_AddOns and C_AddOns.LoadAddOn) then
		buildWhy = "C_AddOns.LoadAddOn is missing"
		return false
	end
	pcall(C_AddOns.LoadAddOn, "Blizzard_AuraContainer")
	holder = CreateFrame("Frame", "MidnightHelperForeverProc", UIParent)
	holder:SetSize(#list * CELL + (#list - 1) * GAP, CELL + TEXT_H)
	holder:SetFrameStrata("MEDIUM")
	holder:SetClampedToScreen(true)
	holder:SetMovable(true)
	holder:EnableMouse(false) -- clicks go through to the game; the example takes the mouse
	Place()
	for i, p in ipairs(list) do
		BuildCell(i, p)
	end
	buildWhy = "built"
	return true
end

--------------------------------------------------------------------------------
-- The example, for placing it without a proc
--------------------------------------------------------------------------------

local function HideSample()
	if sample and sample:IsShown() then
		sample:Hide()
	end
end

local function BuildSample()
	if sample then
		return sample
	end
	local f = CreateFrame("Frame", nil, UIParent)
	f:Hide()
	f:SetAllPoints(holder)
	f:SetFrameStrata("FULLSCREEN_DIALOG")
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", DragStart)
	f:SetScript("OnDragStop", DragStop)
	f:SetScript("OnHide", DragStop) -- hidden while dragging: let go and keep the place
	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(_, delta)
		if not IsShiftKeyDown() or InFight() or type(ns.db) ~= "table" then
			return
		end
		local s = math.max(0.5, math.min(3, (holder:GetScale() or 1) + (delta > 0 and 0.1 or -0.1)))
		ns.db.foreverProcScale = s
		holder:SetScale(s)
		f.content:SetScale(s)
	end)
	-- The pictures follow the size; the words and the button keep theirs.
	f.content = CreateFrame("Frame", nil, f)
	f.content:SetPoint("TOPLEFT", f, "TOPLEFT")
	f.content:SetSize(holder:GetWidth(), holder:GetHeight())
	for i, cell in ipairs(cells) do
		local icon, time = Draw(Spot(f.content, i))
		icon:SetTexture(SpellIcon(cell.id))
		time:SetText("12")
	end
	f.label = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.label:SetPoint("BOTTOM", f, "TOP", 0, 8)
	f.done = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.done:SetSize(80, 24)
	f.done:SetPoint("TOP", f, "BOTTOM", 0, -6)
	f.done:SetScript("OnClick", function()
		ns.ForeverProcPlace(false)
	end)
	sample = f
	return f
end

--- own = our own example (drag it, with words and Done); otherwise only pictures under the box of /mh move.
local function ShowSample(own)
	local f = BuildSample()
	f.content:SetScale(holder:GetScale() or 1)
	f.label:SetText(ns:L("FPROC_SAMPLE"))
	f.done:SetText(ns:L("MOVE_BAR_DONE"))
	if ns.FitButtonToText then
		ns.FitButtonToText(f.done, 80, 160)
	end
	f.label:SetShown(own)
	f.done:SetShown(own)
	f:EnableMouse(own)
	f:EnableMouseWheel(own)
	f:SetFrameStrata(own and "FULLSCREEN_DIALOG" or "DIALOG")
	f:Show()
end

--------------------------------------------------------------------------------
-- On and off
--------------------------------------------------------------------------------

--- Makes the screen match the switch. Outside a fight only. @return true when it is done
local function Apply()
	local want = ns.IsForeverProcOn()
	if InFight() then
		waiting = want ~= active
		return not waiting
	end
	waiting = false
	if want then
		if not Build() then
			return false
		end
		-- /mh move finds the drag scripts here; without them it skips this one (switched off).
		holder:SetScript("OnDragStart", DragStart)
		holder:SetScript("OnDragStop", DragStop)
		holder:Show()
	elseif holder then
		HideSample()
		holder:SetScript("OnDragStart", nil)
		holder:SetScript("OnDragStop", nil)
		holder:Hide()
	end
	for _, cell in ipairs(cells) do
		local c = cell.container
		if c then
			if want then
				pcall(c.Show, c)
			end
			pcall(c.SetEnabled, c, want)
			if want and c.UpdateAllAuras then
				pcall(c.UpdateAllAuras, c)
			end
		end
	end
	active = want and holder ~= nil
	return true
end

function ns.SetForeverProc(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverProc = on and true or nil
	Apply()
	if waiting then
		print(PREFIX .. ns:L("FPROC_AFTER_FIGHT"))
	end
end

--- The example under the box of /mh move (MoveMode.lua, `preview`).
function ns.ForeverProcPreview(on)
	if on then
		if active and not InFight() then
			ShowSample(false)
		end
	else
		HideSample()
	end
end

--- The button "Place the proc icon" and /mh proc move. on = nil: the other way round.
function ns.ForeverProcPlace(on)
	local shown = sample ~= nil and sample:IsShown()
	if on == nil then
		on = not shown
	end
	if not on then
		HideSample()
		if shown then
			print(PREFIX .. ns:L("FPROC_MOVE_DONE"))
		end
		return
	end
	if InFight() then
		print(PREFIX .. ns:L("MOVE_NOT_IN_COMBAT"))
		return
	end
	if ns.IsMoveModeOn and ns.IsMoveModeOn() then
		return -- /mh move already shows it
	end
	if not ns.IsForeverProcOn() then
		ns.SetForeverProc(true)
		if ns.ForeverOverviewRefreshIfShown then
			pcall(ns.ForeverOverviewRefreshIfShown)
		end
	end
	if active then
		ShowSample(true)
		print(PREFIX .. ns:L("FPROC_MOVE_ON"))
	else
		print(PREFIX .. "proc icon: " .. buildWhy)
	end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_DISABLED" then
		HideSample()
	elseif event == "PLAYER_ENTERING_WORLD" or waiting then
		Apply()
	end
end)

--------------------------------------------------------------------------------
-- /mh proc
--------------------------------------------------------------------------------

--- Is the buff on you? Only answerable outside a fight.
local function OnYou(id)
	if InFight() then
		return "the game hides your buffs from addons in a fight, MH cannot say"
	end
	if not (C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID) then
		return "this client has no way to ask"
	end
	local ok, a = pcall(C_UnitAuras.GetPlayerAuraBySpellID, id)
	if not ok or (issecretvalue and issecretvalue(a)) then
		return "the game does not say"
	end
	return a == nil and "not on you now, so no icon" or "on you now: you should see the icon"
end

local function Report()
	local on = ns.IsForeverProcOn()
	local why
	if not on then
		why = active and "switched off, goes away right after this fight" or "nothing on screen: switched off (Quiet helpers or /mh proc on)"
	elseif active then
		why = "running: the icon only shows while you have one of the procs below"
	elseif waiting then
		why = "nothing on screen: it starts right after this fight"
	else
		why = "nothing on screen: " .. buildWhy
	end
	print(PREFIX .. ("proc icon %s (%s): %s."):format(on and "ON" or "OFF", Class(), why))
	local list = PROCS[Class()] or {}
	for i, p in ipairs(list) do
		print(("  %s (%d): %s; %s; %s"):format(SpellName(p[1]), p[1], cells[i] and cells[i].state or "no slot yet", OnYou(p[1]),
			p.seen and "seen working in the game" or "not seen working in the game yet"))
	end
	print("  Most procs need a talent or a trainer spell: without it the icon never comes. MH cannot see whether an icon is on"
		.. " your screen, only whether its slot is ready.")
	local pos = type(ns.db) == "table" and ns.db.foreverProcPos
	print(("  place: %s, size %.1f; example: %s"):format(type(pos) == "table" and "chosen by you" or "standard",
		type(ns.db) == "table" and tonumber(ns.db.foreverProcScale) or 1, sample and sample:IsShown() and "on screen" or "off"))
	local get = C_CVar and C_CVar.GetCVar or GetCVar
	local ok, cv = pcall(get, "cooldownViewerEnabled")
	print(("  Blizzard's Cooldown Manager: %s (when on, it may show the same proc too)"):format(ok and cv == "1" and "on"
		or ok and cv == "0" and "off" or "unknown"))
	print("  /mh proc move = an example you can drag · /mh proc on|off · /mh proc reset")
end

--- /mh proc [on | off | move | reset]
function ns.ForeverProcSlash(arg)
	arg = (arg or ""):lower()
	if type(ns.db) ~= "table" then
		print(PREFIX .. "proc icon: my settings are not loaded yet.")
	elseif arg == "on" or arg == "off" then
		ns.SetForeverProc(arg == "on")
		if not waiting then
			print(PREFIX .. ns:L(arg == "on" and "FPROC_ON" or "FPROC_OFF"))
		end
		if ns.ForeverOverviewRefreshIfShown then
			pcall(ns.ForeverOverviewRefreshIfShown)
		end
	elseif arg == "move" then
		ns.ForeverProcPlace()
	elseif arg == "reset" then
		if InFight() then
			print(PREFIX .. ns:L("MOVE_NOT_IN_COMBAT"))
			return
		end
		ns.db.foreverProcPos, ns.db.foreverProcScale = nil, nil
		if holder then
			Place()
			if sample then
				sample.content:SetScale(1)
			end
		end
		print(PREFIX .. "proc icon: back to the standard place and size.")
	else
		Report()
	end
end
