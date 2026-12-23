local _, ns = ...

--[[
	Midnight Helper — "Klaar voor de raid?": a shopping list for a raid night (`/mh ready`).

	Rob, 5 Oct 2026, the evening of a raid: "een knop waarbij ik in één keer zie welke consumables ik nog
	even snel moet halen voor de raid, in plaats van alleen maar het hele overzicht te bekijken", and
	"kunnen we van de MH Ready niet een schermpje maken in plaats van alleen in de tekst?". He chose a
	switch at the top: learning a new boss (progression) or farm.

	One row per consumable: icon, the item your spec should use, how many you carry against how many a
	night needs, and in red how many to buy. Counts come from ConsumableReadyCheck.lua
	(ns.GetRaidShoppingData), the same bag counts as the chat check and the group board.
	Unknown is shown as "?", never as a zero (the client may not have the item cached yet).

	No secure buttons, nothing protected. Clicking a row searches the auction house (or shows the name to copy),
	shift-click links it, and "To Auctionator" hands the list to Auctionator — see "Buying" below. Nothing is bought.
]]

local MODES = { "prog", "farm" }
local ROW_H = 30
local WIDTH = 440

local win

local function L(k)
	return ns:L(k)
end

local function Mode()
	local m = ns.db and ns.db.ui and ns.db.ui.raidShopMode
	return (m == "farm") and "farm" or "prog"
end

local function SetMode(m)
	ns.db = ns.db or {}
	ns.db.ui = ns.db.ui or {}
	ns.db.ui.raidShopMode = m
end

local function ItemName(id)
	if not id then
		return nil
	end
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	if C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, id)
	end
	return nil
end

local function ItemIcon(id)
	if id and C_Item and C_Item.GetItemIconByID then
		local ok, icon = pcall(C_Item.GetItemIconByID, id)
		if ok and icon then
			return icon
		end
	end
	return 134400 -- question mark
end

local Refresh

--------------------------------------------------------------------------------
-- Mailbox and bank (Rob, 6 Oct 2026: "ik bedoelde de mail in wow om te kijken of ik niet al iets gekocht had",
-- then "ja doe maar allebei"). Source: mh-research 6 Oct, Blizzard UI 12.1.0 (69933): GetInboxNumItems /
-- GetInboxHeaderInfo / HasInboxItem / GetInboxItem are live globals (not deprecation aliases); the inbox can only
-- be read after the mailbox was opened, so we keep a snapshot per character, rebuilt on every MAIL_INBOX_UPDATE
-- while the mailbox is open. Bank and Warband bank: C_Item.GetItemCount with the flags Blizzard itself uses.
-- Whether that count works with the bank CLOSED is NOT measured — Rob's test decides.
--------------------------------------------------------------------------------

local function MyGuid()
	local g = UnitGUID and UnitGUID("player")
	return type(g) == "string" and g or nil
end

local function MailSnap()
	local g = MyGuid()
	local all = ns.db and ns.db.raidShopMail
	return g and all and all[g] or nil
end

local function ScanMail()
	if not (GetInboxNumItems and GetInboxHeaderInfo and GetInboxItem and ns.db) then
		return
	end
	local g = MyGuid()
	if not g then
		return
	end
	local items, complete, seen = {}, true, 0
	local ok = pcall(function()
		local n, total = GetInboxNumItems()
		n = n or 0
		seen = n -- in the SavedVariables, so a silent zero can be told apart from "never read"
		if total and n < total then
			complete = false -- more mail than the mailbox shows (100); counted what is visible
		end
		local now = time and time() or 0
		for i = 1, n do
			local _, _, _, _, _, cod, daysLeft, itemCount, _, _, _, _, isGM = GetInboxHeaderInfo(i)
			-- Cash on delivery is not yours yet; GM mail is not a purchase.
			if (itemCount or 0) > 0 and not isGM and (cod or 0) == 0 then
				for a = 1, (ATTACHMENTS_MAX_RECEIVE or 16) do
					if not HasInboxItem or HasInboxItem(i, a) then
						local _, id, _, count, _, _, isCurrency = GetInboxItem(i, a)
						if ns.IsSecretValue and (ns.IsSecretValue(id) or ns.IsSecretValue(count)) then
							complete = false
						elseif type(id) == "number" and not isCurrency then
							-- AH mail is deleted after 30 days: remember when, so a stale snapshot stops counting it.
							local e = now + (tonumber(daysLeft) or 30) * 86400
							local rec = items[id] or { n = 0, e = e }
							rec.n = rec.n + (tonumber(count) or 1)
							rec.e = math.min(rec.e, e)
							items[id] = rec
						elseif id == nil and HasInboxItem then
							complete = false -- item data not cached yet
						end
					end
				end
			end
		end
	end)
	ns.db.raidShopMail = ns.db.raidShopMail or {}
	-- A fresh look at the mailbox replaces everything, including what was "on its way" (bought, not yet seen).
	ns.db.raidShopMail[g] = { t = time and time() or 0, items = items, complete = ok and complete,
		mails = seen }
	if win and win:IsShown() and Refresh then
		Refresh()
	end
end

local mailOpen, mailPending = false, false
local mailWatch = CreateFrame("Frame")
mailWatch:RegisterEvent("MAIL_SHOW")
mailWatch:RegisterEvent("MAIL_INBOX_UPDATE")
mailWatch:RegisterEvent("MAIL_CLOSED")
-- "On its way" (Rob, 6 Oct 2026: "kunnen we dat niet op een of andere manier forceren?" — no addon can read the
-- mailbox unopened, so we remember what you buy at the moment you buy it). Both events are in Blizzard's
-- AuctionHouseDocumentation 12.1 (mh-research); never seen firing in Rob's client yet. pcall: an unknown event
-- would otherwise break the file on load.

local function NoteOnWay(itemID, qty)
	local g = MyGuid()
	if not (g and ns.db and type(itemID) == "number") then
		return
	end
	ns.db.raidShopMail = ns.db.raidShopMail or {}
	local s = ns.db.raidShopMail[g] or { t = 0, items = {} }
	ns.db.raidShopMail[g] = s
	s.onWay = s.onWay or {}
	local rec = s.onWay[itemID] or { n = 0 }
	rec.n = rec.n + (tonumber(qty) or 1)
	rec.t = time and time() or 0
	s.onWay[itemID] = rec
	if win and win:IsShown() and Refresh then
		Refresh()
	end
	if ns.RefreshAhShopButton then
		ns.RefreshAhShopButton()
	end
end

