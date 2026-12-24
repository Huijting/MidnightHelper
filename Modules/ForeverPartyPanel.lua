local _, ns = ...

--[[
	ForeverPartyPanel.lua — WoW Forever: a small group panel. One row per group member (you + party1-4): name in class
	colour and role. Left-click = target that member. Right-click = your dispel on them (Shift+right-click = your second
	dispel, for the classes that have two). Blizzard's own red edge shows when a member carries something you can remove
	(since 15 Dec 2026 coloured by type through the engine: poison green, curse purple, disease brown, magic blue).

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
-- 15 Dec 2026 (Rob via Sparring 15-12, "A+ kleur"): the Druid swapped: right-click = poison, Shift = curse. Rob
-- GEMETEN that day: a two-line macro "Remove Curse, then poison" does not work, Forever casts a dispel with nothing to
-- remove (GCD), so the poison line never ran. Poison is the one he needs most, so it got the plain click.
local DISPELS = {
	PALADIN = { { "Cleanse", "Purify" } },
	PRIEST = { { "Dispel Magic" }, { "Abolish Disease", "Cure Disease" } },
	DRUID = { { "Abolish Poison", "Cure Poison" }, { "Remove Curse" } },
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

--[[ 15 Dec 2026 (Rob via Sparring 15-12, "A+ kleur"): a colour per debuff type. We may not read auras in a fight
	(GEMETEN 12 Nov), so the ENGINE colours: the slot is a CustomAuraButton, and its AddDispelTypeTexture(texture, options)
	(Blizzard_CustomAuraButton.lua, wow-ui-source live, read 15 Dec) recolours a texture we hand it from the slot's own
	aura (dispelName), also in a fight. Style PreserveAsset = keep our texture, only colour it (AuraUtil.SetAuraBorderColor),
	then customDispelColorMap on top (key = dispelName or "None"). colorprobe (GEMETEN, Forever) saw the method on the slot.
	Fallback ladder: with our colour map -> without it (Blizzard's own colours) -> the old fixed red. ]]
local DT_BAR = { Poison = { 0.10, 0.90, 0.10 }, Curse = { 0.75, 0.20, 1.00 }, Disease = { 0.85, 0.60, 0.10 },
	Magic = { 0.25, 0.65, 1.00 }, Bleed = { 1.00, 0.12, 0.025 }, None = { 1.00, 0.12, 0.025 } }
local DT_WASH = { Poison = { 0.02, 0.45, 0.02 }, Curse = { 0.40, 0.02, 0.60 }, Disease = { 0.45, 0.28, 0.02 },
	Magic = { 0.05, 0.30, 0.60 }, Bleed = { 0.62, 0.010, 0.006 }, None = { 0.62, 0.010, 0.006 } }
local colorState -- nil = no slot painted yet; else what the last slot got (for /mh partytargets check)
local durState -- the same for the countdown (16 Dec 2026)
local durSlots = {} -- { slot, fs } per painted slot, so the Quiet helpers switch reaches the ones already built

-- 16 Dec 2026 (Sparring 16-12, Rob's Discord promise of 12 Dec: "Every line, window and warning has its own switch"):
-- the countdown has its own switch in Quiet helpers. On by default (it only shows with the edge).
function ns.IsForeverPartyCountdownOn()
	return not (type(ns.db) == "table" and ns.db.foreverPartyCountdown == false)
end

--- Hand the font string to the engine (on) or take it back (off).
local function DurApply(slot, fs, on)
	if not on then
		if slot.ClearDurationText then
			pcall(slot.ClearDurationText, slot)
		end
		fs:Hide()
		durState = "switched off (Quiet helpers)"
		return
	end
	fs:Show()
	local okD, err = pcall(slot.SetDurationText, slot, fs)
	if not okD then
		-- The wrapper passes securecopy(options) on; if a nil table is refused, an empty one is the same request.
		local okE, err2 = pcall(slot.SetDurationText, slot, fs, {})
		okD, err = okE, (okE and nil) or (tostring(err) .. " / with {}: " .. tostring(err2))
	end
	durState = okD and "on (white, counted by the game)" or ("SetDurationText failed: " .. tostring(err))
	if not okD then
		fs:Hide()
	end
end

function ns.SetForeverPartyCountdown(on)
	if type(ns.db) == "table" then
		ns.db.foreverPartyCountdown = on and true or false
	end
	for _, d in ipairs(durSlots) do
		DurApply(d.slot, d.fs, on and true or false)
	end
end

local function DtOptions(map, withMap)
	local style = Enum and Enum.CustomAuraButtonDispelTypeTextureStyle
		and Enum.CustomAuraButtonDispelTypeTextureStyle.PreserveAsset or 3
	local o = { showWhenHarmful = true, showWithoutDispelType = true, style = style }
	if withMap and CreateColor then
		local m = {}
		for k, c in pairs(map) do
			m[k] = CreateColor(c[1], c[2], c[3], 1)
		end
		o.customDispelColorMap = m
	end
	return o
end

--- Hand one texture to the slot's engine colouring. Returns "map", "plain" or nil (= not taken, keep fixed red).
local function TakeDispelColour(slot, tex, map)
	if not (slot.AddDispelTypeTexture) then
		return nil
	end
	if pcall(slot.AddDispelTypeTexture, slot, tex, DtOptions(map, true)) then
		return "map"
	end
	if pcall(slot.AddDispelTypeTexture, slot, tex, DtOptions(map, false)) then
		return "plain"
	end
	return nil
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
	ns._mhFppFirstSlot = ns._mhFppFirstSlot or slot -- for /mh partytargets colorprobe: what a slot carries
	-- White base + the engine's vertex colour = the type colour; not taken -> back to the fixed red of 12 Nov.
	local got = {}
	local function Colour(tex, map, r, g, b, a)
		tex:SetColorTexture(1, 1, 1, a)
		local how = TakeDispelColour(slot, tex, map)
		if how then
			got[how] = (got[how] or 0) + 1
		else
			tex:SetColorTexture(r, g, b, a)
			got.red = (got.red or 0) + 1
		end
	end
	local wash = canvas:CreateTexture(nil, "OVERLAY", nil, 1)
	wash:SetAllPoints()
	Colour(wash, DT_WASH, 0.62, 0.010, 0.006, 0.55)
	for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
		local bar = canvas:CreateTexture(nil, "OVERLAY", nil, 2)
		Colour(bar, DT_BAR, 1, 0.12, 0.025, 1)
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
	colorState = ("MH colours %d, Blizzard colours %d, fixed red %d (of 5 pieces)%s"):format(got.map or 0,
		got.plain or 0, got.red or 0, slot.AddDispelTypeTexture and "" or "; the slot has no AddDispelTypeTexture")
	-- 16 Dec 2026 (Party Target Master idea 1; Rob earlier: "ik volg je advies", after the colour test, GEMETEN by Rob
	-- that day: purple on a curse): seconds left on the debuff, counted by the ENGINE. The slot has SetDurationText
	-- (GEMETEN: Rob's foreverColorProbe slotKeys, Forever 15 Dec); Blizzard_CustomAuraButton.lua (Gethe forever 71427):
	-- SetDurationText(fontString, options), no options = Blizzard's default duration format. MH never reads the time.
	-- White for now: yellow at 6 s / red at 3 s needs options.textColor { curve, property } whose types are NOT in the
	-- source mirror; /mh partytargets colorprobe now saves what the binding offers (durationInfo), for step 2.
	if slot.SetDurationText then
		local fs = canvas:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		local font, size = fs:GetFont()
		if font then
			pcall(fs.SetFont, fs, font, size or 12, "OUTLINE")
		end
		fs:SetPoint("RIGHT", canvas, "RIGHT", -50, 0)
		fs:SetJustifyH("RIGHT")
		fs:SetTextColor(1, 1, 1, 1)
		durSlots[#durSlots + 1] = { slot = slot, fs = fs }
		DurApply(slot, fs, ns.IsForeverPartyCountdownOn())
	else
		durState = "the slot has no SetDurationText"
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
-- 15 Dec 2026: the "both dispels in one right-click" macro (SMART_RIGHT) is gone again: Rob GEMETEN that Forever casts
-- Remove Curse with no curse (GCD), so the poison line never ran. See DISPELS above for what replaced it.
local function ApplyDispels()
	if InCombat() then
		pending = true
		return
	end
	local a, _, b = MyDispels()
	for i = 1, ROWS do
		local btn = buttons[i]
		if btn then
			btn:SetAttribute("type2", a and "spell" or nil)
			btn:SetAttribute("spell2", a)
			btn:SetAttribute("macrotext2", nil) -- clears the 15 Dec macro on a /reload-less switch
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

-- 16 Dec 2026 (Rob via Sparring 16-12, letterlijk: "wat gebeurt er als ik hem niet had opengezet? Zien mensen hem dan
-- ook? Zet hij hem dan automatisch open, of kunnen we dan een voorbeeld ervoor maken?"): the tour shows the panel for
-- its one step, in its solo form (only your own row: party1-4 do not exist alone), and puts it back after. Nothing is
-- saved; only out of a fight (secure buttons). No made-up players or debuffs: the client makes that state.
local preview = false

local function Wanted()
	if preview and not (IsInRaid and IsInRaid()) then
		return true, "tour preview (ForeverTour.lua): shown for one step of the tour, nothing saved"
	end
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

--- The tour's preview (see `preview` above). @return true when the panel stands on screen now; false + why when not.
function ns.ForeverPartyPanelPreview(on)
	if on and InCombat() then
		return false, "in a fight: the panel's buttons are secure, so it cannot be opened now"
	end
	if preview == (on and true or false) then
		return panel ~= nil and panel:IsShown()
	end
	preview = on and true or false
	Update()
	return panel ~= nil and panel:IsShown()
end

function ns.IsForeverPartyPanelPreview()
	return preview
end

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

--[[ 15 Dec 2026 (Rob via Sparring 15-12, "A+ kleur" → option 1): a colour per debuff type (poison, curse, disease,
	magic) on the rows. We may not read auras in a fight (GEMETEN 12 Nov), so the only way is Blizzard's AuraContainer
	doing the work: one slot per type filter. Whether such filters exist in Forever is NOT known, so first this silent
	measurement: /mh partytargets colorprobe. Nothing on screen (the test containers sit at alpha 0); one chat line;
	the details in ns.db.foreverColorProbe (SavedVariables). Run it once without and once WITH a poison on you, best in
	a fight too: then "shown slots" per filter says whether a type filter really fills. ]]
local CP_FILTERS = {
	"HARMFUL", "HARMFUL|RAID", -- positive controls: these must be valid (HARMFUL|RAID is the red edge's filter)
	"HARMFUL|NOT_A_REAL_TOKEN_XYZ", -- negative control: must be invalid
	"HARMFUL|POISON", "HARMFUL|CURSE", "HARMFUL|DISEASE", "HARMFUL|MAGIC",
	"HARMFUL|RAID|POISON", "HARMFUL|RAID|CURSE",
	"HARMFUL|RAID_PLAYER_DISPELLABLE", "HARMFUL|DISPELLABLE", "HARMFUL|RAID_IN_COMBAT", "HARMFUL|CROWD_CONTROL",
	"HARMFUL|IMPORTANT",
}
local cpBoxes = {} -- filter -> test container (built once, kept: building in a fight is not allowed)

local function CpKeys(t, max)
	local out = {}
	if type(t) ~= "table" then
		return out
	end
	for k, v in pairs(t) do
		if type(k) == "string" and #out < (max or 80) then
			out[#out + 1] = k .. ":" .. type(v)
		end
	end
	table.sort(out)
	return out
end

-- 15 Dec 2026 (Rob's BugSack, first colorprobe): IsShown on an engine aura slot can be a SECRET boolean (GEMETEN);
-- comparing it errors. So: count secret ones apart, never compare them. Returns { shown, secret, kids }.
local function CpShown(c)
	local r = { shown = 0, secret = 0, kids = 0 }
	local ok, kids = pcall(function() return { c:GetChildren() } end)
	if ok and type(kids) == "table" then
		r.kids = #kids
		for _, k in ipairs(kids) do
			local okS, s = pcall(k.IsShown, k)
			if okS then
				if issecretvalue and issecretvalue(s) then
					r.secret = r.secret + 1
				elseif s == true then
					r.shown = r.shown + 1
				end
			end
		end
	end
	return r
end

function ns.ForeverColorProbe()
	local r = { at = date and date("%Y-%m-%d %H:%M:%S") or true, inCombat = InCombat() and true or false,
		valid = {}, shown = {}, built = {}, containerKeys = {}, slotKeys = {} }
	if C_AddOns and C_AddOns.LoadAddOn then
		pcall(C_AddOns.LoadAddOn, "Blizzard_AuraContainer")
	end
	local hasCheck = AuraUtil and AuraUtil.IsValidFilterString
	for _, f in ipairs(CP_FILTERS) do
		if hasCheck then
			local ok, v = pcall(AuraUtil.IsValidFilterString, f)
			r.valid[f] = ok and tostring(v) or ("error: " .. tostring(v))
		else
			r.valid[f] = "no AuraUtil.IsValidFilterString"
		end
	end
	-- Test containers on "player" for every valid filter (not the controls' negative one). Built out of a fight only.
	for _, f in ipairs(CP_FILTERS) do
		if r.valid[f] == "true" and not cpBoxes[f] and not InCombat() then
			local okC, c = pcall(CreateFrame, "AuraContainer", nil, UIParent, "CustomAuraContainerTemplate")
			if okC and c and c.SetUnit and c.AddAuraSlot and c.SetEnabled then
				pcall(c.SetPoint, c, "CENTER", UIParent, "CENTER", 0, 0)
				pcall(c.SetSize, c, 40, 40)
				pcall(c.SetAlpha, c, 0)
				pcall(c.SetUnit, c, "player")
				local okS = pcall(c.AddAuraSlot, c, "mhColorProbe", f, {})
				pcall(c.Show, c)
				pcall(c.SetEnabled, c, true)
				cpBoxes[f] = c
				r.built[f] = okS and "slot added" or "AddAuraSlot failed"
			else
				r.built[f] = "container failed: " .. tostring(c)
			end
		elseif cpBoxes[f] then
			r.built[f] = "built earlier"
		elseif r.valid[f] == "true" then
			r.built[f] = "not built (in a fight; run it once out of a fight first)"
		end
	end
	local anyBox
	for f, c in pairs(cpBoxes) do
		anyBox = anyBox or c
		if c.UpdateAllAuras then
			pcall(c.UpdateAllAuras, c)
		end
		local okC, cnt = pcall(CpShown, c) -- never let one box stop the rest of the probe
		r.shown[f] = okC and cnt or { error = tostring(cnt) }
	end
	if anyBox then
		r.containerKeys = CpKeys(anyBox, 80)
		local mt = getmetatable(anyBox)
		r.containerMethods = CpKeys(mt and type(mt.__index) == "table" and mt.__index or nil, 120)
	end
	r.slotKeys = CpKeys(ns._mhFppFirstSlot, 80)
	-- 16 Dec 2026 (countdown, step 2 = colour): what the duration text binding offers, and the enums/curve functions a
	-- colour by time left would need. Only names, never a value of the aura.
	pcall(function()
		local d = {}
		local slot = ns._mhFppFirstSlot
		if slot and slot.GetDurationTextBinding then
			local okB, bnd = pcall(slot.GetDurationTextBinding, slot)
			if okB and bnd then
				local mt = getmetatable(bnd)
				d.bindingKeys = CpKeys(mt and type(mt.__index) == "table" and mt.__index or bnd, 80)
			else
				d.binding = "GetDurationTextBinding gave nothing"
			end
		else
			d.binding = slot and "the slot has no GetDurationTextBinding" or "no slot seen yet"
		end
		d.curveUtil = CpKeys(rawget(_G, "C_CurveUtil"), 40)
		d.durationUtil = CpKeys(rawget(_G, "C_DurationUtil"), 40)
		d.enums = {}
		for k, v in pairs(type(Enum) == "table" and Enum or {}) do
			if type(k) == "string" and (k:find("Duration") or k:find("Curve") or k:find("Timer")) then
				d.enums[k] = CpKeys(v, 30)
			end
		end
		r.durationInfo = d
	end)
	r.slotSeen = ns._mhFppFirstSlot and "a red-edge slot was seen this session" or "no red-edge slot seen yet (needs a debuff you can remove, panel on)"
	if type(ns.db) == "table" then
		ns.db.foreverColorProbe = r
	end
	local valid, filled = {}, {}
	for _, f in ipairs(CP_FILTERS) do
		if r.valid[f] == "true" then
			valid[#valid + 1] = f:gsub("^HARMFUL|", "")
		end
		-- Same day (Sparring: Rob's BugSack came OUT of a fight): IsShown of an engine slot is secret also out of a fight,
		-- so "shown" can never be counted. The number of slot frames (kids) can: a slot frame exists = the engine made one.
		local s = r.shown[f]
		if type(s) == "table" and ((s.kids or 0) > 0 or (s.shown or 0) > 0) then
			filled[#filled + 1] = ("%s=%d slot(s), %d secret"):format(f:gsub("^HARMFUL|", ""), s.kids or 0, s.secret or 0)
		end
	end
	print(PREFIX .. ("colour probe (%s): valid filters: %s; slot frames per filter: %s (whether a slot shows is secret, so MH counts the frames, not what you see). Saved (foreverColorProbe): /reload to write it, then tell us."):format(
		r.inCombat and "in a fight" or "out of a fight", #valid > 0 and table.concat(valid, ", ") or "none",
		#filled > 0 and table.concat(filled, ", ") or "none"))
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
	if buttons[1] then
		print(("  your row's right-click: type %s, spell %s"):format(tostring(buttons[1]:GetAttribute("type2")),
			tostring(buttons[1]:GetAttribute("spell2"))))
	end
	local n = 0
	for i = 1, ROWS do
		if glows[i] then
			n = n + 1
		end
	end
	print(("  red edge: %s"):format(glowWhy and ("not available: " .. glowWhy) or
		(panel and (n .. " of " .. ROWS .. " containers built, filter HARMFUL||RAID") or "not built yet (panel never shown)")))
	-- The engine paints a slot only when a debuff you can remove lands; before that there is nothing to report.
	print(("  colour per type: %s"):format(colorState or
		"no edge painted yet this session (needs a debuff you can remove; poison = green, curse = purple, disease = brown, magic = blue, other = red)"))
	print(("  seconds left on the edge: %s"):format(durState or "no edge painted yet this session"))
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
