--[[
	Midnight Helper — Settings-tab (launcher + snelle acties).

	Sinds 5 jul wonen alle aan/uit-instellingen in het native Blizzard
	Settings-venster (zie Modules/NativeSettings.lua): daar krijg je zoekbalk,
	per-optie tooltips, subcategorieën en de native look gratis.

	Deze tab is de vriendelijke landingsplek: de roterende eyecatcher als
	branding, een grote knop naar het native paneel, één "Aanbevolen stand"-knop,
	en de losse acties (Voorbeeld/Test/Reset). Die acties staan hier — en niet in
	het native paneel — omdat native knoppen (CreateSettingsButtonInitializer) op
	client 12.0 een Blizzard-assertion triggeren (bevestigd door ClassCodex + MDT).
	Gewone UIPanelButtons hier werken wél betrouwbaar.

	4.0 (13 sep 2026): hier woont ook de Screens-pagina, de aan/uit-lijst van schermen in MH's
	eigen look. Rob: "moet zo een settings screen niet gewoon in MH??" → "doe maar nummer 2, en
	later nummer 3" (nummer 3 = alle instellingen in MH, na 4.0.0).

	14 sep 2026, nummer 3 (Rob: "Go voor 1"): the "All settings" page below draws every setting of
	Blizzard's main category from the shared list in Modules/SettingsDefs.lua. The big button opens
	it; Blizzard's window keeps the same settings and gets its own button.
]]

local _, ns = ...

local BTN_H = 24
local EYE_H = 86

local COLOR_HEADER = { 1, 0.82, 0.2 }
local COLOR_SOFT = { 0.95, 0.9, 0.74 }
local COLOR_DIM = { 0.72, 0.74, 0.78 }

local ui

--------------------------------------------------------------------------------
-- Eyecatcher: roterend model uit alle bekende creature-IDs
--------------------------------------------------------------------------------