-- Rob, 6 Oct 2026 (screenshot): bought Enchant Weapon - Arcane Mastery through Auctionator, and the window did NOT
-- show it as on its way. Which purchase event 12.1 really fires, and with what, is not measured — so: a second
-- road (remember what is confirmed, count it when the purchase succeeds) and a probe that writes down every
-- candidate event with its arguments to ns.db.raidShopProbe. Rob buys one thing, /reload, and we read it.
-- MEASURED 6 Oct 2026 (Rob's SV, two purchases through Auctionator): Start- and ConfirmCommoditiesPurchase(itemID,
-- qty), then COMMODITY_PURCHASE_SUCCEEDED with NO arguments and AUCTION_HOUSE_PURCHASE_COMPLETED(0); COMMODITY_PURCHASED
-- never fired. So the confirm + SUCCEEDED road is the one that counts; the others stay as a fallback, counted once.
local PURCHASE_EVENTS = { "COMMODITY_PURCHASED", "COMMODITY_PURCHASE_SUCCEEDED", "COMMODITY_PURCHASE_FAILED",
	"ITEM_PURCHASED", "AUCTION_HOUSE_PURCHASE_COMPLETED" }
local function Probe(line)
	if not ns.db then
		return
	end
	ns.db.raidShopProbe = ns.db.raidShopProbe or {}
	local p = ns.db.raidShopProbe
	p[#p + 1] = (date and date("%H:%M:%S ") or "") .. line
	while #p > 60 do -- 30 until 26 Oct 2026; the search and cancel lines need room around an error
		table.remove(p, 1)
	end
end
for _, ev in ipairs(PURCHASE_EVENTS) do
	local ok = pcall(mailWatch.RegisterEvent, mailWatch, ev)
	if not ok then
		Probe("unknown event: " .. ev)
	end
end

local confirmed -- { id, n, t }: what was confirmed last, counted once the purchase succeeds
local lastCounted = 0
if hooksecurefunc and C_AuctionHouse then
	for _, fn in ipairs({ "StartCommoditiesPurchase", "ConfirmCommoditiesPurchase" }) do
		if type(C_AuctionHouse[fn]) == "function" then
			hooksecurefunc(C_AuctionHouse, fn, function(itemID, quantity)
				Probe(("%s(%s, %s)"):format(fn, tostring(itemID), tostring(quantity)))
				if type(itemID) == "number" then
					confirmed = { id = itemID, n = tonumber(quantity) or 1, t = GetTime and GetTime() or 0 }
				end
			end)
		end
	end
	-- Who cancels a purchase, and when (26 Oct 2026, "Internal auction error." hunt): the first lines of the
	-- stack say whether it was Blizzard's dialog closing, Auctionator or something else.
	if type(C_AuctionHouse.CancelCommoditiesPurchase) == "function" then
		hooksecurefunc(C_AuctionHouse, "CancelCommoditiesPurchase", function()
			local stack = debugstack and debugstack(3, 2, 0) or ""
			Probe("CancelCommoditiesPurchase " .. stack:gsub("Interface/AddOns/", ""):gsub("\n", " | "):sub(1, 160))
		end)
	end
end

--- Count one purchase once, whichever event reports it first.
local function CountPurchase(itemID, qty)
	local now = GetTime and GetTime() or 0
	if now - lastCounted < 1 then
		return -- the other event already counted this purchase
	end
	lastCounted = now
	NoteOnWay(itemID, qty)
end

mailWatch:SetScript("OnEvent", function(_, event, a1, a2)
	for _, ev in ipairs(PURCHASE_EVENTS) do
		if ev == event then
			Probe(("%s %s %s"):format(event, tostring(a1), tostring(a2)))
		end
	end
	if event == "COMMODITY_PURCHASED" and type(a1) == "number" then
		CountPurchase(a1, a2)
		return
	elseif event == "COMMODITY_PURCHASE_SUCCEEDED" then
		local c = confirmed
		confirmed = nil
		if c then
			CountPurchase(c.id, c.n)
		end
		return
	elseif event == "ITEM_PURCHASED" and type(a1) == "number" then
		CountPurchase(a1, 1)
		return
	elseif event == "COMMODITY_PURCHASE_FAILED" then
		confirmed = nil
		return
	elseif event == "AUCTION_HOUSE_PURCHASE_COMPLETED" then
		return
	end
	if event == "MAIL_SHOW" then
		mailOpen = true
	elseif event == "MAIL_CLOSED" then
		mailOpen = false
	elseif event == "MAIL_INBOX_UPDATE" and mailOpen and not mailPending then
		-- "Open all" fires this many times: one scan, a moment after the last.
		mailPending = true
		C_Timer.After(0.3, function()
			mailPending = false
			ScanMail()
		end)
	end
end)

--- How many of these items wait in the mailbox (as seen on the last visit; expired mail not counted).
local function MailCount(ids)
	local s = MailSnap()
	if not (s and s.items and type(ids) == "table") then
		return 0
	end
	local now = time and time() or 0
	local n = 0
	for _, id in ipairs(ids) do
		local rec = s.items[id]
		if rec and (rec.e or 0) > now then
			n = n + (rec.n or 0)
		end
		-- Bought after the last look at the mailbox: on its way. (ScanMail replaces the snapshot, so this
		-- disappears the moment the real count takes over.)
		local w = s.onWay and s.onWay[id]
		if w and (w.t or 0) >= (s.t or 0) then
			n = n + (w.n or 0)
		end
	end
	return n
end

--- Bank + Warband bank: total with everything minus what is in the bags.
local function BankCount(ids)
	if type(ids) ~= "table" or not (C_Item and C_Item.GetItemCount) then
		return 0
	end
	local n = 0
	for _, id in ipairs(ids) do
		local ok1, bags = pcall(C_Item.GetItemCount, id)
		local ok2, all = pcall(C_Item.GetItemCount, id, true, false, true, true)
		if ok1 and ok2 and type(bags) == "number" and type(all) == "number" and all > bags then
			n = n + (all - bags)
		end
	end
	return n
end

--- One gear row of ns.GetGearShoppingRows: what you have and what is left to buy. By item id, every rank (until 23 Dec
--- 2026 enchant scrolls were counted by their English name, so another client language never saw a bought scroll).
--- The bank counts for every row (enchant scrolls since 23 Dec 2026; before, only kits and gems), like the food above it.
--- @return number have, number inMail, number inBank, number toBuy
local function GearCounts(g)
	local have = 0
	for _, id in ipairs(g.ids or {}) do
		local ok, n = pcall(C_Item.GetItemCount, id)
		have = have + (ok and tonumber(n) or 0)
	end
	local inMail = MailCount(g.ids)
	local inBank = BankCount(g.ids)
	return have, inMail, inBank, math.max(0, (tonumber(g.need) or 0) - have - inMail - inBank)
end

--------------------------------------------------------------------------------
-- Buying (Rob, 6 Oct 2026: "kunnen we de items clickable maken ... zodat ik die eenvoudig in de AH kan kopen?",
-- and he wanted all four ways). Sources: mh-research 6 Oct, Blizzard UI source 12.1.0 (69933) and the installed
-- Auctionator's public API (v1). MH never buys anything itself: it searches, the player buys.
--------------------------------------------------------------------------------

local CALLER = "Midnight Helper"

--- One list per character. Rob, 6 Oct 2026: "wat gebeurt er als ik naar een andere char ga ... moeten we misschien
--- een naam meegeven?" — yes: CreateShoppingList replaces a list of the same name, so one shared name would let
--- the next character wipe this one's list.
local function ListName()
	local me = UnitName and UnitName("player")
	return (type(me) == "string" and me ~= "") and ("MH raid - " .. me) or "Midnight Helper raid"
end

local function ItemLink(id)
	if id and C_Item and C_Item.GetItemInfo then
		local ok, _, link = pcall(C_Item.GetItemInfo, id)
		if ok and type(link) == "string" then
			return link
		end
	end
	return nil
end

--- The name to search for. Rob, 6 Oct 2026 (screenshots): "Hearty Royal Roast" had no listing at all, while a
--- search for "Royal Roast" found Royal Roast and Impossibly Royal Roast. So for Hearty food we search without the
--- prefix: that finds the plain dish and, when someone sells one, the Hearty one too (Blizzard's search is a
--- substring search). In other languages the word stands elsewhere and changes its ending ("Rôti royal copieux",
--- "Herzhafter königlicher Braten"), so there we search the plain dish by its own item id (23 Dec 2026). MEASURED, wago
--- DB2 ItemSparse 12.1.7.71586: every Hearty dish in ConsumablesWowheadData.lua; the plain name is part of the Hearty
--- one in all 8 languages, except esMX for 268679 (there only the plain dish is found).
local HEARTY_PLAIN = {
	[242745] = 242273, -- Blooming Feast
	[242746] = 242274, -- Champion's Bento
	[242747] = 242275, -- Royal Roast
	[266985] = 255845, -- Silvermoon Parade
	[266996] = 255846, -- Harandar Celebration
	[268679] = 255847, -- Impossibly Royal Roast
	[275259] = 275258, -- Venom-Spiced Cutlets
	[275268] = 275265, -- Loa's Gathering
	[275269] = 275266, -- Feast of Knowledge
}

local function SearchName(id)
	local name = ItemName(id)
	local short = name and name:match("^Hearty (.+)$")
	if not short and HEARTY_PLAIN[id] then
		short = ItemName(HEARTY_PLAIN[id]) -- nil while loading: then the full name, as before
	end
	return short or name, short ~= nil
end

--- Blizzard_AuctionHouseUI is load-on-demand, so AuctionHouseFrame is nil until the first visit.
local function AuctionHouseOpen()
	return AuctionHouseFrame and AuctionHouseFrame:IsShown() and true or false
end

--- 1) At the auction house: put the name in Blizzard's search bar and search. Order matters (measured in the
--- source): the bar clears its text OnShow, so first the Buy tab, then the text, then the search. The chosen
--- category on the left is cleared, as Blizzard's own search button does, or a category hides the potions.
local function SearchAuctionHouse(name)
	if not (name and AuctionHouseOpen()) or (InCombatLockdown and InCombatLockdown()) then
		return false
	end
	local f = AuctionHouseFrame
	-- Rob, 26 Oct 2026: "Internal auction error." now and then, the purchase going through anyway. A search runs
	-- SetDisplayMode(Buy) (AuctionHouseFrame.lua:825), which hides the buy dialog, and hiding it cancels the
	-- purchase in flight (BuyDialog.lua:112). Not proven to be the cause (players without addons see the error
	-- too), but a search in the middle of a purchase is never what the player wants: wait, and say why.
	if f.BuyDialog and f.BuyDialog:IsShown() then
		Probe("search: skipped, the buy dialog is open (" .. tostring(name) .. ")")
		if UIErrorsFrame then
			UIErrorsFrame:AddMessage(L("RAIDSHOP_WAIT_BUY"), 1, 0.82, 0)
		end
		return true -- handled: no copy box
	end
	Probe("search: " .. tostring(name))
	return pcall(function()
		if not f:SetSearchText(name) then
			-- On the Sell/Auctions tab or an Auctionator tab SetSearchText refuses: go to Buy first.
			if f.BuyTab then
				f.BuyTab:Click()
			end
			f:SetSearchText(name)
		end
		local cats = f.GetCategoriesList and f:GetCategoriesList()
		if cats and cats.SetSelectedCategory then
			cats:SetSelectedCategory(nil)
		end
		f.SearchBar:StartSearch()
	end) == true
