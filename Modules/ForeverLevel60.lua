local _, ns = ...

--[[
	ForeverLevel60.lua — WoW Forever: the page "Level 60, now what?" under Characters in the overview.
	Rob via Sparring 31-12 (31 Dec 2026), verbatim: "1 en 3 ja" (3 = the page "Level 60, en nu?"). For a beginner who just
	reached 60: eight short steps, each with what to do, why, and a button to the place MH already has for it.
	Facts: docs/forever/LEVEL60_A_2026-12-31.md and LEVEL60_B_2026-12-31.md (two independent rounds). The ORDER is MH's
	own advice (AFGELEID), and the page says so. Not on the page, because no source settles it: an item level for raids,
	where the spell books drop, what taking Legacy Points back costs. "Guides say" stands in the text where only guides do
	(Reals once a day per boss, the free fast mount).
	One tip in Do this now at max level, per character, until that character opened the page once (ns.db.foreverL60Seen).
	/mh level60 prints the steps with their chips and why the tip shows or not; /mh level60 reset brings the tip back;
	/mh level60 test shows the tip below 60 too, until you open the page.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local AMULET = 16309 -- Drakefire Amulet
local REALS, REALS_MAX = 3469, 165 -- Tarnished Undermine Reals; the maximum of the client wins
local JOURNEYMAN = 33391
local HYJAL_BAG = 260307 -- Hyjal Postal Satchel
local BARROW_DEEPS = 3052
-- The first quest of the Onyxia chain and who gives it (ForeverDungeonQuestsData.lua; both rounds agree).
local ONY = {
	Alliance = { quests = { 4182 }, npc = 9562, name = "Helendis Riverhorn", map = 1428, x = 85.82, y = 68.94 },
	Horde = { quests = { 98325, 4903 }, npc = 9077, name = "Warlord Goretooth", map = 1418, x = 5.82, y = 47.53 },
}
local PIX = { npc = 227853, name = "Pix Xizzix", map = 1434, x = 28.4, y = 75.8 } -- Booty Bay (ForeverRepairData.lua)

local function MyLevel()
	return (UnitLevel and UnitLevel("player")) or 1
end

local function MaxLevel()
	local ok, v = pcall(function()
		return GetMaxPlayerLevel()
	end)
	return ok and type(v) == "number" and v > 0 and v or 60
end

local function NpcName(id, fallback)
	local names = ns.FOREVER_DUNGEON_QUEST_NPCS
	if type(names) ~= "table" then
		return fallback
	end
	local loc = GetLocale and GetLocale() or "enUS"
	local function In(l)
		return type(names[l]) == "table" and names[l][id] or nil
	end
	return In(loc) or (loc == "esMX" and In("esES")) or In("enUS") or fallback
end

--- The arrow to one person (the same door as every other MH arrow).
local function Arrow(map, x, y, name)
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(map, x, y)) then
		if not ns._mhWaypointYielded then
			print(PREFIX .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	ns.lastTarget = { mapID = map, x = x, y = y, name = name, via = "level 60", arriveYards = 15 }
	ns._mhRouteOwner = "waypoint"
	local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
	print(PREFIX .. ns:L("FL60_ARROW_FMT"):format(name, info and info.name or "?"))
	return true
end

local function Page(page)
	return function()
		if ns.ForeverOverviewOpenFrom then
			ns.ForeverOverviewOpenFrom("l60", page) -- "Back" leads here again
		end
	end
end

local function Knows(id)
	if IsPlayerSpell and IsPlayerSpell(id) then
		return true
	end
	return C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(id) or false
end

local function Has(item)
	local fn = C_Item and C_Item.GetItemCount
	return ((fn and fn(item, true)) or 0) > 0
end

local function QuestState(ids)
	for _, q in ipairs(ids) do
		if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted and C_QuestLog.IsQuestFlaggedCompleted(q) then
			return "done"
		end
		if C_QuestLog and C_QuestLog.IsOnQuest and C_QuestLog.IsOnQuest(q) then
			return "on"
		end
	end
	return nil
end

local function OnyStart()
	return ONY[UnitFactionGroup and UnitFactionGroup("player") or ""]
end

-- Each step: key (FL60_<key>_T title, FL60_<key>_B text; _HC variants in the locale files), the button's label, what it
-- does, and chip() = text, "done" | "gold" when MH can measure how far you are (nil = no chip, never a guess).
local STEPS = {
	{ key = "TRAINER", label = "HOME_FOREVER_BTN_GO", go = function()
		if ns.ForeverTrainerGo then
			ns.ForeverTrainerGo()
		end
	end, chip = function(level)
		local r = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(level)
		if type(r) ~= "table" or (r.data or 0) == 0 then
			return nil
		end
		if #r.now == 0 then
			return level >= MaxLevel() and ns:L("FOV_CHIP_DONE") or nil, "done"
		end
		return ns:L("FL60_CHIP_LEARN_FMT"):format(#r.now), "gold"
	end },
	{ key = "HYJAL", label = "FOV_TAB_EXTRAS", go = Page("extras"), chip = function()
		if Has(HYJAL_BAG) then
			return ns:L("FL60_CHIP_BAG"), "done"
		end
	end },
	{ key = "ONYXIA", label = "FCQ_BTN", go = function()
		local s = OnyStart()
		if s then
			return Arrow(s.map, s.x, s.y, NpcName(s.npc, s.name))
		end
	end, chip = function()
		if Has(AMULET) then
			return ns:L("FOV_CHIP_DONE"), "done"
		end
		local s = OnyStart()
		if s and QuestState(s.quests) then
			return ns:L("FL60_CHIP_BUSY"), "gold"
		end
	end },
	{ key = "DUNGEONS", label = "FDUNG_BTN", go = Page("dungeons") },
	{ key = "REALS", label = "FCQ_BTN", go = function()
		return Arrow(PIX.map, PIX.x, PIX.y, NpcName(PIX.npc, PIX.name))
	end, chip = function()
		local info = C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo and C_CurrencyInfo.GetCurrencyInfo(REALS)
		if type(info) ~= "table" or type(info.quantity) ~= "number" then
			return nil
		end
		local max = (info.maxQuantity or 0) > 0 and info.maxQuantity or REALS_MAX
		return ("%d / %d"):format(info.quantity, max), "gold"
	end },
	{ key = "KEYS", label = "FDUNG_BTN", go = Page("dungeons") },
	{ key = "RAIDS", label = "FDG_TITLE", go = function()
		if ns.ShowForeverDungeonGuide then
			ns.ShowForeverDungeonGuide(BARROW_DEEPS)
		end
	end },
	{ key = "RIDING", label = "FCQ_BTN", go = function()
		local cls = select(2, UnitClass("player"))
		if cls == "PALADIN" or cls == "WARLOCK" then
			return Page("cq")() -- their level 60 class quest teaches it (Blizzard, 25 Nov 2026)
		end
		local act = ns.FOREVER_DONOW_ACTS and ns.FOREVER_DONOW_ACTS.riding
		if act and act.fn then
			act.fn()
		end
	end, chip = function()
		if Knows(JOURNEYMAN) then
			return ns:L("FOV_CHIP_DONE"), "done"
		end
	end },
}

--- The steps as the page shows them: { { title, body, label, go, chip, look, key } }. A chip that errors is no chip.
function ns.ForeverLevel60Steps()
	local level, out = MyLevel(), {}
	for i, s in ipairs(STEPS) do
		local e = { key = s.key, title = ns:L("FL60_" .. s.key .. "_T"), body = ns:L("FL60_" .. s.key .. "_B"),
			label = ns:L(s.label), go = s.go }
		if s.chip then
			local ok, text, look = pcall(s.chip, level)
			if ok then
				e.chip, e.look = text, text and look or nil
			else
				e.err = tostring(text)
			end
		end
		out[i] = e
	end
	return out
end

--------------------------------------------------------------------------------
-- The tip in Do this now
--------------------------------------------------------------------------------
local function SeenStore()
	if type(ns.db) ~= "table" then
		return nil
	end
	ns.db.foreverL60Seen = ns.db.foreverL60Seen or {}
	local t = ns.db.foreverL60Seen
	local key = ns.ForeverCharKey and ns.ForeverCharKey("level 60 page", nil, t, { copy = false })
		or (UnitGUID and UnitGUID("player"))
	return key and t, key
end

local testTip = false -- /mh level60 test: the tip as if you were 60, until you open the page or /reload

--- show, why
local function TipDecide()
	local level, max = MyLevel(), MaxLevel()
	if testTip then
		return true, "TEST: as if you were level " .. max .. "; opening the page ends it"
	end
	if level < max then
		return false, ("you are level %d, the tip starts at %d"):format(level, max)
	end
	local t, key = SeenStore()
	if not t then
		return false, "no saved data or no character key yet"
	end
	if t[key] then
		return false, "this character opened the page before (/mh level60 reset brings the tip back)"
	end
	return true, "level " .. level .. " and this character never opened the page"
end

--- The Do this now line, or nil.
function ns.ForeverLevel60Tip()
	return TipDecide() and ns:L("FL60_DONOW") or nil
end

--------------------------------------------------------------------------------
-- The page (ForeverOverview.lua gives the page frame and where it goes)
--------------------------------------------------------------------------------
local BTN_W, CHIP_W, LEFT = 150, 96, 54

function ns.BuildForeverLevel60Page(page, f, x, y, rightPad)
	local S = ns.ForeverStyle
	local card = S.Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x, y)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -rightPad, 16)
	card.label = S.Label(card, ns.UTF8Upper(ns:L("FL60_TAB")), "FL60_TIP")
	card.sf, card.child = S.Scroll(card, 36, 10, 60)
	card.intro = S.Text(card.child, "text", 14)
	card.outro = S.Text(card.child, "text", 13, S.T().dim)
	card.rows = {}
	page.card = card
	return card
end

local function Row(card, i)
	local row = card.rows[i]
	if row then
		return row
	end
	local S = ns.ForeverStyle
	local T = S.T()
	row = CreateFrame("Frame", nil, card.child)
	row.ring = S.Circle(row, 2)
	row.ring:SetSize(34, 34)
	row.ring:SetPoint("TOPLEFT", 8, -4)
	row.ring:SetColorTexture(T.gold[1], T.gold[2], T.gold[3], 1)
	row.dot = S.Circle(row, 3)
	row.dot:SetSize(30, 30)
	row.dot:SetPoint("CENTER", row.ring)
	row.dot:SetColorTexture(0.10, 0.08, 0.06, 1)
	row.num = S.Text(row, "head", 15, T.gold)
	row.num:SetPoint("CENTER", row.ring, "CENTER", 0, 0)
	row.num:SetJustifyH("CENTER")
	row.num:SetText(tostring(i))
	row.go = S.Button(row, BTN_W)
	row.go:SetPoint("TOPRIGHT", -8, -6)
	row.go:SetScript("OnClick", function(self)
		if self.fn then
			self.fn()
		end
	end)
	row.chip = S.Chip(row, "", nil, CHIP_W)
	row.chip:SetPoint("TOPRIGHT", row.go, "BOTTOMRIGHT", 0, -6)
	row.title = S.Text(row, "head", 17, T.gold)
	row.title:SetPoint("TOPLEFT", LEFT, -4)
	row.body = S.Text(row, "text", 14)
	row.body:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
	row.sep = row:CreateTexture(nil, "ARTWORK")
	row.sep:SetColorTexture(T.edge[1], T.edge[2], T.edge[3], 0.35)
	row.sep:SetHeight(1)
	row.sep:SetPoint("BOTTOMLEFT", 6, 0)
	row.sep:SetPoint("BOTTOMRIGHT", 0, 0)
	card.rows[i] = row
	return row
end

function ns.FillForeverLevel60Page(page, refresh)
	local card = page.card
	local child = card.child
	local T = ns.ForeverStyle.T()
	local w = child:GetWidth() or 0
	if w < 200 then
		w = (card:GetWidth() or 0) - 22
	end
	if w < 200 then
		w = 600 -- the client gave no size yet: a safe width, right again on the next fill
	end
	child:SetWidth(w)
	local level, max = MyLevel(), MaxLevel()
	local y = 0
	local function Put(fs, text, gap)
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", 6, -y)
		fs:SetWidth(w - 12)
		fs:SetText(text)
		y = y + (fs:GetStringHeight() or 14) + gap
	end
	local intro = ns:L("FL60_INTRO")
	if level < max then
		intro = ns:L("FL60_SOON_FMT"):format(level) .. "\n" .. intro
	end
	Put(card.intro, intro, 10)
	local steps = ns.ForeverLevel60Steps()
	for i, e in ipairs(steps) do
		local row = Row(card, i)
		local textW = w - LEFT - BTN_W - 24
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 0, -y)
		row:SetWidth(w)
		row.title:SetWidth(textW)
		row.title:SetText(e.title)
		row.body:SetWidth(textW)
		row.body:SetText(e.body)
		row.go:SetLabel(e.label)
		row.go.fn = e.go
		row.chip:SetShown(e.chip ~= nil)
		if e.chip then
			row.chip:SetFit(e.chip)
			local c = e.look == "done" and T.done or T.gold
			row.chip:SetColor(c[1], c[2], c[3])
		end
		local h = 4 + (row.title:GetStringHeight() or 17) + 3 + (row.body:GetStringHeight() or 14) + 8
		h = math.max(h, 62) -- button and chip under each other
		row:SetHeight(h)
		row:Show()
		y = y + h + 6
	end
	for i = #steps + 1, #card.rows do
		card.rows[i]:Hide()
	end
	Put(card.outro, ns:L("FL60_PVP"), 6)
	child:SetHeight(math.max(10, y))
	local changed = testTip
	testTip = false
	if level >= max then
		local t, key = SeenStore()
		if t and not t[key] then
			t[key], changed = true, true
		end
	end
	if changed and ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate) -- the tip goes away
	end
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

--- /mh level60 [reset | test]
function ns.ForeverLevel60Slash(arg)
	arg = (arg or ""):lower()
	if arg == "reset" or arg == "test" then
		local t, key = SeenStore()
		if t and arg == "reset" then
			t[key] = nil
		end
		testTip = arg == "test"
		if ns.ForeverDoNowUpdate then
			pcall(ns.ForeverDoNowUpdate)
		end
	end
	local show, why = TipDecide()
	print(PREFIX .. ("Level 60 page: tip in Do this now = %s (%s)."):format(show and "shows" or "off", why))
	for i, e in ipairs(ns.ForeverLevel60Steps()) do
		print(("  %d. %s: %s"):format(i, e.title, e.chip or (e.err and "chip error: " .. e.err) or "nothing to measure"))
	end
end
