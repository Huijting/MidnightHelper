local _, ns = ...

--[[
	ForeverPartyPanel.lua — WoW Forever: a small group panel. One row per group member (you + party1-4): name in class
	colour and role. Left-click = target that member. Right-click = your dispel on them (Shift+right-click = your second
	dispel, for the classes that have two). Blizzard's own red edge shows when a member carries something you can remove.

	Rob, 12 Nov 2026 (via sparring, choice verbatim): "A, eerst klein" — rows, click = target, right-click = dispel, the
	game's red edge; NO stop-spell button (that is option B, maybe step 2); off by default, behind a switch.
	Why a new small file and not PartyTargets.lua: that one leans on DispelHelper.lua and the spec APIs, retail only.
	The lessons are copied, not the code paths:
	  - the click buttons are SecureActionButtons on UIParent with NO scripts (a script taints them: ADDON_ACTION_FORBIDDEN
	    TargetUnit, PartyTargets 24 Aug 2026), placed over the rows by hand, out of combat only;
	  - their visibility follows the unit through RegisterUnitWatch (secure, so it also works in a fight);
	  - the red edge is Blizzard's AuraContainer (CustomAuraContainerTemplate, filter HARMFUL|RAID), order SetUnit ->
	    AddAuraSlot -> Show -> SetEnabled; our artwork sits on a canvas PARENTED to the slot (so the engine shows and
	    hides it with the aura) but ANCHORED to our row and without mouse (so it never covers the click).
	Measured for Forever (ForeverPartyProbe, Rob's group 12 Nov 2026, 5 fights): names/class/role readable in combat,
	aura reading refused in combat, the AuraContainer builds, secure buttons build. NOT measured: whether the red edge
	really lights up in Forever (needs a dispellable debuff in a group) — that is what Rob's dungeon test is for.
	Dispel spells: names and ids from ns.FOREVER_SPELL_IDS (wago DB2 wowf, measured); which class has which is only used
	as an order — IsPlayerSpell decides, so a wrong guess there costs nothing.
	/mh partytargets = on/off; /mh partytargets check = what MH sees and why.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local ROWS = 5
local UNITS = { "player", "party1", "party2", "party3", "party4" }
local W, ROW_H, HEAD_H, PAD = 220, 24, 20, 6
local FILTER = "HARMFUL|RAID"

-- First = right-click, second = Shift+right-click. Order only; known-or-not comes from the client.
local DISPELS = {
	PALADIN = { { "Cleanse", "Purify" } },
	PRIEST = { { "Dispel Magic" }, { "Abolish Disease", "Cure Disease" } },
	DRUID = { { "Remove Curse" }, { "Abolish Poison", "Cure Poison" } },
	SHAMAN = { { "Cure Poison" }, { "Cure Disease" } },
	MAGE = { { "Remove Lesser Curse" } },
}

local panel
local buttons, glows = {}, {}
local glowWhy -- why there is no red edge (nil = containers built)
local pending = false -- a change that had to wait for the end of a fight

local function Enabled()
	return ns.db and ns.db.foreverPartyPanel == true
end

-- 15 Dec 2026 (Rob via Sparring 15-12: "Kan ik er ook voor kiezen om ons groep-paneeltje ook te zien als ik alleen
-- ben"): a second switch, off by default. Alone, only your own row shows (party1-4 do not exist; RegisterUnitWatch).
local function SoloOn()
	return ns.db and ns.db.foreverPartyPanelSolo == true
end

local function Known(id)
	if IsPlayerSpell then
		local ok, k = pcall(IsPlayerSpell, id)
		if ok and k then
			return true
		end
	end
	if IsSpellKnown then
		local ok, k = pcall(IsSpellKnown, id)
		if ok and k then
			return true
		end
	end
	return false
end

--- Highest known rank among the names of one slot, or nil.
local function BestOf(names)
	local IDS = ns.FOREVER_SPELL_IDS or {}
	for _, name in ipairs(names) do
		local ids = IDS[name] or {}
		for i = #ids, 1, -1 do
			if Known(ids[i]) then
				return ids[i], name
			end
		end
	end
	return nil
end

--- @return first id, first name, second id, second name
local function MyDispels()
	local _, cls = UnitClass("player")
	local slots = DISPELS[cls or ""] or {}
	local a, an, b, bn
	if slots[1] then
		a, an = BestOf(slots[1])
	end
	if slots[2] then
		b, bn = BestOf(slots[2])
	end
	return a, an, b, bn
end

local function InCombat()
	return InCombatLockdown and InCombatLockdown()
end

--------------------------------------------------------------------------------
-- Red edge (Blizzard's AuraContainer)
--------------------------------------------------------------------------------
local function RowTop(i)
	return -(HEAD_H + PAD + (i - 1) * ROW_H)
end

local function PaintSlot(slot)
	local f, idx = slot, nil
	for _ = 1, 6 do
		f = f and f.GetParent and f:GetParent()
		if f and f._mhForeverRow then
			idx = f._mhForeverRow
			break
		end
	end
	if slot.EnableMouse then
		pcall(slot.EnableMouse, slot, false)
	end
	local canvas = CreateFrame("Frame", nil, slot)
	if idx and panel then
		canvas:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD - 2, RowTop(idx))
		canvas:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -PAD + 2, RowTop(idx))
		canvas:SetHeight(ROW_H)
		canvas:SetFrameLevel(math.max(canvas:GetFrameLevel(), panel:GetFrameLevel() + 8))
	else
		canvas:SetAllPoints(slot)
	end
	canvas:EnableMouse(false)
	local wash = canvas:CreateTexture(nil, "OVERLAY", nil, 1)
	wash:SetAllPoints()
	wash:SetColorTexture(0.62, 0.010, 0.006, 0.55)
	for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
		local bar = canvas:CreateTexture(nil, "OVERLAY", nil, 2)
		bar:SetColorTexture(1, 0.12, 0.025, 1)
		if side == "TOP" or side == "BOTTOM" then
			bar:SetHeight(2)
			bar:SetPoint(side .. "LEFT", canvas, side .. "LEFT", 0, 0)
			bar:SetPoint(side .. "RIGHT", canvas, side .. "RIGHT", 0, 0)
		else
			bar:SetWidth(2)
			bar:SetPoint("TOP" .. side, canvas, "TOP" .. side, 0, 0)
			bar:SetPoint("BOTTOM" .. side, canvas, "BOTTOM" .. side, 0, 0)
		end
	end
end

local function BuildGlow(i)
	if glows[i] or glowWhy or not panel then
		return
	end
	if not (C_AddOns and C_AddOns.LoadAddOn) then
		glowWhy = "C_AddOns.LoadAddOn missing"
		return
	end
	pcall(C_AddOns.LoadAddOn, "Blizzard_AuraContainer")
	if not (AuraUtil and AuraUtil.IsValidFilterString) then
		glowWhy = "AuraUtil.IsValidFilterString missing"
		return
	end
	local okF, valid = pcall(AuraUtil.IsValidFilterString, FILTER)
	if not okF or valid ~= true then
		glowWhy = "filter rejected"
		return
	end
	local okC, c = pcall(CreateFrame, "AuraContainer", nil, panel, "CustomAuraContainerTemplate")
	if not okC or not c then
		glowWhy = "CustomAuraContainerTemplate: " .. tostring(c)
		return
	end
	c._mhForeverRow = i
	pcall(c.SetPoint, c, "TOPLEFT", panel, "TOPLEFT", PAD - 2, RowTop(i))
	pcall(c.SetPoint, c, "TOPRIGHT", panel, "TOPRIGHT", -PAD + 2, RowTop(i))
	pcall(c.SetHeight, c, ROW_H)
	if not (c.SetUnit and c.AddAuraSlot and c.SetEnabled) then
		glowWhy = "AuraContainer is missing SetUnit/AddAuraSlot/SetEnabled"
		return
	end
	-- One fixed unit per row (you, party1-4): never rebound, so never SetEnabled(false) (that clears the artwork).
	pcall(c.SetUnit, c, UNITS[i])
	local okS = pcall(c.AddAuraSlot, c, "mhForeverDispel", FILTER, { initializeFrame = PaintSlot })
	if not okS then
		glowWhy = "AddAuraSlot failed"
		return
	end
	pcall(c.Show, c)
	pcall(c.SetEnabled, c, true)
	if c.UpdateAllAuras then
		pcall(c.UpdateAllAuras, c)
	end
	glows[i] = c
end

--------------------------------------------------------------------------------
-- Click buttons (secure, NO scripts)
--------------------------------------------------------------------------------
-- 15 Dec 2026 (Rob via Sparring 15-12: "dat ik daar gewoon met mijn rechtermuisknop snel op kan drukken, zodat hij dan
-- de juiste kiest curse of poison"): for these classes right-click is ONE macro with both dispels, first the curse
-- one, then the poison one. Auras cannot be read in a fight and attributes cannot change there (header r.18-19), so
-- the game has to pick: the idea is that the first /cast fails without a global cooldown when there is no curse, and
-- the second line then runs. NOT MEASURED in Forever: if a dispel with nothing to remove still casts, the second line
-- is blocked (then right-click only removes curses, and Shift+right-click stays the poison one). Only the Druid now:
-- the Priest's Dispel Magic and the Shaman's poison/disease pair wait for that test. To undo: remove DRUID here.
local SMART_RIGHT = { DRUID = true }
local smartWhy = "not built yet"

local function ClientSpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	if GetSpellInfo then
		local ok, n = pcall(GetSpellInfo, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return nil
end

local function ApplyDispels()
	if InCombat() then
		pending = true
		return
	end
	local a, _, b = MyDispels()
	local _, cls = UnitClass("player")
	local an, bn = a and ClientSpellName(a), b and ClientSpellName(b)
	local smart = SMART_RIGHT[cls or ""] and an and bn
	smartWhy = (not SMART_RIGHT[cls or ""] and "not for your class (only the Druid for now)")
		or (not (an and bn) and "you do not know both dispels yet") or "on: one right-click tries both dispels"
	for i = 1, ROWS do
		local btn = buttons[i]
		if btn then
			if smart then
				btn:SetAttribute("type2", "macro")
				btn:SetAttribute("spell2", nil)
				btn:SetAttribute("macrotext2", ("/cast [@%s] %s\n/cast [@%s] %s"):format(UNITS[i], an, UNITS[i], bn))
			else
				btn:SetAttribute("type2", a and "spell" or nil)
				btn:SetAttribute("spell2", a)
				btn:SetAttribute("macrotext2", nil)
			end
			btn:SetAttribute("shift-type2", b and "spell" or nil)
			btn:SetAttribute("shift-spell2", b)
		end
	end
end

local function MakeButton(i)
	local b = CreateFrame("Button", "MidnightHelperForeverPartyClick" .. i, UIParent, "SecureActionButtonTemplate")
	b:SetFrameStrata("DIALOG")
	b:RegisterForClicks("AnyUp", "AnyDown")
	b:SetAttribute("*type1", "target")
	b:SetAttribute("unit", UNITS[i])
	b:SetSize(W - PAD * 2, ROW_H)
	local hl = b:CreateTexture(nil, "HIGHLIGHT") -- drawn by the engine on hover; no script
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.12)
	b:Hide()
	buttons[i] = b
	return b
end

--- Put the buttons over the rows. Out of combat only (secure frames).
local function PlaceButtons()
	if InCombat() or not panel then
		pending = true
		return
	end
	local s = (panel:GetEffectiveScale() or 1) / (UIParent:GetEffectiveScale() or 1)
	local left, top = panel:GetLeft(), panel:GetTop()
	for i = 1, ROWS do
		local b = buttons[i]
		if b and left and top then
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", (left + PAD) * s, (top + RowTop(i)) * s)
			b:SetSize((W - PAD * 2) * s, ROW_H * s)
		end
	end
end

local function SetButtonsLive(on)
	if InCombat() then
		pending = true
		return
	end
	-- Only rows that are shown get a live button: someone who joins in a fight gets row AND button after it.
	local shown = (panel and panel._mhRowsShown) or ROWS
	for i = 1, ROWS do
		local b = buttons[i]
		if b then
			if on and i <= shown then
				RegisterUnitWatch(b)
			else
				UnregisterUnitWatch(b)
				b:Hide()
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Panel
--------------------------------------------------------------------------------
local function RoleText(unit)
	if not UnitGroupRolesAssigned then
		return ""
	end
	local ok, r = pcall(UnitGroupRolesAssigned, unit)
	if not ok or type(r) ~= "string" or (issecretvalue and issecretvalue(r)) or r == "NONE" then
		return ""
	end
	return _G[r] or r -- the client's own TANK / HEALER / DAMAGER text
end

local function RefreshRows()
	if not panel then
		return
	end
	for i = 1, ROWS do
		local u = UNITS[i]
		local row = panel.rows[i]
		local okE, ex = pcall(UnitExists, u)
		if okE and ex == true then
			local okN, name = pcall(UnitName, u)
			local okC, _, cls = pcall(UnitClass, u)
			local nameOk = okN and type(name) == "string" and not (issecretvalue and issecretvalue(name))
			local col = okC and cls and not (issecretvalue and issecretvalue(cls)) and RAID_CLASS_COLORS and RAID_CLASS_COLORS[cls]
			row.name:SetText(nameOk and name or "?")
			if col then
				row.name:SetTextColor(col.r, col.g, col.b)
			else
				row.name:SetTextColor(1, 1, 1)
			end
			row.role:SetText(RoleText(u))
			row:SetAlpha(1)
		else
			row.name:SetText("-")
			row.name:SetTextColor(0.5, 0.5, 0.5)
			row.role:SetText("")
			row:SetAlpha(0.5)
		end
	end
end

--- Anchor by the TOP-LEFT corner, so a change of height moves only the bottom edge (Rob, 12 Nov 2026, via sparring:
--- "Ja, doe dat" — the panel as tall as the group). Offsets are in the panel's own scale, like GetLeft/GetTop.
local function PinTopLeft()
	if not panel or InCombat() then
		return
	end
	local l, t = panel:GetLeft(), panel:GetTop()
	if l and t then
		panel:ClearAllPoints()
		panel:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l, t)
	end
end

local function SavePos()
	if not (panel and ns.db) then
		return
	end
	PinTopLeft()
	local p, _, rp, x, y = panel:GetPoint()
	ns.db.foreverPartyPanelPos = { p, rp, x, y, panel:GetScale() }
end

--- How many rows: you plus the party members that exist now (party1-4 fill up in order).
local function MemberCount()
	local n = 1
	for i = 2, ROWS do
		local ok, ex = pcall(UnitExists, UNITS[i])
		if ok and ex == true then
			n = i
		end
	end
	return n
end

--- The panel as tall as the group. Out of combat only: the click buttons cannot follow in a fight.
local function FitToGroup()
	if not panel or InCombat() then
		pending = true
		return
	end
	PinTopLeft()
	local n = MemberCount()
	panel:SetHeight(HEAD_H + PAD * 2 + n * ROW_H)
	for i = 1, ROWS do
		panel.rows[i]:SetShown(i <= n)
	end
	panel._mhRowsShown = n
end

local function Build()
	if panel then
		return panel
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverParty", UIParent, "BackdropTemplate")
	f:SetSize(W, HEAD_H + PAD * 2 + ROWS * ROW_H)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetBackdrop({
		bgFile = "Interface\\Buttons\\WHITE8x8",
		edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = false, edgeSize = 12,
		insets = { left = 3, right = 3, top = 3, bottom = 3 },
	})
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.85)
	f:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	local pos = ns.db and ns.db.foreverPartyPanelPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
		if pos[5] then
			f:SetScale(pos[5])
		end
	else
		f:SetPoint("LEFT", UIParent, "LEFT", 40, 80)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	-- Drag by the title strip (the rows are covered by the click buttons). Not in combat: the buttons cannot follow.
	f:SetScript("OnDragStart", function(self)
		if not InCombat() then
			self:StartMoving()
		end
	end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePos()
		PlaceButtons()
	end)
	-- Shift+scroll = size (the rule for every MH window).
	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(self, delta)
		if not IsShiftKeyDown() or InCombat() then
			return
		end
		local s = math.max(0.6, math.min(2, (self:GetScale() or 1) + (delta > 0 and 0.1 or -0.1)))
		self:SetScale(s)
		SavePos()
		PlaceButtons()
	end)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.title:SetPoint("TOPLEFT", PAD + 2, -PAD)
	-- The no-XP warning (ForeverDungeons.lua ns.ForeverNoXpLine, 15 Nov 2026): under the panel, where the group is.
	-- A plain text line, no click area, so it is fine to change in a fight.
	f.xp = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.xp:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 4, -3)
	f.xp:SetWidth(W - 8)
	f.xp:SetJustifyH("LEFT")
	f.xp:SetTextColor(1, 0.45, 0.35)
	f.xp:Hide()
	f.rows = {}
	for i = 1, ROWS do
		local r = CreateFrame("Frame", nil, f)
		r:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, RowTop(i))
		r:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, RowTop(i))
		r:SetHeight(ROW_H)
		local bg = r:CreateTexture(nil, "BACKGROUND")
		bg:SetAllPoints()
		bg:SetColorTexture(1, 1, 1, (i % 2 == 0) and 0.04 or 0.08)
		r.name = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		r.name:SetPoint("LEFT", 6, 0)
		r.name:SetPoint("RIGHT", r, "RIGHT", -70, 0)
		r.name:SetJustifyH("LEFT")
		r.name:SetWordWrap(false)
		r.role = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		r.role:SetPoint("RIGHT", -6, 0)
		f.rows[i] = r
	end
	f:Hide()
	panel = f
	for i = 1, ROWS do
		MakeButton(i)
		BuildGlow(i)
	end
	return f
