local _, ns = ...

--[[
	Midnight Helper — Overview, the "first look" page (retail only).

	Rob, 3 Dec 2026, via Sparring 03-12: "Uiteraard volg je advies." The advice (option A): a new first page in the
	normal MH window, the tabs unchanged, five cards, each one question with one button to the tab that answers it in
	full. It opens every time MH opens, with a switch "open on This Week, as before". Current look, no new art.
	Earlier idea and proof image: docs/IDEEEN.md "Midnight: de eerste blik bij openen", docs/ontwerp/ (commit 2d25d45).

	Every number on the cards is read from the same place the full tab reads it, so a card and its tab can never
	disagree:
	  1. What do I do now?   ns.GetNextWeeklyAction (This Week's headline)
	  2. Great Vault         C_WeeklyRewards.GetActivities / HasAvailableRewards (as AltOverview and Delves read it)
	  3. Delves              currency 3028 Restored Coffer Key, 3310 Coffer Key Shards, ns.GetValeeraStanding
	  4. This week in game   ns.GetGameNewsSteps (the "In the game now" banner on This Week)
	  5. Gear                ns.GetGearLadderSummary (/mh gear) and ns.GetGearEnchantSummary (Enchants tab)
	A card that cannot read its data says so in one dim line; it never shows a confident 0.
]]

if ns.IS_FOREVER then
	return -- Forever has its own overview window (ForeverOverview.lua); UI.lua adds no Overview tab there.
end

local PAD = 14
local GAP = 10
local CARD_PAD = 12
local BTN_H = 22
local TWO_COLUMNS_FROM = 520

local COLOR_TITLE = { 1, 0.82, 0 }
local COLOR_TEXT = { 0.92, 0.92, 0.92 }
local COLOR_WARN = { 1, 0.6, 0.15 }
local COLOR_GOOD = { 0.4, 0.9, 0.4 }
local COLOR_DIM = { 0.62, 0.64, 0.68 }
local COLOR_LINK = { 0.45, 0.78, 1 }

local ui

local function L(key)
	return ns:L(key)
end

local function Hex(c)
	return ("|cff%02x%02x%02x"):format(math.floor(c[1] * 255), math.floor(c[2] * 255), math.floor(c[3] * 255))
end

local function Colored(text, c)
	return Hex(c) .. tostring(text or "") .. "|r"
end

local function Go(tabId)
	return function()
		if ns.SelectTab then
			ns.SelectTab(tabId)
		end
	end
end

local function Currency(id)
	if not (C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo) then
		return nil
	end
	local ok, info = pcall(C_CurrencyInfo.GetCurrencyInfo, id)
	return ok and type(info) == "table" and tonumber(info.quantity) or nil
end

--------------------------------------------------------------------------------
-- The five cards. Each returns { title, lines = { {text, color, onClick?} }, button = {text, onClick} }.
--------------------------------------------------------------------------------
local function CardNext()
	local card = { title = L("OVERVIEW_NEXT_TITLE"), lines = {} }
	local ok, step, done, total, later = false, nil, 0, 0, 0
	if ns.GetNextWeeklyAction then
		ok, step, done, total, later = pcall(ns.GetNextWeeklyAction)
	end
	if not ok then
		card.lines[1] = { L("OVERVIEW_UNREADABLE"), COLOR_DIM }
	elseif step then
		card.lines[1] = { step.text or "", COLOR_WARN }
		if step.onClick then
			card.button = { text = L("HOME_HERO_GO_BTN"), onClick = step.onClick }
		end
	elseif (later or 0) > 0 and (done or 0) >= (total or 0) then
		card.lines[1] = { L("HOME_HERO_NONE_YET_FMT"):format(ns.MidnightFloorLevel or 80), COLOR_DIM }
	elseif (done or 0) >= (total or 0) then
		card.lines[1] = { L("HOME_HERO_ALL_DONE"), COLOR_GOOD }
	else
		card.lines[1] = { L("OVERVIEW_NEXT_UNFINISHED_FMT"):format((total or 0) - (done or 0)), COLOR_WARN }
	end
	if ok and (total or 0) > 0 then
		card.lines[#card.lines + 1] = { L("HOME_HERO_PROGRESS_FMT"):format(done or 0, total), COLOR_DIM }
	end
	card.button = card.button or { text = L("OVERVIEW_BTN_WEEK"), onClick = Go("home") }
	return card
end

local function CardVault()
	-- Button = the tab's own name: "Great Vault" read as Blizzard's window (check round 3 Dec, A+B).
	local card = { title = L("HOME_SECTION_VAULT"), lines = {}, button = { text = L("TAB_DELVES"), onClick = Go("delves") } }
	if not (C_WeeklyRewards and C_WeeklyRewards.GetActivities) then
		card.lines[1] = { L("OVERVIEW_UNREADABLE"), COLOR_DIM }
		return card
	end
	if C_WeeklyRewards.HasAvailableRewards then
		local okR, ready = pcall(C_WeeklyRewards.HasAvailableRewards)
		if okR and ready then
			card.lines[#card.lines + 1] = { L("OVERVIEW_VAULT_READY"), COLOR_WARN }
		end
	end
	-- Only the three rows the Vault window shows (Raid, Dungeons, World), read through AltOverview's ns.GetVaultSnapshot
	-- (types 3, 1, 6). Rob's screenshot, 3 Dec 2026: counting every GetActivities entry gave "0 of 10" -- one entry is
	-- of another type and is no box in the window.
	local open, slots = 0, 0
	local okS, snap = pcall(ns.GetVaultSnapshot or function() return nil end)
	if okS and type(snap) == "table" and snap.dataLoaded then
		for _, row in ipairs({ snap.raids, snap.dungeons, snap.world }) do
			slots = slots + (tonumber(row and row.total) or 0)
			open = open + (tonumber(row and row.unlocked) or 0)
		end
	end
	if slots == 0 then
		-- The weekly data has not arrived yet (it loads a moment after login): say that, not "0 of 0".
		card.lines[#card.lines + 1] = { L("OVERVIEW_VAULT_LOADING"), COLOR_DIM }
	else
		card.lines[#card.lines + 1] = { L("OVERVIEW_VAULT_SLOTS_FMT"):format(open, slots), open > 0 and COLOR_GOOD or COLOR_TEXT }
		if open < slots then
			card.lines[#card.lines + 1] = { L("OVERVIEW_VAULT_MORE"), COLOR_DIM }
		end
	end
	return card
end

local function CardDelves()
	-- Title "Delves", not the tab's "Delves & Vault": the Great Vault has its own card (Rob's screenshot, 3 Dec 2026).
	local card = { title = L("OVERVIEW_BTN_DELVES"), lines = {}, button = { text = L("OVERVIEW_BTN_DELVES"), onClick = Go("delves") } }
	local keys, shards = Currency(3028), Currency(3310) -- Restored Coffer Key, Coffer Key Shards (HomeDashboard.lua)
	if keys and keys > 0 then
		card.lines[#card.lines + 1] = { L("HOME_SOLO_HERO_KEYS_FMT"):format(keys), COLOR_WARN }
	end
	if keys or shards then
		card.lines[#card.lines + 1] = { L("HOME_SOLO_KEYS_FMT"):format(keys or 0, shards or 0), COLOR_TEXT }
	end
	local v = ns.GetValeeraStanding and ns.GetValeeraStanding()
	if v then
		card.lines[#card.lines + 1] = { L("HOME_SOLO_VALEERA_FMT"):format(tostring(v.level or "?")), COLOR_LINK, function()
			if ns.ToggleValeeraPopup then
				ns.ToggleValeeraPopup()
			end
		end }
	end
	if #card.lines == 0 then
		card.lines[1] = { L("OVERVIEW_UNREADABLE"), COLOR_DIM }
	end
	return card
end

local function CardNews()
	local card = { title = L("OVERVIEW_NEWS_TITLE"), lines = {}, button = { text = L("OVERVIEW_BTN_EVENTS"), onClick = Go("events") } }
	if ns.GetGameNewsSteps then
		local ok, steps = pcall(ns.GetGameNewsSteps)
		if ok and type(steps) == "table" then
			for _, st in ipairs(steps) do
				local text = ns.GameNewsLineText and ns.GameNewsLineText(st) or st.text or ""
				card.lines[#card.lines + 1] = { "- " .. text, st.onClick and COLOR_LINK or COLOR_TEXT, st.onClick }
				if st.more and st.open then
					card.lines[#card.lines + 1] = { st.more, COLOR_DIM }
				end
			end
		end
	end
	if #card.lines == 0 then
		card.lines[1] = { L("OVERVIEW_NEWS_NONE"), COLOR_DIM }
	end
	return card
end

local function CardGear()
	local card = { title = L("OVERVIEW_GEAR_TITLE"), lines = {} }
	if ns.ShowGearLadder then
		card.button = { text = L("OVERVIEW_BTN_GEAR"), onClick = function()
			ns.ShowGearLadder()
		end }
	end
	local open, afford
	if ns.GetGearLadderSummary then
		open, afford = ns.GetGearLadderSummary()
	end
	if open then
		if open == 0 then
			card.lines[#card.lines + 1] = { L("OVERVIEW_GEAR_ALL_MAX"), COLOR_GOOD }
		elseif (afford or 0) > 0 then
			card.lines[#card.lines + 1] = { L("OVERVIEW_GEAR_AFFORD_FMT"):format(afford, open), COLOR_WARN }
		else
			card.lines[#card.lines + 1] = { L("OVERVIEW_GEAR_NO_CRESTS_FMT"):format(open), COLOR_TEXT }
		end
	end
	local missing, sockets
	if ns.GetGearEnchantSummary then
		local ok, m, s = pcall(ns.GetGearEnchantSummary)
		if ok then
			missing, sockets = m, s
		end
	end
	if (missing or 0) > 0 or (sockets or 0) > 0 then
		card.lines[#card.lines + 1] = { L("OVERVIEW_GEAR_ENCHANTS_FMT"):format(missing or 0, sockets or 0), COLOR_LINK, Go("enchants") }
	end
	if #card.lines == 0 then
		card.lines[1] = { L("OVERVIEW_UNREADABLE"), COLOR_DIM }
	end
	return card
end

local CARDS = { CardNext, CardVault, CardDelves, CardNews, CardGear }

--------------------------------------------------------------------------------
-- Drawing
--------------------------------------------------------------------------------
local function LookOn()
	return not (ns.IsClassicLookEnabled and ns:IsClassicLookEnabled())
end

local function ApplyCardColors(f)
	if LookOn() then
		local p = ns.LOOK_PALETTE or {}
		f:SetBackdropColor(0.153, 0.129, 0.271, 0.96) -- the room cards' colours (RoomLauncher.lua Palette)
		local e = p.hover or { 0.165, 0.129, 0.314, 1 }
		f:SetBackdropBorderColor(e[1], e[2], e[3], e[4] or 1)
	else
		f:SetBackdropColor(0.08, 0.08, 0.1, 0.9)
		f:SetBackdropBorderColor(0.35, 0.35, 0.4, 1)
	end
end

local function AcquireCard(i)
	local f = ui.cards[i]
	if f then
		return f
	end
	f = CreateFrame("Frame", nil, ui.child, "BackdropTemplate")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetFontObject(ns.MHScalableFont("GameFontNormal"))
	f.title:SetJustifyH("LEFT")
	f.lines = {}
	f.btn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.btn:SetHeight(BTN_H)
	ui.cards[i] = f
	return f
end

local function AcquireLine(f, j)
	local b = f.lines[j]
	if b then
		return b
	end
	b = CreateFrame("Button", nil, f)
	b.fs = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	b.fs:SetFontObject(ns.MHScalableFont("GameFontHighlight"))
	b.fs:SetJustifyH("LEFT")
	b.fs:SetJustifyV("TOP")
	b.fs:SetPoint("TOPLEFT")
	f.lines[j] = b
	return b
end

--- Lays one card out at (x, y) with width w and returns its height.
local function LayoutCard(f, spec, x, y, w)
	ApplyCardColors(f)
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", ui.child, "TOPLEFT", x, -y)
	f:SetWidth(w)
	local inner = w - 2 * CARD_PAD
	f.title:ClearAllPoints()
	f.title:SetPoint("TOPLEFT", f, "TOPLEFT", CARD_PAD, -CARD_PAD)
	f.title:SetWidth(inner)
	f.title:SetText(spec.title or "")
	f.title:SetTextColor(COLOR_TITLE[1], COLOR_TITLE[2], COLOR_TITLE[3])
	local h = CARD_PAD + (f.title:GetStringHeight() or 14) + 6
	for j, ln in ipairs(spec.lines or {}) do
		local b = AcquireLine(f, j)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", f, "TOPLEFT", CARD_PAD, -h)
		b.fs:SetWidth(inner)
		b.fs:SetText(ln[1] or "")
		local c = ln[2] or COLOR_TEXT
		b.fs:SetTextColor(c[1], c[2], c[3])
		local lh = math.max(12, b.fs:GetStringHeight() or 12)
		b:SetSize(inner, lh)
		b:SetScript("OnClick", ln[3])
		b:EnableMouse(ln[3] ~= nil)
		b:Show()
		h = h + lh + 4
	end
	for j = #(spec.lines or {}) + 1, #f.lines do
		f.lines[j]:Hide()
	end
	if spec.button then
		f.btn:ClearAllPoints()
		f.btn:SetPoint("TOPLEFT", f, "TOPLEFT", CARD_PAD, -(h + 4))
		f.btn:SetText(spec.button.text or "")
		local tw = (f.btn.GetTextWidth and f.btn:GetTextWidth() or 120) + 28
		f.btn:SetWidth(math.min(math.max(tw, 110), inner))
		f.btn:SetScript("OnClick", spec.button.onClick)
		f.btn:Show()
		h = h + 4 + BTN_H + 4
	else
		f.btn:Hide()
	end
	h = h + CARD_PAD
	f:SetHeight(h)
	f:Show()
	return h
end

function ns.RefreshOverviewPanel()
	if not (ui and ui.panel and ui.panel:IsShown()) then
		return
	end
	local w = ui.child:GetWidth() or 0
	if w < 50 then
		return -- not laid out yet; OnSizeChanged calls again
	end
	local specs = {}
	for i, build in ipairs(CARDS) do
		local ok, spec = pcall(build)
		specs[i] = ok and spec or { title = "?", lines = { { L("OVERVIEW_UNREADABLE"), COLOR_DIM } } }
	end

	-- Card 1 ("what do I do now") across the full width; the other four two by two, one column when narrow.
	local y = 0
	y = y + LayoutCard(AcquireCard(1), specs[1], 0, y, w) + GAP
	local two = w >= TWO_COLUMNS_FROM
	local colW = two and math.floor((w - GAP) / 2) or w
	local i = 2
	while i <= #specs do
		if two and specs[i + 1] then
			local hl = LayoutCard(AcquireCard(i), specs[i], 0, y, colW)
			local hr = LayoutCard(AcquireCard(i + 1), specs[i + 1], colW + GAP, y, colW)
			-- Same height side by side, so the grid reads as rows.
			local hh = math.max(hl, hr)
			ui.cards[i]:SetHeight(hh)
			ui.cards[i + 1]:SetHeight(hh)
			y = y + hh + GAP
			i = i + 2
		else
			y = y + LayoutCard(AcquireCard(i), specs[i], 0, y, w) + GAP
			i = i + 1
		end
	end

	-- The switch (Rob: "open op This Week zoals vroeger"), on the page it changes.
	ui.toggle:ClearAllPoints()
	ui.toggle:SetPoint("TOPLEFT", ui.child, "TOPLEFT", 0, -(y + 2))
	ui.toggle:SetChecked(ns.db and ns.db.ui and ns.db.ui.openOnThisWeek == true)
	ui.toggleText:SetText(L("OVERVIEW_OPEN_THISWEEK"))
	y = y + 30
	ui.child:SetHeight(math.max(y, 1))
end

--- True when the front door should open on this page (UI.lua: first build and every ToggleMainWindow open).
function ns.OverviewOpensFirst()
	if ns.IS_FOREVER or not ns.panels or not ns.panels.overview then
		return false
	end
	return not (ns.db and ns.db.ui and ns.db.ui.openOnThisWeek)
end

function ns.BuildOverviewPanel(panel)
	if not panel or panel._mhOverviewBuilt then
		return
	end
	panel._mhOverviewBuilt = true
	if panel._body then
		panel._body:Hide()
	end
	if panel._header then
		panel._header:Hide()
	end

	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	title:SetFontObject(ns.MHScalableFont("GameFontHighlightLarge"))
	title:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, -PAD)
	title:SetText(L("OVERVIEW_TITLE"))

	local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	subtitle:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
	subtitle:SetPoint("RIGHT", panel, "RIGHT", -PAD, 0)
	subtitle:SetJustifyH("LEFT")
	subtitle:SetTextColor(COLOR_DIM[1], COLOR_DIM[2], COLOR_DIM[3])
	subtitle:SetText(L("OVERVIEW_SUBTITLE"))

	local scroll = CreateFrame("ScrollFrame", "MidnightHelperOverviewScroll", panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", subtitle, "BOTTOMLEFT", 0, -12)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 14)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(1, 1)
	scroll:SetScrollChild(child)

	local toggle = CreateFrame("CheckButton", nil, child, "UICheckButtonTemplate")
	toggle:SetSize(24, 24)
	local toggleText = toggle:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	toggleText:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	toggleText:SetPoint("LEFT", toggle, "RIGHT", 4, 0)
	toggle:SetScript("OnClick", function(self)
		ns.db = ns.db or {}
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.openOnThisWeek = self:GetChecked() and true or nil
	end)

	ui = { panel = panel, title = title, subtitle = subtitle, scroll = scroll, child = child, cards = {},
		toggle = toggle, toggleText = toggleText }

	local function syncWidth()
		local w = scroll:GetWidth()
		if w and w > 0 then
			child:SetWidth(w)
		end
		ns.RefreshOverviewPanel()
	end
	scroll:SetScript("OnSizeChanged", syncWidth)
	panel:SetScript("OnShow", syncWidth)
	syncWidth()
end

-- Live: the cards follow the vault, keys, crests, gear and quests while the page is open (batched, these can burst).
do
	local pending = false
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "WEEKLY_REWARDS_UPDATE", "CURRENCY_DISPLAY_UPDATE", "PLAYER_EQUIPMENT_CHANGED",
		"QUEST_LOG_UPDATE", "PLAYER_ENTERING_WORLD" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function()
		if pending or not (ui and ui.panel and ui.panel:IsShown()) then
			return
		end
		pending = true
		C_Timer.After(0.5, function()
			pending = false
			ns.RefreshOverviewPanel()
		end)
	end)
end

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		if ui and ui.title then
			ui.title:SetText(L("OVERVIEW_TITLE"))
			ui.subtitle:SetText(L("OVERVIEW_SUBTITLE"))
			ns.RefreshOverviewPanel()
		end
	end
end
