local _, ns = ...

--[[
	ForeverOverview.lua — WoW Forever: the new overview window, ROUGH version of style A ("sfeervol boek").
	Rob, 17 Nov 2026 (via Sparring 17-11), on the plan docs/forever/HUISSTIJL_PLAN_2026-11-17.md, verbatim: "ja, met de
	mooie letters meteen erin, en eerst een ruwe versie van A om te bekijken". Mockup: C:\Users\RobHu\Desktop\mh_ontwerp.png.
	His demand for "Do this now", verbatim: "Bij een nieuwe layout moet dat beter. En dan moet er ook een [pijl] naartoe gaan
	om te kijken welke kant je op gaat" → every line with a place has its own "Show the way" button, the coordinates sit
	on a small line of their own, and the main line is a card with a title.
	His verdict on the first rough version (17 Nov, Undead Paladin 14), verbatim: "Ja, ik ben onder de indruk. … Zoals
	rechtsbovenin, een doc en doc. Dat knopje zit natuurlijk weer er doorheen. Ik wil graag … de tooltips overal bij. Maar
	verder, dit is de weg waar ik graag heen wil." → round 2: the dock button next to the title, a tooltip on every part,
	the path columns inside the frame, no class quest twice, XP in the empty left column, chips that match the nodes.

	Nothing here is new data: trainer spells (ns.ForeverTrainerCompute, ForeverTrainer.lua), the class quest step and
	list (ns.ForeverClassQuestNowParts / ns.ForeverClassQuestList, ForeverClassQuests.lua), camp, Legacy, dungeon and
	profession lines (ForeverCamp/ForeverLegacy/ForeverDungeons.lua, ns.ForeverPrimaryCount).
	Fonts: OFL, from github.com/google/fonts (Media/Fonts, OFL-*.txt beside them): Cormorant SC for headings, Alegreya
	Sans for text, both with Cyrillic. If SetFont fails the game's own fonts take over. Not from the Forever Leveling
	Guide (All Rights Reserved): no code, text, data or textures of it.
	/mh overview opens and closes it.
]]

if not ns.IS_FOREVER then
	return
end

-- The building blocks and theme live in ForeverStyle.lua (style kit, 17 Nov 2026: every page uses the same ones).
local S = ns.ForeverStyle
if not S then
	-- A new file is only loaded after a full restart of the game, not after /reload (Rob hit this on 17 Nov 2026).
	function ns.ToggleForeverOverview()
		print("|cff66ccffMidnight Helper|r: the overview needs a full restart of the game (a new file was added).")
	end
	return
end
local A = S.T()
local Accent, Text, Tip, HoverOver, Card, Label = S.Accent, S.Text, S.Tip, S.HoverOver, S.Card, S.Label
local Button, SpellButton, SpellName, SpellIcon, Place = S.Button, S.SpellButton, S.SpellName, S.SpellIcon, S.Place
local function Circle(parent, _, layerSub)
	return S.Circle(parent, layerSub)
end
local W, H = 920, 520
-- Header: title row, then a row of tabs (room for 7: plan step 1), then the line and the content.
-- 7 Dec 2026: 8 slots (Extras became a tab). Layout D's column: 96 + 8 x 46 + 4 sub-tabs x 30 = 584 of 600 px.
local TAB_Y, LINE_Y, TOP_Y, TAB_SLOTS = -50, -82, -96, 8
local LEFT_W = 176
-- 20 Nov 2026, layout D (Rob via sparring: "Ik ga toch voor d", then "Ja" to the plan with an old/new switch): the tabs
-- as a column of tall buttons on the RIGHT (idea from CharacterScape; no code of it: no licence found), the window
-- 1100x600 so the content keeps its width (708 instead of 700) and gains 80 px. Every page ends RIGHT_PAD from the
-- right edge: 16 in the old layout, 16 + the tab column + 12 in the new one. Set in Build() from the switch, so a
-- change needs a /reload (the window is built once). Mockups: Temp\claude\find_mockups\D_*.png.
local NEW_LAYOUT, RIGHT_PAD = false, 16
local VTAB_W, VTAB_H, VTAB_STEP, VSUB_H, VSUB_STEP, VSUB_IN = 160, 40, 46, 26, 30, 18

--- Layout D on (default) or the old tabs-on-top layout (Quiet helpers; takes effect after /reload).
function ns.IsForeverNewLayout()
	return not (type(ns.db) == "table" and ns.db.foreverOldLayout == true)
end

function ns.SetForeverNewLayout(on)
	if type(ns.db) ~= "table" then
		return
	end
	-- plain branches (lint [29])
	if on then
		ns.db.foreverOldLayout = nil
	else
		ns.db.foreverOldLayout = true
	end
	print("|cffffcc00Midnight Helper:|r " .. ns:L("FOV_LAYOUT_RELOAD"))
end

local win

--- Coins with their icons. 18 Nov 2026 (site chat on Rob's screenshots: "Gold: 314" for 3 silver 14 copper, and
--- "Costs 10"): this file used the global GetCoinTextureString, which Forever does not have (ForeverQuestHint.lua
--- found that on 10 Nov), so the raw copper number was shown. Same order as the other Forever modules.
--- 18 Nov 2026 (later, Rob: "ja laat alle 3 zien"): always gold, silver and copper with their coins (S.Money).
local function Money(c)
	return S.Money(c)
end

--------------------------------------------------------------------------------
-- Data: what the cards say (nothing new is measured here)
--------------------------------------------------------------------------------

local nowSig -- the Do this now lines the Now page last drew (ns.ForeverDoNowSig)
local nowWhy = "not checked yet"

--- The "do this now" items, most important first: { title, what, place, go, goLabel, kind, tip }.
--- 17 Nov 2026 (product plan step 2, Rob: "ja doe maar"): the list is ForeverDoNow's own Collect() — the small "Do this
--- now" window and this card say the same, line for line. Only the trainer and the class quest get richer parts here
--- (title, what, place on its own line); every other line is the window's sentence with the window's action.
local function NowItems()
	local items = {}
	local level = UnitLevel and UnitLevel("player") or 1
	local okI, info = false, nil
	if ns.ForeverDoNowCollect then
		okI, info = pcall(ns.ForeverDoNowCollect)
	end
	if not (okI and type(info) == "table" and type(info.items) == "table") then
		return items
	end
	nowSig = ns.ForeverDoNowSig and ns.ForeverDoNowSig(info) or nil -- what the card shows now (see ForeverOverviewNowChanged)
	local Act = ns.ForeverDoNowAct or function() end -- shared with the window's short version (ForeverDoNow.lua)
	local rich = {}
	local r = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(level)
	if r and #r.now > 0 then
		local npc
		if ns.ForeverTrainerNearestNpc then
			local _, nm = ns.ForeverTrainerNearestNpc()
			npc = nm
		end
		local money = Money(r.total or 0)
		rich.trainer = {
			kind = "trainer",
			icon = "trainer", -- 14 Dec 2026: Rob's icon in front of the title (ns.ForeverDoNowIcon)
			title = (#r.now == 1 and ns:L("FOV_TRAINER_ONE_FMT") or ns:L("FOV_TRAINER_MANY_FMT")):format(#r.now,
				npc or ns:L("FOV_YOUR_TRAINER")),
			what = ns:L("FOV_COST_FMT"):format(money),
			place = ns.ForeverTrainerNearestText and ns.ForeverTrainerNearestText() or nil,
			go = ns.ForeverTrainerGo,
			page = "trainer", -- the card's "Details" button (step 3)
		}
	end
	local okC, cq = false, nil
	if ns.ForeverClassQuestNowParts then
		okC, cq = pcall(ns.ForeverClassQuestNowParts)
	end
	if okC and type(cq) == "table" then
		local what = cq.what
		if not what and cq.npc then
			what = (cq.kind == "turn" and ns:L("FOV_CQ_TURN_FMT") or ns:L("FOV_CQ_GET_FMT")):format(cq.npc)
		end
		-- 27 Dec 2026: the ! above the giver can be hidden for a low-level quest (ForeverClassQuests.lua, HiddenLine)
		if cq.hidden then
			what = (what and (what .. "\n") or "") .. cq.hidden
		end
		rich.classquest = {
			kind = "classquest",
			-- 6 Dec 2026: a chain for every class (Cozy Sleeping Bag) is not a class quest
			title = ns:L(cq.general and "FCQ_GEN_TITLE_FMT" or "FOV_CQ_TITLE_FMT"):format(cq.chain or "?"),
			what = what,
			place = Place(cq.zone, cq.x, cq.y),
			go = cq.zone and ns.ForeverClassQuestGo or nil,
			item = cq.item, need = cq.need, -- a collect step: the item's own tooltip on hover (26 Nov 2026)
		}
	end
	-- To-dos first (in the window's order), then the tips.
	for pass = 1, 2 do
		for _, it in ipairs(info.items) do
			if (pass == 1) == (not it.tip) then
				if rich[it.kind] then
					items[#items + 1] = rich[it.kind]
					rich[it.kind] = nil
				elseif not (it.kind == "trainer" or it.kind == "classquest") then
					local go, label = Act(it.kind, it.key)
					-- what = a small line under the title (12 Dec 2026: the weapon skills you may skip).
					items[#items + 1] = { kind = it.tip and "tip" or it.kind, title = it.text, go = go, goLabel = label,
						spells = it.spells, what = it.sub, icon = it.kind,
						-- 16 Dec 2026 (Rob: "ja", Legacy advice): which perk first, tooltip only (ForeverLegacy.lua).
						advice = it.kind == "legacy" and ns.ForeverLegacyAdvice and ns.ForeverLegacyAdvice() or nil }
				end
			end
		end
	end
	return items
end

--- Trainer spells above your level, up to `ahead` levels on: { { id, l, name }, … } by level, one per name.
local function Upcoming(ahead)
	local level = UnitLevel and UnitLevel("player") or 1
	local r = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(level + ahead)
	local out, seen = {}, {}
	for _, e in ipairs(r and r.now or {}) do
		if e.l > level then
			local nm = SpellName(e.id)
			-- A spell you already know comes as a stronger rank: say which (the client's own subtext), as "Do this now"
			-- does (ForeverDoNow.lua, 12 Nov 2026). Sparring saw "Seal of Righteousness" at 18 on a paladin who has it.
			-- Round 4: the rank goes on the second line ("level 18 · Rank 3"), the name alone was already cut off.
			local rank
			if nm and ns.ForeverKnownSpell and e.n and ns.ForeverKnownSpell(e.n) and C_Spell and C_Spell.GetSpellSubtext then
				local okR, r = pcall(C_Spell.GetSpellSubtext, e.id)
				if okR and type(r) == "string" and r ~= "" and not (issecretvalue and issecretvalue(r)) then
					rank = r
				end
			end
			local k = nm and (nm .. "|" .. (rank or ""))
			if k and not seen[k] then
				seen[k] = true
				out[#out + 1] = { id = e.id, l = e.l, name = nm, rank = rank }
			end
		end
	end
	table.sort(out, function(a, b)
		if a.l ~= b.l then
			return a.l < b.l
		end
		return a.name < b.name
	end)
	return out
end

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------
-- The tabs of the product plan (docs/forever/OVERZICHT_PRODUCT_PLAN_2026-11-17.md): Now, Your class, Find, Professions,
-- Dungeons & group, Keys & macros, Characters. A tab with `page` opens that page; a tab with `group` opens the page
-- of that group you saw last, and the group's pages get a small switch row on top (SUB_ROWS below).
-- Step 4 (17 Nov 2026): How you play, Class quests and Camping became one tab "Your class" (the plan's "Je class"),
-- so seven tabs fit; Legacy keeps its own tab until step 8 moves it to Characters.
local TABS = {
	{ key = "FOV_TAB_NOW", tip = "FOV_TIP_TAB_NOW", page = "now" },
	{ key = "FOV_TAB_CLASS", tip = "FOV_TIP_TAB_CLASS", group = "class" },
	-- 7 Dec 2026 (Rob via Sparring 07-12: "Ja, de [Extras] krijgt een eigen tabblad, en ik volg jouw advies waar je hem
	-- neerzet"): Extras was a page under Your class; he looked for it as a tab. Bags and a mount are not class things.
	{ key = "FOV_TAB_EXTRAS", tip = "FOV_TIP_TAB_EXTRAS", page = "extras" },
	{ key = "FOV_TAB_FIND", tip = "FOV_TIP_TAB_FIND", page = "find" },
	{ key = "FOV_TAB_PROFS", tip = "FOV_TIP_TAB_PROFS", page = "profs" },
	{ key = "FOV_TAB_DUNG", tip = "FOV_TIP_TAB_DUNG", page = "dungeons" },
	{ key = "FOV_TAB_KEYS", tip = "FOV_TIP_TAB_KEYS", page = "keys" },
	-- Step 8: Legacy moved under Characters (with "This week").
	{ key = "FOV_TAB_CHARS", tip = "FOV_TIP_TAB_CHARS", group = "chars" },
	-- 12 Dec 2026 (Rob via Sparring 12-12: "Tab in het MH-venster"): Questions, Midnight and Forever (Modules/Faq.lua).
	{ key = "TAB_FAQ", tip = "FOV_TIP_TAB_FAQ", page = "faq" },
}
local GROUPS = {
	class = {
		{ page = "play", key = "FOV_TAB_PLAY", tip = "FOV_TIP_TAB_PLAY" },
		{ page = "talents", key = "FTALENT_BTN", tip = "FTPAGE_TIP" }, -- 27 Dec 2026 (BuildTalentsPage)
		{ page = "cq", key = "FOV_TAB_CQ", tip = "FOV_TIP_TAB_CQ" },
		{ page = "camp", key = "FOV_TAB_CAMP", tip = "FOV_TIP_TAB_CAMP" },
		-- (6 Dec 2026, "optie A": Extras sat here; since 7 Dec it is a tab of its own, see TABS)
	},
	chars = {
		{ page = "chars", key = "FCHARS_TITLE", tip = "FOV_TIP_SUB_CHARS" },
		{ page = "legacy", key = "FOV_TAB_LEGACY", tip = "FOV_TIP_TAB_LEGACY" },
		{ page = "week", key = "FOV_SUB_WEEK", tip = "FOV_TIP_CARD_WEEK" },
		-- 18 Nov 2026 (Rob via sparring: "2 Nu"): reputations and currencies (ForeverLegacy.lua ForeverRepViews).
		{ page = "rep", key = "FOV_SUB_REP", tip = "FOV_TIP_SUB_REP" },
		-- 31 Dec 2026 (Rob via Sparring 31-12: "1 en 3 ja"): what to do when you just reached 60 (ForeverLevel60.lua).
		{ page = "l60", key = "FL60_TAB", tip = "FL60_TIP" },
	},
	-- The gear (no tab of its own): quiet helpers, the tools that had only the old window, and every command. Since
	-- 17 Nov 2026 the old window is gone in Forever (Rob: "het oude venster moet dan in principe niet meer terugkomen").
	gear = {
		{ page = "quiet", key = "FOV_SUB_QUIET", tip = "FOV_TIP_CARD_QUIET" },
		{ page = "tools", key = "FOV_SUB_TOOLS", tip = "FOV_TIP_SUB_TOOLS" },
		{ page = "cmds", key = "CMDLIST_TITLE", tip = "FOV_TIP_SUB_CMDS" },
		-- 28 Nov 2026 (Rob via Sparring: "beide ja"): one short explanation per Forever system (BuildWiwPage).
		{ page = "wiw", key = "FOV_SUB_WIW", tip = "FOV_TIP_SUB_WIW" },
	},
}
local PAGE_GROUP = {}
-- The name of each page as its tab or switch shows it (the "Back" tooltip says where it goes).
local PAGE_LABEL = {}
for _, t in ipairs(TABS) do
	if t.page then
		PAGE_LABEL[t.page] = t.key
	end
end
for g, list in pairs(GROUPS) do
	for _, p in ipairs(list) do
		PAGE_GROUP[p.page] = g
		PAGE_LABEL[p.page] = p.key
	end
end
-- Pages in a group start lower: their switch row sits at TOP_Y.
local SUB_TOP = TOP_Y - 30

local PATH_NODES = 4
local CQP_ROW_H = 74

--- Class quests page (step 2 of the house style, 17 Nov 2026): one card, a scrolling list of every class quest of
--- this character with level, spell icon, state chip, the next step, the place and its own "Show the way" button.
--- Built with the window (not on first click): DialogPopup wraps the scroll frame's wheel on show, so Shift+wheel
--- keeps resizing the window over the list.
local function BuildClassQuestPage(f, x0, rightW)
	local page = f.pages.cq
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns:L("FOV_LABEL_CQ_LIST"), "FOV_TIP_CARD_CQ")
	card.count = Text(card, "head2", 12, A.dim)
	card.count:SetPoint("TOPRIGHT", -16, -12)
	card.count:SetJustifyH("RIGHT")
	card.intro = Text(card, "text", 13, A.dim)
	card.intro:SetPoint("TOPLEFT", 14, -54)
	card.intro:SetPoint("RIGHT", -14, 0)
	card.intro:SetText(ns:L("FOV_CQP_INTRO"))
	-- 1 Jan 2027: every class quest off for this character (also "Skip all" on the card); the list stays readable.
	local skip = CreateFrame("CheckButton", nil, card, "UICheckButtonTemplate")
	skip:SetSize(22, 22)
	skip:SetPoint("TOPLEFT", 11, -28)
	local skipText = Text(card, "textB", 13)
	skipText:SetPoint("LEFT", skip, "RIGHT", 2, 0)
	skipText:SetText(ns:L("FCQ_SKIP_SW"))
	skip.words = skipText
	skip:SetScript("OnClick", function(self)
		ns.ForeverCQSetAllOff(self:GetChecked() and true or false, "page")
	end)
	skip:SetScript("OnEnter", function(self)
		ns.ForeverCQSkipTip(self)
	end)
	skip:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	card.skip = skip
	local sf, child = S.Scroll(card, 78, 8, CQP_ROW_H)
	child:SetWidth(rightW - 30)
	card.sf, card.child, card.rows = sf, child, {}
	f.cqPage = card
end

--- One row of the Class quests page (made when needed).
local function ClassQuestRow(card, i)
	local row = card.rows[i]
	if row then
		return row
	end
	local child = card.child
	row = CreateFrame("Frame", nil, child)
	row:SetHeight(CQP_ROW_H - 6)
	row:SetPoint("TOPLEFT", 0, -(i - 1) * CQP_ROW_H)
	row:SetPoint("RIGHT", child, "RIGHT", 0, 0)
	local sep = row:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 6, -3)
	sep:SetPoint("BOTTOMRIGHT", 0, -3)
	row.ring = Circle(row, nil, 2)
	row.ring:SetSize(34, 34)
	row.ring:SetPoint("TOPLEFT", 8, -4)
	row.dot = Circle(row, nil, 3)
	row.dot:SetSize(30, 30)
	row.dot:SetPoint("CENTER", row.ring)
	row.dot:SetColorTexture(0.10, 0.08, 0.06, 1)
	row.num = Text(row, "head", 15)
	row.num:SetPoint("CENTER", row.ring, "CENTER", 0, 0)
	row.num:SetJustifyH("CENTER")
	row.levelTip = HoverOver(row, row.ring)
	row.icon = SpellButton(row, 26)
	row.icon:SetPoint("TOPLEFT", row.ring, "TOPRIGHT", 10, -4)
	row.go = Button(row, 132)
	row.go:SetPoint("RIGHT", -8, 0)
	row.go:SetLabel(ns:L("FOV_GO"))
	Tip(row.go, ns:L("FOV_GO"), ns:L("FOV_TIP_GO"))
	row.chip = Tip(S.Chip(row, "", nil, 64))
	row.chip:SetPoint("TOPRIGHT", row, "TOPRIGHT", -(8 + 132 + 12), -4)
	row.name = Text(row, "head", 17)
	row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 10, 2)
	row.name:SetPoint("RIGHT", row.chip, "LEFT", -8, 0)
	row.name:SetWordWrap(false)
	row.what = Text(row, "text", 13)
	row.what:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -2)
	row.what:SetPoint("RIGHT", row.go, "LEFT", -12, 0)
	if row.what.SetMaxLines then
		row.what:SetMaxLines(2)
	end
	row.place = Text(row, "text", 12, A.dim)
	row.place:SetPoint("TOPLEFT", row.what, "BOTTOMLEFT", 0, -2)
	row.place:SetPoint("RIGHT", row.go, "LEFT", -12, 0)
	row.place:SetWordWrap(false)
	-- The full name and step on hover (a long chain name is cut to one line).
	row.hover = HoverOver(row, row.name)
	-- 19 Nov 2026: the step line shows the quest's own tooltip (tipLink "quest:<id>"; our text when the client has none).
	row.questHover = HoverOver(row, row.what)
	card.rows[i] = row
	return row
end

local INFO_ROWS = 6

--- Camping and Legacy pages (step 3, 17 Nov 2026): left a card with what MH can read now (one row per reading, a chip
--- yes / no / ? or a number) and below it what that means for you; right the explanation card (the same text as in
--- How you play, in the client's language), scrolling.
local function BuildInfoPage(f, key, x0, rightW, labelKey, tipKey, howKey)
	local page = f.pages[key]
	local stW = math.floor(rightW * 0.40)
	local st = Card(page)
	st:SetPoint("TOPLEFT", f, "TOPLEFT", x0, PAGE_GROUP[key] and SUB_TOP or TOP_Y)
	st:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	st:SetWidth(stW)
	st.label = Label(st, ns:L(labelKey), tipKey)
	st.rows = {}
	for i = 1, INFO_ROWS do
		local row = CreateFrame("Frame", nil, st)
		row:SetHeight(30)
		row:SetPoint("TOPLEFT", 14, -34 - (i - 1) * 32)
		row:SetPoint("RIGHT", -14, 0)
		local sep = row:CreateTexture(nil, "ARTWORK")
		sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
		sep:SetHeight(1)
		sep:SetPoint("BOTTOMLEFT")
		sep:SetPoint("BOTTOMRIGHT")
		row.name = Text(row, "textB", 14)
		row.name:SetPoint("LEFT")
		row.name:SetPoint("RIGHT", -78, 0)
		row.name:SetWordWrap(false)
		row.chip = Tip(S.Chip(row, "", nil, 70))
		row.chip:SetPoint("RIGHT")
		row.hover = HoverOver(row, row.name)
		st.rows[i] = row
	end
	st.what = Text(st, "head", 17)
	st.what:SetPoint("TOPLEFT", 14, -34 - INFO_ROWS * 32 - 10)
	st.what:SetPoint("RIGHT", -14, 0)
	st.why = Text(st, "text", 12, A.dim)
	st.why:SetPoint("TOPLEFT", st.what, "BOTTOMLEFT", 0, -6)
	st.why:SetPoint("RIGHT", -14, 0)
	local how = Card(page)
	how:SetPoint("TOPLEFT", st, "TOPRIGHT", 12, 0)
	how:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	how.label = Label(how, ns:L(howKey), "FOV_TIP_CARD_HOW")
	how.sf, how.child = S.Scroll(how, 34, 10, 40)
	how.text = Text(how.child, "text", 14)
	how.text:SetPoint("TOPLEFT", 6, 0)
	how.text:SetPoint("RIGHT", how.child, "RIGHT", -6, 0)
	if how.text.SetSpacing then
		how.text:SetSpacing(3)
	end
	page.status, page.how = st, how
end

--- Fill one row of an info page: name (with a tooltip), chip text and colour, chip tooltip.
local function InfoRow(row, name, tipBody, chipText, col, chipTip)
	row.name:SetText(name)
	row.hover.tipTitle, row.hover.tipBody = name, tipBody
	row.chip.t:SetText(chipText)
	row.chip:SetColor(col[1], col[2], col[3])
	row.chip.tipTitle, row.chip.tipBody = chipText, chipTip
	row:Show()
end

local NOW_ROW_H = 46

--- One row of the "Do this now" list under the main line (made when needed).
local function NowRow(card, i)
	local row = card.more[i]
	if row then
		return row
	end
	row = CreateFrame("Frame", nil, card.child)
	row:SetHeight(NOW_ROW_H - 4) -- room for a three-line tip
	row:SetPoint("TOPLEFT", 6, -(i - 1) * NOW_ROW_H - 4)
	row:SetPoint("RIGHT", card.child, "RIGHT", -2, 0)
	local sep = row:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("TOPLEFT", 0, 3)
	sep:SetPoint("TOPRIGHT", 0, 3)
	-- A fixed width (not a RIGHT anchor): the row's height is measured from the text right away, before the frame
	-- layout is done (the first opening).
	row.text = Text(row, "textB", 13, A.text)
	row.text:SetPoint("TOPLEFT")
	row.text:SetWidth(card.textW)
	row.sub = Text(row, "text", 11, A.dim)
	row.sub:SetPoint("TOPLEFT", row.text, "BOTTOMLEFT", 0, -1)
	row.sub:SetWidth(card.textW)
	row.sub:SetWordWrap(false)
	row.hover = HoverOver(row, row.text)
	row.hover:SetPoint("BOTTOMRIGHT", row.sub, "BOTTOMRIGHT")
	row.go = Button(row, 92)
	row.go:SetHeight(20)
	row.go:SetPoint("RIGHT")
	row.go:SetLabel(ns:L("FOV_GO_SHORT"))
	Tip(row.go)
	card.more[i] = row
	return row
end

local TR_ROW_H = 34

--- Trainer page (product plan step 3): what your class trainer teaches you now, with its price and the key it gets on
--- MH's key block; then what needs an earlier spell first, and the next level. Data: ns.ForeverTrainerPageData
--- (ForeverTrainer.lua, the same as the trainer window). Opened from the Now card's "Details" and on a level-up.
local function BuildTrainerPage(f, x0, rightW)
	local page = f.pages.trainer
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, TOP_Y)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns:L("FOV_LABEL_TRAINER"), "FOV_TIP_CARD_TRAINER")
	card.go = Button(card, 130)
	card.go:SetHeight(22)
	card.go:SetPoint("TOPRIGHT", -12, -8)
	card.go:SetLabel(ns:L("FOV_GO"))
	Tip(card.go, ns:L("FOV_GO"), ns:L("FOV_TIP_GO"))
	card.go:SetScript("OnClick", function()
		if ns.ForeverTrainerGo then
			ns.ForeverTrainerGo()
		end
	end)
	-- Step 4: every trainer of your class (and the profession trainers) is one click away on the Find tab.
	card.find = Button(card, 120)
	card.find:SetHeight(22)
	card.find:SetPoint("RIGHT", card.go, "LEFT", -6, 0)
	card.find:SetLabel(ns:L("FOV_TR_FIND_BTN"))
	Tip(card.find, ns:L("FOV_TR_FIND_BTN"), ns:L("FOV_TIP_TR_FIND"))
	card.find:SetScript("OnClick", function()
		ns.ShowForeverFind("class")
	end)
	card.money = Text(card, "head2", 15, A.text)
	card.money:SetPoint("TOPLEFT", 14, -32)
	card.money:SetPoint("RIGHT", card.go, "LEFT", -10, 0)
	card.where = Text(card, "text", 12, A.dim)
	card.where:SetPoint("TOPLEFT", card.money, "BOTTOMLEFT", 0, -3)
	card.where:SetPoint("RIGHT", -14, 0)
	card.where:SetWordWrap(false)
	card.sf, card.child = S.Scroll(card, 74, 8, TR_ROW_H * 2)
	card.rows = {}
	page.card = card
end

--- One row of the trainer page: a heading, a spell (icon, name, rank, price, key) or a plain line.
local function TrainerRow(card, i)
	local row = card.rows[i]
	if row then
		return row
	end
	row = CreateFrame("Frame", nil, card.child)
	row:SetHeight(TR_ROW_H - 2)
	row:SetPoint("TOPLEFT", 6, -(i - 1) * TR_ROW_H)
	row:SetPoint("RIGHT", card.child, "RIGHT", -2, 0)
	row.icon = SpellButton(row, 26)
	row.icon:SetPoint("LEFT", 0, 0)
	row.chip = Tip(S.Chip(row, "", nil, 96))
	row.chip:SetPoint("RIGHT", -4, 0)
	row.cost = Text(row, "text", 13, A.dim)
	row.cost:SetPoint("RIGHT", row.chip, "LEFT", -12, 0)
	row.cost:SetJustifyH("RIGHT")
	row.cost:SetWidth(110)
	row.name = Text(row, "textB", 15)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 10, 0)
	row.name:SetPoint("RIGHT", row.cost, "LEFT", -8, 0)
	row.name:SetWordWrap(false)
	row.head = Text(row, "head2", 14, A.label)
	row.head:SetPoint("LEFT", 0, -2)
	row.head:SetPoint("RIGHT", 0, 0)
	row.line = Text(row, "text", 13, A.text)
	row.line:SetPoint("LEFT", 0, 0)
	row.line:SetPoint("RIGHT", 0, 0)
	if row.line.SetMaxLines then
		row.line:SetMaxLines(2)
	end
	row.hover = HoverOver(row, row.name)
	card.rows[i] = row
	return row
end

local FIND_ITEM_H = 20

--- Find page (product plan step 4, 17 Nov 2026; Rob: "ja ga maar door met 4 tot en met 9"): one place for every
--- "where is …" — your class trainer, the profession trainers, the weapon masters and the shops (tools, General Goods,
--- Trade Supplies). It replaces four windows (ForeverProfTrainers, ForeverVendors, ForeverWeapons and the trainer
--- finder of /mh trainer); their open functions land here. Left: what you can look for (scrolling). Right: the places,
--- nearest first, each with the way there (ForeverTravel.lua) and its own "Show the way" button. Nothing new is
--- measured: the lists are those windows' own (ForeverTrainer/ForeverVendors/ForeverWeapons.lua).
local function BuildFindPage(f, x0, rightW)
	local page = f.pages.find
	local catW = math.floor(rightW * 0.31)
	local cat = Card(page)
	cat:SetPoint("TOPLEFT", f, "TOPLEFT", x0, TOP_Y)
	cat:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	cat:SetWidth(catW)
	cat.label = Label(cat, ns:L("FOV_LABEL_FIND"), "FOV_TIP_CARD_FIND")
	-- 20 Nov 2026 (layout D step 3, mockup D_find.png): "What am I looking for? | Which city?" and a search field above
	-- the list. MH remembers the last choice (ns.db.foreverFindMode), so no switch in Quiet helpers.
	-- 23 Dec 2026 (Rob's screenshot: "What am I lookin..."): shared out by the length of the two texts, not half and half.
	local both = catW - 28
	local len = strlenutf8 or string.len
	local nWhat, nCity = len(ns:L("FOV_FIND_MODE_WHAT")), len(ns:L("FOV_FIND_MODE_CITY"))
	local half = math.floor(both * math.max(0.35, math.min(0.65, nWhat / math.max(1, nWhat + nCity))))
	cat.modeWhat = Button(cat, half)
	cat.modeWhat:SetHeight(22)
	cat.modeWhat:SetPoint("TOPLEFT", 12, -30)
	cat.modeWhat:SetLabel(ns:L("FOV_FIND_MODE_WHAT"))
	Tip(cat.modeWhat, ns:L("FOV_FIND_MODE_WHAT"), ns:L("FOV_TIP_FIND_MODE_WHAT"))
	cat.modeCity = Button(cat, both - half)
	cat.modeCity:SetHeight(22)
	cat.modeCity:SetPoint("LEFT", cat.modeWhat, "RIGHT", 4, 0)
	cat.modeCity:SetLabel(ns:L("FOV_FIND_MODE_CITY"))
	Tip(cat.modeCity, ns:L("FOV_FIND_MODE_CITY"), ns:L("FOV_TIP_FIND_MODE_CITY"))
	local function SetMode(m)
		ns.db = ns.db or {}
		ns.db.foreverFindMode = m
		f.findScrolled = nil
		ns.ForeverOverviewFill()
	end
	cat.modeWhat:SetScript("OnClick", function()
		SetMode(nil)
	end)
	cat.modeCity:SetScript("OnClick", function()
		SetMode("city")
	end)
	local box = CreateFrame("EditBox", nil, cat, "InputBoxTemplate")
	box:SetHeight(20)
	box:SetPoint("TOPLEFT", 20, -58)
	box:SetPoint("RIGHT", cat, "RIGHT", -14, 0)
	box:SetAutoFocus(false)
	box:SetScript("OnTextChanged", function()
		ns.ForeverOverviewFill(true)
	end)
	box:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
	end)
	box.ph = Text(box, "text", 12, A.later)
	box.ph:SetPoint("LEFT", 2, 0)
	box.ph:SetText(ns:L("FOV_FIND_SEARCH"))
	box:SetScript("OnEditFocusGained", function(self)
		self.ph:Hide()
	end)
	box:SetScript("OnEditFocusLost", function(self)
		if (self:GetText() or "") == "" then
			self.ph:Show()
		end
	end)
	cat.search = box
	cat.sf, cat.child = S.Scroll(cat, 86, 8, FIND_ITEM_H * 3)
	cat.child:SetWidth(catW - 22)
	cat.items = {}
	local list = Card(page)
	list:SetPoint("TOPLEFT", cat, "TOPRIGHT", 12, 0)
	list:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	list.label = Label(list, "", "FOV_TIP_CARD_FIND_LIST")
	list.act = Button(list, 130)
	list.act:SetHeight(22)
	list.act:SetPoint("TOPRIGHT", -12, -8)
	Tip(list.act)
	list.head = Text(list, "head2", 15, A.text)
	list.head:SetPoint("TOPLEFT", 14, -34)
	list.head:SetPoint("RIGHT", -14, 0)
	list.head:SetWordWrap(false)
	list.sub = Text(list, "text", 12, A.dim)
	list.sub:SetPoint("TOPLEFT", list.head, "BOTTOMLEFT", 0, -3)
	list.sub:SetPoint("RIGHT", -14, 0)
	if list.sub.SetMaxLines then
		list.sub:SetMaxLines(3)
	end
	list.hint = Text(list, "text", 11, A.later)
	list.hint:SetPoint("BOTTOMLEFT", 14, 10)
	list.hint:SetPoint("RIGHT", -14, 0)
	if list.hint.SetMaxLines then
		list.hint:SetMaxLines(2)
	end
	-- The scrolling list starts under the head and up to three sub lines; the hint keeps the bottom 40 px.
	list.sf, list.child = S.Scroll(list, 102, 40, 60)
	list.rowW = (rightW - catW - 12) - 22 - 8
	list.child:SetWidth(list.rowW)
	list.rows = {}
	page.cat, page.list = cat, list
end

--- One entry of the "what are you looking for" list: a heading or a clickable line.
local function FindItem(cat, i)
	local b = cat.items[i]
	if b then
		return b
	end
	b = CreateFrame("Button", nil, cat.child)
	b:SetHeight(FIND_ITEM_H - 1)
	b:SetPoint("TOPLEFT", 4, -(i - 1) * FIND_ITEM_H)
	b:SetPoint("RIGHT", cat.child, "RIGHT", -2, 0)
	b.bg = b:CreateTexture(nil, "BACKGROUND")
	b.bg:SetAllPoints()
	b.t = Text(b, "textB", 13)
	b.t:SetPoint("LEFT", 4, 0)
	b.t:SetPoint("RIGHT", -2, 0)
	b.t:SetWordWrap(false)
	b:SetScript("OnEnter", function(self)
		if self.sel then
			local r, g, bl = Accent()
			self.t:SetTextColor(r, g, bl)
		end
		-- 19 Nov 2026 (tooltips, Rob: "Op beide vragen ja"): a tool or a weapon skill shows the game's own tooltip
		-- (tipLink "item:<id>" / "spell:<id>"), our line under it; nothing readable → our own text as before.
		if self.tipLink then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, self.tipLink)
			if ok and (GameTooltip:NumLines() or 0) > 0 then
				if self.tipBody then
					GameTooltip:AddLine(" ")
					GameTooltip:AddLine(self.tipBody, 0.6, 0.8, 1, true)
				end
				GameTooltip:Show()
				return
			end
		end
		if self.tipBody then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self.tipTitle or "", 1, 0.82, 0, 1, true)
			GameTooltip:AddLine(self.tipBody, 1, 1, 1, true)
			GameTooltip:Show()
		else
			GameTooltip:Hide()
		end
	end)
	b:SetScript("OnLeave", function(self)
		self.t:SetTextColor(self.col[1], self.col[2], self.col[3])
		GameTooltip:Hide()
	end)
	b.col = A.text
	cat.items[i] = b
	return b
end

--- One place on the Find page: name (+ the NPC's subtitle), zone · distance, the way there, and a button.
local function FindRow(list, i)
	local r = list.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, list.child)
	r:SetWidth(list.rowW)
	local sep = r:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 0, 0)
	sep:SetPoint("BOTTOMRIGHT", 0, 0)
	r.go = Button(r, 124)
	r.go:SetHeight(22)
	r.go:SetPoint("TOPRIGHT", -2, -4)
	r.go:SetLabel(ns:L("FOV_GO"))
	Tip(r.go, ns:L("FOV_GO"), ns:L("FOV_TIP_GO"))
	r.name = Text(r, "textB", 15)
	r.name:SetPoint("TOPLEFT", 4, -4)
	r.name:SetPoint("RIGHT", r.go, "LEFT", -10, 0)
	r.name:SetWordWrap(false)
	r.info = Text(r, "text", 12, A.dim)
	r.info:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
	r.info:SetPoint("RIGHT", r.go, "LEFT", -10, 0)
	r.info:SetWordWrap(false)
	r.route = Text(r, "text", 12, A.gold)
	r.route:SetPoint("TOPLEFT", r.info, "BOTTOMLEFT", 0, -3)
	r.route:SetWidth(list.rowW - 8)
	r.hover = HoverOver(r, r.name)
	-- A rare's row: the rare turning beside the window while the mouse is on its name (ForeverRares.lua, 26 Nov 2026).
	r.hover:HookScript("OnEnter", function(self)
		if self.npc and ns.ForeverRareModelHover then
			ns.ForeverRareModelHover(self, self.npc, self.npcName)
		end
	end)
	r.hover:HookScript("OnLeave", function()
		if ns.ForeverRareModelHover then
			ns.ForeverRareModelHover(nil, nil)
		end
	end)
	r:HookScript("OnHide", function()
		if r.hover.npc and ns.ForeverRareModelHover then
			ns.ForeverRareModelHover(nil, nil)
		end
	end)
	list.rows[i] = r
	return r
end

--- Keys & macros page (product plan step 5, 17 Nov 2026): left the three doors of "Your keys" (KeysHub.lua: key block,
--- which spells you press, your keyboard) and three switches (mouseover on the key block, the orange edge on an old
--- rank, offering the MH bar layout on a new character); right the handy macros (ForeverMacros.lua) with Make / Update
--- and Free key, the same rows as that window. The key block itself stays a window of its own (plan).
local KEY_DOORS = {
	{ btn = "KEYSHUB_BLOCK_BTN", desc = "KEYSHUB_BLOCK_DESC", fn = function()
		if ns.ShowKeyBlock then
			ns.ShowKeyBlock()
		end
	end },
	{ btn = "KEYSHUB_PRESSES_BTN", desc = "KEYSHUB_PRESSES_DESC", presses = true, fn = function()
		if ns.KeyPressesCommand then
			ns.KeyPressesCommand(nil)
		end
	end },
	{ btn = "KEYSHUB_KEYBOARD_BTN", desc = "KEYSHUB_KEYBOARD_DESC", fn = function()
		if ns.ShowKeysKeyboard then
			ns.ShowKeysKeyboard(nil)
		end
	end },
	-- 19 Nov 2026 (Rob via sparring: "Op beide vragen ja"): the rank choice window, findable beside the old-rank switch.
	{ btn = "FRANK_CHOOSE_TITLE", desc = "FRANK_CHOOSE_DESC", fn = function()
		if ns.ShowForeverRanks then
			ns.ShowForeverRanks()
		end
	end },
}
local KEY_SWITCHES = {
	{ title = "FOV_KEYS_SW_MO", tip = "FOV_TIP_KEYS_SW_MO",
		get = function() return ns.IsForeverMouseoverOn and ns.IsForeverMouseoverOn() end,
		set = function(on)
			if ns.ForeverMouseoverSlash then
				ns.ForeverMouseoverSlash(on and "on" or "off")
			end
		end },
	-- 27 Nov 2026 (Rob: "... en dan ga ik uit beervorm" → "akkoord"): caster keys do nothing in Bear/Cat (ForeverBlock.lua).
	{ title = "FBLOCK_FG_SW", tip = "FBLOCK_FG_SW_DESC",
		get = function() return ns.IsForeverFormGuardOn and ns.IsForeverFormGuardOn() end,
		set = function(on)
			if ns.SetForeverFormGuard then
				ns.SetForeverFormGuard(on)
			end
		end },
	-- 27 Nov 2026: the Rogue's Evasion, Blade Flurry and Adrenaline Rush do nothing in Stealth (ForeverBlock.lua def.guard).
	{ title = "FBLOCK_SG_SW", tip = "FBLOCK_SG_SW_DESC",
		get = function() return ns.IsForeverStealthGuardOn and ns.IsForeverStealthGuardOn() end,
		set = function(on)
			if ns.SetForeverStealthGuard then
				ns.SetForeverStealthGuard(on)
			end
		end },
	-- 28 Nov 2026: keys that swap when you learn a better spell (ForeverBlock.lua SwapOn; the Hunter's Mark / Auto Shot).
	{ title = "FBLOCK_SWAP_SW", tip = "FBLOCK_SWAP_SW_DESC",
		get = function() return ns.IsForeverKeySwapOn and ns.IsForeverKeySwapOn() end,
		set = function(on)
			if ns.SetForeverKeySwap then
				ns.SetForeverKeySwap(on)
			end
		end },
	-- 28 Nov 2026 (Rob: "Ja, tegen het schermpje en eerst het schermpje."): the small order panel (ForeverHowToPlay.lua).
	{ title = "FORDER_SW", tip = "FORDER_SW_DESC",
		get = function() return ns.IsForeverOrderPanelOn and ns.IsForeverOrderPanelOn() end,
		set = function(on)
			if ns.SetForeverOrderPanel then
				ns.SetForeverOrderPanel(on)
			end
		end },
	{ title = "FORDER_LOCK_SW", tip = "FORDER_LOCK_SW_DESC",
		get = function() return ns.IsForeverOrderPanelLocked and ns.IsForeverOrderPanelLocked() end,
		set = function(on)
			if ns.SetForeverOrderPanelLocked then
				ns.SetForeverOrderPanelLocked(on)
			end
		end },
	-- 4 Dec 2026 (Rob via Sparring 04-12: "Eventueel met de opties om ze te kunnen verbergen"): the role buttons on the
	-- order panel (Druid, Priest, Paladin, Shaman), on by default.
	{ title = "FORDER_ROLEBTN_SW", tip = "FORDER_ROLEBTN_SW_DESC",
		get = function() return ns.IsForeverOrderRoleButtonsOn and ns.IsForeverOrderRoleButtonsOn() end,
		set = function(on)
			if ns.SetForeverOrderRoleButtons then
				ns.SetForeverOrderRoleButtons(on)
			end
		end },
	{ title = "SET_FOREVER_RANKGLOW_TITLE", tip = "SET_FOREVER_RANKGLOW_DESC",
		get = function() return ns.IsForeverRankGlowOn and ns.IsForeverRankGlowOn() end,
		set = function(on)
			if ns.SetForeverRankGlow then
				ns.SetForeverRankGlow(on)
			end
		end },
	{ title = "SET_FOREVER_BARLAYOUT_TITLE", tip = "SET_FOREVER_BARLAYOUT_DESC",
		get = function() return ns.IsForeverBarLayoutAskOn and ns.IsForeverBarLayoutAskOn() end,
		set = function(on)
			if ns.SetForeverBarLayoutAsk then
				ns.SetForeverBarLayoutAsk(on)
			end
		end },
}

--- 28 Nov 2026: a switch of the list above by its title. Quiet helpers used KEY_SWITCHES[1]/[2]/[3]; every switch added
--- in the middle (27 and 28 Nov) moved them, so "offer the MH bar layout" showed the Rogue's Stealth switch and the
--- old-rank edge the Druid's form switch (found while adding the order panel). By name, that cannot happen again.
local function KeySwitch(title)
	for _, s in ipairs(KEY_SWITCHES) do
		if s.title == title then
			return s
		end
	end
	error("KEY_SWITCHES has no " .. tostring(title))
end

--- A switch row: the setting's name (hover = what it does) and an ON/OFF chip; a click on the chip flips it.
--- def = { title, tip, get, set }. Used on the Keys and Professions tabs (and the gear page later).
local function MakeSwitch(parent, def, w)
	local t = Text(parent, "textB", 13)
	t:SetWidth(w - 60)
	t:SetText(ns:L(def.title))
	local hover = HoverOver(parent, t, ns:L(def.title), ns:L(def.tip))
	local chip = Tip(S.Chip(parent, "", nil, 52), ns:L(def.title), ns:L("FOV_TIP_SWITCH"))
	chip:SetScript("OnMouseUp", function()
		def.set(not def.get())
		-- 23 Dec 2026: the same switch in Settings follows (SettingsWindow.lua).
		if ns.SettingChangedByName then
			ns.SettingChangedByName(def.title)
		end
		ns.ForeverOverviewFill(true)
	end)
	return { text = t, chip = chip, hover = hover, def = def }
end

--- Show the switch's state on its chip; returns the row height its text needs.
local function FillSwitch(s)
	local on = s.def.get() and true or false
	s.chip.t:SetText(ns:L(on and "FOV_SWITCH_ON" or "FOV_SWITCH_OFF"))
	if on then
		local r, g, b = Accent()
		s.chip:SetColor(r, g, b)
	else
		s.chip:SetColor(A.later[1], A.later[2], A.later[3])
	end
	return math.max(22, (s.text:GetStringHeight() or 16) + 8)
end

local function BuildKeysPage(f, x0, rightW)
	local page = f.pages.keys
	local leftW = math.floor(rightW * 0.38)
	local left = Card(page)
	left:SetPoint("TOPLEFT", f, "TOPLEFT", x0, TOP_Y)
	left:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	left:SetWidth(leftW)
	left.label = Label(left, ns.UTF8Upper(ns:L("KEYSHUB_TITLE")), "FOV_TIP_CARD_KEYS")
	left.sf, left.child = S.Scroll(left, 34, 8, 40)
	local innerW = leftW - 22 - 12
	left.child:SetWidth(innerW + 8)
	left.doors = {}
	for i, d in ipairs(KEY_DOORS) do
		local b = Button(left.child, innerW)
		b:SetLabel(ns:L(d.btn))
		Tip(b, ns:L(d.btn), ns:L(d.desc))
		b:SetScript("OnClick", d.fn)
		local t = Text(left.child, "text", 12, A.dim)
		t:SetWidth(innerW)
		left.doors[i] = { btn = b, desc = t, def = d }
	end
	left.swHead = Text(left.child, "head2", 12, A.label)
	left.swHead:SetText(ns.UTF8Upper(ns:L("FOV_KEYS_SWITCHES")))
	left.switches = {}
	for i, s in ipairs(KEY_SWITCHES) do
		left.switches[i] = MakeSwitch(left.child, s, innerW)
	end
	local list = Card(page)
	list:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
	list:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	list.label = Label(list, ns.UTF8Upper(ns:L("FMAC_TITLE")), "FOV_TIP_CARD_MACROS")
	list.sub = Text(list, "text", 12, A.dim)
	list.sub:SetPoint("TOPLEFT", 14, -32)
	list.sub:SetPoint("RIGHT", -14, 0)
	list.sub:SetText(ns:L("FMAC_SUB"))
	list.hint = Text(list, "text", 11, A.later)
	list.hint:SetPoint("BOTTOMLEFT", 14, 12)
	list.hint:SetPoint("RIGHT", -140, 0)
	list.hint:SetText(ns:L("FMAC_HINT"))
	list.undo = Button(list, 120)
	list.undo:SetHeight(22)
	list.undo:SetPoint("BOTTOMRIGHT", -12, 8)
	list.undo:SetLabel(ns:L("FMAC_BTN_UNDO_KEYS"))
	Tip(list.undo, ns:L("FMAC_BTN_UNDO_KEYS"), ns:L("FOV_TIP_UNDO_KEYS"))
	list.undo:SetScript("OnClick", function()
		if ns.ForeverMacroUndoFreedKeys then
			ns.ForeverMacroUndoFreedKeys()
		end
		ns.ForeverOverviewFill(true)
	end)
	list.sf, list.child = S.Scroll(list, 62, 40, 50)
	list.rowW = (rightW - leftW - 12) - 22 - 8
	list.child:SetWidth(list.rowW)
	list.rows = {}
	page.left, page.list = left, list
end

--- One macro row on the Keys page: title, the line under it, Make / Update and Free key.
local function MacroRow(list, i)
	local r = list.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, list.child)
	r:SetWidth(list.rowW)
	local sep = r:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 0, 0)
	sep:SetPoint("BOTTOMRIGHT", 0, 0)
	r.go = Button(r, 96)
	r.go:SetHeight(22)
	r.go:SetPoint("TOPRIGHT", -2, -4)
	Tip(r.go)
	r.free = Button(r, 96)
	r.free:SetHeight(20)
	r.free:SetPoint("TOP", r.go, "BOTTOM", 0, -4)
	r.free:SetLabel(ns:L("FMAC_BTN_FREE"))
	Tip(r.free, ns:L("FMAC_BTN_FREE"), ns:L("FOV_TIP_FREE_KEY"))
	-- 19 Nov 2026 (the macro rest): Copy = the macro text in a box to copy (Ctrl+C), and a chip with where it stands.
	r.copy = Button(r, 96)
	r.copy:SetHeight(20)
	r.copy:SetLabel(ns:L("FMAC_BTN_COPY"))
	Tip(r.copy, ns:L("FMAC_BTN_COPY"), ns:L("FMAC_TIP_COPY"))
	r.chip = Tip(S.Chip(r, "", nil, 70))
	r.chip:SetPoint("TOPRIGHT", r.go, "TOPLEFT", -8, 0)
	r.title = Text(r, "textB", 14)
	r.title:SetPoint("TOPLEFT", 4, -4)
	r.title:SetWidth(list.rowW - 112 - 80)
	r.title:SetWordWrap(false)
	r.info = Text(r, "text", 12, A.dim)
	r.info:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -2)
	r.info:SetWidth(list.rowW - 112)
	list.rows[i] = r
	return r
end

--- Professions page (product plan step 6, 17 Nov 2026): left every profession (yours first, gold, with your skill),
--- right the card of the chosen one (ForeverProfGuide.lua: what it does, main/secondary, tool, pairs, caps, your next
--- rank) with your skill bar, buttons to its trainers and its tool's sellers (Find tab), whether you carry the tool, and
--- at the bottom the three quiet helpers around professions, each with a switch: the "Used for" / "your class can never
--- use" / "needed for a quest" tooltip lines (ReagentUse.lua + ForeverItemTips.lua), the last-tool warnings
--- (ForeverToolGuard.lua) and "where to buy the missing tool" (ForeverVendors.lua).
local PROF_SWITCHES = {
	{ title = "FOV_PROF_SW_USEDFOR", tip = "FOV_TIP_PROF_SW_USEDFOR",
		get = function() return not (ns.db and ns.db.usedForTip == false) end,
		set = function(on)
			if ns.db then
				ns.db.usedForTip = on and true or false
			end
		end },
	{ title = "FOV_PROF_SW_TOOLGUARD", tip = "FOV_TIP_PROF_SW_TOOLGUARD",
		get = function() return ns.IsForeverToolGuardOn and ns.IsForeverToolGuardOn() end,
		set = function(on)
			if ns.SetForeverToolGuard then
				ns.SetForeverToolGuard(on)
			end
		end },
	{ title = "SET_FOREVER_TOOLNEED_TITLE", tip = "SET_FOREVER_TOOLNEED_DESC",
		get = function() return ns.IsForeverToolNeedTipOn and ns.IsForeverToolNeedTipOn() end,
		set = function(on)
			if ns.SetForeverToolNeedTipOn then
				ns.SetForeverToolNeedTipOn(on)
			end
		end },
}
local PROF_ROW_H = 24

local function BuildProfsPage(f, x0, rightW)
	local page = f.pages.profs
	local leftW = math.floor(rightW * 0.32)
	local left = Card(page)
	left:SetPoint("TOPLEFT", f, "TOPLEFT", x0, TOP_Y)
	left:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	left:SetWidth(leftW)
	left.label = Label(left, ns:L("FOV_LABEL_PROFS"), "FOV_TIP_CARD_PROFS")
	left.rows = {}
	-- Every profession plus one: Comprehension for a mage (19 Nov 2026; with a fixed 12 its row was never made, Rob
	-- saw no Comprehension). FillProfsPage places the rows and closes them up when the card is too short.
	for i = 1, math.max(13, #(ns.FOREVER_PROFS or {}) + 1) do
		local b = CreateFrame("Button", nil, left)
		b:SetHeight(PROF_ROW_H - 2)
		b:SetPoint("TOPLEFT", 10, -32 - (i - 1) * PROF_ROW_H)
		b:SetPoint("RIGHT", -10, 0)
		b.bg = b:CreateTexture(nil, "BACKGROUND")
		b.bg:SetAllPoints()
		b.t = Text(b, "textB", 14)
		b.t:SetPoint("LEFT", 4, 0)
		b.t:SetPoint("RIGHT", -60, 0)
		b.t:SetWordWrap(false)
		b.skill = Text(b, "text", 12, A.dim)
		b.skill:SetPoint("RIGHT", -4, 0)
		b.skill:SetJustifyH("RIGHT")
		b:SetScript("OnEnter", function(self)
			local r, g, bl = Accent()
			self.t:SetTextColor(r, g, bl)
		end)
		b:SetScript("OnLeave", function(self)
			self.t:SetTextColor(self.col[1], self.col[2], self.col[3])
		end)
		b.col = A.text
		left.rows[i] = b
	end
	local card = Card(page)
	card:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, "", "FOV_TIP_CARD_PROF")
	card.trainers = Button(card, 120)
	card.trainers:SetHeight(22)
	card.trainers:SetPoint("TOPRIGHT", -12, -8)
	card.trainers:SetLabel(ns:L("FOV_PROF_TRAINERS"))
	Tip(card.trainers, ns:L("FOV_PROF_TRAINERS"), ns:L("FOV_TIP_PROF_TRAINERS"))
	-- 20 Nov 2026 (idea 6, Rob: "Ja, begin daar dan mee"): the Skill up window (ForeverSkillup.lua) for this profession.
	card.skillup = Button(card, 100)
	card.skillup:SetHeight(22)
	card.skillup:SetPoint("RIGHT", card.trainers, "LEFT", -6, 0)
	card.skillup:SetLabel(ns:L("FSKILL_BTN"))
	Tip(card.skillup, ns:L("FSKILL_BTN"), ns:L("FSKILL_TIP_BTN"))
	card.buy = Button(card, 120)
	card.buy:SetHeight(22)
	card.buy:SetPoint("RIGHT", card.skillup, "LEFT", -6, 0)
	card.buy:SetLabel(ns:L("FPROFG_BUY"))
	Tip(card.buy, ns:L("FPROFG_BUY"), ns:L("FOV_TIP_FIND_BUY"))
	-- Skill bar (yours only).
	card.skill = Text(card, "head2", 14, A.text)
	card.skill:SetPoint("TOPLEFT", 14, -34)
	card.barBg = card:CreateTexture(nil, "ARTWORK")
	card.barBg:SetColorTexture(0, 0, 0, 0.5)
	card.barBg:SetHeight(8)
	card.barBg:SetPoint("LEFT", card.skill, "RIGHT", 12, 0)
	card.barBg:SetPoint("RIGHT", card, "RIGHT", -14, 0)
	card.barFill = card:CreateTexture(nil, "ARTWORK", nil, 1)
	card.barFill:SetPoint("TOPLEFT", card.barBg)
	card.barFill:SetHeight(8)
	card.tool = Text(card, "text", 13, A.text)
	card.tool:SetPoint("TOPLEFT", 14, -56)
	card.tool:SetPoint("RIGHT", -14, 0)
	card.tool:SetWordWrap(false)
	-- The quiet helpers, fixed at the bottom.
	local innerW = (rightW - leftW - 12) - 28
	card.sw = {}
	for i, s in ipairs(PROF_SWITCHES) do
		card.sw[i] = MakeSwitch(card, s, innerW)
	end
	card.swHead = Text(card, "head2", 12, A.label)
	card.swHead:SetText(ns.UTF8Upper(ns:L("FOV_PROF_SWITCHES")))
	HoverOver(card, card.swHead, ns:L("FOV_PROF_SWITCHES"), ns:L("FOV_TIP_PROF_SWITCHES"))
	card.sf, card.child = S.Scroll(card, 78, 120, 40)
	card.text = Text(card.child, "text", 14)
	card.text:SetPoint("TOPLEFT", 6, 0)
	card.text:SetPoint("RIGHT", card.child, "RIGHT", -6, 0)
	if card.text.SetSpacing then
		card.text:SetSpacing(3)
	end
	card.innerW = innerW
	page.left, page.card = left, card
end

--- Dungeons & group page (product plan step 7, 17 Nov 2026): left every dungeon for your level (or all, a switch) with
--- its levels, entrance zone, the way there and a Way button (ForeverDungeons.lua, the same states as that window);
--- right your raid lockouts (ForeverWeek.lua) and the group card: the no-XP rule for your group now, and switches for
--- the small group panel and the marker bar.
local GROUP_SWITCHES = {
	{ title = "SET_FOREVER_PARTY_TITLE", tip = "SET_FOREVER_PARTY_DESC",
		get = function() return ns.IsForeverPartyPanelOn and ns.IsForeverPartyPanelOn() end,
		set = function(on)
			if ns.SetForeverPartyPanel then
				ns.SetForeverPartyPanel(on)
			end
		end },
	{ title = "SET_MARK_TOGGLE_TITLE", tip = "SET_MARK_TOGGLE_DESC",
		get = function() return ns.IsFastMarkEnabled and ns.IsFastMarkEnabled() end,
		set = function(on)
			if InCombatLockdown and InCombatLockdown() then
				print("|cffffcc00Midnight Helper:|r " .. ns:L("FOV_ST_COMBAT"))
				return
			end
			if ns.SetFastMarkEnabled then
				ns.SetFastMarkEnabled(on)
			end
		end },
}
local DUNG_ONLYMINE = { title = "FOV_DUNG_ONLYMINE", tip = "FOV_TIP_DUNG_ONLYMINE",
	get = function() return not (ns.IsForeverDungeonsAll and ns.IsForeverDungeonsAll()) end,
	set = function(on)
		if ns.SetForeverDungeonsAll then
			ns.SetForeverDungeonsAll(not on)
		end
	end }

local function BuildDungeonsPage(f, x0, rightW)
	local page = f.pages.dungeons
	local listW = math.floor(rightW * 0.60)
	local list = Card(page)
	list:SetPoint("TOPLEFT", f, "TOPLEFT", x0, TOP_Y)
	list:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	list:SetWidth(listW)
	list.label = Label(list, ns:L("FOV_LABEL_DUNG"), "FOV_TIP_CARD_DUNG")
	list.only = MakeSwitch(list, DUNG_ONLYMINE, 240)
	list.only.text:SetPoint("TOPRIGHT", list, "TOPRIGHT", -72, -12)
	list.only.text:SetJustifyH("RIGHT")
	list.only.chip:SetPoint("TOPRIGHT", list, "TOPRIGHT", -12, -10)
	list.sf, list.child = S.Scroll(list, 36, 8, 50)
	list.rowW = listW - 22 - 8
	list.child:SetWidth(list.rowW)
	list.rows = {}
	list.empty = Text(list.child, "text", 13, A.dim)
	list.empty:SetPoint("TOPLEFT", 6, -4)
	list.empty:SetWidth(list.rowW - 12)
	local sideW = rightW - listW - 12
	local raids = Card(page)
	raids:SetPoint("TOPLEFT", list, "TOPRIGHT", 12, 0)
	raids:SetSize(sideW, 150)
	raids.label = Label(raids, ns:L("FOV_LABEL_RAIDS"), "FOV_TIP_CARD_RAIDS")
	raids.text = Text(raids, "text", 13)
	raids.text:SetPoint("TOPLEFT", 14, -34)
	raids.text:SetPoint("RIGHT", -14, 0)
	if raids.text.SetSpacing then
		raids.text:SetSpacing(4)
	end
	local grp = Card(page)
	grp:SetPoint("TOPLEFT", raids, "BOTTOMLEFT", 0, -12)
	grp:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	grp.label = Label(grp, ns:L("FOV_LABEL_GROUP"), "FOV_TIP_CARD_GROUP")
	grp.top = Text(grp, "textB", 13)
	grp.top:SetPoint("TOPLEFT", 14, -34)
	grp.top:SetPoint("RIGHT", -14, 0)
	grp.xp = Text(grp, "text", 12, A.dim)
	grp.xp:SetPoint("TOPLEFT", grp.top, "BOTTOMLEFT", 0, -4)
	grp.xp:SetPoint("RIGHT", -14, 0)
	grp.sw = {}
	for i, s in ipairs(GROUP_SWITCHES) do
		grp.sw[i] = MakeSwitch(grp, s, sideW - 28)
	end
	page.list, page.raids, page.grp = list, raids, grp
end

local function DungeonRow(list, i)
	local r = list.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, list.child)
	r:SetWidth(list.rowW)
	local sep = r:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 0, 0)
	sep:SetPoint("BOTTOMRIGHT", 0, 0)
	r.chip = Tip(S.Chip(r, "", nil, 58))
	r.chip:SetPoint("TOPLEFT", 2, -6)
	r.go = Button(r, 70)
	r.go:SetHeight(20)
	r.go:SetPoint("TOPRIGHT", -2, -5)
	r.go:SetLabel(ns:L("FOV_GO_SHORT"))
	Tip(r.go, ns:L("FOV_GO"), ns:L("FOV_TIP_GO"))
	-- 18 Nov 2026 (dungeon guide step 1, Rob: "Ja bouw maar"): "Bosses" opens the boss guide on this dungeon.
	r.boss = Button(r, 70)
	r.boss:SetHeight(20)
	r.boss:SetPoint("TOPRIGHT", r.go, "BOTTOMRIGHT", 0, -3)
	r.boss:SetLabel(ns:L("FDG_BTN"))
	Tip(r.boss, ns:L("FDG_TITLE"), ns:L("FDG_TIP_BTN"))
	r.boss:Hide()
	-- 21 Nov 2026 (Rob via sparring: "2 en 1, doe maar", point 2): "Quests" opens the quests to pick up first.
	-- 76 wide (the others 70): "Задания 12" in ruRU; the way-there line ends 80 px from the right, so it stays free.
	r.quest = Button(r, 76)
	r.quest:SetHeight(20)
	Tip(r.quest, ns:L("FDQ_BTN_FMT"):format(0), "")
	r.quest:Hide()
	r.name = Text(r, "textB", 14)
	r.name:SetPoint("TOPLEFT", r.chip, "TOPRIGHT", 10, 1)
	r.name:SetPoint("RIGHT", r.go, "LEFT", -8, 0)
	r.name:SetWordWrap(false)
	r.info = Text(r, "text", 12, A.dim)
	r.info:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
	r.info:SetPoint("RIGHT", r.go, "LEFT", -8, 0)
	r.info:SetWordWrap(false)
	r.route = Text(r, "text", 12, A.gold)
	r.route:SetPoint("TOPLEFT", r.info, "BOTTOMLEFT", 0, -2)
	-- 21 Nov 2026 (Rob's screenshot: "Er loopt tekst door elkaar heen" — the way there ran under "Way ›" and "Bosses"):
	-- the line starts 70 px in (chip 2 + 58, gap 10) and must end 8 px before the button column (70 + 2 from the right).
	-- The old width (row - 80) forgot the 70 px on the left. A fixed width, not an anchor: the row height is measured
	-- with GetStringHeight right after SetText, before any layout pass.
	r.route:SetWidth(list.rowW - 70 - 80)
	r.hover = HoverOver(r, r.name)
	list.rows[i] = r
	return r
end

--- Characters page (product plan step 8, 17 Nov 2026): every character of this account (ForeverChars.lua, the same
--- snapshot and texts as that window): side, name, level, gold, direction, last played, spells ready at the trainer,
--- professions; "x" forgets one. The total gold at the top.
local CHAR_ROW_H = 60

local function BuildCharsPage(f, x0, rightW)
	local page = f.pages.chars
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns.UTF8Upper(ns:L("FCHARS_TITLE")), "FOV_TIP_SUB_CHARS")
	card.total = Text(card, "head2", 14, A.gold)
	card.total:SetPoint("TOPRIGHT", -16, -12)
	card.total:SetJustifyH("RIGHT")
	card.note = Text(card, "text", 11, A.later)
	card.note:SetPoint("BOTTOMLEFT", 14, 10)
	card.note:SetPoint("RIGHT", -14, 0)
	if card.note.SetMaxLines then
		card.note:SetMaxLines(2)
	end
	card.sf, card.child = S.Scroll(card, 34, 40, CHAR_ROW_H)
	card.rowW = rightW - 22 - 8
	card.child:SetWidth(card.rowW)
	card.rows = {}
	page.card = card
end

local function CharRow(card, i)
	local r = card.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, card.child)
	r:SetSize(card.rowW, CHAR_ROW_H - 4)
	r:SetPoint("TOPLEFT", 0, -(i - 1) * CHAR_ROW_H)
	local sep = r:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 0, -2)
	sep:SetPoint("BOTTOMRIGHT", 0, -2)
	r.forget = Button(r, 22)
	r.forget:SetHeight(20)
	r.forget:SetPoint("TOPRIGHT", -2, -4)
	r.forget:SetLabel("x")
	Tip(r.forget, ns:L("FCHARS_FORGET_TIP"))
	-- 25 Nov 2026 (Rob via Sparring: "Wat betreft de bankkarakters ga ik mee met je advies. A."): mark a bank character;
	-- the "who can wear this" tooltip line then leaves it out (AltProfTip.lua). Only what the player marks, never a guess.
	r.bank = Button(r, 84)
	r.bank:SetHeight(20)
	r.bank:SetPoint("TOPRIGHT", r.forget, "TOPLEFT", -6, 0)
	Tip(r.bank, ns:L("FCHARS_BANK_TIP"))
	r.gold = Text(r, "textB", 14)
	r.gold:SetPoint("TOPRIGHT", r.bank, "TOPLEFT", -12, -2)
	r.gold:SetJustifyH("RIGHT")
	r.who = Text(r, "head2", 15)
	r.who:SetPoint("TOPLEFT", 4, -4)
	r.who:SetPoint("RIGHT", r.gold, "LEFT", -12, 0)
	r.who:SetWordWrap(false)
	r.line = Text(r, "text", 12, A.text)
	r.line:SetPoint("TOPLEFT", r.who, "BOTTOMLEFT", 0, -3)
	r.line:SetPoint("RIGHT", -8, 0)
	r.line:SetWordWrap(false)
	r.profs = Text(r, "text", 12, A.dim)
	r.profs:SetPoint("TOPLEFT", r.line, "BOTTOMLEFT", 0, -2)
	r.profs:SetPoint("RIGHT", -8, 0)
	r.profs:SetWordWrap(false)
	r.hover = HoverOver(r, r.profs)
	card.rows[i] = r
	return r
end

--- "Talents" page (27 Dec 2026, Rob via Sparring 27-12: "Ja, dat is een goed idee. Laten we het doen."): on top what you
--- want to play (the direction buttons, with the bear), below it the whole talent order: what you have, what comes now and
--- what comes later. All data from ForeverTalentNext.lua (ns.ForeverTalentPage). It never opens the game's talent window.
local function BuildTalentsPage(f, x0, rightW)
	local page = f.pages.talents
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns.UTF8Upper(ns:L("FTALENT_BTN")), "FTPAGE_TIP")
	card.sf, card.child = S.Scroll(card, 36, 10, 40)
	card.child:SetWidth(rightW - 30)
	card.ask = Text(card.child, "head", 17, A.gold)
	card.title = Text(card.child, "head", 17, A.gold)
	card.stand = Text(card.child, "text", 14)
	card.source = Text(card.child, "text", 12, A.dim)
	card.opts, card.rows = {}, {}
	for i = 1, 4 do
		local b = Button(card.child, 170)
		b.line = Text(card.child, "text", 13, A.dim)
		b:SetScript("OnClick", function(self)
			if self.click then
				self.click()
			end
		end)
		card.opts[i] = b
	end
	page.card = card
end

local TALENT_ROW_H = 36
local function TalentRow(card, i)
	local row = card.rows[i]
	if row then
		return row
	end
	row = CreateFrame("Frame", nil, card.child)
	row:SetHeight(TALENT_ROW_H - 4)
	row.bg = row:CreateTexture(nil, "BACKGROUND")
	row.bg:SetAllPoints()
	row.bg:SetColorTexture(A.gold[1], A.gold[2], A.gold[3], 0.14)
	row.icon = SpellButton(row, 26)
	row.icon:SetPoint("LEFT", 6, 0)
	row.chip = S.Chip(row, "", nil, 64)
	row.chip:SetPoint("RIGHT", -6, 0)
	row.rank = Text(row, "textB", 14)
	row.rank:SetPoint("RIGHT", row.chip, "LEFT", -12, 0)
	row.points = Text(row, "text", 12, A.dim)
	row.points:SetPoint("RIGHT", row.chip, "LEFT", -56, 0)
	row.points:SetJustifyH("RIGHT")
	row.name = Text(row, "textB", 15)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 10, 0)
	row.name:SetPoint("RIGHT", row.points, "LEFT", -8, 0)
	row.name:SetWordWrap(false)
	row.hover = HoverOver(row, row.name)
	card.rows[i] = row
	return row
end

--- "This week" page (step 8): the whole list of ForeverWeek.lua (resets, today's events, raids, PvP, writs) in one card.
local function BuildWeekPage(f, x0, rightW)
	local page = f.pages.week
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns:L("FOV_LABEL_WEEK"), "FOV_TIP_CARD_WEEK")
	card.sf, card.child = S.Scroll(card, 36, 10, 40)
	card.text = Text(card.child, "text", 15)
	card.text:SetPoint("TOPLEFT", 6, 0)
	card.text:SetPoint("RIGHT", card.child, "RIGHT", -6, 0)
	if card.text.SetSpacing then
		card.text:SetSpacing(6)
	end
	page.card = card
end

--- "Reputations & currencies" page (18 Nov 2026): one scrolling text, like This week - the five currencies on top,
--- then per group your rank, how far into it, the next reward and how to get there.
local function BuildRepPage(f, x0, rightW)
	local page = f.pages.rep
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns.UTF8Upper(ns:L("FOV_SUB_REP")), "FOV_TIP_SUB_REP")
	card.sf, card.child = S.Scroll(card, 36, 10, 40)
	card.text = Text(card.child, "text", 14)
	card.text:SetPoint("TOPLEFT", 6, 0)
	card.text:SetPoint("RIGHT", card.child, "RIGHT", -6, 0)
	if card.text.SetSpacing then
		card.text:SetSpacing(4)
	end
	page.card = card
end

--- Gear page "What MH does quietly for you" (product plan step 9, 17 Nov 2026): every tooltip line, warning and button
--- MH adds to Blizzard's windows in Forever, one sentence each and a switch; the full settings stay in Blizzard's panel
--- (button at the bottom). A switch writes the same saved value as its slash command / settings entry.
local function DbSub(key, defaults)
	if not ns.db then
		return defaults or {}
	end
	ns.db[key] = ns.db[key] or defaults or {}
	return ns.db[key]
end
local function DbFlag(key, defaultOn)
	return {
		get = function()
			local v = ns.db and ns.db[key]
			if defaultOn then
				return v ~= false
			end
			return v == true
		end,
		set = function(on)
			if ns.db then
				if defaultOn then
					-- 18 Nov 2026 (Rob: "de knop, Moving Portrait, werkt niet"): this line was
					-- `(not on) and false or nil`, which is ALWAYS nil in Lua (`false or nil` = nil), so a default-on switch
					-- could never be turned off - Moving portrait, the quest reward tip and the gear tip alike.
					-- ForeverRanks.lua:628 had already found the same trap on 12 Nov.
					if on then
						ns.db[key] = nil
					else
						ns.db[key] = false
					end
				else
					ns.db[key] = on and true or nil
				end
			end
		end,
	}
end
local function Q(title, tip, gs)
	return { title = title, tip = tip, get = gs.get, set = gs.set }
end
local function Warn(field)
	return {
		get = function() return DbSub("foreverWarn")[field] ~= false end,
		set = function(on) DbSub("foreverWarn")[field] = on and true or false end,
	}
end
local QUIET = {
	-- 12 dec 2026 (checkup F4): rows regrouped under the right head; what belongs together sits together (blessing tip + button,
	-- gathering spots + node icons, direction + next talent). The search jump uses the index in this table, so it follows.
	{ head = "FOV_Q_HEAD_WINDOWS" },
	Q("FOV_Q_TRAINALL", "FOV_Q_TRAINALL_DESC", {
		get = function() return DbSub("foreverTrainer", { auto = true }).trainAll ~= "off" end,
		set = function(on) DbSub("foreverTrainer", { auto = true }).trainAll = (not on) and "off" or nil end }),
	Q("FOV_Q_TRAINERAUTO", "FOV_Q_TRAINERAUTO_DESC", {
		get = function() return DbSub("foreverTrainer", { auto = true }).auto ~= false end,
		set = function(on) DbSub("foreverTrainer", { auto = true }).auto = on and true or false end }),
	-- 19 Nov 2026 (Rob: "volg het maar en doe het maar"): the "just learned" list after the trainer (ForeverRanks.lua).
	Q("FRANK_LIST_SW", "FRANK_LIST_SW_DESC", {
		get = function() return ns.IsForeverLearnListOn and ns.IsForeverLearnListOn() end,
		set = function(on) if ns.SetForeverLearnList then ns.SetForeverLearnList(on) end end }),
	-- 25 Nov 2026 (Rob via Sparring: "het is goed zo met 1, 2 en 3"): the Gear check next to the character window
	-- (ForeverEnchantCheck.lua). On by default; players choose.
	Q("FENCH_SW", "FENCH_SW_DESC", {
		get = function() return ns.IsForeverEnchantCheckOn and ns.IsForeverEnchantCheckOn() end,
		set = function(on) if ns.SetForeverEnchantCheck then ns.SetForeverEnchantCheck(on) end end }),
	KeySwitch("SET_FOREVER_BARLAYOUT_TITLE"), -- offer the MH bar layout
	{ head = "FOV_Q_HEAD_LEVELING" },
	-- 27 Dec 2026 (Rob via Sparring 27-12: "Ja, het is handig. Die kunnen we ook in het venster zetten bij de settings"):
	-- the Do this now window. Same names as in SettingsDefs.lua, so Settings and Blizzard's panel follow (QuietGroups).
	-- `short` = what the narrow button says; the list says it in full.
	{ title = "SET_FOREVER_DONOW_TITLE", tip = "SET_FOREVER_DONOW_DESC", cycle = { "auto", "always", "off" },
		get = function() return ns.ForeverDoNowMode and ns.ForeverDoNowMode() or "auto" end,
		set = function(v) if ns.SetForeverDoNowMode then ns.SetForeverDoNowMode(v) end end,
		fmt = function(v) return ns:L("FDONOW_MODE_" .. tostring(v):upper()) end,
		short = function(v)
			return ns:L((v == "always" and "FDONOW_CHIP_ALWAYS") or (v == "off" and "SET_PICKUP_CHIP_OFF") or "FDONOW_CHIP_AUTO")
		end },
	Q("SET_FOREVER_DONOW_COMBAT_TITLE", "SET_FOREVER_DONOW_COMBAT_DESC", {
		get = function() return ns.IsForeverDoNowKeepCombatOn and ns.IsForeverDoNowKeepCombatOn() end,
		set = function(on) if ns.SetForeverDoNowKeepCombat then ns.SetForeverDoNowKeepCombat(on) end end }),
	-- 30 Dec 2026 (Rob via Sparring 30-12: "Ik volg jouw advies even op, jouw voorstel"): the short version.
	Q("SET_FOREVER_DONOW_SHORT_TITLE", "SET_FOREVER_DONOW_SHORT_DESC", {
		get = function() return ns.IsForeverDoNowShortOn and ns.IsForeverDoNowShortOn() end,
		set = function(on) if ns.SetForeverDoNowShort then ns.SetForeverDoNowShort(on) end end }),
	Q("SET_FOREVER_DIRECTION_TITLE", "SET_FOREVER_DIRECTION_DESC", {
		get = function() return ns.IsForeverDirectionAskOn and ns.IsForeverDirectionAskOn() end,
		set = function(on) if ns.SetForeverDirectionAsk then ns.SetForeverDirectionAsk(on) end end }),
	-- 21 Nov 2026 (Rob via sparring: "Ja, doe dat maar"): Do this now names the next talent (ForeverTalentNext.lua).
	Q("FTALENT_SW", "FTALENT_SW_DESC", {
		get = function() return ns.IsForeverTalentNextOn and ns.IsForeverTalentNextOn() end,
		set = function(on) if ns.SetForeverTalentNext then ns.SetForeverTalentNext(on) end end }),
	-- 27 Dec 2026 (Rob via Sparring 27-12: "Ja, dat is een goed idee."): a card at a new level (ForeverTalentNext.lua).
	Q("FTCARD_SW", "FTCARD_SW_DESC", {
		get = function() return ns.IsForeverTalentCardOn and ns.IsForeverTalentCardOn() end,
		set = function(on) if ns.SetForeverTalentCard then ns.SetForeverTalentCard(on) end end }),
	-- 1 Dec 2026 (Rob via Sparring 01-12, "a en b"): a healer direction levels with a levelling order until 40 (Dual
	-- Spec); this switch (per character, off by default) shows the healer order from the start (ForeverTalentNext.lua).
	Q("FTALENT_HEALEARLY_SW", "FTALENT_HEALEARLY_SW_DESC", {
		get = function() return ns.IsForeverHealEarlyOn and ns.IsForeverHealEarlyOn() end,
		set = function(on) if ns.SetForeverHealEarly then ns.SetForeverHealEarly(on) end end }),
	Q("FOV_Q_QUESTHINT", "FOV_Q_QUESTHINT_DESC", DbFlag("foreverQuestHint", true)),
	-- 19 Nov 2026 (Rob: "Doe het nu maar"): the small window with only your class quest step (ForeverClassQuests.lua).
	Q("FCQWIN_SW", "FCQWIN_SW_DESC", {
		get = function() return ns.IsForeverCQWindowOn and ns.IsForeverCQWindowOn() end,
		set = function(on) if ns.SetForeverCQWindow then ns.SetForeverCQWindow(on) end end }),
	-- 11 Dec 2026 (day plan of Sparring 11-12): offer "stuck on a quest" by itself (ForeverStuck.lua). OFF by default.
	Q("FSTUCK_SW", "FSTUCK_SW_DESC", {
		get = function() return ns.IsForeverStuckOfferOn and ns.IsForeverStuckOfferOn() end,
		set = function(on) if ns.SetForeverStuckOffer then ns.SetForeverStuckOffer(on) end end }),
	-- 11 Dec 2026 (day plan of Sparring 11-12): welcome back after 2+ hours away (ForeverWelcomeBack.lua). On by default;
	-- one chat line and a tip in Do this now, never a window, never in a fight or an instance.
	Q("FWB_SW", "FWB_SW_DESC", {
		get = function() return ns.IsForeverWelcomeBackOn and ns.IsForeverWelcomeBackOn() end,
		set = function(on) if ns.SetForeverWelcomeBack then ns.SetForeverWelcomeBack(on) end end }),
	-- 21 Nov 2026 (Rob via sparring: "daarna 3 en 4"): XP per hour + time to level under the XP bar (ForeverXPRate.lua).
	Q("FXPRATE_SW", "FXPRATE_SW_DESC", {
		get = function() return ns.IsForeverXPRateOn and ns.IsForeverXPRateOn() end,
		set = function(on) if ns.SetForeverXPRate then ns.SetForeverXPRate(on) end end }),
	-- 20 Nov 2026 (Rob: "doorgaan met REST XP"): the window when you log out outside an inn or a city (ForeverRestXP.lua).
	Q("FREST_SW", "FREST_SW_DESC", {
		get = function() return ns.IsForeverRestTipOn and ns.IsForeverRestTipOn() end,
		set = function(on) if ns.SetForeverRestTip then ns.SetForeverRestTip(on) end end }),
	-- 26 Nov 2026 (Rob: "weer nuttige info"): the after-death window (ForeverTravel.lua). On by default.
	Q("FDEATH_SW", "FDEATH_SW_DESC", {
		get = function() return ns.IsForeverDeathPanelOn and ns.IsForeverDeathPanelOn() end,
		set = function(on) if ns.SetForeverDeathPanel then ns.SetForeverDeathPanel(on) end end }),
	-- 21 Nov 2026 (Rob: "Ja doe maar"): Waylaid Crates — bundle list, where to deliver, the window (ForeverCrates.lua).
	Q("FCRATE_SW", "FCRATE_SW_DESC", {
		get = function() return ns.IsForeverCratesOn and ns.IsForeverCratesOn() end,
		set = function(on) if ns.SetForeverCrates then ns.SetForeverCrates(on) end end }),
	-- 23 Dec 2026 (Rob, 28 Nov: "met 2 en 3 gaan we zeker nog doen"): quests left, at a dungeon's entrance
	-- (ForeverDungeonEntrance.lua). On by default.
	Q("FDENT_SW", "FDENT_SW_DESC", {
		get = function() return ns.IsForeverEntranceOn and ns.IsForeverEntranceOn() end,
		set = function(on) if ns.SetForeverEntrance then ns.SetForeverEntrance(on) end end }),
	{ head = "FOV_Q_HEAD_TOOLTIPS" },
	PROF_SWITCHES[1], -- Used for / never usable / quest item
	-- 25 Nov 2026 (Rob via Sparring: "Kun je het voor beide versies maken"): your other characters in recipe and
	-- ingredient tooltips (AltProfTip.lua). On by default; players choose.
	Q("FALT_SW", "FALT_SW_DESC", {
		get = function() return ns.IsAltProfTipOn and ns.IsAltProfTipOn() end,
		set = function(on) if ns.SetAltProfTip then ns.SetAltProfTip(on) end end }),
	Q("FOV_Q_GEARTIP", "FOV_Q_GEARTIP_DESC", DbFlag("foreverGearTip", true)),
	-- 18 Nov 2026 (Rob: disenchant, "ja"): tooltip line + bag icons (on), and the "Disenchant next" button (off).
	Q("FOV_Q_DISENCHANT", "FOV_Q_DISENCHANT_DESC", (function()
		local f = DbFlag("foreverDisenchant", true)
		return { get = f.get, set = function(on)
			f.set(on)
			if ns.ForeverDisenchantRefresh then ns.ForeverDisenchantRefresh() end
		end }
	end)()),
	{ head = "FOV_Q_HEAD_BUFFS" },
	Q("SET_BLESSTIP_TITLE", "SET_BLESSTIP_DESC", DbFlag("foreverBlessTip", false)),
	-- 19 Nov 2026 (Rob: "Ja, die mogen door"): the smart blessing button (ForeverBlessTip.lua). Off by default; turning it
	-- on also makes the macro to drag onto a bar.
	Q("FBLESS_BTN_SW", "FBLESS_BTN_SW_DESC", {
		get = function() return ns.IsForeverSmartBlessOn and ns.IsForeverSmartBlessOn() end,
		set = function(on) if ns.SetForeverSmartBless then ns.SetForeverSmartBless(on) end end }),
	-- 21 Nov 2026 (Rob via sparring: "Ja, wou het maar."): Smart Buff for Mage, Priest and Druid (ForeverSmartBuff.lua).
	Q("FSBUFF_SW", "FSBUFF_SW_DESC", {
		get = function() return ns.IsForeverSmartBuffOn and ns.IsForeverSmartBuffOn() end,
		set = function(on) if ns.SetForeverSmartBuff then ns.SetForeverSmartBuff(on) end end }),
	-- 19 Nov 2026: thank a stranger for a buff with the game's emote (ThanksBuff.lua). Same setting as /mh thanks.
	Q("SET_THANKS_TITLE", "SET_THANKS_DESC", {
		get = function() return ns.IsThanksBuffOn and ns.IsThanksBuffOn() end,
		set = function(on) if ns.SetThanksBuff then ns.SetThanksBuff(on) end end }),
	{ head = "FOV_Q_HEAD_PROFS" },
	-- 1 Dec 2026 (Rob via Sparring: "ja bouwen maar"): your own gathering spots on the world map (ForeverGatherSpots.lua).
	-- OFF by default.
	Q("FGATHER_SW", "FGATHER_SW_DESC", {
		get = function() return ns.IsForeverGatherOn and ns.IsForeverGatherOn() end,
		set = function(on) if ns.SetForeverGather then ns.SetForeverGather(on) end end }),
	-- 20 Nov 2026 (Rob: "ik wil beide met idd de schakelaars"): ore and herbs, the game's icon (A) and MH's glow (B).
	Q("FNODE_ICON_SW", "FNODE_ICON_SW_DESC", {
		get = function() return ns.IsNodeIconOn and ns.IsNodeIconOn() end,
		set = function(on) if ns.SetNodeIcon then ns.SetNodeIcon(on) end end }),
	Q("FNODE_GLOW_SW", "FNODE_GLOW_SW_DESC", {
		get = function() return ns.IsNodeGlowOn and ns.IsNodeGlowOn() end,
		set = function(on) if ns.SetNodeGlow then ns.SetNodeGlow(on) end end }),
	-- 28 Nov 2026 (Rob: "Ja, op A en B."): help with Craftsman's Writs (ForeverWrits.lua). On by default.
	Q("FWRIT_SW", "FWRIT_SW_DESC", {
		get = function() return ns.IsForeverWritsOn and ns.IsForeverWritsOn() end,
		set = function(on) if ns.SetForeverWrits then ns.SetForeverWrits(on) end end }),
	Q("FOV_Q_DISENCHANTNEXT", "FOV_Q_DISENCHANTNEXT_DESC", (function()
		local f = DbFlag("foreverDisenchantNext", false)
		return { get = f.get, set = function(on)
			f.set(on)
			if ns.ForeverDisenchantRefresh then ns.ForeverDisenchantRefresh() end
		end }
	end)()),
	-- 25 Nov 2026 (Rob via sparring: "Ja"): Ctrl+Shift+click on a bag item disenchants it (ForeverDisenchant.lua, section 4).
	Q("FOV_Q_DISENCHANTCLICK", "FOV_Q_DISENCHANTCLICK_DESC", (function()
		local f = DbFlag("foreverDisenchantClick", true)
		return { get = f.get, set = function(on)
			f.set(on)
			if ns.ForeverDisenchantRefresh then ns.ForeverDisenchantRefresh() end
		end }
	end)()),
	PROF_SWITCHES[2], -- last tool
	PROF_SWITCHES[3], -- missing tool: where to buy
	{ head = "FOV_Q_HEAD_WARN" },
	Q("FOV_Q_BAGS", "FOV_Q_BAGS_DESC", Warn("bags")),
	-- 22 Nov 2026 (Rob via sparring: "tas 1 2 3", 2): the Bags full window already at almost full (ForeverBagFull.lua).
	Q("FBAG_EARLY_SW", "FBAG_EARLY_SW_DESC", {
		get = function() return ns.IsForeverBagEarlyOn and ns.IsForeverBagEarlyOn() end,
		set = function(on) if ns.SetForeverBagEarly then ns.SetForeverBagEarly(on) end end }),
	-- 27 Nov 2026 (Rob via Sparring 27-11: "ja voor de tas"): a usable or bigger bag in Do this now (ForeverBagFull.lua).
	Q("FBAGUP_SW", "FBAGUP_SW_DESC", {
		get = function() return ns.IsForeverBagUpOn and ns.IsForeverBagUpOn() end,
		set = function(on) if ns.SetForeverBagUp then ns.SetForeverBagUp(on) end end }),
	-- 27 Nov 2026 (Rob via Sparring 27-11: "nr 4 ja"): class reagents and ammo in Do this now (ForeverClassVendors.lua).
	Q("FCVEND_SW", "FCVEND_SW_DESC", {
		get = function() return ns.IsForeverClassVendLineOn and ns.IsForeverClassVendLineOn() end,
		set = function(on) if ns.SetForeverClassVendLine then ns.SetForeverClassVendLine(on) end end }),
	-- 27 Nov 2026 (Rob: "… een melding … als je de laatste 50 aan gaat beginnen"): the big run-out alert, its own switch.
	Q("FCVEND_ALERT_SW", "FCVEND_ALERT_SW_DESC", {
		get = function() return ns.IsForeverRunOutAlertOn and ns.IsForeverRunOutAlertOn() end,
		set = function(on) if ns.SetForeverRunOutAlert then ns.SetForeverRunOutAlert(on) end end }),
	-- 20 Nov 2026 (Rob: "ja doe maar"): worn gear, with the way to the nearest repairer (ForeverDurability.lua).
	Q("FDUR_SW", "FDUR_SW_DESC", {
		get = function() return ns.IsForeverDurabilityOn and ns.IsForeverDurabilityOn() end,
		set = function(on) if ns.SetForeverDurability then ns.SetForeverDurability(on) end end }),
	Q("FOV_Q_REST", "FOV_Q_REST_DESC", Warn("rest")),
	Q("FOV_Q_POLE", "FOV_Q_POLE_DESC", Warn("pole")),
	-- 26 Nov 2026 (Rob, Forever: the cast bars showed up and he could not find them: "ja doe maar, en waarom kan ik het
	-- niet zoeken ?"): the dangerous cast warning (CombatSafety.lua) works in Forever but its switches were only on the
	-- Midnight settings page. Same functions and texts as there (SettingsDefs.lua "SET_SEC_COMBAT").
	{ head = "SET_SEC_COMBAT" },
	Q("SET_CS_TOGGLE_TITLE", "SET_CS_TOGGLE_DESC", {
		get = function() return ns.IsCombatSafetyEnabled and ns.IsCombatSafetyEnabled() end,
		set = function(on) if ns.SetCombatSafetyEnabled then ns.SetCombatSafetyEnabled(on) end end }),
	Q("SET_CS_BARS_TITLE", "SET_CS_BARS_DESC", {
		get = function() return ns.IsCombatSafetyBarsEnabled and ns.IsCombatSafetyBarsEnabled() end,
		set = function(on) if ns.SetCombatSafetyBarsEnabled then ns.SetCombatSafetyBarsEnabled(on) end end }),
	Q("SET_CS_IMPORTANT_TITLE", "SET_CS_IMPORTANT_DESC", {
		get = function() return ns.IsCombatSafetyImportantOnly and ns.IsCombatSafetyImportantOnly() end,
		set = function(on) if ns.SetCombatSafetyImportantOnly then ns.SetCombatSafetyImportantOnly(on) end end }),
	Q("SET_CS_SPEAK_TITLE", "SET_CS_SPEAK_DESC", {
		get = function() return ns.IsCombatSafetySpeakEnabled and ns.IsCombatSafetySpeakEnabled() end,
		set = function(on) if ns.SetCombatSafetySpeakEnabled then ns.SetCombatSafetySpeakEnabled(on) end end }),
	-- The preview: the icon and (with bars on) three sample bars, draggable; click again to hide them.
	{ action = true, title = "SET_CS_PREVIEW", tip = "SET_CS_DESC",
		fn = function() if ns.TestCombatSafety then ns.TestCombatSafety() end end },
	-- 19 Nov 2026 (Rob: a smaller screen when he targets a boss, "Ja, dat klopt uiteindelijk wel."): the small boss card
	-- (ForeverDungeonGuide.lua). On by default; players choose.
	Q("FDG_CARD_SW", "FDG_CARD_SW_DESC", {
		get = function() return ns.IsForeverBossCardOn and ns.IsForeverBossCardOn() end,
		set = function(on) if ns.SetForeverBossCard then ns.SetForeverBossCard(on) end end }),
	-- 28 Dec 2026 (Rob via Sparring: "alleen 2"): the verdict beside a loot roll window (ForeverLootRoll.lua). On by default.
	Q("FROLL_SW", "FROLL_SW_DESC", {
		get = function() return ns.IsForeverLootRollOn and ns.IsForeverLootRollOn() end,
		set = function(on) if ns.SetForeverLootRoll then ns.SetForeverLootRoll(on) end end }),
	-- 11 Dec 2026 (Rob via Sparring: "nee maak hem maar"): the threat meter (ForeverThreat.lua). On by default; it only
	-- shows in a group with an attackable target and stays quiet next to another threat meter.
	Q("FTHREAT_SW", "FTHREAT_SW_DESC", {
		get = function() return ns.IsForeverThreatOn and ns.IsForeverThreatOn() end,
		set = function(on) if ns.SetForeverThreat then ns.SetForeverThreat(on) end end }),
	-- 11 Dec 2026 (Rob via Sparring: "1, 2 en 7."): the pull light next to the target frame (ForeverPull.lua). OFF by
	-- default since 12 Dec 2026 (Rob: "standaard uitzetten"; the New choices card asks); out of a fight only, and quiet
	-- when Scoutkin's own pull check is on.
	Q("FPULL_SW", "FPULL_SW_DESC", {
		get = function() return ns.IsForeverPullOn and ns.IsForeverPullOn() end,
		set = function(on) if ns.SetForeverPull then ns.SetForeverPull(on) end end }),
	-- 16 Dec 2026 (Rob via Sparring 16-12: "ja doe maar"; ideas from MageKit): the distance band under the target frame
	-- (ForeverRange.lua) and the shield bar under the player frame (ForeverShield.lua). Both OFF until Rob has tested.
	Q("FRANGE_SW", "FRANGE_SW_DESC", {
		get = function() return ns.IsForeverRangeOn and ns.IsForeverRangeOn() end,
		set = function(on) if ns.SetForeverRange then ns.SetForeverRange(on) end end }),
	Q("FSHIELD_SW", "FSHIELD_SW_DESC", {
		get = function() return ns.IsForeverShieldOn and ns.IsForeverShieldOn() end,
		set = function(on) if ns.SetForeverShield then ns.SetForeverShield(on) end end }),
	-- 2 Jan 2027 (Rob via Sparring 02-01: "Maak er wat echt van."): a large icon while you have a proc (ForeverProc.lua).
	-- OFF until Rob likes it. The button shows an example to drag.
	Q("FPROC_SW", "FPROC_SW_DESC", {
		get = function() return ns.IsForeverProcOn and ns.IsForeverProcOn() end,
		set = function(on) if ns.SetForeverProc then ns.SetForeverProc(on) end end }),
	{ action = true, title = "FPROC_MOVE", tip = "FPROC_MOVE_DESC",
		fn = function() if ns.ForeverProcPlace then ns.ForeverProcPlace() end end },
	-- 16 Dec 2026 (Rob via Sparring 16-12: "en over dat ander je advies"): the tour is offered ONCE per account at the
	-- first opening (ForeverTour.lua). On by default; off = never asked. The tour itself stays on "? Tour".
	Q("FTOUR_OFFER_SW", "FTOUR_OFFER_SW_DESC", {
		get = function() return ns.IsForeverTourOfferOn and ns.IsForeverTourOfferOn() end,
		set = function(on) if ns.SetForeverTourOffer then ns.SetForeverTourOffer(on) end end }),
	-- 16 Dec 2026 (Sparring 16-12; Rob's Discord promise of 12 Dec: "Every line, window and warning has its own switch
	-- there"): the tank alarm (ForeverThreat.lua; off until chosen), the small group panel (until now only on the
	-- Dungeons & group page) and its countdown on the debuff edge (ForeverPartyPanel.lua).
	Q("FTANKALARM_SW", "FTANKALARM_SW_DESC", {
		get = function() return ns.IsForeverTankAlarmOn and ns.IsForeverTankAlarmOn() end,
		set = function(on) if ns.SetForeverTankAlarm then ns.SetForeverTankAlarm(on) end end }),
	Q("SET_FOREVER_PARTY_TITLE", "SET_FOREVER_PARTY_DESC", {
		get = function() return ns.IsForeverPartyPanelOn and ns.IsForeverPartyPanelOn() end,
		set = function(on) if ns.SetForeverPartyPanel then ns.SetForeverPartyPanel(on) end end }),
	Q("FPARTY_DUR_SW", "FPARTY_DUR_SW_DESC", {
		get = function() return ns.IsForeverPartyCountdownOn and ns.IsForeverPartyCountdownOn() end,
		set = function(on) if ns.SetForeverPartyCountdown then ns.SetForeverPartyCountdown(on) end end }),
	-- 26 Nov 2026 (Rob via Sparring: "2 ja"): heals on a click on DandersFrames (ForeverClickCast.lua). Off by default.
	{ head = "FCLICK_HEAD" },
	Q("FCLICK_SW", "FCLICK_SW_DESC", {
		get = function() return ns.IsForeverClickOn and ns.IsForeverClickOn() end,
		set = function(on) if ns.SetForeverClick then ns.SetForeverClick(on) end end }),
	Q("FCLICK_KEEP_SW", "FCLICK_KEEP_SW_DESC", {
		get = function() return ns.IsForeverClickKeepLeft and ns.IsForeverClickKeepLeft() end,
		set = function(on) if ns.SetForeverClickKeepLeft then ns.SetForeverClickKeepLeft(on) end end }),
	-- 26 Nov 2026 (Rob: "Het moet grafisch tof zijn"): the click card (ClickCard.lua), and its fade outside a group.
	{ action = true, title = "FCARD_OPEN", tip = "FCARD_OPEN_DESC",
		fn = function() if ns.ShowClickCard then ns.ShowClickCard(false) end end },
	Q("FCARD_FADE_SW", "FCARD_FADE_SW_DESC", {
		get = function() return ns.IsClickCardFadeSolo and ns.IsClickCardFadeSolo() end,
		set = function(on) if ns.SetClickCardFadeSolo then ns.SetClickCardFadeSolo(on) end end }),
	{ head = "FOV_Q_HEAD_SCREEN" },
	-- 26 Nov 2026 (Rob via Sparring: "1 ja"): settings that work in Forever but were only in Blizzard's settings panel.
	-- Same functions as SettingsDefs.lua; each read in its module (MissingBuff.lua:244 Forever branch, PickupUpgrade.lua:129,
	-- NativeArrow.lua:984/1013, Broker.lua, QuickBar.lua:357). Text size is NOT here: the Forever windows do not use
	-- MH's scalable fonts (no Forever file calls ns.MHScalableFont, measured with a grep).
	Q("SET_MBUFF_TOGGLE_TITLE", "SET_MBUFF_TOGGLE_DESC", {
		get = function() return ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled() end,
		set = function(on) if ns.SetMissingBuffEnabled then ns.SetMissingBuffEnabled(on) end end }),
	-- 30 Dec 2026 (Rob via Sparring 30-12: a button "met de mogelijkheid om die knop ook uit te schakelen"): food on that
	-- same icon (ForeverFoodXP.lua). Off = only the food goes; the buffs stay.
	Q("FFOOD_BTN_SW", "FFOOD_BTN_SW_DESC", {
		get = function() return ns.IsForeverFoodButtonOn and ns.IsForeverFoodButtonOn() end,
		set = function(on) if ns.SetForeverFoodButton then ns.SetForeverFoodButton(on) end end }),
	-- 30 Dec 2026 (Rob via Sparring 30-12): a mage's untranslated scrolls on that icon (ForeverProfGuide.lua).
	Q("FSCROLL_BTN_SW", "FSCROLL_BTN_SW_DESC", {
		get = function() return ns.IsForeverScrollButtonOn and ns.IsForeverScrollButtonOn() end,
		set = function(on) if ns.SetForeverScrollButton then ns.SetForeverScrollButton(on) end end }),
	-- 10 Dec 2026: window / short notice / off (PickupUpgrade.lua). `cycle` = a menu of choices: 1 = window, 2 = notice, 3 = off.
	{ title = "SET_PICKUP_TITLE", tip = "SET_PICKUP_MODE_DESC", cycle = { 1, 2, 3 },
		get = function()
			local m = ns.GetPickupMode and ns.GetPickupMode() or "window"
			return (m == "notice" and 2) or (m == "off" and 3) or 1
		end,
		set = function(v)
			if ns.SetPickupMode then
				ns.SetPickupMode((v == 2 and "notice") or (v == 3 and "off") or "window")
			end
		end,
		fmt = function(v)
			return ns:L((v == 2 and "SET_PICKUP_CHIP_NOTICE") or (v == 3 and "SET_PICKUP_CHIP_OFF") or "SET_PICKUP_CHIP_WINDOW")
		end },
	{ title = "SET_ARROWSIZE_TITLE", tip = "SET_ARROWSIZE_DESC", cycle = { 40, 52, 64, 80, 100, 128, 160 },
		get = function() return ns.GetNativeArrowSize and ns.GetNativeArrowSize() or 64 end,
		set = function(v)
			if ns.SetNativeArrowSize then ns.SetNativeArrowSize(v) end
			if ns.PreviewNativeArrow then ns.PreviewNativeArrow(3) end
		end,
		fmt = function(v) return tostring(math.floor((tonumber(v) or 0) + 0.5)) end },
	-- 26 Nov 2026 (reisplanner step 3): the route panel next to the arrow (ForeverTravel.lua). On by default.
	Q("FROUTE_SW", "FROUTE_SW_DESC", {
		get = function() return ns.IsForeverRoutePanelOn and ns.IsForeverRoutePanelOn() end,
		set = function(on) if ns.SetForeverRoutePanel then ns.SetForeverRoutePanel(on) end end }),
	-- 6 Dec 2026: the flight countdown + flight map times (ForeverFlightTimer.lua). On by default.
	Q("FFLY_SW", "FFLY_SW_DESC", {
		get = function() return ns.IsForeverFlightTimerOn and ns.IsForeverFlightTimerOn() end,
		set = function(on) if ns.SetForeverFlightTimer then ns.SetForeverFlightTimer(on) end end }),
	Q("SET_ARROWUNIT_TITLE", "SET_ARROWUNIT_DESC", {
		get = function() return ns.GetNativeArrowMeters and ns.GetNativeArrowMeters() end,
		set = function(on) if ns.SetNativeArrowMeters then ns.SetNativeArrowMeters(on) end end }),
	Q("SETTINGS_MINIMAP_ICON", "SETTINGS_MINIMAP_ICON_TT", {
		get = function() return ns.IsMinimapIconShown and ns.IsMinimapIconShown() end,
		set = function(on) if ns.SetMinimapIconShown then ns.SetMinimapIconShown(on) end end }),
	Q("SETTINGS_QUICKBAR", "SETTINGS_QUICKBAR_TT", {
		get = function() return ns.IsQuickBarShown and ns.IsQuickBarShown() end,
		set = function(on) if ns.SetQuickBarShown then ns.SetQuickBarShown(on) end end }),
	-- 23 Dec 2026 (Rob missed "ons minibar aan- en uitknopje" on this page): the info bar (InfoBar.lua). What is on it: Settings.
	Q("SET_INFOBAR_TITLE", "SET_INFOBAR_DESC", {
		get = function() return ns.IsInfoBarOn and ns.IsInfoBarOn() end,
		set = function(on) if ns.SetInfoBar then ns.SetInfoBar(on) end end }),
	-- 18 Nov 2026: the open-this-box button (Openables.lua). On by default: it only appears when a bag holds something
	-- you can open, and hides in combat.
	Q("FOV_Q_OPENABLES", "FOV_Q_OPENABLES_DESC", {
		get = function() return ns.IsOpenablesEnabled and ns.IsOpenablesEnabled() end,
		set = function(on) if ns.SetOpenablesEnabled then ns.SetOpenablesEnabled(on) end end }),
	-- 18 Nov 2026: the moving 3D portrait at the top left. OFF by default since the same evening (Rob via sparring:
	-- "Ja, zet hem standaard op uit" - he finds the round picture nicer); on = the 3D model.
	Q("FOV_Q_PORTRAIT3D", "FOV_Q_PORTRAIT3D_DESC", DbFlag("foreverPortrait3D", false)),
	-- 26 Nov 2026 (Rob via Sparring: "Ja, een eigen venstertje voor [rares]"): the rare-in-sight window (ForeverRares.lua).
	Q("FRALERT_SW", "FRALERT_SW_DESC", {
		get = function() return ns.IsForeverRareAlertOn and ns.IsForeverRareAlertOn() end,
		set = function(on) if ns.SetForeverRareAlert then ns.SetForeverRareAlert(on) end end }),
	-- 20 Nov 2026 (Rob: "en begin met 4, loot sparkles :)"): quest items sparkle instead of an outline
	-- (ForeverLootSparkle.lua). Off by default; switching off puts the old graphics settings back.
	Q("FLS_SW", "FLS_SW_DESC", {
		get = function() return ns.IsLootSparkleOn and ns.IsLootSparkleOn() end,
		set = function(on) if ns.SetLootSparkle then ns.SetLootSparkle(on) end end }),
	-- 20 Nov 2026 (Rob: "Ja" to layout D with an old/new switch): tabs on the right (new, default) or on top (old).
	Q("FOV_LAYOUT_SW", "FOV_LAYOUT_SW_DESC", {
		get = function() return ns.IsForeverNewLayout and ns.IsForeverNewLayout() end,
		set = function(on) if ns.SetForeverNewLayout then ns.SetForeverNewLayout(on) end end }),
	KeySwitch("SET_FOREVER_RANKGLOW_TITLE"), -- old-rank edge
	-- 19 Nov 2026 (Rob via sparring: "Op beide vragen ja"): a door to the rank choice window, right under the old-rank
	-- switch. An `action` entry: a button instead of a switch (QuietGroups), and the search
	-- bar opens the window itself.
	{ action = true, title = "FRANK_CHOOSE_TITLE", tip = "FRANK_CHOOSE_DESC", keys = "FRANK_CHOOSE_KEYS",
		fn = function() if ns.ShowForeverRanks then ns.ShowForeverRanks() end end },
	KeySwitch("FOV_KEYS_SW_MO"), -- mouseover on the key block
	GROUP_SWITCHES[1], -- group panel
	GROUP_SWITCHES[2], -- marker bar
	Q("SET_FIREWORKS_TITLE", "SET_FIREWORKS_DESC", {
		get = function() return ns.IsLevelUpFireworksOn and ns.IsLevelUpFireworksOn() end,
		set = function(on) if ns.SetLevelUpFireworks then ns.SetLevelUpFireworks(on) end end }),
	-- 20 Dec 2026 (Rob via Sparring 20-12: "a en b"): winter coat + New Year countdown (WinterTheme.lua).
	Q("WINTER_SW", "WINTER_SW_DESC", {
		get = function() return ns.IsWinterLookOn and ns.IsWinterLookOn() end,
		set = function(on) if ns.SetWinterLook then ns.SetWinterLook(on) end end }),
	Q("NEWYEAR_SW", "NEWYEAR_SW_DESC", {
		get = function() return ns.IsNewYearCountdownOn and ns.IsNewYearCountdownOn() end,
		set = function(on) if ns.SetNewYearCountdown then ns.SetNewYearCountdown(on) end end }),
	-- 20 Dec 2026 (Rob: "kunnen we dat als een knop in de settings zetten"): the game's damage numbers (CameraZoom.lua).
	Q("SET_DMGNUM_TITLE", "SET_DMGNUM_DESC", {
		get = function() return not (ns.IsDamageNumbersOn and ns.IsDamageNumbersOn() == false) end,
		set = function(on) if ns.SetDamageNumbers then ns.SetDamageNumbers(on) end end }),
	Q("SET_CAMERAFAR_TITLE", "SET_CAMERAFAR_DESC", {
		get = function() return ns.IsCameraFarOn and ns.IsCameraFarOn() end,
		set = function(on) if ns.SetCameraFar then ns.SetCameraFar(on, true) end end }),
	-- 12 dec 2026 (checkup K3, Rob: "Ja, met twee keuzes (Aanbevolen)"): reset, at the bottom of Forever's settings page.
	-- The same question as in Midnight (SettingsPage.lua ns.AskResetMH).
	{ head = "SET_RESET_HEAD" },
	{ action = true, title = "SET_RESET_BTN", tip = "SET_RESET_TT",
		fn = function() if ns.AskResetMH then ns.AskResetMH() end end },
}
-- 21 Nov 2026 (Rob via sparring: "spar"/"ore"/"herb"/"glow" must find the sparkle and the ore and herb switches): extra
-- search words, English like the other search words; the switch's own title and text are searched in every language.
local QUIET_WORDS = {
	SET_FOREVER_DONOW_TITLE = "do this now donow window popup list todo to do gone missing show hide always auto",
	SET_FOREVER_DONOW_COMBAT_TITLE = "do this now donow window fight combat keep hide",
	FPROC_SW = "proc procs clearcasting free spell icon buff bonus talent",
	FPROC_MOVE = "proc procs icon move place drag size",
	FROLL_SW = "loot roll rolls need greed pass dice upgrade better group dungeon raid",
	FTCARD_SW = "talent talents point points build level up ding card popup",
	WINTER_SW = "winter christmas xmas holly snow hat theme look decoration",
	SET_DMGNUM_TITLE = "damage numbers floating combat text fct healing numbers scrolling text",
	NEWYEAR_SW = "new year newyear countdown clock midnight fireworks december 31",
	FLS_SW ="sparkle sparkles loot quest item glow outline",
	FNODE_ICON_SW = "ore ores herb herbs node nodes vein mining herbalism gather icon sparkle",
	FNODE_GLOW_SW = "ore ores herb herbs node nodes vein mining herbalism gather glow sparkle",
	-- 26 Nov 2026: Rob searched "cast bars" and found only the old-rank edge.
	SET_CS_TOGGLE_TITLE = "cast casts dangerous warning enemy spell interrupt kick icon combat safety",
	SET_CS_BARS_TITLE = "cast bar bars castbar dangerous warning enemy spell interrupt move",
	SET_CS_IMPORTANT_TITLE = "cast casts important dangerous warning enemy spell",
	SET_CS_SPEAK_TITLE = "cast casts speak voice tts text to speech dangerous warning",
	SET_MBUFF_TOGGLE_TITLE = "buff buffs missing icon reminder",
	FFOOD_BTN_SW = "food eat eating xp experience well fed button icon buff",
	FSCROLL_BTN_SW = "scroll scrolls mage comprehend comprehension translate untranslated read button icon",
	SET_PICKUP_TITLE = "upgrade loot bag bags gear notice better",
	SET_ARROWSIZE_TITLE = "arrow size bigger smaller route",
	SET_ARROWUNIT_TITLE = "arrow meters metres yards distance route",
	SETTINGS_MINIMAP_ICON = "minimap icon button",
	SETTINGS_QUICKBAR = "quick bar quickbar buttons reload",
	SET_INFOBAR_TITLE = "info bar infobar mini bar minibar level xp gear durability bags gold coordinates fps ping",
	FCLICK_SW = "click heal heals healing clicks danders dandersframes frames party raid mouse cast offheal",
	FCLICK_KEEP_SW = "click heal left target targeting offheal cat bear form danders",
	FRALERT_SW = "rare rares elite in sight alert window popup toast nameplate",
	FDEATH_SW = "death die died dead ghost corpse spirit healer graveyard resurrection sickness run back",
	SET_RESET_BTN = "reset defaults default start over fresh new install wipe clear data settings", -- K3, 12 dec 2026
}
for _, q in ipairs(QUIET) do
	if q.title and QUIET_WORDS[q.title] then
		q.words = QUIET_WORDS[q.title]
	end
end

--- 23 Dec 2026 (Rob on the new Settings window: "Ik vind het echt supertof uitzien", and that he "had ... toch ook
--- verwacht" this page "in diezelfde sfeer"): Quiet helpers is drawn with the Settings window's own pieces
--- (SettingsWindow.lua ns.SettingsKit): groups with an icon, cards in two columns, slide switches, and the explanation in
--- a bar at the bottom. This table only says WHERE a row of QUIET is shown: { head, icon, heads, { title, icon, rows } … }.
--- A row nobody put here lands by itself on the last card of the group that has its `head` in `heads`.
local QUIET_GROUPS = {
	{ "FOV_Q_HEAD_LEVELING", "starthere", { "FOV_Q_HEAD_LEVELING" },
		{ "FOV_Q_HEAD_LEVELING", "starthere", "SET_FOREVER_DONOW_TITLE", "SET_FOREVER_DONOW_COMBAT_TITLE",
				"SET_FOREVER_DIRECTION_TITLE", "FTALENT_SW", "FTCARD_SW", "FTALENT_HEALEARLY_SW",
			"FOV_Q_QUESTHINT", "FCQWIN_SW", "FSTUCK_SW", "FWB_SW", "FXPRATE_SW", "FREST_SW" },
		{ "SETWIN_C_ROUTES", "smc_flight", "SET_ARROWSIZE_TITLE", "SET_ARROWUNIT_TITLE", "FROUTE_SW", "FFLY_SW", "FDEATH_SW",
			"FDENT_SW", "FCRATE_SW" } },
	{ "FOV_Q_HEAD_WINDOWS", "home", { "FOV_Q_HEAD_WINDOWS", "FOV_Q_HEAD_TOOLTIPS" },
		{ "FOV_Q_HEAD_WINDOWS", "home", "FOV_Q_TRAINALL", "FOV_Q_TRAINERAUTO", "FRANK_LIST_SW", "FENCH_SW",
			"SET_FOREVER_BARLAYOUT_TITLE" },
		{ "FOV_Q_HEAD_TOOLTIPS", "guide", "FOV_PROF_SW_USEDFOR", "FALT_SW", "FOV_Q_GEARTIP", "FOV_Q_DISENCHANT" } },
	{ "FOV_Q_HEAD_PROFS", "professions", { "FOV_Q_HEAD_PROFS" },
		{ "FOV_Q_HEAD_PROFS", "smc_herbalism", "FGATHER_SW", "FNODE_ICON_SW", "FNODE_GLOW_SW", "FOV_PROF_SW_TOOLGUARD",
			"SET_FOREVER_TOOLNEED_TITLE" },
		{ "FOV_TAB_PROFS", "professions", "FWRIT_SW", "FOV_Q_DISENCHANTNEXT", "FOV_Q_DISENCHANTCLICK" } },
	{ "FOV_Q_HEAD_WARN", "events", { "FOV_Q_HEAD_WARN" },
		{ "FOV_Q_HEAD_WARN", "events", "FOV_Q_BAGS", "FBAG_EARLY_SW", "FDUR_SW", "FOV_Q_REST", "FOV_Q_POLE", "FRALERT_SW" },
		{ "SETWIN_C_REMIND", "consumables", "FBAGUP_SW", "FCVEND_SW", "FCVEND_ALERT_SW", "SET_PICKUP_TITLE" } },
	{ "SET_SEC_COMBAT", "raids", { "SET_SEC_COMBAT" },
		{ "SETWIN_C_CASTS", "raids", "SET_CS_TOGGLE_TITLE", "SET_CS_BARS_TITLE", "SET_CS_IMPORTANT_TITLE",
			"SET_CS_SPEAK_TITLE", "SET_CS_PREVIEW" },
		{ "FOV_TAB_DUNG", "dungeons", "FDG_CARD_SW", "FROLL_SW", "FTHREAT_SW", "FTANKALARM_SW", "SET_FOREVER_PARTY_TITLE",
			"FPARTY_DUR_SW", "SET_MARK_TOGGLE_TITLE" },
		{ "SETWIN_C_OTHER", "tier", "FPROC_SW", "FPROC_MOVE", "FPULL_SW", "FRANGE_SW", "FSHIELD_SW",
				"FTOUR_OFFER_SW" } },
	{ "FOV_Q_HEAD_BUFFS", "academy", { "FOV_Q_HEAD_BUFFS", "FCLICK_HEAD" },
		{ "FOV_Q_HEAD_BUFFS", "academy", "SET_MBUFF_TOGGLE_TITLE", "FFOOD_BTN_SW", "FSCROLL_BTN_SW", "SET_BLESSTIP_TITLE",
			"FBLESS_BTN_SW", "FSBUFF_SW",
			"SET_THANKS_TITLE" },
		{ "FCLICK_HEAD", "macros", "FCLICK_SW", "FCLICK_KEEP_SW", "FCARD_OPEN", "FCARD_FADE_SW" } },
	{ "FOV_Q_HEAD_SCREEN", "toolbox", { "FOV_Q_HEAD_SCREEN" },
		{ "SETWIN_C_FUN", "achievements", "SET_FIREWORKS_TITLE", "WINTER_SW", "NEWYEAR_SW", "FOV_Q_PORTRAIT3D", "FLS_SW" },
		{ "SETWIN_C_GAMEVIEW", "world", "SET_DMGNUM_TITLE", "SET_CAMERAFAR_TITLE" },
		{ "SETWIN_C_BUTTONS", "toolbox", "SETTINGS_MINIMAP_ICON", "SETTINGS_QUICKBAR", "SET_INFOBAR_TITLE", "FOV_Q_OPENABLES",
			"FOV_LAYOUT_SW", "FOV_KEYS_SW_MO", "SET_FOREVER_RANKGLOW_TITLE", "FRANK_CHOOSE_TITLE", "SET_FOREVER_PARTY_TITLE" } },
}
local QUIET_RESET = "SET_RESET_BTN" -- not on a card: always in view, under the groups

--- The groups as the kit draws them: { header, icon, cards = { { title, icon, items } } }; every item points back to its
--- row of QUIET (`index`), so the search and "Show this setting" find it. @return groups, itemOf (index → item), groupOf
local function QuietGroups()
	local itemOf, groupOf, free = {}, {}, {}
	local mirror, titleOf = {}, {}
	for _, section in ipairs(ns.GetSettingsDefs and ns.GetSettingsDefs() or {}) do
		for _, d in ipairs(section.items or {}) do
			mirror[d.name], titleOf[d.var] = d, d.name
		end
	end
	for i, q in ipairs(QUIET) do
		if q.title then
			local it = { var = "quiet" .. i, index = i, name = q.title, tip = q.tip, kind = "toggle", get = q.get, set = q.set,
				mirror = mirror[q.title] }
			if q.action then
				it.kind, it.fn, it.button, it.get = "action", q.fn, "FOV_TOOL_OPEN", function() end
			elseif q.cycle then
				it.kind, it.fmt, it.short, it.options = "dropdown", q.fmt, q.short, {}
				for n, v in ipairs(q.cycle) do
					it.options[n] = { value = v, text = function() return q.fmt(v) end }
				end
			end
			itemOf[i] = it
			free[q.title] = free[q.title] or {}
			table.insert(free[q.title], i) -- a list: the group panel is in QUIET twice
		end
	end
	local groups, byHead = {}, {}
	for _, plan in ipairs(QUIET_GROUPS) do
		local g = { header = plan[1], icon = plan[2], cards = {} }
		groups[#groups + 1] = g
		for _, head in ipairs(plan[3]) do
			byHead[head] = g
		end
		for c = 4, #plan do
			local card = { title = plan[c][1], icon = plan[c][2], items = {} }
			local on = {}
			for n = 3, #plan[c] do
				local title = plan[c][n]
				local i = free[title] and table.remove(free[title], 1)
				if i then
					local it = itemOf[i]
					local p = it.mirror and it.mirror.parent
					it.parentDef = p and on[titleOf[p]] or nil -- a step in, under the switch it needs
					on[title] = it
					card.items[#card.items + 1] = it
					groupOf[i] = g
				end
			end
			if #card.items > 0 then
				g.cards[#g.cards + 1] = card
			end
		end
	end
	local g
	for i, q in ipairs(QUIET) do
		if q.head then
			g = byHead[q.head]
		elseif not groupOf[i] and q.title ~= QUIET_RESET then
			g = g or groups[#groups]
			table.insert(g.cards[#g.cards].items, itemOf[i])
			groupOf[i] = g
		end
	end
	return groups, itemOf, groupOf
end
ns._ForeverQuietGroups = QuietGroups -- for the offline check
ns._ForeverQuiet = QUIET

--- The kit names the game's fonts; here they are the overview's own.
local function QuietText(parent, font, justify)
	local role, size = "text", 13
	if font == "GameFontNormal" then
		role, size = "textB", 14
	elseif font == "GameFontHighlightSmall" then
		size = 12
	end
	local fs = Text(parent, role, size)
	fs:SetJustifyH(justify or "LEFT")
	return fs
end

local function DrawQuiet(card)
	local kit, V, c = ns.SettingsKit, card.view, ns.SettingsKit.Colors()
	for i, g in ipairs(card.groups) do
		kit.PaintGroupButton(card.rail[i], g, g == card.group, false, nil, c)
	end
	card.child:SetHeight(kit.LayoutCards(V, card.group.cards, card.full, false, c))
	kit.PaintInfo(V)
end

local function BuildQuietPage(f, x0, rightW)
	local page, kit = f.pages.quiet, ns.SettingsKit
	local card = Card(page)
	page.card = card
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns:L("FOV_LABEL_QUIET"), "FOV_TIP_CARD_QUIET")
	card.all = Button(card, 150)
	card.all:SetHeight(22)
	card.all:SetPoint("TOPRIGHT", -12, -8)
	card.all:SetLabel(ns:L("FOV_Q_ALLSETTINGS"))
	Tip(card.all, ns:L("FOV_Q_ALLSETTINGS"), ns:L("SETWIN_OPEN_TIP"))
	card.all:SetScript("OnClick", function()
		if ns.ShowSettingsWindow then
			ns.ShowSettingsWindow()
		end
	end)
	if not kit then
		return -- SettingsWindow.lua did not load: "All settings" says the rest
	end
	local TOP, RAIL, INFO = 38, 168, 98
	card.groups, card.itemOf, card.groupOf = QuietGroups()
	card.group = card.groups[1]
	local right = CreateFrame("Frame", nil, card)
	right:SetPoint("TOPLEFT", RAIL + 12, -TOP)
	right:SetPoint("BOTTOMRIGHT", 0, 0)
	card.sf, card.child = S.Scroll(right, 0, INFO + 14, 50)
	card.full = rightW - RAIL - 12 - 8 - 14 - 4
	local V = kit.NewView({
		body = card.child, fs = QuietText, pad = 10, gap = 10, rowMin = 30, infoMin = INFO, choiceW = 92, dots = false, wrapTitles = true,
		Draw = function()
			DrawQuiet(card)
		end,
		-- 15 Dec 2026: with the promise about fights.
		Hint = function()
			return ns:L("FOV_Q_INTRO") .. "|n" .. ns:L("FIGHT_PROMISE_F")
		end,
	})
	card.view = V
	local bar = kit.MakeInfo(V, right)
	bar:SetPoint("BOTTOMLEFT", 8, 8)
	bar:SetPoint("BOTTOMRIGHT", -12, 8)
	card.rail = {}
	for i, g in ipairs(card.groups) do
		local b = kit.MakeGroupButton(V, card, 26)
		b:SetPoint("TOPLEFT", 8, -(TOP + (i - 1) * 39))
		b:SetSize(RAIL, 37)
		kit.Overs(b, V)
		b:SetScript("OnClick", function()
			card.group, V.infoDef = g, nil
			V.Draw()
			card.sf.Reset()
		end)
		card.rail[i] = b
	end
	-- 12 Dec 2026 (K3): "Reset Midnight Helper" stays at the bottom and asks first (ns.AskResetMH).
	for i, q in ipairs(QUIET) do
		if q.title == QUIET_RESET then
			card.reset = Button(card, RAIL)
			card.reset:SetPoint("BOTTOMLEFT", 8, 8)
			card.reset:SetLabel(ns:L(q.title))
			card.reset:SetScript("OnClick", q.fn)
			card.reset:HookScript("OnEnter", function()
				V.infoDef = card.itemOf[i]
				V.Draw()
			end)
		end
	end
end

--- Gear → Tools (17 Nov 2026): every tool card the old window had in Forever that has no tab here
--- (ns.ToolsLaunchpadVisible: stat coach, Pawn and key exports, nameplate colours, FPS panel …), plus what only had
--- a command or the old window's menu: move mode, quick bar, "New in this version", changelog, the settings panel.
local TOOLS_ON_TABS = { KEYSHUB_TITLE = true, HOME_FOREVER_BTN_HOWTO = true, HOME_FOREVER_TRAINER_HEADER = true,
	FPROF_TITLE = true, FMAC_TITLE = true, FVEND_TITLE = true, FWEAP_TITLE = true, KEYBLOCK_TITLE = true,
	TAB_MACROS = true }
local TOOL_EXTRAS = {
	-- Move is a switch, not a window: the button says "Close" while it is on (Rob, 26 Nov 2026: "eigenlijk moet hij op dat
	-- moment op close staan").
	{ nameKey = "FOV_TOOL_MOVE", descKey = "CMDLIST_MOVE", icon = "Interface\\Icons\\INV_Misc_Map_01", slash = "/mh move",
		isOn = function() return ns.IsMoveModeOn and ns.IsMoveModeOn() end,
		open = function() if ns.MoveModeSlash then ns.MoveModeSlash("") end end },
	-- 11 Dec 2026 (day plan of Sparring 11-12, job 3): stuck on a quest (ForeverStuck.lua).
	{ nameKey = "FSTUCK_TITLE", descKey = "FSTUCK_TOOL_DESC", icon = "Interface\\Icons\\INV_Misc_Map02", slash = "/mh stuck",
		open = function() if ns.ShowForeverStuck then ns.ShowForeverStuck() end end },
	-- 11 Dec 2026 (Rob via Sparring: "1, 2 en 7."): "I have 30 minutes" (ForeverTime.lua).
	{ nameKey = "FTIME_TOOL_NAME", descKey = "FTIME_TOOL_DESC", icon = "Interface\\Icons\\INV_Misc_PocketWatch_01",
		slash = "/mh time", open = function() if ns.ShowForeverTime then ns.ShowForeverTime() end end },
	{ nameKey = "FOV_TOOL_BAR", descKey = "CMDLIST_BAR", icon = "Interface\\Icons\\INV_Misc_Bag_08", slash = "/mh bar",
		open = function() if ns.MH_ToggleQuickBar then ns.MH_ToggleQuickBar() end end },
	{ nameKey = "FOV_TOOL_NEW", descKey = "CMDLIST_NEW", icon = "Interface\\Icons\\INV_Misc_Note_01", slash = "/mh new",
		open = function() if ns.NewChoicesSlash then ns.NewChoicesSlash("") end end },
	{ nameKey = "FOV_TOOL_CHANGELOG", descKey = "CMDLIST_CHANGELOG", icon = "Interface\\Icons\\INV_Misc_Book_09",
		slash = "/mh changelog", open = function() if ns.ShowChangelogWindow then ns:ShowChangelogWindow(true) end end },
	{ nameKey = "FOV_Q_ALLSETTINGS", descKey = "SETWIN_OPEN_TIP", icon = "Interface\\Icons\\INV_Misc_Gear_01",
		slash = "/mh settings", open = function() if ns.ShowSettingsWindow then ns.ShowSettingsWindow() end end },
}

local function BuildListPage(f, key, x0, rightW, labelKey, tipKey)
	local page = f.pages[key]
	local card = Card(page)
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns.UTF8Upper(ns:L(labelKey)), tipKey)
	card.sf, card.child = S.Scroll(card, 36, 8, 50)
	card.rowW = rightW - 22 - 8
	card.child:SetWidth(card.rowW)
	card.rows = {}
	page.card = card
	return card
end

--------------------------------------------------------------------------------
-- Card pages (23 Dec 2026, Rob on the Settings window: "Zo wil ik het echt wel hebben"): Tools, Commands and What is what
-- in the look of the Settings window and Quiet helpers, drawn with the same kit (ns.SettingsKit, SettingsWindow.lua).
--------------------------------------------------------------------------------
local CARD_TOP, CARD_RAIL = 38, 168

--- Deal rows over cards. plan = { { title key, icon, id, id, ... }, ... }. A row nobody placed lands on the last card, so a
--- new tool, command or topic is never lost; an empty card is left out.
local function Deal(plan, items)
	local byId, used, cards = {}, {}, {}
	for _, d in ipairs(items) do
		byId[d.id] = d
	end
	for i, p in ipairs(plan) do
		local list = {}
		for k = 3, #p do
			local d = byId[p[k]]
			if d and not used[d] then
				used[d] = true
				list[#list + 1] = d
			end
		end
		cards[i] = { title = p[1], header = p[1], icon = p[2], items = list }
	end
	for _, d in ipairs(items) do
		if not used[d] then
			table.insert(cards[#cards].items, d)
		end
	end
	for i = #cards, 1, -1 do
		if #cards[i].items == 0 then
			table.remove(cards, i)
		end
	end
	return cards
end

--- The row `id` of a page: made once, for the kit knows a row by its table (the light under the mouse, the pulse).
local function CardRow(card, id)
	local d = card.defs[id]
	if not d then
		d = { id = id, kind = "action" }
		card.defs[id] = d
	end
	return d
end

local function RailButton(card, i)
	local b = card.rail[i]
	if not b then
		b = ns.SettingsKit.MakeGroupButton(card.view, card, 26)
		b:SetPoint("TOPLEFT", 8, -(CARD_TOP + (i - 1) * 39))
		b:SetSize(CARD_RAIL, 37)
		ns.SettingsKit.Overs(b, card.view)
		b:SetScript("OnClick", function(self)
			card.Pick(self._group.header)
		end)
		card.rail[i] = b
	end
	return b
end

--- The groups in which something has every typed word, each as one card with a way to its group.
local function CardHits(card, groups, query)
	local words, specs, counts = {}, {}, {}
	for w in query:lower():gmatch("%S+") do
		words[#words + 1] = w
	end
	for _, g in ipairs(groups) do
		local items = {}
		for _, one in ipairs(g.cards) do
			for _, d in ipairs(one.items) do
				local hay, ok = d.words(), true
				for _, w in ipairs(words) do
					ok = ok and hay:find(w, 1, true) ~= nil
				end
				if ok then
					items[#items + 1] = d
				end
			end
		end
		if #items > 0 then
			counts[g.header] = #items
			specs[#specs + 1] = { title = g.header, icon = g.icon, items = items, open = function()
				card.Pick(g.header)
			end }
		end
	end
	return specs, counts
end

local function DrawCardPage(card)
	local kit, V, o = ns.SettingsKit, card.view, card.o
	local c, groups = kit.Colors(), o.groups(card)
	local specs, counts
	if V.query ~= "" then
		specs, counts = CardHits(card, groups, V.query)
	else
		local sel
		for _, g in ipairs(groups) do
			if g.header == card.sel then
				sel = g
			end
		end
		sel = sel or groups[1]
		card.sel, specs = sel and sel.header, sel and sel.cards or {}
	end
	if card.rail then
		for i, g in ipairs(groups) do
			local b = RailButton(card, i)
			local n = counts and counts[g.header]
			kit.PaintGroupButton(b, g, not counts and g.header == card.sel, false, n, c)
			b:SetAlpha(counts and not n and 0.4 or 1)
			b:Show()
		end
		for i = #groups + 1, #card.rail do
			card.rail[i]:Hide()
		end
	end
	card.child:SetHeight(kit.LayoutCards(V, specs, card.full, counts ~= nil or #specs == 1, c))
	kit.PaintInfo(V)
	if card.find then
		card.find.box:Paint(c.win, c.border)
		card.find.clear:SetShown(card.search:GetText() ~= "")
		card.find.hint:SetShown(card.search:GetText() == "")
		kit.Ink(card.find.hint, c.muted)
		kit.Ink(card.find.clear.text, c.muted)
		card.search:SetTextColor(c.body[1], c.body[2], c.body[3])
		card.none:SetShown(#specs == 0)
	end
	if o.draw then
		o.draw(card, c)
	end
	card.sf.UpdateThumb()
end

--- The round search box at the top right, as in the Settings window: x or Escape empties it.
local function CardSearch(card, right)
	local V, box = card.view, CreateFrame("Frame", nil, card)
	box:SetSize(190, 26)
	box:SetPoint("TOPRIGHT", -12, -6)
	box.box = ns.SettingsKit.RoundBox(box, 13)
	box.icon = box:CreateTexture(nil, "ARTWORK")
	box.icon:SetSize(13, 13)
	box.icon:SetPoint("LEFT", 10, -1)
	box.icon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
	local e = CreateFrame("EditBox", nil, box)
	e:SetPoint("TOPLEFT", 29, -2)
	e:SetPoint("BOTTOMRIGHT", -26, 2)
	e:SetAutoFocus(false)
	e:SetMaxLetters(60)
	box.hint = Text(box, "text", 13)
	box.hint:SetPoint("LEFT", e, "LEFT", 1, 0)
	box.hint:SetText((ns:L("FOV_CMDS_SEARCH"):gsub("%s*:%s*$", "")))
	local file, size, flags = box.hint:GetFont()
	if file then
		e:SetFont(file, size, flags or "")
	else
		e:SetFontObject("GameFontHighlight")
	end
	box.clear = CreateFrame("Button", nil, box)
	box.clear:SetSize(22, 22)
	box.clear:SetPoint("RIGHT", -4, 0)
	box.clear.text = Text(box.clear, "text", 13)
	box.clear.text:SetPoint("CENTER")
	box.clear.text:SetText("x")
	local function Empty()
		e:SetText("")
		e:ClearFocus()
	end
	box.clear:SetScript("OnClick", Empty)
	e:SetScript("OnEscapePressed", Empty)
	e:SetScript("OnEnterPressed", e.ClearFocus)
	e:SetScript("OnTextChanged", function(self)
		local q = (self:GetText() or ""):gsub("^%s+", ""):gsub("%s+$", "")
		local other = q ~= V.query
		if other then
			V.query, V.infoDef = q, nil
		end
		V.Draw()
		if other then
			card.sf.Reset()
		end
	end)
	card.find, card.search = box, e
	card.none = Text(right, "text", 13)
	card.none:SetPoint("TOPLEFT", 12, -6)
	card.none:SetText(ns:L(card.o.none))
	card.none:Hide()
end

--- o = { groups = function(card) → { { header, icon, cards = { { title, icon, items } } } }, rail, none (= with a search box:
--- the text for "nothing found"), hint (= with a bar at the bottom: its text), view = sizes and fonts for the kit, draw }.
local function BuildCardPage(f, key, x0, rightW, labelKey, tipKey, o)
	local card, kit = Card(f.pages[key]), ns.SettingsKit
	f.pages[key].card = card
	card:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	card.label = Label(card, ns.UTF8Upper(ns:L(labelKey)), tipKey)
	if not kit then
		return card -- SettingsWindow.lua did not load
	end
	local INFO, left = 54, o.rail and CARD_RAIL + 12 or 0
	local right = CreateFrame("Frame", nil, card)
	right:SetPoint("TOPLEFT", left, -CARD_TOP)
	right:SetPoint("BOTTOMRIGHT", 0, 0)
	card.o, card.defs, card.rail = o, {}, o.rail and {} or nil
	card.sf, card.child = S.Scroll(right, 0, o.hint and INFO + 14 or 8, 50)
	card.full = rightW - left - 8 - 14 - 4
	local v = o.view
	v.body, v.fs, v.pad, v.gap, v.infoMin, v.wrapTitles, v.byHeight = card.child, QuietText, 10, 10, INFO, true, true
	v.labelFont, v.choiceW = "GameFontNormal", 92
	v.Draw = function()
		DrawCardPage(card)
	end
	v.Hint = function()
		return ns:L(o.hint)
	end
	card.view = kit.NewView(v)
	if o.hint then
		local bar = kit.MakeInfo(card.view, right)
		bar:SetPoint("BOTTOMLEFT", 8, 8)
		bar:SetPoint("BOTTOMRIGHT", -12, 8)
	end
	if o.none then
		CardSearch(card, right)
	end
	function card.Pick(header)
		card.sel, card.view.infoDef, card.view.query = header, nil, ""
		if card.search then
			card.search:SetText("")
			card.search:ClearFocus()
		end
		card.view.Draw()
		card.sf.Reset()
	end
	return card
end

local function FillCardPage(card, refresh)
	if card.view then
		card.view.Draw()
		if not refresh then
			card.sf.Reset()
		end
	end
end

--- Tools: which card a tool is on, by its nameKey.
local TOOL_CARDS = {
	{ "SETWIN_C_BUTTONS", "toolbox", "FOV_TOOL_MOVE", "FOV_TOOL_BAR", "NPCOL_BTN", "NPCOL_TIP_NAME", "FPS_TITLE" },
	{ "FOV_G_WORLD", "world", "FSTUCK_TITLE", "FTIME_TOOL_NAME", "GOLDRATE_TITLE", "NAV_TOOL_BOARD" },
	{ "SETWIN_GENERAL", "settings", "FOV_TOOL_NEW", "FOV_TOOL_CHANGELOG", "FOV_Q_ALLSETTINGS" },
}

local function ToolGroups(card)
	local list, items = {}, {}
	if ns.ToolsLaunchpadVisible then
		local ok, l = pcall(ns.ToolsLaunchpadVisible, TOOLS_ON_TABS)
		list = ok and type(l) == "table" and l or {}
	end
	for _, t in ipairs(TOOL_EXTRAS) do
		list[#list + 1] = t
	end
	for i, t in ipairs(list) do
		local d = CardRow(card, t.nameKey)
		d.label = ns:L(t.nameKey)
		d.note = ns:L(t.descKey) .. (t.slash and ("|n|cffa08a70" .. t.slash .. "|r") or "")
		-- "Close" = Blizzard's own CLOSE string (the client's language).
		d.button = function()
			return (t.isOn and t.isOn()) and (CLOSE or "Close") or ns:L("FOV_TOOL_OPEN")
		end
		d.rowClick = false
		d.fn = function()
			if t.open then
				t.open()
			end
		end
		items[i] = d
	end
	return { { header = "FOV_SUB_TOOLS", icon = "toolbox", cards = Deal(TOOL_CARDS, items) } }
end

--- Every /mh command with its one line, grouped as the old command list (CommandList.lua, the same table and the same "is
--- it for this player" rule), with a search box. The first group is long: four cards. Other groups are one card.
local CMD_ICONS = { CMDLIST_GRP_MAIN = "home", CMDLIST_GRP_WEEK = "smc_weekly", CMDLIST_GRP_GEAR = "enchants",
	CMDLIST_GRP_GROUP = "account", CMDLIST_GRP_CONTENT = "dungeons", CMDLIST_GRP_ROUTE = "smc_flight",
	CMDLIST_GRP_LOOK = "toolbox", CMDLIST_GRP_LOOKUP = "guide", CMDLIST_GRP_PROBE = "addons" }
local CMD_SHORT = { CMDLIST_GRP_PROBE = "CMDLIST_SHORT_PROBE", CMDLIST_GRP_CONTENT = "FDUNG_BTN" } -- a heading too long for the column on the left
local CMD_CARDS = { CMDLIST_GRP_MAIN = {
	{ "SETWIN_C_WINDOWS", "home", "/mh", "/mh overview", "/mh donow", "/mh order", "/mh play", "/mh alts", "/mh rares",
		"/mh settings", "/mh new", "/mh changelog" },
	{ "FOV_TAB_KEYS", "macros", "/mh mykeys", "/mh block", "/mh apply", "/mh presses", "/mh macros", "/mh clickheal",
		"/mh clickcard", "/mh colors" },
	{ "TAB_FAQ", "guide", "/mh help", "/mh faq", "/mh tour", "/mh report", "/mh survey", "/mh lang" },
	{ "SETWIN_C_OTHER", "events" },
} }

local function CmdGroups(card)
	local groups = {}
	for _, grp in ipairs(ns.MH_COMMANDS or {}) do
		local items = {}
		for _, it in ipairs(grp.items or {}) do
			if not ns.CommandItemShown or ns.CommandItemShown(it) then
				local d = CardRow(card, it.cmd)
				d.label, d.note, d.tip = it.cmd, it.descKey and ns:L(it.descKey) or "", "FOV_CMD_CLICK_TIP"
				d.words = function()
					return (it.cmd .. " " .. d.note):lower()
				end
				-- 12 dec 2026 (checkup F2): a click puts the command in the chat box (it does NOT run it: many need a word
				-- after them). Only the command itself: cut at the first argument hint ("[N]", "<name>", "on|off").
				d.fn = function()
					local text = it.cmd:match("^(.-)%s+%S*[%[<|]") or it.cmd
					text = text:gsub("%s+$", "")
					if text ~= it.cmd then
						text = text .. " "
					end
					if ChatFrame_OpenChat then
						ChatFrame_OpenChat(text)
					end
				end
				items[#items + 1] = d
			end
		end
		if #items > 0 then
			local icon = CMD_ICONS[grp.headKey] or "guide"
			groups[#groups + 1] = { header = CMD_SHORT[grp.headKey] or grp.headKey, icon = icon,
				cards = Deal(CMD_CARDS[grp.headKey] or { { grp.headKey, icon } }, items) }
		end
	end
	return groups
end

--- Gear → What is what (28 Nov 2026; Rob via Sparring: "... een soort info-pagina maken voor het forever-gedeelte ..."
--- → "allebei", and on the plan "beide ja, en dus ook de pet advies :)"). One short explanation per Forever system, a
--- "Show me" button to the place in MH that belongs to it, and a search box. The facts are only what two independent
--- research rounds agreed on (C:\Users\RobHu\Tools\verhuizing\whatiswhat-beide-eens-28-11.md); texts FWIW_<id>_T/_B/_K.
--- show = a page key, { find = shop key } (Find → In town), { slash = "/mh" sub-command }, or a function.
local function WiwReagentKey()
	local _, cls = UnitClass("player")
	if cls == "HUNTER" or cls == "WARRIOR" then
		return "arrows"
	elseif cls == "ROGUE" then
		return "thief"
	end
	return "reagent"
end
local WIW_TOPICS = {
	{ id = "WRITS", show = { find = "writs" } },
	{ id = "CRATES", show = { find = "crates" } },
	{ id = "FAVOR", show = "rep" },
	{ id = "TRADE", show = "rep" },
	{ id = "POUCH", show = { find = "writs" } },
	{ id = "LEGACY", show = "legacy" },
	{ id = "CAMP", show = "camp" },
	{ id = "DUALSPEC", show = "play" },
	{ id = "RANKS", show = "trainer" },
	{ id = "REAGENTS", show = function()
		ns.ShowForeverFind("shop", WiwReagentKey())
	end },
	{ id = "TALENTED", show = "legacy" },
	{ id = "REST", show = { slash = "rest go" } },
	{ id = "SICK", show = { slash = "ghost test" } },
	{ id = "CQ", show = "cq" },
	{ id = "COMP", show = "profs", cls = "MAGE" },
	{ id = "PETS", show = "cq", cls = "HUNTER" },
	-- 29 Nov 2026 (Rob via Sparring: "ja leg ook uit hoe ik de pets trucs leer, ... welke pets we eigenlijk het beste
	-- kunnen gebruiken, ook een apart stuk over bv rare pets"): three hunter-pet topics next to PETS. Facts: only what two
	-- rounds agreed on (C:\Users\RobHu\Tools\verhuizing\pets2-beide-eens-29-11.md); no coordinates in the text (HandyNotes
	-- is All Rights Reserved): the rare list has MH's own places with the arrow.
	{ id = "PETTRICKS", show = "cq", cls = "HUNTER" },
	{ id = "PETBEST", show = "play", cls = "HUNTER" },
	{ id = "PETRARE", show = function()
		ns.ShowForeverFind("rare", "worth")
	end, cls = "HUNTER" },
	-- 29 Nov 2026 (Rob via Sparring: "ik wil alles :)"): 15 more, the game words MH names without explaining them. Facts =
	-- only what two independent rounds agreed on (C:\Users\RobHu\Tools\verhuizing\whatiswhat2-beide-eens-29-11.md).
	{ id = "STATS", show = function()
		ns.ShowForeverFind("weapon")
	end },
	{ id = "WEAPONSKILL", show = function()
		ns.ShowForeverFind("weapon")
	end },
	{ id = "REPUTATION", show = "rep" },
	{ id = "PVP", show = "rep" },
	{ id = "RAIDS", show = "week" },
	{ id = "COINS", show = "rep" },
	{ id = "DUNGEONWORDS", show = "dungeons" },
	{ id = "TRIBUTE", show = "dungeons" },
	{ id = "ELITE", show = function()
		ns.ShowForeverFind("rare", "worth")
	end },
	{ id = "DISPEL", show = "quiet" },
	{ id = "DURABILITY", show = { find = "repair" } },
	{ id = "TRAVEL", show = { find = "flight" } },
	{ id = "TOOLS", show = "profs" },
	{ id = "AUTOATTACK", show = "keys" },
	{ id = "POISONS", show = { find = "thief" }, cls = "ROGUE" },
	-- 1 Dec 2026 (Rob via Sparring: "dat ik niet weer tegen diezelfde vragen aanloop"): 7 beginner topics; only what
	-- two independent rounds agreed on (C:\Users\RobHu\Tools\verhuizing\algemeen3-9-beide-eens-01-12.md).
	{ id = "GROUPFIND", show = "dungeons" },
	{ id = "RAIDLOOT", show = "week" }, -- 30 Dec 2026: HR, SR, Master Loot, Group Loot and what to ask
	{ id = "COLORS", show = "dungeons" },
	{ id = "BAGS", show = { find = "general" } },
	{ id = "ARMOR40", show = "trainer" },
	{ id = "SLEEPBAG", show = "cq" },
	{ id = "FIRSTAID", show = "profs" },
	{ id = "RIDING", show = { find = "riding" } },
}
-- 29 Nov 2026: Do this now names some of these words; its hover and click find the topic by id (ns.ForeverWiwTopic).
local WIW_BY_ID = {}
for _, t in ipairs(WIW_TOPICS) do
	WIW_BY_ID[t.id] = t
end
--- A topic only shows once its text exists (ns:L returns the key itself when enUS lacks it): never a raw key on screen.
local function WiwReady(t)
	local k = "FWIW_" .. t.id .. "_T"
	return ns:L(k) ~= k
end

-- 2 Dec 2026 (Rob via Sparring 02-12, on his Druid: "eigenlijk wil ik dit helemaal niet op mijn druid zien. Dit zijn
-- dingen die bij mijn hunt horen." → chosen: hide another class's topics, with a switch "show all classes"). t.cls = the
-- one class a topic is for; hidden on the page AND in the search bar unless the switch is on (ns.db.foreverWiwAllClasses).
local function WiwAllClasses()
	return ns.db and ns.db.foreverWiwAllClasses and true or false
end
local function WiwForMe(t)
	if not t.cls or WiwAllClasses() then
		return true
	end
	local _, cls = UnitClass("player")
	return cls == t.cls
end
local WIW_ALLCLASSES = { kind = "toggle", name = "FWIW_ALLCLASSES", tip = "FWIW_TIP_ALLCLASSES",
	get = WiwAllClasses,
	set = function(on)
		if ns.db then
			ns.db.foreverWiwAllClasses = on and true or nil
		end
		if ns.ForeverSearchReset then
			ns.ForeverSearchReset()
		end
	end }

-- 29 Nov 2026 (Rob, testing What is what: "ik koos iets in what is what en mis een back knop :)"): where "Back" goes.
-- { page = the page you came from, wiw = the What is what topic to scroll to } or nil. Set by a jump (Show me, a search
-- hit into What is what, the Now button), cleared by a tab click, closing the window, or using Back.
local backTo = nil

local function WiwShow(t)
	local s = t.show
	-- Every Show me (a /mh one leaves the window on What is what, so Back simply stays hidden then).
	backTo = { page = "wiw", wiw = t.id }
	if type(s) == "function" then
		s()
	elseif type(s) == "string" then
		ns.ShowForeverOverviewPage(s)
	elseif type(s) == "table" and s.find and ns.ShowForeverFind then
		ns.ShowForeverFind("shop", s.find)
	elseif type(s) == "table" and s.slash and SlashCmdList and SlashCmdList["MIDNIGHTHELPER"] then
		SlashCmdList["MIDNIGHTHELPER"](s.slash)
	end
end

--- The words a topic is found by: its title, its text and its extra search words (FWIW_<id>_K), in lower case.
local function WiwWords(t)
	return (ns:L("FWIW_" .. t.id .. "_T") .. " " .. ns:L("FWIW_" .. t.id .. "_B") .. " "
		.. ns:L("FWIW_" .. t.id .. "_K")):lower()
end

--- 23 Dec 2026: the topics by subject, one group each in the column on the left (Deal: a new one lands in the last).
local WIW_GROUPS = {
	{ "FOV_G_WORLD", "world", "REST", "SICK", "DURABILITY", "TRAVEL", "RIDING", "BAGS", "COLORS", "ELITE" },
	{ "FOV_TAB_CLASS", "academy", "DUALSPEC", "RANKS", "REAGENTS", "CQ", "COMP", "PETS", "PETTRICKS", "PETBEST", "PETRARE",
		"POISONS" },
	{ "FOV_TAB_LEGACY", "achievements", "LEGACY", "TALENTED", "CAMP", "SLEEPBAG" },
	{ "FOV_G_FIGHT", "raids", "STATS", "WEAPONSKILL", "AUTOATTACK", "DISPEL", "ARMOR40" },
	{ "FOV_TAB_DUNG", "dungeons", "GROUPFIND", "DUNGEONWORDS", "TRIBUTE", "RAIDS", "RAIDLOOT" },
	{ "FOV_SUB_REP", "currency", "FAVOR", "TRADE", "REPUTATION", "PVP", "COINS" },
	{ "FOV_TAB_PROFS", "professions", "WRITS", "CRATES", "POUCH", "TOOLS", "FIRSTAID" },
}

local function WiwGroups(card)
	local items = {}
	for _, t in ipairs(WIW_TOPICS) do
		if WiwReady(t) and WiwForMe(t) then
			local d = CardRow(card, t.id)
			d.label, d.note = ns:L("FWIW_" .. t.id .. "_T"), ns:L("FWIW_" .. t.id .. "_B")
			d.button, d.buttonTip, d.rowClick = "FWIW_SHOWME", "FWIW_TIP_SHOWME", false
			d.words = function()
				return WiwWords(t)
			end
			d.fn = function()
				WiwShow(t)
			end
			items[#items + 1] = d
		end
	end
	local groups = Deal(WIW_GROUPS, items)
	for _, g in ipairs(groups) do
		g.cards = { g }
	end
	return groups
end

--- 2 Dec 2026: "show all classes", left of the search box; since 23 Dec the Settings window's slide switch.
local function DrawWiwSwitch(card, c)
	local kit, row = ns.SettingsKit, card.allcls
	if not row then
		local V = kit.NewView({ body = card, fs = QuietText, pad = 7, rowMin = 26, Draw = card.view.Draw })
		row = kit.MakeRow(V)
		V.rows[1] = row
		row:SetPoint("RIGHT", card.find, "LEFT", -18, 0)
		row:HookScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
			GameTooltip:SetText(ns:L(WIW_ALLCLASSES.name), 1, 0.82, 0.2)
			GameTooltip:AddLine(ns:L(WIW_ALLCLASSES.tip), 0.9, 0.9, 0.9, true)
			GameTooltip:Show()
		end)
		row:HookScript("OnLeave", function()
			GameTooltip:Hide()
		end)
		card.allcls = row
	end
	-- First with room to spare, to know how long the name is; then as wide as it needs.
	kit.PaintRow(row, WIW_ALLCLASSES, 400, true, c)
	kit.PaintRow(row, WIW_ALLCLASSES, math.min(280, math.ceil(row.label:GetStringWidth() or 150) + 44), true, c)
end

--- Questions (FAQ), 12 Dec 2026: the shared list from Modules/Faq.lua in this window's own fonts.
local function BuildFaqPage(f, x0, rightW)
	local card = BuildListPage(f, "faq", x0, rightW, "TAB_FAQ", "FOV_TIP_TAB_FAQ")
	if not ns.FaqBuild then
		return
	end
	local STYLE = { intro = { "text", 12, A.dim }, head = { "head2", 13, A.label }, q = { "textB", 13 },
		a = { "text", 12, A.dim } }
	card.faq = ns.FaqBuild(card.child, {
		text = function(parent, kind)
			local s = STYLE[kind] or STYLE.a
			local fs = Text(parent, s[1], s[2], s[3])
			fs:SetWordWrap(true)
			return fs
		end,
	})
	card.faq:Layout(card.rowW)
end

local function FillFaqPage(f)
	local card = f.pages.faq and f.pages.faq.card
	if card and card.faq then
		card.label:SetText(ns.UTF8Upper(ns:L("TAB_FAQ")))
		card.faq:Refresh()
	end
end

local function WiwRow(card, i)
	local r = card.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, card.child)
	r:SetWidth(card.rowW)
	local sep = r:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(A.edge[1], A.edge[2], A.edge[3], 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT")
	sep:SetPoint("BOTTOMRIGHT")
	-- A soft light behind the row a search hit jumps to (as Quiet helpers does).
	r.flash = r:CreateTexture(nil, "BACKGROUND")
	r.flash:SetAllPoints()
	r.flash:SetColorTexture(1, 1, 1, 0.10)
	r.flash:Hide()
	r.go = Button(r, 96)
	r.go:SetHeight(22)
	r.go:SetPoint("TOPRIGHT", -2, -6)
	r.go:SetLabel(ns:L("FWIW_SHOWME"))
	Tip(r.go, ns:L("FWIW_SHOWME"), ns:L("FWIW_TIP_SHOWME"))
	r.name = Text(r, "textB", 14, A.gold)
	r.name:SetPoint("TOPLEFT", 4, -8)
	r.name:SetWidth(card.rowW - 120)
	r.name:SetWordWrap(false)
	r.body = Text(r, "text", 13, A.text)
	r.body:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -6)
	r.body:SetWidth(card.rowW - 12)
	if r.body.SetSpacing then
		r.body:SetSpacing(2)
	end
	card.rows[i] = r
	return r
end

local function CmdRow(card, i)
	local r = card.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, card.child)
	r:SetWidth(card.rowW)
	r.cmd = Text(r, "textB", 13, A.gold)
	r.cmd:SetPoint("TOPLEFT", 4, -2)
	r.cmd:SetWidth(180)
	r.cmd:SetWordWrap(false)
	r.desc = Text(r, "text", 12, A.text)
	r.desc:SetPoint("TOPLEFT", 190, -2)
	r.desc:SetWidth(card.rowW - 196)
	r.head = Text(r, "head2", 13, A.label)
	r.head:SetPoint("TOPLEFT", 4, -6)
	-- 12 dec 2026 (checkup F2): a click puts the command in the chat box (it does NOT run it: many need a word after
	-- them); hover shows the whole command, also when the 180 px column cuts it off.
	r:EnableMouse(true)
	r:SetScript("OnEnter", function(self)
		if not self._cmd then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(self._cmd, 1, 0.82, 0.2)
		if self._desc and self._desc ~= "" then
			GameTooltip:AddLine(self._desc, 0.9, 0.9, 0.9, true)
		end
		GameTooltip:AddLine(ns:L("FOV_CMD_CLICK_TIP"), 0.55, 0.78, 1, true)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	r:SetScript("OnMouseUp", function(self)
		if not self._cmd then
			return
		end
		-- Only the command itself: cut at the first argument hint ("[N]", "<name>", "on|off").
		local text = self._cmd:match("^(.-)%s+%S*[%[<|]") or self._cmd
		text = text:gsub("%s+$", "")
		if text ~= self._cmd then
			text = text .. " "
		end
		if ChatFrame_OpenChat then
			ChatFrame_OpenChat(text)
		end
	end)
	card.rows[i] = r
	return r
end

-- Step 4: the page starts 30 px lower (switch row of "Your class"), so the rows are 19 px apart instead of 21.
local TOC_ROWS, TOC_STEP = 14, 19

--- How you play page (step 4, 17 Nov 2026): left a "contents" card (one line per section, click = jump there; the
--- direction button and the other-roles switch), right the whole text with real headings, scrolling.
local function BuildPlayPage(f, x0, rightW)
	local page = f.pages.play
	local tocW = math.floor(rightW * 0.28)
	local toc = Card(page)
	toc:SetPoint("TOPLEFT", f, "TOPLEFT", x0, SUB_TOP)
	toc:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x0, 16)
	toc:SetWidth(tocW)
	toc.label = Label(toc, ns:L("FOV_LABEL_TOC"), "FOV_TIP_CARD_TOC")
	toc.rows = {}
	for i = 1, TOC_ROWS do
		local b = CreateFrame("Button", nil, toc)
		b:SetHeight(TOC_STEP - 1)
		b:SetPoint("TOPLEFT", 14, -32 - (i - 1) * TOC_STEP)
		b:SetPoint("RIGHT", -10, 0)
		b.t = Text(b, "textB", 13)
		b.t:SetPoint("LEFT")
		b.t:SetPoint("RIGHT")
		b.t:SetWordWrap(false)
		-- 25 Nov 2026 (tabs): the chosen tab gets a soft bar behind it.
		b.sel = b:CreateTexture(nil, "BACKGROUND")
		b.sel:SetPoint("TOPLEFT", -6, 1)
		b.sel:SetPoint("BOTTOMRIGHT", 4, -1)
		b.sel:SetColorTexture(1, 1, 1, 0.10)
		b.sel:Hide()
		b:SetScript("OnEnter", function(self)
			local r, g, bl = Accent()
			self.t:SetTextColor(r, g, bl)
		end)
		b:SetScript("OnLeave", function(self)
			self.t:SetTextColor(self.col[1], self.col[2], self.col[3])
		end)
		b.col = A.text
		toc.rows[i] = b
	end
	toc.dir = Button(toc, tocW - 28)
	toc.dir:SetPoint("BOTTOMLEFT", 14, 44)
	toc.dir:SetScript("OnClick", function()
		if ns.ShowForeverDirection then
			ns.ShowForeverDirection()
		end
	end)
	Tip(toc.dir, ns:L("FOV_DIR_BTN"), ns:L("FOV_TIP_DIR_BTN"))
	toc.roles = Button(toc, tocW - 28)
	toc.roles:SetPoint("BOTTOMLEFT", 14, 14)
	toc.roles:SetScript("OnClick", function()
		f.allRoles = not f.allRoles
		ns.ForeverOverviewFill()
	end)
	Tip(toc.roles, ns:L("FOV_ROLES_BTN_TIP_TITLE"), ns:L("FOV_TIP_ROLES_BTN"))
	local body = Card(page)
	body:SetPoint("TOPLEFT", toc, "TOPRIGHT", 12, 0)
	body:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -RIGHT_PAD, 16)
	body.label = Label(body, "", "FOV_TIP_TAB_PLAY")
	-- 29 Nov 2026 (Rob: "Hoe zet ik hem aan? Mijn what to press. Ik vraag Carola, zie hem staan en ze ziet hem niet."):
	-- the What to press panel on/off right here, where the order is explained (it is off by itself above the early levels).
	body.order = Button(body, 140)
	body.order:SetHeight(20)
	body.order:SetPoint("TOPRIGHT", -10, -8)
	body.order:SetLabel(ns:L("FORDER_BTN"))
	Tip(body.order, ns:L("FORDER_BTN"), ns:L("FORDER_TIP_BTN"))
	local function OrderBtnState()
		body.order:SetActive(ns.IsForeverOrderPanelOn and ns.IsForeverOrderPanelOn() or false)
	end
	body.order:SetScript("OnClick", function()
		if ns.SetForeverOrderPanel and ns.IsForeverOrderPanelOn then
			ns.SetForeverOrderPanel(not ns.IsForeverOrderPanelOn())
		end
		OrderBtnState()
	end)
	body.order:HookScript("OnShow", OrderBtnState)
	body.label:SetPoint("RIGHT", body.order, "LEFT", -6, 0)
	body.label:SetWordWrap(false)
	body.sf, body.child = S.Scroll(body, 34, 10, 60)
	body.textW = (rightW - tocW - 12) - 22 - 12
	body.secs = {}
	page.toc, page.body = toc, body
end

--- One heading + text pair on the How you play page (made when needed).
local function PlaySection(body, i)
	local s = body.secs[i]
	if s then
		return s
	end
	s = {}
	s.head = Text(body.child, "head", 19, A.gold)
	s.head:SetWidth(body.textW)
	s.text = Text(body.child, "text", 14)
	s.text:SetWidth(body.textW)
	if s.text.SetSpacing then
		s.text:SetSpacing(3)
	end
	body.secs[i] = s
	return s
end

local function Build()
	if win then
		return win
	end
	A = S.T()
	-- Layout D (20 Nov 2026): decided once, here, before any page reads W / RIGHT_PAD / SUB_TOP.
	NEW_LAYOUT = ns.IsForeverNewLayout()
	if NEW_LAYOUT then
		W, H = 1100, 600
		RIGHT_PAD = 16 + VTAB_W + 12
		SUB_TOP = TOP_Y -- no switch row on top: the sub-tabs sit in the right column
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverOverview", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 0, 60)
	f:SetFrameStrata("DIALOG")
	-- 20 Dec 2026: holly and a copper ribbon around the overview, 15 - 26 Dec (WinterTheme.lua).
	if ns.WinterDecorate then
		ns.WinterDecorate(f, "forever", "Forever overview")
	end
	-- Shift+scroll resizes, Escape closes (DialogPopup.lua).
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	-- A solid layer under the gradient (Rob, 17 Nov 2026, after the 1.0 gradient: still "bovenin een beetje" showing
	-- through). Two opaque layers: nothing of the world can shine through, whatever the gradient does with alpha.
	f:SetBackdropColor(A.bgBottom[1], A.bgBottom[2], A.bgBottom[3], 1)
	f:SetBackdropBorderColor(A.gold[1], A.gold[2], A.gold[3], 1)
	-- Warm vertical gradient (own WHITE8X8 layer, no textures of anyone else).
	local bg = f:CreateTexture(nil, "BACKGROUND")
	bg:SetPoint("TOPLEFT", 1, -1)
	bg:SetPoint("BOTTOMRIGHT", -1, 1)
	bg:SetTexture("Interface\\Buttons\\WHITE8X8")
	if bg.SetGradient and CreateColor then
		bg:SetGradient("VERTICAL", CreateColor(unpack(A.bgBottom)), CreateColor(unpack(A.bgTop)))
	else
		bg:SetVertexColor(A.bgTop[1], A.bgTop[2], A.bgTop[3], A.bgTop[4])
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	-- Layout D is bigger: a Shift+scroll size saved for the old 920x520 window could push it off a small screen. On every
	-- opening the scale is lowered (never raised) until the whole window fits; clamping keeps it on screen.
	f:HookScript("OnShow", function(self)
		local sw, sh = UIParent:GetWidth(), UIParent:GetHeight()
		local s = self:GetScale() or 1
		if sw and sh and sw > 0 and sh > 0 then
			local fit = math.min((sw - 20) / W, (sh - 20) / H)
			if s > fit and fit > 0.3 then
				self:SetScale(fit)
			end
		end
	end)

	-- Header: title, tabs, close.
	f.title = Text(f, "head", 22, A.gold)
	f.title:SetPoint("TOPLEFT", 22, -14)
	-- 2 Jan 2027 (Rob via Sparring 02-01: "Ja de naam mag op meerdere plekken in het spel voorkomen"): the name of the
	-- Forever addon itself. It replaces the line "for WoW Forever" that stood under "MIDNIGHT HELPER" since 21 Nov 2026.
	f.title:SetText("MIDNIGHT HELPER FOREVER")
	-- No Dock button here. Rob, 17 Nov 2026 (via sparring, verbatim): "het knopje dock en undock is eigenlijk nergens
	-- meer nodig. Want waar gaan we het in godsnaam aan vastplakken?" - the overview IS the main window in Forever. A
	-- window that was docked before is undocked once.
	if f._mhDockBtn then
		f._mhDockBtn:Hide()
		f._mhDockBtn:SetScript("OnShow", function(self)
			self:Hide()
		end)
	end
	if ns.IsMidnightDialogDocked and ns.SetMidnightDialogDocked and ns.IsMidnightDialogDocked(f) then
		pcall(ns.SetMidnightDialogDocked, f, false, f:GetName())
	end
	local line = f:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(A.gold[1], A.gold[2], A.gold[3], 0.35)
	line:SetPoint("TOPLEFT", 1, LINE_Y)
	line:SetPoint("TOPRIGHT", -1, LINE_Y)
	line:SetHeight(1)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -2, -2)
	-- "All tools" (the old window) is gone since 17 Nov 2026: everything it had in Forever has a place here (gear →
	-- Tools and Commands), and the old window is not shown in Forever any more (UI.lua ToggleMainWindow/ShowMainUI).
	-- The gear: quiet helpers, tools, commands (a group of pages, see GROUPS.gear); again = back to Now.
	-- A game icon, not a glyph: our fonts have no gear sign (and lint [14] forbids emoji).
	local gear = Button(f, 30)
	gear:SetHeight(22)
	gear:SetPoint("TOPRIGHT", -34, -15)
	gear.icon = gear:CreateTexture(nil, "OVERLAY")
	gear.icon:SetSize(16, 16)
	gear.icon:SetPoint("CENTER")
	gear.icon:SetTexture("Interface\\Icons\\INV_Misc_Gear_01")
	gear.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	gear:SetScript("OnClick", function()
		backTo = nil
		-- 12 dec 2026 (checkup F14): "Click again to go back" now really goes back to the page you came from (it always
		-- went to Now). Nothing remembered (opened straight on a gear page) = Now, as before.
		if PAGE_GROUP[f.page] == "gear" then
			f.page = f.beforeGear or "now"
			f.beforeGear = nil
		else
			f.beforeGear = f.page
			f.page = f.lastInGroup.gear or "quiet"
		end
		ns.ForeverOverviewFill()
	end)
	Tip(gear, ns:L("FOV_LABEL_QUIET"), ns:L("FOV_TIP_GEAR"))
	f.gear = gear
	-- 16 Dec 2026 (Rob via Sparring 16-12: "Dat wil ik ook" — a guided tour with Next, like DropCounter's; "forever"):
	-- "? Tour" starts the Forever tour (ForeverTour.lua, on the engine of Tour.lua). Left of the gear.
	local tourBtn = Button(f, 64)
	tourBtn:SetHeight(22)
	tourBtn:SetPoint("TOPRIGHT", gear, "TOPLEFT", -6, 0)
	tourBtn:SetLabel(ns:L("FOV_TOUR_BTN"))
	tourBtn:SetScript("OnClick", function()
		if ns.StartForeverTour then
			ns.StartForeverTour()
		end
	end)
	Tip(tourBtn, ns:L("FOV_TOUR_BTN"), ns:L("FOV_TIP_TOUR"))
	f.tourBtn = tourBtn
	-- The search bar (18 Nov 2026, Rob via sparring: "wat we nog missen in de forever versie is net zo een uitgebreide
	-- zoek functie (bar) als in de midnight versie" … "in principe moet je alles kunnen vinden"; "ik volg jullie
	-- advies"). In the title row between the name and the gear. Midnight's matcher (NavSearch.lua) with the list of
	-- ns.ForeverSearchIndex below; its result list is restyled in style A.
	do
		local WHITE8 = "Interface\\Buttons\\WHITE8X8"
		local sb = CreateFrame("Frame", nil, f, "BackdropTemplate")
		-- Starts where the title ends, whatever font the client draws it in (was a fixed 270, too narrow for "FOREVER").
		sb:SetPoint("TOPLEFT", f.title, "TOPRIGHT", 20, 0)
		sb:SetPoint("TOPRIGHT", tourBtn, "TOPLEFT", -10, 1)
		sb:SetHeight(24)
		sb:SetBackdrop({ bgFile = WHITE8, edgeFile = WHITE8, edgeSize = ns.EdgeSize() })
		sb:SetBackdropColor(A.card[1], A.card[2], A.card[3], 0.95)
		sb:SetBackdropBorderColor(A.edge[1], A.edge[2], A.edge[3], 0.9)
		local box = CreateFrame("EditBox", "MidnightHelperForeverSearchBox", sb)
		box:SetPoint("TOPLEFT", 8, -2)
		box:SetPoint("BOTTOMRIGHT", -8, 2)
		box:SetAutoFocus(false)
		box:SetMaxLetters(60)
		if not box:SetFont(A.fonts.text, 13, "") then
			box:SetFont(A.fallback.text, 13, "")
		end
		box:SetTextColor(A.text[1], A.text[2], A.text[3])
		local hint = Text(sb, "text", 13, A.dim)
		hint:SetPoint("LEFT", 8, 0)
		hint:SetPoint("RIGHT", -8, 0)
		hint:SetWordWrap(false)
		hint:SetText(ns:L("FOV_SEARCH_HINT"))
		local function ShowHint()
			hint:SetShown(box:GetText() == "" and not box:HasFocus())
		end
		box:SetScript("OnEditFocusGained", ShowHint)
		box:SetScript("OnEditFocusLost", ShowHint)
		box:SetScript("OnTextChanged", ShowHint)
		box:SetScript("OnEscapePressed", function(self)
			self:SetText("")
			self:ClearFocus()
		end)
		box:SetScript("OnEnterPressed", function(self)
			if ns.NavSearchEnter then
				ns.NavSearchEnter(self)
			end
		end)
		Tip(box, (ns:L("FOV_CMDS_SEARCH"):gsub("%s*:%s*$", "")), ns:L("FOV_SEARCH_TIP"))
		box._mhNavParent = f
		box._mhNavName = "MidnightHelperForeverSearchDrop"
		box._mhNoMatchKey = "FOV_SEARCH_NONE"
		box._mhNavOnCreate = function(drop)
			if drop.SetBackdropColor then
				drop:SetBackdropColor(A.bgBottom[1], A.bgBottom[2], A.bgBottom[3], 0.98)
				drop:SetBackdropBorderColor(A.gold[1], A.gold[2], A.gold[3], 0.9)
			end
			for _, r in ipairs(drop.rows or {}) do
				S.Font(r.fs, A.fonts.text, 13, A.fallback.text)
				r.fs:SetTextColor(A.text[1], A.text[2], A.text[3])
			end
			if drop.more then
				S.Font(drop.more, A.fonts.text, 11, A.fallback.text)
			end
		end
		if ns.NavSearchAttach then
			ns.NavSearchAttach(box)
		end
		f:HookScript("OnHide", function()
			box:SetText("")
			box:ClearFocus()
			f._modelSet = nil -- set the moving portrait again on the next opening
		end)
		f.search = box
	end
	-- Tabs on their own row under the title (plan step 1: 7 tabs and long German words did not fit next to the title).
	-- TAB_SLOTS equal widths, so the row stays put when a tab is added.
	-- Layout D: the same buttons as a column on the right (placed in RelayoutTabs, because a group's sub-tabs open
	-- under its tab), and the open page's name centred where the tab row was.
	f.tabs = {}
	local tabW = NEW_LAYOUT and VTAB_W or math.floor((W - 32 - (TAB_SLOTS - 1) * 6) / TAB_SLOTS)
	if NEW_LAYOUT then
		f.pageName = Text(f, "head", 20, A.gold)
		f.pageName:SetPoint("TOP", 0, TAB_Y - 2)
		f.pageName:SetWidth(W - 2 * (16 + LEFT_W))
		f.pageName:SetJustifyH("CENTER")
		f.pageName:SetWordWrap(false)
	end
	for i = 1, #TABS do
		local t = TABS[i]
		local b = Button(f, tabW)
		if NEW_LAYOUT then
			b:SetHeight(VTAB_H)
		else
			b:SetPoint("TOPLEFT", 16 + (i - 1) * (tabW + 6), TAB_Y)
		end
		b:SetLabel(ns:L(t.key))
		b:SetScript("OnClick", function()
			backTo = nil -- you chose a tab yourself: no way back to show
			f.beforeGear = nil -- F14: a tab click ends the gear's "go back"
			if t.group then
				f.page = f.lastInGroup[t.group] or GROUPS[t.group][1].page
				ns.ForeverOverviewFill()
			elseif t.page then
				f.page = t.page
				ns.ForeverOverviewFill()
			elseif t.fn then
				t.fn()
			end
		end)
		b.page, b.group, b.labelKey = t.page, t.group, t.key
		Tip(b, ns:L(t.key), ns:L(t.tip))
		f.tabs[i] = b
	end
	-- Pages: the left column (portrait, level) stays, the right part switches.
	f.page = "now"
	f.lastInGroup = {}
	f.pages = {}
	for _, key in ipairs({ "now", "play", "talents", "cq", "camp", "extras", "legacy", "trainer", "find", "keys", "profs", "dungeons", "chars", "week", "rep", "l60", "quiet", "tools", "cmds", "wiw", "faq" }) do
		local p = CreateFrame("Frame", nil, f)
		p:SetAllPoints(f)
		p:Hide()
		f.pages[key] = p
	end
	-- The switch row of a tab with several pages ("Your class": How you play · Class quests · Camping), at TOP_Y.
	local x0s = 16 + LEFT_W + 12
	f.subRows = {}
	for g, list in pairs(GROUPS) do
		local row = CreateFrame("Frame", nil, f)
		row:SetSize(W - x0s - 16, 24)
		row:SetPoint("TOPLEFT", x0s, TOP_Y)
		row.btns = {}
		-- Old layout: 160 wide, narrower when the row has five (31 Dec 2026).
		local bw = math.min(160, math.floor((W - x0s - 16 - (#list - 1) * 6) / #list))
		for i, p in ipairs(list) do
			-- Layout D: the row's buttons become small indented tabs in the right column (RelayoutTabs places them).
			local b = Button(NEW_LAYOUT and f or row, NEW_LAYOUT and (VTAB_W - VSUB_IN) or bw)
			b:SetHeight(NEW_LAYOUT and VSUB_H or 22)
			if not NEW_LAYOUT then
				b:SetPoint("TOPLEFT", (i - 1) * (bw + 6), 0)
			end
			b:SetLabel(ns:L(p.key))
			Tip(b, ns:L(p.key), ns:L(p.tip))
			b:SetScript("OnClick", function()
				backTo = nil
				f.page = p.page
				ns.ForeverOverviewFill()
			end)
			b.page, b.labelKey = p.page, p.key
			row.btns[i] = b
		end
		row:Hide()
		f.subRows[g] = row
	end

	-- Left: portrait, name, race · class, XP, level seal.
	local left = Card(f)
	left:SetPoint("TOPLEFT", 16, TOP_Y)
	left:SetPoint("BOTTOMLEFT", 16, 16)
	left:SetWidth(LEFT_W)
	f.leftCard = left -- the tour's first step (ForeverTour.lua)
	local ring = Circle(left, nil, 1)
	ring:SetSize(76, 76)
	ring:SetPoint("TOP", 0, -18)
	ring:SetColorTexture(A.gold[1], A.gold[2], A.gold[3], 1)
	local por = Circle(left, nil, 2)
	por:SetSize(70, 70)
	por:SetPoint("CENTER", ring)
	f.portrait = por
	f.portraitRing = ring
	-- Moving portrait (18 Nov 2026, Rob via sparring: "is dit te animeren, ?" → "ja doe maar"): a 3D PlayerModel of you,
	-- breathing and blinking (idle animation). Option b of the plan: a square box with a gold edge, because a model
	-- ignores round masks and only a rectangle clip holds it (MidnightToast.lua: "PlayerModels renderen buiten hun
	-- frame-rect"). The flat round picture stays as the fallback (switch off, or the model loads nothing).
	do
		local W8 = "Interface\\Buttons\\WHITE8X8"
		local box = CreateFrame("Frame", nil, left, "BackdropTemplate")
		box:SetSize(76, 76)
		box:SetPoint("CENTER", ring)
		box:SetBackdrop({ bgFile = W8, edgeFile = W8, edgeSize = 2 })
		box:SetBackdropColor(0.07, 0.05, 0.04, 1)
		box:SetBackdropBorderColor(A.gold[1], A.gold[2], A.gold[3], 1)
		local clip = CreateFrame("Frame", nil, box)
		clip:SetPoint("TOPLEFT", 2, -2)
		clip:SetPoint("BOTTOMRIGHT", -2, 2)
		if clip.SetClipsChildren then
			clip:SetClipsChildren(true)
		end
		local m = CreateFrame("PlayerModel", nil, clip)
		m:SetAllPoints(clip)
		if m.EnableMouse then
			m:EnableMouse(false)
		end
		-- Rob's screenshot (Troll, 18 Nov 2026): the model sat off-centre, mostly hair. A portrait zoom set before the
		-- model has loaded is not used (AFGELEID): set the face camera again once it has loaded.
		pcall(m.SetScript, m, "OnModelLoaded", function(self)
			pcall(function()
				if self.SetPortraitZoom then
					self:SetPortraitZoom(1)
				end
				if self.SetCamDistanceScale then
					self:SetCamDistanceScale(1)
				end
				if self.SetPosition then
					self:SetPosition(0, 0, 0)
				end
				if self.RefreshCamera then
					self:RefreshCamera()
				end
			end)
		end)
		box:Hide()
		f.portraitBox, f.portraitModel = box, m
	end
	f.portraitTip = HoverOver(left, ring)
	f.name = Text(left, "head", 22, A.text)
	f.name:SetPoint("TOP", ring, "BOTTOM", 0, -8)
	f.name:SetWidth(LEFT_W - 16)
	f.name:SetJustifyH("CENTER")
	f.who = Text(left, "text", 13, A.dim)
	f.who:SetPoint("TOP", f.name, "BOTTOM", 0, -2)
	f.who:SetWidth(LEFT_W - 16)
	f.who:SetJustifyH("CENTER")
	-- XP bar and rested (Rob: empty space between name and seal).
	f.xpBg = left:CreateTexture(nil, "ARTWORK")
	f.xpBg:SetColorTexture(0, 0, 0, 0.5)
	f.xpBg:SetSize(LEFT_W - 36, 8)
	f.xpBg:SetPoint("TOP", f.who, "BOTTOM", 0, -14)
	f.xpFill = left:CreateTexture(nil, "ARTWORK", nil, 1)
	f.xpFill:SetPoint("TOPLEFT", f.xpBg)
	f.xpFill:SetHeight(8)
	f.xpText = Text(left, "text", 12, A.dim)
	f.xpText:SetPoint("TOP", f.xpBg, "BOTTOM", 0, -4)
	f.xpText:SetJustifyH("CENTER")
	-- 21 Nov 2026: a fixed width, so the second line (time to level, ForeverXPRate.lua) wraps instead of running out.
	f.xpText:SetWidth(LEFT_W - 12)
	f.xpTip = HoverOver(left, f.xpBg)
	-- Gold (product plan step 2: "Deze week + geld").
	f.gold = Text(left, "text", 13, A.text)
	f.gold:SetPoint("TOP", f.xpText, "BOTTOM", 0, -8)
	f.gold:SetJustifyH("CENTER")
	HoverOver(left, f.gold, ns:L("FOV_GOLD_FMT"):format(""), ns:L("FOV_TIP_GOLD"))
	local sealRing = Circle(left, nil, 1)
	sealRing:SetSize(70, 70)
	sealRing:SetPoint("BOTTOM", 0, 22)
	sealRing:SetColorTexture(A.gold[1], A.gold[2], A.gold[3], 1)
	local seal = Circle(left, nil, 2)
	seal:SetSize(64, 64)
	seal:SetPoint("CENTER", sealRing)
	seal:SetColorTexture(A.seal[1], A.seal[2], A.seal[3], 1)
	f.sealTip = HoverOver(left, sealRing, ns:L("FOV_LEVEL"), ns:L("FOV_TIP_SEAL"))
	f.sealWord = Text(left, "head2", 10, A.gold)
	f.sealWord:SetPoint("TOP", seal, "TOP", 0, -12)
	f.sealWord:SetJustifyH("CENTER")
	f.sealLevel = Text(left, "head", 26, { 1, 0.95, 0.85 })
	f.sealLevel:SetPoint("CENTER", seal, "CENTER", 0, -6)
	f.sealLevel:SetJustifyH("CENTER")
	-- 29 Nov 2026 (Rob: "ik koos iets in what is what en mis een back knop :)"): "Back" after a jump (Show me, a search hit
	-- into What is what, the Now button). In the left column, so it stands in the same place on every page and covers
	-- nothing of the page itself. Shown by ForeverOverviewFill only while backTo points at another page.
	f.backBtn = Button(left, LEFT_W - 32)
	f.backBtn:SetHeight(24)
	f.backBtn:SetPoint("BOTTOM", sealRing, "TOP", 0, 14)
	f.backBtn:SetLabel(ns:L("FOV_BACK"))
	-- S.Button owns OnEnter (its hover colour): the tooltip goes through Tip, its text is set in ForeverOverviewFill.
	Tip(f.backBtn, ns:L("FOV_BACK"), "")
	f.backBtn:SetScript("OnClick", function()
		local b = backTo
		backTo = nil
		if not b then
			ns.ForeverOverviewFill()
		elseif b.wiw and ns.ForeverFocusWiwTopic then
			ns.ForeverFocusWiwTopic(b.wiw)
		else
			ns.ShowForeverOverviewPage(b.page)
		end
	end)
	f.backBtn:Hide()
	-- 27 Dec 2026: "Talents" on the start page, in the place of "Back" (which never shows there at the same time).
	f.talentsBtn = Button(left, LEFT_W - 32)
	f.talentsBtn:SetHeight(24)
	f.talentsBtn:SetPoint("CENTER", f.backBtn)
	f.talentsBtn:SetLabel(ns:L("FTALENT_BTN"))
	Tip(f.talentsBtn, ns:L("FTALENT_BTN"), ns:L("FTPAGE_TIP"))
	f.talentsBtn:SetScript("OnClick", function()
		backTo = { page = "now" }
		ns.ShowForeverOverviewPage("talents")
	end)
	f.talentsBtn:Hide()
	f:HookScript("OnHide", function()
		backTo = nil
	end)

	local x0 = 16 + LEFT_W + 12
	local rightW = W - x0 - RIGHT_PAD
	-- Row 1: Do this now (wide), Coming up, Class quest.
	-- Widths: the class quest card got wider in round 3 (sparring saw "Wolfsbane: the Kor G…" cut off).
	-- Round 4: Coming up wider again (its spell names were cut off), Do this now gives some of its room.
	local nowW = math.floor(rightW * 0.38)
	local soonW = math.floor(rightW * 0.30)
	local cqW = rightW - nowW - soonW - 24
	local rowH = 252
	f.now = Card(f.pages.now)
	f.now:SetPoint("TOPLEFT", x0, TOP_Y)
	f.now:SetSize(nowW, rowH)
	local acc = f.now:CreateTexture(nil, "ARTWORK")
	acc:SetPoint("TOPLEFT", 1, -1)
	acc:SetPoint("TOPRIGHT", -1, -1)
	acc:SetHeight(2)
	f.nowAccent = acc
	f.now.label = Label(f.now, ns:L("FOV_LABEL_NOW"), "FOV_TIP_CARD_NOW")
	-- 18 Nov 2026 (Rob's screenshot, Anna Example: "Class quest: Study (free scrolls from the library, o…" and its line
	-- below cut off, and the place line lying over the list): up to 3 lines each, a fixed width so the height can be
	-- measured right away, the whole text in a tooltip, and the list below starts where this text ends (FillNow).
	local mainW = nowW - 28
	f.now.title = Text(f.now, "head", 21, A.text)
	f.now.title:SetPoint("TOPLEFT", 14, -32)
	f.now.title:SetWidth(mainW)
	if f.now.title.SetMaxLines then
		f.now.title:SetMaxLines(3)
	end
	f.now.what = Text(f.now, "text", 14, A.text)
	f.now.what:SetPoint("TOPLEFT", f.now.title, "BOTTOMLEFT", 0, -4)
	f.now.what:SetWidth(mainW)
	if f.now.what.SetMaxLines then
		f.now.what:SetMaxLines(3)
	end
	f.now.place = Text(f.now, "text", 12, A.dim)
	f.now.place:SetPoint("TOPLEFT", f.now.what, "BOTTOMLEFT", 0, -3)
	f.now.place:SetWidth(mainW)
	f.now.place:SetWordWrap(true)
	if f.now.place.SetMaxLines then
		f.now.place:SetMaxLines(2)
	end
	f.now.mainHover = HoverOver(f.now, f.now.title)
	f.now.mainHover:SetPoint("BOTTOMRIGHT", f.now.place, "BOTTOMRIGHT")
	-- Plan step 2: the main line's buttons sit on the label row, so the whole list fits below.
	-- 18 Nov 2026 (Rob's screenshot: "Details" and "Show the way" lay over "DO THIS NOW"): the card is 266 px wide and
	-- the two buttons took 196 of it. Smaller buttons (their text shrinks to fit, S.Button), and the label now stops
	-- before them ("…" when a language's word is longer) instead of running under them.
	f.now.go = Button(f.now, 86)
	f.now.go:SetHeight(20)
	f.now.go:SetPoint("TOPRIGHT", -10, -8)
	f.now.go:SetLabel(ns:L("FOV_GO"))
	Tip(f.now.go, ns:L("FOV_GO"), ns:L("FOV_TIP_GO"))
	f.now.detail = Button(f.now, 58)
	f.now.detail:SetHeight(20)
	f.now.detail:SetPoint("RIGHT", f.now.go, "LEFT", -4, 0)
	f.now.detail:SetLabel(ns:L("FOV_DETAILS"))
	Tip(f.now.detail, ns:L("FOV_DETAILS"), ns:L("FOV_TIP_DETAILS"))
	f.now.label:SetPoint("RIGHT", f.now.detail, "LEFT", -6, 0)
	f.now.label:SetWordWrap(false)
	-- Every other line of the "Do this now" list (product plan step 2: the whole list, not two), scrolling, each with
	-- its own button when the small window has one for it.
	f.now.sf, f.now.child = S.Scroll(f.now, 140, 8, 44)
	f.now.more = {}
	-- Text width of a row: card − scroll insets (8 + 14) − row insets (6 + 2) − the button column (96; was 74 with a
	-- 70 px button, and "Weapon trai…" / "Profession tr…" were cut off on Rob's screenshot, 18 Nov 2026).
	f.now.textW = nowW - 22 - 8 - 96

	f.soon = Card(f.pages.now)
	f.soon:SetPoint("TOPLEFT", f.now, "TOPRIGHT", 12, 0)
	f.soon:SetSize(soonW, rowH)
	f.soon.label = Label(f.soon, ns:L("FOV_LABEL_SOON"), "FOV_TIP_CARD_SOON")
	f.soon.rows = {}
	for i = 1, 5 do
		local ic = SpellButton(f.soon, 26)
		ic:SetPoint("TOPLEFT", 14, -34 - (i - 1) * 38)
		local nm = Text(f.soon, "textB", 15, A.text)
		nm:SetPoint("TOPLEFT", ic, "TOPRIGHT", 8, 1)
		nm:SetPoint("RIGHT", f.soon, "RIGHT", -10, 0)
		nm:SetWordWrap(false)
		local lv = Text(f.soon, "text", 12, A.later)
		lv:SetPoint("TOPLEFT", nm, "BOTTOMLEFT", 0, -1)
		-- 19 Nov 2026 (Rob: "overal waar een tooltip bestaat in de game"): the name shows the spell's tooltip too, not only
		-- the icon. tipSpell is set in the fill; without it the hover stays silent.
		local hv = HoverOver(f.soon, nm)
		f.soon.rows[i] = { icon = ic, name = nm, level = lv, hover = hv }
	end

	-- "This week" (product plan step 2): resets, today's events, raid lockouts (ForeverWeek.lua, the same rows as the
	-- start page and /mh week). It took the place of the class-quest card: class quests have their own tab now, and
	-- the open step is in "Do this now" (Rob may turn this back).
	f.week = Card(f.pages.now)
	f.week:SetPoint("TOPLEFT", f.soon, "TOPRIGHT", 12, 0)
	f.week:SetSize(cqW, rowH)
	f.week.label = Label(f.week, ns:L("FOV_LABEL_WEEK"), "FOV_TIP_CARD_WEEK")
	f.week.sf, f.week.child = S.Scroll(f.week, 32, 8, 30)
	f.week.text = Text(f.week.child, "text", 13)
	f.week.text:SetPoint("TOPLEFT", 6, 0)
	f.week.text:SetPoint("RIGHT", f.week.child, "RIGHT", -4, 0)
	if f.week.text.SetSpacing then
		f.week.text:SetSpacing(4)
	end

	-- Row 2: your path (level now → +6), in equal columns that stay inside the card (Rob's screenshot: the last ran out).
	f.path = Card(f.pages.now)
	f.path:SetPoint("TOPLEFT", f.now, "BOTTOMLEFT", 0, -12)
	f.path:SetPoint("BOTTOMRIGHT", -RIGHT_PAD, 16)
	f.path.label = Label(f.path, "", "FOV_TIP_CARD_PATH")
	local pathW = rightW
	local colW = math.floor((pathW - 28) / PATH_NODES)
	f.path.track = f.path:CreateTexture(nil, "ARTWORK")
	f.path.track:SetColorTexture(A.later[1], A.later[2], A.later[3], 0.35)
	f.path.track:SetHeight(2)
	f.path.track:SetPoint("TOPLEFT", 14 + 14, -55)
	f.path.track:SetPoint("TOPRIGHT", f.path, "TOPLEFT", 14 + (PATH_NODES - 1) * colW + 14, -55)
	f.path.nodes = {}
	for i = 1, PATH_NODES do
		local n = {}
		local cx = 14 + (i - 1) * colW
		n.ring = Circle(f.path, nil, 2)
		n.ring:SetSize(28, 28)
		n.ring:SetPoint("TOPLEFT", cx, -41)
		n.dot = Circle(f.path, nil, 3)
		n.dot:SetSize(24, 24)
		n.dot:SetPoint("CENTER", n.ring)
		n.dot:SetColorTexture(0.10, 0.08, 0.06, 1)
		n.num = Text(f.path, "head", 14, A.text)
		n.num:SetPoint("CENTER", n.ring, "CENTER", 0, 0)
		n.num:SetJustifyH("CENTER")
		n.hover = HoverOver(f.path, n.ring)
		n.icon = SpellButton(f.path, 24)
		n.icon:SetPoint("TOPLEFT", n.ring, "BOTTOMLEFT", 0, -12)
		-- Two lines (Rob's screenshot, 18 Nov 2026: "Aspect of the Mon…"): a column is 168 px, the name 124 px; the card
		-- has room for a second line above the "+1 more" line.
		n.name = Text(f.path, "textB", 14, A.text)
		n.name:SetWidth(colW - 44)
		n.name:SetWordWrap(true)
		if n.name.SetMaxLines then
			n.name:SetMaxLines(2)
		end
		n.sub = Text(f.path, "text", 12, A.dim)
		n.sub:SetPoint("TOPLEFT", n.name, "BOTTOMLEFT", 0, -1)
		n.sub:SetWidth(colW - 44)
		-- 16 Dec 2026 (Rob: "De afgekapte regel zal zeer waarschijnlijk de lengte zijn"): the line may run on, up to 3
		-- lines (the card has room under the nodes); the whole text also stays in the tooltip.
		n.sub:SetWordWrap(true)
		if n.sub.SetMaxLines then
			n.sub:SetMaxLines(3)
		end
		-- 16 Dec 2026 (Rob, via Sparring 16-12, letterlijk: "Bij 30 [Bash] en 8 meer kan ik er niet op klikken om te kijken
		-- wat er werkelijk meer is."): the whole list was only on the level circle's tooltip. Now the name and the "+ N more"
		-- line carry it too (one spell per line), and a click opens the trainer page. On "Now": the full, uncut line.
		-- Round 2 (Rob: "De klik, dat werkt niet."): a plain Frame with OnMouseUp gave the tooltip but no click in his
		-- test. Now real Buttons (OnClick), one over the text and one over the icon (that one keeps the game's own spell
		-- tooltip). Both open the trainer page.
		local function OpenPage(self)
			if self.page then
				backTo = { page = "now" }
				ns.ShowForeverOverviewPage(self.page)
			end
		end
		n.textHover = CreateFrame("Button", nil, f.path)
		n.textHover:SetPoint("TOPLEFT", n.name, "TOPLEFT", 0, 0)
		n.textHover:SetPoint("BOTTOMRIGHT", n.sub, "BOTTOMRIGHT", 0, 0)
		n.textHover:SetFrameLevel(f.path:GetFrameLevel() + 5)
		n.textHover:RegisterForClicks("LeftButtonUp")
		Tip(n.textHover)
		n.textHover:SetScript("OnClick", OpenPage)
		n.iconBtn = CreateFrame("Button", nil, f.path)
		n.iconBtn:SetAllPoints(n.icon)
		n.iconBtn:SetFrameLevel(f.path:GetFrameLevel() + 5)
		n.iconBtn:RegisterForClicks("LeftButtonUp")
		Tip(n.iconBtn)
		n.iconBtn:SetScript("OnClick", OpenPage)
		f.path.nodes[i] = n
	end
	-- Legend: the colours the nodes really use (Rob's screenshot: three chips, but the nodes used one colour).
	f.path.chips = {}
	for i, key in ipairs({ "FOV_CHIP_NOW", "FOV_CHIP_LATER" }) do
		local c = S.Chip(f.path, ns:L(key))
		c:SetPoint("TOPRIGHT", -14 - (2 - i) * 70, -10)
		Tip(c, ns:L(key), ns:L(i == 1 and "FOV_TIP_CHIP_NOW" or "FOV_TIP_CHIP_LATER"))
		f.path.chips[i] = c
	end
	-- 29 Nov 2026 (Rob via Sparring: "op de hoofd pagina en niet verstopt in settings" → "vraag 2, optie B"): a button to
	-- "What is what" on the Now page, left of the legend. The page itself stays under the gear; same label and tooltip.
	f.path.wiw = Button(f.path, 130)
	f.path.wiw:SetHeight(20)
	f.path.wiw:SetPoint("RIGHT", f.path.chips[1], "LEFT", -10, 0)
	f.path.wiw:SetLabel(ns:L("FOV_SUB_WIW"))
	Tip(f.path.wiw, ns:L("FOV_SUB_WIW"), ns:L("FOV_TIP_SUB_WIW"))
	f.path.wiw:SetScript("OnClick", function()
		backTo = { page = "now" }
		ns.ShowForeverOverviewPage("wiw")
	end)

	BuildClassQuestPage(f, x0, rightW)
	BuildPlayPage(f, x0, rightW)
	BuildTalentsPage(f, x0, rightW)
	BuildTrainerPage(f, x0, rightW)
	BuildFindPage(f, x0, rightW)
	BuildKeysPage(f, x0, rightW)
	BuildProfsPage(f, x0, rightW)
	BuildDungeonsPage(f, x0, rightW)
	BuildCharsPage(f, x0, rightW)
	BuildWeekPage(f, x0, rightW)
	BuildRepPage(f, x0, rightW)
	if ns.BuildForeverLevel60Page then -- a new file: missing until the game was restarted once
		ns.BuildForeverLevel60Page(f.pages.l60, f, x0, SUB_TOP, RIGHT_PAD)
	end
	BuildQuietPage(f, x0, rightW)
	BuildCardPage(f, "tools", x0, rightW, "FOV_SUB_TOOLS", "FOV_TIP_SUB_TOOLS", { groups = ToolGroups,
		view = { noteWide = true } })
	BuildCardPage(f, "cmds", x0, rightW, "CMDLIST_TITLE", "FOV_TIP_SUB_CMDS", { groups = CmdGroups, rail = true,
		none = "FOV_SEARCH_NONE", hint = "FOV_TIP_SUB_CMDS", view = { noteInk = "body" } })
	BuildCardPage(f, "wiw", x0, rightW, "FOV_SUB_WIW", "FOV_TIP_SUB_WIW", { groups = WiwGroups, rail = true,
		none = "FWIW_NONE", draw = DrawWiwSwitch, view = { noteFont = "GameFontHighlight", noteInk = "body", noteWide = true } })
	BuildFaqPage(f, x0, rightW)
	BuildListPage(f, "extras", x0, rightW, "FOV_TAB_EXTRAS", "FOV_TIP_TAB_EXTRAS")
	-- Find and Professions: distances, names, skills and the tool in your bags change when you change zone, the client
	-- loads an item name, a skill goes up or your bags change; fill again then (not every 2 s: the order of the list
	-- must not jump under your mouse).
	f:RegisterEvent("ZONE_CHANGED_NEW_AREA")
	f:RegisterEvent("GET_ITEM_INFO_RECEIVED")
	f:RegisterEvent("SKILL_LINES_CHANGED")
	f:RegisterEvent("BAG_UPDATE_DELAYED")
	-- Dungeons & group: your group, your target (the no-XP line) and the raid info that arrives late.
	f:RegisterEvent("GROUP_ROSTER_UPDATE")
	f:RegisterEvent("PLAYER_TARGET_CHANGED")
	f:RegisterEvent("UPDATE_INSTANCE_INFO")
	local LIVE = { find = true, profs = true, dungeons = true }
	f:SetScript("OnEvent", function(self)
		if self:IsShown() and LIVE[self.page] and not self.findPending and C_Timer and C_Timer.After then
			self.findPending = true
			C_Timer.After(0.3, function()
				self.findPending = nil
				if self:IsShown() and LIVE[self.page] then
					ns.ForeverOverviewFill(true)
				end
			end)
		end
	end)
	BuildInfoPage(f, "camp", x0, rightW, "FOV_LABEL_CAMP", "FOV_TIP_CARD_CAMP", "FOV_LABEL_CAMP_HOW")
	BuildInfoPage(f, "legacy", x0, rightW, "FOV_LABEL_LEGACY", "FOV_TIP_CARD_LEGACY", "FOV_LABEL_LEGACY_HOW")
	-- Camping and Legacy read live state (an aura, points): refresh every 2 s while one of them is open.
	local acc = 0
	f:HookScript("OnUpdate", function(_, el)
		if f.page ~= "camp" and f.page ~= "legacy" and f.page ~= "trainer" then
			return
		end
		acc = acc + el
		if acc >= 2 then
			acc = 0
			ns.ForeverOverviewFill(true)
		end
	end)

	f:SetScript("OnShow", function()
		ns.ForeverOverviewFill()
		-- Rob's first test (17 Nov 2026): after a full restart the first opening showed empty tabs (font not loaded yet,
		-- AFGELEID). Set every font and text again a moment later, twice, and write what was seen to
		-- ns.db.foreverFontProbe (strings with text, how many drew nothing before and after) so a /reload can show it.
		if C_Timer and C_Timer.After and S.RefreshFonts then
			for _, delay in ipairs({ 0.1, 0.6 }) do
				C_Timer.After(delay, function()
					if not f:IsShown() then
						return
					end
					local n, before = S.FontProbe()
					S.RefreshFonts()
					local _, after = S.FontProbe()
					if ns.db then
						ns.db.foreverFontProbe = ns.db.foreverFontProbe or {}
						local p = ns.db.foreverFontProbe
						p[#p + 1] = { at = time and time() or nil, delay = delay, strings = n, emptyBefore = before,
							emptyAfter = after }
						while #p > 10 do
							table.remove(p, 1)
						end
					end
					-- 18 Nov 2026 (Rob's screenshot: the yellow Self Cast line of "Set focus" ran out of its row): row
					-- heights are measured while filling, and the fonts change size when they are set again just above.
					-- Lay the open page out once more with the final fonts (refresh = keep the scroll position).
					ns.ForeverOverviewFill(true)
				end)
			end
		end
	end)
	f:Hide()
	win = f
	return f
end

--- 10 Dec 2026 (Rob via Sparring 10-12: the wear icon "wil ik in 'Doe dit nu'"; IDEEEN "een aantrekknop met eigen
--- icoon"): a "Wear it" button shows Rob's icon (ns.FOREVER_WEAR_ICON, ForeverWear.lua) instead of the word, square, with
--- the word in its tooltip. In combat the icon is grey and the tooltip says why (ForeverWearGo refuses then anyway).
--- A bag's "Put it on" / "Swap" keeps its word. Call this BEFORE SetLabel: SetLabel fits the text to the width.
local WEAR_ICON_SIZE = 24
local wearButtons = {}
local function WearCombatLook(btn)
	local combat = InCombatLockdown and InCombatLockdown()
	btn.wearTex:SetDesaturated(combat and true or false)
	btn.tipBody = combat and ns:L("FWEAR_COMBAT") or btn.wearTipBody
end
local function SetWearIcon(btn, on)
	if not btn.normalW then
		btn.normalW, btn.normalH = btn:GetWidth(), btn:GetHeight()
	end
	if on then
		if not btn.wearTex then
			btn.wearTex = btn:CreateTexture(nil, "OVERLAY")
			btn.wearTex:SetPoint("TOPLEFT", 1, -1)
			btn.wearTex:SetPoint("BOTTOMRIGHT", -1, 1)
			btn.wearTex:SetTexture(ns.FOREVER_WEAR_ICON)
			wearButtons[#wearButtons + 1] = btn
		end
		btn.wearTex:Show()
		btn.label:Hide()
		btn:SetSize(WEAR_ICON_SIZE, WEAR_ICON_SIZE)
		btn.wearOn = true
		btn.wearTipBody = btn.tipBody
		WearCombatLook(btn)
	else
		if btn.wearTex then
			btn.wearTex:Hide()
		end
		btn.label:Show()
		btn:SetSize(btn.normalW, btn.normalH)
		btn.wearOn = nil
	end
end
do
	local wearEv = CreateFrame("Frame")
	wearEv:RegisterEvent("PLAYER_REGEN_DISABLED")
	wearEv:RegisterEvent("PLAYER_REGEN_ENABLED")
	wearEv:SetScript("OnEvent", function()
		for _, b in ipairs(wearButtons) do
			if b.wearOn then
				WearCombatLook(b)
			end
		end
	end)
end

local function SetGo(btn, fn)
	if fn then
		btn:SetScript("OnClick", function()
			fn()
		end)
		btn:Show()
	else
		btn:SetScript("OnClick", nil)
		btn:Hide()
	end
end

--- The character's whole name. Rob, 17 Nov 2026 (via Sparring 17-11), verbatim: "kunnen we hier de hele naam neerzetten?
--- Eventueel onder elkaar de voor- en de achternaam, als het te lang wordt." The overview showed only "IMA".
--- GEMETEN: Forever characters have a first and a last name (Rob's WTF folders: Anna Example, Anna Example, Anna Example).
--- NOT measured: which API gives the last name. So every candidate is written to ns.db.foreverNameProbe, and a last
--- name is only shown when the client really gives one: a candidate with a space that starts with the first name, or
--- the second value of UnitFullName when that is not the realm (AFGELEID: the folder looks like "name-realm").
--- Otherwise the first name alone, as before.
local function FullName()
	local first = UnitName and UnitName("player") or ""
	local probe = { unitName = first }
	local function str(v)
		return type(v) == "string" and not (issecretvalue and issecretvalue(v)) and v ~= "" and v or nil
	end
	local best
	if GetUnitName then
		local ok, v = pcall(GetUnitName, "player", true)
		probe.getUnitNameTrue = ok and str(v) or nil
	end
	if UnitPVPName then
		local ok, v = pcall(UnitPVPName, "player")
		probe.unitPVPName = ok and str(v) or nil
	end
	local realm = GetRealmName and GetRealmName() or nil
	local norm = GetNormalizedRealmName and GetNormalizedRealmName() or nil
	probe.realm, probe.normRealm = realm, norm
	if UnitFullName then
		local ok, n, r = pcall(UnitFullName, "player")
		probe.unitFullName, probe.unitFullNameRealm = ok and str(n) or nil, ok and str(r) or nil
		local last = probe.unitFullNameRealm
		if last and last ~= realm and last ~= norm and not last:find("%s") then
			best = first .. " " .. last
		end
	end
	for _, k in ipairs({ "getUnitNameTrue", "unitPVPName" }) do
		local v = probe[k]
		if not best and v and v:find(" ", 1, true) and v:sub(1, #first + 1) == first .. " " then
			best = v
		end
	end
	probe.shown = best or first
	if ns.db then
		ns.db.foreverNameProbe = probe
	end
	return probe.shown
end

--- The portrait: the moving 3D model when the switch is on (default) and the model loads, else the flat picture.
--- Every decision and its reason goes to ns.db.foreverPortraitProbe (an empty model looks like a broken one).
local function UsePortraitFlat(f, why)
	f.portraitBox:Hide()
	f.portraitRing:Show()
	f.portrait:Show()
	if SetPortraitTexture then
		pcall(SetPortraitTexture, f.portrait, "player")
	end
	if ns.db then
		ns.db.foreverPortraitProbe = { at = time and time() or nil, shown = "flat", why = why }
	end
end

local function SetPortrait(f, force)
	-- Off unless switched on (Rob, 18 Nov 2026: "Ja, zet hem standaard op uit").
	local want = ns.db and ns.db.foreverPortrait3D == true
	local m = f.portraitModel
	if not want or not (m and m.SetUnit) then
		f._modelSet = nil
		UsePortraitFlat(f, want and "no PlayerModel:SetUnit" or "switch off")
		return
	end
	if f._modelSet and not force then
		return -- already showing: setting it again would restart the idle animation on every page change
	end
	local ok = pcall(function()
		m:ClearModel()
		m:SetUnit("player")
		if m.SetPortraitZoom then
			m:SetPortraitZoom(1)
		end
		if m.SetPosition then
			m:SetPosition(0, 0, 0)
		end
		-- Without an animation call a PlayerModel holds a frozen pose (MidnightToast.lua, 15 Sep 2026): -1 loops the idle.
		if m.SetAnimation then
			pcall(m.SetAnimation, m, 0, -1)
		end
		if m.SetPaused then
			pcall(m.SetPaused, m, false)
		end
	end)
	if not ok then
		f._modelSet = nil
		UsePortraitFlat(f, "SetUnit failed")
		return
	end
	f._modelSet = true
	f.portraitRing:Hide()
	f.portrait:Hide()
	f.portraitBox:Show()
	-- A PlayerModel sometimes loads nothing (DevShots.lua). Look a moment later: no model file = back to the picture.
	if C_Timer and C_Timer.After then
		C_Timer.After(0.6, function()
			if not f._modelSet then
				return
			end
			local okId, id = true, nil
			if m.GetModelFileID then
				okId, id = pcall(m.GetModelFileID, m)
			end
			if m.GetModelFileID and (not okId or not id or id == 0) then
				f._modelSet = nil
				UsePortraitFlat(f, "model loaded nothing (GetModelFileID " .. tostring(id) .. ")")
			elseif ns.db then
				ns.db.foreverPortraitProbe = { at = time and time() or nil, shown = "3d", fileID = id }
			end
		end)
	end
end

--- Your look changed (gear, shapeshift, appearance): set the model again.
do
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "UNIT_MODEL_CHANGED", "PLAYER_EQUIPMENT_CHANGED", "UPDATE_SHAPESHIFT_FORM" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function(_, event, unit)
		if event == "UNIT_MODEL_CHANGED" and unit ~= "player" then
			return
		end
		if win and win:IsShown() and win.portraitModel then
			SetPortrait(win, true)
		elseif win then
			win._modelSet = nil
		end
	end)
end

local function FillLeft(f, level)
	local r, g, b = Accent()
	SetPortrait(f)
	local name = FullName()
	-- One line when it fits (shrink to 16), else first and last name under each other; never cut off.
	local first, rest = name:match("^(%S+)%s+(.+)$")
	local size = 22
	S.Font(f.name, A.fonts.head, size, A.fallback.head)
	f.name:SetText(name)
	while size > 16 and f.name:GetStringWidth() > LEFT_W - 16 do
		size = size - 1
		S.Font(f.name, A.fonts.head, size, A.fallback.head)
		f.name:SetText(name)
	end
	if f.name:GetStringWidth() > LEFT_W - 16 and first then
		S.Font(f.name, A.fonts.head, 20, A.fallback.head)
		f.name:SetText(first .. "\n" .. rest)
	end
	local race = UnitRace and UnitRace("player") or ""
	local cls = UnitClass and UnitClass("player") or ""
	local tree
	if ns.GetForeverDirection then
		local _, t = ns.GetForeverDirection()
		tree = t
	end
	local faction = UnitFactionGroup and select(2, UnitFactionGroup("player")) or nil
	f.who:SetText(("%s · %s%s%s"):format(race, cls, tree and (" · " .. tree) or "", faction and ("\n" .. faction) or ""))
	f.portraitTip.tipTitle = name
	f.portraitTip.tipBody = ns:L("FOV_TIP_PORTRAIT_FMT"):format(race, cls, tree or ns:L("FOV_NO_DIRECTION"))
	f.sealWord:SetText(ns:L("FOV_LEVEL"))
	f.sealLevel:SetText(tostring(level))
	-- XP: hidden at max level (no XP to show).
	local cur, max = UnitXP and UnitXP("player") or 0, UnitXPMax and UnitXPMax("player") or 0
	if max and max > 0 and not (IsPlayerAtEffectiveMaxLevel and IsPlayerAtEffectiveMaxLevel()) then
		local pct = math.floor(cur / max * 100 + 0.5)
		f.xpFill:SetColorTexture(r, g, b, 0.9)
		f.xpFill:SetWidth(math.max(1, (LEFT_W - 36) * cur / max))
		local rested = GetXPExhaustion and GetXPExhaustion() or nil
		local restPct = rested and math.floor(rested / max * 100 + 0.5) or 0
		-- 21 Nov 2026 (Rob via sparring, point 4): XP per hour + time to level (ForeverXPRate.lua, switch FXPRATE_SW).
		local rateShort, rateTip
		if ns.ForeverXPRateLines then
			local okR, a, b = pcall(ns.ForeverXPRateLines)
			if okR then
				rateShort, rateTip = a, b
			end
		end
		f.xpText:SetText(ns:L("FOV_XP_FMT"):format(pct) .. (restPct > 0 and ("  ·  " .. ns:L("FOV_RESTED_FMT"):format(restPct)) or "")
			.. (rateShort and ("\n" .. rateShort) or ""))
		f.xpTip.tipTitle = ns:L("FOV_XP_FMT"):format(pct)
		f.xpTip.tipBody = ns:L("FOV_TIP_XP_FMT"):format(cur, max, max - cur) .. (restPct > 0 and ("\n" .. ns:L("FOV_TIP_RESTED")) or "")
			.. (rateTip and ("\n\n" .. rateTip) or "")
		-- 20 Nov 2026: resting here or not, and the nearest place to rest (ForeverRestXP.lua).
		local restLine = ns.ForeverRestTipLine and ns.ForeverRestTipLine()
		if restLine then
			f.xpTip.tipBody = f.xpTip.tipBody .. "\n\n" .. restLine
		end
		for _, t in ipairs({ f.xpBg, f.xpFill, f.xpText }) do
			t:Show()
		end
	else
		for _, t in ipairs({ f.xpBg, f.xpFill, f.xpText }) do
			t:Hide()
		end
		f.xpTip.tipTitle = nil
	end
	local money = GetMoney and GetMoney() or 0
	f.gold:SetText(ns:L("FOV_GOLD_FMT"):format(Money(money)))
end

--- Round 5 (Rob's screenshot, 17 Nov 2026): a tip is never the big title. Only a task (trainer, class quest, camp,
--- Legacy) can be the main line; with none, a calm title plus the next new spell, and every tip in the rows below.
local function MainItem(items)
	for _, it in ipairs(items) do
		if it.kind ~= "tip" then
			return it
		end
	end
	return nil
end

--- Spell icons under a "Do this now" line that names spells (19 Nov 2026, Rob: "ook de do now in het overzicht"): one
--- icon per spell with the game's own tooltip. Links in the text cannot answer the mouse in this scrolling list, so
--- icons, as in "Coming up". Placed at (x, -y) from `holder`'s top left; returns the height used (0 without spells).
local STRIP_MAX, STRIP_SIZE = 8, 20
local function SpellStrip(owner, parent, holder, x, y, spells)
	owner.strip = owner.strip or {}
	local n = 0
	for i, id in ipairs(spells or {}) do
		if i > STRIP_MAX then
			break
		end
		local ic = owner.strip[i]
		if not ic then
			ic = SpellButton(parent, STRIP_SIZE)
			ic:SetFrameLevel(parent:GetFrameLevel() + 5) -- above the line's own hover area (HoverOver)
			owner.strip[i] = ic
		end
		ic:ClearAllPoints()
		ic:SetPoint("TOPLEFT", holder, "TOPLEFT", x + (i - 1) * (STRIP_SIZE + 4), -y)
		ic.tex:SetTexture(SpellIcon(id))
		ic.tipSpell = id
		ic:Show()
		n = i
	end
	for i = n + 1, #owner.strip do
		owner.strip[i]:Hide()
		owner.strip[i].tipSpell = nil
	end
	return n > 0 and (STRIP_SIZE + 4) or 0
end

local function FillNow(f, items, up)
	local main = MainItem(items)
	if main then
		-- Rob's first test (17 Nov 2026): "YOU CAN LEARN 2 NEW WEAPON SKILLS NOW. (FIT…" was cut off in capitals. A long
		-- sentence without its own second line is split after its first sentence (or before a bracket): the rest goes on
		-- the line below. A title that stays long gets smaller letters, so two lines hold it.
		local title, what = main.title or "", main.what
		if not what and #title > 32 then
			local a, b = title:match("^(.-[%.%!%?:])%s+(.+)$")
			if not a then
				a, b = title:match("^(.-)%s+(%(.+)$")
			end
			if a and #a >= 8 then
				title, what = a, b
			end
		end
		S.Font(f.now.title, A.fonts.head, #title > 30 and 17 or 21, A.fallback.head)
		f.now.title:SetText((ns.ForeverDoNowIcon and ns.ForeverDoNowIcon(main.icon, 26) or "") .. title) -- ~1.5x (17-21 px)
		f.now.what:SetText(what or "")
		f.now.place:SetText(main.place or "")
		f.now.go.tipTitle = ns:L(main.goLabel or "FOV_GO")
		f.now.go.tipBody = ns:L("FOV_TIP_GO")
		SetWearIcon(f.now.go, main.goLabel == "FWEAR_BTN")
		if main.goLabel == "FWEAR_BTN" then
			f.now.go.wearTipBody, f.now.go.tipBody = nil, nil
			WearCombatLook(f.now.go)
		else
			f.now.go:SetLabel(ns:L(main.goLabel or "FOV_GO"))
		end
		SetGo(f.now.go, main.go)
		-- A detail page for this line (the trainer, plan step 3), when the overview has one.
		SetGo(f.now.detail, main.page and f.pages[main.page] and function()
			ns.ShowForeverOverviewPage(main.page)
		end or nil)
	else
		S.Font(f.now.title, A.fonts.head, 21, A.fallback.head)
		f.now.title:SetText(ns:L("FOV_ALL_DONE"))
		local nxt = up and up[1]
		f.now.what:SetText(nxt and ns:L("FOV_NEXT_SPELL_FMT"):format(nxt.name, nxt.l)
			or (ns.ForeverCQAllOff and ns.ForeverCQAllOff()) and ns:L("FCQ_SKIP_SAY") or ns:L("FOV_ALL_DONE_SUB"))
		f.now.place:SetText("")
		SetGo(f.now.go, nil)
		SetGo(f.now.detail, nil)
	end
	-- The whole main line in a tooltip (for when 3 lines are not enough), and the list starts below the text.
	local tt, tw, tp = f.now.title:GetText() or "", f.now.what:GetText() or "", f.now.place:GetText() or ""
	f.now.mainHover.tipTitle = tt
	f.now.mainHover.tipBody = (tw ~= "" and tw or "") .. ((tw ~= "" and tp ~= "") and "\n" or "") .. tp
	-- A step that needs an item (Earthroot): the game's item tooltip, then what you and your other characters have.
	f.now.mainHover.tipLink = nil
	if main and main.item and ns.ForeverCQItemBody then
		f.now.mainHover.tipLink = "item:" .. main.item
		f.now.mainHover.tipBody = ns.ForeverCQItemBody(main.item, main.need)
	end
	if main and main.advice then
		f.now.mainHover.tipBody = (f.now.mainHover.tipBody or "") .. "\n\n" .. main.advice
	end
	local function H(fs)
		local t = fs:GetText()
		return (t and t ~= "") and (fs:GetStringHeight() or 0) or 0
	end
	local top = 32 + H(f.now.title) + 4 + H(f.now.what) + 3 + H(f.now.place) + 4
	-- The main line's spells as icons, right under its text (the list starts below them).
	top = top + SpellStrip(f.now, f.now, f.now, 14, top, main and main.spells) + 6
	f.now.listTop = math.max(110, math.ceil(top))
	f.now.sf.SetTop(f.now.listTop)
	local rest = {}
	for _, it in ipairs(items) do
		if it ~= main then
			rest[#rest + 1] = it
		end
	end
	-- The whole rest of the list (plan step 2), scrolling; each line with the window's own button for it.
	-- Rob's first test (17 Nov 2026): a three-line tip ran into the next row ("The Hall of Thanes (entranc…" over "Best
	-- stats for you now:"): every row was NOW_ROW_H tall. Now each row is as tall as its text.
	local y = 4
	for i, it in ipairs(rest) do
		local row = NowRow(f.now, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", f.now.child, "TOPLEFT", 6, -y)
		row:SetPoint("RIGHT", f.now.child, "RIGHT", -2, 0)
		-- A line without a place or second line (a tip) may use three lines (sparring: "Dungeons for your level… Ragefir…").
		local sub = it.place or it.what
		-- 18 Nov 2026 (Rob's screenshot: "You can learn 8 new weapon skills now. (fitting Beast Mastery, accordin…" stopped
		-- after 3 lines once the button got wider): no line limit any more - the row grows with its text (height below),
		-- the line under it too.
		row.text:SetWordWrap(true)
		if row.text.SetMaxLines then
			row.text:SetMaxLines(0)
		end
		row.sub:SetWordWrap(true)
		if row.sub.SetMaxLines then
			row.sub:SetMaxLines(0)
		end
		row.text:SetTextColor(it.kind == "tip" and A.dim[1] or A.text[1], it.kind == "tip" and A.dim[2] or A.text[2],
			it.kind == "tip" and A.dim[3] or A.text[3])
		row.text:SetText((ns.ForeverDoNowIcon and ns.ForeverDoNowIcon(it.icon, 20) or "") .. (it.title or "")) -- ~1.5x of 13
		row.sub:SetText(sub or "")
		row.hover.tipTitle = it.title
		row.hover.tipBody = it.what and it.place and (it.what .. "\n" .. it.place) or it.what or it.place
		row.hover.tipLink = nil
		if it.item and ns.ForeverCQItemBody then
			row.hover.tipLink = "item:" .. it.item
			row.hover.tipBody = ns.ForeverCQItemBody(it.item, it.need)
		end
		if it.advice then
			row.hover.tipBody = (row.hover.tipBody or "") .. "\n\n" .. it.advice
		end
		local label = ns:L(it.goLabel or "FOV_GO_SHORT")
		row.go.tipTitle = label
		row.go.tipBody = (it.go == ns.ForeverTrainerGo or it.go == ns.ForeverClassQuestGo) and ns:L("FOV_TIP_GO") or nil
		SetWearIcon(row.go, it.goLabel == "FWEAR_BTN") -- 10 Dec 2026: Rob's wear icon instead of the word
		if it.goLabel ~= "FWEAR_BTN" then
			row.go:SetLabel(label)
		end
		SetGo(row.go, it.go)
		local h = (row.text:GetStringHeight() or 14) + (sub and ((row.sub:GetStringHeight() or 12) + 1) or 0) + 4
		h = h + SpellStrip(row, row, row, 0, math.ceil(h), it.spells)
		h = math.max(NOW_ROW_H - 4, math.ceil(h))
		row:SetHeight(h)
		row:Show()
		y = y + h + 4
	end
	for i = #rest + 1, #f.now.more do
		f.now.more[i]:Hide()
	end
	f.now.child:SetHeight(math.max(10, y))
	f.now.sf.Reset()
end

--- "This week" card: the rows ForeverWeek.lua gives the start page (resets, events, raids), coloured by tone.
local WEEK_TONE = { soft = "ffe6dcc8", dim = "ffa89a85", warn = "ffeeb055", good = "ff8fd47a" }

--- 19 Dec 2026 (Rob via Sparring 19-12: "Ja, en we moeten het kunnen vinden …"): a week row can carry onClick (Winter
--- Veil). The card is one text, so such a row gets a button right under the text. Returns the extra height (0 = none).
local function WeekOpenButton(card, rows)
	local click
	for _, r in ipairs(rows) do
		if r.onClick then
			click = r.onClick
			break
		end
	end
	if not click then
		if card.openBtn then
			card.openBtn:Hide()
		end
		return 0
	end
	if not card.openBtn then
		card.openBtn = CreateFrame("Button", nil, card.child, "UIPanelButtonTemplate")
		card.openBtn:SetHeight(22)
		card.openBtn:SetText(ns:L("FWV_OPEN_BTN"))
		-- As wide as its text in every language (esES is the longest), plus room for the button's edges.
		local fs = card.openBtn:GetFontString()
		card.openBtn:SetWidth(math.max(160, ((fs and fs:GetStringWidth()) or 180) + 28))
	end
	local b = card.openBtn
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", card.text, "BOTTOMLEFT", 0, -6)
	b:SetScript("OnClick", function()
		click()
	end)
	b:Show()
	return 32
end

local function FillWeek(f)
	local rows = {}
	if ns.ForeverWeekRows then
		local ok, r = pcall(ns.ForeverWeekRows)
		rows = ok and type(r) == "table" and r or {}
	end
	local lines = {}
	for _, r in ipairs(rows) do
		lines[#lines + 1] = "|c" .. (WEEK_TONE[r.tone] or WEEK_TONE.soft) .. tostring(r.text or "") .. "|r"
	end
	f.week.text:SetText(table.concat(lines, "\n"))
	local extra = WeekOpenButton(f.week, rows)
	f.week.child:SetHeight(math.max(10, (f.week.text:GetStringHeight() or 0) + 8 + extra))
	f.week.sf.UpdateThumb()
end

--- The step of a class quest list entry as one sentence without the place (the place has its own line).
local function StepLine(e)
	if e.what then
		return e.what
	end
	if e.npc then
		return (e.kind == "turn" and ns:L("FOV_CQ_TURN_FMT") or ns:L("FOV_CQ_GET_FMT")):format(e.npc)
	end
	return nil
end

--- The Class quests page: every chain in level order, with the next step and an arrow button per row.
local function FillClassQuestPage(f, level)
	local card = f.cqPage
	local list = {}
	if ns.ForeverClassQuestList then
		local ok, l = pcall(ns.ForeverClassQuestList)
		list = ok and type(l) == "table" and l or {}
	end
	-- 2 Jan 2027: the trainer's spells in between (Druid: Travel Form, Dire Bear Form); `quests` = the real quests only
	local quests = #list
	if ns.ForeverCQTrainerRows then
		local ok, l = pcall(ns.ForeverCQTrainerRows)
		for _, e in ipairs(ok and type(l) == "table" and l or {}) do
			list[#list + 1] = e
		end
	end
	-- Level order; at the same level the table order stays (sort with the index as tie-break: table.sort is not stable).
	for i, e in ipairs(list) do
		e._i = i
	end
	table.sort(list, function(a, b)
		if (a.level or 0) ~= (b.level or 0) then
			return (a.level or 0) < (b.level or 0)
		end
		return a._i < b._i
	end)
	local done = 0
	for _, e in ipairs(list) do
		if e.state == "done" and not e.trainer then
			done = done + 1
		end
	end
	card.count:SetText(quests > 0 and ns:L("FOV_CQP_COUNT_FMT"):format(done, quests) or "")
	local off = ns.ForeverCQAllOff and ns.ForeverCQAllOff() or false
	local intro = ns:L(quests > 0 and "FOV_CQP_INTRO" or "FOV_CQP_NONE")
	if off and quests > 0 then
		local miss = ns.ForeverCQOnlyByQuest()
		intro = ns:L("FCQ_SKIP_PAGE") .. (miss and ("\n|cffffb060" .. miss .. "|r") or "")
	end
	card.intro:SetText(intro)
	card.skip:SetShown(quests > 0)
	card.skip.words:SetShown(quests > 0)
	card.skip:SetChecked(off)
	card.skip:SetHitRectInsets(0, -((card.skip.words:GetStringWidth() or 0) + 4), 0, 0) -- a click on the words counts too
	card.sf.SetTop(54 + math.ceil(card.intro:GetStringHeight() or 16) + 8)
	local r, g, b = Accent()
	local y = 0
	for i, e in ipairs(list) do
		local row = ClassQuestRow(card, i)
		-- 19 Nov 2026 (Rob's screenshot: "dat daar tekst doorheen staat"): rows were a fixed 74 px at a fixed place, so a
		-- two-line step plus its place line ran into the next row. Now each row is placed under the one before it.
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", card.child, "TOPLEFT", 0, -y)
		row:SetPoint("RIGHT", card.child, "RIGHT", 0, 0)
		row.num:SetText(tostring(e.level or ""))
		row.levelTip.tipTitle = ns:L("FOV_LEVEL_FMT"):format(e.level or 0)
		row.name:SetText(e.chain or "")
		-- A chain with a reward spell has the game's tooltip on its name: link blue (19 Nov 2026).
		local nc = (e.spell and S.LINK) or A.text
		row.name:SetTextColor(nc[1], nc[2], nc[3])
		row.icon.tipLink = nil
		if e.spell then
			row.icon.tex:SetTexture(SpellIcon(e.spell))
			row.icon.tipSpell = e.spell
			row.icon:Show()
		elseif e.item and C_Item and C_Item.GetItemIconByID then
			-- A chain without a spell whose step uses an item (paladin tomes): that item, with its own tooltip.
			local okI, tex = pcall(C_Item.GetItemIconByID, e.item)
			row.icon.tex:SetTexture(okI and tex or nil)
			row.icon.tipSpell = nil
			row.icon.tipLink = "item:" .. e.item
			row.icon:Show()
		else
			row.icon.tipSpell = nil
			row.icon:Hide()
		end
		if e.state == "done" then
			row.ring:SetColorTexture(A.done[1], A.done[2], A.done[3], 1)
			row.num:SetTextColor(A.done[1], A.done[2], A.done[3])
			row.chip.t:SetText(ns:L("FOV_CHIP_DONE"))
			row.chip:SetColor(A.done[1], A.done[2], A.done[3])
			row.chip.tipTitle = ns:L("FOV_CHIP_DONE")
			row.chip.tipBody = ns:L(e.trainer and "FOV_TIP_CQP_TRAINER" or "FOV_TIP_CHIP_DONE")
			row.what:SetText(ns:L("FOV_CQ_ST_DONE"))
			row.what:SetTextColor(A.dim[1], A.dim[2], A.dim[3])
		elseif e.trainer then
			-- 2 Jan 2027: no quest, so no step, no place and no button; from its level on the trainer page has it too
			row.ring:SetColorTexture(A.later[1], A.later[2], A.later[3], 1)
			row.num:SetTextColor(A.text[1], A.text[2], A.text[3])
			row.chip.t:SetText(ns:L("FOV_CHIP_TRAINER"))
			row.chip:SetColor(A.later[1], A.later[2], A.later[3])
			row.chip.tipTitle, row.chip.tipBody = ns:L("FOV_CHIP_TRAINER"), ns:L("FOV_TIP_CQP_TRAINER")
			local said = ns:L("FCQ_TRAINER_ROW")
			if (level or 1) < e.level then
				said = said .. " · " .. ns:L("FOV_FROM_LEVEL_FMT"):format(e.level)
			end
			row.what:SetText(said)
			row.what:SetTextColor(A.dim[1], A.dim[2], A.dim[3])
		elseif e.off and e.state == "now" then
			-- 1 Jan 2027: all class quests off: what the quest is, no "now"
			row.ring:SetColorTexture(A.later[1], A.later[2], A.later[3], 1)
			row.num:SetTextColor(A.text[1], A.text[2], A.text[3])
			row.chip.t:SetText(ns:L("FOV_CHIP_OFF"))
			row.chip:SetColor(A.later[1], A.later[2], A.later[3])
			row.chip.tipTitle, row.chip.tipBody = ns:L("FOV_CHIP_OFF"), ns:L("FCQ_SKIP_PAGE")
			row.what:SetText(StepLine(e) or "")
			row.what:SetTextColor(A.dim[1], A.dim[2], A.dim[3])
		elseif e.parked then
			-- 1 Jan 2027: put away with "Not now" on the card
			row.ring:SetColorTexture(A.later[1], A.later[2], A.later[3], 1)
			row.num:SetTextColor(A.text[1], A.text[2], A.text[3])
			row.chip.t:SetText(ns:L("FOV_CHIP_PARKED"))
			row.chip:SetColor(A.later[1], A.later[2], A.later[3])
			row.chip.tipTitle, row.chip.tipBody = ns:L("FOV_CHIP_PARKED"), ns:L("FOV_TIP_CQP_PARKED")
			row.what:SetText(StepLine(e) or "")
			row.what:SetTextColor(A.dim[1], A.dim[2], A.dim[3])
		elseif e.state == "now" then
			row.ring:SetColorTexture(r, g, b, 1)
			row.num:SetTextColor(r, g, b)
			row.chip.t:SetText(ns:L("FOV_CHIP_NOW"))
			row.chip:SetColor(r, g, b)
			row.chip.tipTitle, row.chip.tipBody = ns:L("FOV_CHIP_NOW"), ns:L("FOV_TIP_CQP_NOW")
			row.what:SetText((StepLine(e) or "") .. (e.hidden and (" |cffffb060" .. e.hidden .. "|r") or ""))
			row.what:SetTextColor(A.text[1], A.text[2], A.text[3])
		else
			row.ring:SetColorTexture(A.later[1], A.later[2], A.later[3], 1)
			row.num:SetTextColor(A.text[1], A.text[2], A.text[3])
			row.chip.t:SetText(ns:L("FOV_CHIP_LATER"))
			row.chip:SetColor(A.later[1], A.later[2], A.later[3])
			row.chip.tipTitle, row.chip.tipBody = ns:L("FOV_CHIP_LATER"), ns:L("FOV_TIP_CQP_LATER_FMT"):format(e.level or 0)
			local from = ns:L("FOV_FROM_LEVEL_FMT"):format(e.level or 0)
			local step = StepLine(e)
			row.what:SetText(step and (step .. " · " .. from) or from)
			row.what:SetTextColor(A.dim[1], A.dim[2], A.dim[3])
		end
		row.chip:SetFit(row.chip.t:GetText()) -- "INSTRUCTOR" is wider than the chip; rows are reused, so always
		-- 1 Jan 2027: enemies too strong for you now; its own lines, or a long step would push it out of view
		if row.what.SetMaxLines then
			row.what:SetMaxLines((e.heavy or e.hint or (e.what and e.what:find("|n", 1, true))) and 12 or 2)
		end
		if e.heavy then
			row.what:SetText((row.what:GetText() or "") .. "\n|cffffb060" .. e.heavy .. "|r")
		end
		if e.hint then
			row.what:SetText((row.what:GetText() or "") .. "\n|cff99ccff" .. e.hint .. "|r")
		end
		row.place:SetText(e.state ~= "done" and Place(e.zone, e.x, e.y) or "")
		row.hover.tipTitle = e.chain
		row.hover.tipBody = row.what:GetText()
		-- The chain's spell: the name shows the game's spell tooltip, the step under it (19 Nov 2026).
		row.hover.tipSpell = e.spell
		row.questHover.tipTitle = e.chain
		row.questHover.tipBody = row.what:GetText()
		row.questHover.tipLink = (e.state ~= "done" and e.quest) and ("quest:" .. e.quest) or nil
		SetGo(row.go, not e.off and (e.parked and e.back or (e.state ~= "done" and e.zone and e.go)) or nil)
		row.go:SetLabel(ns:L(e.parked and "FCQ_PARK_BACK_BTN" or "FOV_GO"))
		row.go.tipTitle = ns:L(e.parked and "FCQ_PARK_BACK_BTN" or "FOV_GO")
		row.go.tipBody = ns:L(e.parked and "FOV_TIP_CQP_PARKED" or "FOV_TIP_GO")
		-- Height from the text that is drawn: name, step (up to 2 lines), place (the name starts ~6 px down).
		local function H(fs)
			local t = fs:GetText()
			return (t and t ~= "") and (fs:GetStringHeight() or 0) or 0
		end
		local need = 6 + H(row.name) + 2 + H(row.what) + 2 + H(row.place) + 10
		local h = math.max(CQP_ROW_H - 6, math.ceil(need))
		row:SetHeight(h)
		row:Show()
		y = y + h + 6
	end
	for i = #list + 1, #card.rows do
		card.rows[i]:Hide()
	end
	card.child:SetHeight(math.max(10, y))
	card.sf.Reset()
	-- The step and place lines are anchored left AND right, so their width (and so their wrapped height) is only known
	-- after the layout pass (AFGELEID; the same reason NowRow uses a fixed width). Measure once more a frame later; the
	-- flag makes every outside fill cause exactly one extra fill, never a loop.
	card._cqAgain = not card._cqAgain
	if card._cqAgain and C_Timer and C_Timer.After then
		C_Timer.After(0, function()
			if card:IsVisible() then
				FillClassQuestPage(f, level)
			else
				card._cqAgain = false
			end
		end)
	end
end

local GREEN, RED = { 0.45, 0.85, 0.40 }, { 0.95, 0.45, 0.40 }

--- yes / no / ? chip for an aura reading (nil = the client did not let us read it: never shown as "no").
local function YesNo(v)
	if v == nil then
		return "?", A.later, ns:L("FOV_TIP_UNREADABLE")
	end
	if v then
		return ns:L("FOV_YES"), GREEN, nil
	end
	return ns:L("FOV_NO"), A.dim, nil
end

--- The explanation card: the shared How you play section by its English title, in this client's language.
local function FillHow(how, englishTitle, refresh)
	if not refresh then
		local _, body = nil, nil
		if ns.ForeverHowToCommon then
			_, body = ns.ForeverHowToCommon(englishTitle)
		end
		how.text:SetText(body and S.Format(body) or "")
	end
	-- Again on every refresh: right after the page is shown the width may not be laid out yet.
	how.child:SetHeight(math.max(10, (how.text:GetStringHeight() or 0) + 12))
	if refresh then
		how.sf.UpdateThumb()
	else
		how.sf.Reset()
	end
end

local function FillCampPage(f, refresh)
	local page = f.pages.camp
	local st = page.status
	local ids = ns.FOREVER_CAMP_AURAS or {}
	local s = ns.ForeverCampState and ns.ForeverCampState() or {}
	local function welcoming()
		if s.welcoming or s.welcoming2 then
			return true
		end
		if s.welcoming == nil and s.welcoming2 == nil then
			return nil
		end
		return false
	end
	local rows = {
		{ ids.nearby, s.nearby, "FOV_TIP_CAMP_NEARBY" },
		{ ids.welcoming, welcoming(), "FOV_TIP_CAMP_WELCOMING" },
		{ ids.benefits, s.benefits, "FOV_TIP_CAMP_BENEFITS" },
		{ ids.rest, s.rest, "FOV_TIP_CAMP_REST" },
		{ ids.camping, s.camping, "FOV_TIP_CAMP_COOLDOWN" },
	}
	for i, row in ipairs(st.rows) do
		local d = rows[i]
		if d and d[1] then
			local chip, col, chipTip = YesNo(d[2])
			InfoRow(row, SpellName(d[1]) or ("#" .. d[1]), ns:L(d[3]), chip, col, chipTip)
		else
			row:Hide()
		end
	end
	-- What it means for you, from the same readings as "Do this now" (ForeverCampNow); unreadable = say so, never guess.
	local line = ns.ForeverCampNow and ns.ForeverCampNow() or nil
	local what, why
	if InCombatLockdown and InCombatLockdown() then
		what = ns:L("FOV_ST_COMBAT")
	elseif line then
		what = line
	elseif s.benefits then
		what = ns:L("FOV_CAMP_ST_HAVE")
	elseif welcoming() then
		what = ns:L("FOV_CAMP_ST_SITTING")
	elseif s.nearby == false then
		what = ns:L("FOV_CAMP_ST_NOFIRE")
	else
		what, why = ns:L("FOV_ST_UNREADABLE"), ns:L("FOV_TIP_UNREADABLE")
	end
	st.what:SetText(what)
	st.why:SetText(why or ns:L("FOV_CAMP_ST_HINT"))
	FillHow(page.how, "Camping", refresh)
end

local function FillLegacyPage(f, refresh)
	local page = f.pages.legacy
	local st = page.status
	local s = ns.ForeverLegacyState and ns.ForeverLegacyState() or {}
	local rank = ns.ForeverTalentedRank and ns.ForeverTalentedRank() or nil
	local function num(v)
		if v == nil then
			return "?", A.later, ns:L("FOV_TIP_UNREADABLE")
		end
		return tostring(v), A.gold, nil
	end
	local rows = {
		{ "FOV_LEG_EARNED", s.earned, "FOV_TIP_LEG_EARNED" },
		{ "FOV_LEG_AVAIL", s.available, "FOV_TIP_LEG_AVAIL" },
		{ "FOV_LEG_SPENT", s.spent, "FOV_TIP_LEG_SPENT" },
		{ "FOV_LEG_CAP", s.cap, "FOV_TIP_LEG_CAP" },
		{ "FOV_LEG_TALENTED", rank, "FOV_TIP_LEG_TALENTED" },
	}
	for i, row in ipairs(st.rows) do
		local d = rows[i]
		if d then
			local chip, col, chipTip = num(d[2])
			-- A positive unused count is the thing to act on: in the class colour.
			if d[1] == "FOV_LEG_AVAIL" and type(d[2]) == "number" and d[2] > 0 then
				local r, g, b = Accent()
				col = { r, g, b }
			end
			InfoRow(row, ns:L(d[1]), ns:L(d[3]), chip, col, chipTip)
		else
			row:Hide()
		end
	end
	local line = ns.ForeverLegacyNow and ns.ForeverLegacyNow() or nil
	local what, why
	if InCombatLockdown and InCombatLockdown() then
		what = ns:L("FOV_ST_COMBAT")
	elseif line then
		what = line
	elseif s.earned == 0 then
		what = ns:L("FOV_LEG_ST_LOCKED")
	elseif type(s.available) == "number" then
		what = ns:L("FOV_LEG_ST_NONE")
	else
		what, why = ns:L("FOV_ST_UNREADABLE"), ns:L("FOV_TIP_UNREADABLE")
	end
	st.what:SetText(what)
	st.why:SetText(why or ns:L("FOV_LEG_ST_HINT"))
	FillHow(page.how, "Legacy Points", refresh)
end

local function FillPlayPage(f)
	local page = f.pages.play
	local toc, body = page.toc, page.body
	local _, token = UnitClass("player")
	token = token or "WARRIOR"
	local secs, folded, hasMine = {}, false, false
	if ns.ForeverHowToSections then
		local ok, s, fo, mi = pcall(ns.ForeverHowToSections, token, f.allRoles)
		if ok and type(s) == "table" then
			secs, folded, hasMine = s, fo, mi
		end
	end
	-- 25 Nov 2026 (Rob via Sparring 25-11: "zo'n lange lap tekst ... Met tabbladen"): the sections go into tabs
	-- (ns.FOREVER_HOWTO_TABS, ForeverHowToPlay.lua); an empty tab is not shown; the last tab chosen is remembered.
	local tabOf, tabs = {}, {}
	for _, sec in ipairs(secs) do
		local t = sec.tab or "start"
		tabOf[t] = tabOf[t] or {}
		tabOf[t][#tabOf[t] + 1] = sec
	end
	for _, t in ipairs(ns.FOREVER_HOWTO_TABS or {}) do
		if tabOf[t.id] then
			tabs[#tabs + 1] = t
		end
	end
	local cur = f.playTab or (ns.db and ns.db.foreverPlayTab) or "start"
	if not tabOf[cur] then
		cur = tabs[1] and tabs[1].id
	end
	f.playTab = cur
	local curLabel
	for _, t in ipairs(tabs) do
		if t.id == cur then
			curLabel = ns:L(t.key)
		end
	end
	if cur and tabOf[cur] then
		secs = tabOf[cur]
	end
	local cname = ns.ForeverClassName and ns.ForeverClassName(token) or token
	body.label:SetText(ns:L("FOV_LABEL_PLAY_FMT"):format(ns.UTF8Upper(cname)) .. (curLabel and ("  ·  " .. ns.UTF8Upper(curLabel)) or ""))
	-- Lay the sections out one under the other; widths are fixed, so the heights are right at once.
	-- 5 Dec 2026: spell names are the game's spell links (ns.ForeverHowToLinkSpells); hover = the game's tooltip.
	if ns.ForeverHookLinks then
		ns.ForeverHookLinks(body.child)
	end
	if ns.ForeverHowToLinkBegin then
		ns.ForeverHowToLinkBegin()
	end
	local Link = ns.ForeverHowToLinkSpells or function(t)
		return t
	end
	local y = 4
	local tocItems = {}
	for i, sec in ipairs(secs) do
		local s = PlaySection(body, i)
		s.head:ClearAllPoints()
		s.text:ClearAllPoints()
		if sec.title then
			s.head:SetPoint("TOPLEFT", body.child, "TOPLEFT", 6, -y)
			s.head:SetText(sec.title)
			s.head:Show()
			tocItems[#tocItems + 1] = { title = sec.title, y = y, kind = sec.kind }
			y = y + (s.head:GetStringHeight() or 20) + 4
		else
			s.head:Hide()
		end
		s.text:SetPoint("TOPLEFT", body.child, "TOPLEFT", 6, -y)
		local col = (sec.kind == "note" or sec.kind == "folded") and A.dim or A.text
		s.text:SetTextColor(col[1], col[2], col[3])
		local okL, linked = pcall(Link, S.Format(sec.body or ""))
		s.text:SetText(okL and linked or S.Format(sec.body or ""))
		s.text:Show()
		y = y + (s.text:GetStringHeight() or 0) + 18
	end
	for i = #secs + 1, #body.secs do
		body.secs[i].head:Hide()
		body.secs[i].text:Hide()
	end
	body.child:SetHeight(math.max(10, y))
	body.sf.Reset()
	-- Left: first the tabs, then (indented, a little lower) the headings of the open tab; click = jump there.
	-- Your direction's role in the class colour.
	local r, g, b = Accent()
	local nTabs = #tabs
	for i, row in ipairs(toc.rows) do
		local tab = tabs[i]
		local it = not tab and tocItems[i - nTabs]
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 14, -32 - (i - 1) * TOC_STEP - (i > nTabs and 8 or 0))
		row:SetPoint("RIGHT", -10, 0)
		row.t:ClearAllPoints()
		row.t:SetPoint("LEFT", tab and 0 or 12, 0)
		row.t:SetPoint("RIGHT")
		row.sel:SetShown(tab ~= nil and tab.id == cur)
		if tab then
			row.t:SetText(ns:L(tab.key))
			row.col = tab.id == cur and A.gold or A.text
			row.t:SetTextColor(row.col[1], row.col[2], row.col[3])
			row:SetScript("OnClick", function()
				f.playTab = tab.id
				if ns.db then
					ns.db.foreverPlayTab = tab.id
				end
				ns.ForeverOverviewFill()
			end)
			row:Show()
		elseif it then
			row.t:SetText(it.title)
			row.col = (it.kind == "dir" or it.kind == "role" or it.kind == "plan" or it.kind == "weapon") and { r, g, b }
				or A.dim
			row.t:SetTextColor(row.col[1], row.col[2], row.col[3])
			row:SetScript("OnClick", function()
				local max = body.sf:GetVerticalScrollRange() or 0
				body.sf:SetVerticalScroll(math.min(max, it.y))
				body.sf.UpdateThumb()
			end)
			row:Show()
		else
			row:Hide()
		end
	end
	-- Direction button (ForeverDirection.lua) and the other-roles switch (only when there are other roles).
	local band, dname
	if ns.GetForeverDirection then
		band, dname = ns.GetForeverDirection()
	end
	toc.dir:SetLabel(band and ns:L("FDIR_HOWTO_BTN_FMT"):format(dname) or ns:L("FDIR_HOWTO_BTN_NONE"))
	toc.dir:SetShown(ns.ShowForeverDirection ~= nil)
	toc.roles:SetLabel(ns:L(not f.allRoles and "FHOWTO_ROLES_SHOW" or (hasMine and "FHOWTO_ROLES_HIDE" or "FHOWTO_ROLES_FOLD")))
	toc.roles:SetShown(folded)
end

--- Open the overview on a page ("now", "play", "cq", "camp", "legacy", "trainer"); used by the "Do this now" window,
--- the cards' detail buttons and the old commands (plan rule: every old way in lands on the right page).
--- `toggle`: when the overview is already open on that page, close it (the old windows closed on a second /mh trainer).
function ns.ShowForeverOverviewPage(page, toggle)
	local f = Build()
	page = (page and f.pages[page]) and page or "now"
	if toggle and f:IsShown() and f.page == page then
		f:Hide()
		return
	end
	-- F14: opened on a gear page from another page (search, /mh help): the gear's second click goes back there.
	if PAGE_GROUP[page] == "gear" and PAGE_GROUP[f.page] ~= "gear" and f:IsShown() then
		f.beforeGear = f.page
	elseif PAGE_GROUP[page] ~= "gear" then
		f.beforeGear = nil
	end
	f.page = page
	if f:IsShown() then
		ns.ForeverOverviewFill()
	else
		f:Show()
	end
end

local function FillTrainerPage(f, level, refresh)
	local card = f.pages.trainer.card
	local d
	if ns.ForeverTrainerPageData then
		local ok, r = pcall(ns.ForeverTrainerPageData, level)
		d = ok and type(r) == "table" and r or nil
	end
	d = d or { now = {}, needs = {}, next = {}, totems = {} }
	-- Money on top; red with what is missing (the trainer window's rule, Rob 7 Nov 2026).
	local money = d.haveText and ns:L("FOV_TR_MONEY_FMT"):format(d.haveText, d.totalText or "") or ""
	if d.short then
		money = money .. "  |cffff5555" .. ns:L("FTRAIN_SHORT_FMT"):format(d.short) .. "|r"
	end
	card.money:SetText(#d.now > 0 and money or ns:L("FTRAIN_NOTHING"))
	card.where:SetText(ns.ForeverTrainerNearestText and ns.ForeverTrainerNearestText() or "")
	local list = {}
	local function head(t)
		list[#list + 1] = { head = t }
	end
	if #d.totems > 0 then
		head(ns:L("FTRAIN_TOTEM_HEAD"))
		for _, t in ipairs(d.totems) do
			list[#list + 1] = { line = "|cffff8040" .. t .. "|r" }
		end
	end
	if #d.now > 0 then
		head(ns:L("FTRAIN_NOW_FMT"):format(#d.now))
		for _, e in ipairs(d.now) do
			list[#list + 1] = { spell = e }
			if e.note then
				list[#list + 1] = { line = "|cffff8040" .. e.note .. "|r" }
			end
		end
	end
	-- 23 Dec 2026: is your money enough for the next visits, and for riding? (MoneyPlanRows, ForeverTrainer.lua)
	for _, it in ipairs(d.plan or {}) do
		list[#list + 1] = it
	end
	if #d.needs > 0 then
		head(ns:L("FTRAIN_NEEDS_HEAD"))
		for _, n in ipairs(d.needs) do
			list[#list + 1] = { line = n.text }
		end
	end
	if d.nextLevel and #d.next > 0 then
		head(ns:L("FTRAIN_NEXT_FMT"):format(d.nextLevel))
		for _, e in ipairs(d.next) do
			list[#list + 1] = { spell = e, later = true }
		end
	end
	local r, g, b = Accent()
	for i, it in ipairs(list) do
		local row = TrainerRow(card, i)
		local e = it.spell
		row.head:SetShown(it.head ~= nil)
		row.line:SetShown(it.line ~= nil)
		row.line:SetPoint("LEFT", it.check and 28 or 0, 0)
		if it.check and not row.check then
			row.check = CreateFrame("CheckButton", nil, row, "UICheckButtonTemplate")
			row.check:SetSize(22, 22)
			row.check:SetPoint("LEFT", 0, 0)
			row.check:SetHitRectInsets(0, -260, 0, 0) -- a click on the words counts too
			row.check:SetScript("OnClick", function(self)
				ns.ForeverRideAside(self:GetChecked() and true or false)
				ns.ForeverOverviewFill(true)
			end)
		end
		if row.check then
			row.check:SetShown(it.check == true)
			row.check:SetChecked(it.checked == true)
		end
		for _, part in ipairs({ row.icon, row.chip, row.cost, row.name }) do
			part:SetShown(e ~= nil)
		end
		if not e then
			row.hover.tipSpell = nil -- a header or note row: no stale spell from the row's earlier use
		end
		if it.head then
			row.head:SetText(it.head)
		elseif it.line then
			row.line:SetText(it.line)
		else
			row.icon.tex:SetTexture(SpellIcon(e.id))
			row.icon.tipSpell = e.id
			row.name:SetText(e.name .. (e.rank and (" |cff9d9d9d(" .. e.rank .. ")|r") or ""))
			-- Link blue for a spell you can learn now (it has the game's tooltip, 19 Nov 2026); later ones stay dim.
			local lc = S.LINK or A.text
			row.name:SetTextColor(it.later and A.dim[1] or lc[1], it.later and A.dim[2] or lc[2], it.later and A.dim[3] or lc[3])
			row.cost:SetText(e.cost or "")
			row.hover.tipTitle = e.name
			row.hover.tipBody = e.key and ns:L("FOV_TIP_TR_KEY_FMT"):format(e.key) or e.whereTip
			row.hover.tipSpell = e.id -- 19 Nov 2026: the name shows the game's spell tooltip, our key line under it
			-- The icon too (Rob's screenshot, 19 Nov: spell tooltip without the blue line — AFGELEID he hovered the icon,
			-- which had no body). Header rows hide the icon, so no stale body shows there.
			row.icon.tipBody = row.hover.tipBody
			if e.key then
				row.chip:SetFit(e.key)
				row.chip:SetColor(r, g, b)
				row.chip.tipTitle, row.chip.tipBody = e.key, ns:L("FOV_TIP_TR_KEY_FMT"):format(e.key)
			else
				row.chip:SetFit(e.where or "")
				row.chip:SetColor(A.later[1], A.later[2], A.later[3])
				-- 28 Dec 2026: the chip has one or two words, the explanation is here. A passive needs no hint about keys.
				row.chip.tipTitle = e.passive and e.where or e.whereTip
				row.chip.tipBody = e.passive and e.whereTip or ns:L("FTRAIN_KEY_HINT")
			end
		end
		row:Show()
	end
	for i = #list + 1, #card.rows do
		card.rows[i]:Hide()
	end
	card.child:SetHeight(math.max(10, #list * TR_ROW_H))
	if refresh then
		card.sf.UpdateThumb() -- the 2-second refresh (money at the trainer) keeps your place in the list
	else
		card.sf.Reset()
	end
end

--------------------------------------------------------------------------------
-- Find (product plan step 4)
--------------------------------------------------------------------------------

--- Everything you can look for, in list order: headings and items { kind, key, name, … }; second value = the
--- weapon line for your direction (ForeverWeapons.lua), or nil.
local function FindCatalog()
	local items = {}
	-- 18 Nov 2026 (Rob via sparring: "Kunnen we daar inklapbare dingen van maken? … Want dit wordt één hele lange lijst
	-- zo." → "ja"): every heading has an id (`sec`); before returning, every item gets the id of its heading.
	local function head(t, id)
		items[#items + 1] = { head = t, sec = id or t }
	end
	local cname, token = UnitClass and UnitClass("player")
	if ns.ForeverClassName and token then
		cname = ns.ForeverClassName(token) or cname
	end
	head(ns:L("FOV_FIND_SEC_CLASS"), "class")
	items[#items + 1] = { kind = "class", name = ns:L("FOV_FIND_CLASS_FMT"):format(cname or "?") }
	head(ns:L("FOV_FIND_SEC_PROF"), "prof")
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	for pass = 1, 2 do
		for _, p in ipairs(ns.FOREVER_PROFS or {}) do
			local m = mine[p[1]]
			if (pass == 1) == (m ~= nil) then
				items[#items + 1] = { kind = "prof", key = p[1], english = p[3],
					name = ns.ForeverProfName and ns.ForeverProfName(p[1], mine) or p[3], mine = m ~= nil,
					skill = m and m.rank and m.maxRank and ("%d/%d"):format(m.rank, m.maxRank) or nil }
			end
		end
	end
	local weap, dirText = {}, nil
	if ns.ForeverWeaponFindList then
		local ok, w, d = pcall(ns.ForeverWeaponFindList)
		if ok and type(w) == "table" then
			weap, dirText = w, d
		end
	end
	if #weap > 0 then
		head(ns:L("FOV_FIND_SEC_WEAP"), "weapon")
		for _, w in ipairs(weap) do
			items[#items + 1] = { kind = "weapon", key = w.spell, name = w.name, known = w.known, tooLow = w.tooLow,
				level = w.level, fit = w.fit }
		end
	end
	local shops = {}
	if ns.ForeverVendorFindCats then
		local ok, c = pcall(ns.ForeverVendorFindCats)
		shops = ok and type(c) == "table" and c or {}
	end
	-- 17 Nov 2026: bank, auction house, mailbox and inn get their own heading ("In town"), after the shops.
	-- 18 Nov 2026: and travel (boats, zeppelins, tram, portals, flight masters) a third one ("Travel").
	local SEC = { "FOV_FIND_SEC_SHOP", "FOV_FIND_SEC_CITY", "FOV_FIND_SEC_TRAVEL" }
	local SEC_ID = { "shop", "city", "travel" }
	for pass = 1, 3 do
		local first = true
		for _, c in ipairs(shops) do
			local group = (c.travel and 3) or (c.svc and 2) or 1
			if group == pass then
				if first then
					head(ns:L(SEC[pass]), SEC_ID[pass])
					first = false
				end
				items[#items + 1] = { kind = "shop", key = c.key, name = c.name, goods = c.goods, svc = c.svc, item = c.item }
			end
		end
	end
	-- 18 Nov 2026 (Rob: rares, "eerst a daarna b"): rares (ForeverRares.lua).
	if ns.ForeverRareFindCats then
		local ok, cats = pcall(ns.ForeverRareFindCats)
		if ok and type(cats) == "table" and #cats > 0 then
			head(ns:L("FOV_FIND_SEC_RARE"), "rare")
			for _, c in ipairs(cats) do
				items[#items + 1] = { kind = "rare", key = c.key, name = c.name }
			end
		end
	end
	local sec
	for _, e in ipairs(items) do
		if e.head then
			sec = e.sec
		else
			e.sec = sec
		end
	end
	return items, dirText
end

--- Which item to show for `kind` (+ optional key): the asked one, else the one you had open of that kind, else the
--- first that makes sense (your first profession, the first weapon you can learn now).
local function PickFind(f, items, kind, key)
	local cur = f.find
	local first, best
	for _, it in ipairs(items) do
		if it.kind == kind then
			if key ~= nil and it.key == key then
				return it
			end
			if cur and cur.kind == kind and cur.key == it.key and key == nil then
				return it
			end
			first = first or it
			if not best and ((kind == "prof" and it.mine) or (kind == "weapon" and not it.known and not it.tooLow)) then
				best = it
			end
		end
	end
	return best or first
end

local function FindDistance(dist)
	if dist then
		dist = math.floor(dist + 0.5) -- whole yards: the texts use %d
		return ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(dist) or ("%d yd"):format(dist)
	end
	return ns:L("FVEND_OTHER_CONT")
end

--- The places for the chosen item: rows { name, info, dim, route (string / false = walk / nil = ask ForeverTravel),
--- map, x, y, go }, the sub line, the hint, and the action button { label, tip, fn } or nil.
local function FindPlaces(it, dirText)
	local rows, sub, hint, act = {}, "", "", nil
	local posOk = true
	if it.kind == "class" or it.kind == "prof" then
		local prof = it.kind == "prof" and it.key or nil
		local list, need = {}, nil
		if ns.ForeverProfTrainerList then
			local ok, l, n, p = pcall(ns.ForeverProfTrainerList, prof)
			if ok and type(l) == "table" then
				list, need, posOk = l, n, p
			end
		end
		for _, e in ipairs(list) do
			local c = e.c
			local name = c.name or "?"
			if c.max then
				name = name .. "  |cff999999" .. ns:L("FPROF_ROW_MAX_FMT"):format(c.max) .. "|r"
			end
			if c.src == "yours" then
				name = name .. "  |cff66ccff" .. ns:L("FTRAIN_SRC_YOURS") .. "|r"
			end
			local info = (e.zone or "?") .. " · " .. FindDistance(e.dist)
			if c.low then
				info = info .. "  |cffff7f7f" .. ns:L("FPROF_ROW_LOW") .. "|r"
			end
			rows[#rows + 1] = { name = name, info = info, dim = c.low, map = c.map, x = c.x, y = c.y,
				go = function()
					return ns.ForeverTrainerGoTo and ns.ForeverTrainerGoTo(c, e.dist, nil, prof)
				end }
		end
		if prof then
			sub = (not it.mine and ns:L("FPROF_NEW")) or (need and ns:L("FPROF_NEED_FMT"):format(need))
				or ns:L("FPROF_ANY")
			hint = ns:L("FPROF_HINT_FMT"):format((it.english or ""):lower())
			local toolKey
			if ns.ForeverProfCard then
				local ok, _, k = pcall(ns.ForeverProfCard, prof)
				toolKey = ok and k or nil
			end
			if toolKey then
				act = { label = ns:L("FPROFG_BUY"), tip = ns:L("FOV_TIP_FIND_BUY"), fn = function()
					ns.ShowForeverFind("shop", toolKey)
				end }
			end
		else
			sub = ns:L("FOV_FIND_CLASS_SUB")
			hint = ns:L("FOV_FIND_CLASS_HINT")
			act = { label = ns:L("FOV_FIND_TEACHES"), tip = ns:L("FOV_TIP_DETAILS"), fn = function()
				ns.ShowForeverOverviewPage("trainer")
			end }
		end
		if #rows == 0 then
			sub = sub .. "  " .. ns:L("FPROF_EMPTY")
		end
	elseif it.kind == "weapon" then
		if ns.ForeverWeaponFindRows then
			local ok, l, p, s = pcall(ns.ForeverWeaponFindRows, it.key)
			if ok and type(l) == "table" then
				posOk, sub = p, s or ""
				for _, e in ipairs(l) do
					rows[#rows + 1] = { name = e.name, info = (e.zone or "?") .. " · " .. FindDistance(e.dist),
						route = e.route, go = e.go }
				end
			end
		end
		if #rows == 0 then
			sub = sub .. "  " .. ns:L("FWEAP_EMPTY")
		end
		hint = dirText or ns:L("FWEAP_HINT")
	elseif it.kind == "shop" then
		if ns.ForeverVendorFindRows then
			local ok, l, p = pcall(ns.ForeverVendorFindRows, it.key)
			if ok and type(l) == "table" then
				posOk = p
				for _, e in ipairs(l) do
					-- `why` = a stop's own line (Travel: "from Orgrimmar: out through the front gate …").
					rows[#rows + 1] = { name = e.name .. (e.tag and ("  |cff999999<" .. e.tag .. ">|r") or ""),
						info = (e.zone or "?") .. " · " .. FindDistance(e.dist), map = e.map, x = e.x, y = e.y, go = e.go,
						why = e.note }
				end
			end
		end
		sub = ns:L((it.svc and ("FCITY_SUB_" .. it.svc:upper())) or (it.goods and "FVEND_SUB_GOODS") or "FOV_FIND_SUB_TOOL")
		-- 21 Nov 2026 (Waylaid Crates): your Merchant's Favor and trade rank on top of "Deliver crates".
		if it.svc == "crates" and ns.ForeverCrateFindSub then
			local ok, extra = pcall(ns.ForeverCrateFindSub)
			if ok and type(extra) == "string" and extra ~= "" then
				sub = sub .. "  " .. extra
			end
		end
		-- 28 Nov 2026 (Craftsman's Writs): how many writs you hold, or where writs come from (ForeverWrits.lua).
		if it.svc == "writs" and ns.ForeverWritFindSub then
			local ok, extra = pcall(ns.ForeverWritFindSub)
			if ok and type(extra) == "string" and extra ~= "" then
				sub = sub .. "  " .. extra
			end
		end
		if #rows == 0 then
			sub = sub .. "  " .. ns:L(it.svc and "FCITY_EMPTY" or "FVEND_EMPTY")
		end
		hint = ns:L(it.svc and "FCITY_HINT" or "FVEND_HINT")
		-- 23 Dec 2026: under the trade representative, the crates your bags and bank can fill now (ForeverCrates.lua).
		if it.svc == "crates" and ns.ForeverCrateReadyRows then
			local ok, more = pcall(ns.ForeverCrateReadyRows)
			for _, e in ipairs(ok and more or {}) do
				e.extra = true
				rows[#rows + 1] = e
			end
		end
	elseif it.kind == "rare" then
		if ns.ForeverRareFindRows then
			local ok, l, p = pcall(ns.ForeverRareFindRows, it.key)
			if ok and type(l) == "table" then
				posOk = p
				for _, e in ipairs(l) do
					rows[#rows + 1] = { name = e.name .. (e.tag and ("  |cff999999" .. e.tag .. "|r") or ""),
						info = (e.zone or "?") .. " · " .. FindDistance(e.dist), map = e.map, x = e.x, y = e.y,
						why = e.why, go = e.go, npc = e.npc, npcName = e.name }
				end
			end
		end
		sub = ns:L(it.key == "worth" and "FRARE_SUB" or "FRARE_SUB_ZONE")
		if #rows == 0 then
			sub = sub .. "  " .. ns:L("FRARE_EMPTY")
		end
		hint = ns:L("FRARE_HINT")
	end
	if not posOk then
		sub = sub .. "  " .. ns:L("FVEND_NOPOS")
	end
	return rows, sub, hint, act
end

local FIND_ROUTES = 8 -- the way there is worked out for the nearest few places only (ForeverTravel plans a route each)

--- The two mode buttons and the search field (20 Nov 2026, layout D step 3). Returns the search text, lower case.
local function FindModeHead(cat, city)
	cat.label:SetText(ns.UTF8Upper(ns:L("FOV_TAB_FIND")))
	cat.modeWhat:SetActive(not city)
	cat.modeCity:SetActive(city)
	local q = (cat.search:GetText() or ""):lower()
	if q == "" and not cat.search:HasFocus() then
		cat.search.ph:Show()
	else
		cat.search.ph:Hide()
	end
	return q
end

local CITY_NOTE_SECONDS = 20 -- how long the reason stays in the line under the city's name
--- Within this many yards of the inn you are in that town.
local function CityHere(c)
	return c.dist ~= nil and c.dist < 250
end

--- "Which city?": left your cities and the other towns (ns.ForeverFindCities), right the chosen city's services
--- (ns.ForeverCityServiceRows) with "Route to <city>" and the way there once at the top.
local function FillCityPage(f, refresh)
	local page = f.pages.find
	local cat, list = page.cat, page.list
	local q = FindModeHead(cat, true)
	local cities = {}
	if ns.ForeverFindCities then
		local ok, c = pcall(ns.ForeverFindCities)
		cities = ok and type(c) == "table" and c or {}
	end
	ns.db = ns.db or {}
	local selKey = ns.db.foreverFindCity
	local sel
	for _, c in ipairs(cities) do
		if c.key == selKey then
			sel = c
		end
	end
	-- Nothing chosen yet: the town where your Hearthstone is set, else the first capital.
	if not sel then
		for _, c in ipairs(cities) do
			if c.hearth and not sel then
				sel = c
			end
		end
		sel = sel or cities[1]
	end
	local shown = {}
	local lastCap
	for _, c in ipairs(cities) do
		local hit = q == "" or (c.name or ""):lower():find(q, 1, true) or (c.zone or ""):lower():find(q, 1, true)
		if hit then
			if lastCap ~= c.capital then
				shown[#shown + 1] = { head = ns:L(c.capital and "FOV_FIND_CITY_YOURS" or "FOV_FIND_CITY_TOWNS") }
				lastCap = c.capital
			end
			shown[#shown + 1] = c
		end
	end
	local r, g, b = Accent()
	for i, e in ipairs(shown) do
		local btn = FindItem(cat, i)
		btn.tipLink = nil
		btn:SetScript("OnClick", nil)
		if e.head then
			btn.sel = false
			btn.t:SetText(ns.UTF8Upper(e.head))
			S.Font(btn.t, A.fonts.head2, 12, A.fallback.head2)
			btn.col = A.label
			btn.tipTitle, btn.tipBody = nil, nil
			btn.bg:SetColorTexture(0, 0, 0, 0)
		else
			btn.sel = (e == sel)
			S.Font(btn.t, A.fonts.textB, 13, A.fallback.textB)
			btn.col = A.text
			local tag = e.hearthName or (e.dist and FindDistance(e.dist)) or nil
			btn.t:SetText((e.name or "?") .. (tag and ("  |cffa89a85" .. tag .. "|r") or ""))
			btn.tipTitle, btn.tipBody = e.name, e.zone
			btn:SetScript("OnClick", function()
				ns.db.foreverFindCity = e.key
				f.cityNote = nil
				ns.ForeverOverviewFill()
			end)
			btn.bg:SetColorTexture(r, g, b, btn.sel and 0.22 or 0)
		end
		btn.t:SetTextColor(btn.col[1], btn.col[2], btn.col[3])
		btn:Show()
	end
	for i = #shown + 1, #cat.items do
		cat.items[i]:Hide()
	end
	cat.child:SetHeight(math.max(10, #shown * FIND_ITEM_H))
	if refresh then
		cat.sf.UpdateThumb()
	elseif not f.findScrolled then
		cat.sf.Reset()
		f.findScrolled = true
	end
	if not sel then
		list.label:SetText("")
		list.head:SetText("")
		list.sub:SetText(ns:L("FCITY_EMPTY"))
		list.hint:SetText("")
		list.act:Hide()
		for i = 1, #list.rows do
			list.rows[i]:Hide()
		end
		return
	end
	local rows = {}
	if ns.ForeverCityServiceRows then
		local ok, l = pcall(ns.ForeverCityServiceRows, sel.key)
		rows = ok and type(l) == "table" and l or {}
	end
	list.label:SetText(ns.UTF8Upper(sel.name or ""))
	list.head:SetText(sel.zone and (sel.name .. " · " .. sel.zone) or sel.name)
	-- The way there, once for the whole city (ForeverTravel.lua: Hearthstone / teleports / boats + "(about N min)").
	local sub
	local note = f.cityNote -- why the arrow did not go on, or "You are here." (ns.ForeverCityArrow)
	if note and note.key == sel.key and (GetTime and GetTime() or 0) - note.at < CITY_NOTE_SECONDS then
		sub = "|cffffcc66" .. note.text .. "|r"
	elseif ns.ForeverTravelSentence then
		local ok, s, walk = pcall(ns.ForeverTravelSentence, sel.map, sel.x, sel.y)
		if ok and type(s) == "string" and s ~= "" then
			sub = "|cff71d5ff" .. ns:L("FWEAP_ROUTE_LABEL") .. " " .. s .. "|r"
		elseif ok and walk then
			sub = ns:L(CityHere(sel) and "FOV_FIND_CITY_HERE" or "FOV_FIND_CITY_WALK")
		else
			sub = ns:L("FOV_FIND_CITY_NOWAY") -- never an empty line: no route from here, or your position is hidden
		end
	end
	list.sub:SetText(sub or "")
	list.hint:SetText(ns:L("FOV_FIND_CITY_HINT"))
	local label = ns:L("FOV_FIND_CITY_ROUTE_FMT"):format(sel.name or "?")
	list.act:SetLabel(label)
	list.act.tipTitle, list.act.tipBody = label, ns:L("FOV_TIP_FIND_CITY_ROUTE")
	list.act:SetScript("OnClick", function()
		ns.ForeverCityArrow(sel.key)
	end)
	list.act:Show()
	local y = 0
	for i, e in ipairs(rows) do
		local row = FindRow(list, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", list.child, "TOPLEFT", 0, -y)
		row.name:SetText(e.name)
		row.info:SetText(e.info or "")
		row.hover.tipTitle = e.name
		row.hover.tipBody = e.info
		row.hover.npc, row.hover.npcName = nil, nil
		if e.why and e.why ~= "" then
			row.route:SetText(e.why)
			row.route:Show()
		else
			row.route:SetText("")
			row.route:Hide()
		end
		local h = 44 + (row.route:IsShown() and ((row.route:GetStringHeight() or 12) + 4) or 0)
		row:SetHeight(h)
		row:SetAlpha(1)
		SetGo(row.go, e.go)
		row:Show()
		y = y + h + 4
	end
	for i = #rows + 1, #list.rows do
		list.rows[i]:Hide()
	end
	list.child:SetHeight(math.max(10, y))
	if refresh then
		list.sf.UpdateThumb()
	else
		list.sf.Reset()
	end
end

local function FillFindPage(f, refresh)
	local page = f.pages.find
	local cat, list = page.cat, page.list
	if type(ns.db) == "table" and ns.db.foreverFindMode == "city" then
		FillCityPage(f, refresh)
		return
	end
	local q = FindModeHead(cat, false)
	local items, dirText = FindCatalog()
	local it = PickFind(f, items, (f.find and f.find.kind) or "class", f.find and f.find.key)
	f.find = it and { kind = it.kind, key = it.key } or nil
	-- Collapsible headings (18 Nov 2026, Rob: "ja"). ns.db.foreverFindOpen[sec] = true/false once you clicked it;
	-- not clicked yet: only the heading of what you have selected is open. Whatever gets selected from outside (the
	-- search bar, "Show the way", a button elsewhere) opens its own heading, so a hit is never hidden.
	ns.db = ns.db or {}
	ns.db.foreverFindOpen = type(ns.db.foreverFindOpen) == "table" and ns.db.foreverFindOpen or {}
	local open = ns.db.foreverFindOpen
	local selKey = it and (tostring(it.kind) .. ":" .. tostring(it.key)) or nil
	if it and it.sec and selKey ~= f._findSelKey then
		open[it.sec] = true
	end
	f._findSelKey = selKey
	local function IsOpen(sec)
		if open[sec] ~= nil then
			return open[sec] == true
		end
		return it ~= nil and it.sec == sec
	end
	local shown, hiddenIn = {}, {}
	if q ~= "" then
		-- Searching: every hit, under its own heading, whether that heading is open or not.
		local hitIn = {}
		for _, e in ipairs(items) do
			if not e.head and (e.name or ""):lower():find(q, 1, true) then
				hitIn[e.sec] = true
			end
		end
		for _, e in ipairs(items) do
			if (e.head and hitIn[e.sec]) or (not e.head and (e.name or ""):lower():find(q, 1, true)) then
				shown[#shown + 1] = e
			end
		end
		IsOpen = function()
			return true
		end
	end
	for _, e in ipairs(q ~= "" and {} or items) do
		if e.head or IsOpen(e.sec) then
			shown[#shown + 1] = e
		else
			hiddenIn[e.sec] = (hiddenIn[e.sec] or 0) + 1
		end
	end
	-- Left: the catalogue.
	local r, g, b = Accent()
	for i, e in ipairs(shown) do
		local btn = FindItem(cat, i)
		btn.sel = (it ~= nil and e == it)
		btn.tipTitle, btn.tipBody = nil, nil
		btn.tipLink = (e.kind == "shop" and e.item and ("item:" .. e.item))
			or (e.kind == "weapon" and type(e.key) == "number" and ("spell:" .. e.key)) or nil
		if e.head then
			local isOpen = IsOpen(e.sec)
			-- Blizzard's own plus/minus textures (present in every client) rather than a glyph the font may lack.
			local icon = isOpen and "|TInterface\\Buttons\\UI-MinusButton-Up:14:14:0:0|t "
				or "|TInterface\\Buttons\\UI-PlusButton-Up:14:14:0:0|t "
			local n = hiddenIn[e.sec]
			btn.t:SetText(icon .. ns.UTF8Upper(e.head) .. ((not isOpen and n) and ("  |cff8a7d6b(" .. n .. ")|r") or ""))
			S.Font(btn.t, A.fonts.head2, 12, A.fallback.head2)
			btn.col = A.label
			btn.tipTitle, btn.tipBody = e.head, ns:L(isOpen and "FOV_FIND_TIP_CLOSE" or "FOV_FIND_TIP_OPEN")
			btn:SetScript("OnClick", function()
				open[e.sec] = not isOpen
				ns.ForeverOverviewFill(true)
			end)
			btn.bg:SetColorTexture(0, 0, 0, 0)
		else
			S.Font(btn.t, A.fonts.textB, 13, A.fallback.textB)
			local text = e.name or "?"
			btn.col = A.text
			if e.kind == "prof" and e.mine then
				btn.col = A.gold
				text = text .. (e.skill and ("  |cffa89a85" .. e.skill .. "|r") or "")
			elseif e.kind == "weapon" then
				if e.known then
					btn.col = A.later
					text = text .. "  " .. ns:L("FWEAP_KNOWN_TAG")
				elseif e.tooLow then
					btn.col = A.later
					text = text .. "  " .. ns:L("FWEAP_LEVEL_TAG_FMT"):format(e.level or 0)
				end
				if e.fit then
					text = "|cff40ff40+|r " .. text
					btn.tipTitle, btn.tipBody = e.name, dirText
				end
			end
			btn.t:SetText(text)
			btn:SetScript("OnClick", function()
				f.find = { kind = e.kind, key = e.key }
				ns.ForeverOverviewFill()
			end)
			btn.bg:SetColorTexture(r, g, b, btn.sel and 0.22 or 0)
		end
		btn.t:SetTextColor(btn.col[1], btn.col[2], btn.col[3])
		btn:Show()
	end
	for i = #shown + 1, #cat.items do
		cat.items[i]:Hide()
	end
	cat.child:SetHeight(math.max(10, #shown * FIND_ITEM_H))
	if refresh then
		cat.sf.UpdateThumb()
	elseif not f.findScrolled then
		cat.sf.Reset()
		f.findScrolled = true
	end
	if not it then
		list.label:SetText("")
		list.head:SetText("")
		list.sub:SetText("")
		list.act:Hide()
		return
	end
	-- Right: the places.
	local rows, sub, hint, act = FindPlaces(it, dirText)
	list.label:SetText(ns.UTF8Upper(it.name or ""))
	local places = 0
	for _, e in ipairs(rows) do
		places = places + (e.extra and 0 or 1) -- extra = a line under the places (crates you can fill), not a place
	end
	list.head:SetText(ns:L("FOV_FIND_COUNT_FMT"):format(it.name or "?", places))
	list.sub:SetText(sub)
	list.hint:SetText(hint)
	if act then
		list.act:SetLabel(act.label)
		list.act.tipTitle, list.act.tipBody = act.label, act.tip
		list.act:SetScript("OnClick", act.fn)
		list.act:Show()
	else
		list.act:Hide()
	end
	local y = 0
	for i, e in ipairs(rows) do
		local row = FindRow(list, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", list.child, "TOPLEFT", 0, -y)
		row.name:SetText(e.name)
		row.info:SetText(e.info or "")
		row.hover.tipTitle = e.name
		row.hover.tipBody = e.info
		row.hover.npc, row.hover.npcName = e.npc, e.npcName -- rares only: the 3D model on hover
		local route = e.route
		-- A rare's line is WHY it is worth the trip (ForeverRares.lua), shown where the way there would be.
		if e.why then
			route = false
			row.route:SetText(e.why)
			row.route:Show()
		elseif route == nil and i <= FIND_ROUTES and e.map and e.x and e.y and ns.ForeverTravelSentence then
			local ok, s = pcall(ns.ForeverTravelSentence, e.map, e.x, e.y)
			route = ok and s or nil
		end
		if e.why then
			-- already set above
		elseif type(route) == "string" and route ~= "" then
			row.route:SetText(ns:L("FWEAP_ROUTE_LABEL") .. " " .. route)
			row.route:Show()
		else
			row.route:SetText("")
			row.route:Hide()
		end
		local h = 44 + (row.route:IsShown() and ((row.route:GetStringHeight() or 12) + 4) or 0)
		row:SetHeight(h)
		row:SetAlpha(e.dim and 0.55 or 1)
		SetGo(row.go, e.go)
		row:Show()
		y = y + h + 4
	end
	for i = #rows + 1, #list.rows do
		list.rows[i]:Hide()
	end
	list.child:SetHeight(math.max(10, y))
	if refresh then
		list.sf.UpdateThumb()
	else
		list.sf.Reset()
	end
end

--- The Keys & macros page: doors and switches left (laid out top to bottom, the texts may wrap), macro rows right.
local function FillKeysPage(f, refresh)
	local page = f.pages.keys
	local left, list = page.left, page.list
	local y = 4
	for _, d in ipairs(left.doors) do
		d.btn:ClearAllPoints()
		d.btn:SetPoint("TOPLEFT", left.child, "TOPLEFT", 4, -y)
		y = y + 26
		local text = ns:L(d.def.desc)
		-- Counting is off by default: say so beside the door, before the click (KeysHub.lua does the same).
		if d.def.presses and ns.IsKeyPressesEnabled and not ns.IsKeyPressesEnabled() then
			text = text .. "\n|cffeeb055" .. ns:L("KEYSHUB_PRESSES_OFF") .. "|r"
		end
		d.desc:SetText(text)
		d.desc:ClearAllPoints()
		d.desc:SetPoint("TOPLEFT", left.child, "TOPLEFT", 6, -y)
		y = y + (d.desc:GetStringHeight() or 24) + 12
	end
	y = y + 4
	left.swHead:ClearAllPoints()
	left.swHead:SetPoint("TOPLEFT", left.child, "TOPLEFT", 4, -y)
	y = y + 20
	for _, s in ipairs(left.switches) do
		s.text:ClearAllPoints()
		s.text:SetPoint("TOPLEFT", left.child, "TOPLEFT", 4, -y)
		s.chip:ClearAllPoints()
		s.chip:SetPoint("TOPRIGHT", left.child, "TOPRIGHT", -6, -y)
		y = y + FillSwitch(s)
	end
	left.child:SetHeight(math.max(10, y))
	if refresh then
		left.sf.UpdateThumb()
	else
		left.sf.Reset()
	end
	-- Right: the handy macros.
	local views, canUndo = {}, false
	if ns.ForeverMacroViews then
		local ok, v, u = pcall(ns.ForeverMacroViews)
		if ok and type(v) == "table" then
			views, canUndo = v, u
		end
	end
	list.undo:SetShown(canUndo and true or false)
	local yy = 0
	for i, v in ipairs(views) do
		local row = MacroRow(list, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", list.child, "TOPLEFT", 0, -yy)
		row.title:SetText(v.title or "")
		row.info:SetText(v.info or "")
		local col = v.header and A.label or A.text
		row.title:SetTextColor(col[1], col[2], col[3])
		if v.header then
			row.go:Hide()
			row.free:Hide()
			row.copy:Hide()
			row.chip:Hide()
		else
			-- The chip (19 Nov 2026): Made / Ready / Level N / Trainer, the colours the other chips use.
			local r, g, b = Accent()
			local ct, col, ctip
			if v.made then
				ct, col, ctip = ns:L("FMAC_CHIP_MADE"), A.done, ns:L("FMAC_TIP_CHIP_MADE")
			elseif v.canMake then
				ct, col, ctip = ns:L("FMAC_CHIP_READY"), { r, g, b }, ns:L("FMAC_TIP_CHIP_READY")
			elseif v.why == "FMAC_WHY_LEVEL_FMT" and tonumber(v.whyArg) then
				ct, col, ctip = ns:L("FMAC_CHIP_LEVEL_FMT"):format(tonumber(v.whyArg)), A.later, ns:L("FMAC_TIP_CHIP_LATER")
			elseif v.why == "FMAC_WHY_TRAIN" then
				ct, col, ctip = ns:L("FMAC_CHIP_TRAIN"), A.later, ns:L("FMAC_TIP_CHIP_LATER")
			end
			if ct then
				row.chip.t:SetText(ct)
				row.chip:SetColor(col[1], col[2], col[3])
				row.chip.tipTitle, row.chip.tipBody = ct, ctip
				row.chip:Show()
			else
				row.chip:Hide()
			end
			-- Copy: only when there is a text to copy.
			row.copy:ClearAllPoints()
			row.copy:SetPoint("TOP", v.free and row.free or row.go, "BOTTOM", 0, -4)
			if v.body and ns.ShowShareCopyDialog then
				local body, key = v.body, v.key
				row.copy:SetScript("OnClick", function()
					ns.ShowShareCopyDialog({ id = "fmac:" .. tostring(key), text = body, titleKey = "FMAC_COPY_TITLE" })
				end)
				row.copy:Show()
			else
				row.copy:Hide()
			end
			local label = ns:L(v.made and "FMAC_BTN_UPDATE" or "FMAC_BTN_MAKE")
			row.go:SetLabel(label)
			row.go.tipTitle, row.go.tipBody = label, ns:L("FOV_TIP_MAKE")
			row.go:SetScript("OnClick", function()
				v.make()
				ns.ForeverOverviewFill(true)
			end)
			row.go:Show()
			row.go:SetAlpha(v.canMake and 1 or 0.4)
			row.go:SetEnabled(v.canMake and true or false)
			if v.free then
				row.free:SetScript("OnClick", function()
					v.free()
					ns.ForeverOverviewFill(true)
				end)
				row.free:Show()
			else
				row.free:Hide()
			end
		end
		local h = 8 + (row.title:GetStringHeight() or 16) + 2 + (row.info:GetStringHeight() or 14)
		-- Room for the buttons on the right: Make (22), Free key (+24), Copy (+24).
		local btns = 34 + (v.free and 26 or 0) + ((not v.header and v.body) and 26 or 0)
		h = math.max(h, btns)
		row:SetHeight(h)
		row:Show()
		yy = yy + h + 4
	end
	for i = #views + 1, #list.rows do
		list.rows[i]:Hide()
	end
	list.child:SetHeight(math.max(10, yy))
	if refresh then
		list.sf.UpdateThumb()
	else
		list.sf.Reset()
	end
end

--- The Professions page: the list (yours first), the chosen profession's card, its tool, and the three switches.
local function FillProfsPage(f, refresh)
	local page = f.pages.profs
	local left, card = page.left, page.card
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	local order = {}
	for pass = 1, 2 do
		for _, p in ipairs(ns.FOREVER_PROFS or {}) do
			if (pass == 1) == (mine[p[1]] ~= nil) then
				order[#order + 1] = p
			end
		end
	end
	-- 19 Nov 2026 (Rob: "En dat comprehensive kaartje"): a mage gets Comprehension, the mage-only scroll skill
	-- (SkillLine 3012), as the last row. GetProfessions does not list class skills, so its card says whether you know
	-- Comprehend Scroll instead of a skill bar (ForeverProfGuide.lua CompCard).
	local isMage = select(2, UnitClass("player")) == "MAGE"
	if isMage and ns.ForeverCompName then
		order[#order + 1] = { "COMPREHENSION", 3012, ns.ForeverCompName() }
	end
	local sel = f.prof
	if not sel or not (function()
		for _, p in ipairs(order) do
			if p[1] == sel then
				return true
			end
		end
	end)() then
		sel = order[1] and order[1][1] or nil
	end
	f.prof = sel
	local r, g, b = Accent()
	-- Row step: 24 px, smaller when all rows would not fit in the card (never under 18).
	local step = PROF_ROW_H
	local h = left:GetHeight()
	if h and h > 0 and #order > 0 then
		step = math.max(18, math.min(PROF_ROW_H, math.floor((h - 40) / #order)))
	end
	for i, row in ipairs(left.rows) do
		local p = order[i]
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 10, -32 - (i - 1) * step)
		row:SetPoint("RIGHT", -10, 0)
		row:SetHeight(step - 2)
		if p then
			local m = mine[p[1]]
			row.t:SetText((p[1] == "COMPREHENSION" and p[3]) or (ns.ForeverProfName and ns.ForeverProfName(p[1], mine)) or p[3])
			row.col = m and A.gold or A.text
			row.t:SetTextColor(row.col[1], row.col[2], row.col[3])
			row.skill:SetText(m and m.rank and m.maxRank and ("%d/%d"):format(m.rank, m.maxRank) or "")
			row.bg:SetColorTexture(r, g, b, p[1] == sel and 0.22 or 0)
			row:SetScript("OnClick", function()
				f.prof = p[1]
				ns.ForeverOverviewFill()
			end)
			row:Show()
		else
			row:Hide()
		end
	end
	if not sel then
		return
	end
	local m = mine[sel]
	local comp = sel == "COMPREHENSION"
	local name = comp and (ns.ForeverCompName and ns.ForeverCompName() or "Comprehension")
		or (ns.ForeverProfName and ns.ForeverProfName(sel, mine) or sel)
	card.label:SetText(ns.UTF8Upper(name))
	card.trainers:SetScript("OnClick", function()
		-- Comprehend Scroll is taught by your CLASS trainer: the class row of Find.
		if comp then
			ns.ShowForeverFind("class")
		else
			ns.ShowForeverFind("prof", sel)
		end
	end)
	-- Your skill and its bar; a profession you do not have says so.
	if comp then
		-- No skill bar: the client does not give a class skill through GetProfessions. The card says it instead.
		card.skill:SetText(ns:L(ns.ForeverKnowsComprehend and ns.ForeverKnowsComprehend() and "FPROFG_COMP_SKILL_KNOWN"
			or "FPROFG_COMP_SKILL_NOT"))
		card.barBg:Hide()
		card.barFill:Hide()
	elseif m and m.rank and m.maxRank and m.maxRank > 0 then
		card.skill:SetText(ns:L("FOV_PROF_SKILL_FMT"):format(m.rank, m.maxRank))
		card.barFill:SetColorTexture(r, g, b, 0.9)
		card.barFill:SetWidth(math.max(1, ((card.barBg:GetWidth() or 0) > 0 and card.barBg:GetWidth() or 300)
			* math.min(1, m.rank / m.maxRank)))
		card.barBg:Show()
		card.barFill:Show()
	else
		card.skill:SetText(ns:L(m and "FOV_PROF_SKILL_UNKNOWN" or "FOV_PROF_NOT_YOURS"))
		card.barBg:Hide()
		card.barFill:Hide()
	end
	-- The card (ForeverProfGuide.lua) and its tool.
	local text, toolKey
	if ns.ForeverProfCard then
		local ok, t, k = pcall(ns.ForeverProfCard, sel)
		if ok then
			text, toolKey = t, k
		end
	end
	-- Skill up (20 Nov 2026): the next step on top of the card, and the button, for a crafting profession you have.
	local skillLine
	if not comp and ns.ForeverSkillupSummary then
		local ok, s = pcall(ns.ForeverSkillupSummary, sel)
		skillLine = ok and s or nil
	end
	local canSkill = not comp and m ~= nil and ns.ShowForeverSkillup ~= nil and ns.REAGENT_LINES ~= nil
		and ns.REAGENT_LINES[sel] ~= nil
	if canSkill then
		card.skillup:SetScript("OnClick", function()
			ns.ShowForeverSkillup(sel)
		end)
		card.skillup:Show()
	else
		card.skillup:Hide()
	end
	if skillLine then
		text = "|cff66ccff" .. skillLine .. "|r\n\n" .. (text or "")
	end
	card.text:SetText(text and S.Format(text) or "")
	card.child:SetHeight(math.max(10, (card.text:GetStringHeight() or 0) + 12))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
	if toolKey then
		card.buy:SetScript("OnClick", function()
			ns.ShowForeverFind("shop", toolKey)
		end)
		card.buy:Show()
		-- Do you carry it? The same check as "Do this now" (ns.ForeverMissingTools: your professions without their tool).
		local missing = false
		if m and ns.ForeverMissingTools then
			local ok, list = pcall(ns.ForeverMissingTools)
			for _, t in ipairs(ok and list or {}) do
				if t.key == toolKey then
					missing = true
				end
			end
		end
		local toolName = ns.ForeverVendorItemName and ns.ForeverVendorItemName(toolKey) or toolKey
		if not m then
			card.tool:SetText(ns:L("FOV_PROF_TOOL_NEED_FMT"):format(toolName))
		elseif missing then
			card.tool:SetText("|cffff7f7f" .. ns:L("FOV_PROF_TOOL_MISSING_FMT"):format(toolName) .. "|r")
		else
			card.tool:SetText("|cff8fd47a" .. ns:L("FOV_PROF_TOOL_HAVE_FMT"):format(toolName) .. "|r")
		end
	else
		card.buy:Hide()
		card.tool:SetText("")
	end
	-- The switches at the bottom, from below upwards.
	local y = 12
	for i = #card.sw, 1, -1 do
		local s = card.sw[i]
		local h = FillSwitch(s)
		s.text:ClearAllPoints()
		s.text:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 14, y + (h - 22) + 4)
		s.chip:ClearAllPoints()
		s.chip:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -14, y + (h - 22) + 2)
		y = y + h
	end
	card.swHead:ClearAllPoints()
	card.swHead:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 14, y + 4)
end

local DUNG_CHIP = { fit = "FOV_DUNG_ST_FIT", near = "FOV_DUNG_ST_NEAR", low = "FOV_DUNG_ST_LOW", high = "FOV_DUNG_ST_HIGH" }
local DUNG_TIP = { fit = "FOV_TIP_DUNG_ST_FIT", near = "FOV_TIP_DUNG_ST_NEAR", low = "FOV_TIP_DUNG_ST_LOW",
	high = "FOV_TIP_DUNG_ST_HIGH" }
local DUNG_ROUTES = 8

local function FillDungeonsPage(f, refresh)
	local page = f.pages.dungeons
	local list, raids, grp = page.list, page.raids, page.grp
	FillSwitch(list.only)
	local all = ns.IsForeverDungeonsAll and ns.IsForeverDungeonsAll()
	local dl = {}
	if ns.ForeverDungeonList then
		local ok, l = pcall(ns.ForeverDungeonList)
		dl = ok and type(l) == "table" and l or {}
	end
	local shown = {}
	for _, d in ipairs(dl) do
		if all or d.state == "fit" or d.state == "near" then
			shown[#shown + 1] = d
		end
	end
	local level = UnitLevel and UnitLevel("player") or 1
	local lowest
	for _, d in ipairs(dl) do
		lowest = lowest and math.min(lowest, d.min) or d.min
	end
	list.empty:SetText(#shown == 0 and ns:L("FOV_DUNG_NONE_FMT"):format(level, lowest or 0) or "")
	local r, g, b = Accent()
	local y, routes = (#shown == 0) and 40 or 0, 0
	for i, d in ipairs(shown) do
		local row = DungeonRow(list, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", list.child, "TOPLEFT", 0, -y)
		row.chip.t:SetText(("%d-%d"):format(d.min, d.max))
		local col = (d.state == "fit" and { r, g, b }) or (d.state == "near" and { 0.93, 0.69, 0.33 }) or A.later
		row.chip:SetColor(col[1], col[2], col[3])
		row.chip.tipTitle = ns:L(DUNG_CHIP[d.state] or "FOV_DUNG_ST_HIGH")
		row.chip.tipBody = d.state == "near" and ns:L("FOV_TIP_DUNG_ST_NEAR_FMT"):format(d.min - level)
			or ns:L(DUNG_TIP[d.state] or "FOV_TIP_DUNG_ST_HIGH")
		row.name:SetText(d.name)
		local nameCol = (d.state == "low" or d.state == "high") and A.dim or A.text
		row.name:SetTextColor(nameCol[1], nameCol[2], nameCol[3])
		local info = d.zone
		if d.sideLocked then
			info = info .. "  |cffff7f7f" .. ns:L("FOV_DUNG_SIDE") .. "|r"
		elseif d.other then
			info = info .. "  |cffeeb055" .. ns:L("FOV_DUNG_ENEMY_FMT"):format(d.other) .. "|r"
		end
		row.info:SetText(info)
		row.hover.tipTitle, row.hover.tipBody = d.name, ns:L("FOV_TIP_DUNG_ROW_FMT"):format(d.min, d.max, d.zone)
		-- The way there for the dungeons you can do now (ForeverTravel plans one route each, so only the first few).
		local route
		if (d.state == "fit" or d.state == "near") and routes < DUNG_ROUTES and ns.ForeverTravelSentence then
			routes = routes + 1
			local ok, s = pcall(ns.ForeverTravelSentence, d.map, d.x, d.y)
			route = ok and s or nil
		end
		if type(route) == "string" and route ~= "" then
			row.route:SetText(ns:L("FWEAP_ROUTE_LABEL") .. " " .. route)
			row.route:Show()
		else
			row.route:SetText("")
			row.route:Hide()
		end
		local h = 40 + (row.route:IsShown() and ((row.route:GetStringHeight() or 12) + 2) or 0)
		local hasGuide = ns.ForeverDungeonHasGuide and ns.ForeverDungeonHasGuide(d.instance)
		if hasGuide then
			local inst = d.instance
			row.boss:SetScript("OnClick", function()
				if ns.ShowForeverDungeonGuide then
					ns.ShowForeverDungeonGuide(inst)
				end
			end)
			row.boss:Show()
			h = math.max(h, 52)
		else
			row.boss:Hide()
		end
		local qn = ns.ForeverDungeonQuestCounts and ns.ForeverDungeonQuestCounts(d.key)
		if qn then
			local key = d.key
			row.quest:ClearAllPoints()
			row.quest:SetPoint("TOPRIGHT", hasGuide and row.boss or row.go, "BOTTOMRIGHT", 0, -3)
			row.quest:SetLabel(ns:L("FDQ_BTN_FMT"):format(qn.now))
			row.quest.tipTitle = ns:L("FDQ_TITLE_FMT"):format(d.name)
			row.quest.tipBody = ns:L("FDQ_TIP_BTN_FMT"):format(qn.now, qn.log, qn.inside, qn.later, qn.done, qn.total)
			row.quest:SetScript("OnClick", function()
				if ns.ShowForeverDungeonQuests then
					ns.ShowForeverDungeonQuests(key)
				end
			end)
			row.quest:Show()
			h = math.max(h, hasGuide and 76 or 52)
		else
			row.quest:Hide()
		end
		row:SetHeight(h)
		SetGo(row.go, (not d.sideLocked) and d.go or nil)
		row:Show()
		y = y + h + 4
	end
	for i = #shown + 1, #list.rows do
		list.rows[i]:Hide()
	end
	list.child:SetHeight(math.max(10, y))
	if refresh then
		list.sf.UpdateThumb()
	else
		list.sf.Reset()
	end
	-- Raids (the same lines as "This week").
	local lines = {}
	if ns.ForeverRaidRows then
		local ok, rr = pcall(ns.ForeverRaidRows)
		for _, row in ipairs(ok and rr or {}) do
			lines[#lines + 1] = "|c" .. (WEEK_TONE[row.tone] or WEEK_TONE.soft) .. tostring(row.text or "") .. "|r"
		end
	end
	raids.text:SetText(#lines > 0 and table.concat(lines, "\n") or ns:L("FOV_ST_UNREADABLE"))
	-- Group: who is highest, and the no-XP rule (ForeverDungeons.lua: more than 12 levels above an enemy = no XP).
	local inGroup = IsInGroup and IsInGroup()
	if inGroup and ns.ForeverGroupTop then
		local top, who = ns.ForeverGroupTop()
		grp.top:SetText(ns:L("FOV_GROUP_TOP_FMT"):format(top or 0, who or "?"))
	else
		grp.top:SetText(ns:L("FOV_GROUP_SOLO"))
	end
	local warn
	if ns.ForeverNoXpLine then
		local ok, line = pcall(ns.ForeverNoXpLine)
		warn = ok and line or nil
	end
	grp.xp:SetText(warn and ("|cffff7f7f" .. warn .. "|r") or ns:L("FOV_GROUP_XP_RULE"))
	-- Switches at the bottom of the group card.
	local yy = 12
	for i = #grp.sw, 1, -1 do
		local s = grp.sw[i]
		local h = FillSwitch(s)
		s.text:ClearAllPoints()
		s.text:SetPoint("BOTTOMLEFT", grp, "BOTTOMLEFT", 14, yy + (h - 22) + 4)
		s.chip:ClearAllPoints()
		s.chip:SetPoint("BOTTOMRIGHT", grp, "BOTTOMRIGHT", -14, yy + (h - 22) + 2)
		yy = yy + h
	end
end

local function FillCharsPage(f, refresh)
	local card = f.pages.chars.card
	local views, total, side = {}, "", nil
	if ns.ForeverCharsViews then
		local ok, v, t, s = pcall(ns.ForeverCharsViews)
		if ok and type(v) == "table" then
			views, total, side = v, t or "", s
		end
	end
	card.total:SetText(total)
	card.note:SetText(ns:L("FCHARS_NOTE") .. (side and ("  " .. side) or ""))
	for i, v in ipairs(views) do
		local row = CharRow(card, i)
		row.who:SetText(v.who)
		row.gold:SetText(v.gold)
		row.line:SetText(("%s  ·  %s  ·  %s"):format(v.dir, v.seen, v.trainer))
		row.profs:SetText(v.profs)
		row.hover.tipTitle, row.hover.tipBody = ns:L("FOV_CHARS_PROFS"), v.profs
		row.bank:SetLabel(ns:L(v.bank and "FCHARS_BANK_ON" or "FCHARS_BANK_OFF"))
		row.bank:SetScript("OnClick", function()
			if v.toggleBank then
				v.toggleBank()
			end
			ns.ForeverOverviewFill(true)
		end)
		if v.forget then
			row.forget:SetScript("OnClick", function()
				v.forget()
				ns.ForeverOverviewFill(true)
			end)
			row.forget:Show()
		else
			row.forget:Hide()
		end
		row:Show()
	end
	for i = #views + 1, #card.rows do
		card.rows[i]:Hide()
	end
	card.child:SetHeight(math.max(10, #views * CHAR_ROW_H))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

local function FillTalentsPage(f, refresh)
	local card = f.pages.talents.card
	local child = card.child
	local w = child:GetWidth()
	local y = 0
	local function Put(fs, text, gap)
		fs:SetShown(text ~= nil)
		if not text then
			return
		end
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", 6, -y)
		fs:SetWidth(w - 12)
		fs:SetText(text)
		y = y + (fs:GetStringHeight() or 14) + gap
	end
	Put(card.ask, ns:L("FDIR_ASK_TITLE"), 8)
	local okD, opts = pcall(ns.ForeverDirectionCardButtons)
	opts = okD and type(opts) == "table" and opts or {}
	for i, b in ipairs(card.opts) do
		local o = opts[i]
		b:SetShown(o ~= nil)
		b.line:SetShown(o ~= nil)
		if o then
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", 6, -y)
			b:SetLabel(o.text)
			b:SetActive(o.current)
			b.click = o.click
			b.line:ClearAllPoints()
			b.line:SetPoint("TOPLEFT", 188, -y - 3)
			b.line:SetWidth(w - 194)
			b.line:SetText(o.line or "")
			y = y + math.max(24, (b.line:GetStringHeight() or 13) + 3) + 6
		end
	end
	y = y + 8
	local ok, p = pcall(ns.ForeverTalentPage)
	if not (ok and type(p) == "table") then
		p = { rows = {}, others = {} }
	end
	local orderHead, stand, source
	if p.order then
		orderHead = ns:L("FTPAGE_ORDER_FMT"):format(p.title)
		local lines = {}
		if p.readable then
			lines[1] = ns:L("FTPAGE_STAND_FMT"):format(p.done, p.total, p.free or 0)
			if p.done == p.total then
				lines[2] = ns:L("FTPAGE_ALLDONE")
			end
		elseif not p.first then
			lines[1] = ns:L("FTPAGE_UNREAD")
		end
		if p.first then
			lines[#lines + 1] = ns:L("FTPAGE_FIRST_FMT"):format(p.first, p.firstHint and ns:L("FDONOW_TALENTED_HINT") or "")
		end
		lines[#lines + 1] = ns.ForeverTalentSourceHint(p.src)
		lines[#lines + 1] = p.skips -- on top of the list: at the bottom you would have to scroll for it
		stand = table.concat(lines, "\n")
		source = ns:L("FTPAGE_SOURCE_FMT"):format(p.order.source)
	elseif p.title then
		orderHead = ns:L("FTPAGE_ORDER_FMT"):format(p.title)
		stand = ns:L("FTPAGE_NOORDER_FMT"):format(p.title)
		if #p.others > 0 then
			stand = stand .. "\n" .. ns:L("FTPAGE_HAVE_FMT"):format(table.concat(p.others, ", "))
		end
	else
		stand = ns:L("FTPAGE_UNREAD")
	end
	Put(card.title, orderHead, 4)
	Put(card.stand, stand, 10)
	local LOOK = { done = { "FOV_CHIP_DONE", A.done }, now = { "FOV_CHIP_NOW", A.gold },
		next = { "FOV_CHIP_NEXT", A.text }, later = { "FOV_CHIP_LATER", A.later } }
	for i, e in ipairs(p.rows) do
		local row = TalentRow(card, i)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 0, -y)
		row:SetPoint("RIGHT", child, "RIGHT", 0, 0)
		row.bg:SetShown(e.state == "now")
		row.icon.tex:SetTexture(S.SpellIcon(e.spell))
		row.icon.tipSpell, row.hover.tipSpell = e.spell, e.spell
		row.name:SetText(e.name)
		local c = S.LINK or A.text
		row.name:SetTextColor(c[1], c[2], c[3])
		local pts = e.from == e.till and ns:L("FTPAGE_POINT_FMT"):format(e.from)
			or ns:L("FTPAGE_POINTS_FMT"):format(e.from, e.till)
		row.points:SetText(e.part and (ns:L("FTPAGE_TO_RANK_FMT"):format(e.to) .. " · " .. pts) or pts)
		row.rank:SetText(("%s/%d"):format(e.have or (p.readable and "?" or "-"), e.to))
		local look = LOOK[e.state] or LOOK.later
		row.chip.t:SetText(ns:L(look[1]))
		row.chip:SetColor(look[2][1], look[2][2], look[2][3])
		row:Show()
		y = y + TALENT_ROW_H
	end
	for i = #p.rows + 1, #card.rows do
		card.rows[i]:Hide()
	end
	y = y + 6
	Put(card.source, source, 4)
	child:SetHeight(math.max(10, y))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

local function FillWeekPage(f, refresh)
	local card = f.pages.week.card
	local rows = {}
	if ns.ForeverWeekRows then
		local ok, r = pcall(ns.ForeverWeekRows)
		rows = ok and type(r) == "table" and r or {}
	end
	local lines = {}
	for _, r in ipairs(rows) do
		lines[#lines + 1] = "|c" .. (WEEK_TONE[r.tone] or WEEK_TONE.soft) .. tostring(r.text or "") .. "|r"
	end
	card.text:SetText(#lines > 0 and table.concat(lines, "\n") or ns:L("FOV_ST_UNREADABLE"))
	local extra = WeekOpenButton(card, rows)
	card.child:SetHeight(math.max(10, (card.text:GetStringHeight() or 0) + 12 + extra))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

local function FillRepPage(f, refresh)
	local card = f.pages.rep.card
	local function c(hex, s)
		return "|c" .. hex .. tostring(s or "") .. "|r"
	end
	local GOLD, DIM, LAB, TXT = "ffdbb56b", "ffa89a85", "ffed8c38", "ffebe0cc"
	local lines = {}
	-- Currencies.
	lines[#lines + 1] = c(LAB, ns:L("FREP_HEAD_CUR"))
	local okC, cur = false, nil
	if ns.ForeverCurrencyViews then
		okC, cur = pcall(ns.ForeverCurrencyViews)
	end
	for _, e in ipairs(okC and type(cur) == "table" and cur or {}) do
		if e.unreadable then
			lines[#lines + 1] = c(DIM, ns:L("FREP_CUR_UNREAD_FMT"):format(e.id))
		elseif e.max then
			lines[#lines + 1] = c(TXT, ("%s: %d / %d"):format(e.name, e.qty, e.max))
		else
			lines[#lines + 1] = c(TXT, ("%s: %d"):format(e.name, e.qty))
		end
	end
	if not okC then
		lines[#lines + 1] = c(DIM, ns:L("FOV_ST_UNREADABLE"))
	end
	-- Groups.
	lines[#lines + 1] = " "
	lines[#lines + 1] = c(LAB, ns:L("FREP_HEAD_GROUPS"))
	local okR, groups, unread, others = false, nil, nil, nil
	if ns.ForeverRepViews then
		okR, groups, unread, others = pcall(ns.ForeverRepViews)
	end
	if not okR or type(groups) ~= "table" then
		lines[#lines + 1] = c(DIM, ns:L("FOV_ST_UNREADABLE"))
		groups, unread, others = {}, {}, {}
	end
	for _, g in ipairs(groups) do
		local prog = (g.have and g.need) and ("  %d / %d"):format(g.have, g.need) or ""
		lines[#lines + 1] = c(GOLD, g.name) .. "  " .. c(TXT, (g.rank or "?") .. prog)
		if g.next then
			lines[#lines + 1] = "   " .. c(TXT, ns:L("FREP_NEXT_FMT"):format(g.nextRank or "?", g.next))
				.. (g.measured and "" or (" " .. c(DIM, ns:L("FREP_GUIDE_TAG"))))
		else
			lines[#lines + 1] = "   " .. c(DIM, ns:L("FREP_NEXT_NONE"))
		end
		lines[#lines + 1] = "   " .. c(DIM, ns:L("FREP_HOW_FMT"):format(g.how or ""))
	end
	if type(unread) == "table" and #unread > 0 then
		lines[#lines + 1] = c(DIM, ns:L("FREP_UNREAD_FMT"):format(#unread))
	end
	-- The rest of the character's own reputation list.
	if type(others) == "table" and #others > 0 then
		lines[#lines + 1] = " "
		lines[#lines + 1] = c(LAB, ns:L("FREP_HEAD_OTHERS"))
		for _, o in ipairs(others) do
			lines[#lines + 1] = c(TXT, o.name) .. "  " .. c(DIM, o.rank or "?")
		end
	end
	lines[#lines + 1] = " "
	lines[#lines + 1] = c(DIM, ns:L("FREP_NOTE"))
	card.text:SetText(table.concat(lines, "\n"))
	card.child:SetHeight(math.max(10, (card.text:GetStringHeight() or 0) + 12))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

local function FillQuietPage(f, refresh)
	local card = f.pages.quiet.card
	if not card.view then
		return
	end
	card.view.Draw()
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

--- 23 Dec 2026: a setting changed somewhere else (the Settings window, "Switch this off", everything to recommended):
--- the switches on the open page follow. Not the other pages, and in a fight only the first two: they have no secure buttons.
function ns.ForeverSwitchesChanged()
	if not (win and win:IsShown()) then
		return
	end
	local p = win.page
	if p == "quiet" or p == "wiw" or ((p == "keys" or p == "profs" or p == "dungeons") and not (InCombatLockdown and InCombatLockdown())) then
		pcall(ns.ForeverOverviewFill, true)
	end
end

--- 21 Nov 2026 (Rob via sparring: a search hit on a switch opened the long list, "Dan moet ik eerst gaan scrollen naar
--- beneden en kijken waar staat hij ook weer"): open Quiet helpers on the group with row `i` of QUIET, bring that row into
--- view and let it light up. Next frame: the page is filled only after Show.
local function FocusQuietRow(i)
	ns.ShowForeverOverviewPage("quiet")
	local function go()
		local card = win and win.page == "quiet" and win.pages.quiet.card
		local it = card and card.view and card.itemOf[i]
		if not it then
			return
		end
		card.group, card.view.infoDef = card.groupOf[i] or card.group, it
		card.view.Draw()
		card.sf.UpdateThumb()
		ns.SettingsKit.ShowRow(card.view, it, card.sf)
		card.sf.UpdateThumb()
		-- The scroll range can still read 0 in the first frame: the thumb once more a moment later.
		if C_Timer and C_Timer.After then
			C_Timer.After(0.05, card.sf.UpdateThumb)
		end
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0, go)
	else
		go()
	end
end

--- 13 Dec 2026 (right-click "Switch this off", Modules/SwitchOffMenu.lua): a card switches off through the SAME Quiet
--- helpers row as the gear page, found by its title key, and "Show this setting" lands on that row.
function ns.FindForeverQuiet(titleKey)
	for i, q in ipairs(QUIET) do
		if q.title == titleKey and type(q.set) == "function" then
			return q, i
		end
	end
end

function ns.FocusForeverQuiet(titleKey)
	local _, i = ns.FindForeverQuiet(titleKey)
	if i then
		FocusQuietRow(i)
		return true
	end
	return false
end

--- 6 Dec 2026 (Rob via Sparring: "Ik kies voor optie A"): the Extras page. One row per optional thing (ForeverExtrasList
--- in ForeverClassQuests.lua): its name, what you get and what to do, where you stand, and "Help me with this" (only then
--- the card and the arrow start) or "Show the way" once it is on. The row build is What is what's (WiwRow).
local function FillExtrasPage(f, refresh)
	local card = f.pages.extras.card
	local list = {}
	if ns.ForeverExtrasList then
		local ok, l = pcall(ns.ForeverExtrasList)
		list = ok and type(l) == "table" and l or {}
	end
	local y = 0
	for i, e in ipairs(list) do
		local r = WiwRow(card, i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", card.child, "TOPLEFT", 0, -y)
		r.name:SetText(e.title or "?")
		r.body:SetText((e.body or "") .. "\n\n" .. (e.done and "|cff7fff7f" or "|cffffd100") .. (e.state or "") .. "|r")
		r.flash:Hide()
		if e.go and e.label then
			r.go:SetLabel(e.label)
			r.go:SetWidth(170) -- "Help me with this" does not fit What is what's 96 px
			-- WiwRow hooked the tooltip once; only its words change here (S.Tip again would stack hooks)
			r.go.tipTitle, r.go.tipBody = e.label, ns:L(e.on and "FCQ_EXTRA_TIP_GO" or "FCQ_EXTRA_TIP_HELP")
			r.go:SetScript("OnClick", function()
				e.go()
				ns.ForeverOverviewFill(true)
			end)
			r.go:Show()
		else
			r.go:Hide()
		end
		local h = 8 + (r.name:GetStringHeight() or 16) + 6 + (r.body:GetStringHeight() or 14) + 12
		r:SetHeight(h)
		r:Show()
		y = y + h + 2
	end
	if #list == 0 then
		local r = WiwRow(card, 1)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", card.child, "TOPLEFT", 0, 0)
		r.name:SetText(ns:L("FCQ_EXTRA_NONE"))
		r.body:SetText("")
		r.go:Hide()
		r.flash:Hide()
		r:SetHeight(32)
		r:Show()
		y = 32
	end
	for i = math.max(#list, 1) + 1, #card.rows do
		card.rows[i]:Hide()
	end
	card.child:SetHeight(math.max(10, y))
	if refresh then
		card.sf.UpdateThumb()
	else
		card.sf.Reset()
	end
end

--- Open What is what on one topic (a search hit): empty the search box, open the topic's group, bring the topic into view
--- and let it light up. A topic of another class (hidden) only opens the page.
local function FocusWiwTopic(id)
	local card = Build().pages.wiw.card
	if card.view then
		card.Pick(card.sel)
		for _, g in ipairs(WiwGroups(card)) do
			for _, d in ipairs(g.items) do
				if d.id == id then
					card.sel = g.header
				end
			end
		end
	end
	ns.ShowForeverOverviewPage("wiw")
	local function go()
		if not (card.view and win and win.page == "wiw" and card.defs[id]) then
			return
		end
		ns.SettingsKit.ShowRow(card.view, card.defs[id], card.sf)
		card.sf.UpdateThumb()
		-- The scroll range can still read 0 in the first frame: the thumb once more a moment later.
		if C_Timer and C_Timer.After then
			C_Timer.After(0.05, card.sf.UpdateThumb)
		end
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0, go)
	else
		go()
	end
end
ns.ForeverFocusWiwTopic = FocusWiwTopic -- the "Back" button (built earlier in this file) calls it

--------------------------------------------------------------------------------
-- 29 Nov 2026 (Rob via Sparring: "ik wil alles :)", with the advice "alleen in Do this now: hover = één zin, klik = What
-- is what op dat onderwerp"): a small "[?]" link after a Do this now line. A link at the end, not a coloured word inside
-- the sentence: the word sits elsewhere in every language, and the line itself already carries spell links.
--------------------------------------------------------------------------------
--- "|Hmhwiw:ID|h[?]|h" in the game's link blue, or nil for an unknown topic.
function ns.ForeverWiwLink(id)
	if not (WIW_BY_ID[id] and WiwReady(WIW_BY_ID[id])) then
		return nil
	end
	return ("|cff71d5ff|Hmhwiw:%s|h[?]|h|r"):format(id)
end

--- Hover on such a link: the topic's title and its first sentence. true = it was ours.
function ns.ForeverWiwLinkEnter(owner, link)
	local id = type(link) == "string" and link:match("^mhwiw:(%u+)$")
	if not (id and WIW_BY_ID[id] and GameTooltip) then
		return false
	end
	local body = ns:L("FWIW_" .. id .. "_B")
	local first = body:match("^(.-[%.!%?])%s") or body
	GameTooltip:SetOwner(owner, "ANCHOR_CURSOR")
	GameTooltip:SetText(ns:L("FWIW_" .. id .. "_T"), 1, 0.82, 0, 1, true)
	GameTooltip:AddLine(first, 1, 1, 1, true)
	GameTooltip:AddLine(ns:L("FWIW_LINK_HINT"), 0.6, 0.8, 1, true)
	GameTooltip:Show()
	return true
end

--- Click on such a link: What is what, on that topic. true = it was ours.
function ns.ForeverWiwLinkClick(link)
	local id = type(link) == "string" and link:match("^mhwiw:(%u+)$")
	if not (id and WIW_BY_ID[id]) then
		return false
	end
	backTo = nil -- you came from another window, not from a page of the overview
	FocusWiwTopic(id)
	return true
end

function ns.HideForeverOverview()
	if win then
		win:Hide()
	end
end

--- Open `page` from a button on page `from`: the Back button leads to `from` again (ForeverLevel60.lua, 31 Dec 2026).
function ns.ForeverOverviewOpenFrom(from, page)
	backTo = { page = from }
	ns.ShowForeverOverviewPage(page)
end

--- Refill when the overview shows `page` (ForeverMacros.lua calls this when your bags or spells change).
function ns.ForeverOverviewRefreshPage(page)
	if win and win:IsShown() and win.page == page then
		ns.ForeverOverviewFill(true)
	end
end

--- Open the overview's Find tab on one kind of place: "class", "prof", "weapon" or "shop", with an optional key
--- (a profession key, a weapon skill spell id, a shop key). The four old windows' open functions call this.
--- Called again for the same kind without a key while it is open = close (as those windows did).
function ns.ShowForeverFind(kind, key)
	local f = Build()
	if f:IsShown() and f.page == "find" and key == nil and f.find and f.find.kind == kind then
		f:Hide()
		return
	end
	if kind then
		-- A button elsewhere asks for one thing: show it in "What am I looking for?" (20 Nov 2026, layout D step 3).
		if type(ns.db) == "table" then
			ns.db.foreverFindMode = nil
		end
		local items = FindCatalog()
		local it = PickFind(f, items, kind, key)
		f.find = it and { kind = it.kind, key = it.key } or f.find
	end
	ns.ShowForeverOverviewPage("find")
end

--- The arrow to a city's inn: the "Route to <city>" button and the search bar's row go through here. When no arrow
--- comes, the line under the city's name says why, not only the chat (25 Dec 2026). skipHere (the search row): in that
--- town already = say so and set no arrow; the button still points to the inn. Returns true when the arrow is set.
function ns.ForeverCityArrow(key, skipHere)
	local f = Build()
	f.cityNote = nil
	local text
	if skipHere and ns.ForeverFindCities then
		for _, c in ipairs((ns.ForeverFindCities())) do
			if c.key == key and CityHere(c) then
				text = ns:L("FOV_FIND_CITY_HERE")
			end
		end
	end
	local went = false
	if not text then
		went = ns.ForeverCityGo ~= nil and ns.ForeverCityGo(key) == true
		if not went then
			-- Both texts are written to follow the chat prefix, so they start small: a capital here.
			text = ns:L(ns._mhWaypointYielded and "ARROW_FGUIDE_YIELD" or "FVEND_NO_WAYPOINT")
				:gsub("^[\1-\127\194-\244][\128-\191]*", ns.UTF8Upper)
		end
	end
	if text then
		f.cityNote = { key = key, text = text, at = GetTime and GetTime() or 0 }
	end
	ns.ForeverOverviewFill(true)
	return went
end

--- Open Find → "Which city?" on one city (search bar, 25 Dec 2026); route = also set the arrow to it.
function ns.ShowForeverCity(key, route)
	local f = Build()
	ns.db = ns.db or {}
	ns.db.foreverFindMode, ns.db.foreverFindCity = "city", key
	f.cityNote, f.findScrolled = nil, nil
	local box = f.pages.find.cat.search
	if (box:GetText() or "") ~= "" then
		box:SetText("") -- an old filter would hide the city in the left list
	end
	ns.ShowForeverOverviewPage("find")
	if route then
		ns.ForeverCityArrow(key, true)
	end
end

--------------------------------------------------------------------------------
-- Search (18 Nov 2026, step 1 of the search plan: docs/forever/ZOEKBALK_EN_VALUTA_2026-11-18.md). Everything the
-- overview can show, as rows for NavSearch.lua's matcher: tabs and pages, every Find item (class trainer,
-- professions, weapon skills, shops, In town), class quests, dungeons, macros, quiet helpers, tools and /mh commands.
-- A hit opens the tab or page where that thing is. Step 2 adds the places themselves with "Show the way".
--------------------------------------------------------------------------------
local searchCache, searchAt = nil, -100
-- The short words players type for the In town items (Rob's test, 18 Nov 2026, via sparring: "Wat ik wel niet kon is
-- zoeken op AH, een logische afkorting voor de [auction] house"). Same words as Midnight's Silvermoon pins
-- (NavSearch.lua SMC_WORDS). Only for things in the list (flight masters since 18 Nov 2026, so "fp" is here now).
local CITY_WORDS = {
	auction = "ah auction auctioneer auctionhouse",
	bank = "bank banker vault",
	mail = "mail mailbox post letter",
	inn = "inn innkeeper hearth hearthstone rest",
	-- 18 Nov 2026 (travel): the words players type for a crossing or a flight.
	transport = "travel zeppelin zep boat ship ferry tram portal skycutter dock tower",
	flight = "travel flight master fp taxi gryphon wind rider hippogryph bat fly",
	-- 21 Nov 2026 (Waylaid Crates).
	crates = "crate crates waylaid sealed shipping label favor merchant deliver trade fill bundle",
	-- 28 Nov 2026 (Craftsman's Writs).
	writs = "writ writs craftsman craftsmans order customer sealed journeyman expert artisan deliver trade",
}
-- Extra search words per extra (ForeverExtrasList key), on top of "extra optional" and its client name.
local EXTRA_WORDS = {
	sleepingbag = "sleeping bag cozy bag rest camp",
	-- 7 Dec 2026: the bags and the first mount
	knapsack = "bag bags slots explorer knapsack cortello riddle treasure",
	hyjalsatchel = "bag bags slots hyjal postal satchel clasp trinket mail",
	redbag = "bag bags slots red bag",
	firstmount = "mount riding ride horse first free",
}
local SEARCH_TTL = 15 -- seconds: NavSearch asks on every keystroke; the lists change only with level, bags or a zone

local function SearchRows()
	local now = GetTime and GetTime() or 0
	if searchCache and now - searchAt < SEARCH_TTL then
		return searchCache
	end
	local rows = {}
	-- label, keys, go, tier ("action"/"nav"/"content"), context, cat, order (places: rank by distance), match (the name
	-- to match on instead of the label)
	local function row(label, keys, go, tier, context, cat, order, match)
		if type(label) == "string" and label ~= "" and go then
			rows[#rows + 1] = { label, keys, go, tier, context, cat, order, match }
		end
	end
	local function page(p)
		return function()
			ns.ShowForeverOverviewPage(p)
		end
	end
	local tabWord = ns:L("FOV_SEARCH_CTX_TAB")

	-- Tabs and the pages inside them (Your class, Characters, the gear).
	local groupLabel = { gear = ns:L("FOV_LABEL_QUIET") }
	for _, t in ipairs(TABS) do
		local label = ns:L(t.key)
		if t.group then
			groupLabel[t.group] = label
		end
		local first = t.page or (t.group and GROUPS[t.group][1].page)
		row(label, "tab page " .. ns:L(t.tip), first and page(first), "nav", tabWord, "tab")
	end
	for g, list in pairs(GROUPS) do
		for _, p in ipairs(list) do
			row(ns:L(p.key), "tab page " .. ns:L(p.tip), page(p.page), "nav", groupLabel[g], "tab")
		end
	end
	row(ns:L("FOV_FIND_TEACHES"), "trainer train learn spells teaches cost", page("trainer"), "nav",
		ns:L("FOV_FIND_SEC_CLASS"), "tab")

	-- Find: every item of the left list, and (step 2) every place of it with its own "Show the way".
	local ok, items, dirText = pcall(FindCatalog)
	local wayWord = ns:L("FCQ_BTN")
	local head
	for _, it in ipairs(ok and type(items) == "table" and items or {}) do
		if it.head then
			head = it.head
		elseif it.kind then
			local kind, key = it.kind, it.key
			-- `goods` is a flag (true) on some shops, not a word: only strings go into the keywords (offline test, 18 Nov).
			local function w(v)
				return type(v) == "string" and v or ""
			end
			local keys = "find where " .. w(it.english) .. " " .. w(it.goods) .. " " .. w(it.svc) .. " " .. w(it.key)
				.. " " .. (it.svc and CITY_WORDS[it.svc] or "")
			if kind == "class" then
				keys = keys .. " class trainer train spells learn"
			elseif kind == "prof" then
				keys = keys .. " profession trainer"
			elseif kind == "weapon" then
				keys = keys .. " weapon skill master"
			end
			local function openItem()
				local f = Build()
				if type(ns.db) == "table" then
					ns.db.foreverFindMode = nil -- 25 Dec 2026: else the tab stayed on "Which city?" and hid what you asked for
				end
				f.find = { kind = kind, key = key }
				ns.ShowForeverOverviewPage("find")
			end
			row(it.name, keys, openItem, "nav", head, "find")
			-- Step 2 (18 Nov 2026): the places themselves. A hit opens Find on that item (so you see the list and the
			-- way there) and sets the arrow, as the row's "Show the way" button does. Content tier: typing "mining" shows
			-- the Mining item before thirty trainers.
			local okP, places = pcall(FindPlaces, it, dirText)
			-- FindPlaces lists nearest first; that rank goes along, so "bank" shows the nearest banker first.
			-- Rares (18 Nov 2026): their own kind for "@rare", and the "why" line is searchable ("pet", "recipe" …).
			local isRare = kind == "rare"
			for rank, p in ipairs(okP and type(places) == "table" and places or {}) do
				if p.go and type(p.name) == "string" then
					local go = p.go
					local extra = isRare and (" rare elite " .. (type(p.why) == "string" and p.why or "")) or ""
					row(p.name, keys .. " " .. (it.name or "") .. " way route arrow place" .. extra, function()
						openItem()
						go()
					end, "content", (it.name or "") .. " · " .. (p.info or "") .. " · " .. wayWord,
						isRare and "rare" or "place", rank)
				end
			end
		end
	end

	-- Cities (25 Dec 2026, Rob via Sparring 25-12, dictated: "Ik tik bovenin Okrimai en dan vind ik niet in eerste
	-- instantie de route naar Okrimai"): every place of "Which city?" gives "Route to <city>" first (matched on the city's
	-- name, so above the places in it) and the city itself under it.
	if ns.ForeverFindCities then
		local okC, cities = pcall(ns.ForeverFindCities)
		local fmt = ns:L("FOV_FIND_CITY_ROUTE_FMT")
		local routeWords = "route to " .. fmt:gsub("%%s", " ") .. " "
		for rank, c in ipairs(okC and type(cities) == "table" and cities or {}) do
			local key = c.key
			if type(c.name) == "string" and c.name ~= "" then
				local words = (c.inn and c.inn.town or "") .. " " .. (c.zone or "")
				local where = c.zone and (c.zone .. " · ") or ""
				row(fmt:format(c.name), routeWords .. words, function()
					ns.ShowForeverCity(key, true)
				end, "action",
					where .. (CityHere(c) and ns:L("FOV_FIND_CITY_HERE") or wayWord), "place", rank, c.name)
				row(c.name, "city town " .. words, function()
					ns.ShowForeverCity(key)
				end, "nav",
					where .. ns:L("FOV_FIND_MODE_CITY"), "find", rank, c.name)
			end
		end
	end

	-- Class quests (your class only, as the page shows them).
	if ns.ForeverClassQuestList then
		local okQ, list = pcall(ns.ForeverClassQuestList)
		for _, e in ipairs(okQ and type(list) == "table" and list or {}) do
			local ctx = ns:L("FOV_TAB_CQ") .. (e.level and (" · " .. ns:L("FOV_LEVEL_FMT"):format(e.level)) or "")
			row(e.chain, "class quest " .. (e.npc or "") .. " " .. (e.zone or ""), page("cq"), "content", ctx, "quest")
			-- Step 2: the next step's place, with the arrow (the page's own "Show the way").
			if e.go and e.zone and e.state ~= "done" then -- the page's own rule (FillClassQuestPage)
				local go = e.go
				row(e.chain, "class quest way route arrow place " .. (e.npc or "") .. " " .. (e.zone or ""), function()
					ns.ShowForeverOverviewPage("cq")
					go()
				end, "content", ((e.npc and (e.npc .. ", ") or "") .. (e.zone or "")) .. " · " .. wayWord, "quest")
			end
		end
	end

	-- Extras (7 Dec 2026, Rob via Sparring 07-12: "Ja dat mag gebouwd worden"): one row per optional thing, by the
	-- client's own name; a hit opens the Extras page. A new extra comes along by itself ("extra optional"); its own words
	-- go into EXTRA_WORDS.
	if ns.ForeverExtrasList then
		local okE, list = pcall(ns.ForeverExtrasList)
		for _, e in ipairs(okE and type(list) == "table" and list or {}) do
			row(e.title, "extra optional " .. (EXTRA_WORDS[e.key] or ""), page("extras"), "content",
				ns:L("FOV_TAB_EXTRAS"), "tab")
		end
	end

	-- Dungeons.
	if ns.ForeverDungeonList then
		local okD, list = pcall(ns.ForeverDungeonList)
		for _, d in ipairs(okD and type(list) == "table" and list or {}) do
			local lv = (d.min and d.max) and (" · %d-%d"):format(d.min, d.max) or ""
			-- 12 dec 2026 (checkup F8): each of a dungeon's hits ends in its own short word (the tab / Way / the guide),
			-- so the three rows with the same name can be told apart.
			row(d.name, "dungeon instance group", page("dungeons"), "content",
				(d.zone or "") .. lv .. " · " .. ns:L("FOV_TAB_DUNG"), "dungeon")
			-- Step 2: the entrance, with the arrow - not for a dungeon only the other side can reach (the page shows no
			-- Way button there either).
			if d.go and not d.sideLocked then
				local go = d.go
				row(d.name, "dungeon instance entrance way route arrow place", function()
					ns.ShowForeverOverviewPage("dungeons")
					go()
				end, "content", (d.zone or "") .. lv .. " · " .. wayWord, "dungeon")
			end
		end
	end

	-- Boss guide (11 Dec 2026, Rob via Sparring 11-12: "we hebben een zoekbalk, dus ik zoek gewoon even op die naam, maar
	-- dan krijg ik helemaal niks. Ik vind dat we ook de bosses en dat soort dingen allemaal moeten kunnen vinden in de
	-- zoekbalk."): every dungeon and raid with a guide page, and every boss in it (the name on his name plate in your
	-- language, plus the English name as a search word). A boss hit opens the guide on him, marked and scrolled to.
	if ns.ShowForeverDungeonGuide then
		local guideWord = ns:L("FDG_TITLE")
		local raidWord = ns:L("FDG_RAIDS_HEAD")
		if ns.ForeverGuidePlaces then
			local okG, list = pcall(ns.ForeverGuidePlaces)
			for _, p in ipairs(okG and type(list) == "table" and list or {}) do
				local map = p.map
				row(p.name, "boss bosses guide encounter " .. (p.raid and "raid " or "dungeon instance ") .. (p.english or ""),
					function()
						ns.ShowForeverDungeonGuide(map)
					end, "content", (p.raid and (raidWord .. " · ") or "") .. guideWord, p.raid and "raid" or "dungeon")
			end
		end
		if ns.ForeverGuideBosses then
			local okB, list = pcall(ns.ForeverGuideBosses)
			for _, b in ipairs(okB and type(list) == "table" and list or {}) do
				local map, boss = b.map, b.boss
				row(b.name, "boss guide encounter " .. (b.raid and "raid " or "dungeon ") .. (b.english or "") .. " "
					.. (b.place or ""), function()
					-- 21 Dec 2026 (Rob: "eigenlijk verwachte ik een los venster met alleen Taragaman"): a boss hit opens
					-- his small card; its button opens the big guide on him. Places and items keep the big guide.
					if not (ns.ShowForeverBossCard and ns.ShowForeverBossCard(map, boss)) then
						ns.ShowForeverDungeonGuide(map, boss)
					end
				end, "content", (b.place or "") .. " · " .. guideWord, "boss")
			end
		end
		-- The guide's items worth knowing (same "whole kind" round): an item hit opens that dungeon's page, marked and
		-- scrolled to the item (12 Dec 2026, checkup F7).
		if ns.ForeverGuideLoot then
			local okL, list = pcall(ns.ForeverGuideLoot)
			for _, l in ipairs(okL and type(list) == "table" and list or {}) do
				local map, item = l.map, l.item
				row(l.name, "item loot drop gear guide " .. (l.place or ""), function()
					ns.ShowForeverDungeonGuide(map, nil, item)
				end, "content", (l.place or "") .. " · " .. guideWord, "item")
			end
		end
	end

	-- Macros (Keys & macros).
	if ns.ForeverMacroViews then
		local okM, list = pcall(ns.ForeverMacroViews)
		for _, m in ipairs(okM and type(list) == "table" and list or {}) do
			if not m.header then
				row(m.title, "macro key " .. (m.info or ""), page("keys"), "content", ns:L("FOV_TAB_KEYS"), "macro")
			end
		end
	end

	-- Reputations and currencies (18 Nov 2026): each group and coin by the client's own name → the rep page.
	local repLabel = ns:L("FOV_SUB_REP")
	if ns.ForeverRepViews then
		local okG, groups, _, others = pcall(ns.ForeverRepViews)
		if okG then
			for _, list in ipairs({ groups or {}, others or {} }) do
				for _, g in ipairs(list) do
					row(g.name, "reputation rep faction standing " .. (g.rank or ""), page("rep"), "content",
						repLabel .. " · " .. (g.rank or ""), "rep")
				end
			end
		end
	end
	if ns.ForeverCurrencyViews then
		local okC, cur = pcall(ns.ForeverCurrencyViews)
		for _, e in ipairs(okC and type(cur) == "table" and cur or {}) do
			if e.name then
				row(e.name, "currency coin money points", page("rep"), "content", repLabel, "currency")
			end
		end
	end

	-- Quiet helpers (the gear): every switch by its own name.
	for i, q in ipairs(QUIET) do
		if q.action then
			-- A door (the rank choice window): the search opens the window itself. Its search words hold the client's
			-- rank word and "rank" in every language (FRANK_CHOOSE_KEYS).
			row(ns:L(q.title), "setting window open " .. (q.keys and ns:L(q.keys) or "") .. " " .. ns:L(q.tip), q.fn,
				"nav", ns:L("FOV_SUB_QUIET"), "setting")
		elseif q.title then
			-- 21 Nov 2026: a hit scrolls to the switch itself and lights it up (FocusQuietRow).
			row(ns:L(q.title), "setting switch on off " .. (q.words or "") .. " " .. (q.tip and ns:L(q.tip) or ""),
				function()
					FocusQuietRow(i)
				end, "nav", ns:L("FOV_SUB_QUIET"), "setting")
		end
	end

	-- Winter Veil (19 Dec 2026, Rob via Sparring 19-12, letterlijk: "Ja, en we moeten het kunnen vinden, natuurlijk, als
	-- ik het in de zoekbalk zet en zoek op winter veil"): the window, all year. Outside the feast the hit says so and the
	-- window itself explains (FWV_WIN_SUB_OFF). Search words: English + the client's own names in the player's language,
	-- taken from our own measured texts (title = the holiday name, intro = Greatfather Winter + Smokywood Pastures, the
	-- Greench step), so no separate word list has to be kept per language.
	if ns.ForeverWinterVeilOpen then
		local okA, on = pcall(ns.ForeverWinterVeilActive or function() return false end)
		row(ns:L("FWV_WIN_TITLE"), "holiday event feast winter veil winterveil christmas xmas greatfather smokywood greench "
			.. "metzen presents gifts tree " .. ns:L("FWV_WIN_TITLE") .. " " .. ns:L("FWV_WIN_INTRO") .. " " .. ns:L("FWV_GREENCH"),
			ns.ForeverWinterVeilOpen, "nav", ns:L((okA and on) and "FWV_OPEN_BTN" or "FWV_SEARCH_OFF"), "tool")
	end

	-- Tools (the gear → Tools): the same list as that page.
	local tools = {}
	if ns.ToolsLaunchpadVisible then
		local okT, l = pcall(ns.ToolsLaunchpadVisible, TOOLS_ON_TABS)
		tools = okT and type(l) == "table" and l or {}
	end
	for _, t in ipairs(TOOL_EXTRAS) do
		tools[#tools + 1] = t
	end
	for _, t in ipairs(tools) do
		if t.nameKey and t.open then
			row(ns:L(t.nameKey), "tool window " .. (t.descKey and ns:L(t.descKey) or "") .. " " .. (t.slash or ""),
				t.open, "nav", ns:L("FOV_SUB_TOOLS"), "tool")
		end
	end

	-- What is what (28 Nov 2026): every topic by its title and its own search words; a hit opens the page on it.
	for _, t in ipairs(WIW_TOPICS) do
		local id = t.id
		if WiwReady(t) and WiwForMe(t) then
			row(ns:L("FWIW_" .. id .. "_T"), "what is info explain " .. WiwWords(t), function()
				-- 29 Nov 2026: a search hit is a jump too; "Back" returns to the page you searched from.
				local ff = Build()
				backTo = (ff:IsShown() and ff.page ~= "wiw") and { page = ff.page } or nil
				FocusWiwTopic(id)
			end, "content", ns:L("FOV_SUB_WIW"), "tab")
		end
	end

	-- /mh commands (the same "is it for this player" rule as the Commands page).
	for _, group in ipairs(ns.MH_COMMANDS or {}) do
		for _, item in ipairs(group.items or {}) do
			local cmd = item.cmd
			if type(cmd) == "string" and cmd ~= "" and (not ns.CommandItemShown or ns.CommandItemShown(item)) then
				local sub = cmd:match("^/mh%s+(.+)$") or ""
				-- 19 Dec 2026: + the command's own player words (CommandList.lua `words`); before, this bar never saw them.
				row(item.descKey and ns:L(item.descKey) or cmd, "command slash " .. cmd .. " " .. (item.words or ""), function()
					if SlashCmdList and SlashCmdList["MIDNIGHTHELPER"] then
						SlashCmdList["MIDNIGHTHELPER"](sub)
					end
				end, "content", cmd, "command")
			end
		end
	end

	searchCache, searchAt = rows, now
	return rows
end

--- NavSearch.lua calls this in Forever with its own `add` (label, keys, go, tier, context, cat) and the tier values.
function ns.ForeverSearchIndex(add, tiers)
	for _, r in ipairs(SearchRows()) do
		add(r[1], r[2], r[3], tiers[r[4]] or tiers.nav, r[5], r[6], r[7], r[8])
	end
end

--- Forget the cached list (offline test; a level-up or a new profession changes it).
function ns.ForeverSearchReset()
	searchCache = nil
end

--- When the direction changes (ForeverHowToPlay.lua calls this): refill if the overview is open.
function ns.ForeverOverviewRefresh()
	if win and win:IsShown() then
		ns.ForeverOverviewFill()
	end
end

--- Layout D: the tab column on the right. Each tab in order; the open group's sub-tabs indented under its tab; the gear
--- group (Quiet helpers, Tools, Commands) at the bottom of the column while it is open. The centred page name says
--- where you are (the sub-tab's name inside a group).
local function RelayoutTabs(f, group)
	local x = W - 16 - VTAB_W
	local y = TOP_Y
	local name
	-- 12 dec 2026 (checkup F11): measured 584 of 600 px with 8 tabs and 4 sub-tabs; one more tab or sub-tab ran under the
	-- window's edge. Count what will show; when the column would pass H - 16, every step and button shrinks by the same
	-- factor (never below 70%).
	local need = 0
	for _, b in ipairs(f.tabs) do
		need = need + VTAB_STEP
		local row = b.group and b.group == group and f.subRows[b.group]
		need = need + #(row and row.btns or {}) * VSUB_STEP
	end
	if group == "gear" and f.subRows.gear then
		need = need + #(f.subRows.gear.btns or {}) * VSUB_STEP
	end
	local room = (f:GetHeight() or H) - 16 + TOP_Y
	local k = (need > room and need > 0) and math.max(0.7, room / need) or 1
	local function place(b, inset, h, step)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", f, "TOPLEFT", x + inset, y)
		if b.SetHeight then
			b:SetHeight(math.floor(h * k + 0.5))
		end
		b:Show()
		y = y - step * k
		return b
	end
	for _, b in ipairs(f.tabs) do
		place(b, 0, VTAB_H, VTAB_STEP)
		local active = b.page == f.page or (b.group ~= nil and b.group == group)
		b:SetActive(active)
		if active then
			name = ns:L(b.labelKey)
		end
		local row = b.group and f.subRows[b.group]
		for _, sb in ipairs(row and row.btns or {}) do
			if b.group == group then
				place(sb, VSUB_IN, VSUB_H, VSUB_STEP)
				sb:SetActive(sb.page == f.page)
				if sb.page == f.page then
					name = ns:L(sb.labelKey)
				end
			else
				sb:Hide()
			end
		end
	end
	local gearRow = f.subRows.gear
	for _, sb in ipairs(gearRow and gearRow.btns or {}) do
		if group == "gear" then
			place(sb, VSUB_IN, VSUB_H, VSUB_STEP)
			sb:SetActive(sb.page == f.page)
			if sb.page == f.page then
				name = ns:L(sb.labelKey)
			end
		else
			sb:Hide()
		end
	end
	if f.pageName then
		f.pageName:SetText(name and ns.UTF8Upper(name) or "")
	end
end

--- Redraw only when the window is open (MoveMode.lua calls this when Move goes on/off: the Tools button follows).
function ns.ForeverOverviewRefreshIfShown()
	local w = rawget(_G, "MidnightHelperForeverOverview")
	if w and w:IsShown() then
		pcall(ns.ForeverOverviewFill, true)
	end
end

--- 12 Dec 2026 (Rob via Sparring 12-12: "ik heb de tas gewisseld maar dt blijft in het scherm staan, kan dat dynamisch
--- worden geupdate ??"): ForeverDoNow.lua calls this after every update (bags, gear, spells, skills, level, quests).
--- The Now page redraws only when its Do this now lines changed, never in a fight (the next update after it catches up).
--- /mh donow why prints the decision (ns.ForeverOverviewNowWhy).
function ns.ForeverOverviewNowChanged(sig)
	local t = date and date("%H:%M:%S") or "?"
	if not (win and win:IsShown()) then
		nowWhy = t .. " overview closed: nothing to redraw"
		return
	end
	if win.page ~= "now" then
		nowWhy = t .. " another page is open (" .. tostring(win.page) .. ")"
		return
	end
	if sig == nowSig then
		nowWhy = t .. " the lines did not change"
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		nowWhy = t .. " lines changed, but in a fight: redraw after the fight"
		return
	end
	pcall(ns.ForeverOverviewFill, true)
	nowWhy = t .. " lines changed: Now page redrawn"
end

function ns.ForeverOverviewNowWhy()
	return nowWhy
end

function ns.ForeverOverviewFill(refresh)
	local f = Build()
	local r, g, b = Accent()
	f.nowAccent:SetColorTexture(r, g, b, 0.9)
	local level = UnitLevel and UnitLevel("player") or 1
	FillLeft(f, level)

	-- Show the open page and mark its tab.
	for key, p in pairs(f.pages) do
		p:SetShown(key == f.page)
	end
	local group = PAGE_GROUP[f.page]
	if group then
		f.lastInGroup[group] = f.page
	end
	if NEW_LAYOUT then
		RelayoutTabs(f, group)
		for _, row in pairs(f.subRows) do
			row:Hide() -- its buttons live in the column now
		end
	else
		for _, b in ipairs(f.tabs) do
			if b.page or b.group then
				b:SetActive(b.page == f.page or (b.group ~= nil and b.group == group))
			end
		end
		for g, row in pairs(f.subRows) do
			row:SetShown(g == group)
			for _, b in ipairs(row.btns) do
				b:SetActive(b.page == f.page)
			end
		end
	end
	f.gear:SetActive(group == "gear")
	-- "Back" only while a jump brought you here from another page.
	if f.backBtn then
		local show = backTo ~= nil and backTo.page ~= f.page and f.pages[backTo.page] ~= nil
		if show then
			f.backBtn.tipBody = ns:L("FOV_TIP_BACK_FMT"):format(ns:L(PAGE_LABEL[backTo.page] or "FOV_TAB_NOW"))
		end
		f.backBtn:SetShown(show)
		f.talentsBtn:SetShown(f.page == "now" and not show)
	end
	if f.page == "find" then
		FillFindPage(f, refresh)
		return f
	elseif f.page == "keys" then
		FillKeysPage(f, refresh)
		return f
	elseif f.page == "profs" then
		FillProfsPage(f, refresh)
		return f
	elseif f.page == "dungeons" then
		FillDungeonsPage(f, refresh)
		return f
	elseif f.page == "chars" then
		FillCharsPage(f, refresh)
		return f
	elseif f.page == "week" then
		FillWeekPage(f, refresh)
		return f
	elseif f.page == "rep" then
		FillRepPage(f, refresh)
		return f
	elseif f.page == "l60" then
		if ns.FillForeverLevel60Page and f.pages.l60.card then
			ns.FillForeverLevel60Page(f.pages.l60, refresh)
		end
		return f
	elseif f.page == "quiet" then
		FillQuietPage(f, refresh)
		return f
	elseif f.page == "tools" then
		FillCardPage(f.pages.tools.card, refresh)
		return f
	elseif f.page == "cmds" then
		FillCardPage(f.pages.cmds.card, refresh)
		return f
	elseif f.page == "wiw" then
		FillCardPage(f.pages.wiw.card, refresh)
		return f
	elseif f.page == "faq" then
		FillFaqPage(f)
		return f
	elseif f.page == "extras" then
		FillExtrasPage(f, refresh)
		return f
	elseif f.page == "cq" then
		FillClassQuestPage(f, level)
		return f
	elseif f.page == "play" then
		FillPlayPage(f)
		return f
	elseif f.page == "talents" then
		FillTalentsPage(f, refresh)
		return f
	elseif f.page == "trainer" then
		FillTrainerPage(f, level, refresh)
		return f
	elseif f.page == "camp" then
		FillCampPage(f, refresh)
		return f
	elseif f.page == "legacy" then
		FillLegacyPage(f, refresh)
		return f
	end

	local items = NowItems()
	local up = Upcoming(6)
	FillNow(f, items, up)

	-- Coming up (the next trainer spells, next 6 levels). Hover an icon: the spell's own tooltip.
	for i, row in ipairs(f.soon.rows) do
		local e = up[i]
		if e then
			row.icon.tex:SetTexture(SpellIcon(e.id))
			row.icon.tipSpell = e.id
			row.icon:Show()
			if row.hover then
				row.hover.tipSpell = e.id
			end
			row.name:SetText(e.name)
			-- A name with the game's tooltip looks like a link (S.LINK, 19 Nov 2026).
			local lc = S.LINK or A.text
			row.name:SetTextColor(lc[1], lc[2], lc[3])
			row.level:SetText(ns:L("FOV_LEVEL_FMT"):format(e.l) .. (e.rank and (" · " .. e.rank) or ""))
		else
			row.icon:Hide()
			row.icon.tipSpell = nil
			if row.hover then
				row.hover.tipSpell = nil
			end
			row.name:SetText(i == 1 and ns:L("FOV_SOON_NONE") or "")
			row.name:SetTextColor(A.text[1], A.text[2], A.text[3])
			row.level:SetText("")
		end
	end

	FillWeek(f)

	-- Your path: now, then the levels that bring trainer spells (up to 3 more nodes within 6 levels).
	f.path.label:SetText(ns:L("FOV_PATH_FMT"):format(level, level + 6))
	local byLevel, levels = {}, {}
	for _, e in ipairs(up) do
		if not byLevel[e.l] then
			byLevel[e.l] = {}
			levels[#levels + 1] = e.l
		end
		table.insert(byLevel[e.l], e)
	end
	local nodes = { { l = level, now = true } }
	for _, l in ipairs(levels) do
		if #nodes < PATH_NODES then
			nodes[#nodes + 1] = { l = l, list = byLevel[l] }
		end
	end
	for i, n in ipairs(f.path.nodes) do
		local d = nodes[i]
		local parts = { n.ring, n.dot, n.num, n.icon, n.name, n.sub, n.hover, n.textHover, n.iconBtn }
		if d then
			for _, t in ipairs(parts) do
				t:Show()
			end
			n.num:SetText(tostring(d.l))
			n.name:ClearAllPoints()
			if d.now then
				n.ring:SetColorTexture(r, g, b, 1)
				n.num:SetTextColor(r, g, b)
				n.icon:Hide()
				n.iconBtn:Hide()
				n.icon.tipSpell = nil
				n.name:SetPoint("TOPLEFT", n.ring, "BOTTOMLEFT", 0, -12)
				n.name:SetText(ns:L("FOV_PATH_NOW"))
				local main = MainItem(items)
				n.sub:SetText(main and main.title or ns:L("FOV_ALL_DONE"))
				n.hover.tipTitle = ns:L("FOV_LEVEL_FMT"):format(d.l)
				n.hover.tipBody = ns:L("FOV_TIP_NODE_NOW")
				-- The cut-off line ("You have 1 unused Leg…") in full, in the tooltip.
				n.textHover.tipTitle = ns:L("FOV_PATH_NOW")
				n.textHover.tipBody = (main and main.title or ns:L("FOV_ALL_DONE")) .. "|n|n" .. ns:L("FOV_TIP_NODE_NOW")
					.. (main and main.advice and ("|n|n" .. main.advice) or "")
				n.textHover.page = nil
				-- 16 Dec 2026 (Rob: "Kunnen we dat hier ook klikbaar maken"): unused Legacy Points → a secure click on
				-- Blizzard's own Legacy button over the ring and the text (ForeverLegacy.lua); otherwise it lets go.
				if ns.ForeverLegacyClickFollow then
					if main and main.kind == "legacy" then
						ns.ForeverLegacyClickFollow({ n.ring, n.textHover }, f, n.textHover.tipTitle, n.textHover.tipBody)
					else
						ns.ForeverLegacyClickFollow(nil)
					end
				end
			else
				n.ring:SetColorTexture(A.later[1], A.later[2], A.later[3], 1)
				n.num:SetTextColor(A.text[1], A.text[2], A.text[3])
				n.icon.tex:SetTexture(SpellIcon(d.list[1].id))
				n.icon.tipSpell = d.list[1].id
				n.name:SetPoint("TOPLEFT", n.icon, "TOPRIGHT", 8, 2)
				n.name:SetText(d.list[1].name)
				n.sub:SetText(#d.list > 1 and ns:L("FOV_PATH_MORE_FMT"):format(#d.list - 1) or ns:L("FOV_PATH_NEW"))
				local names = {}
				for _, e in ipairs(d.list) do
					names[#names + 1] = e.rank and (e.name .. " (" .. e.rank .. ")") or e.name
				end
				n.hover.tipTitle = ns:L("FOV_LEVEL_FMT"):format(d.l)
				-- One spell per line (16 Dec 2026): a list of 9 in one sentence was hard to read.
				local list = "|n" .. table.concat(names, "|n")
				n.hover.tipBody = ns:L("FOV_TIP_NODE_FMT"):format(list) .. "|n|n" .. ns:L("FOV_TIP_NODE_CLICK")
				n.textHover.tipTitle = n.hover.tipTitle
				n.textHover.tipBody = n.hover.tipBody
				n.textHover.page = "trainer"
				-- The icon button: the game's own spell tooltip, our "click" line under it.
				n.iconBtn.tipSpell = d.list[1].id
				n.iconBtn.tipBody = ns:L("FOV_TIP_NODE_CLICK")
				n.iconBtn.page = "trainer"
			end
		else
			for _, t in ipairs(parts) do
				t:Hide()
			end
		end
	end
	local chipCol = { { r, g, b }, A.later }
	for i, c in ipairs(f.path.chips) do
		local col = chipCol[i]
		c:SetColor(col[1], col[2], col[3])
	end
	return f
end

function ns.ToggleForeverOverview()
	local f = Build()
	if f:IsShown() then
		f:Hide()
	else
		f:Show()
	end
end