local function PickEyecatcherCreature()
	local pool = {}
	if type(ns.DUNGEON_BOSS_CREATURES) == "table" then
		for _, id in pairs(ns.DUNGEON_BOSS_CREATURES) do
			pool[#pool + 1] = id
		end
	end
	local learned = ns.db and ns.db.rareNpcIds
	if type(learned) == "table" then
		for _, id in pairs(learned) do
			pool[#pool + 1] = id
		end
	end
	if #pool == 0 then
		return nil
	end
	return pool[math.random(#pool)]
end

local function ApplyEyecatcherModel()
	local model = ui and ui.eyeModel
	if not model then
		return
	end
	local creature = PickEyecatcherCreature()
	if not creature then
		model:Hide()
		return
	end
	local function apply()
		model:ClearModel()
		model:SetCreature(creature)
		if model.SetPortraitZoom then
			model:SetPortraitZoom(0)
		end
		if model.SetPosition then
			model:SetPosition(0, 0, 0)
		end
	end
	local ok = pcall(apply)
	model:SetShown(ok == true)
	if ok and C_Timer and C_Timer.After then
		C_Timer.After(0.2, function()
			if model:IsShown() then
				pcall(apply)
			end
		end)
	end
end

--------------------------------------------------------------------------------
-- Hulp
--------------------------------------------------------------------------------

local function MakeFS(parent, font, color)
	local fs = parent:CreateFontString(nil, "OVERLAY", font)
	if ns.MHScalableFont and type(font) == "string" then
		fs:SetFontObject(ns.MHScalableFont(font))
	end
	fs:SetJustifyH("LEFT")
	fs:SetWordWrap(true)
	if color then
		fs:SetTextColor(color[1], color[2], color[3])
	end
	return fs
end

--------------------------------------------------------------------------------
-- Screens page (4.0). Rob, 13 Sep 2026: "moet zo een settings screen niet gewoon in MH??" The
-- show/hide list inside the addon, in its own look. It is the same list as Blizzard's Settings ->
-- Midnight Helper -> Screens (Modules/NativeSettings.lua): both read and write
-- ns.IsScreenHidden / ns.SetScreenHidden (Core.lua), so the two cannot disagree.
-- Reached from the button on the Settings page, the room cards' right-click menu and search.
--------------------------------------------------------------------------------
local SCR_ROW_H = 26
local SCR_COL_MIN_W = 190
local SCR_GAP = 8
local SCR_ROOMS = {
	{ id = "me", labelKey = "SIDEBAR_ROOM_ME" },
	{ id = "codex", labelKey = "SIDEBAR_ROOM_CODEX" },
	{ id = "tools", labelKey = "SIDEBAR_ROOM_TOOLS" },
}
local screensPage

-- Palette C in the new look; the 3.x gold and grey with Classic on.
local function ScreenColors()
	local p = ns.LOOK_PALETTE
	if p and not (ns.IsClassicLookEnabled and ns:IsClassicLookEnabled()) then
		return { header = p.header, body = p.body, muted = p.muted, accent = p.accent }
	end
	return { header = COLOR_HEADER, body = { 1, 1, 1 }, muted = COLOR_DIM, accent = { 1, 0.82, 0.2, 1 } }
end

-- Every hideable screen, plus the Basics category under Codex, which keeps its own switch.
local function ScreenEntries()
	local list = {}
	for _, s in ipairs(ns.GetHideableScreens and ns.GetHideableScreens() or {}) do
		list[#list + 1] = { id = s.id, room = s.room, labelKey = s.labelKey }
	end
	-- Forever has no Codex (16 Nov 2026): no Basics switch there either (it showed as "TAB_CODEX: Basics").
	if not (ns.IS_FOREVER and ns.ForeverScreenLoaded and not ns.ForeverScreenLoaded("codex")) then
		list[#list + 1] = { id = "reference", room = "codex", basics = true }
	end
	return list
end

local function EntryLabel(e)
	if e.basics then
		return ns:L("TAB_CODEX") .. ": " .. ns:L("SETTINGS_BETA_TAB_REFERENCE")
	end
	return ns:L(e.labelKey)
end

local function EntryOn(e)
	if e.basics then
		local bt = ns.GetBetaTabsSettings and ns.GetBetaTabsSettings() or {}
		return bt.enabled ~= false and bt.reference ~= false
	end
	return not (ns.IsScreenHidden and ns.IsScreenHidden(e.id))
end

local function ToggleEntry(e)
	local on = EntryOn(e)
	if e.basics then
		if ns.SetBetaTabOption then
			ns.SetBetaTabOption("reference", not on)
		end
		if ns.SyncNativeScreenSetting then
			ns.SyncNativeScreenSetting("reference", not on)
		end
		if ns.RefreshScreensPanel then
			ns.RefreshScreensPanel()
		end
	elseif ns.SetScreenHidden then
		ns.SetScreenHidden(e.id, on) -- refreshes this page as well
	end
end

local function MakeScreenRow(parent)
	local row = CreateFrame("Button", nil, parent)
	row:SetHeight(SCR_ROW_H)
	local box = CreateFrame("Frame", nil, row, "BackdropTemplate")
	box:SetSize(14, 14)
	box:SetPoint("LEFT", row, "LEFT", 2, 0)
	box:SetBackdrop({ edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local fill = box:CreateTexture(nil, "ARTWORK")
	fill:SetPoint("TOPLEFT", box, "TOPLEFT", 3, -3)
	fill:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -3, 3)
	local icon = row:CreateTexture(nil, "ARTWORK")
	icon:SetSize(20, 20)
	icon:SetPoint("LEFT", box, "RIGHT", 8, 0)
	local label = MakeFS(row, "GameFontHighlight")
	label:SetPoint("LEFT", icon, "RIGHT", 6, 0)
	label:SetPoint("RIGHT", row, "RIGHT", -4, 0)
	label:SetWordWrap(false)
	local hl = row:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.06)
	row._box, row._fill, row._icon, row._label = box, fill, icon, label
	row:SetScript("OnClick", function(self)
		if self._entry then
			ToggleEntry(self._entry)
		end
	end)
	return row
end

local function PaintScreenRow(row, e, c)
	local on = EntryOn(e)
	row._entry = e
	row._box:SetBackdropBorderColor(c.muted[1], c.muted[2], c.muted[3], 1)
	row._fill:SetColorTexture(c.accent[1], c.accent[2], c.accent[3], 1)
	row._fill:SetShown(on)
	local screen = (ns._mhLookScreens or {})[e.basics and "codex" or e.id]
	if screen and ns._mhLookIconPath then
		row._icon:SetTexture(ns._mhLookIconPath:format(screen.stem))
	else
		row._icon:SetTexture(nil)
	end
	row._icon:SetDesaturated(not on)
	row._icon:SetAlpha(on and 1 or 0.5)
	row._label:SetText(EntryLabel(e))
	local t = on and c.body or c.muted
	row._label:SetTextColor(t[1], t[2], t[3])
end

local function LayoutScreensPage()
	local page = screensPage
	if not page or not page:IsShown() then
		return
	end
	local c = ScreenColors()
	page._title:SetText(ns:L("SETTINGS_SCREENS_TITLE"))
	page._title:SetTextColor(c.header[1], c.header[2], c.header[3])
	page._intro:SetText(ns:L("SCREENS_PANEL_INTRO"))
	page._intro:SetTextColor(c.muted[1], c.muted[2], c.muted[3])
	page._showAll._text:SetText(ns:L("ROOMCARD_RESTORE_ALL"))
	page._showAll._text:SetTextColor(c.accent[1], c.accent[2], c.accent[3])
	page._showAll:SetWidth((page._showAll._text:GetStringWidth() or 80) + 8)

	local width = page._scroll:GetWidth()
	if not width or width < 50 then
		return
	end
	local cols = math.max(1, math.min(3, math.floor((width + SCR_GAP) / (SCR_COL_MIN_W + SCR_GAP))))
	local colW = math.floor((width - SCR_GAP * (cols - 1)) / cols)
	local y, anyHidden = 0, false
	for _, room in ipairs(SCR_ROOMS) do
		local header = page._roomHeaders[room.id]
		header:ClearAllPoints()
		header:SetPoint("TOPLEFT", page._body, "TOPLEFT", 0, -y)
		header:SetText(ns:L(room.labelKey))
		header:SetTextColor(c.header[1], c.header[2], c.header[3])
		y = y + 22
		local n = 0
		for i, e in ipairs(page._entries) do
			if e.room == room.id then
				local row = page._rows[i]
				local col = n % cols
				local line = math.floor(n / cols)
				row:ClearAllPoints()
				row:SetWidth(colW)
				row:SetPoint("TOPLEFT", page._body, "TOPLEFT", col * (colW + SCR_GAP), -(y + line * SCR_ROW_H))
				PaintScreenRow(row, e, c)
				row:Show()
				if not EntryOn(e) then
					anyHidden = true
				end
				n = n + 1
			end
		end
		y = y + math.ceil(n / cols) * SCR_ROW_H + 14
	end
	page._body:SetSize(width, math.max(1, y))
	page._showAll:SetShown(anyHidden)
	-- Same as the room cards: no scroll bar while everything fits.
	local bar = page._scroll.ScrollBar
	if bar then
		local fits = y <= (page._scroll:GetHeight() or 0)
		bar:SetShown(not fits)
		if fits then
			page._scroll:SetVerticalScroll(0)
		end
	end
end

local function ShowAllScreens()
	for _, e in ipairs(screensPage and screensPage._entries or {}) do
		if not EntryOn(e) then
			ToggleEntry(e)
		end
	end
end

local function BuildScreensPage(settingsPanel)
	local host = settingsPanel and settingsPanel:GetParent()
	if screensPage or not host or not ns.panels then
		return
	end
	local page = CreateFrame("Frame", nil, host)
	page:SetAllPoints(settingsPanel)
	page:Hide()

	local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", page, "TOPLEFT", 14, -12)
	page._title = title

	local showAll = CreateFrame("Button", nil, page)
	showAll:SetHeight(20)
	showAll:SetPoint("LEFT", title, "RIGHT", 16, 0)
	local showAllText = showAll:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	showAllText:SetPoint("LEFT", showAll, "LEFT", 2, 0)
	showAll._text = showAllText
	showAll:SetScript("OnClick", ShowAllScreens)
	showAll:SetScript("OnEnter", function(self)
		local h = ScreenColors().header
		self._text:SetTextColor(h[1], h[2], h[3])
	end)
	showAll:SetScript("OnLeave", function(self)
		local a = ScreenColors().accent
		self._text:SetTextColor(a[1], a[2], a[3])
	end)
	page._showAll = showAll

	local intro = MakeFS(page, "GameFontHighlightSmall")
	intro:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
	intro:SetPoint("RIGHT", page, "RIGHT", -20, 0)
	page._intro = intro

	local scroll = CreateFrame("ScrollFrame", nil, page, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", intro, "BOTTOMLEFT", 0, -14)
	scroll:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -30, 10)
	scroll.scrollBarHideable = true
	local body = CreateFrame("Frame", nil, scroll)
	body:SetSize(1, 1)
	scroll:SetScrollChild(body)
	page._scroll, page._body = scroll, body

	page._entries = ScreenEntries()
	page._rows = {}
	for i = 1, #page._entries do
		page._rows[i] = MakeScreenRow(body)
	end
	page._roomHeaders = {}
	for _, room in ipairs(SCR_ROOMS) do
		page._roomHeaders[room.id] = body:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	end

	screensPage = page
	page:SetScript("OnShow", LayoutScreensPage)
	scroll:SetScript("OnSizeChanged", function()
		if page:IsShown() then
			LayoutScreensPage()
		end
	end)
	ns.panels.screens = page
end

--- Redraws the Screens page after a screen was hidden or shown (from anywhere).
function ns.RefreshScreensPanel()
	LayoutScreensPage()
end

--------------------------------------------------------------------------------
-- All settings (nummer 3). Rob, 13 Sep 2026: "moet zo een settings screen niet gewoon in MH??";
-- 14 Sep: "Go voor 1". Every setting of Blizzard's main Midnight Helper category, drawn from the
-- same list (ns.GetSettingsDefs, Modules/SettingsDefs.lua) in MH's own look. A change goes through
-- the entry's own setter, exactly as Blizzard's panel does, and is then mirrored into that panel
-- (ns.SyncNativeSetting), so the two always agree. Labels resolve every time the page is drawn,
-- so a language switch shows here at once; Blizzard's panel keeps its login language until
-- /reload. Screens and Achievements keep their own pages.
--------------------------------------------------------------------------------
local ALL_ROW_H = 26
local ALL_CTRL_W = 180
local ALL_BTN_W = 26
local allPage
local LayoutAllSettingsPage

local function AllValue(d)
	local ok, v = pcall(d.get)
	if not ok then
		v = nil
	end
	if d.kind == "toggle" then
		return v and true or false
	elseif d.kind == "slider" then
		if type(v) == "number" then
			return v
		end
		return d.rec or d.min
	end
	if v == nil then
		return d.default
	end
	return v
end

local function AllOptionLabel(d, value)
	for _, o in ipairs(d.options or {}) do
		if o.value == value then
			return ns:L(o.labelKey)
		end
	end
	return tostring(value or "")
end

-- ns:L returns the raw key when it exists nowhere; a missing tooltip then stays empty.
local function AllTip(key)
	if not key then
		return nil
	end
	local s = ns:L(key)
	if s == key then
		return nil
	end
	return s
end

local function AllWrite(d, v)
	pcall(d.set, v)
	if ns.SyncNativeSetting then
		ns.SyncNativeSetting(d.var, v)
	end
	if LayoutAllSettingsPage then
		LayoutAllSettingsPage()
	end
	-- Preview plan step 2 (3 Nov 2026): a switch you just turned ON shows what it does, once. Only for the ones
	-- SettingsDefs marks `autoPreview`, and never on turning off.
	if d.autoPreview and d.preview and v == true then
		pcall(d.preview)
	end
end

-- 3 Nov 2026 (search plan step 6): the switch a row depends on (SettingsDefs `parent`), and whether it is off now.
local defByVar
local function DefByVar(var)
	if not defByVar then
		defByVar = {}
		for _, section in ipairs(ns.GetSettingsDefs and ns.GetSettingsDefs() or {}) do
			for _, d in ipairs(section.items) do
				defByVar[d.var] = d
			end
		end
	end
	return defByVar[var]
end

local function ParentOff(d)
	local p = d and d.parent and DefByVar(d.parent)
	return p and not AllValue(p) and p or nil
end

-- The Recommended value as the row shows it ("on", "64", "Auto"); nil when the setting has none.
local function RecText(d)
	if d.rec == nil then
		return nil
	end
	if d.kind == "toggle" then
		return ns:L(d.rec and "SET_REC_ON" or "SET_REC_OFF")
	elseif d.kind == "slider" then
		return d.fmt and d.fmt(d.rec) or tostring(d.rec)
	end
	return AllOptionLabel(d, d.rec)
end

local function AllShowTip(row)
	local d = row and row._def
	if not d then
		return
	end
	GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
	GameTooltip:SetText(ns:L(d.name), 1, 0.9, 0.6)
	local tip = AllTip(d.tip)
	if tip then
		GameTooltip:AddLine(tip, 0.9, 0.9, 0.9, true)
	end
	local p = ParentOff(d)
	if p then
		GameTooltip:AddLine(ns:L("SET_DEP_OFF_FMT"):format(ns:L(p.name)), 1, 0.6, 0.3, true)
	elseif d.parent then
		-- 12 dec 2026 (checkup M8): also say it while the parent is on, so the link is never a surprise.
		local pd = DefByVar(d.parent)
		if pd then
			GameTooltip:AddLine(ns:L("SET_DEP_FMT"):format(ns:L(pd.name)), 0.6, 0.6, 0.6, true)
		end
	end
	local rec = RecText(d)
	if rec then
		GameTooltip:AddLine(ns:L("SET_CTRL_RESET_FMT"):format(rec), 0.55, 0.78, 1, true)
	end
	GameTooltip:Show()
end

--- Ctrl+click on any part of a row: back to the Recommended value. True when it did (the click then does nothing
--- else). A setting without a Recommended value ignores it, and its tooltip does not offer it.
local function CtrlReset(row)
	local d = row and row._def
	if not (d and d.rec ~= nil and IsControlKeyDown and IsControlKeyDown()) then
		return false
	end
	AllWrite(d, d.rec)
	if GameTooltip:IsOwned(row) then
		AllShowTip(row)
	end
	return true
end

local function AllHideTip()
	GameTooltip:Hide()
end

-- A slider click steps once and rounds to the step, so repeated clicks never drift the way
-- 0.7 + 0.1 * n does in floating point.
local function AllStep(row, dir)
	local d = row and row._def
	if not (d and d.kind == "slider") then
		return
	end
	local v = AllValue(d) + dir * d.step
	v = d.min + math.floor((v - d.min) / d.step + 0.5) * d.step
	v = math.floor(v * 100 + 0.5) / 100
	if v < d.min then
		v = d.min
	elseif v > d.max then
		v = d.max
	end
	AllWrite(d, v)
end

-- A dropdown opens Blizzard's context menu (MenuUtil, the same one the room cards use; measured
-- working on 12.1). Without it, a click moves to the next choice rather than doing nothing.
local function AllOpenChoices(row)
	local d = row and row._def
	if not (d and d.kind == "dropdown") then
		return
	end
	if MenuUtil and MenuUtil.CreateContextMenu then
		MenuUtil.CreateContextMenu(row._value, function(_, root)
			root:CreateTitle(ns:L(d.name))
			for _, o in ipairs(d.options or {}) do
				local value = o.value
				if root.CreateRadio then
					root:CreateRadio(ns:L(o.labelKey), function()
						return AllValue(d) == value
					end, function()
						AllWrite(d, value)
					end)
				else
					root:CreateButton(ns:L(o.labelKey), function()
						AllWrite(d, value)
					end)
				end
			end
		end)
		return
	end
	local opts, cur = d.options or {}, AllValue(d)
	for i, o in ipairs(opts) do
		if o.value == cur then
			AllWrite(d, opts[i % #opts + 1].value)
			return
		end
	end
	if opts[1] then
		AllWrite(d, opts[1].value)
	end
end

local function MakeMiniButton(row, text)
	local b = CreateFrame("Button", nil, row)
	b:SetSize(ALL_BTN_W, 20)
	local bg = b:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	b._bg = bg
	local fs = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	fs:SetPoint("CENTER")
	fs:SetText(text)
	b._text = fs
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.12)
	b:SetScript("OnEnter", function()
		AllShowTip(row)
	end)
	b:SetScript("OnLeave", AllHideTip)
	return b
end

-- One row for every kind: a checkbox for a toggle, "-" value "+" for a slider, a choice button for
-- a dropdown. PaintAllRow shows the parts the row's entry needs.
local function MakeAllRow(parent)
	local row = CreateFrame("Button", nil, parent)
	row:SetHeight(ALL_ROW_H)
	local box = CreateFrame("Frame", nil, row, "BackdropTemplate")
	box:SetSize(14, 14)
	box:SetPoint("LEFT", row, "LEFT", 2, 0)
	box:SetBackdrop({ edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local fill = box:CreateTexture(nil, "ARTWORK")
	fill:SetPoint("TOPLEFT", box, "TOPLEFT", 3, -3)
	fill:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -3, 3)
	local label = MakeFS(row, "GameFontHighlight")
	label:SetWordWrap(false)
	local hl = row:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.06)

	local plus = MakeMiniButton(row, "+")
	plus:SetPoint("RIGHT", row, "RIGHT", -4, 0)
	local minus = MakeMiniButton(row, "-")
	local value = CreateFrame("Button", nil, row)
	value:SetHeight(20)
	local valueBg = value:CreateTexture(nil, "BACKGROUND")
	valueBg:SetAllPoints()
	local valueText = value:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	valueText:SetPoint("LEFT", value, "LEFT", 6, 0)
	valueText:SetPoint("RIGHT", value, "RIGHT", -6, 0)
	valueText:SetWordWrap(false)
	local valueHl = value:CreateTexture(nil, "HIGHLIGHT")
	valueHl:SetAllPoints()
	valueHl:SetColorTexture(1, 1, 1, 0.12)
	value:SetScript("OnEnter", function()
		AllShowTip(row)
	end)
	value:SetScript("OnLeave", AllHideTip)
	value:SetScript("OnClick", function()
		if CtrlReset(row) then
			return
		end
		AllOpenChoices(row)
	end)

	-- Preview plan step 1 (3 Nov 2026): "show me" on rows whose effect MH can show (SettingsDefs `preview`). The
	-- game's own magnifier, tinted gold: an icon, not a glyph (no font of ours is proven to carry a play triangle),
	-- and this texture is proven on Rob's client (MF Nameplates draws it in its search box, his screenshot 3 Nov).
	local show = CreateFrame("Button", nil, row)
	show:SetSize(16, 16)
	local showIcon = show:CreateTexture(nil, "ARTWORK")
	showIcon:SetAllPoints()
	showIcon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
	showIcon:SetVertexColor(1, 0.82, 0.2)
	local showHl = show:CreateTexture(nil, "HIGHLIGHT")
	showHl:SetAllPoints()
	showHl:SetColorTexture(1, 1, 1, 0.25)
	show:SetScript("OnClick", function()
		local d = row._def
		if d and d.preview then
			pcall(d.preview)
		end
	end)
	show:SetScript("OnEnter", function(self)
		local d = row._def
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(ns:L("SET_PREVIEW_TITLE"), 1, 0.9, 0.6)
		GameTooltip:AddLine(ns:L(d and d.autoPreview and "SET_PREVIEW_TT_AUTO" or "SET_PREVIEW_TT"), 0.9, 0.9, 0.9, true)
		if d and d.previewCycle then
			GameTooltip:AddLine(ns:L("SET_PREVIEW_TT_CYCLE"), 0.55, 0.78, 1, true)
		end
		GameTooltip:Show()
	end)
	show:SetScript("OnLeave", AllHideTip)
	row._show = show

	row._box, row._fill, row._label = box, fill, label
	row._minus, row._plus, row._value, row._valueText, row._valueBg = minus, plus, value, valueText, valueBg
	minus:SetScript("OnClick", function()
		if CtrlReset(row) then
			return
		end
		AllStep(row, -1)
	end)
	plus:SetScript("OnClick", function()
		if CtrlReset(row) then
			return
		end
		AllStep(row, 1)
	end)
	row:SetScript("OnClick", function(self)
		if CtrlReset(self) then
			return
		end
		local d = self._def
		if d and d.kind == "toggle" then
			AllWrite(d, not AllValue(d))
		elseif d and d.kind == "dropdown" then
			AllOpenChoices(self)
		end
	end)
	row:SetScript("OnEnter", AllShowTip)
	row:SetScript("OnLeave", AllHideTip)
	return row
end

local function PaintAllRow(row, c)
	local d = row._def
	local v = AllValue(d)
	local isToggle = d.kind == "toggle"
	row._label:SetText(ns:L(d.name))
	row._label:SetTextColor(c.body[1], c.body[2], c.body[3])
	row._label:ClearAllPoints()
	-- A setting that depends on another sits a step in under it, and is dimmed (not hidden) while that one is off;
	-- the tooltip says which switch it waits for. It stays clickable: you may set it up before switching the
	-- parent on.
	local indent = d.parent and 16 or 0
	row:SetAlpha(ParentOff(d) and 0.45 or 1)
	row._box:ClearAllPoints()
	row._box:SetPoint("LEFT", row, "LEFT", 2 + indent, 0)
	-- The "show me" button sits just left of the control (at the far right for a switch); the label makes room.
	local hasShow = d.preview ~= nil
	local showW = hasShow and 24 or 0
	row._show:SetShown(hasShow)
	row._show:ClearAllPoints()
	row._show:SetPoint("RIGHT", row, "RIGHT", isToggle and -4 or -(ALL_CTRL_W + 12), 0)
	row._box:SetShown(isToggle)
	row._minus:SetShown(d.kind == "slider")
	row._plus:SetShown(d.kind == "slider")
	row._value:SetShown(not isToggle)
	if isToggle then
		row._box:SetBackdropBorderColor(c.muted[1], c.muted[2], c.muted[3], 1)
		row._fill:SetColorTexture(c.accent[1], c.accent[2], c.accent[3], 1)
		row._fill:SetShown(v)
		row._label:SetPoint("LEFT", row._box, "RIGHT", 10, 0)
		row._label:SetPoint("RIGHT", row, "RIGHT", -(4 + showW), 0)
		return
	end
	row._label:SetPoint("LEFT", row, "LEFT", 2 + indent, 0)
	row._label:SetPoint("RIGHT", row, "RIGHT", -(ALL_CTRL_W + 12 + showW), 0)
	row._value:ClearAllPoints()
	row._valueText:SetTextColor(c.header[1], c.header[2], c.header[3])
	if d.kind == "slider" then
		for _, b in ipairs({ row._minus, row._plus }) do
			b._bg:SetColorTexture(c.accent[1], c.accent[2], c.accent[3], 0.22)
			b._text:SetTextColor(c.body[1], c.body[2], c.body[3])
		end
		row._value:SetPoint("RIGHT", row._plus, "LEFT", -4, 0)
		row._value:SetWidth(ALL_CTRL_W - 2 * (ALL_BTN_W + 4))
		row._minus:ClearAllPoints()
		row._minus:SetPoint("RIGHT", row._value, "LEFT", -4, 0)
		row._value:EnableMouse(false)
		row._valueBg:SetColorTexture(0, 0, 0, 0)
		row._valueText:SetJustifyH("CENTER")
		row._valueText:SetText(d.fmt and d.fmt(v) or tostring(v))
	else
		row._value:SetPoint("RIGHT", row, "RIGHT", -4, 0)
		row._value:SetWidth(ALL_CTRL_W)
		row._value:EnableMouse(true)
		row._valueBg:SetColorTexture(c.accent[1], c.accent[2], c.accent[3], 0.22)
		row._valueText:SetJustifyH("LEFT")
		row._valueText:SetText(AllOptionLabel(d, v))
	end
end

LayoutAllSettingsPage = function()
	local page = allPage
	if not page or not page:IsShown() then
		return
	end
	local c = ScreenColors()
	page._title:SetText(ns:L("SET_ALL_TITLE"))
	page._title:SetTextColor(c.header[1], c.header[2], c.header[3])
	-- 15 Dec 2026: the fight promise as a second line (the list is anchored under the intro, so it moves down).
	page._intro:SetText(ns:L("SET_ALL_INTRO") .. "|n" .. ns:L(ns.IS_FOREVER and "FIGHT_PROMISE_F" or "FIGHT_PROMISE"))
	page._intro:SetTextColor(c.muted[1], c.muted[2], c.muted[3])
	page._footer:SetText(ns:L("SET_ALL_FOOTER"))
	page._footer:SetTextColor(c.muted[1], c.muted[2], c.muted[3])
	page._blizz._text:SetText(ns:L("SET_ALL_BLIZZARD"))
	page._blizz._text:SetTextColor(c.accent[1], c.accent[2], c.accent[3])
	page._blizz:SetWidth((page._blizz._text:GetStringWidth() or 80) + 8)

	local width = page._scroll:GetWidth()
	if not width or width < 50 then
		return
	end
	local y = 0
	for si, section in ipairs(page._sections) do
		local header = page._headers[si]
		header:ClearAllPoints()
		header:SetPoint("TOPLEFT", page._body, "TOPLEFT", 0, -y)
		header:SetText(ns:L(section.header))
		header:SetTextColor(c.header[1], c.header[2], c.header[3])
		local recBtn = page._recBtns and page._recBtns[si]
		if recBtn then
			recBtn._text:SetText(ns:L("SET_SEC_REC_BTN"))
			recBtn._text:SetTextColor(c.accent[1], c.accent[2], c.accent[3])
			recBtn:SetWidth((recBtn._text:GetStringWidth() or 80) + 4)
			recBtn:ClearAllPoints()
			recBtn:SetPoint("LEFT", header, "RIGHT", 14, 0)
			recBtn:Show()
		end
		y = y + 22
		for _, row in ipairs(section.rows) do
			row:ClearAllPoints()
			row:SetWidth(width)
			row:SetPoint("TOPLEFT", page._body, "TOPLEFT", 0, -y)
			row._mhY = y -- for ns.FocusSetting: where to scroll to
			PaintAllRow(row, c)
			row:Show()
			y = y + ALL_ROW_H
		end
		y = y + 12
	end
	page._body:SetSize(width, math.max(1, y))
	-- Same as the Screens page: no scroll bar while everything fits.
	local bar = page._scroll.ScrollBar
	if bar then
		local fits = y <= (page._scroll:GetHeight() or 0)
		bar:SetShown(not fits)
		if fits then
			page._scroll:SetVerticalScroll(0)
		end
	end
end

local function BuildAllSettingsPage(settingsPanel)
	local host = settingsPanel and settingsPanel:GetParent()
	if allPage or not host or not ns.panels or not ns.GetSettingsDefs then
		return
	end
	local page = CreateFrame("Frame", nil, host)
	page:SetAllPoints(settingsPanel)
	page:Hide()

	local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", page, "TOPLEFT", 14, -12)
	page._title = title

	-- The way to Blizzard's window, as a link beside the title (like "Show all" on Screens).
	local blizz = CreateFrame("Button", nil, page)
	blizz:SetHeight(20)
	blizz:SetPoint("LEFT", title, "RIGHT", 16, 0)
	local blizzText = blizz:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	blizzText:SetPoint("LEFT", blizz, "LEFT", 2, 0)
	blizz._text = blizzText
	blizz:SetScript("OnClick", function()
		if ns.OpenNativeSettings then
			ns.OpenNativeSettings()
		end
	end)
	blizz:SetScript("OnEnter", function(self)
		local h = ScreenColors().header
		self._text:SetTextColor(h[1], h[2], h[3])
	end)
	blizz:SetScript("OnLeave", function(self)
		local a = ScreenColors().accent
		self._text:SetTextColor(a[1], a[2], a[3])
	end)
	page._blizz = blizz

	local intro = MakeFS(page, "GameFontHighlightSmall")
	intro:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
	intro:SetPoint("RIGHT", page, "RIGHT", -20, 0)
	page._intro = intro

	-- 3 Nov 2026 (preview plan, loose item): one line under the list with the page's tricks, like the help line under
	-- MF Nameplates' preview. Ctrl+click used to be only in each tooltip.
	local footer = MakeFS(page, "GameFontDisableSmall")
	footer:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 14, 10)
	footer:SetPoint("RIGHT", page, "RIGHT", -20, 0)
	page._footer = footer

	local scroll = CreateFrame("ScrollFrame", nil, page, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", intro, "BOTTOMLEFT", 0, -14)
	scroll:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -30, 30)
	scroll.scrollBarHideable = true
	local body = CreateFrame("Frame", nil, scroll)
	body:SetSize(1, 1)
	scroll:SetScrollChild(body)
	page._scroll, page._body = scroll, body

	page._sections, page._headers, page._recBtns = {}, {}, {}
	for si, section in ipairs(ns.GetSettingsDefs()) do
		page._headers[si] = body:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		local rows = {}
		for _, d in ipairs(section.items) do
			local row = MakeAllRow(body)
			row._def = d
			rows[#rows + 1] = row
		end
		page._sections[si] = { header = section.header, rows = rows }
		-- 3 Nov 2026 (loose item, MF's "Reset part"): the whole block back to Recommended, after a yes. Only drawn
		-- where at least one setting in the block has a Recommended value.
		local count = 0
		for _, d in ipairs(section.items) do
			if d.rec ~= nil then
				count = count + 1
			end
		end
		if count > 0 then
			local btn = CreateFrame("Button", nil, body)
			btn:SetHeight(16)
			local t = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			t:SetPoint("LEFT", btn, "LEFT", 0, 0)
			btn._text = t
			btn:SetScript("OnClick", function()
				ns.AskSectionToRecommended(si)
			end)
			btn:SetScript("OnEnter", function(self)
				local h = ScreenColors().header
				self._text:SetTextColor(h[1], h[2], h[3])
			end)
			btn:SetScript("OnLeave", function(self)
				local a = ScreenColors().accent
				self._text:SetTextColor(a[1], a[2], a[3])
			end)
			page._recBtns[si] = btn
		end
	end

	allPage = page
	page:SetScript("OnShow", LayoutAllSettingsPage)
	scroll:SetScript("OnSizeChanged", function()
		if page:IsShown() then
			LayoutAllSettingsPage()
		end
	end)
	ns.panels.allsettings = page
end

--- Redraws the All settings page, after a change made anywhere or a language switch.
function ns.RefreshAllSettingsPanel()
	if LayoutAllSettingsPage then
		LayoutAllSettingsPage()
	end
end

--- One block of All settings back to its Recommended values, after a yes (it can change several switches at once).
--- Writes each setting through its own setter like a click would, but without the "show it when switched on"
--- previews: five of them at once would only be noise.
local function SectionToRecommended(si)
	local section = allPage and allPage._sections and allPage._sections[si]
	if not section then
		return
	end
	for _, row in ipairs(section.rows) do
		local d = row._def
		-- K2 (12 dec 2026): accessibility (spoken alerts, the big debuff alert) is never switched by a Recommended button.
		if d and d.rec ~= nil and not (ns.KeptOnRecommended and ns.KeptOnRecommended(d.var, true)) then
			pcall(d.set, d.rec)
			if ns.SyncNativeSetting then
				ns.SyncNativeSetting(d.var, d.rec)
			end
		end
	end
	LayoutAllSettingsPage()
end

--------------------------------------------------------------------------------
-- K3 (12 dec 2026, Rob: "Ja, met twee keuzes (Aanbevolen)"): one reset button at the bottom of the settings, Midnight
-- and Forever. It asks first. Choice 1 = only the settings; choice 2 = also my data (a fresh start, then /reload).
--------------------------------------------------------------------------------

--- Choice 1: every setting in the shared list back to its start value (Recommended, else the list's own default).
--- Kept: the language (a reset should not suddenly speak another language) and accessibility (K2: a player who
--- needs spoken alerts could not switch them back on without them). Every hidden screen comes back.
--- @return number how many settings changed
function ns.ResetMHSettingsOnly()
	local changed = 0
	for _, section in ipairs(ns.GetSettingsDefs and ns.GetSettingsDefs() or {}) do
		for _, d in ipairs(section.items or {}) do
			local value = d.rec
			if value == nil then
				value = d.default
			end
			local kept = d.var == "mh_locale" or (ns.KeptOnRecommended and ns.KeptOnRecommended(d.var, true))
			if value ~= nil and not kept and d.set then
				local okG, cur = pcall(d.get)
				if pcall(d.set, value) then
					if ns.SyncNativeSetting then
						ns.SyncNativeSetting(d.var, value)
					end
					if not (okG and cur == value) then
						changed = changed + 1
					end
				end
			end
		end
	end
	for _, s in ipairs(ns.GetHideableScreens and ns.GetHideableScreens() or {}) do
		if ns.IsScreenHidden and ns.IsScreenHidden(s.id) and ns.SetScreenHidden then
			ns.SetScreenHidden(s.id, false)
			if ns.SyncNativeScreenSetting then
				ns.SyncNativeScreenSetting(s.id, true)
			end
			changed = changed + 1
		end
	end
	return changed
end

--- What a fresh start KEEPS (choice 2): every way back of something MH changed in the game itself — Edit Mode
--- back-ups and the key block's undo (EditModeBackup.lua, KeyBlock.lua), the keybind snapshots (ApplyLayout.lua) — and
--- the language. Wiping those would leave a player with changed bars and no way to put them back.
local FRESH_START_KEEP_PREFIX = { "editMode", "keyBlock", "locale" }
local FRESH_START_KEEP_PATTERN = { "Snapshot", "Undo" }

function ns.FreshStartKeeps(key)
	if type(key) ~= "string" then
		return false
	end
	for _, p in ipairs(FRESH_START_KEEP_PREFIX) do
		if key:sub(1, #p) == p then
			return true
		end
	end
	for _, p in ipairs(FRESH_START_KEEP_PATTERN) do
		if key:find(p, 1, true) then
			return true
		end
	end
	return false
end

--- Choice 2: empty MidnightHelperDB except what FreshStartKeeps names, then /reload (MH starts as on a new install).
--- @return number how many entries were removed
function ns.ResetMHEverything()
	local db = MidnightHelperDB
	if type(db) ~= "table" then
		return 0
	end
	-- Accessibility survives a fresh start too (K2): read it before, write it back after.
	local speak = ns.IsCombatSafetySpeakEnabled and ns.IsCombatSafetySpeakEnabled()
	local alert = ns.AccessibleAlertsEnabled and ns.AccessibleAlertsEnabled()
	local removed = 0
	for k in pairs(db) do
		if not ns.FreshStartKeeps(k) then
			db[k] = nil
			removed = removed + 1
		end
	end
	if speak then
		db.ui = { combatSafetySpeak = true }
	end
	if alert and ns.SetAccessibleAlertsEnabled then
		pcall(ns.SetAccessibleAlertsEnabled, true)
	end
	return removed
end

function ns.AskResetMH()
	if not (StaticPopupDialogs and StaticPopup_Show) then
		return
	end
	StaticPopupDialogs["MH_RESET_SURE_ALL"] = {
		text = ns:L("SET_RESET_ALL_SURE"),
		button1 = YES,
		button2 = NO,
		OnAccept = function()
			ns.ResetMHEverything()
			if ReloadUI then
				ReloadUI()
			end
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		showAlert = true,
		preferredIndex = 3,
	}
	StaticPopupDialogs["MH_RESET_CHOOSE"] = {
		-- Forever (Sparring 12-12, after K3): the Quiet helpers switches each keep their state in their own module, with no
		-- written-down start value, so "Only settings" cannot put them back reliably. The popup says so.
		text = ns:L("SET_RESET_ASK") .. (ns.IS_FOREVER and ("\n\n" .. ns:L("SET_RESET_ASK_QUIET_NOTE")) or ""),
		button1 = ns:L("SET_RESET_SETTINGS"),
		button2 = CANCEL,
		button3 = ns:L("SET_RESET_ALL"),
		OnAccept = function()
			local n = ns.ResetMHSettingsOnly()
			if ns.RefreshAllSettingsPanel then
				pcall(ns.RefreshAllSettingsPanel)
			end
			print(("|cffffcc00%s|r %s"):format(ns:L("PRINT_PREFIX"), ns:L("SET_RESET_SETTINGS_DONE_FMT"):format(n)))
		end,
		OnAlt = function()
			-- A second question: this one cannot be undone.
			C_Timer.After(0, function()
				StaticPopup_Show("MH_RESET_SURE_ALL")
			end)
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
	StaticPopup_Show("MH_RESET_CHOOSE")
end

function ns.AskSectionToRecommended(si)
	local section = allPage and allPage._sections and allPage._sections[si]
	if not (section and StaticPopupDialogs and StaticPopup_Show) then
		return
	end
	local count = 0
	for _, row in ipairs(section.rows) do
		if row._def and row._def.rec ~= nil and not (ns.KeptOnRecommended and ns.KeptOnRecommended(row._def.var, true)) then
			count = count + 1
		end
	end
	StaticPopupDialogs["MH_SET_SECTION_REC"] = {
		text = ns:L("SET_SEC_REC_CONFIRM_FMT"):format(ns:L(section.header), count),
		button1 = YES,
		button2 = NO,
		OnAccept = function()
			SectionToRecommended(si)
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
	StaticPopup_Show("MH_SET_SECTION_REC")
end

--- A soft pulse over one row, so the eye finds it after a jump. Built once per row, on first use.
local function PulseRow(row)
	local glow = row._mhPulse
	if not glow then
		glow = row:CreateTexture(nil, "BACKGROUND")
		glow:SetAllPoints()
		local a = ScreenColors().accent
		glow:SetColorTexture(a[1], a[2], a[3], 0.35)
		glow:SetAlpha(0)
		local anim = glow:CreateAnimationGroup()
		-- Six slow beats, then fade out: about 6 s. Rob, 3 Nov 2026, after testing three beats (3 s): "mag iets
		-- langer duren, 2 keer zo lang bijvoorbeeld".
		for i = 0, 5 do
			local up = anim:CreateAnimation("Alpha")
			up:SetFromAlpha(0.15)
			up:SetToAlpha(1)
			up:SetDuration(0.4)
			up:SetOrder(i * 2 + 1)
			local down = anim:CreateAnimation("Alpha")
			down:SetFromAlpha(1)
			down:SetToAlpha(0.15)
			down:SetDuration(0.4)
			down:SetOrder(i * 2 + 2)
		end
		local out = anim:CreateAnimation("Alpha")
		out:SetFromAlpha(0.15)
		out:SetToAlpha(0)
		out:SetDuration(1.2)
		out:SetOrder(13)
		anim:SetScript("OnFinished", function()
			glow:SetAlpha(0)
		end)
		glow._anim = anim
		row._mhPulse = glow
	end
	glow._anim:Stop()
	glow:SetAlpha(0.15)
	glow._anim:Play()
end

--- 3 Nov 2026 (search plan, step 1): the search bar finds single settings, and a click lands ON the setting
--- instead of on the top of a long page. Opens All settings, scrolls the row into the upper part of the view
--- and pulses it. Returns false when the page or the setting is not there (the caller then still has the page).
function ns.FocusSetting(var)
	if ns.ShowMainUI and ns.SelectTab then
		ns:ShowMainUI()
		ns.SelectTab("allsettings")
	end
	local function find()
		for _, section in ipairs((allPage and allPage._sections) or {}) do
			for _, row in ipairs(section.rows) do
				if row._def and row._def.var == var then
					return row
				end
			end
		end
	end
	if not find() then
		return false
	end
	-- One frame later: the page has just been shown, and its scroll width (and so the layout) settles then.
	C_Timer.After(0, function()
		if not (allPage and allPage:IsShown()) then
			return
		end
		LayoutAllSettingsPage()
		local row = find()
		if not (row and row._mhY) then
			return
		end
		local scroll = allPage._scroll
		local want = math.max(0, row._mhY - (scroll:GetHeight() or 0) * 0.25)
		-- The range can still read 0 in the frame the body was resized; then trust our own number.
		local range = (scroll.GetVerticalScrollRange and scroll:GetVerticalScrollRange()) or 0
		if range > 0 then
			want = math.min(range, want)
		end
		scroll:SetVerticalScroll(want)
		PulseRow(row)
	end)
	return true
end

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		ns.RefreshAllSettingsPanel()
	end
end

--------------------------------------------------------------------------------
-- Build (launcher)
--------------------------------------------------------------------------------

--- The launcher scrolls. Rob, 13 Sep 2026: with the window made smaller, the buttons stuck
--- out below MH. The sheet (scroll child) is as tall as its lowest widget; the bar only shows
--- when that does not fit, as on the room cards.
local function SizeSettingsSheet()
	local scroll, sheet, last = ui and ui.scroll, ui and ui.sheet, ui and ui.last
	if not (scroll and sheet and last) then
		return
	end
	local w = scroll:GetWidth()
	if w and w > 1 then
		sheet:SetWidth(w)
	end
	local top, bottom = sheet:GetTop(), last:GetBottom()
	if not (top and bottom) then
		return
	end
	local h = math.max(1, math.ceil(top - bottom + 16))
	sheet:SetHeight(h)
	local bar = scroll.ScrollBar
	if bar then
		local fits = h <= (scroll:GetHeight() or 0)
		bar:SetShown(not fits)
		if fits then
			scroll:SetVerticalScroll(0)
		end
	end
end

function ns.BuildSettingsPanel(panel)
	if not panel or panel._mhSettingsBuilt then
		return
	end
	panel._mhSettingsBuilt = true
	if panel._body then
		panel._body:Hide()
	end

	ui = { panel = panel, texts = {} }

	-- Everything below is built on `sheet`, a scroll child; the panel's own title (from
	-- CreateModulePanel, 12 px from the top) stays put above it.
	local scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -44)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 8)
	scroll.scrollBarHideable = true
	local sheet = CreateFrame("Frame", nil, scroll)
	sheet:SetSize(1, 1)
	scroll:SetScrollChild(sheet)
	scroll:SetScript("OnSizeChanged", SizeSettingsSheet)
	ui.scroll, ui.sheet = scroll, sheet

	-- Onthoud label-key per widget zodat een taalwissel alles herlabelt.
	local function track(obj, key, isFS)
		ui.texts[#ui.texts + 1] = { obj = obj, key = key, isFS = isFS }
	end

	-- 12 dec 2026 (checkup M6 + M9): a button grows with its text (never below w, at most BTN_MAX_W), shows its full
	-- text (+ an optional explanation) as a tooltip, can say "Done" for two seconds after a click (opts.done), and an
	-- error inside onClick goes to MH's own error log instead of vanishing in the pcall.
	local BTN_MAX_W = 360
	local function MakeBtn(w, labelKey, onClick, opts)
		local b = CreateFrame("Button", nil, sheet, "UIPanelButtonTemplate")
		b:SetSize(w, BTN_H)
		b:SetText(ns:L(labelKey))
		b._mhMinW, b._mhKey = w, labelKey
		ns.FitButtonToText(b, w, BTN_MAX_W)
		b:SetScript("OnClick", function(self)
			local ok, err = pcall(onClick, self)
			if not ok then
				if ns.ErrorLogRecord then
					ns.ErrorLogRecord(err, debugstack and debugstack() or nil)
				end
				return
			end
			if opts and opts.done and err ~= false then
				self:SetText(ns:L("SET_BTN_DONE"))
				self._mhDoneUntil = GetTime() + 2
				C_Timer.After(2, function()
					if self._mhDoneUntil and GetTime() >= self._mhDoneUntil - 0.05 then
						self._mhDoneUntil = nil
						self:SetText(ns:L(self._mhKey))
					end
				end)
			end
		end)
		b:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(ns:L(self._mhKey), 1, 1, 1, 1, true)
			if opts and opts.tip then
				GameTooltip:AddLine(ns:L(opts.tip), nil, nil, nil, true)
			end
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", GameTooltip_Hide)
		track(b, labelKey, false)
		return b
	end

	--- A yes/no popup before a button acts (checkup M1/M6). text = the full question.
	local function Confirm(id, text, onYes)
		if not (StaticPopupDialogs and StaticPopup_Show) then
			onYes()
			return
		end
		StaticPopupDialogs[id] = {
			text = text,
			button1 = YES,
			button2 = NO,
			OnAccept = function()
				pcall(onYes)
			end,
			timeout = 0,
			whileDead = true,
			hideOnEscape = true,
			preferredIndex = 3,
		}
		StaticPopup_Show(id)
	end

	local function MakeHeader(labelKey, anchorTo, gapY)
		local fs = MakeFS(sheet, "GameFontNormal", COLOR_HEADER)
		fs:SetPoint("TOPLEFT", anchorTo, "BOTTOMLEFT", 0, gapY or -16)
		fs:SetText(ns:L(labelKey))
		track(fs, labelKey, true)
		return fs
	end

	-- Eyecatcher-strip: roterend model links, tagline + versie rechts.
	local eye = CreateFrame("Frame", nil, sheet)
	eye:SetHeight(EYE_H)
	eye:SetPoint("TOPLEFT", sheet, "TOPLEFT", 12, -12)
	eye:SetPoint("RIGHT", sheet, "RIGHT", -16, 0)
	if eye.SetClipsChildren then
		eye:SetClipsChildren(true)
	end
	local eyeModel = CreateFrame("PlayerModel", nil, eye)
	eyeModel:SetPoint("TOPLEFT", eye, "TOPLEFT", 0, -2)
	eyeModel:SetPoint("BOTTOMLEFT", eye, "BOTTOMLEFT", 0, 2)
	eyeModel:SetWidth(110)
	eyeModel:EnableMouse(false)
	ui.eyeModel = eyeModel
	local facing = 0.4
	eye:SetScript("OnUpdate", function(_, elapsed)
		if eyeModel:IsShown() then
			facing = facing + elapsed * 0.35
			pcall(eyeModel.SetFacing, eyeModel, facing)
		end
	end)
	local eyeTag = MakeFS(eye, "GameFontNormal", COLOR_HEADER)
	eyeTag:SetPoint("TOPLEFT", eye, "TOPLEFT", 122, -18)
	eyeTag:SetPoint("RIGHT", eye, "RIGHT", -8, 0)
	ui.eyeTag = eyeTag
	local eyeVer = MakeFS(eye, "GameFontHighlightSmall", COLOR_DIM)
	eyeVer:SetPoint("TOPLEFT", eyeTag, "BOTTOMLEFT", 0, -6)
	eyeVer:SetPoint("RIGHT", eye, "RIGHT", -8, 0)
	ui.eyeVer = eyeVer
	local accent = eye:CreateTexture(nil, "ARTWORK")
	accent:SetHeight(2)
	accent:SetPoint("BOTTOMLEFT", eye, "BOTTOMLEFT", 0, 0)
	accent:SetPoint("BOTTOMRIGHT", eye, "BOTTOMRIGHT", 0, 0)
	accent:SetColorTexture(1, 0.82, 0.2, 0.9)

	-- Uitleg.
	local body = MakeFS(sheet, "GameFontHighlight", COLOR_SOFT)
	body:SetPoint("TOPLEFT", eye, "BOTTOMLEFT", 2, -18)
	body:SetPoint("RIGHT", sheet, "RIGHT", -20, 0)
	body:SetText(ns:L("SET_LAUNCH_BODY"))
	track(body, "SET_LAUNCH_BODY", true)

	-- Primaire knoppen (nummer 3, 14 sep): alle instellingen hier in MH, de schermen, Blizzards
	-- venster met dezelfde instellingen, en de aanbevolen stand.
	local openBtn = MakeBtn(260, "SET_LAUNCH_OPEN", function()
		if ns.SelectTab then
			ns.SelectTab("allsettings")
		end
	end)
	openBtn:SetHeight(30)
	openBtn:SetPoint("TOPLEFT", body, "BOTTOMLEFT", 0, -16)

	-- 4.0: the show/hide list inside MH (the Screens page above), right under the big button.
	local screensBtn = MakeBtn(260, "SET_LAUNCH_SCREENS", function()
		if ns.SelectTab then
			ns.SelectTab("screens")
		end
	end)
	screensBtn:SetPoint("TOPLEFT", openBtn, "BOTTOMLEFT", 0, -8)

	-- The game's own Settings window still has every setting, with a search box.
	local blizzBtn = MakeBtn(260, "SET_ALL_BLIZZARD", function()
		if not (ns.OpenNativeSettings and ns.OpenNativeSettings()) then
			-- In combat OpenNativeSettings already printed a "can't open in combat" note
			-- (opening is a protected action); don't also print the API-fallback hint.
			if not (InCombatLockdown and InCombatLockdown()) then
				DEFAULT_CHAT_FRAME:AddMessage(
					("|cffffcc00%s|r %s"):format(ns:L("PRINT_PREFIX"), ns:L("SET_LAUNCH_HINT"))
				)
			end
		end
	end)
	blizzBtn:SetPoint("TOPLEFT", screensBtn, "BOTTOMLEFT", 0, -8)

	-- 12 dec 2026 (checkup M1): asks first, like the section button, and says afterwards how many settings changed.
	local recResult = MakeFS(sheet, "GameFontHighlightSmall", COLOR_DIM)
	local recBtn = MakeBtn(260, "SET_BTN_RECOMMENDED", function()
		if not ns.ApplyRecommendedSettings then
			return false
		end
		local total = ns.CountRecommendedSettings and ns.CountRecommendedSettings() or 0
		Confirm("MH_SET_ALL_REC", ns:L("SET_ALL_REC_CONFIRM_FMT"):format(total), function()
			local _, changed = ns.ApplyRecommendedSettings()
			if ns.RefreshAllSettingsPanel then
				ns.RefreshAllSettingsPanel()
			end
			recResult:SetText(ns:L("SET_ALL_REC_DONE_FMT"):format(changed or 0))
		end)
		return false
	end, { tip = "SET_RECOMMENDED_TT" })
	recBtn:SetPoint("TOPLEFT", blizzBtn, "BOTTOMLEFT", 0, -8)
	recResult:SetPoint("LEFT", recBtn, "RIGHT", 10, 0)
	recResult:SetPoint("RIGHT", sheet, "RIGHT", -20, 0)
	recResult:SetJustifyH("LEFT")

	local hint = MakeFS(sheet, "GameFontHighlightSmall", COLOR_DIM)
	hint:SetPoint("TOPLEFT", recBtn, "BOTTOMLEFT", 2, -12)
	hint:SetPoint("RIGHT", sheet, "RIGHT", -20, 0)
	hint:SetText(ns:L("SET_LAUNCH_HINT"))
	track(hint, "SET_LAUNCH_HINT", true)

	-- Voorbeeld & plaatsen.
	local placeH = MakeHeader("SET_LAUNCH_PLACE", hint, -16)
	local csBtn = MakeBtn(200, "SET_LAUNCH_CS", function()
		if ns.TestCombatSafety then ns.TestCombatSafety() end
	end)
	csBtn:SetPoint("TOPLEFT", placeH, "BOTTOMLEFT", 0, -6)
	local toastBtn = MakeBtn(150, "SET_LAUNCH_TOAST", function()
		if ns.QueueMidnightToast then
			ns.QueueMidnightToast({
				id = "settings-preview",
				title = ns:L("SET_TOAST_POS_TITLE"),
				body = ns:L("SET_TOAST_POS_DESC"),
				displaySec = 12,
			})
		end
	end)
	toastBtn:SetPoint("LEFT", csBtn, "RIGHT", 8, 0)

	-- Snelle acties.
	local actH = MakeHeader("SET_LAUNCH_ACTIONS", csBtn, -16)
	local testRareBtn = MakeBtn(170, "SET_LAUNCH_TEST_RARE", function()
		if ns.TestRareAlert then ns.TestRareAlert() end
	end)
	testRareBtn:SetPoint("TOPLEFT", actH, "BOTTOMLEFT", 0, -6)
	local bossBtn = MakeBtn(170, "SET_LAUNCH_BOSSWIN", function()
		if ns.ToggleDungeonBossWindow then ns.ToggleDungeonBossWindow() end
	end)
	bossBtn:SetPoint("LEFT", testRareBtn, "RIGHT", 8, 0)
	local testShardBtn = MakeBtn(170, "SET_LAUNCH_TEST_SHARD", function()
		if ns.TestShardCapAlert then ns.TestShardCapAlert() end
	end)
	testShardBtn:SetPoint("TOPLEFT", testRareBtn, "BOTTOMLEFT", 0, -6)
	local boardBtn = MakeBtn(170, "SET_LAUNCH_BOARD", function()
		if ns.ShowConsumableBoard then ns.ShowConsumableBoard() end
	end)
	boardBtn:SetPoint("LEFT", testShardBtn, "RIGHT", 8, 0)
	-- Command audit, 6 Oct 2026: report a problem and "what's new" were slash-only.
	local reportBtn = MakeBtn(170, "SET_LAUNCH_REPORT", function()
		if ns.ShowSupportReport then ns.ShowSupportReport() end
	end)
	reportBtn:SetPoint("TOPLEFT", testShardBtn, "BOTTOMLEFT", 0, -6)
	local changelogBtn = MakeBtn(170, "SET_LAUNCH_CHANGELOG", function()
		if ns.ShowChangelogWindow then ns:ShowChangelogWindow(true) end
	end)
	changelogBtn:SetPoint("LEFT", reportBtn, "RIGHT", 8, 0)

	-- Geavanceerd (reset-knoppen).
	local advH = MakeHeader("SET_CAT_ADVANCED", reportBtn, -16)
	-- 12 dec 2026 (checkup M6): these say "Done" for two seconds; forgetting the rare models asks first.
	local DONE = { done = true }
	local forgetBtn
	forgetBtn = MakeBtn(170, "SET_LAUNCH_FORGET", function()
		Confirm("MH_SET_FORGET_RARES", ns:L("SET_FORGET_CONFIRM"), function()
			if ns.db then ns.db.rareNpcIds = {} end
			forgetBtn:SetText(ns:L("SET_BTN_DONE"))
			C_Timer.After(2, function()
				forgetBtn:SetText(ns:L("SET_LAUNCH_FORGET"))
			end)
		end)
		return false
	end)
	forgetBtn:SetPoint("TOPLEFT", advH, "BOTTOMLEFT", 0, -6)
	local resetBossBtn = MakeBtn(170, "SET_LAUNCH_RESETBOSS", function()
		if ns.ResetBossWindowLayout then ns.ResetBossWindowLayout() end
	end, DONE)
	resetBossBtn:SetPoint("LEFT", forgetBtn, "RIGHT", 8, 0)
	local toastResetBtn = MakeBtn(170, "SET_LAUNCH_TOAST_RESET", function()
		local uiDb = ns.db and ns.db.ui
		if uiDb and type(uiDb.toast) == "table" then
			uiDb.toast.pos = nil
		end
	end, DONE)
	toastResetBtn:SetPoint("TOPLEFT", forgetBtn, "BOTTOMLEFT", 0, -6)
	-- `/mh panelreset` (command audit, 6 Oct 2026): side panels back beside their window.
	local panelResetBtn = MakeBtn(170, "SET_LAUNCH_PANELRESET", function()
		if ns.ResetSidePanels then
			ns.ResetSidePanels()
		elseif ns.db then
			ns.db.sidePanelOffsets = nil
		end
		print(("|cffffcc00%s|r %s"):format(ns:L("PRINT_PREFIX"), ns:L("SIDEPANEL_RESET_DONE")))
	end, DONE)
	panelResetBtn:SetPoint("LEFT", toastResetBtn, "RIGHT", 8, 0)
	-- 🧩 WoW Forever (5 Nov 2026, Rob: "Ja, opruimen"): rares, the boss window, shard caps and the consumable board are
	-- Midnight parts that the Forever TOC does not load. Their buttons go, and the rows below close up.
	if ns.IS_FOREVER then
		for _, b in ipairs({ testRareBtn, bossBtn, testShardBtn, boardBtn, forgetBtn, resetBossBtn }) do
			b:Hide()
		end
		reportBtn:ClearAllPoints()
		reportBtn:SetPoint("TOPLEFT", actH, "BOTTOMLEFT", 0, -6)
		toastResetBtn:ClearAllPoints()
		toastResetBtn:SetPoint("TOPLEFT", advH, "BOTTOMLEFT", 0, -6)
	end
	ui.last = toastResetBtn -- the lowest widget, for the scroll height (nudges and the reset button move it down)

	-- Notifications & tips (Spec 15): permanent, findable home for nudges.
	if ns.GetSettingsNudges then
		local sNudges = ns.GetSettingsNudges()
		if #sNudges > 0 then
			local nudgeH = MakeHeader("SET_CAT_NUDGES", toastResetBtn, -16)
			local prev = nudgeH
			for _, def in ipairs(sNudges) do
				local b = MakeBtn(220, def.settingsLabel or def.actionLabel, function()
					if def.action then def.action() end
				end)
				b:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -6)
				prev = b
			end
			local resetNudgeBtn = MakeBtn(240, "SET_NUDGE_RESET", function()
				if ns.ResetNudges then ns.ResetNudges() end
			end, DONE)
			resetNudgeBtn:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -10)
			ui.last = resetNudgeBtn
		end
	end

	-- K3 (12 dec 2026, Rob: "Ja, met twee keuzes (Aanbevolen)"): reset, at the very bottom, Midnight and Forever.
	-- Asks first with two choices (ns.AskResetMH); "also my data" asks a second time.
	local resetH = MakeHeader("SET_RESET_HEAD", ui.last, -20)
	local resetAllBtn = MakeBtn(260, "SET_RESET_BTN", function()
		ns.AskResetMH()
		return false
	end, { tip = "SET_RESET_TT" })
	resetAllBtn:SetPoint("TOPLEFT", resetH, "BOTTOMLEFT", 0, -6)
	ui.last = resetAllBtn

	panel:SetScript("OnShow", function()
		ApplyEyecatcherModel()
		ns.RefreshSettingsPanel()
		SizeSettingsSheet()
		-- Once more after the text has wrapped to the new width.
		if C_Timer and C_Timer.After then
			C_Timer.After(0, SizeSettingsSheet)
		end
	end)

	BuildScreensPage(panel)
	BuildAllSettingsPage(panel)
end

--------------------------------------------------------------------------------
-- Refresh
--------------------------------------------------------------------------------

function ns.RefreshSettingsPanel()
	if not ui or not ui.panel or not ui.panel:IsVisible() then
		return
	end
	ui.eyeTag:SetText(ns:L("SET_EYE_TAGLINE"))
	local ver = "?"
	if C_AddOns and C_AddOns.GetAddOnMetadata then
		ver = C_AddOns.GetAddOnMetadata("MidnightHelper", "Version") or "?"
	elseif GetAddOnMetadata then
		ver = GetAddOnMetadata("MidnightHelper", "Version") or "?"
	end
	ui.eyeVer:SetText(ns:L("SET_ADV_VERSION_FMT"):format(ver))
	for _, t in ipairs(ui.texts) do
		if t.obj then
			t.obj:SetText(ns:L(t.key))
			-- 12 dec 2026 (checkup M9): a button grows with its text in the new language too.
			if not t.isFS and t.obj._mhMinW then
				ns.FitButtonToText(t.obj, t.obj._mhMinW, 360)
			end
		end
	end
end