end

local function Wanted()
	if not Enabled() then
		return false, "switched off (/mh partytargets, or the setting)"
	end
	if IsInRaid and IsInRaid() then
		return false, "in a raid (the panel is for a group of 5)"
	end
	if not (IsInGroup and IsInGroup()) then
		if SoloOn() then
			return true, "alone, and 'also when alone' is on: only your own row"
		end
		return false, "not in a group ('also when alone' is off: /mh partytargets solo)"
	end
	return true, "in a group"
end

local function UpdateXp()
	if not (panel and panel.xp) then
		return
	end
	local line = ns.ForeverNoXpLine and ns.ForeverNoXpLine()
	panel.xp:SetText(line or "")
	panel.xp:SetShown(line ~= nil and panel:IsShown())
end

local function Update()
	if InCombat() then
		pending = true
		RefreshRows() -- names are readable in a fight (measured); visibility waits
		UpdateXp()
		return
	end
	pending = false
	local want = Wanted()
	if want then
		local f = Build()
		f.title:SetText(ns:L("FPARTY_TITLE"))
		f:Show()
		FitToGroup()
		RefreshRows()
		ApplyDispels()
		PlaceButtons()
		SetButtonsLive(true)
		UpdateXp()
	elseif panel then
		SetButtonsLive(false)
		panel:Hide()
	end
