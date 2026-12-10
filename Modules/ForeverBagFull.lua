local _, ns = ...

--[[
	ForeverBagFull.lua — WoW Forever: "Bags full" — the three cheapest things in your bags, and WHY they can go (idea 1,
	option MIDDEL, step 1). Rob, 20 Nov 2026 (via sparring), verbatim: "Beide ja" on "Tas vol: Middel, in twee stappen?".
	His idea: "Wanneer je tas vol zit, kijken wat is dan het goedkoopste. Wat is trash … En of wat je kan looten dat beter is
	of meer waarde heeft."

	Step 1 (this file): MH does NOTHING to your items. When the game says your bags are full (UI_ERROR_MESSAGE with
	ERR_INV_FULL — what Blizzard's own LootFrame listens for, GEMETEN in the Forever UI source 1.60.1.70959), a small window
	lists the three cheapest items (vendor value x stack) with the reason, and, while a loot window is open, compares the
	loot with your cheapest item. You throw away or sell yourself.
	Never suggested: quest items, profession tools (ns.ForeverIsTool, ForeverToolGuard.lua), food, drink, ammunition and
	class reagents, poisons, potions, elixirs, flasks, bandages, scrolls, keys, bags, recipes and books you learn from
	(KeepKind, 22 Nov 2026), ingredients for a profession
	you have (ns.ReagentUseText green), gear better than what you wear (ns.ForeverGearTipText), Rare and better (Forever
	asks you to type DELETE for those), items without a vendor value unless they are grey, special bags.
	Step 2 (built 20 Nov 2026 after Rob's test, see the Step 2 block below): Destroy per row (with a "sure?"), Pick up the
	loot, and "Sell MH junk" at a vendor — only ever from a click. /mh bagfull test calls DeleteCursorItem (empty cursor)
	and UseContainerItem (empty slot) from a click and records whether the game blocked them, and whether you stood at a
	vendor. No item can be lost by the test.
	22 Nov 2026 (Rob via sparring: "tas 1 2 3", 1): a spare normal bag + an empty bag slot = first row, one click to put
	it on (SpareBag, EquipSpare). Nothing leaves your bags that way.
	/mh bagfull           what MH saw last and why it showed or stayed quiet; /mh bagfull show = the window now (same door)
	/mh bagfull on|off    the automatic window (default on)
	22 Nov 2026 (Rob via sparring: "tas 1 2 3"): 2 = the window also opens when almost full (the limit of /mh bags, 2 free
	by default; ForeverWarnings.lua calls ns.ForeverBagAlmostFull), switch /mh bagfull early on|off and Quiet helpers.
	3 = grey without a vendor value may be offered too (only grey; Sell MH junk leaves it).
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local C = C_Container
local LAST_BAG = NUM_BAG_SLOTS or 4
local GAP = 20 -- seconds: the automatic window at most once per this many seconds
local last = { why = "nothing seen yet", at = nil }

local function Settings()
	ns.db = ns.db or {}
	ns.db.foreverBagFull = type(ns.db.foreverBagFull) == "table" and ns.db.foreverBagFull or { on = true }
	local s = ns.db.foreverBagFull
	if s.on == nil then s.on = true end
	return s
end

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Money(c)
	if ns.ForeverStyle and ns.ForeverStyle.Money then
		local ok, s = pcall(ns.ForeverStyle.Money, c)
		if ok and s then
			return s
		end
	end
	if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
		local ok, s = pcall(C_CurrencyInfo.GetCoinTextureString, c)
		if ok and s then
			return s
		end
	end
	return tostring(c)
end

local function SellPrice(idOrLink)
	local f = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	if not f then
		return nil
	end
	local ok, name, _, _, _, _, _, _, _, equipLoc, _, price = pcall(f, idOrLink)
	if not ok or not name then
		if C_Item and C_Item.RequestLoadItemDataByID and type(idOrLink) == "number" then
			pcall(C_Item.RequestLoadItemDataByID, idOrLink)
		end
		return nil
	end
	return tonumber(price), equipLoc
end

local function IsQuestItem(bag, slot)
	if C and C.GetContainerItemQuestInfo then
		local ok, q = pcall(C.GetContainerItemQuestInfo, bag, slot)
		if ok and type(q) == "table" and (q.isQuestItem or q.questID) then
			return true
		end
	end
	return false
end

--- Is it a profession tool, in the widest sense? 20 Nov 2026, Rob's own test (screenshot): the window offered his
--- [Fishing Pole] as "Gear that is not better than what you wear" — "Hij wil mijn fishing pole weggooien. Maar mijn fishing
--- pole die wil ik niet weggooien, want die heb ik nodig om te vissen." ForeverToolGuard's list has no rods, so:
---   1. ForeverToolGuard's tools (pick, knife, hammer, spanner, runed rods, philosopher's stone …);
---   2. every fishing pole by kind (weapon subclass Fishing Pole), whatever its id;
---   3. the fishing poles MH knows by id (ForeverVendors.lua, the fishing category's "have" list);
---   4. item class Profession (19), in case Forever has profession gear.
--- Whether you have the profession does not matter: a tool is never suggested.
local FISHING_POLES = { [6256] = true, [6365] = true, [6366] = true, [6367] = true, [12225] = true, [19022] = true,
	[19970] = true }
local POLE_SUBCLASS = (Enum and Enum.ItemWeaponSubclass and Enum.ItemWeaponSubclass.Fishingpole) or 20
local function IsTool(id)
	if ns.ForeverIsTool and ns.ForeverIsTool(id) then
		return true
	end
	if FISHING_POLES[id] then
		return true
	end
	local f = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if f then
		local ok, _, _, _, _, _, classID, subclassID = pcall(f, id)
		if ok and ((classID == 2 and subclassID == POLE_SUBCLASS) or classID == 19) then
			return true
		end
	end
	return false
end

--- What you carry to use: food, drink, ammunition, the reagents of class spells, and quest items by their item class.
--- 22 Nov 2026 (bags, point a): GEMETEN in DB2 1.60.1.71037, all of these passed the filter before: 286 sellable kinds of
--- food and drink, 14 of ammunition, the class reagents (Rune of Teleportation, Ankh, Symbol of Kings ...).
---   FOOD_ELSEWHERE = a Food or Drink spell, but not item class 0/5 (raw fish, holiday food, a few new Forever dishes).
---   class reagents = item class 5 and 15/1; Blinding Powder is the one that a class spell uses and is filed as Junk.
local FOOD_ELSEWHERE = { [4603] = true, [5845] = true, [6289] = true, [6291] = true, [6303] = true, [6308] = true,
	[6317] = true, [6361] = true, [6362] = true, [6458] = true, [8365] = true, [8959] = true, [13754] = true,
	[13756] = true, [13758] = true, [13759] = true, [13760] = true, [13888] = true, [13889] = true, [17405] = true,
	[19997] = true, [20388] = true, [20389] = true, [20390] = true, [21071] = true, [21153] = true, [21241] = true,
	[23161] = true, [206177] = true, [232436] = true, [232438] = true, [238637] = true, [238639] = true,
	[240945] = true, [251917] = true, [275893] = true }
-- 22 Nov 2026 (Rob via sparring: "alles advies" = option B). Most have their own item class (see KeepKind); these are
-- the ones DB2 1.60.1.71037 files under Other, Junk or Trade Goods (GEMETEN, item by item).
local CARRY_ELSEWHERE = {}
for kind, ids in pairs({
	poison = "2892 2893 3775 3776 5237 6947 6949 6950 6951 8926 8927 8928 8984 8985 9186 10918 10920 10921 10922 20844 "
		.. "217345 217346 217347 226374 234444",
	["potion or elixir"] = "18839 18841 210708 223912 223913 223914 241655 241656",
	["bandage or anti-venom"] = "6452 6453 19440 232433 255715",
	scroll = "211800 211953 211954 211955 211956 211957 213549 213550 213551 216879 216880 220792 223171 229897 277484 "
		.. "277491",
	key = "15869 15870 15871 15872 282285",
}) do
	for id in ids:gmatch("%d+") do
		CARRY_ELSEWHERE[tonumber(id)] = kind
	end
end
local CONSUMABLE = { [1] = "potion or elixir", [2] = "potion or elixir", [3] = "flask", [4] = "scroll",
	[7] = "bandage or anti-venom" }
-- 22 Nov 2026 (Rob via sparring: "dieren ja"): everything else that teaches you something: companion pets, mounts and
-- the like. GEMETEN in DB2 1.60.1.71037 (item effect learn, or a Learn Spell effect): 63 of these 511 could be
-- offered before; the others are listed too, so Destroy refuses them by itself.
local TEACHES = {}
for id in ([[
875 1041 1132 1133 1134 2411 2414 4401 5655 5656 5665 5668 5864 5872 5873 5874 5875 8485 8486 8487
8488 8489 8490 8491 8492 8494 8495 8496 8497 8498 8499 8500 8501 8563 8583 8586 8588 8591 8592 8595
8628 8629 8630 8631 8632 8633 10360 10361 10392 10393 10394 10398 10822 11023 11026 11027 11110
11474 11825 11826 11903 12264 12302 12303 12325 12326 12327 12330 12351 12353 12354 12529 13086
13317 13321 13322 13323 13324 13325 13326 13327 13328 13329 13331 13332 13333 13334 13335 13582
13583 13584 14062 15277 15290 15292 15293 15996 16338 16339 16343 16344 18241 18242 18243 18244
18245 18246 18247 18248 18766 18767 18768 18772 18773 18774 18776 18777 18778 18785 18786 18787
18788 18789 18790 18791 18793 18794 18795 18796 18797 18798 18902 19029 19030 19054 19055 19450
19872 19902 20221 20371 20769 21218 21277 21301 21305 21308 21309 21321 21323 21324 22114 22235
22780 22781 23002 23007 23015 23083 23193 23712 23713 23720 33154 46102 74610 74611 98550 203726
203751 203752 203753 203990 203991 203993 203994 204174 204441 204703 204716 204795 204806 204809
204912 205022 205215 205218 205228 205230 205420 205683 205685 205897 205905 205932 205940 205942
205943 205944 205945 205946 205947 205948 205949 205950 205951 205952 205953 205979 206032 206155
206168 206169 206264 206376 206381 206382 206383 206384 206385 206386 206387 206388 206389 206390
206391 206954 206963 206970 206985 206989 206992 208414 208687 208689 208701 208741 208744 208750
208754 208758 208764 208767 208771 208772 208777 208778 208799 208828 208849 208851 208854 209028
209852 210015 210137 210195 210229 210252 210322 210500 210534 210569 210573 210589 210596 210653
210655 210746 210811 210817 210818 210820 210822 210823 210824 210825 210979 210980 211205 211301
211385 211387 211390 211391 211392 211393 211472 211476 211477 211488 211490 211498 211499 211514
211530 211531 211691 212548 212549 212551 212552 212559 212560 212561 212562 213074 213086 213090
213093 213094 213096 213098 213100 213101 213102 213103 213104 213109 213110 213111 213112 213117
213118 213119 213120 213122 213123 213124 213125 213126 213128 213129 213130 213131 213132 213136
213137 213138 213139 213140 213141 213142 213143 213144 213513 213594 213599 216492 216606 216748
217736 219147 220164 220165 220217 220360 220610 220612 220613 220614 220616 220617 220618 220682
220687 220754 220791 220913 220915 221020 221267 221428 221433 221445 221461 221473 221480 221481
221482 221483 221487 221488 221489 221490 221499 221510 221511 221512 221513 221514 221515 221516
221517 221978 221979 221980 221981 223147 223288 225686 225687 225688 225689 225690 225691 225740
225838 225914 225955 226252 226406 226407 226408 226409 226410 226411 226412 226413 226414 226415
226416 226417 226418 226419 226587 226679 226680 226694 227444 227456 227746 227749 227921 227922
228123 228124 228126 229368 231828 231829 232458 232459 232460 232461 232462 234465 235597 235598
235599 235600 235601 235602 235603 235604 235605 249895 249896 249897 249898 262766 265838 265839
265840 268109 268502 268503 268879 269671 269673 269678 269681 269682 269683 269830 274706 274799
274930 274933 274956 275682 275818 275993 276063 276275 277508 277714 277718 277960 280347 280456
280544 280611 280614 280615 280697 280699 280703 280794 280795 280797 280801 280803 281166 281167
281168 284664 285354 286724 286727 286756
]]):gmatch("%d+") do
	TEACHES[tonumber(id)] = true
end
local BLINDING_POWDER = 5530
local WRAPPED_GIFT = 13367 -- grey and worth nothing (DB2), but there is a present in it
--- The reason this item is never suggested or destroyed by MH, or nil.
local function KeepKind(id)
	if FOOD_ELSEWHERE[id] then
		return "food or drink"
	elseif id == WRAPPED_GIFT then
		return "a wrapped gift"
	elseif CARRY_ELSEWHERE[id] then
		return CARRY_ELSEWHERE[id]
	elseif TEACHES[id] then
		return "pet, mount or other thing you learn from"
	elseif id == BLINDING_POWDER then
		return "class reagent"
	end
	local f = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not f then
		return "item kind not readable"
	end
	local ok, _, _, _, _, _, class, sub = pcall(f, id)
	if not ok or type(class) ~= "number" then
		return "item kind not readable" -- not knowing is never a reason to throw away
	end
	if class == 0 and sub == 5 then
		return "food or drink"
	elseif class == 6 then
		return "ammunition"
	elseif class == 5 or (class == 15 and sub == 1) then
		return "class reagent"
	elseif class == 12 then
		return "quest item"
	elseif class == 0 and CONSUMABLE[sub] then
		return CONSUMABLE[sub]
	elseif class == 1 or class == 11 then
		return "bag"
	elseif class == 9 then
		return "recipe or book"
	elseif class == 13 then
		return "key"
	end
	return nil
end

--- Is it an ingredient for a profession you have? (ReagentUse.lua colours that line green.)
local function ForMyProfession(id)
	if not ns.ReagentUseText then
		return false
	end
	local ok, text, r = pcall(ns.ReagentUseText, id)
	return ok and text ~= nil and r == 0.37
end

-- Slots per normal bag (DB2 ItemSparse.ContainerSlots, item class 1/0, 1.60.1.71037): the biggest spare bag goes first.
local BAG_SLOTS = {}
for n, ids in pairs({
	[6] = "805 828 2115 4238 4496 4930 4957 5081 5571 5572 6756 11845 256935 277200 277977 279936 279939 280088 282015",
	[8] = "855 856 965 1537 2082 2657 3233 3298 3343 3568 4240 4498 5573 5574 5603 5762 6754 277332 282016 287971",
	[10] = "804 857 918 930 931 933 1470 1724 1729 3352 4241 4245 4497 5575 5576 5763 270017 282017",
	[12] = "1623 1652 1725 3762 4499 4981 5764 5765 10050 16057 221498 276891",
	[14] = "1685 3914 9587 10051 11324 14046 19291 269504",
	[16] = "4500 4501 10683 10959 20400 22233",
	[18] = "13330 14155 17966 19914 22679 227844 260307 262801",
	[20] = "1977 14156",
	[24] = "239147",
	[30] = "239148",
	[40] = "277845",
}) do
	for id in ids:gmatch("%d+") do
		BAG_SLOTS[tonumber(id)] = n
	end
end

local function IsNormalBag(id)
	local f = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not f then
		return false
	end
	local ok, _, _, _, _, _, class, sub = pcall(f, id)
	return ok and class == 1 and sub == 0
end

--- A normal bag lying in your bags while a bag slot is empty: { bag, slot, id, link, icon, name, n, slots, inv }, or
--- nil and why not. inv = the inventory slot of that empty bag slot.
local function SpareBag()
	if not (C and C.ContainerIDToInventoryID and C.GetContainerNumSlots and GetInventoryItemID) then
		return nil, "bag slots not readable"
	end
	local inv
	for bag = 1, LAST_BAG do
		local okI, i = pcall(C.ContainerIDToInventoryID, bag)
		local okN, n = pcall(C.GetContainerNumSlots, bag)
		if okI and type(i) == "number" and okN and n == 0 then
			local okW, worn = pcall(GetInventoryItemID, "player", i)
			if okW and worn == nil then
				inv = i
				break
			end
		end
	end
	if not inv then
		return nil, "no empty bag slot"
	end
	local best
	for bag = 0, LAST_BAG do
		local okN, count = pcall(C.GetContainerNumSlots, bag)
		for slot = 1, (okN and count) or 0 do
			local ok, info = pcall(C.GetContainerItemInfo, bag, slot)
			if ok and type(info) == "table" and Readable(info.itemID) and not info.isLocked and IsNormalBag(info.itemID) then
				local size = BAG_SLOTS[info.itemID] or 0
				if not best or size > best.slots then
					best = { bag = bag, slot = slot, id = info.itemID, link = info.hyperlink, icon = info.iconFileID,
						name = info.itemName, n = info.stackCount or 1, slots = size, inv = inv }
				end
			end
		end
	end
	if not best then
		return nil, "an empty bag slot, but no spare normal bag"
	end
	return best
end

--- Every item that may go, cheapest first: { bag, slot, id, link, name, icon, n, value, why }; plus counts of what was
--- left out and why (for /mh bagfull).
local function Candidates()
	local out, skipped = {}, {}
	local function skip(k)
		skipped[k] = (skipped[k] or 0) + 1
	end
	if not (C and C.GetContainerNumSlots and C.GetContainerItemInfo) then
		return out, { ["no C_Container"] = 1 }
	end
	for bag = 0, LAST_BAG do
		local family = 0
		if C.GetContainerNumFreeSlots then
			local okF, _, fam = pcall(C.GetContainerNumFreeSlots, bag)
			family = okF and fam or 0
		end
		local okN, slots = pcall(C.GetContainerNumSlots, bag)
		for slot = 1, (okN and family == 0 and slots) or 0 do
			local ok, info = pcall(C.GetContainerItemInfo, bag, slot)
			if ok and type(info) == "table" and Readable(info.itemID) then
				local id, q = info.itemID, info.quality
				local price, equipLoc = SellPrice(info.hyperlink or id)
				local noValue = info.hasNoValue or (price ~= nil and price <= 0)
				if price == nil then
					skip("item data not loaded yet")
				elseif noValue and q ~= 0 then
					skip("no vendor value (only grey may go)")
				elseif noValue and info.hasLoot then
					skip("no vendor value, but there is loot in it")
				elseif type(q) == "number" and q >= 3 then
					skip("Rare or better")
				elseif IsQuestItem(bag, slot) then
					skip("quest item")
				elseif IsTool(id) then
					skip("profession tool")
				elseif KeepKind(id) then
					skip(KeepKind(id))
				elseif ForMyProfession(id) then
					skip("ingredient for your profession")
				else
					local isGear = type(equipLoc) == "string" and equipLoc ~= "" and equipLoc ~= "INVTYPE_BAG"
						and equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE"
					local upgrade = false
					if isGear and info.hyperlink and ns.ForeverGearTipText then
						local okU, t = pcall(ns.ForeverGearTipText, info.hyperlink)
						upgrade = okU and t ~= nil
					end
					if upgrade then
						skip("better than what you wear")
					else
						local worth = noValue and 0 or price * (info.stackCount or 1)
						local why = (noValue and "FBAG_WHY_GREY_NOVALUE") or (q == 0 and "FBAG_WHY_GREY") or (isGear and "FBAG_WHY_GEAR") or "FBAG_WHY_CHEAP"
						out[#out + 1] = { bag = bag, slot = slot, id = id, link = info.hyperlink, icon = info.iconFileID,
							name = info.itemName, n = info.stackCount or 1, value = worth, why = why,
							q = q }
					end
				end
			end
		end
	end
	table.sort(out, function(a, b)
		if a.value ~= b.value then
			return a.value < b.value
		end
		return (a.q or 0) < (b.q or 0)
	end)
	return out, skipped
end

--- The loot window's most valuable item you could not pick up: { link, n, value } or nil.
local function LootBest()
	if not (GetNumLootItems and GetLootSlotLink and GetLootSlotInfo) then
		return nil
	end
	local okN, n = pcall(GetNumLootItems)
	if not okN or type(n) ~= "number" then
		return nil
	end
	local best
	for i = 1, n do
		local okL, link = pcall(GetLootSlotLink, i)
		if okL and type(link) == "string" then
			local okI, _, _, qty = pcall(GetLootSlotInfo, i)
			local price = SellPrice(link)
			if price then
				local v = price * ((okI and tonumber(qty)) or 1)
				if not best or v > best.value then
					best = { link = link, n = (okI and tonumber(qty)) or 1, value = v, slot = i }
				end
			end
		end
	end
	return best
end

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------
local W, H, ROWS = 480, 360, 3
local win
local AskDestroy, LootIt, EquipSpare -- step 2, defined below (both only ever run from a click)

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverBagFull", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 0, 120)
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true, tileSize = 32, edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	if ns.RegisterMidnightDialogPopup then -- Shift+scroll and Escape
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 22, -18)
	f.title:SetPoint("RIGHT", f, "RIGHT", -36, 0)
	f.title:SetJustifyH("LEFT")
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -6, -6)
	-- 21 Nov 2026: the loot line's item link shows the game's tooltip (the rows already show the bag item's tooltip).
	if ns.ForeverHookLinks then
		ns.ForeverHookLinks(f)
	end
	f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.sub:SetPoint("TOPLEFT", 22, -44)
	f.sub:SetPoint("RIGHT", f, "RIGHT", -22, 0)
	f.sub:SetJustifyH("LEFT")
	f.rows = {}
	for i = 1, ROWS do
		local r = CreateFrame("Button", nil, f)
		r:SetSize(W - 44, 40)
		r:SetPoint("TOPLEFT", 22, -66 - (i - 1) * 46)
		r.icon = r:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(34, 34)
		r.icon:SetPoint("LEFT", 0, 0)
		r.name = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 8, -1)
		r.name:SetPoint("RIGHT", r, "RIGHT", -190, 0)
		r.name:SetJustifyH("LEFT")
		r.name:SetWordWrap(false)
		-- Step 2 (Rob, 20 Nov 2026: "toch wil ik graag die knop erbij per stuk. Dat we dat kunnen destroyen."): Destroy,
		-- with a "sure?" first. Only from this click (his test: from a timer the game blocks it).
		r.del = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
		r.del:SetSize(96, 22)
		r.del:SetPoint("RIGHT", r, "RIGHT", 0, 0)
		r.del:SetText(ns:L("FBAG_DESTROY"))
		r.del:SetScript("OnClick", function(self)
			local e = self.entry
			if e and e.inv then -- the spare bag: put it on, never the destroy path
				if EquipSpare then
					EquipSpare(e)
				end
			elseif e and AskDestroy then
				AskDestroy(e)
			end
		end)
		r.del:SetScript("OnEnter", function(self)
			local spare = self.entry and self.entry.inv
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self:GetText() or "", 1, 0.82, 0)
			GameTooltip:AddLine(ns:L(spare and "FBAG_EQUIP_TIP" or "FBAG_DESTROY_TIP"), 1, 1, 1, true)
			GameTooltip:Show()
		end)
		r.del:SetScript("OnLeave", function()
			GameTooltip:Hide()
		end)
		r.value = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		r.value:SetPoint("TOPRIGHT", r.del, "TOPLEFT", -8, 0)
		r.value:SetJustifyH("RIGHT")
		r.why = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.why:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -3)
		r.why:SetPoint("RIGHT", r.del, "LEFT", -8, 0)
		r.why:SetJustifyH("LEFT")
		r.why:SetTextColor(0.7, 0.7, 0.7)
		r:SetScript("OnEnter", function(self)
			if self.bag then
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				pcall(GameTooltip.SetBagItem, GameTooltip, self.bag, self.slot)
				GameTooltip:Show()
			end
		end)
		r:SetScript("OnLeave", function()
			GameTooltip:Hide()
		end)
		f.rows[i] = r
	end
	f.loot = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	f.loot:SetPoint("TOPLEFT", 22, -66 - ROWS * 46 - 6)
	f.loot:SetPoint("RIGHT", f, "RIGHT", -22, 0)
	f.loot:SetJustifyH("LEFT")
	-- Picking up the loot is its own click: the server frees the bag slot only after the destroy, so the same click
	-- cannot loot yet (AFGELEID; Rob's test decides).
	f.lootBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.lootBtn:SetSize(160, 22)
	f.lootBtn:SetPoint("TOPLEFT", f.loot, "BOTTOMLEFT", 0, -6)
	f.lootBtn:SetText(ns:L("FBAG_LOOT_BTN"))
	f.lootBtn:SetScript("OnClick", function(self)
		if self.slot and LootIt then
			LootIt(self.slot)
		end
	end)
	f.lootBtn:Hide()
	-- 20 Nov 2026 (Rob: "… waarbij ik mijn spullen kan repareren en zeker verkopen?" → "ja doe maar"): the way to the
	-- nearest vendor who repairs (every vendor buys), named in the window itself (TomTom users never see our arrow label).
	f.repBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.repBtn:SetSize(150, 22)
	f.repBtn:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -22, 40)
	f.repBtn:SetText(ns:L("FCITY_CAT_REPAIR"))
	f.repBtn:SetScript("OnClick", function()
		if ns.ForeverRepairGoNearest then
			ns.ForeverRepairGoNearest()
		end
	end)
	f.repInfo = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.repInfo:SetPoint("RIGHT", f.repBtn, "LEFT", -10, 0)
	f.repInfo:SetPoint("LEFT", f, "BOTTOMLEFT", 22, 51) -- 21 Nov 2026 (Rob): was f "LEFT" = mid-height, through row 3
	f.repInfo:SetJustifyH("LEFT")
	f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.hint:SetPoint("BOTTOMLEFT", 22, 18)
	f.hint:SetPoint("RIGHT", f, "RIGHT", -22, 0)
	f.hint:SetJustifyH("LEFT")
	if ns.ForeverStyle and ns.ForeverStyle.SkinPanel then -- style A, opaque (Rob, 22 Nov 2026: "Doe maar vensters A")
		ns.ForeverStyle.SkinPanel(f)
	end
	f:Hide()
	win = f
	return f