end

--- 1b) The amount. Rob, 26 Oct 2026: a row click searched by name only, so Blizzard's buy screen said "1" where the
--- row said "Buy 16". Now the row's amount waits until the player clicks a matching result (silver or gold: they
--- still choose), then goes in through the call Blizzard's own quantity box makes (CommoditiesBuyFrame.lua:29-31).
--- The price list keeps it and re-sends it once the prices arrive, so the total fills in by itself
--- (CommoditiesList.lua:98). Research: side-session notes ah_quantity_2026-10-26.md, wow-ui-source 12.1.5 70575,
--- the same on PTR 70493. Never buys: Blizzard's Buy Now and its confirm stay two clicks of the player.
--- Off for one player: ns.db.ahPresetQuantity = false. Every decision goes to ns.db.raidShopProbe ("qty: …").
local pendingBuy -- { ids = { [itemID] = true }, name = "<full item name>", need = 16 }

local function SetPendingBuy(ids, name, need)
	if type(need) ~= "number" or need < 2 then
		pendingBuy = nil -- 1 is Blizzard's own default: nothing to do
		return
	end
	local set = {}
	for _, id in ipairs(type(ids) == "table" and ids or {}) do
		set[id] = true
	end
	pendingBuy = { ids = set, name = name, need = need }
end

local function PresetQuantity(browseResult)
	local p = pendingBuy
	local key = browseResult and browseResult.itemKey
	local id = key and key.itemID
	if not (p and type(id) == "number") then
		return
	end
	if ns.db and ns.db.ahPresetQuantity == false then
		Probe("qty: off (ahPresetQuantity = false)")
		return
	end
	if not (p.ids[id] or (p.name and ItemName(id) == p.name)) then
		Probe(("qty: item %d is not the row clicked last"):format(id))
		return
	end
	local f = AuctionHouseFrame
	local info = C_AuctionHouse.GetItemKeyInfo(key)
	if not (info and info.isCommodity) then
		Probe(("qty: item %d is not a commodity (no amount box)"):format(id))
		return
	end
	if not (f and f:IsShown() and f.GetDisplayMode and AuctionHouseFrameDisplayMode
		and f:GetDisplayMode() == AuctionHouseFrameDisplayMode.CommoditiesBuy
		and f.CommoditiesBuyFrame and f.CommoditiesBuyFrame:GetItemID() == id) then
		Probe(("qty: item %d, the buy screen is not showing it"):format(id))
		return
	end
	f:TriggerEvent(AuctionHouseFrameMixin.Event.CommoditiesQuantitySelectionChanged, p.need)
	Probe(("qty: item %d set to %d"):format(id, p.need))