end
ns.ForeverPartyPanelUpdate = Update

--------------------------------------------------------------------------------
-- Commands and switch (/mh partytargets is the same command as in Midnight)
--------------------------------------------------------------------------------
function ns.IsForeverPartyPanelOn()
	return Enabled()
end

function ns.SetForeverPartyPanel(on)
	if ns.db then
		ns.db.foreverPartyPanel = on and true or false
	end
	Update()
end

function ns.TogglePartyTargets()
	if InCombat() then
		print(PREFIX .. ns:L("FPARTY_NOT_IN_COMBAT"))
		return
	end
	local on = not Enabled()
	ns.SetForeverPartyPanel(on)
	if ns.SyncNativeSetting then
		ns.SyncNativeSetting("mh_foreverPartyPanel", on)
	end
	local a = MyDispels()
	print(PREFIX .. ns:L(on and "FPARTY_ON" or "FPARTY_OFF"))
	if on and not a then
		print(PREFIX .. ns:L("FPARTY_NO_DISPEL"))
	end
end

function ns.IsForeverPartyPanelSoloOn()
	return SoloOn() and true or false
end

function ns.SetForeverPartyPanelSolo(on)
	if ns.db then
		ns.db.foreverPartyPanelSolo = on and true or nil
	end
	Update()
