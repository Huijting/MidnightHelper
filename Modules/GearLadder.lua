local _, ns = ...

--[[
	Midnight Helper — "My gear: what now?" (/mh gear, and a line in the character side panel).

	Rob, 19 Oct 2026, about Carola: "ik doe delves, ik doe dit… maar ik ga niet omhoog met mijn gear". He asked for the
	Codex card (CODEX_GEARSTEPS_BODY) AND a window that reads her own state, "super beginners … in jip en janneke en met
	babystapjes". Facts: docs/GEARING_FACTS_2026-10-19.md (two research rounds).

	What it reads, all from the client:
	  • each equipped item's track and step (C_Item.GetItemUpgradeInfo, as TrackCeiling.lua does);
	  • the crest balance per track (ns.MH_GetTierCrest, the same numbers as the Crests guide);
	  • the crest's own description, which lists where it comes from in the player's language.

	⚠️ TRACK → CREST without comparing to English. trackString is localised ("Champion", "Held", …) and so is the crest's
	name ("Champion Mistcrest"); in one client both come from the same language, so we match the track word inside the
	crest name. A match is remembered by the numeric trackStringID (ns.db.gearLadder.trackKey) so a later read without
	a name still finds it. A track we cannot match shows its steps and no crest advice — never a guessed crest.

	📌 Costs: 20 crests per step (MEASURED, ItemExtendedCost 11457–11481). The slot discount ("cheaper or free if you
	had a higher item there") is real but not readable here, so the window says "about" and lets the NPC show the price.
]]

local STEP_COST = 20
local ORDER = { "adventurer", "veteran", "champion", "hero", "myth" }

local panel
local PAD, WIDTH, GAP = 14, 380, 3

local function L(key)
	return (ns.L and ns:L(key)) or key
end

local function DB()
	ns.db = ns.db or {}
	ns.db.gearLadder = ns.db.gearLadder or {}
	ns.db.gearLadder.trackKey = ns.db.gearLadder.trackKey or {}
	return ns.db.gearLadder
end

local SLOT_KEYS = {
	[1] = "HEADSLOT", [2] = "NECKSLOT", [3] = "SHOULDERSLOT", [5] = "CHESTSLOT", [6] = "WAISTSLOT",
	[7] = "LEGSSLOT", [8] = "FEETSLOT", [9] = "WRISTSLOT", [10] = "HANDSSLOT", [11] = "FINGER0SLOT",
	[12] = "FINGER1SLOT", [13] = "TRINKET0SLOT", [14] = "TRINKET1SLOT", [15] = "BACKSLOT",
	[16] = "MAINHANDSLOT", [17] = "SECONDARYHANDSLOT",
}

--------------------------------------------------------------------------------
-- The REAL price, learned at the upgrade NPC.
--
-- 🔴 Rob, 19 Oct 2026 (site chat): Blizzard's window showed "Total Cost: 10" for a Veteran 2/6 → 3/6 step while this
-- window assumed 20. Two research rounds: 20 is the base price, and a discount (this slot's high watermark, or the
-- Warband discount from the "… of the Mist" achievements) halves or removes it — the server decides, the UI only shows
-- `discountInfo`. C_ItemUpgrade.GetItemUpgradeItemInfo() reads the item in the NPC's slot only (MEASURED in
-- Blizzard_ItemUpgradeUI.lua @12.1.5: entry [1] is the current level, entry [k+1] holds step k's costs), so the price is
-- remembered per item whenever the player puts one in, and used here while that item is still on the same step.
--------------------------------------------------------------------------------
local function PriceStore()
	local db = DB()
	db.price = db.price or {}
	return db.price
end

local function ItemIDFromLink(link)
	return type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

local function LearnPriceFromNPC()
	if not (C_ItemUpgrade and C_ItemUpgrade.GetItemUpgradeItemInfo and C_ItemUpgrade.GetItemHyperlink) then
		return
	end
	local okI, info = pcall(C_ItemUpgrade.GetItemUpgradeItemInfo)
	local okL, link = pcall(C_ItemUpgrade.GetItemHyperlink)
	local id = okL and ItemIDFromLink(link) or nil
	if not (okI and type(info) == "table" and id and type(info.upgradeLevelInfos) == "table") then
		return
	end
	local nextStep = info.upgradeLevelInfos[2]
	local costs = nextStep and nextStep.currencyCostsToUpgrade
	local first = type(costs) == "table" and costs[1] or nil
	-- What we read, kept for the SavedVariables file so a price question can be settled from the client.
	DB().lastNPCRead = {
		itemID = id, currUpgrade = info.currUpgrade, maxUpgrade = info.maxUpgrade,
		levels = #info.upgradeLevelInfos, hasNext = nextStep and true or false,
		currencyRows = type(costs) == "table" and #costs or -1,
		cost = first and first.cost, discounted = first and first.discountInfo and first.discountInfo.isDiscounted,
		failure = nextStep and nextStep.failureMessage,
	}
	-- Why it is cheaper, as the server says (ItemUpgradeCostDiscountInfo, MEASURED in the 12.1.5 API docs). Rob, 19 Oct:
	-- "ik zie niet waarom het goedkoper is" — the reason is on the green number's tooltip, and now in this record too.
	local d = first and first.discountInfo
	if type(d) == "table" then
		local r = DB().lastNPCRead
		r.accountWide = d.isAccountWideDiscount
		r.watermark = d.discountHighWatermark
		r.thisCharacter = d.doesCurrentCharacterMeetHighWatermark
		r.partialTwoHand = d.isPartialTwoHandDiscount
	end
	if not nextStep or nextStep.failureMessage then
		return
	end
	-- ⚠️ No currency row = no price learned. On 19 Oct this briefly counted as "free", from a screenshot misread by us
	-- (a tooltip covered the red "20"; Rob's second screenshot showed 20). An empty row can also mean the data has not
	-- arrived yet, and calling that free would tell a player they can upgrade when they cannot.
	local cost = first and tonumber(first.cost) or nil
	if not cost then
		return
	end
	-- The step is stored as C_Item.GetItemUpgradeInfo counts it — the same reader the window uses — so the two can
	-- never disagree on whether "2" means the same step (currUpgrade's base is not measured).
	local cur = tonumber(info.currUpgrade)
	if C_Item and C_Item.GetItemUpgradeInfo then
		local okU, u = pcall(C_Item.GetItemUpgradeInfo, link)
		if okU and type(u) == "table" and tonumber(u.currentLevel) then
			cur = tonumber(u.currentLevel)
		end
	end
	DB().lastNPCRead.curFromLink = cur
	PriceStore()[id] = {
		cur = cur,
		cost = cost,
		discounted = (first.discountInfo and first.discountInfo.isDiscounted) and true or nil,
	}
	if ns.RefreshGearLadder then
		ns.RefreshGearLadder()
	end
end

do
	local watcher = CreateFrame("Frame")
	for _, e in ipairs({ "ITEM_UPGRADE_MASTER_SET_ITEM", "ITEM_UPGRADE_MASTER_UPDATE" }) do
		pcall(watcher.RegisterEvent, watcher, e)
	end
	watcher:SetScript("OnEvent", function()
		pcall(LearnPriceFromNPC)
	end)
end

--------------------------------------------------------------------------------
-- The price worked out in advance (Rob, 19 Oct 2026: "we blijven zoeken en gokken zo" → "ja doe maar").
--
-- Item level per step, Season 2 — MEASURED (wago 12.1.5.70448, ItemBonusListGroupEntry 614–618; four guides agree).
-- The discount rule — Blizzard Support 336964 (official: per character, Warband-wide only after the achievement) and
-- Wowhead (size: free on your own watermark, half for the Warband). MEASURED once on Rob's alt, 19 Oct: Adventurer of
-- the Mist done, trinket watermark 269 (character) / 308 (account), a 269 → 272 step cost 10. The FREE case has not been
-- seen in a client yet (GUIDE). A price learned at the NPC always wins over this.
--------------------------------------------------------------------------------
local TRACK_ILVL = {
	adventurer = { 266, 269, 272, 276, 279, 282 },
	veteran = { 279, 282, 285, 289, 292, 295 },
	champion = { 292, 295, 298, 302, 305, 308 },
	hero = { 305, 308, 311, 315, 318, 321 },
	myth = { 318, 321, 324, 328, 331, 334 },
}

local function AchievementDone(key)
	for _, tier in ipairs(ns.DAWNCREST_TIERS or {}) do
		if tier.key == key and tier.season2AchievementId and GetAchievementInfo then
			local ok, _, _, _, done = pcall(GetAchievementInfo, tier.season2AchievementId)
			return ok and done == true
		end
	end
	return false
end

--- character and account high watermark for an item's slot, or nil (MEASURED to work away from the NPC, 19 Oct).
local function Watermarks(link)
	if not (C_ItemUpgrade and C_ItemUpgrade.GetHighWatermarkForItem and link) then
		return nil, nil
	end
	local ok, char, acct = pcall(C_ItemUpgrade.GetHighWatermarkForItem, link)
	if not ok then
		return nil, nil
	end
	return tonumber(char), tonumber(acct)
end

--- Price of one step to `targetIlvl`: cost, reason ("free" / "half" / "full"), or nil when unreadable.
local function RulePrice(key, targetIlvl, charWM, acctWM, achDone)
	if not (targetIlvl and charWM) then
		return nil
	end
	if charWM >= targetIlvl then
		return 0, "free"
	end
	if achDone and acctWM and acctWM >= targetIlvl then
		return STEP_COST / 2, "half"
	end
	return STEP_COST, "full"
end

--- The next step's price for an equipped item: learned (exact) when we saw it at its current step, else nil.
local function KnownNextCost(link, cur)
	local p = PriceStore()[ItemIDFromLink(link) or -1]
	if p and p.cur == cur then
		return p.cost, p.discounted
	end
	return nil
end

local function SlotName(slot)
	local k = SLOT_KEYS[slot]
	return (k and _G[k]) or ("Slot " .. tostring(slot))
end

local function CrestInfo(key)
	local qty, id = 0, nil
	if ns.MH_GetTierCrest then
		qty, id = ns.MH_GetTierCrest(key)
	end
	local name, desc
	if id and C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo then
		local ok, info = pcall(C_CurrencyInfo.GetCurrencyInfo, id)
		if ok and type(info) == "table" then
			name, desc = info.name, info.description
		end
	end
	return tonumber(qty) or 0, name, desc
end

--- The "Earned from …" part of a crest's own description, as one short line, or nil.
--- The game writes it as the LAST paragraph: a heading line ("Earned from the following activities:") and then one
--- "- activity" per line (MEASURED, docs/CREST_SOURCES_MEASURED.md). That shape is the same in every client language,
--- so we take the last paragraph's "- " lines and never look for English words.
function ns.GearLadderSourceLine(desc)
	if type(desc) ~= "string" or desc == "" then
		return nil
	end
	desc = desc:gsub("\r", "")
	local last = desc:match(".*\n%s*\n(.-)%s*$") or desc
	local items = {}
	for line in (last .. "\n"):gmatch("(.-)\n") do
		local item = line:match("^%s*[-•]%s*(.-)%s*$")
		if item and item ~= "" then
			items[#items + 1] = item
		end
	end
	if #items == 0 then
		return nil
	end
	return table.concat(items, " · ")
end

--- Which tier key ("champion" …) a track belongs to, or nil.
local function TrackKey(trackID, trackName, crestNames)
	local db = DB()
	if trackID and db.trackKey[trackID] then
		return db.trackKey[trackID]
	end
	if type(trackName) == "string" and trackName ~= "" then
		local low = trackName:lower()
		for _, key in ipairs(ORDER) do
			local n = crestNames[key]
			if type(n) == "string" and n:lower():find(low, 1, true) then
				if trackID then
					db.trackKey[trackID] = key
				end
				return key
			end
		end
	end
	return nil
end

--- Read the gear. Returns groups (one per track, low to high), readable count.
local function ReadGear()
	local crestNames, crests = {}, {}
	for _, key in ipairs(ORDER) do
		local qty, name, desc = CrestInfo(key)
		crestNames[key] = name
		crests[key] = { qty = qty, name = name, desc = desc }
	end
	local groups, byKey, unknown = {}, {}, {}
	local readable = 0
	if not (GetInventoryItemLink and C_Item and C_Item.GetItemUpgradeInfo) then
		return groups, 0, crests, unknown
	end
	for slot = (INVSLOT_FIRST_EQUIPPED or 1), (INVSLOT_LAST_EQUIPPED or 17) do
		local link = GetInventoryItemLink("player", slot)
		if link then
			local ok, info = pcall(C_Item.GetItemUpgradeInfo, link)
			if ok and type(info) == "table" then
				local cur, max = tonumber(info.currentLevel), tonumber(info.maxLevel)
				if cur and max and max > 0 then
					readable = readable + 1
					local key = TrackKey(tonumber(info.trackStringID), info.trackString, crestNames)
					local item = { slot = slot, cur = cur, max = max, open = math.max(0, max - cur), link = link }
					if key then
						local g = byKey[key]
						if not g then
							g = { key = key, name = info.trackString, items = {}, open = 0 }
							byKey[key] = g
						end
						g.items[#g.items + 1] = item
						g.open = g.open + item.open
					else
						item.trackName = info.trackString
						unknown[#unknown + 1] = item
					end
				end
			end
		end
	end
	for _, key in ipairs(ORDER) do
		if byKey[key] then
			groups[#groups + 1] = byKey[key]
		end
	end
	return groups, readable, crests, unknown
end

--- For the Overview page's gear card (3 Dec 2026): upgrade steps still open on the equipped gear, and how many of
--- those the crests in the bag pay for at the full price of STEP_COST each (a discount only makes it more, so the
--- card says "at least"). nil when no item could be read — the card then says nothing rather than "0".
function ns.GetGearLadderSummary()
	local ok, groups, readable, crests = pcall(ReadGear)
	if not ok or not readable or readable == 0 then
		return nil
	end
	local open, afford = 0, 0
	for _, g in ipairs(groups) do
		open = open + g.open
		local have = crests[g.key] and tonumber(crests[g.key].qty) or 0
		afford = afford + math.min(g.open, math.floor(have / STEP_COST))
	end
	return open, afford, readable
end

local function EnsurePanel()
	if panel then
		return panel
	end
	local f = CreateFrame("Frame", "MidnightHelperGearLadder", UIParent, "BackdropTemplate")
	f:SetSize(WIDTH, 200)
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
	f:SetFrameStrata("HIGH")
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	if f.SetBackdrop then
		f:SetBackdrop({
			bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
			edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
			tile = true, tileSize = 32, edgeSize = 32,
			insets = { left = 11, right = 12, top = 12, bottom = 11 },
		})
		f:SetBackdropColor(0.06, 0.06, 0.1, 0.95)
	end
	tinsert(UISpecialFrames, f:GetName())
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", f, "TOPRIGHT", 2, 2)
	f._lines = {}
	f:SetScript("OnEvent", function()
		if f:IsShown() then
			ns.RefreshGearLadder()
		end
	end)
	for _, e in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "CURRENCY_DISPLAY_UPDATE" }) do
		pcall(f.RegisterEvent, f, e)
	end
	panel = f
	return f
end

function ns.RefreshGearLadder()
	local f = panel
	if not (f and f:IsShown()) then
		return
	end
	for _, fs in ipairs(f._lines) do
		fs:Hide()
	end
	local y, n = -PAD, 0
	local function Add(text, r, g, b, template, gap)
		n = n + 1
		local fs = f._lines[n]
		if not fs then
			fs = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
			fs:SetJustifyH("LEFT")
			fs:SetWordWrap(true)
			f._lines[n] = fs
		end
		local tpl = template or "GameFontHighlight"
		if ns.MHScalableFont then
			fs:SetFontObject(ns.MHScalableFont(tpl))
		end
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
		fs:SetPoint("RIGHT", f, "RIGHT", -PAD - (n == 1 and 18 or 0), 0)
		fs:SetTextColor(r, g, b)
		fs:SetText(text)
		fs:Show()
		y = y - (fs:GetStringHeight() or 14) - GAP - (gap or 0)
	end

	Add(L("GEARLADDER_TITLE"), 1, 0.9, 0.55, "GameFontNormal", 4)
	if GetAverageItemLevel then
		local _, equipped = GetAverageItemLevel()
		if equipped then
			Add((L("GEARLADDER_ILVL_FMT")):format(math.floor(equipped + 0.5)), 0.85, 0.85, 0.85, nil, 6)
		end
	end

	local groups, readable, crests, unknown = ReadGear()
	if readable == 0 then
		Add(L("GEARLADDER_UNREADABLE"), 0.85, 0.7, 0.35)
		f:SetHeight(math.abs(y) + PAD)
		return
	end

	-- Step 1: what you can do right now — crests you hold for items that can still go up.
	Add(L("GEARLADDER_NOW_HEAD"), 1, 0.82, 0.2, nil, 2)
	local anyNow, anyEstimate = false, false
	for _, g in ipairs(groups) do
		local c = crests[g.key]
		local have = c and c.qty or 0
		-- Every open step's price: the learned one for an item's next step, 20 (the base price) for the rest, then
		-- count the cheapest first. A learned price makes the count exact for that step; 20 is an upper bound.
		local stepCosts, estimated = {}, false
		local nFree, nHalf = 0, 0
		local achDone = AchievementDone(g.key)
		local ladder = TRACK_ILVL[g.key]
		for _, it in ipairs(g.items) do
			local charWM, acctWM = Watermarks(it.link)
			for s = 1, it.open do
				local cost, why
				if s == 1 then
					cost = KnownNextCost(it.link, it.cur)
				end
				if cost == nil and ladder then
					cost, why = RulePrice(g.key, ladder[it.cur + s], charWM, acctWM, achDone)
				end
				if cost == nil then
					estimated, cost = true, STEP_COST
				end
				if why == "free" then
					nFree = nFree + 1
				elseif why == "half" then
					nHalf = nHalf + 1
				end
				stepCosts[#stepCosts + 1] = cost
			end
		end
		table.sort(stepCosts)
		local steps, spent = 0, 0
		for _, cost in ipairs(stepCosts) do
			if spent + cost > have then
				break
			end
			spent, steps = spent + cost, steps + 1
		end
		anyEstimate = anyEstimate or estimated
		local trackName = g.name or g.key
		local line = (L("GEARLADDER_TRACK_FMT")):format(trackName, #g.items, g.open, have)
		if g.open == 0 then
			Add("• " .. line .. " " .. L("GEARLADDER_TRACK_FULL"), 0.7, 0.7, 0.7)
		elseif steps > 0 then
			anyNow = true
			Add("• " .. line, 0.45, 0.9, 0.45)
			Add("    " .. (L(steps == 1 and (estimated and "GEARLADDER_CAN_NOW_ATLEAST_ONE" or "GEARLADDER_CAN_NOW_ONE") or (estimated and "GEARLADDER_CAN_NOW_ATLEAST_FMT" or "GEARLADDER_CAN_NOW_FMT"))):format(steps), 0.45, 0.9, 0.45)
		else
			Add("• " .. line, 0.9, 0.9, 0.9)
			local cheapest = stepCosts[1] or STEP_COST
			Add("    " .. (L("GEARLADDER_NEED_FMT")):format(math.max(1, cheapest - have), trackName), 0.75, 0.75, 0.75)
		end
		if g.open > 0 and (nFree > 0 or nHalf > 0) then
			Add("    " .. (L("GEARLADDER_DISCOUNT_FMT")):format(nFree, nHalf), 0.55, 0.85, 0.55, "GameFontHighlightSmall")
		end
		-- Where this kind of crest comes from, in the game's own words (Rob, 19 Oct: "hoe ik aan Adventurer, Veteran,
		-- Champion crest kom ... hoort ook bij dit venster").
		local src = ns.GearLadderSourceLine and ns.GearLadderSourceLine(c and c.desc)
		if src and g.open > 0 then
			Add("    " .. (L("GEARLADDER_SOURCES_FMT")):format(src), 0.7, 0.8, 0.95, "GameFontHighlightSmall")
		end
		-- The slots that can still go up, lowest step first.
		local open = {}
		for _, it in ipairs(g.items) do
			if it.open > 0 then
				open[#open + 1] = it
			end
		end
		table.sort(open, function(a, b) return a.cur < b.cur end)
		if #open > 0 then
			local parts = {}
			for i = 1, math.min(#open, 6) do
				parts[#parts + 1] = ("%s %d/%d"):format(SlotName(open[i].slot), open[i].cur, open[i].max)
			end
			if #open > 6 then
				parts[#parts + 1] = "…"
			end
			Add("    " .. table.concat(parts, ", "), 0.6, 0.6, 0.6, "GameFontHighlightSmall")
		end
	end
	for _, it in ipairs(unknown) do
		Add(("• %s: %s %d/%d"):format(SlotName(it.slot), tostring(it.trackName or "?"), it.cur, it.max), 0.7, 0.7, 0.7)
	end
	if anyNow or anyEstimate then
		Add(L(anyEstimate and "GEARLADDER_WHERE_ESTIMATE" or "GEARLADDER_WHERE_RULES"), 0.45, 0.9, 0.45, nil, 2)
	end
	-- The weekly crest pack from Vaeli's housing quest (20 Oct 2026, plan item B): crests the game's own crest text
	-- never mentions. Only while something can still go up, and only at level 90 (WoWDB: required level 90).
	local anyOpenSlot = false
	for _, g in ipairs(groups) do
		if (g.open or 0) > 0 then
			anyOpenSlot = true
		end
	end
	if anyOpenSlot and (UnitLevel("player") or 0) >= 90 then
		Add(L("GEARLADDER_VAELI_TIP"), 0.7, 0.8, 0.95, "GameFontHighlightSmall", 2)
	end
	y = y - 6

	-- Step 2: the next kind of item up — the track one above most of your items — and where its crests come from,
	-- in the game's own words.
	local most, mostN = nil, 0
	-- `>=` and groups run low to high, so a tie goes to the HIGHER kind (Rob's screenshot 19 Oct: 4 Adventurer and
	-- 4 Champion items, and the window pointed him at Veteran instead of Hero).
	for _, g in ipairs(groups) do
		if #g.items >= mostN then
			most, mostN = g.key, #g.items
		end
	end
	local nextKey
	for i, key in ipairs(ORDER) do
		if key == most then
			nextKey = ORDER[i + 1]
		end
	end
	if nextKey then
		local c = crests[nextKey]
		Add((L("GEARLADDER_NEXT_HEAD_FMT")):format((c and c.name) or nextKey), 1, 0.82, 0.2, nil, 2)
		if c and type(c.desc) == "string" and c.desc ~= "" then
			local desc = c.desc:gsub("\r", "") -- one value: gsub's count must not become the colour
			Add(desc, 0.75, 0.75, 0.75, "GameFontHighlightSmall", 2)
		end
	end
	Add(L("GEARLADDER_TIPS"), 0.85, 0.85, 0.85, nil, 4)
	Add(L("GEARLADDER_FOOT"), 0.6, 0.6, 0.6, "GameFontHighlightSmall")
	f:SetHeight(math.abs(y) + PAD)
end

function ns.ShowGearLadder()
	local f = EnsurePanel()
	f:Show()
	ns.RefreshGearLadder()
end

function ns.ToggleGearLadder()
	if panel and panel:IsShown() then
		panel:Hide()
		return
	end
	ns.ShowGearLadder()
end
