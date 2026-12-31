local _, ns = ...

--[[
	SettingsWindow.lua — every Midnight Helper setting in its own window (both games).
	Rob, 23 Dec 2026, on two example pictures (via Sparring 21-12): "B en met verbeteringen". B = the groups on the left
	with an icon, cards in two columns with real slide switches, the explanation in a bar at the bottom, a small arrow
	back to the recommended value, and "Back to Midnight Helper". The three improvements: ONE search box; "Set everything
	to recommended" always asks first; in Forever the very small groups are shown together.

	It replaces the "All settings" page inside the main window (SettingsPage.lua, 14 Sep - 23 Dec 2026). A window of its
	own, because Forever does not show the main window at all, and there was only Blizzard's panel there. It is a page of
	WindowStack.lua, so the main window (Midnight) or the overview (Forever) makes room for it and comes back after it.

	The settings themselves come from ns.GetSettingsDefs() (SettingsDefs.lua), like Blizzard's panel and the search. This
	file only decides where a setting is SHOWN: CARDS below. A setting nobody put on a card lands on the group's last card
	by itself, so a new one can never go missing.
	The idea of cards with slide switches comes from looking at DaylightUI; code, pictures and layout here are our own.

	23 Dec 2026, Rob on "What Midnight Helper does quietly for you" (the gear in the Forever overview): "had ik toch ook
	verwacht dat ... het ook in diezelfde sfeer was". That page is drawn with the same rows, cards, rail buttons and bar,
	through ns.SettingsKit (at the end of this file). Each place has its own VIEW, see NewView.
]]

local MEDIA = "Interface\\AddOns\\MidnightHelper\\Media\\Settings\\"
local ICONS = "Interface\\AddOns\\MidnightHelper\\Media\\Icons\\%s_64.png"
local SOLID = "Interface\\Buttons\\WHITE8X8"
local WIN_NAME = "MidnightHelperSettingsWindow"
local WIN_W, WIN_H, WIN_MIN_H = 996, 820, 560
local TITLE_H, RAIL_W, PAD = 38, 200, 16
local GROUP_H, ROW_MIN, CARD_PAD, CARD_HEAD, GAP = 42, 33, 13, 36, 12
local INFO_H = 86
local SWITCH_W, SLIDER_W, NUMBER_W, CHOICE_W, SMALL_W = 34, 88, 46, 132, 16

--------------------------------------------------------------------------------
-- Which card a setting is on. Keyed by the section's header in SettingsDefs.lua.
--------------------------------------------------------------------------------
local GROUP_ICON = {
	SETTINGS_LANGUAGE_LABEL = "world", SET_SEC_COMBAT = "raids", SET_SEC_GEAR = "enchants", SET_CAT_ALERTS = "events",
	SET_SEC_DUNGEON = "dungeons", SET_SEC_SCREEN = "toolbox", SET_SEC_ARROW = "smc_flight", SET_SEC_WINDOW = "settings",
	SET_CAT_VAULT = "smc_weekly", SET_CAT_ADVANCED = "addons", SETWIN_GENERAL = "home",
}
local CARDS = {
	SET_SEC_COMBAT = {
		{ "SETWIN_C_CASTS", "raids", "mh_combatSafety", "mh_csSpeak", "mh_csBars", "mh_csImportant" },
		{ "SETWIN_C_KICKS", "academy", "mh_actionPrompt", "mh_actionPromptSound", "mh_dispelAlert" },
		{ "SETWIN_C_DEATH", "delvelog", "mh_deathAutoOpen", "mh_deathCardSec" },
		{ "SETWIN_C_OTHER", "events", "mh_partyTargets", "mh_missingBuff", "mh_keyPresses" },
	},
	SET_CAT_ALERTS = {
		{ "TAB_RARES", "rares", "mh_rareAlert", "mh_rareSound", "mh_rareOnlyRoute" },
		{ "SETWIN_C_POPUPS", "events", "mh_toasts", "mh_toastBounty", "mh_delvePopupAuto", "mh_accessAlert" },
		{ "SETWIN_C_AFTERRUN", "delvelog", "mh_runScorecard", "mh_scorecardDetail", "mh_delveRecordNotice" },
		{ "SETWIN_C_REMIND", "guide", "mh_shardCap", "mh_apConsumables", "mh_openablesSound", "mh_growthTips", "mh_growthPopup" },
	},
	SET_SEC_DUNGEON = {
		{ "SETWIN_C_BOSSES", "raids", "mh_bossAuto", "mh_bossAutoRitual", "mh_bossAutoRaid", "mh_liveTips", "mh_bossShortTips",
			"mh_bossDiffFilter", "mh_bossSpotlight", "mh_bossModel", "mh_bossScale" },
		{ "SETWIN_C_DELVES", "delves", "mh_delveCoachAuto", "mh_codexAdvice", "mh_delveBossCard", "mh_delveRoomBossAuto",
			"mh_labHexmaskHint", "mh_labSplits" },
		{ "SETWIN_C_GROUPCHECK", "consumables", "mh_consReady", "mh_durabilityWarn", "mh_durabilityLimit", "mh_rezLust",
			"mh_rezLustKeyRaid" },
		{ "SETWIN_C_TANK", "tier", "mh_pullSummary", "mh_pullSummaryBoss", "mh_pullSummaryPopup" },
		{ "SETWIN_C_OTHER", "events", "mh_gameNews", "mh_combatLogLamp" },
	},
	SET_SEC_SCREEN = {
		{ "SETWIN_C_BUTTONS", "toolbox", "mh_moveMode", "mh_openables", "mh_fastMark", "mh_sidePanels", "mh_keyBlockNewMode",
			"mh_quickBar", "mh_foreverAskBarLayout" },
		{ "SETWIN_C_INFOBAR", "home", "mh_infoBar", "mh_infoBarLevel", "mh_infoBarQuests",
			"mh_infoBarRested", "mh_infoBarGear", "mh_infoBarBags", "mh_infoBarGold",
			"mh_infoBarCoords", "mh_infoBarFps", "mh_infoBarPing", "mh_infoBarFight", "mh_infoBarSize" },
		{ "SETWIN_C_FOREVER", "guide", "mh_foreverDoNowMode", "mh_foreverDoNowKeepCombat", "mh_foreverDoNowShort", "mh_foreverBrokerText",
			"mh_foreverPartyPanel", "mh_foreverPartyPanelSolo", "mh_foreverWear", "mh_foreverQuestieDb", "mh_foreverToolNeedTip", "mh_foreverRankGlow",
			"mh_foreverAskDirection" },
		{ "SETWIN_C_FUN", "events", "mh_dailyTip", "mh_levelUpFireworks", "mh_winterLook", "mh_newYearCountdown", "mh_thanksBuff" },
		{ "SETWIN_C_GAMEVIEW", "world", "mh_damageNumbers", "mh_cameraFar" },
	},
	SET_SEC_ARROW = {
		{ "SETWIN_C_LOOK", "toolbox", "mh_arrowSize", "mh_arrowMeters" },
		{ "SETWIN_C_ROUTES", "smc_flight", "mh_zoneGateBlock", "mh_arrowYield", "mh_arrowYieldFGuide", "mh_routeNoFlightMasters",
			"mh_flightTimer" },
	},
	SET_SEC_WINDOW = {
		{ "SETWIN_C_LOOK", "settings", "mh_compact", "mh_classicLook", "mh_fontScale", "mh_windowScale" },
		{ "SETWIN_C_WINDOWS", "home", "mh_openLogin", "mh_homeSolo", "mh_windowsSeveral", "mh_windowsPerChar" },
		{ ns.IS_FOREVER and "SETWIN_C_MINIMAP" or "SETWIN_C_MINIMAPAH", "toolbox", "mh_minimapIcon", "mh_ahShopButton", "mh_ahPresetQty" },
		{ "SETWIN_C_OTHER", "events", "mh_guideMode", "mh_foreverBlessTip" },
	},
	SET_CAT_VAULT = {
		{ "SETWIN_C_REMIND", "smc_weekly", "mh_vaultEnabled", "mh_vaultChat", "mh_vaultMinimap", "mh_vaultPing", "mh_vaultPopup" },
		{ "SETWIN_C_ADVICE", "guide", "mh_vaultBlizzard", "mh_vaultPawn", "mh_vaultProfile" },
	},
}