end

--- /mh partytargets solo: also when alone. Turning it on also turns the panel itself on (else nothing would show).
function ns.ToggleForeverPartyPanelSolo()
	if InCombat() then
		print(PREFIX .. ns:L("FPARTY_NOT_IN_COMBAT"))
		return
	end
	local on = not SoloOn()
	if on and not Enabled() then
		ns.SetForeverPartyPanel(true)
		if ns.SyncNativeSetting then
			ns.SyncNativeSetting("mh_foreverPartyPanel", true)
		end
	end
	ns.SetForeverPartyPanelSolo(on)
	if ns.SyncNativeSetting then
		ns.SyncNativeSetting("mh_foreverPartyPanelSolo", on)
	end
	print(PREFIX .. ns:L(on and "FPARTY_SOLO_ON" or "FPARTY_SOLO_OFF"))
end

function ns.ForeverPartyPanelCheck()
	local want, why = Wanted()
	local a, an, b, bn = MyDispels()
	print(PREFIX .. ("party panel: %s - %s"):format(want and "shown" or "not shown", why))
	print(("  also when alone: %s"):format(SoloOn() and "on" or "off (/mh partytargets solo)"))
	print(("  right-click: %s; shift+right-click: %s"):format(a and (an .. " (" .. a .. ")") or "none",
		b and (bn .. " (" .. b .. ")") or "none"))
	print(("  right-click tries both dispels: %s"):format(smartWhy))
	if buttons[1] then
		print(("  your row's right-click: type %s, %s"):format(tostring(buttons[1]:GetAttribute("type2")),
			tostring(buttons[1]:GetAttribute("macrotext2") or buttons[1]:GetAttribute("spell2"))))
	end
	local n = 0
	for i = 1, ROWS do
		if glows[i] then
			n = n + 1
		end
	end
	print(("  red edge: %s"):format(glowWhy and ("not available: " .. glowWhy) or
		(panel and (n .. " of " .. ROWS .. " containers built, filter HARMFUL||RAID") or "not built yet (panel never shown)")))
	local live = 0
	for i = 1, ROWS do
		if buttons[i] and buttons[i]:IsShown() then
			live = live + 1
		end
	end
	print(("  click buttons shown: %d; waiting for the end of a fight: %s"):format(live, pending and "yes" or "no"))
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("GROUP_ROSTER_UPDATE")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("SPELLS_CHANGED")
pcall(ev.RegisterEvent, ev, "PLAYER_ROLES_ASSIGNED")
pcall(ev.RegisterEvent, ev, "UNIT_NAME_UPDATE")
ev:RegisterEvent("PLAYER_TARGET_CHANGED")
pcall(ev.RegisterEvent, ev, "UNIT_LEVEL")
ev:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_ENABLED" and not pending then
		return
	end
	if event == "SPELLS_CHANGED" then
		if panel and panel:IsShown() then
			ApplyDispels()
		end
		return
	end
	if event == "PLAYER_TARGET_CHANGED" or event == "UNIT_LEVEL" then
		UpdateXp() -- just the warning line; nothing protected
		return
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0.2, Update)
	else
		Update()
	end
end)