end

local ahQtyHooked = false
local function HookAhQuantity()
	if ahQtyHooked or not (AuctionHouseFrame and AuctionHouseFrame.SelectBrowseResult and hooksecurefunc) then
		return
	end
	ahQtyHooked = true
	-- Post-hook: by now Blizzard has put "1", shown the buy screen and both listeners are registered
	-- (AuctionHouseFrame.lua:683-695, CommoditiesBuyFrame.lua:46, CommoditiesList.lua:209).
	hooksecurefunc(AuctionHouseFrame, "SelectBrowseResult", function(_, browseResult)
		local ok, err = pcall(PresetQuantity, browseResult)
		if not ok then
			Probe("qty: error " .. tostring(err))
		end
	end)
end

local ahQtyWatch = CreateFrame("Frame")
ahQtyWatch:RegisterEvent("ADDON_LOADED")
ahQtyWatch:RegisterEvent("AUCTION_HOUSE_SHOW")
ahQtyWatch:RegisterEvent("AUCTION_HOUSE_CLOSED")
pcall(ahQtyWatch.RegisterEvent, ahQtyWatch, "AUCTION_HOUSE_SHOW_ERROR")
pcall(ahQtyWatch.RegisterEvent, ahQtyWatch, "AUCTION_HOUSE_BROWSE_FAILURE")
ahQtyWatch:SetScript("OnEvent", function(_, event, a1)
	if event == "AUCTION_HOUSE_CLOSED" then
		pendingBuy = nil
	elseif event == "AUCTION_HOUSE_SHOW_ERROR" or event == "AUCTION_HOUSE_BROWSE_FAILURE" then
		-- "Internal auction error." is ERR_AUCTION_DATABASE_ERROR = Enum.AuctionHouseError.DatabaseError (10): after a
		-- buy it comes as SHOW_ERROR, after a search as BROWSE_FAILURE. Written down with what happened before it.
		Probe(event .. " " .. tostring(a1))
	elseif event == "AUCTION_HOUSE_SHOW" or a1 == "Blizzard_AuctionHouseUI" then
		HookAhQuantity()
	end
end)
HookAhQuantity() -- in case the auction house UI was loaded before this file

--- 3) Shift-click: a link in chat. ChatEdit_InsertLink is only a deprecation alias in 12.1; this is the live path.
local function LinkInChat(id)
	local link = ItemLink(id)
	if not link then
		return
	end
	if HandleModifiedItemClick and HandleModifiedItemClick(link) then
		return
	end
	if ChatFrameUtil and ChatFrameUtil.LinkItem then
		pcall(ChatFrameUtil.LinkItem, id, link)
	end
end

local function Auctionator1()
	local a = _G.Auctionator
	return a and a.API and a.API.v1
end

local ShowCopy, SetStatus

local function OnRowClick(row)
	if row.isGear then
		-- Gear rows: an enchant scroll, kit or gem (kit and gem also have their item id, for the chat link).
		if IsModifiedClick and IsModifiedClick("CHATLINK") then
			if row.itemID then
				LinkInChat(row.itemID)
			end
			return
		end
		if not row.gearName then
			Refresh() -- the client is still loading the name; ITEM_DATA_LOAD_RESULT redraws when it arrives
			return
		end
		SetPendingBuy(row.buyIds, row.gearName, row.toBuy)
		if not SearchAuctionHouse(row.gearName) then
			ShowCopy(row.gearName)
		end
		return
	end
	local id = row.itemID
	if not id or row.info then
		return -- Healthstone: nothing to buy
	end
	if IsModifiedClick and IsModifiedClick("CHATLINK") then
		LinkInChat(id)
		return
	end
	local name = ItemName(id)
	if not name then
		Refresh() -- the name was asked for; the event above redraws when it arrives
		return
	end
	SetPendingBuy(row.buyIds or { id }, name, row.toBuy)
	if not SearchAuctionHouse((SearchName(id))) then
		ShowCopy(name) -- 2) elsewhere: the name to copy
	end
end