--------------------------------------------------------------------------------
-- Values: read, write, recommended (moved here from SettingsPage.lua, unchanged in what they do)
--------------------------------------------------------------------------------
local Layout -- draws the window again
local Redraw -- the same, and the Forever overview's switches with it

local function L(key)
	return ns:L(key)
end

local function Value(d)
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

--- A choice's name: its text key, or a function for one that is not a key (an arrow size).
local function OptionText(o)
	return o.text and o.text() or L(o.labelKey)
end

local function OptionLabel(d, value)
	for _, o in ipairs(d.options or {}) do
		if o.value == value then
			return OptionText(o)
		end
	end
	-- A value between the choices (the arrow size, set with the slider in the other window).
	return d.fmt and d.fmt(value) or tostring(value or "")
end

local function ValueText(d, v)
	if d.kind == "toggle" then
		return L(v and "SET_REC_ON" or "SET_REC_OFF")
	elseif d.kind == "slider" then
		return d.fmt and d.fmt(v) or tostring(v)
	end
	return OptionLabel(d, v)
end

--- ns:L returns the raw key when it exists nowhere; a missing explanation then stays empty.
local function TipText(d)
	local s = d.tip and L(d.tip)
	return s and s ~= d.tip and s or nil
end

--- A row's name: a ready text (d.label: a command) or a text key.
local function NameOf(d)
	return d.label or L(d.name)
end

--- What the button of an "action" row says; a function for one that changes (Tools: Open / Close). nil = no button, the
--- whole row is it.
local function ButtonText(d)
	if type(d.button) == "function" then
		return d.button()
	end
	return d.button and L(d.button) or nil
end

--- Through the setting's own setter, exactly as Blizzard's panel does, and mirrored into that panel. `mirror` = the
--- setting in SettingsDefs.lua that is the same switch (Quiet helpers), which may store another kind of value.
local function Put(d, v)
	pcall(d.set, v)
	if ns.SyncNativeSetting then
		if d.mirror then
			ns.SyncNativeSetting(d.mirror.var, Value(d.mirror))
		elseif d.var then
			ns.SyncNativeSetting(d.var, v)
		end
	end
end

local function Write(d, v)
	Put(d, v)
	Redraw()
	-- 3 Nov 2026: a switch you just turned ON shows what it does, once. Only the ones SettingsDefs marks `autoPreview`.
	if d.autoPreview and d.preview and v == true then
		pcall(d.preview)
	end
end

--- Different from the recommended value? A setting without one (the language) never is.
local function Changed(d)
	if d.rec == nil then
		return false
	end
	local v = Value(d)
	if d.kind == "slider" then
		return math.abs(v - d.rec) > 0.001
	end
	return v ~= d.rec
end

--- 12 dec 2026 (K2): accessibility (spoken alerts, the big danger alert) is never switched by a group's button.
local function GroupMayReset(d)
	return d.rec ~= nil and not (ns.KeptOnRecommended and ns.KeptOnRecommended(d.var, true))
end

local function CtrlDown()
	return IsControlKeyDown and IsControlKeyDown() and true or false
end

--------------------------------------------------------------------------------
-- The groups as shown: { header, icon, items, cards = { { title, icon, items } } }
--------------------------------------------------------------------------------
local groups, groupOf, defByVar

