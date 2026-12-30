local _, ns = ...

--[[
	ForeverProcProbe.lua — WoW Forever: MEASURE what a "your proc is up" sign would need, before anyone builds one.
	Rob via Sparring 30-12, 30 Dec 2026: "Ja, de twee en daarna één." (this is the second: measure only).

	OFF for everybody until you type /mh proctest on. It then stays on (also after a /reload) until /mh proctest off.
	Three questions:
	  A. Does Forever itself show a proc? We listen to the client's own events: SPELL_ACTIVATION_OVERLAY_SHOW (art next
	     to your character) and ..._GLOW_SHOW (glow on the button). The code is in Forever's UI, its DB2 table is not
	     (GEMETEN 30 Dec, 1.60.1.71619), so only the game can tell. And: is Blizzard's Cooldown Manager on, and which of
	     your buffs does it follow?
	  B. Can Blizzard's AuraContainer show YOUR buff with the time left, in a fight too? A small box draws one square per
	     buff. MH cannot read whether a square is filled (the engine keeps that secret): your eyes are the measurement.
	  C. Can MH read the buff itself in a fight? Only counted for a buff that was read just BEFORE the fight, one second
	     in: "nil" alone proves nothing.
	/mh proctest              what it is doing, and the answers so far
	/mh proctest on|off|clear
	Writes ns.db.procProbe[class] (spell ids and counts, no names of players).
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local CELL, GAP, PAD = 40, 34, 8

-- Buff ids: wago DB2 1.60.1.71619 (30 Dec 2026), talent -> the buff it gives, plus Blizzard's own list
-- (CooldownSetLinkedSpell). `names` = always-on buffs from ForeverSpellIds.lua, so there is something to look at when
-- the character has no procs yet.
local WATCH = {
	MAGE = { { "Missile Barrage", 400589 }, { "Clearcasting", 12536 }, { "Heating Up", 400625 },
		{ "Fingers of Frost", 400670 }, names = { "Frost Armor", "Ice Armor", "Arcane Intellect" } },
	WARLOCK = { { "Shadow Trance", 17941 }, { "Decimation", 440873 }, names = { "Demon Skin", "Demon Armor" } },
	WARRIOR = { { "Bloodthrill", 1289681 }, { "Enrage", 12880 }, { "Flurry", 12966 }, names = {} },
	PALADIN = { { "Infusion of Light", 437063 }, { "Vengeance", 20050 }, { "Redoubt", 20128 },
		names = { "Blessing of Might", "Blessing of Wisdom" } },
	HUNTER = { { "Quick Shots", 6150 }, { "Quick Strikes", 1299448 }, { "Expose Prey", 1310726 },
		{ "Rapid Killing", 415407 }, names = { "Aspect of the Hawk", "Aspect of the Monkey" } },
	ROGUE = { { "Remorseless", 14143 }, { "Boot Knife", 1329285 }, names = {} },
	PRIEST = { { "Spirit Tap", 15271 }, { "Focused Casting", 27828 }, { "Holy Purpose", 1284536 },
		names = { "Inner Fire", "Power Word: Fortitude" } },
	SHAMAN = { { "Clearcasting", 16246 }, { "Elemental Devastation", 30165 }, { "Maelstrom Weapon", 408505 },
		names = { "Lightning Shield" } },
	DRUID = { { "Clearcasting", 16870 }, { "Nature's Grace", 16886 }, { "Eclipse", 408255 },
		names = { "Mark of the Wild", "Thorns" } },
}
local WELL_FED = { 1248406, 1248420, 1248421 } -- the food buff: every class can have it

local EVENTS = { "SPELL_ACTIVATION_OVERLAY_SHOW", "SPELL_ACTIVATION_OVERLAY_HIDE",
	"SPELL_ACTIVATION_OVERLAY_GLOW_SHOW", "SPELL_ACTIVATION_OVERLAY_GLOW_HIDE" }

local ev = CreateFrame("Frame")
local box, boxWhy
local cells = {}
local listening = false
local beforeFight = {} -- [spell id] = true: a long buff (never a proc: it can run out by itself) seen just before a fight

local function InFight()
	return (InCombatLockdown and InCombatLockdown()) and true or false
end

local function Class()
	local ok, _, token = pcall(UnitClass, "player")
	return ok and token or "UNKNOWN"
end

local function DB()
	if not ns.db then
		return nil
	end
	ns.db.procProbe = ns.db.procProbe or {}
	return ns.db.procProbe
end

--- This class's answers.
local function Rec()
	local db = DB()
	if not db then
		return nil
	end
	local c = Class()
	db[c] = db[c] or { events = {}, inFight = {} }
	return db[c]
end

local function IsOn()
	return ns.db ~= nil and type(ns.db.procProbe) == "table" and ns.db.procProbe.on == true
end

--- The squares: { label, ids = { … }, proc = true for a proc }.
local function Groups()
	local out = {}
	local w = WATCH[Class()] or { names = {} }
	for _, p in ipairs(w) do
		out[#out + 1] = { label = p[1], ids = { p[2] }, proc = true }
	end
	for _, name in ipairs(w.names) do
		local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[name]
		if type(ids) == "table" and #ids > 0 then
			out[#out + 1] = { label = name, ids = ids }
		end
	end
	out[#out + 1] = { label = "Well Fed", ids = WELL_FED }
	return out
end

--- "table", "nil", "secret" or "error: …" for one of your own buffs, read by spell id.
local function ReadKind(id)
	if not (C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID) then
		return "no function"
	end
	local ok, a = pcall(C_UnitAuras.GetPlayerAuraBySpellID, id)
	if not ok then
		return "error: " .. tostring(a)
	end
	if issecretvalue and issecretvalue(a) then
		return "secret"
	end
	return a == nil and "nil" or "table"
end

local function LookOutsideFight()
	if InFight() then
		return
	end
	for _, g in ipairs(Groups()) do
		for _, id in ipairs(g.ids) do
			beforeFight[id] = (not g.proc and ReadKind(id) == "table") or nil
		end
	end
end

--- One second into a fight: the buffs that were on you just before it, read again.
local function LookInFight()
	local rec = Rec()
	if not (rec and InFight()) then
		return
	end
	for id in pairs(beforeFight) do
		local kind = ReadKind(id)
		local t = rec.inFight[id] or {}
		t[kind] = (t[kind] or 0) + 1
		rec.inFight[id] = t
	end
end

--------------------------------------------------------------------------------
-- The box with squares
--------------------------------------------------------------------------------

local function Paint(cell)
	return function(slot)
		if slot.EnableMouse then
			pcall(slot.EnableMouse, slot, false)
		end
		local canvas = CreateFrame("Frame", nil, slot)
		canvas:SetAllPoints(cell)
		canvas:SetFrameLevel(math.max(canvas:GetFrameLevel(), cell:GetFrameLevel() + 5))
		canvas:EnableMouse(false)
		local icon = canvas:CreateTexture(nil, "ARTWORK")
		icon:SetAllPoints()
		local okI, whyI = pcall(slot.SetIcon, slot, icon)
		local fs = canvas:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		fs:SetPoint("TOP", canvas, "BOTTOM", 0, -1)
		local okT, whyT = pcall(slot.SetDurationText, slot, fs)
		if not okT then
			okT, whyT = pcall(slot.SetDurationText, slot, fs, {})
		end
		cell.mhState = ("icon %s, time %s"):format(okI and "ok" or ("refused: " .. tostring(whyI)),
			okT and "ok" or ("refused: " .. tostring(whyT)))
	end
end

local function BuildCell(i, g)
	local cell = CreateFrame("Frame", nil, box)
	cell:SetSize(CELL, CELL)
	cell:SetPoint("TOPLEFT", box, "TOPLEFT", PAD + GAP / 2 + (i - 1) * (CELL + GAP), -36)
	cell.mhLabel = g.label
	local bg = cell:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	bg:SetColorTexture(0, 0, 0, 0.6)
	local fs = cell:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	fs:SetPoint("BOTTOM", cell, "TOP", 0, 2)
	fs:SetWidth(CELL + GAP - 2)
	fs:SetWordWrap(false)
	fs:SetText(g.label)
	cells[i] = cell

	local okC, c = pcall(CreateFrame, "AuraContainer", nil, cell, "CustomAuraContainerTemplate")
	if not okC or not c then
		cell.mhState = "no container: " .. tostring(c)
		return
	end
	if not (c.SetUnit and c.AddAuraSlot and c.SetEnabled) then
		cell.mhState = "container without SetUnit/AddAuraSlot/SetEnabled"
		return
	end
	pcall(c.SetAllPoints, c, cell)
	pcall(c.SetUnit, c, "player")
	local want = {}
	for _, id in ipairs(g.ids) do
		want[id] = true
	end
	cell.mhState = "slot made, never filled yet"
	local okS, why = pcall(c.AddAuraSlot, c, "mhProc" .. i, "HELPFUL",
		{ initializeFrame = Paint(cell), candidateFilters = { includeSpellIDs = want } })
	if not okS then
		cell.mhState = "AddAuraSlot refused: " .. tostring(why)
		return
	end
	pcall(c.Show, c)
	pcall(c.SetEnabled, c, true)
	if c.UpdateAllAuras then
		pcall(c.UpdateAllAuras, c)
	end
end

--- Outside a fight only. Returns nothing; boxWhy says why there is no box.
local function BuildBox()
	if box then
		box:Show()
		return
	end
	if InFight() then
		boxWhy = "you are in a fight, it comes right after"
		return
	end
	if not (C_AddOns and C_AddOns.LoadAddOn) then
		boxWhy = "C_AddOns.LoadAddOn missing"
		return
	end
	pcall(C_AddOns.LoadAddOn, "Blizzard_AuraContainer")
	boxWhy = nil
	local groups = Groups()
	box = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	box:SetSize(PAD * 2 + #groups * (CELL + GAP), 100)
	box:SetPoint("TOP", UIParent, "TOP", 0, -140)
	box:SetFrameStrata("MEDIUM")
	box:SetClampedToScreen(true)
	if box.SetBackdrop then
		box:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
		box:SetBackdropColor(0, 0, 0, 0.35)
	end
	box:SetMovable(true)
	box:EnableMouse(true)
	box:RegisterForDrag("LeftButton")
	box:SetScript("OnDragStart", box.StartMoving)
	box:SetScript("OnDragStop", box.StopMovingOrSizing)
	local title = box:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	title:SetPoint("TOP", 0, -5)
	title:SetText("MH proc test: a square fills when you have that buff")
	for i, g in ipairs(groups) do
		BuildCell(i, g)
	end
end

--------------------------------------------------------------------------------
-- What Forever itself offers
--------------------------------------------------------------------------------

local function CVarText(name)
	local get = C_CVar and C_CVar.GetCVar or GetCVar
	local ok, v = pcall(get, name)
	return ok and tostring(v) or "error"
end

local function BlizzardSide()
	local out = {
		overlayFrame = SpellActivationOverlayFrame and "exists" or "missing",
		overlayApi = (C_SpellActivationOverlay and C_SpellActivationOverlay.IsSpellOverlayed) and "exists" or "missing",
		overlayCVar = CVarText("displaySpellActivationOverlays"),
		managerCVar = CVarText("cooldownViewerEnabled"),
		managerBuffsShown = "no frame",
		follows = {},
	}
	if BuffIconCooldownViewer then
		local ok, s = pcall(BuffIconCooldownViewer.IsShown, BuffIconCooldownViewer)
		out.managerBuffsShown = not ok and "error" or (issecretvalue and issecretvalue(s)) and "secret" or tostring(s)
	end
	local CV = C_CooldownViewer
	if not (CV and CV.IsCooldownViewerAvailable and CV.GetCooldownViewerCategorySet and CV.GetCooldownViewerCooldownInfo) then
		out.manager = "C_CooldownViewer missing"
		return out
	end
	local ok, avail, why = pcall(CV.IsCooldownViewerAvailable)
	out.manager = not ok and ("error: " .. tostring(avail)) or avail and "available" or ("not available: " .. tostring(why))
	-- category 2 = tracked buffs (icons); false = only what this character has learned
	local okS, ids = pcall(CV.GetCooldownViewerCategorySet, 2, false)
	if okS and type(ids) == "table" then
		for _, cd in ipairs(ids) do
			local okI, info = pcall(CV.GetCooldownViewerCooldownInfo, cd)
			if okI and type(info) == "table" and info.spellID then
				-- flag 2 = HideByDefault: in the list, not on the screen until the player drags it there
				local hidden = type(info.flags) == "number" and info.flags % 4 >= 2
				out.follows[#out.follows + 1] = { id = info.spellID, hidden = hidden }
			end
		end
	else
		out.manager = out.manager .. "; no list: " .. tostring(ids)
	end
	return out
end

local function Secrecy()
	local out = {}
	if not (C_Secrets and C_Secrets.ShouldSpellAuraBeSecret) then
		return out
	end
	for _, g in ipairs(Groups()) do
		for _, id in ipairs(g.ids) do
			local ok, v = pcall(C_Secrets.ShouldSpellAuraBeSecret, id)
			out[id] = ok and tostring(v) or "error"
		end
	end
	return out
end

local function Measure()
	local rec = Rec()
	if not rec then
		return nil
	end
	local _, build = GetBuildInfo()
	rec.build = build
	rec.level = UnitLevel and UnitLevel("player") or nil
	rec.at = date and date("%Y-%m-%d %H:%M:%S") or "?"
	rec.blizzard = BlizzardSide()
	rec[InFight() and "secretInFight" or "secretOutside"] = Secrecy()
	rec.cells = {}
	for i, c in ipairs(cells) do
		rec.cells[i] = c.mhLabel .. ": " .. tostring(c.mhState)
	end
	return rec
end

--------------------------------------------------------------------------------
-- Switching and events
--------------------------------------------------------------------------------

local refused = {}

local function Start()
	if not listening then
		listening = true
		for _, e in ipairs(EVENTS) do
			local ok = pcall(ev.RegisterEvent, ev, e)
			refused[e] = not ok or nil
		end
		ev:RegisterEvent("PLAYER_REGEN_DISABLED")
		ev:RegisterEvent("PLAYER_REGEN_ENABLED")
		pcall(ev.RegisterUnitEvent, ev, "UNIT_AURA", "player")
	end
	LookOutsideFight()
	BuildBox()
end

local function Stop()
	listening = false
	for _, e in ipairs(EVENTS) do
		pcall(ev.UnregisterEvent, ev, e)
	end
	ev:UnregisterEvent("PLAYER_REGEN_DISABLED")
	ev:UnregisterEvent("PLAYER_REGEN_ENABLED")
	ev:UnregisterEvent("UNIT_AURA")
	if box then
		box:Hide()
	end
end

local function Count(event, spellID)
	local rec = Rec()
	if not rec then
		return
	end
	local id = "none"
	if issecretvalue and issecretvalue(spellID) then
		id = "secret"
	elseif spellID ~= nil then
		id = tostring(spellID)
	end
	local key = event:gsub("SPELL_ACTIVATION_OVERLAY_", "") .. " " .. id
	local t = rec.events[key] or { fight = 0, outside = 0 }
	local where = InFight() and "fight" or "outside"
	t[where] = t[where] + 1
	rec.events[key] = t
end

ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function(_, event, arg1)
	if not IsOn() then
		return
	end
	if event == "PLAYER_ENTERING_WORLD" then
		Start()
		C_Timer.After(5, Measure)
	elseif event == "PLAYER_REGEN_DISABLED" then
		C_Timer.After(1, function()
			if IsOn() and InFight() then
				LookInFight()
				Measure()
			end
		end)
	elseif event == "PLAYER_REGEN_ENABLED" then
		BuildBox()
		LookOutsideFight()
	elseif event == "UNIT_AURA" then
		LookOutsideFight()
	else
		Count(event, arg1)
	end
end)

local function SpellName(id)
	local ok, n = pcall(C_Spell and C_Spell.GetSpellName or function() end, id)
	return ok and type(n) == "string" and not (issecretvalue and issecretvalue(n)) and n or tostring(id)
end

local function Report()
	local rec = Measure()
	if not rec then
		print(PREFIX .. "proc test: my settings are not loaded yet.")
		return
	end
	print(PREFIX .. ("proc test is %s (%s, level %s)."):format(IsOn() and "ON" or "OFF: /mh proctest on", Class(),
		tostring(rec.level)))
	local b = rec.blizzard
	local n = 0
	for key, t in pairs(rec.events) do
		n = n + 1
		print(("  the game showed: %s, %d x in a fight, %d x outside"):format(key, t.fight, t.outside))
	end
	if n == 0 then
		print("  the game's own proc art or button glow: not seen yet" .. (IsOn() and "" or " (the test is off)"))
	end
	for e in pairs(refused) do
		print("  this client does not know the event " .. e)
	end
	print(("  proc art: frame %s, setting %s"):format(b.overlayFrame, b.overlayCVar))
	local shown, hidden = {}, 0
	for _, f in ipairs(b.follows) do
		if f.hidden then
			hidden = hidden + 1
		else
			shown[#shown + 1] = SpellName(f.id)
		end
	end
	print(("  Blizzard's Cooldown Manager: %s, switched on: %s, buff icons on screen: %s"):format(b.manager,
		b.managerCVar, b.managerBuffsShown))
	print(("  buffs it follows for you by default: %s (+%d you can add yourself)"):format(
		#shown > 0 and table.concat(shown, ", ") or "none", hidden))
	local any = false
	for id, t in pairs(rec.inFight) do
		any = true
		local parts = {}
		for kind, c in pairs(t) do
			parts[#parts + 1] = kind .. " " .. c .. "x"
		end
		table.sort(parts)
		print(("  %s, on you before the fight, read in the fight: %s"):format(SpellName(id), table.concat(parts, ", ")))
	end
	if not any then
		print("  reading a buff in a fight: not measured yet (needs a fight with one of these buffs on you)")
	end
	if box then
		for _, line in ipairs(rec.cells) do
			print("  square " .. line)
		end
	else
		print("  box: " .. (boxWhy or "not made (the test is off)"))
	end
	print("  /reload writes this to the file.")
end

--- /mh proctest [on | off | clear]
function ns.ForeverProcProbeSlash(arg)
	arg = (arg or ""):lower()
	local db = DB()
	if not db then
		print(PREFIX .. "proc test: my settings are not loaded yet.")
		return
	end
	if arg == "on" then
		db.on = true
		Start()
		Measure()
		print(PREFIX .. "proc test ON. It stays on until /mh proctest off."
			.. (boxWhy and (" No box yet: " .. boxWhy .. ".") or " You can drag the box."))
	elseif arg == "off" then
		Measure()
		db.on = false
		Stop()
		print(PREFIX .. "proc test OFF. The answers are kept.")
	elseif arg == "clear" then
		ns.db.procProbe = { on = db.on }
		print(PREFIX .. "proc test: answers cleared.")
	else
		Report()
	end
end