--- Hand a list of search terms to Auctionator: at the auction house it searches at once, elsewhere it becomes the
--- shopping list `listName` (replaced each time). Shared with the craft shopping list (6 Oct 2026).
--- @return string "nothing" | "search" | "list" | "failed"
local function SendTermsToAuctionator(terms, listName)
	local api = Auctionator1()
	if not api then
		return "failed"
	end
	if #terms == 0 then
		return "nothing"
	end
	if AuctionHouseOpen() and api.MultiSearchAdvanced then
		return pcall(api.MultiSearchAdvanced, CALLER, terms) and "search" or "failed"
	elseif api.CreateShoppingList and api.ConvertToSearchString then
		local ok = pcall(function()
			local strings = {}
			for _, t in ipairs(terms) do
				strings[#strings + 1] = api.ConvertToSearchString(CALLER, t)
			end
			api.CreateShoppingList(CALLER, listName, strings)
		end)
		return ok and "list" or "failed"
	end
	return "failed"
end

--- 4) Everything still to buy into Auctionator, with the amount filled in. At the auction house Auctionator
--- searches right away (MultiSearchAdvanced); elsewhere it becomes a shopping list "MH raid - <character>",
--- replaced each time (CreateShoppingList replaces a list of the same name, so it has our own name).
local function ToAuctionator()
	local api = Auctionator1()
	if not (api and win and win.buyList) then
		return
	end
	local terms = {}
	for _, b in ipairs(win.buyList) do
		local name, hearty
		if b.gear then
			name = b.name or ItemName(b.id) -- gear: enchant scroll, kit or gem, by the name this client gives it
		else
			name, hearty = SearchName(b.id)
		end
		if name and not name:find("[;^\"]") then
			-- Hearty food: not exact, so Auctionator shows the plain dish and any Hearty one (see SearchName).
			terms[#terms + 1] = { searchString = name, isExact = not hearty, quantity = b.qty }
		end
	end
	local result = SendTermsToAuctionator(terms, ListName())
	if result == "nothing" then
		SetStatus(L("RAIDSHOP_AUCTIONATOR_NOTHING"))
	elseif result == "search" then
		SetStatus(L("RAIDSHOP_AUCTIONATOR_SEARCH"))
	elseif result == "list" then
		SetStatus(L("RAIDSHOP_AUCTIONATOR_LIST_FMT"):format(ListName(), #terms))
	else
		SetStatus("|cffff8080" .. L("RAIDSHOP_AUCTIONATOR_FAILED") .. "|r")
	end
end

local function Build()
	local f = CreateFrame("Frame", "MidnightHelperRaidShoppingList", UIParent, "BackdropTemplate")
	f:SetSize(WIDTH, 120)
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 80)
	f:SetFrameStrata("DIALOG")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	if ns.ApplyMidnightDialogBackdrop then
		pcall(ns.ApplyMidnightDialogBackdrop, f)
	end
	tinsert(UISpecialFrames, "MidnightHelperRaidShoppingList") -- Escape closes it

	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -4, -4)

	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", f, "TOPLEFT", 16, -14)
	f.title:SetTextColor(1, 0.82, 0.2)

	-- "How do I buy this?" (Rob, 25 Oct 2026, ShoppingGuide.lua): the steps, gold against silver, gems and enchants.
	f.howto = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.howto:SetSize(150, 22)
	-- Above the window like the Raid | Profession tabs (ns.AddShopTabs), so a long title is never covered.
	f.howto:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", -12, -2)
	f.howto:SetScript("OnClick", function()
		if ns.ShowShoppingGuide then
			ns.ShowShoppingGuide()
		end
	end)

	-- The switch Rob asked for: two buttons, the chosen one lit.
	f.modeBtns = {}
	for i, m in ipairs(MODES) do
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize((WIDTH - 40) / 2, 24)
		b:SetPoint("TOPLEFT", f, "TOPLEFT", 16 + (i - 1) * ((WIDTH - 40) / 2 + 8), -42)
		b:SetScript("OnClick", function()
			SetMode(m)
			Refresh()
		end)
		b.mode = m
		f.modeBtns[i] = b
	end

	f.intro = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.intro:SetPoint("TOPLEFT", f, "TOPLEFT", 16, -74)
	f.intro:SetWidth(WIDTH - 32)
	f.intro:SetJustifyH("LEFT")
	f.intro:SetWordWrap(true)

	f.rows = {}
	f.gearHead = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.gearHead:SetTextColor(1, 0.82, 0.2)
	f.gearHead:Hide()
	f.foot = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.foot:SetWidth(WIDTH - 32)
	f.foot:SetJustifyH("LEFT")
	f.foot:SetWordWrap(true)

	-- Bottom bar: the Auctionator button (only when Auctionator is loaded) and the copy box.
	f.auct = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.auct:SetSize(140, 22)
	f.auct:SetScript("OnClick", ToAuctionator)
	f.copyLabel = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.copy = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
	f.copy:SetSize(200, 20)
	f.copy:SetAutoFocus(false)
	f.copy:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
	end)
	-- Typing must not change the name: put it back and select it again.
	f.copy:SetScript("OnTextChanged", function(self, user)
		if user and self.fixed then
			self:SetText(self.fixed)
			self:HighlightText()
		end
	end)
	f.copy:SetScript("OnEditFocusGained", function(self)
		self:HighlightText()
	end)
	f.copyLabel:Hide()
	f.copy:Hide()
	f.status = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.status:SetWidth(WIDTH - 32)
	f.status:SetJustifyH("LEFT")
	f.status:SetWordWrap(true)

	f:SetScript("OnEvent", function()
		if f:IsShown() then
			Refresh()
		end
	end)
	f:RegisterEvent("BAG_UPDATE_DELAYED")
	f:RegisterEvent("GET_ITEM_INFO_RECEIVED")
	-- C_Item.RequestLoadItemDataByID answers with this one, not GET_ITEM_INFO_RECEIVED. Rob's screenshot 6 Oct 2026:
	-- Food stayed "…" while Auctionator already had the name, so the window never heard the answer. (AFGELEID)
	f:RegisterEvent("ITEM_DATA_LOAD_RESULT")
	f:RegisterEvent("PLAYER_EQUIPMENT_CHANGED") -- an enchant or gem applied: the gear rows change
	if ns.AddShopTabs then
		ns.AddShopTabs(f, "raid")
	end
	f:Hide()
	return f
end

local function Row(i)
	local r = win.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, win)
	r:SetSize(WIDTH - 32, ROW_H)
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(24, 24)
	r.icon:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.label = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	r.label:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 8, 2)
	r.label:SetJustifyH("LEFT")
	r.item = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.item:SetPoint("TOPLEFT", r.label, "BOTTOMLEFT", 0, -1)
	r.item:SetWidth(220)
	r.item:SetJustifyH("LEFT")
	r.item:SetWordWrap(false)
	r.count = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.count:SetPoint("RIGHT", r, "RIGHT", -110, 0)
	r.count:SetJustifyH("RIGHT")
	r.where = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.where:SetPoint("TOPRIGHT", r.count, "BOTTOMRIGHT", 0, -1)
	r.where:SetJustifyH("RIGHT")
	r.status = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.status:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.status:SetWidth(104)
	r.status:SetJustifyH("RIGHT")
	-- Tooltip of the item to buy, so the exact name and quality can be checked before the auction house.
	r:EnableMouse(true)
	r:SetScript("OnMouseUp", function(self, button)
		if button == "LeftButton" then
			OnRowClick(self)
		end
	end)
	r:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		if self.itemID then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			pcall(GameTooltip.SetItemByID, GameTooltip, self.itemID)
			-- A gear row with a real item (Legs: the spellthread) showed only the game's tooltip, so the
			-- "there is a choice" hint never appeared there (Rob, 3 Nov 2026, screenshot of Legs (a choice)).
			if self.gearChoice then
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine(L("RAIDSHOP_GEAR_TIP"), 1, 1, 1, true)
			end
			GameTooltip:Show()
		elseif self.gearName then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self.gearName)
			-- "For this slot there is a choice" only where there is one (site chat 27 Oct 2026; Rob: "Alle drie").
			-- The row's own label already asked g.choice; this tooltip said it on every gear row.
			if self.gearChoice then
				GameTooltip:AddLine(L("RAIDSHOP_GEAR_TIP"), 1, 1, 1, true)
			end
			GameTooltip:Show()
		end
	end)
	r:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	win.rows[i] = r
	return r
end