end

local function Fill(list, loot, spare, near)
	local f = Build()
	f.near = near or nil
	f.title:SetText(ns:L(near and "FBAG_TITLE_NEAR" or "FBAG_TITLE"))
	f.sub:SetText(ns:L((spare and "FBAG_SUB_SPARE") or (#list > 0 and "FBAG_SUB") or "FBAG_NONE"))
	for i, r in ipairs(f.rows) do
		local e
		if not spare then
			e = list[i]
		elseif i == 1 then
			e = spare
		else
			e = list[i - 1]
		end
		if e then
			r.bag, r.slot = e.bag, e.slot
			r.icon:SetTexture(e.icon or 134400)
			r.name:SetText((e.link or e.name or "?") .. (e.n > 1 and (" x" .. e.n) or ""))
			r.value:SetText(e.inv and "" or Money(e.value))
			r.why:SetText(ns:L(e.inv and "FBAG_WHY_SPARE" or e.why))
			-- EQUIPSET_EQUIP = the client's own "Equip", in its language (GEMETEN, GlobalStrings 20051).
			r.del:SetText(e.inv and EQUIPSET_EQUIP or ns:L("FBAG_DESTROY"))
			r.del.entry = e
			r:Show()
		else
			r.bag = nil
			r.del.entry = nil
			r:Hide()
		end
	end
	if loot and loot.slot then
		f.lootBtn.slot = loot.slot
		f.lootBtn:Show()
	else
		f.lootBtn.slot = nil
		f.lootBtn:Hide()
	end
	local cheapest = list[1]
	if loot and cheapest then
		local key = loot.value > cheapest.value and "FBAG_LOOT_MORE_FMT" or "FBAG_LOOT_LESS_FMT"
		f.loot:SetText(ns:L(key):format(loot.link, Money(loot.value), Money(cheapest.value)))
	elseif loot then
		f.loot:SetText(ns:L("FBAG_LOOT_ONLY_FMT"):format(loot.link, Money(loot.value)))
	else
		f.loot:SetText("")
	end
	f.hint:SetText(ns:L("FBAG_HINT"))
	local near
	if ns.ForeverRepairNearest then
		local ok, r = pcall(ns.ForeverRepairNearest)
		near = ok and r or nil
	end
	if near then
		local dist = ns.ForeverTrainerDistance and near.dist and ns.ForeverTrainerDistance(math.floor(near.dist + 0.5))
			or (near.dist and ("%d yd"):format(math.floor(near.dist + 0.5))) or ""
		f.repInfo:SetText(ns:L("FBAG_REPAIR_NEAR_FMT"):format(tostring(near.name), tostring(near.zone), dist))
		f.repBtn:Enable()
	else
		f.repInfo:SetText(ns:L("FCITY_REPAIR_NONE"))
		f.repBtn:Disable()
	end
end

--- Open the window now. `why` goes to /mh bagfull. The automatic trigger and /mh bagfull show both come here.
local function Show(why, near, auto)
	local list, skipped = Candidates()
	local loot = (LootFrame and LootFrame:IsShown()) and LootBest() or nil
	local spare, noSpare = SpareBag()
	last.why = ("%s: %d candidates, cheapest %s; left out: %s"):format(why, #list,
		list[1] and ("%s (%d copper)"):format(tostring(list[1].name), list[1].value) or "none",
		(function()
			local t = {}
			for k, n in pairs(skipped) do
				t[#t + 1] = k .. " " .. n
			end
			return #t > 0 and table.concat(t, ", ") or "nothing"
		end)())
	last.why = last.why .. "; spare bag: " .. (spare and tostring(spare.name) or noSpare)
	last.at = GetTime and GetTime() or 0
	Fill(list, loot, spare, near)
	local f = Build()
	f.auto = auto and true or nil
	f:Show()
end

-- 2 Dec 2026 (Rob, Forever: "Kan dit dynamisch meewerken?" — he sold most of it at a vendor, the window kept the old
-- list). The window used to re-read the bags only after a click on its own buttons. Now every bag change re-reads them
-- while it is open (display only: no item is touched outside a click). Opened by itself (almost full) and now above the
-- /mh bags limit again: it closes, the job is done. Opened by hand (/mh bagfull show): it stays and just updates.
local liveEv = CreateFrame("Frame")
liveEv:RegisterEvent("BAG_UPDATE_DELAYED")
liveEv:SetScript("OnEvent", function()
	if not (win and win:IsShown()) then
		return
	end
	local free = ns.ForeverFreeBagSlots and ns.ForeverFreeBagSlots()
	local at = ns.ForeverBagWarnAt and ns.ForeverBagWarnAt()
	if win.auto and type(free) == "number" and type(at) == "number" and free > at then
		last.why = ("closed by itself: %d free, above the limit of %d"):format(free, at)
		win:Hide()
		return
	end
	-- release check 5.16.0 (A F2 + B F8): the title follows the free slots: 0 = "Bags full", at or under the limit =
	-- "almost full", above it a window opened by hand keeps its title (it said "almost full" when the bags were full)
	local near = win.near
	if type(free) == "number" then
		if free == 0 then
			near = false
		elseif type(at) == "number" and free <= at then
			near = true
		end
	end
	pcall(Show, "your bags changed", near, win.auto)
end)

function ns.IsForeverBagEarlyOn()
	return Settings().early ~= false
end

function ns.SetForeverBagEarly(on)
	Settings().early = on and true or false
end

local earlyWhy = "not almost full yet"
--- ForeverWarnings.lua: the free slots dropped to the limit of /mh bags, or to 0, and you are not in a fight. Only
--- shows the window; every action stays a click.
function ns.ForeverBagAlmostFull(free)
	if not Settings().on then
		earlyWhy = "the automatic window is off (/mh bagfull on)"
	elseif not ns.IsForeverBagEarlyOn() then
		earlyWhy = "switched off (/mh bagfull early on)"
	elseif #(Candidates()) == 0 and not SpareBag() then
		earlyWhy = ("%d free, but nothing to offer: stayed quiet"):format(free)
	else
		local ok, err = pcall(Show, ("%d free slots: almost full"):format(free), free > 0, true)
		earlyWhy = ok and ("opened at %d free"):format(free) or ("error: " .. tostring(err))
	end
end

--------------------------------------------------------------------------------
-- Step 2 (Rob, 20 Nov 2026: "toch wil ik graag die knop erbij per stuk. Dat we dat kunnen destroyen."): Destroy,
-- Pick up the loot, and Sell MH junk at a vendor. GEMETEN in Rob's /mh bagfull test (Forever, empty cursor / empty
-- slot): from a click DeleteCursorItem and UseContainerItem were not blocked; from a timer UseContainerItem was
-- (ADDON_ACTION_BLOCKED). So all three run ONLY inside a click (a button, or the "sure?" popup's Yes), never from a timer
-- or an event. If the game blocks one anyway (a real item may be stricter than an empty cursor), MH puts the item back,
-- says so in chat, and for selling hides its button for good (db.sellBlocked).
--------------------------------------------------------------------------------
local watch -- { kind = "delete"/"sell"/"loot", at = GetTime(), name } while one of our clicks is running
local blockEv = CreateFrame("Frame")
blockEv:RegisterEvent("ADDON_ACTION_BLOCKED")
blockEv:RegisterEvent("ADDON_ACTION_FORBIDDEN")
blockEv:SetScript("OnEvent", function(_, event, addon)
	if not watch or addon ~= "MidnightHelper" or (GetTime() - watch.at) > 2 then
		return
	end
	local s = Settings()
	s.blocked = s.blocked or {}
	s.blocked[watch.kind] = event
	if watch.kind == "equip" then
		pcall(ClearCursor)
		print(PREFIX .. ns:L("FBAG_EQUIP_FAILED"))
	elseif watch.kind == "delete" then
		pcall(ClearCursor)
		print(PREFIX .. ns:L("FBAG_DESTROY_BLOCKED"))
	elseif watch.kind == "sell" then
		s.sellBlocked = true
		print(PREFIX .. ns:L("FBAG_SELL_BLOCKED"))
	end
	watch = nil
end)

local function RefreshSoon()
	-- display only: re-reading the bags after the server answered
	C_Timer.After(0.6, function()
		if win and win:IsShown() then
			pcall(Show, "after your click", win.near, win.auto)
		end
	end)
end

local function SameItem(e)
	local ok, info = pcall(C.GetContainerItemInfo, e.bag, e.slot)
	return ok and type(info) == "table" and info.itemID == e.id and info
end

--- The "sure?" popup's Yes: a click, so the destroy runs inside it.
local function DoDestroy(e)
	local info = SameItem(e)
	if not info or IsTool(e.id) or KeepKind(e.id) or IsQuestItem(e.bag, e.slot) or (tonumber(info.quality) or 0) >= 3 then
		print(PREFIX .. ns:L("FBAG_DESTROY_GONE"))
		RefreshSoon()
		return
	end
	watch = { kind = "delete", at = GetTime(), name = e.name }
	pcall(ClearCursor)
	pcall(C.PickupContainerItem, e.bag, e.slot)
	local okC, kind, cid = pcall(GetCursorInfo)
	if not (okC and kind == "item" and cid == e.id) then
		pcall(ClearCursor)
		print(PREFIX .. ns:L("FBAG_DESTROY_GONE"))
		RefreshSoon()
		return
	end
	pcall(DeleteCursorItem)
	if CursorHasItem and CursorHasItem() then
		-- still on the cursor: the game did not take it; put it back where it was
		pcall(ClearCursor)
		print(PREFIX .. ns:L("FBAG_DESTROY_BLOCKED"))
	else
		print(PREFIX .. ns:L("FBAG_DESTROY_DONE_FMT"):format(e.link or e.name or "?"))
	end
	RefreshSoon()
end

-- Only a key of our own is added; the global table itself is never assigned (that would taint it).
local DESTROY_POPUP = {
	text = "%s",
	button1 = YES,
	button2 = NO,
	OnAccept = function(_, data)
		if data then
			DoDestroy(data)
		end
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	showAlert = true,
	preferredIndex = 3,
}
if StaticPopupDialogs then
	StaticPopupDialogs.MH_BAGFULL_DESTROY = DESTROY_POPUP
end

AskDestroy = function(e)
	if not SameItem(e) then
		print(PREFIX .. ns:L("FBAG_DESTROY_GONE"))
		RefreshSoon()
		return
	end
	local label = (e.link or e.name or "?") .. ((e.n or 1) > 1 and (" x" .. e.n) or "")
	if StaticPopup_Show and StaticPopupDialogs and StaticPopupDialogs.MH_BAGFULL_DESTROY then
		StaticPopup_Show("MH_BAGFULL_DESTROY", ns:L("FBAG_DESTROY_CONFIRM_FMT"):format(label), nil, e)
	end
end

--- Put the spare bag in the empty bag slot: what dragging it onto that slot does (Blizzard's bag buttons call PutItemInBag,
--- GEMETEN in the Forever UI source). Only inside the click, never in a fight; checked again right before.
EquipSpare = function(e)
	if InCombatLockdown and InCombatLockdown() then
		if UIErrorsFrame and ERR_NOT_IN_COMBAT then
			UIErrorsFrame:AddMessage(ERR_NOT_IN_COMBAT, 1, 0.1, 0.1)
		end
		return
	end
	local okW, worn = pcall(GetInventoryItemID, "player", e.inv)
	if not SameItem(e) or not okW or worn ~= nil or not PutItemInBag then
		print(PREFIX .. ns:L("FBAG_EQUIP_FAILED"))
		RefreshSoon()
		return
	end
	watch = { kind = "equip", at = GetTime() }
	pcall(ClearCursor)
	pcall(C.PickupContainerItem, e.bag, e.slot)
	local okC, kind, cid = pcall(GetCursorInfo)
	if okC and kind == "item" and cid == e.id then
		pcall(PutItemInBag, e.inv)
	end
	if not (okC and kind == "item" and cid == e.id) or (CursorHasItem and CursorHasItem()) then
		pcall(ClearCursor) -- back where it was
		print(PREFIX .. ns:L("FBAG_EQUIP_FAILED"))
	end
	RefreshSoon()
end

--------------------------------------------------------------------------------
-- 27 Nov 2026 (Rob via Sparring 27-11: "ja voor de tas"; his question: "ik kreeg net deze tas en heb genoeg plek om
-- hem te gebruiken, kunnen we daar een melding van maken als zoiets in onze tas zit/komt, ook als ie groter en of beter
-- is dan een tas die we al hebben ?"): a usable or bigger normal bag in your bags, ALSO when they are not full.
--   equip  an empty bag slot + a spare normal bag            -> "Put it on" (EquipSpare, the same click as above)
--   swap   no empty bag slot, the spare is bigger than your smallest worn normal bag -> "Swap" (only when that bag
--          is empty; else MH says how many items to take out first)
-- Only normal bags (item class 1/0): no quiver, ammo pouch, soul bag, and no profession bag in place of a normal one.
-- The lines go into Do this now through ForeverWear.lua (the same place, button and "Not this one" as gear upgrades).
-- Switch: Quiet helpers / /mh bagfull bags on|off (default on).
--------------------------------------------------------------------------------
function ns.IsForeverBagUpOn()
	return Settings().bags ~= false
end

function ns.SetForeverBagUp(on)
	Settings().bags = on and true or false
	if ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate)
	end
end

--- Your smallest worn normal bag: { bag, inv, id, link, slots, used } or nil.
local function SmallestBag()
	if not (C and C.ContainerIDToInventoryID and C.GetContainerNumSlots and GetInventoryItemID) then
		return nil
	end
	local best
	for bag = 1, LAST_BAG do
		local okI, inv = pcall(C.ContainerIDToInventoryID, bag)
		local okW, id = pcall(GetInventoryItemID, "player", okI and inv or 0)
		if okI and okW and type(id) == "number" and Readable(id) and IsNormalBag(id) then
			local okN, n = pcall(C.GetContainerNumSlots, bag)
			n = okN and tonumber(n) or 0
			local okF, free = pcall(C.GetContainerNumFreeSlots, bag)
			local used = n - ((okF and tonumber(free)) or n)
			-- The smallest; of equal ones the emptiest (that one can be swapped soonest).
			if n > 0 and (not best or n < best.slots or (n == best.slots and used < best.used)) then
				local okL, link = pcall(GetInventoryItemLink, "player", inv)
				best = { bag = bag, inv = inv, id = id, slots = n, used = used, link = okL and link or nil }
			end
		end
	end
	return best
end

--- The biggest normal bag lying in your bags whose size MH knows (BAG_SLOTS): the same row shape as SpareBag.
local function BiggestLoose()
	local best
	for bag = 0, LAST_BAG do
		local okN, count = pcall(C.GetContainerNumSlots, bag)
		for slot = 1, (okN and count) or 0 do
			local ok, info = pcall(C.GetContainerItemInfo, bag, slot)
			if ok and type(info) == "table" and Readable(info.itemID) and not info.isLocked and IsNormalBag(info.itemID) then
				local size = BAG_SLOTS[info.itemID]
				if size and (not best or size > best.slots) then
					best = { bag = bag, slot = slot, id = info.itemID, link = info.hyperlink, icon = info.iconFileID,
						name = info.itemName, n = info.stackCount or 1, slots = size }
				end
			end
		end
	end
	return best
end

local upWhy = "not checked yet"
--- The bag line for Do this now: a row ({ kind = "equip"|"swap", ... , old = SmallestBag() for a swap }) or nil.
function ns.ForeverBagUpgrade()
	if not ns.IsForeverBagUpOn() then
		upWhy = "switched off (/mh bagfull bags on)"
		return nil
	end
	if not (C and C.GetContainerNumSlots and C.GetContainerItemInfo) then
		upWhy = "bags not readable"
		return nil
	end
	local spare, why = SpareBag()
	if spare then
		spare.kind = "equip"
		upWhy = ("empty bag slot + %s (%d slots): put it on"):format(tostring(spare.name), spare.slots)
		return spare
	end
	if why ~= "no empty bag slot" then
		upWhy = why
		return nil
	end
	local loose, small = BiggestLoose(), SmallestBag()
	if not loose then
		upWhy = "no empty bag slot, no normal bag of a known size in your bags"
		return nil
	end
	if not small then
		upWhy = "no worn normal bag to compare with"
		return nil
	end
	if loose.slots <= small.slots then
		upWhy = ("%s (%d) is not bigger than your smallest bag (%d)"):format(tostring(loose.name), loose.slots, small.slots)
		return nil
	end
	loose.kind, loose.old = "swap", small
	upWhy = ("%s (%d) is bigger than your %s (%d); %d item(s) in that bag"):format(tostring(loose.name), loose.slots,
		tostring(small.link), small.slots, small.used)
	return loose
end

--- The click for a bag line (Do this now, the overview card). Never in a fight; everything checked again first.
function ns.ForeverBagUpgradeGo(e)
	if not e then
		return
	end
	if e.kind == "equip" then
		EquipSpare(e)
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		if UIErrorsFrame and ERR_NOT_IN_COMBAT then
			UIErrorsFrame:AddMessage(ERR_NOT_IN_COMBAT, 1, 0.1, 0.1)
		end
		return
	end
	local old = SmallestBag()
	if not (old and e.old and old.inv == e.old.inv) or not SameItem(e) or not PutItemInBag then
		print(PREFIX .. ns:L("FBAG_EQUIP_FAILED"))
		RefreshSoon()
		return
	end
	if old.used > 0 or e.bag == old.bag then
		print(PREFIX .. ns:LN("FBAGUP_EMPTY_FMT", old.used, old.link or "?", old.used))
		return
	end
	watch = { kind = "equip", at = GetTime() }
	pcall(ClearCursor)
	pcall(C.PickupContainerItem, e.bag, e.slot)
	local okC, kind, cid = pcall(GetCursorInfo)
	if okC and kind == "item" and cid == e.id then
		pcall(PutItemInBag, old.inv) -- what dropping it on that bag button does; the old bag comes to the cursor
	end
	local okW, worn = pcall(GetInventoryItemID, "player", old.inv)
	if CursorHasItem and CursorHasItem() then
		pcall(ClearCursor) -- the old bag (or, when it did not work, the new one) goes back to the place we took from
	end
	if okW and worn == e.id then
		print(PREFIX .. ns:L("FBAGUP_DONE_FMT"):format(e.link or e.name or "?"))
	else
		print(PREFIX .. ns:L("FBAG_EQUIP_FAILED"))
	end
	RefreshSoon()
end

--- The tooltip line on a normal bag: an empty bag slot to put it in, or how many slots more than your smallest bag.
if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType
	and Enum.TooltipDataType.Item then
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
		if not (tooltip == GameTooltip or tooltip == ItemRefTooltip) or not ns.IsForeverBagUpOn() then
			return
		end
		pcall(function()
			local id = type(data) == "table" and data.id
			if type(id) ~= "number" or not Readable(id) or not IsNormalBag(id) or not BAG_SLOTS[id] then
				return
			end
			local _, why = SpareBag()
			if why ~= "no empty bag slot" then
				-- an empty bag slot (a spare bag found or not): this bag fits there
				local okI, emptyNow = pcall(function()
					for bag = 1, LAST_BAG do
						local i = C.ContainerIDToInventoryID(bag)
						if C.GetContainerNumSlots(bag) == 0 and GetInventoryItemID("player", i) == nil then
							return true
						end
					end
				end)
				if okI and emptyNow then
					tooltip:AddLine(ns:L("FBAGUP_TIP_EMPTY"), 0.5, 1, 0.5, true)
					tooltip:Show()
				end
				return
			end
			local small = SmallestBag()
			if small and BAG_SLOTS[id] > small.slots then
				tooltip:AddLine(ns:LN("FBAGUP_TIP_MORE_FMT", BAG_SLOTS[id] - small.slots, BAG_SLOTS[id] - small.slots, small.link or "?",
					small.slots), 0.5, 1, 0.5, true)
				tooltip:Show()
			end
		end)
	end)
end

LootIt = function(slot)
	watch = { kind = "loot", at = GetTime() }
	if LootSlot then
		pcall(LootSlot, slot)
	end
	RefreshSoon()
end

--- Sell MH junk: grey items only (the same never-list as the window), at most 12 per click (the buyback tab holds 12,
--- Blizzard's MerchantFrame.lua BUYBACK_ITEMS_PER_PAGE, GEMETEN in the Forever UI source).
local sellBtn
local function Greys()
	local out = {}
	for _, e in ipairs((Candidates())) do
		if e.why == "FBAG_WHY_GREY" then
			out[#out + 1] = e
		end
	end
	return out
end

local function UpdateSellButton()
	if not sellBtn then
		return
	end
	local s = Settings()
	local n = #Greys()
	if s.sellBlocked or not (MerchantFrame and MerchantFrame:IsShown()) or n == 0 then
		sellBtn:Hide()
		return
	end
	sellBtn:SetText(ns:L("FBAG_SELL_BTN_FMT"):format(n))
	sellBtn:Show()
end

local function SellJunk()
	if not (MerchantFrame and MerchantFrame:IsShown()) then
		return
	end
	watch = { kind = "sell", at = GetTime() }
	local sold, copper = 0, 0
	for _, e in ipairs(Greys()) do
		if sold >= 12 or Settings().sellBlocked then
			break
		end
		if SameItem(e) and pcall(C.UseContainerItem, e.bag, e.slot) then
			sold = sold + 1
			copper = copper + (e.value or 0)
		end
	end
	if sold > 0 and not Settings().sellBlocked then
		print(PREFIX .. ns:LN("FBAG_SELL_DONE_FMT", sold, sold, Money(copper)))
	end
	C_Timer.After(0.8, UpdateSellButton) -- display only
end

local merchantEv = CreateFrame("Frame")
merchantEv:RegisterEvent("MERCHANT_SHOW")
merchantEv:RegisterEvent("MERCHANT_CLOSED")
merchantEv:RegisterEvent("BAG_UPDATE_DELAYED")
merchantEv:SetScript("OnEvent", function(_, event)
	if event == "MERCHANT_SHOW" and not sellBtn and MerchantFrame then
		sellBtn = CreateFrame("Button", nil, MerchantFrame, "UIPanelButtonTemplate")
		sellBtn:SetSize(170, 24)
		sellBtn:SetPoint("TOPLEFT", MerchantFrame, "BOTTOMLEFT", 0, -4)
		sellBtn:SetScript("OnClick", SellJunk)
		sellBtn:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self:GetText() or "", 1, 0.82, 0)
			GameTooltip:AddLine(ns:L("FBAG_SELL_TIP"), 1, 1, 1, true)
			GameTooltip:Show()
		end)
		sellBtn:SetScript("OnLeave", function()
			GameTooltip:Hide()
		end)
	end
	pcall(UpdateSellButton)
end)

--------------------------------------------------------------------------------
-- The trigger: the game says "Inventory is full"
--------------------------------------------------------------------------------
local lastAuto = -1000
local ev = CreateFrame("Frame")
ev:RegisterEvent("UI_ERROR_MESSAGE")
ev:SetScript("OnEvent", function(_, _, _, message)
	if not (Readable(message) and message == ERR_INV_FULL) then
		return
	end
	if not Settings().on then
		last.why = "the game said bags full, but the window is switched off (/mh bagfull on)"
		return
	end
	local now = GetTime and GetTime() or 0
	if now - lastAuto < GAP then
		last.why = ("the game said bags full again within %d s: not shown twice"):format(GAP)
		return
	end
	lastAuto = now
	local ok, err = pcall(Show, "the game said bags full")
	if not ok then
		last.why = "error: " .. tostring(err)
	end
end)

--------------------------------------------------------------------------------
-- /mh bagfull test — may an addon button destroy and sell in Forever? (for step 2)
--------------------------------------------------------------------------------
local testFrame, testLog, testBtn
local function EmptySlot()
	if not (C and C.GetContainerNumSlots and C.GetContainerItemInfo) then
		return nil
	end
	for bag = 0, LAST_BAG do
		local okN, slots = pcall(C.GetContainerNumSlots, bag)
		for slot = 1, (okN and slots) or 0 do
			local ok, info = pcall(C.GetContainerItemInfo, bag, slot)
			if ok and info == nil then
				return bag, slot
			end
		end
	end
	return nil
end

local function RunTest(how)
	testLog[how] = testLog[how] or {}
	local r = testLog[how]
	-- The game reports a block as an event, possibly a frame later: it is filed under the phase that runs now (the two
	-- phases are 0.5 s apart) and under the function name it carries.
	testLog.phase = how
	-- Destroy: only with an EMPTY cursor, so nothing can be destroyed.
	local okC, cursor = pcall(GetCursorInfo)
	if okC and cursor == nil and DeleteCursorItem then
		local ok, err = pcall(DeleteCursorItem)
		r.delete = ok and "called" or ("error: " .. tostring(err))
	else
		r.delete = "skipped: something is on the cursor"
	end
	-- Sell / use: only on an EMPTY bag slot, so nothing happens to an item.
	local bag, slot = EmptySlot()
	if bag and C and C.UseContainerItem then
		local ok, err = pcall(C.UseContainerItem, bag, slot)
		r.use = ok and "called" or ("error: " .. tostring(err))
	else
		r.use = "skipped: no empty bag slot"
	end
end

local function PrintTest()
	local db = Settings()
	testLog.phase = nil
	db.test = testLog
	print(PREFIX .. "bagfull test (stored in MidnightHelperDB.foreverBagFull.test after /reload):")
	local r = testLog.click or {}
	print(("  from a click%s: DeleteCursorItem %s, blocked: %s; UseContainerItem %s, blocked: %s"):format(
		testLog.atVendor and " at a vendor" or " (not at a vendor)", tostring(r.delete), tostring(r.deleteBlocked or "no"),
		tostring(r.use), tostring(r.useBlocked or "no")))
	local junk = "?"
	if C_MerchantFrame and C_MerchantFrame.IsSellAllJunkEnabled then
		local ok, v = pcall(C_MerchantFrame.IsSellAllJunkEnabled)
		junk = ok and tostring(v) or "error"
	end
	print("  Blizzard's Sell All Junk enabled: " .. junk .. " (true only means the merchant button can show)")
end

local function StartTest()
	testLog = { at = time and time() or 0 }
	if not testFrame then
		local tf = CreateFrame("Frame")
		tf:RegisterEvent("ADDON_ACTION_BLOCKED")
		tf:RegisterEvent("ADDON_ACTION_FORBIDDEN")
		tf:SetScript("OnEvent", function(_, event, addon, fn)
			local r = testLog and testLog.phase and testLog[testLog.phase]
			if r then
				local key = tostring(fn):find("Delete") and "deleteBlocked" or "useBlocked"
				r[key] = ("%s (%s, %s)"):format(event, tostring(addon), tostring(fn))
			end
		end)
		testFrame = tf
	end
	testBtn = testBtn or CreateFrame("Button", nil, UIParent, "UIPanelButtonTemplate")
	local b = testBtn
	b:SetSize(260, 32)
	b:ClearAllPoints()
	b:SetPoint("CENTER", 0, 200)
	b:SetFrameStrata("DIALOG")
	b:SetText(ns:L("FBAG_TEST_BTN"))
	-- 20 Nov 2026, Rob's test: from a timer UseContainerItem was ADDON_ACTION_BLOCKED (BugGrabber showed it in red). So the
	-- test only tries from the click now; MH never calls these from a timer or an event.
	b:SetScript("OnClick", function(self)
		testLog.atVendor = (MerchantFrame and MerchantFrame:IsShown()) and true or false
		RunTest("click")
		self:Hide()
		C_Timer.After(0.5, PrintTest) -- printing only
	end)
	b:Show()
	print(PREFIX .. ns:L("FBAG_TEST_START"))
end

--------------------------------------------------------------------------------
-- /mh bagfull [show | test | on | off]
--------------------------------------------------------------------------------
function ns.ForeverBagFullSlash(arg)
	arg = (arg or ""):lower()
	local s = Settings()
	if arg == "on" or arg == "off" then
		s.on = (arg == "on")
		print(PREFIX .. ns:L(s.on and "FBAG_ON" or "FBAG_OFF"))
		return
	end
	if arg == "early on" or arg == "early off" then
		ns.SetForeverBagEarly(arg == "early on")
		print(PREFIX .. ns:L(arg == "early on" and "FBAG_EARLY_ON" or "FBAG_EARLY_OFF"))
		return
	end
	if arg == "bags on" or arg == "bags off" then
		ns.SetForeverBagUp(arg == "bags on")
		print(PREFIX .. ns:L(arg == "bags on" and "FBAGUP_ON" or "FBAGUP_OFF"))
		return
	end
	if arg == "show" then
		Show("/mh bagfull show")
		return
	end
	if arg == "test" then
		StartTest()
		return
	end
	print(PREFIX .. ("bagfull: automatic window %s. Last: %s"):format(s.on and "on" or "off (/mh bagfull on)", last.why))
	local list, skipped = Candidates()
	print(("  now: %d items could go; cheapest: %s"):format(#list,
		list[1] and ("%s, %d copper (%s)"):format(tostring(list[1].name), list[1].value, list[1].why) or "none"))
	local t = {}
	for k, n in pairs(skipped) do
		t[#t + 1] = k .. " " .. n
	end
	print("  left out: " .. (#t > 0 and table.concat(t, ", ") or "nothing"))
	print(("  almost full: %s. Last: %s (the limit: /mh bags)"):format(
		ns.IsForeverBagEarlyOn() and "on" or "off (/mh bagfull early on)", earlyWhy))
	local spare, noSpare = SpareBag()
	print("  spare bag: " .. (spare and ("%s, %d slots: offered to put on"):format(tostring(spare.name), spare.slots) or noSpare))
	pcall(ns.ForeverBagUpgrade)
	print("  bag line in Do this now: " .. upWhy)
	print("  /mh bagfull show = the window now, /mh bagfull test = may an addon button destroy/sell here (step 2)")
end