local function SectionCards(section, header)
	local byVar, used, cards = {}, {}, {}
	for _, d in ipairs(section.items) do
		byVar[d.var] = d
	end
	local plan = #section.items > 3 and CARDS[section.header] or nil
	for _, c in ipairs(plan or {}) do
		local items = {}
		for i = 3, #c do
			local d = byVar[c[i]]
			if d then
				items[#items + 1] = d
				used[c[i]] = true
			end
		end
		if #items > 0 then
			cards[#cards + 1] = { title = c[1], icon = c[2], items = items }
		end
	end
	-- Everything without a place of its own: the last card (or the only one, for a group without a plan).
	local rest
	for _, d in ipairs(section.items) do
		if not used[d.var] then
			if not rest then
				rest = plan and #cards > 0 and cards[#cards] or nil
				if not rest then
					rest = { title = header or section.header, icon = GROUP_ICON[section.header] or "settings", items = {} }
					cards[#cards + 1] = rest
				end
			end
			rest.items[#rest.items + 1] = d
		end
	end
	return cards
end

local function Groups()
	if groups then
		return groups
	end
	groups, groupOf, defByVar = {}, {}, {}
	local general
	for _, section in ipairs(ns.GetSettingsDefs and ns.GetSettingsDefs() or {}) do
		local g
		-- Forever: 63 settings do not exist there, which left groups of one or two. Those share one group, "General",
		-- each still on a card with its own name (improvement 3).
		if ns.IS_FOREVER and #section.items <= 2 then
			if not general then
				general = { header = "SETWIN_GENERAL", icon = GROUP_ICON.SETWIN_GENERAL, items = {}, cards = {} }
				groups[#groups + 1] = general
			end
			g = general
		else
			g = { header = section.header, icon = GROUP_ICON[section.header] or "settings", items = {}, cards = {} }
			groups[#groups + 1] = g
		end
		for _, card in ipairs(SectionCards(section)) do
			g.cards[#g.cards + 1] = card
		end
		for _, d in ipairs(section.items) do
			g.items[#g.items + 1] = d
			groupOf[d.var] = g
			defByVar[d.var] = d
		end
	end
	return groups
end
ns._SettingsWindowGroups = Groups -- for the offline check

--- The switch this setting depends on (parentDef: a Quiet helpers row, which knows its parent itself).
local function ParentOf(d)
	return d.parentDef or (d.parent and defByVar and defByVar[d.parent]) or nil
end

--- The same, only when that one is off now.
local function ParentOff(d)
	local p = ParentOf(d)
	return p and not Value(p) and p or nil
end

--------------------------------------------------------------------------------
-- Colours: the 4.0 palette, the grey and gold of Classic, or Forever's warm copper
--------------------------------------------------------------------------------
local PAL = {
	look = {
		win = { 0.075, 0.059, 0.153 }, main = { 0.106, 0.086, 0.200 }, card = { 0.149, 0.118, 0.278 },
		line = { 0.271, 0.220, 0.435 }, sep = { 0.208, 0.169, 0.361 }, hover = { 0.227, 0.176, 0.424 },
		sel = { 0.239, 0.180, 0.471 }, border = { 0.561, 0.471, 0.722 }, dark = { 0.059, 0.043, 0.125 },
		header = { 0.957, 0.871, 0.604 }, body = { 0.945, 0.933, 0.980 }, muted = { 0.722, 0.682, 0.859 },
		accent = { 0.788, 0.659, 1 }, on = { 0.541, 0.388, 0.839 }, edge = { 0.541, 0.424, 0.204 },
	},
	classic = {
		win = { 0.06, 0.06, 0.08 }, main = { 0.10, 0.10, 0.12 }, card = { 0.15, 0.15, 0.17 },
		line = { 0.32, 0.30, 0.26 }, sep = { 0.23, 0.22, 0.21 }, hover = { 0.25, 0.23, 0.18 },
		sel = { 0.30, 0.25, 0.12 }, border = { 0.55, 0.47, 0.28 }, dark = { 0.03, 0.03, 0.04 },
		header = { 1, 0.82, 0.2 }, body = { 1, 1, 1 }, muted = { 0.72, 0.74, 0.78 },
		accent = { 1, 0.82, 0.2 }, on = { 0.62, 0.47, 0.10 }, edge = { 0.55, 0.45, 0.20 },
	},
	forever = {
		win = { 0.075, 0.055, 0.043 }, main = { 0.110, 0.082, 0.063 }, card = { 0.157, 0.118, 0.090 },
		line = { 0.349, 0.255, 0.173 }, sep = { 0.243, 0.180, 0.129 }, hover = { 0.271, 0.196, 0.133 },
		sel = { 0.333, 0.216, 0.118 }, border = { 0.651, 0.463, 0.271 }, dark = { 0.047, 0.035, 0.027 },
		header = { 0.961, 0.820, 0.541 }, body = { 0.965, 0.933, 0.886 }, muted = { 0.776, 0.698, 0.600 },
		accent = { 0.929, 0.663, 0.384 }, on = { 0.706, 0.420, 0.180 }, edge = { 0.651, 0.463, 0.271 },
	},
}

local function Colors()
	if ns.IS_FOREVER then
		return PAL.forever
	elseif ns.IsClassicLookEnabled and ns:IsClassicLookEnabled() then
		return PAL.classic
	end
	return PAL.look
end

--------------------------------------------------------------------------------
-- Building blocks
--------------------------------------------------------------------------------
local function FS(parent, font, justify)
	local fs = parent:CreateFontString(nil, "OVERLAY", font)
	if ns.MHScalableFont then
		fs:SetFontObject(ns.MHScalableFont(font))
	end
	fs:SetJustifyH(justify or "LEFT")
	return fs
end

local function Ink(fs, c)
	fs:SetTextColor(c[1], c[2], c[3])
end

--- The colour code for a piece of text ("|cffrrggbb").
local function Hex(c)
	local function Byte(v)
		return math.floor(v * 255 + 0.5)
	end
	return ("|cff%02x%02x%02x"):format(Byte(c[1]), Byte(c[2]), Byte(c[3]))
end

--- A box with round corners: one quarter disc and one quarter ring (our own two small pictures), turned four ways, and
--- plain rectangles between them. Coloured with box:Paint(fill, line); nil hides that part.
local function RoundBox(frame, r, layer)
	local fill, line = {}, {}
	local edge = ns.EdgeSize and ns.EdgeSize() or 1
	local function Tex(list, file, sub)
		local t = frame:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
		t:SetTexture(file)
		list[#list + 1] = t
		return t
	end
	local CORNER = {
		{ "TOPLEFT", 0, 1, 0, 1 }, { "TOPRIGHT", 1, 0, 0, 1 }, { "BOTTOMLEFT", 0, 1, 1, 0 }, { "BOTTOMRIGHT", 1, 0, 1, 0 },
	}
	for _, c in ipairs(CORNER) do
		for _, part in ipairs({ { fill, "corner_fill.tga", 0 }, { line, "corner_line.tga", 1 } }) do
			local t = Tex(part[1], MEDIA .. part[2], part[3])
			t:SetSize(r, r)
			t:SetPoint(c[1])
			t:SetTexCoord(c[2], c[3], c[4], c[5])
		end
	end
	local function Rect(list, sub, x1, y1, p2, x2, y2, p1)
		local t = Tex(list, SOLID, sub)
		t:SetPoint(p1 or "TOPLEFT", x1, y1)
		t:SetPoint(p2, x2, y2)
		return t
	end
	Rect(fill, 0, r, 0, "BOTTOMRIGHT", -r, 0)
	local left = Rect(fill, 0, 0, -r, "BOTTOMLEFT", 0, r)
	left:SetWidth(r)
	local right = Rect(fill, 0, 0, -r, "BOTTOMRIGHT", 0, r, "TOPRIGHT")
	right:SetWidth(r)
	Rect(line, 1, r, 0, "TOPRIGHT", -r, 0):SetHeight(edge)
	Rect(line, 1, r, 0, "BOTTOMRIGHT", -r, 0, "BOTTOMLEFT"):SetHeight(edge)
	Rect(line, 1, 0, -r, "BOTTOMLEFT", 0, r):SetWidth(edge)
	Rect(line, 1, 0, -r, "BOTTOMRIGHT", 0, r, "TOPRIGHT"):SetWidth(edge)
	local box = {}
	function box:Paint(f, l)
		for _, t in ipairs(fill) do
			t:SetShown(f ~= nil)
			if f then
				t:SetVertexColor(f[1], f[2], f[3], f[4] or 1)
			end
		end
		for _, t in ipairs(line) do
			t:SetShown(l ~= nil)
			if l then
				t:SetVertexColor(l[1], l[2], l[3], l[4] or 1)
			end
		end
	end
	return box
end

ns.RoundBox = RoundBox -- the info bar has the same round corners (InfoBar.lua)

local function Tooltip(owner, title, ...)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:SetText(title, 1, 0.9, 0.6)
	for i = 1, select("#", ...) do
		local line = select(i, ...)
		if line then
			GameTooltip:AddLine(line, 0.9, 0.9, 0.9, true)
		end
	end
	GameTooltip:Show()
end

local function HideTooltip()
	GameTooltip:Hide()
end

--- A yes/no question before several settings change at once. Always asked: without the popup nothing happens.
local function Ask(id, text, onYes)
	if not (StaticPopupDialogs and StaticPopup_Show) then
		return
	end
	StaticPopupDialogs[id] = {
		text = text, button1 = YES, button2 = NO, OnAccept = onYes,
		timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
	}
	StaticPopup_Show(id)
end

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------
local win
local selected       -- the group shown

--- A view: one place that shows settings as cards. Everything below works on a view, so the window here and the Quiet
--- helpers page (ForeverOverview.lua) are one piece of code. Set by its owner:
---   body            the frame the cards hang on
---   Draw()          draw it all again
---   Hint()          the text of the bar while nothing is pointed at
---   fs(parent, font, justify)   makes a font string (default FS)
---   pad, gap, rowMin, infoMin, choiceW   sizes (default: the window's)
---   wrapTitles, dots   card names over two lines; false = no room for the "changed" dot on a group
---   labelFont, noteFont, noteInk, noteWide   rows with a second text under the name (d.note): its fonts and colour, and
---                   whether that text runs on under the button
---   byHeight        the columns are balanced by measured height (texts that never change while you look)
--- Kept here: rows, cards, query (the search text, "" = none), infoDef (the setting the bar explains), notice (one line
--- for the bar instead, until the next hover).
local function NewView(v)
	v.rows, v.cards, v.query = {}, {}, ""
	v.fs = v.fs or FS
	v.pad, v.gap = v.pad or CARD_PAD, v.gap or GAP
	v.rowMin, v.infoMin, v.choiceW = v.rowMin or ROW_MIN, v.infoMin or INFO_H, v.choiceW or CHOICE_W
	return v
end

local view = NewView({
	Draw = function()
		Layout()
	end,
	-- How the window works, and the promise about fights (15 Dec 2026).
	Hint = function()
		return L("SETWIN_HINT") .. "|n" .. L(ns.IS_FOREVER and "FIGHT_PROMISE_F" or "FIGHT_PROMISE")
	end,
})

--- One group back to its recommended values, after a yes. Without the "show it when switched on" previews: five of them
--- at once would only be noise.
local function AskGroupToRecommended(g)
	local count = 0
	for _, d in ipairs(g.items) do
		if GroupMayReset(d) then
			count = count + 1
		end
	end
	Ask("MH_SET_SECTION_REC", L("SET_SEC_REC_CONFIRM_FMT"):format(L(g.header), count), function()
		local n = 0
		for _, d in ipairs(g.items) do
			if GroupMayReset(d) and Changed(d) then
				Put(d, d.rec)
				n = n + 1
			end
		end
		view.infoDef, view.notice = nil, L("SET_ALL_REC_DONE_FMT"):format(n)
		Redraw()
	end)
end

--- "Set everything to recommended": always asks first (improvement 2). Also behind the button on the Settings tab.
--- @param onDone function|nil  called with the number of settings that changed
function ns.AskEverythingToRecommended(onDone)
	if not ns.ApplyRecommendedSettings then
		return
	end
	local total = ns.CountRecommendedSettings and ns.CountRecommendedSettings() or 0
	Ask("MH_SET_ALL_REC", L("SET_ALL_REC_CONFIRM_FMT"):format(total), function()
		local _, changed = ns.ApplyRecommendedSettings()
		view.infoDef, view.notice = nil, L("SET_ALL_REC_DONE_FMT"):format(changed or 0)
		Redraw()
		if onDone then
			onDone(changed or 0)
		end
	end)
end

--------------------------------------------------------------------------------
-- Search: every typed word must be in the name, the explanation, a choice, or the group's or card's name
--------------------------------------------------------------------------------
local function Fold(s)
	return ns.SearchNormalize and ns.SearchNormalize(s) or tostring(s or ""):lower()
end

--- @return table hits { { group, items } }, number total
local function Find(text)
	local words = {}
	for w in Fold(text):gmatch("%S+") do
		words[#words + 1] = w
	end
	local hits, total = {}, 0
	if #words == 0 then
		return hits, 0
	end
	for _, g in ipairs(Groups()) do
		local items = {}
		for _, card in ipairs(g.cards) do
			for _, d in ipairs(card.items) do
				local hay = { L(d.name), TipText(d) or "", L(g.header), L(card.title) }
				for _, o in ipairs(d.options or {}) do
					hay[#hay + 1] = OptionText(o)
				end
				local s, ok = Fold(table.concat(hay, " ")), true
				for _, w in ipairs(words) do
					ok = ok and s:find(w, 1, true) ~= nil
				end
				if ok then
					items[#items + 1] = d
				end
			end
		end
		if #items > 0 then
			hits[#hits + 1] = { group = g, items = items }
			total = total + #items
		end
	end
	return hits, total
end
ns._SettingsWindowFind = Find -- for the offline check

--- The typed words in gold inside a name. Plain letters only: a folded match ("systeme") simply stays unmarked.
local function Mark(name, c, query)
	if query == "" or name:find("|", 1, true) then
		return name
	end
	local low, hit = name:lower(), {}
	for w in query:lower():gmatch("%S+") do
		local a, b = low:find(w, 1, true)
		for i = a or 1, b or 0 do
			hit[i] = true
		end
	end
	local out, on = {}, false
	local open = Hex(c.header)
	for i = 1, #name do
		if (hit[i] or false) ~= on then
			on = not on
			out[#out + 1] = on and open or "|r"
		end
		out[#out + 1] = name:sub(i, i)
	end
	if on then
		out[#out + 1] = "|r"
	end
	return table.concat(out)
end

--------------------------------------------------------------------------------
-- A row: name, arrow back, magnifier, and the switch, the slider or the choice
--------------------------------------------------------------------------------
local function OpenChoices(row)
	local d = row._def
	if MenuUtil and MenuUtil.CreateContextMenu then
		MenuUtil.CreateContextMenu(row.choice, function(_, root)
			root:CreateTitle(L(d.name))
			for _, o in ipairs(d.options or {}) do
				local value = o.value
				if root.CreateRadio then
					root:CreateRadio(OptionText(o), function()
						return Value(d) == value
					end, function()
						Write(d, value)
					end)
				else
					root:CreateButton(OptionText(o), function()
						Write(d, value)
					end)
				end
			end
		end)
		return
	end
	-- No menu here: a click moves on to the next choice rather than doing nothing.
	local opts, cur = d.options or {}, Value(d)
	for i, o in ipairs(opts) do
		if o.value == cur then
			Write(d, opts[i % #opts + 1].value)
			return
		end
	end
	if opts[1] then
		Write(d, opts[1].value)
	end
end

--- A click on the box at the right: the choices, or what the button does (kind "action": Quiet helpers' "Open").
local function Press(row)
	local d = row._def
	if d.kind == "action" then
		d.fn()
		if type(d.button) == "function" then
			row._view.Draw()
		end
	else
		OpenChoices(row)
	end
end

--- Ctrl+click anywhere on a row: back to the recommended value. True when it did.
local function CtrlReset(row)
	local d = row._def
	if not (d and d.rec ~= nil and CtrlDown()) then
		return false
	end
	Write(d, d.rec)
	return true
end

--- Rounded to the step, so dragging never leaves 0.7999.
local function Snap(d, v)
	v = d.min + math.floor((v - d.min) / d.step + 0.5) * d.step
	v = math.floor(v * 100 + 0.5) / 100
	return math.max(d.min, math.min(d.max, v))
end

--- The bar at the bottom: what the setting under the mouse does. It keeps the last one, so there is time to read.
local function PaintInfo(V)
	local bar, d = V.info, V.infoDef
	if not bar then
		return
	end
	local c = Colors()
	local text, extra
	if V.notice then
		text = V.notice
	elseif d then
		text = Hex(c.header) .. NameOf(d) .. "|r"
		local tip = TipText(d)
		if tip then
			text = text .. "  -  " .. tip
		end
		local off, p = ParentOff(d), ParentOf(d)
		if off then
			text = text .. "|n|cffff9a4d" .. L("SET_DEP_OFF_FMT"):format(L(off.name)) .. "|r"
		elseif p then
			text = text .. "|n" .. L("SET_DEP_FMT"):format(L(p.name))
		end
		if Changed(d) then
			extra = L("SETWIN_CHANGED_FMT"):format(ValueText(d, d.rec))
		end
	else
		text = V.Hint()
	end
	bar.box:Paint(c.win, c.line)
	Ink(bar.text, c.body)
	bar.text:SetText(text)
	bar.extra:SetShown(extra ~= nil)
	bar.arrow:SetShown(extra ~= nil)
	bar.extra:SetText(extra or "")
	Ink(bar.extra, c.muted)
	bar.arrow:SetVertexColor(unpack(c.accent))
	-- A long explanation makes the bar taller, over the cards. It takes no mouse, so the row under it stays reachable.
	local h = 20 + math.ceil(bar.text:GetStringHeight() or 0)
	if extra then
		h = h + 6 + math.ceil(bar.extra:GetStringHeight() or 0)
	end
	bar:SetHeight(math.max(V.infoMin, h))
end

--- Make that bar in `parent`; the owner places it (bottom corners only: its height follows the text).
local function MakeInfo(V, parent)
	local bar = CreateFrame("Frame", nil, parent)
	bar:SetHeight(V.infoMin)
	bar:SetFrameLevel(parent:GetFrameLevel() + 40)
	bar.box = RoundBox(bar, 10)
	bar.text = V.fs(bar, "GameFontHighlight")
	bar.text:SetPoint("TOPLEFT", 14, -10)
	bar.text:SetPoint("RIGHT", -14, 0)
	bar.text:SetWordWrap(true)
	bar.arrow = bar:CreateTexture(nil, "ARTWORK")
	bar.arrow:SetSize(13, 13)
	bar.arrow:SetPoint("TOPLEFT", bar.text, "BOTTOMLEFT", 0, -6)
	bar.arrow:SetTexture(MEDIA .. "back.tga")
	bar.extra = V.fs(bar, "GameFontHighlightSmall")
	bar.extra:SetPoint("TOPLEFT", bar.arrow, "TOPRIGHT", 7, 0)
	bar.extra:SetPoint("RIGHT", -14, 0)
	V.info = bar
	return bar
end

local function Hover(row)
	local V = row._view
	V.infoDef, V.notice = row._def, nil
	for _, r in ipairs(V.rows) do
		r.hover:SetShown(r == row)
	end
	PaintInfo(V)
end

local function MakeRow(V)
	local row = CreateFrame("Button", nil, V.body)
	row._view = V
	row.hover = row:CreateTexture(nil, "BACKGROUND")
	row.hover:SetPoint("TOPLEFT", -V.pad + 1, -1)
	row.hover:SetPoint("BOTTOMRIGHT", V.pad - 1, 0)
	row.hover:SetTexture(SOLID)
	row.hover:Hide()
	row.sep = row:CreateTexture(nil, "BORDER")
	row.sep:SetPoint("TOPLEFT")
	row.sep:SetPoint("TOPRIGHT")
	row.sep:SetHeight(ns.EdgeSize and ns.EdgeSize() or 1)
	row.sep:SetTexture(SOLID)
	row.label = V.fs(row, V.labelFont or "GameFontHighlight")
	row.label:SetWordWrap(true)

	-- The slide switch. A picture, not a button: the whole row is the button.
	local sw = CreateFrame("Frame", nil, row)
	sw:SetSize(SWITCH_W, 18)
	sw:SetPoint("RIGHT")
	sw.fill = sw:CreateTexture(nil, "ARTWORK", nil, 0)
	sw.fill:SetAllPoints()
	sw.fill:SetTexture(MEDIA .. "switch_fill.tga")
	sw.line = sw:CreateTexture(nil, "ARTWORK", nil, 1)
	sw.line:SetAllPoints()
	sw.line:SetTexture(MEDIA .. "switch_line.tga")
	sw.knob = sw:CreateTexture(nil, "ARTWORK", nil, 2)
	sw.knob:SetSize(12, 12)
	sw.knob:SetTexture(MEDIA .. "disc.tga")
	row.switch = sw

	-- The slider. Written when the mouse lets go: some of these resize text or windows, not something to do 60 times
	-- a second.
	local num = V.fs(row, "GameFontHighlight", "RIGHT")
	num:SetPoint("RIGHT")
	num:SetWidth(NUMBER_W)
	num:SetWordWrap(false)
	row.number = num
	local sl = CreateFrame("Slider", nil, row)
	sl:SetOrientation("HORIZONTAL")
	sl:SetSize(SLIDER_W, 20)
	sl:SetPoint("RIGHT", num, "LEFT", -4, 0)
	sl:EnableMouse(true)
	sl.track = sl:CreateTexture(nil, "BACKGROUND")
	sl.track:SetPoint("LEFT")
	sl.track:SetPoint("RIGHT")
	sl.track:SetHeight(5)
	sl.track:SetTexture(SOLID)
	sl.knob = sl:CreateTexture(nil, "OVERLAY")
	sl.knob:SetTexture(MEDIA .. "disc.tga")
	sl.knob:SetSize(14, 14)
	sl:SetThumbTexture(sl.knob)
	sl.done = sl:CreateTexture(nil, "ARTWORK")
	sl.done:SetPoint("LEFT")
	sl.done:SetPoint("RIGHT", sl.knob, "CENTER")
	sl.done:SetHeight(5)
	sl.done:SetTexture(SOLID)
	sl:SetScript("OnValueChanged", function(_, v, user)
		local d = row._def
		if user and d and d.kind == "slider" then
			num:SetText(ValueText(d, Snap(d, v)))
		end
	end)
	sl:SetScript("OnMouseDown", function(self)
		self.dragging = true
	end)
	sl:SetScript("OnMouseUp", function(self)
		self.dragging = nil
		local d = row._def
		if not d or d.kind ~= "slider" then
			return
		end
		if CtrlReset(row) then
			return
		end
		local v = Snap(d, self:GetValue())
		if math.abs(v - Value(d)) > 0.001 then
			Write(d, v)
		else
			V.Draw()
		end
	end)
	-- Closed (Escape) in the middle of a drag: no mouse-up comes, and the slider would stay "dragging".
	sl:SetScript("OnHide", function(self)
		self.dragging = nil
	end)
	row.slider = sl

	local ch = CreateFrame("Button", nil, row)
	ch:SetSize(V.choiceW, 24)
	ch:SetPoint("RIGHT")
	ch.box = RoundBox(ch, 6)
	ch.text = V.fs(ch, "GameFontHighlight")
	ch.text:SetWordWrap(false)
	ch.arrow = ch:CreateTexture(nil, "OVERLAY")
	ch.arrow:SetSize(10, 10)
	ch.arrow:SetPoint("RIGHT", -7, 0)
	ch.arrow:SetTexture(MEDIA .. "down.tga")
	ch:SetScript("OnClick", function()
		if not CtrlReset(row) then
			Press(row)
		end
	end)
	row.choice = ch

	-- "Show me" (3 Nov 2026): the game's own magnifier, tinted gold.
	local show = CreateFrame("Button", nil, row)
	show:SetSize(SMALL_W, SMALL_W)
	show.icon = show:CreateTexture(nil, "ARTWORK")
	show.icon:SetAllPoints()
	show.icon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
	show:SetScript("OnClick", function()
		if row._def and row._def.preview then
			pcall(row._def.preview)
		end
	end)
	show:SetScript("OnEnter", function(self)
		Hover(row)
		local d = row._def
		Tooltip(self, L("SET_PREVIEW_TITLE"), L(d and d.autoPreview and "SET_PREVIEW_TT_AUTO" or "SET_PREVIEW_TT"),
			d and d.previewCycle and L("SET_PREVIEW_TT_CYCLE") or nil)
	end)
	show:SetScript("OnLeave", HideTooltip)
	row.show = show

	local back = CreateFrame("Button", nil, row)
	back:SetSize(SMALL_W, SMALL_W)
	back.icon = back:CreateTexture(nil, "ARTWORK")
	back.icon:SetAllPoints()
	back.icon:SetTexture(MEDIA .. "back.tga")
	back:SetScript("OnClick", function()
		local d = row._def
		if d and d.rec ~= nil then
			HideTooltip()
			Write(d, d.rec)
		end
	end)
	back:SetScript("OnEnter", function(self)
		Hover(row)
		Tooltip(self, L("SET_SEC_REC_BTN"), row._def and ValueText(row._def, row._def.rec) or nil)
	end)
	back:SetScript("OnLeave", HideTooltip)
	row.back = back

	row:SetScript("OnClick", function(self)
		local d = self._def
		if not d or CtrlReset(self) then
			return
		end
		if d.kind == "toggle" then
			Write(d, not Value(d))
		elseif d.kind == "dropdown" or (d.kind == "action" and d.rowClick ~= false) then
			Press(self)
		end
	end)
	for _, f in ipairs({ row, sl, ch }) do
		f:SetScript("OnEnter", function()
			Hover(row)
			if f == ch and row._def and row._def.buttonTip then
				Tooltip(ch, ch.text:GetText() or "", L(row._def.buttonTip))
			end
		end)
		-- With a bar the row stays lit, for the bar explains it. Without one the light goes with the mouse.
		f:SetScript("OnLeave", function()
			if f == ch then
				HideTooltip()
			end
			if not V.info then
				V.infoDef = nil
				row.hover:Hide()
			end
		end)
	end
	return row
end

--- Fill a row and measure it. @return number height
local function PaintRow(row, d, width, first, c)
	if row._def ~= d and row._pulse then
		row._pulse._anim:Stop()
		row._pulse:SetAlpha(0)
	end
	row._def = d
	local v = Value(d)
	local toggle, slider = d.kind == "toggle", d.kind == "slider"
	row.switch:SetShown(toggle)
	row.slider:SetShown(slider)
	row.number:SetShown(slider)
	local label = d.kind == "action" and ButtonText(d) or nil
	local box = not toggle and not slider and (d.kind ~= "action" or label ~= nil)
	row.choice:SetShown(box)
	local used = toggle and SWITCH_W or slider and (SLIDER_W + NUMBER_W + 4) or box and row._view.choiceW or 0
	if toggle then
		local sw = row.switch
		sw.fill:SetVertexColor(unpack(v and c.on or c.dark))
		sw.line:SetVertexColor(unpack(v and c.accent or c.border))
		sw.knob:SetVertexColor(unpack(v and { 1, 1, 1 } or c.muted))
		sw.knob:ClearAllPoints()
		sw.knob:SetPoint(v and "RIGHT" or "LEFT", v and -3 or 3, 0)
	elseif slider then
		local sl = row.slider
		if not sl.dragging then
			sl:SetMinMaxValues(d.min, d.max)
			sl:SetValueStep(d.step)
			if sl.SetObeyStepOnDrag then
				sl:SetObeyStepOnDrag(true)
			end
			sl:SetValue(v)
			row.number:SetText(ValueText(d, v))
		end
		sl.track:SetVertexColor(unpack(c.border))
		sl.done:SetVertexColor(unpack(c.accent))
		sl.knob:SetVertexColor(unpack(c.header))
		Ink(row.number, c.header)
	elseif box then
		local ch, button = row.choice, d.kind == "action"
		ch.box:Paint(c.sel, c.border)
		ch.arrow:SetShown(not button)
		ch.arrow:SetVertexColor(unpack(c.header))
		ch.text:ClearAllPoints()
		ch.text:SetPoint("LEFT", 9, 0)
		ch.text:SetPoint("RIGHT", button and -9 or -20, 0)
		ch.text:SetJustifyH(button and "CENTER" or "LEFT")
		ch.text:SetText(button and label or d.short and d.short(v) or ValueText(d, v))
		Ink(ch.text, c.header)
	end
	local x = used > 0 and used + 8 or 0
	row.show:SetShown(d.preview ~= nil)
	if d.preview then
		row.show.icon:SetVertexColor(unpack(c.header))
		row.show:ClearAllPoints()
		row.show:SetPoint("RIGHT", -x, 0)
		x = x + SMALL_W + 7
	end
	local changed = Changed(d)
	row.back:SetShown(changed)
	if changed then
		row.back.icon:SetVertexColor(unpack(c.accent))
		row.back:ClearAllPoints()
		row.back:SetPoint("RIGHT", -x, 0)
		x = x + SMALL_W + 7
	end
	-- A setting that depends on another sits a step in under it, and is dimmed (not dead) while that one is off.
	local indent = (d.parent or d.parentDef) and 16 or 0
	row:SetAlpha(ParentOff(d) and 0.45 or 1)
	row.sep:SetShown(not first)
	row.sep:SetVertexColor(unpack(c.sep))
	row.hover:SetVertexColor(unpack(c.hover))
	row.hover:SetShown(row._view.infoDef == d)
	local V = row._view
	-- The name in gold above its note; while searching in the plain colour, so the gold of the found words shows.
	Ink(row.label, d.note and V.query == "" and c.header or c.body)
	row.label:ClearAllPoints()
	row.label:SetPoint(d.note and "TOPLEFT" or "LEFT", indent, d.note and -9 or 0)
	row.label:SetWidth(math.max(40, width - indent - x))
	row.label:SetText(Mark(NameOf(d), c, V.query))
	local h = math.ceil(row.label:GetStringHeight() or 0)
	if row.note then
		row.note:SetShown(d.note ~= nil)
	end
	if d.note then
		if not row.note then
			row.note = V.fs(row, V.noteFont or "GameFontHighlightSmall")
			row.note:SetWordWrap(true)
		end
		if box then
			row.choice:ClearAllPoints()
			row.choice:SetPoint("TOPRIGHT", 0, -7)
		end
		local y = 9 + h + 4
		if V.noteWide and box then
			y = math.max(y, 35)
		end
		Ink(row.note, c[V.noteInk or "muted"])
		row.note:ClearAllPoints()
		row.note:SetPoint("TOPLEFT", indent, -y)
		row.note:SetWidth(math.max(40, width - indent - (V.noteWide and 0 or x)))
		row.note:SetText(Mark(d.note, c, V.query))
		h = math.max(y + math.ceil(row.note:GetStringHeight() or 0) + 10, box and 38 or 0)
	else
		h = math.max(V.rowMin, h + 12)
	end
	row:SetSize(width, h)
	return h
end

local function MakeCard(V)
	local card = CreateFrame("Frame", nil, V.body)
	card.box = RoundBox(card, 10)
	card.icon = card:CreateTexture(nil, "ARTWORK")
	card.icon:SetSize(26, 26)
	card.icon:SetPoint("TOPLEFT", V.pad, -8)
	card.title = V.fs(card, "GameFontNormal")
	card.title:SetPoint("LEFT", card.icon, "RIGHT", 9, 0)
	card.title:SetWordWrap(V.wrapTitles or false) -- narrow cards: a long name gets two lines
	card.open = CreateFrame("Button", nil, card)
	card.open:SetHeight(20)
	card.open:SetPoint("TOPRIGHT", -V.pad, -11)
	card.open.text = V.fs(card.open, "GameFontHighlightSmall", "RIGHT")
	card.open.text:SetPoint("RIGHT")
	return card
end

--- @return number height of the card, number rows used so far
local function PaintCard(V, card, spec, width, used, c)
	card.box:Paint(c.card, c.line)
	card.icon:SetTexture(ICONS:format(spec.icon))
	card.title:SetText(L(spec.title))
	Ink(card.title, c.header)
	card.open:SetShown(spec.open ~= nil)
	local titleW = width - 2 * V.pad - 35
	if spec.open then
		card.open.text:SetText(L("SETWIN_OPEN_GROUP") .. " >")
		Ink(card.open.text, c.accent)
		card.open:SetWidth(math.ceil(card.open.text:GetStringWidth() or 60) + 4)
		card.open:SetScript("OnClick", spec.open)
		titleW = titleW - card.open:GetWidth() - 8
	end
	card.title:SetWidth(titleW)
	local y = CARD_HEAD + 4
	for i, d in ipairs(spec.items) do
		used = used + 1
		local row = V.rows[used]
		if not row then
			row = MakeRow(V)
			V.rows[used] = row
		end
		row:SetParent(card)
		row:ClearAllPoints()
		local h = PaintRow(row, d, width - 2 * V.pad, i == 1, c)
		row:SetPoint("TOPLEFT", V.pad, -y)
		row._y = y
		row._card = card
		row:Show()
		y = y + h
	end
	card:SetSize(width, y + 7)
	return y + 7, used
end

--- Draw `specs` ({ title, icon, items, open }) as cards over `full` pixels: two columns, or one (`single`). Each card goes
--- on the column that is shortest so far, counted in rows and not in measured height, so a name that wraps (or an arrow
--- that appears) never makes a card jump to the other side (V.byHeight: by measured height).
--- @return number height of it all
local function LayoutCards(V, specs, full, single, c)
	local colW = single and full or math.floor((full - V.gap) / 2)
	local y, count = { 0, 0 }, { 0, 0 }
	local used = 0
	for i, spec in ipairs(specs) do
		local card = V.cards[i]
		if not card then
			card = MakeCard(V)
			V.cards[i] = card
		end
		local tall = V.byHeight and y or count
		local col = (not single and tall[2] < tall[1]) and 2 or 1
		local h
		h, used = PaintCard(V, card, spec, colW, used, c)
		card:ClearAllPoints()
		card:SetPoint("TOPLEFT", V.body, "TOPLEFT", (col - 1) * (colW + V.gap), -y[col])
		card._y = y[col]
		card:Show()
		y[col] = y[col] + h + V.gap
		count[col] = count[col] + #spec.items + 2
	end
	for i = #specs + 1, #V.cards do
		V.cards[i]:Hide()
	end
	for i = used + 1, #V.rows do
		V.rows[i]:Hide()
		V.rows[i]._def = nil
	end
	return math.max(1, y[1], y[2])
end

--- A group in the column on the left: icon, name, a dot (something in it was changed) or a number (search hits).
local function MakeGroupButton(V, parent, iconSize)
	local b = CreateFrame("Button", nil, parent)
	b.box = RoundBox(b, 8)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(iconSize, iconSize)
	b.icon:SetPoint("LEFT", 6, 0)
	b.text = V.fs(b, "GameFontHighlight")
	b.text:SetPoint("LEFT", b.icon, "RIGHT", iconSize / 3, 0)
	b.text:SetPoint("RIGHT", V.dots == false and -6 or -22, 0)
	b.dot = b:CreateTexture(nil, "ARTWORK")
	b.dot:SetSize(7, 7)
	b.dot:SetPoint("RIGHT", -10, 0)
	b.dot:SetTexture(MEDIA .. "disc.tga")
	b.count = V.fs(b, "GameFontHighlight", "RIGHT")
	b.count:SetPoint("RIGHT", -8, 0)
	return b
end

local function PaintGroupButton(b, g, sel, dot, n, c)
	b._group = g
	b.box:Paint(sel and c.sel or b._over and c.hover or nil, sel and c.border or nil)
	b.icon:SetTexture(ICONS:format(g.icon))
	b.text:SetText(L(g.header))
	Ink(b.text, sel and c.header or c.body)
	b.dot:SetShown(dot)
	b.dot:SetVertexColor(unpack(c.accent))
	b.count:SetShown(n ~= nil)
	b.count:SetText(n and tostring(n) or "")
	Ink(b.count, c.accent)
end

--------------------------------------------------------------------------------
-- Layout
--------------------------------------------------------------------------------
local function SelectGroup(g)
	selected, view.infoDef, view.notice = g, nil, nil
	view.query = ""
	if win.search:GetText() ~= "" then
		win.search:SetText("")
	end
	win.search:ClearFocus()
	win.scroll:SetVerticalScroll(0)
	Layout()
end

local function PaintPill(b, text, c, minW)
	b.text:SetText(text)
	Ink(b.text, c.body)
	b.box:Paint(b._over and c.hover or c.main, c.border)
	b:SetWidth(math.max(minW or 0, math.ceil(b.text:GetStringWidth() or 0) + 28))
end

local function LayoutRail(c, counts)
	local y = PAD + 36
	for i, g in ipairs(Groups()) do
		local b = win.groups[i]
		local n = counts and counts[g]
		local differs = false
		for _, d in ipairs(g.items) do
			differs = differs or Changed(d)
		end
		PaintGroupButton(b, g, not counts and g == selected, not counts and differs, n, c)
		b:SetAlpha(counts and not n and 0.4 or 1)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", win.rail, "TOPLEFT", 8, -y)
		b:SetPoint("RIGHT", win.rail, "RIGHT", -8, 0)
		b:SetHeight(GROUP_H)
		y = y + GROUP_H + 4
	end
end

Layout = function()
	if not win or not win:IsShown() then
		return
	end
	local c, query = Colors(), view.query
	selected = selected or Groups()[1]
	if not selected then
		return
	end
	win.bg:SetVertexColor(unpack(c.win))
	win.mainBg:Paint(c.main, nil)
	win:SetBackdropBorderColor(unpack(c.edge))
	win.title:SetText(L("SET_ALL_TITLE"))
	Ink(win.title, c.header)
	win.home.text:SetText("<  " .. L("SETWIN_BACK"))
	Ink(win.home.text, win.home._over and c.header or c.accent)
	win.game.text:SetText(L("SET_ALL_BLIZZARD"))
	Ink(win.game.text, win.game._over and c.header or c.accent)
	win.game:SetWidth(math.ceil(win.game.text:GetStringWidth() or 80) + 4)
	win.all.text:SetText(L("SET_BTN_RECOMMENDED"))
	Ink(win.all.text, c.body)
	win.all.box:Paint(win.all._over and c.hover or c.win, c.border)
	win.find.box:Paint(c.dark, win.search:HasFocus() and c.accent or c.border)
	win.find.icon:SetVertexColor(unpack(c.header))
	win.find.hint:SetText(L("SETWIN_SEARCH"))
	win.find.hint:SetShown(win.search:GetText() == "")
	Ink(win.find.hint, c.muted)
	Ink(win.search, c.body)
	win.find.clear:SetShown(query ~= "")
	Ink(win.find.clear.text, c.muted)

	-- What to draw: the group's cards, or what the search found.
	local specs, counts, single = {}, nil, false
	if query ~= "" then
		local hits, total = Find(query)
		counts, single = {}, true
		for _, h in ipairs(hits) do
			counts[h.group] = #h.items
			specs[#specs + 1] = { title = h.group.header, icon = h.group.icon, items = h.items, open = function()
				SelectGroup(h.group)
			end }
		end
		win.head:SetText(L("SETWIN_FOUND_FMT"):format(total))
		win.none:SetText(total == 0 and L("SETWIN_NONE") or "")
	else
		for _, card in ipairs(selected.cards) do
			specs[#specs + 1] = card
		end
		win.head:SetText(L(selected.header))
		win.none:SetText("")
	end
	Ink(win.none, c.muted)
	Ink(win.head, c.header)
	win.headIcon:SetShown(query == "")
	win.headIcon:SetTexture(ICONS:format(selected.icon))
	win.headEdge:SetShown(query == "")
	win.headEdge:SetVertexColor(unpack(c.header))
	local resettable = false
	for _, d in ipairs(selected.items) do
		resettable = resettable or GroupMayReset(d)
	end
	win.reset:SetShown(query == "" and resettable)
	PaintPill(win.reset, L("SET_SEC_REC_BTN"), c)
	win.find:ClearAllPoints()
	if win.reset:IsShown() then
		win.find:SetPoint("RIGHT", win.reset, "LEFT", -12, 0)
	else
		win.find:SetPoint("TOPRIGHT", win.main, "TOPRIGHT", -PAD, -22)
	end
	win.head:ClearAllPoints()
	win.head:SetPoint("LEFT", win.main, "TOPLEFT", query == "" and PAD + 60 or PAD, -37)
	win.head:SetPoint("RIGHT", win.find, "LEFT", -12, 0)

	LayoutRail(c, counts)

	local full = win:GetWidth() - RAIL_W - 2 * PAD - 22
	local height = LayoutCards(view, specs, full, single, c)
	win.body:SetSize(full, height)
	local bar = win.scroll.ScrollBar
	if bar then
		local fits = height <= (win.scroll:GetHeight() or 0)
		bar:SetShown(not fits)
		if fits then
			win.scroll:SetVerticalScroll(0)
		end
	end
	PaintInfo(view)
end

Redraw = function()
	Layout()
	if ns.ForeverSwitchesChanged then
		ns.ForeverSwitchesChanged()
	end
end

--------------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------------
local function Link(parent, font)
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(22)
	b.text = FS(b, font or "GameFontHighlight")
	b.text:SetPoint("LEFT", 2, 0)
	return b
end

--- Mouse on and off a button: drawn again by its view, and its explanation (`_tip`) as a tooltip.
local function Overs(b, V)
	V = V or view
	b:SetScript("OnEnter", function(self)
		self._over = true
		V.Draw()
		if self._tip then
			Tooltip(self, self.text:GetText() or "", L(self._tip))
		end
	end)
	b:SetScript("OnLeave", function(self)
		self._over = nil
		HideTooltip()
		V.Draw()
	end)
end

local function BackHome()
	win:Hide()
	if ns.MidnightPageHome then
		ns.MidnightPageHome()
	end
end

local function FitToScreen(self)
	local sw, sh = UIParent:GetWidth() or 0, UIParent:GetHeight() or 0
	if sw <= 0 or sh <= 0 then
		return
	end
	self:SetHeight(math.max(WIN_MIN_H, math.min(WIN_H, sh - 60)))
	-- A scale saved with Shift+scroll may be too big for this screen: lowered (never raised) until it fits.
	local fit = math.min((sw - 20) / self:GetWidth(), (sh - 20) / self:GetHeight())
	if (self:GetScale() or 1) > fit and fit > 0.3 then
		self:SetScale(fit)
	end
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", WIN_NAME, UIParent, "BackdropTemplate")
	win = f
	f:Hide()
	f:SetSize(WIN_W, WIN_H)
	f:SetPoint("CENTER")
	f:SetFrameStrata("HIGH") -- as the main window: questions and previews (DIALOG and up) come over it
	f:SetToplevel(true)
	f:SetBackdrop({ edgeFile = SOLID, edgeSize = 2 * (ns.EdgeSize and ns.EdgeSize() or 1) })
	f.bg = f:CreateTexture(nil, "BACKGROUND", nil, -8)
	f.bg:SetAllPoints()
	f.bg:SetTexture(SOLID)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	-- Shift+scroll, Escape, remembered place. No dock button (this window takes the main window's place) and no strip
	-- with Back and Home on top: "Back to Midnight Helper" is inside the window.
	f._mhNoDock = true
	f._mhNoStackStrip = true
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	end

	local logo = f:CreateTexture(nil, "ARTWORK")
	logo:SetSize(24, 24)
	logo:SetPoint("TOPLEFT", 14, -9)
	logo:SetTexture("Interface\\AddOns\\MidnightHelper\\Media\\Addon_Icon.tga")
	f.title = FS(f, "GameFontNormalLarge")
	f.title:SetPoint("LEFT", logo, "RIGHT", 8, 0)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	f.game = Link(f, "GameFontHighlightSmall")
	f.game:SetPoint("RIGHT", close, "LEFT", -10, 0)
	f.game:SetScript("OnClick", function()
		if ns.OpenNativeSettings and ns.OpenNativeSettings() then
			f:Hide()
		end
	end)
	Overs(f.game)

	-- Left: back, the groups, everything to recommended.
	f.rail = CreateFrame("Frame", nil, f)
	f.rail:SetPoint("TOPLEFT", 4, -TITLE_H)
	f.rail:SetPoint("BOTTOMLEFT", 4, 6)
	f.rail:SetWidth(RAIL_W - 4)
	f.home = Link(f.rail)
	f.home:SetPoint("TOPLEFT", 10, -12)
	f.home:SetPoint("RIGHT", -4, 0)
	f.home:SetScript("OnClick", BackHome)
	Overs(f.home)
	f.groups = {}
	for i in ipairs(Groups()) do
		local b = MakeGroupButton(view, f.rail, 30)
		b:SetScript("OnClick", function(self)
			SelectGroup(self._group)
		end)
		Overs(b)
		f.groups[i] = b
	end
	f.all = CreateFrame("Button", nil, f.rail)
	f.all:SetPoint("BOTTOMLEFT", 8, 6)
	f.all:SetPoint("RIGHT", -8, 0)
	f.all:SetHeight(48)
	f.all.box = RoundBox(f.all, 8)
	f.all.text = FS(f.all, "GameFontHighlight", "CENTER")
	f.all.text:SetPoint("LEFT", 8, 0)
	f.all.text:SetPoint("RIGHT", -8, 0)
	f.all._tip = "SET_RECOMMENDED_TT"
	f.all:SetScript("OnClick", function()
		ns.AskEverythingToRecommended()
	end)
	Overs(f.all)

	-- Right: the group's name, the one search box, the group's own button, the cards, the explanation.
	f.main = CreateFrame("Frame", nil, f)
	f.main:SetPoint("TOPLEFT", RAIL_W, -TITLE_H)
	f.main:SetPoint("BOTTOMRIGHT", -4, 4)
	f.mainBg = RoundBox(f.main, 12)
	f.headEdge = f.main:CreateTexture(nil, "ARTWORK", nil, 0)
	f.headEdge:SetSize(48, 48)
	f.headEdge:SetPoint("TOPLEFT", PAD, -13)
	f.headEdge:SetTexture(SOLID)
	f.headIcon = f.main:CreateTexture(nil, "ARTWORK", nil, 1)
	f.headIcon:SetSize(44, 44)
	f.headIcon:SetPoint("CENTER", f.headEdge)
	f.head = FS(f.main, "GameFontNormalLarge")
	f.head:SetWordWrap(false)
	f.reset = CreateFrame("Button", nil, f.main)
	f.reset:SetHeight(30)
	f.reset:SetPoint("TOPRIGHT", -PAD, -22)
	f.reset.box = RoundBox(f.reset, 15)
	f.reset.text = FS(f.reset, "GameFontHighlight", "CENTER")
	f.reset.text:SetPoint("CENTER")
	f.reset:SetScript("OnClick", function()
		AskGroupToRecommended(selected)
	end)
	Overs(f.reset)

	f.find = CreateFrame("Frame", nil, f.main)
	f.find:SetSize(250, 30)
	f.find.box = RoundBox(f.find, 15)
	f.find.icon = f.find:CreateTexture(nil, "ARTWORK")
	f.find.icon:SetSize(14, 14)
	f.find.icon:SetPoint("LEFT", 11, -1)
	f.find.icon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
	local e = CreateFrame("EditBox", nil, f.find)
	e:SetPoint("TOPLEFT", 31, -3)
	e:SetPoint("BOTTOMRIGHT", -28, 3)
	e:SetAutoFocus(false)
	e:SetFontObject(ns.MHScalableFont and ns.MHScalableFont("GameFontHighlight") or "GameFontHighlight")
	e:SetMaxLetters(60)
	f.search = e
	f.find.hint = FS(f.find, "GameFontHighlight")
	f.find.hint:SetPoint("LEFT", e, "LEFT", 1, 0)
	f.find.hint:SetPoint("RIGHT", e, "RIGHT")
	f.find.hint:SetWordWrap(false)
	f.find.clear = CreateFrame("Button", nil, f.find)
	f.find.clear:SetSize(22, 22)
	f.find.clear:SetPoint("RIGHT", -5, 0)
	f.find.clear.text = FS(f.find.clear, "GameFontHighlight", "CENTER")
	f.find.clear.text:SetPoint("CENTER")
	f.find.clear.text:SetText("x")
	f.find.clear:SetScript("OnClick", function()
		e:SetText("")
		e:ClearFocus()
	end)
	e:SetScript("OnTextChanged", function(self)
		local q = Fold(self:GetText()) == "" and "" or self:GetText()
		if q ~= view.query then
			view.query, view.infoDef, view.notice = q, nil, nil
			f.scroll:SetVerticalScroll(0)
		end
		Layout()
	end)
	e:SetScript("OnEditFocusGained", function()
		Layout()
	end)
	e:SetScript("OnEditFocusLost", function()
		Layout()
	end)
	e:SetScript("OnEnterPressed", e.ClearFocus)
	-- Escape: first empty the box, and only then (a second time) close the window.
	e:SetScript("OnEscapePressed", function(self)
		self:SetText("")
		self:ClearFocus()
	end)

	f.scroll = CreateFrame("ScrollFrame", nil, f.main, "UIPanelScrollFrameTemplate")
	f.scroll:SetPoint("TOPLEFT", PAD, -76)
	f.scroll:SetPoint("BOTTOMRIGHT", -PAD - 18, INFO_H + 22)
	f.scroll.scrollBarHideable = true
	f.body = CreateFrame("Frame", nil, f.scroll)
	f.body:SetSize(1, 1)
	f.scroll:SetScrollChild(f.body)
	view.body = f.body
	f.none = FS(f.main, "GameFontHighlight")
	f.none:SetPoint("TOPLEFT", f.scroll, "TOPLEFT", 2, -8)
	f.none:SetPoint("RIGHT", f.scroll, "RIGHT")

	f.info = MakeInfo(view, f.main)
	f.info:SetPoint("BOTTOMLEFT", PAD, 12)
	f.info:SetPoint("BOTTOMRIGHT", -PAD, 12)

	f:HookScript("OnShow", function(self)
		FitToScreen(self)
		Layout()
		-- Once more a frame later: text and scroll sizes settle after the first draw.
		if C_Timer and C_Timer.After then
			C_Timer.After(0, function()
				Layout()
			end)
		end
	end)
	return f
end

--- Open the settings window. @param toggle boolean|nil  close it when it is already open
function ns.ShowSettingsWindow(toggle)
	local f = Build()
	if f:IsShown() then
		if toggle then
			f:Hide()
			return
		end
		f:Raise()
		Layout()
		return
	end
	view.infoDef, view.notice = nil, nil
	f:Show()
	f:Raise()
end

--- Draws the window again, after a change made anywhere or a language switch. (The name is from the old page; every
--- caller keeps working.) The switches in the Forever overview follow.
function ns.RefreshAllSettingsPanel()
	Redraw()
end

--- A switch of the Forever overview changed, or was switched off from a card on the screen. Many of those are a setting
--- here too, under the same name: Blizzard's panel gets the new value, and every open window is drawn again.
--- @param name string  the text key of its name
function ns.SettingChangedByName(name)
	Groups()
	for var, d in pairs(defByVar) do
		if d.name == name and ns.SyncNativeSetting then
			ns.SyncNativeSetting(var, Value(d))
		end
	end
	Redraw()
end

--- A soft pulse over one row, so the eye finds it after a jump. Six slow beats, about 6 s (Rob, 3 Nov 2026: "mag iets
--- langer duren, 2 keer zo lang bijvoorbeeld").
local function PulseRow(row)
	local glow = row._pulse
	if not glow then
		glow = row:CreateTexture(nil, "BORDER")
		glow:SetPoint("TOPLEFT", -row._view.pad + 1, -1)
		glow:SetPoint("BOTTOMRIGHT", row._view.pad - 1, 0)
		glow:SetTexture(SOLID)
		local anim = glow:CreateAnimationGroup()
		local function Step(from, to, sec, order)
			local a = anim:CreateAnimation("Alpha")
			a:SetFromAlpha(from)
			a:SetToAlpha(to)
			a:SetDuration(sec)
			a:SetOrder(order)
		end
		for i = 0, 5 do
			Step(0.1, 0.4, 0.4, i * 2 + 1)
			Step(0.4, 0.1, 0.4, i * 2 + 2)
		end
		Step(0.1, 0, 1.2, 13)
		anim:SetScript("OnFinished", function()
			glow:SetAlpha(0)
		end)
		glow._anim = anim
		row._pulse = glow
	end
	glow:SetVertexColor(unpack(Colors().accent))
	glow._anim:Stop()
	glow:SetAlpha(0.1)
	glow._anim:Play()
end

--- Scroll to the row of setting `d` and let it pulse. False when it is not drawn now.
local function ShowRow(V, d, scroll)
	for _, row in ipairs(V.rows) do
		if row._def == d then
			local h = scroll:GetHeight() or 0
			local top, tall = row._card._y + row._y, row:GetHeight() or 0
			local want = math.max(0, top - h * 0.25)
			-- A long text: as much of it as fits, from its first line.
			if top + tall + 8 > want + h then
				want = math.min(top, top + tall + 8 - h)
			end
			-- Our own height, not the scroll range: that can still read 0 in the frame the cards were drawn.
			scroll:SetVerticalScroll(math.min(want, math.max(0, V.body:GetHeight() - h)))
			PulseRow(row)
			return true
		end
	end
	return false
end

--- Open the window ON one setting: its group, scrolled to the row, the row pulsing and explained in the bar. Used by the
--- search and by "Show this setting" in the right-click menus. False when there is no such setting.
function ns.FocusSetting(var)
	Groups()
	local g = groupOf[var]
	if not g then
		return false
	end
	ns.ShowSettingsWindow()
	SelectGroup(g)
	view.infoDef = defByVar[var]
	-- One frame later: the window has just been shown, and its sizes settle then.
	C_Timer.After(0, function()
		if not win:IsShown() or selected ~= g or view.query ~= "" then
			return
		end
		Layout()
		ShowRow(view, view.infoDef, win.scroll)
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

--- For the Quiet helpers, Tools, Commands and What is what pages (ForeverOverview.lua). That file loads before this one, so it asks for the kit when its
--- window is built, not when it loads.
ns.SettingsKit = {
	NewView = NewView, Colors = Colors, Ink = Ink, RoundBox = RoundBox, Overs = Overs, Hover = Hover,
	MakeInfo = MakeInfo, PaintInfo = PaintInfo, LayoutCards = LayoutCards, ShowRow = ShowRow,
	MakeGroupButton = MakeGroupButton, PaintGroupButton = PaintGroupButton, MakeRow = MakeRow, PaintRow = PaintRow,
}