Refresh = function()
	if not win then
		return
	end
	local mode = Mode()
	win.title:SetText(L("RAIDSHOP_TITLE"))
	win.howto:SetText(L("SHOPGUIDE_BTN"))
	for _, b in ipairs(win.modeBtns) do
		b:SetText(L(b.mode == "farm" and "RAIDSHOP_MODE_FARM" or "RAIDSHOP_MODE_PROG"))
		if b.mode == mode then
			b:LockHighlight()
		else
			b:UnlockHighlight()
		end
	end
	win.intro:SetText(L(mode == "farm" and "RAIDSHOP_INTRO_FARM" or "RAIDSHOP_INTRO_PROG"))

	local rows, hasSpec = ns.GetRaidShoppingData(mode)
	local y = -74 - win.intro:GetStringHeight() - 10
	local missing = 0
	win.buyList = {}
	for i, d in ipairs(rows) do
		local inMail, inBank = 0, 0
		if not d.info then
			inMail, inBank = MailCount(d.ids), BankCount(d.ids)
		end
		local away = inMail + inBank
		local toBuy = (d.have and d.need > d.have + away) and (d.need - d.have - away) or 0
		-- Optional rows (the augment rune) go along too: Rob, 6 Oct 2026, "ook de rune kwam niet in de shopping list".
		if d.itemID and not d.info and toBuy > 0 then
			win.buyList[#win.buyList + 1] = { id = d.itemID, qty = toBuy }
		end
		local r = Row(i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y)
		r.itemID = d.itemID
		r.info = d.info
		r.isGear, r.gearName, r.gearChoice = nil, nil, nil
		r.toBuy, r.buyIds = toBuy, d.ids
		r.icon:SetTexture(ItemIcon(d.itemID))
		r.label:SetText(L(d.labelKey))
		r.item:SetText(ItemName(d.itemID) or (d.itemID and "…" or L("RAIDSHOP_NO_DATA")))
		if d.info then
			-- Healthstone: nothing to buy, a Warlock hands them out.
			r.count:SetText(d.have and tostring(d.have) or "?")
			r.status:SetText("|cff9aa0a8" .. L(d.info) .. "|r")
		elseif d.have == nil then
			r.count:SetText("? / " .. d.need)
			r.status:SetText("|cffffd100?|r")
		elseif d.need == 0 then
			r.count:SetText(tostring(d.have))
			r.status:SetText("|cff9aa0a8" .. L("RAIDSHOP_NOT_NEEDED") .. "|r")
		elseif d.have >= d.need then
			r.count:SetText(("%d / %d"):format(d.have, d.need))
			r.status:SetText("|cff40ff40" .. L("RAIDSHOP_ENOUGH") .. "|r")
		else
			r.count:SetText(("%d / %d"):format(d.have, d.need))
			if toBuy == 0 then
				-- Enough, but not all in the bags yet: go and get it. (Rob, 6 Oct 2026: "kijken of ik niet al iets
				-- gekocht had" — what you bought waits in the mailbox.)
				r.status:SetText("|cffffd100" .. L("RAIDSHOP_PICKUP") .. "|r")
			elseif d.optional then
				r.status:SetText("|cffe8c36a" .. L("RAIDSHOP_OPTIONAL_FMT"):format(toBuy) .. "|r")
			else
				missing = missing + 1
				r.status:SetText("|cffff5555" .. L("RAIDSHOP_BUY_FMT"):format(toBuy) .. "|r")
			end
		end
		-- Where the rest is, on its own small line: never silently added to "have".
		local where = {}
		if inMail > 0 then
			where[#where + 1] = L("RAIDSHOP_IN_MAIL_FMT"):format(inMail)
		end
		if inBank > 0 then
			where[#where + 1] = L("RAIDSHOP_IN_BANK_FMT"):format(inBank)
		end
		r.where:SetText(table.concat(where, ", "))
		r.count:ClearAllPoints()
		r.count:SetPoint("RIGHT", r, "RIGHT", -110, #where > 0 and 6 or 0)
		r:Show()
		y = y - ROW_H
	end

	-- Your gear: missing enchants and empty sockets (Rob, 6 Oct 2026, option 1: one list for the whole night).
	-- Same advice as the Enchants tab (ns.GetGearShoppingRows takes its first pick); only what is missing.
	local gear = ns.GetGearShoppingRows and select(2, pcall(ns.GetGearShoppingRows)) or nil
	if type(gear) ~= "table" then
		gear = {}
	end
	local used = #rows
	if #gear > 0 then
		win.gearHead:SetText(L("RAIDSHOP_GEAR_HEAD"))
		win.gearHead:ClearAllPoints()
		win.gearHead:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y - 6)
		win.gearHead:Show()
		y = y - 6 - win.gearHead:GetStringHeight() - 4
		for _, g in ipairs(gear) do
			used = used + 1
			local have, inMail, inBank, toBuy = GearCounts(g)
			if toBuy > 0 then
				win.buyList[#win.buyList + 1] = { gear = true, name = g.name, id = g.ids[1], qty = toBuy }
			end
			local r = Row(used)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y)
			r.itemID, r.info, r.isGear, r.gearName, r.gearChoice = g.iid, nil, true, g.name, g.choice
			r.toBuy, r.buyIds = toBuy, g.ids
			local icon = g.iid and ItemIcon(g.iid)
			if not icon and g.sid and C_Spell and C_Spell.GetSpellTexture then
				local ok, tex = pcall(C_Spell.GetSpellTexture, g.sid)
				icon = ok and tex or nil
			end
			r.icon:SetTexture(icon or 134400)
			r.label:SetText(g.choice and (g.label .. " " .. L("RAIDSHOP_GEAR_CHOICE")) or g.label)
			r.item:SetText(g.name or "…")
			r.count:SetText(("%d / %d"):format(have, g.need))
			if have >= g.need then
				r.status:SetText("|cff40ff40" .. L("RAIDSHOP_ENOUGH") .. "|r")
			elseif toBuy == 0 then
				r.status:SetText("|cffffd100" .. L("RAIDSHOP_PICKUP") .. "|r")
			else
				missing = missing + 1
				r.status:SetText("|cffff5555" .. L("RAIDSHOP_BUY_FMT"):format(toBuy) .. "|r")
			end
			local where = {}
			if inMail > 0 then
				where[#where + 1] = L("RAIDSHOP_IN_MAIL_FMT"):format(inMail)
			end
			if inBank > 0 then
				where[#where + 1] = L("RAIDSHOP_IN_BANK_FMT"):format(inBank)
			end
			r.where:SetText(table.concat(where, ", "))
			r.count:ClearAllPoints()
			r.count:SetPoint("RIGHT", r, "RIGHT", -110, #where > 0 and 6 or 0)
			r:Show()
			y = y - ROW_H
		end
	else
		win.gearHead:Hide()
	end
	for i = used + 1, #win.rows do
		win.rows[i]:Hide()
	end
	local foot = L("RAIDSHOP_FOOT") .. " " .. L("RAIDSHOP_CLICK_HINT")
	if not hasSpec then
		foot = L("RAIDSHOP_NO_DATA") .. " " .. foot
	elseif missing == 0 then
		foot = "|cff40ff40" .. L("RAIDSHOP_ALL_SET") .. "|r " .. foot
	end
	win.foot:SetText(foot)
	win.foot:ClearAllPoints()
	win.foot:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y - 6)
	y = y - 6 - win.foot:GetStringHeight() - 8

	-- Bottom bar: Auctionator button on the left (only when it is loaded), the copy box to its right.
	local x = 16
	if Auctionator1() then
		win.auct:SetText(L("RAIDSHOP_BTN_AUCTIONATOR"))
		win.auct:ClearAllPoints()
		win.auct:SetPoint("TOPLEFT", win, "TOPLEFT", x, y)
		win.auct:Show()
		x = x + 150
	else
		win.auct:Hide()
	end
	local barH = Auctionator1() and 24 or 0
	if win.copyText then
		win.copyLabel:SetText(L("RAIDSHOP_COPY_LABEL"))
		win.copyLabel:ClearAllPoints()
		win.copyLabel:SetPoint("TOPLEFT", win, "TOPLEFT", x, y - 5)
		win.copyLabel:Show()
		win.copy:ClearAllPoints()
		win.copy:SetPoint("LEFT", win.copyLabel, "RIGHT", 10, 0)
		win.copy:SetWidth(math.max(80, WIDTH - 16 - (x + win.copyLabel:GetStringWidth() + 10)))
		win.copy.fixed = win.copyText
		win.copy:SetText(win.copyText)
		win.copy:Show()
		barH = 24
	else
		win.copyLabel:Hide()
		win.copy:Hide()
	end
	y = y - barH
	-- One shop: both lists into one Auctionator list (ns.AddShopTabs made the button).
	if win.shopAll then
		if Auctionator1() then
			win.shopAll:ClearAllPoints()
			win.shopAll:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y - 2)
			win.shopAll:Show()
			y = y - 26
		else
			win.shopAll:Hide()
		end
	end
	if win.statusText then
		win.status:SetText(win.statusText)
		win.status:ClearAllPoints()
		win.status:SetPoint("TOPLEFT", win, "TOPLEFT", 16, y - 4)
		win.status:Show()
		y = y - 4 - win.status:GetStringHeight()
	else
		win.status:Hide()
	end
	win:SetHeight(-y + 14)
end

ShowCopy = function(name)
	win.copyText = name
	Refresh()
	win.copy:SetFocus()
	win.copy:HighlightText()
end

SetStatus = function(text)
	win.statusText = text
	Refresh()
end

--- `/mh ready`: open (or close) the shopping list.
function ns.ShowRaidShoppingList()
	win = win or Build()
	if win:IsShown() then
		win:Hide()
		return
	end
	win.copyText, win.statusText = nil, nil
	Refresh()
	win:Show()
end

--- How many rows "Ready for the raid?" would mark Buy right now (consumables in the chosen mode + missing enchants and
--- sockets). The same rules as the window above, without drawing it: mail and bank count as "have", optional rows and
--- the Healthstone never count, an unknown count (nil) never counts.
function ns.RaidShopMissingCount()
	local missing = 0
	local okR, rows = pcall(ns.GetRaidShoppingData, Mode())
	for _, d in ipairs(okR and type(rows) == "table" and rows or {}) do
		if not d.info and not d.optional and d.have and d.need and d.need > 0 then
			local away = MailCount(d.ids) + BankCount(d.ids)
			if d.need > d.have + away then
				missing = missing + 1
			end
		end
	end
	local gear = ns.GetGearShoppingRows and select(2, pcall(ns.GetGearShoppingRows)) or nil
	for _, g in ipairs(type(gear) == "table" and gear or {}) do
		if select(4, GearCounts(g)) > 0 then
			missing = missing + 1
		end
	end
	return missing
end

--------------------------------------------------------------------------------
-- The raid reminder (Rob, 7 Oct 2026: "Ready-herinnering bij een raid"). The consumable board deliberately stays shut
-- in a raid group (ConsumableReadyCheck.lua: "IsInRaid is precies de grens die het bord aankan"), so raid night had no
-- nudge at all. Now: entering a raid instance, or a ready check while in a raid group, counts what "Ready for the
-- raid?" would mark Buy; if anything is missing, ONE toast (click = the window). Once per raid visit, and once per
-- ready check at most every 10 minutes. On by default; `/mh ready remind off` turns it off.
--------------------------------------------------------------------------------

local lastRemindKey, lastRemindAt = nil, 0

local function RemindOn()
	return not (ns.db and ns.db.raidReadyReminder == false)
end

local function Remind(key)
	if not RemindOn() or InCombatLockdown and InCombatLockdown() then
		return
	end
	local now = GetTime and GetTime() or 0
	if key == lastRemindKey and now - lastRemindAt < 600 then
		return
	end
	local n = ns.RaidShopMissingCount and ns.RaidShopMissingCount() or 0
	ns.db = ns.db or {}
	ns.db.raidReadyReminderProbe = { key = tostring(key), missing = n, t = date and date("%H:%M:%S") or nil }
	if n <= 0 then
		return -- nothing missing: silence is the right answer, and the probe above says it ran
	end
	lastRemindKey, lastRemindAt = key, now
	if ns.QueueMidnightToast then
		ns.QueueMidnightToast({
			id = "mh_raidready",
			icon = "Interface\\Icons\\INV_Misc_Bag_10",
			title = L("RAIDSHOP_TITLE"),
			body = L("RAIDSHOP_REMIND_FMT"):format(n),
			displaySec = 8,
			onClick = function()
				if ns.ShowRaidShoppingList then
					ns.ShowRaidShoppingList()
				end
			end,
			clickHintKey = "RAIDSHOP_REMIND_HINT",
		})
	end
end

do
	local rf = CreateFrame("Frame")
	rf:RegisterEvent("PLAYER_ENTERING_WORLD")
	-- READY_CHECK: a long-standing event (DBM registers it on 12.1); pcall so an unknown event can never throw here.
	pcall(rf.RegisterEvent, rf, "READY_CHECK")
	rf:SetScript("OnEvent", function(_, event)
		if event == "READY_CHECK" then
			if IsInRaid and IsInRaid() then
				Remind("readycheck")
			end
			return
		end
		-- Entering a raid instance: once per instance visit (the key is the instance id).
		if not (IsInInstance and GetInstanceInfo) then
			return
		end
		local inInst, kind = IsInInstance()
		if inInst and kind == "raid" and C_Timer and C_Timer.After then
			local _, _, _, _, _, _, _, instID = GetInstanceInfo()
			C_Timer.After(3, function()
				Remind("raid:" .. tostring(instID))
			end)
		end
	end)
end

--- `/mh ready remind [on|off]`
function ns.RaidReadyReminderCommand(arg)
	local p = ("|cffffcc00%s|r"):format(L("PRINT_PREFIX"))
	if arg == "on" or arg == "off" then
		ns.db = ns.db or {}
		ns.db.raidReadyReminder = (arg == "on")
	end
	local probe = ns.db and ns.db.raidReadyReminderProbe
	print(("%s %s (%s)"):format(p, L(RemindOn() and "RAIDSHOP_REMIND_ON" or "RAIDSHOP_REMIND_OFF"),
		probe and ("last check " .. tostring(probe.t) .. ": " .. tostring(probe.missing) .. " missing, " .. tostring(probe.key))
		or "no check yet"))
end

--------------------------------------------------------------------------------
-- One shop (Rob, 7 Oct 2026: "één winkelvenster"). The raid list and the craft list stay two windows -- both work and
-- are tested -- but they share a tab strip (Raid | Profession) that swaps one for the other in the same spot, and an
-- "Everything to Auctionator" button that puts BOTH lists into one Auctionator list "MH - <character>".
--------------------------------------------------------------------------------

--- What "Ready for the raid?" would send to Auctionator, computed without the window (the same rules as ToAuctionator:
--- consumables still to buy incl. the optional rune, plus missing enchants/gems by name).
local function RaidTerms()
	local terms = {}
	local okR, rows = pcall(ns.GetRaidShoppingData, Mode())
	for _, d in ipairs(okR and type(rows) == "table" and rows or {}) do
		if d.itemID and not d.info and d.have and d.need then
			local toBuy = d.need - d.have - MailCount(d.ids) - BankCount(d.ids)
			if toBuy > 0 then
				local name, hearty = SearchName(d.itemID)
				if name and not name:find("[;^\"]") then
					terms[#terms + 1] = { searchString = name, isExact = not hearty, quantity = toBuy }
				end
			end
		end
	end
	local gear = ns.GetGearShoppingRows and select(2, pcall(ns.GetGearShoppingRows)) or nil
	for _, g in ipairs(type(gear) == "table" and gear or {}) do
		local toBuy = select(4, GearCounts(g))
		if toBuy > 0 and g.name and not g.name:find("[;^\"]") then
			terms[#terms + 1] = { searchString = g.name, isExact = true, quantity = toBuy }
		end
	end
	return terms
end

--- Both lists into one Auctionator list. @return string result ("nothing"|"search"|"list"|"failed"), number terms, name
function ns.ShopAllToAuctionator()
	local terms = RaidTerms()
	local craft = ns.CraftShopTerms and ns.CraftShopTerms() or {}
	for _, t in ipairs(craft) do
		terms[#terms + 1] = t
	end
	local me = UnitName and UnitName("player")
	local listName = (type(me) == "string" and me ~= "") and ("MH - " .. me) or "Midnight Helper"
	return SendTermsToAuctionator(terms, listName), #terms, listName
end

--- The tab strip, added to both windows by their Build. `which` = "raid" or "craft" (the one this frame is).
--- Clicking the other tab hides this window and opens the other one with its top-left corner where this one was.
function ns.AddShopTabs(frame, which)
	local tabs = {}
	local function swap(to)
		if to == which then
			return
		end
		local left, top = frame:GetLeft(), frame:GetTop()
		frame:Hide()
		-- Both Show functions TOGGLE: only call one when that window is not open yet, or the swap would close it.
		local otherName = (to == "raid") and "MidnightHelperRaidShoppingList" or "MidnightHelperCraftShoppingList"
		local other = _G[otherName]
		if not (other and other:IsShown()) then
			local show = (to == "raid") and ns.ShowRaidShoppingList or ns.ShowCraftShoppingList
			if show then
				show()
			end
			other = _G[otherName]
		end
		if other and left and top then
			other:ClearAllPoints()
			other:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
		end
	end
	for i, def in ipairs({ { "raid", "SHOPTAB_RAID" }, { "craft", "SHOPTAB_CRAFT" } }) do
		-- Above the window, like real tabs: the titles are wide and must not be covered.
		local b = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
		b:SetSize(110, 22)
		b:SetPoint("BOTTOMLEFT", frame, "TOPLEFT", 12 + (i - 1) * 114, -2)
		b:SetText(L(def[2]))
		-- Re-read on every show: set once, a tab kept the language the window was built in (Rob, 26 Oct 2026: "Beroep"
		-- on the English raid list after switching the MH language without a /reload).
		b:HookScript("OnShow", function(self)
			self:SetText(L(def[2]))
		end)
		b:SetScript("OnClick", function()
			swap(def[1])
		end)
		if def[1] == which then
			b:LockHighlight()
			b:Disable()
		end
		tabs[#tabs + 1] = b
	end
	-- "Everything to Auctionator": only shown when Auctionator is there (the windows decide where it goes).
	local all = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
	all:SetSize(170, 22)
	all:SetText(L("SHOP_ALL_AUCTIONATOR"))
	all:HookScript("OnShow", function(self)
		self:SetText(L("SHOP_ALL_AUCTIONATOR"))
		pcall(RaidTerms) -- asks the client for every name now: a name still loading at the click would be left out
	end)
	all:SetScript("OnClick", function()
		local result, n, listName = ns.ShopAllToAuctionator()
		local text
		if result == "nothing" then
			text = L("RAIDSHOP_AUCTIONATOR_NOTHING")
		elseif result == "search" then
			text = L("RAIDSHOP_AUCTIONATOR_SEARCH")
		elseif result == "list" then
			text = L("RAIDSHOP_AUCTIONATOR_LIST_FMT"):format(listName, n)
		else
			text = "|cffff8080" .. L("RAIDSHOP_AUCTIONATOR_FAILED") .. "|r"
		end
		print(("|cffffcc00%s|r %s"):format(L("PRINT_PREFIX"), text))
	end)
	all:Hide()
	frame.shopAll = all
	return tabs
end

--- `/mh enchants names`: which name and which item ids the shopping list uses on this client (23 Dec 2026). For a player
--- whose auction house finds nothing. All your enchantable slots, also the ones that already have an enchant.
function ns.PrintShopNames()
	print(("|cffffcc00%s|r shopping names, client language %s"):format(L("PRINT_PREFIX"), tostring(GetLocale and GetLocale())))
	local function line(label, name, ids, have, en)
		print(("  %s: %s | item %s | in your bags: %s%s"):format(tostring(label),
			name and ('"' .. name .. '"') or "|cffff8080name still loading, type it again|r",
			#ids > 0 and table.concat(ids, "/") or "?", tostring(have), en and (" | English: " .. en) or ""))
	end
	for _, d in ipairs(ns.GetRaidShoppingData(Mode())) do
		if d.itemID and not d.info then
			line(L(d.labelKey), (SearchName(d.itemID)), { d.itemID }, d.have)
		end
	end
	for _, g in ipairs(ns.GetGearShoppingRows and ns.GetGearShoppingRows(true) or {}) do
		line(g.label, g.name, g.ids, (GearCounts(g)), g.en)
	end
end

--- The proven helpers, shared with the craft shopping list (CraftShoppingList.lua, 6 Oct 2026) so both windows count,
--- search and hand off to Auctionator the same way.
ns.MHShop = {
	ItemName = ItemName,
	ItemIcon = ItemIcon,
	MailCount = MailCount,
	BankCount = BankCount,
	SearchAuctionHouse = SearchAuctionHouse,
	SetPendingBuy = SetPendingBuy,
	LinkInChat = LinkInChat,
	HasAuctionator = function() return Auctionator1() ~= nil end,
	SendTermsToAuctionator = SendTermsToAuctionator,
}
