local _, ns = ...

--[[
	Midnight Helper — Questions (FAQ) tab, Midnight and Forever.

	12 Dec 2026, Rob via Sparring 12-12: "Tab in het MH-venster". The questions are the list Rob approved the same day
	("Gied" = goed; C:\Users\RobHu\Tools\verhuizing\FAQ_concept_12-12.md, English is the source). Every command and
	button name in an answer was measured in the code before it went in (docs/NEXT_SESSION.md, 12 Dec, FAQ).
	The numbers below are the numbers of that list and of the site's /faq/, so both can be kept the same.

	A question is a button: click = the answer folds open under it, click again = it folds shut. The Discord link
	sits at the top in a box you can copy from (the game cannot open a web link).

	One builder (ns.FaqBuild) for both windows: Midnight's main window tab (ns.BuildFaqPanel) and Forever's overview
	tab (ForeverOverview.lua BuildFaqPage), each with its own fonts.
]]

local DISCORD_URL = "https://discord.gg/kBHaHcsASQ" -- the same link /mh report prints (SupportReport.lua)
ns.FAQ_DISCORD_URL = DISCORD_URL

-- game: "midnight" / "forever" = shown only there. split = the answer has a Forever variant "FAQ_A<n>_F".
local ITEMS = {
	{ sec = "FAQ_SEC_START" },
	{ n = 1 }, { n = 2 }, { n = 3 }, { n = 4 }, { n = 5 }, { n = 6 }, { n = 7, split = true },
	{ sec = "FAQ_SEC_MIDNIGHT", game = "midnight" },
	{ n = 8, game = "midnight" }, { n = 9, game = "midnight" },
	{ sec = "FAQ_SEC_FOREVER", game = "forever" },
	{ n = 11, game = "forever" }, { n = 12, game = "forever" }, { n = 13, game = "forever" },
	{ sec = "FAQ_SEC_SETTINGS" },
	{ n = 10, split = true }, { n = 14, split = true }, { n = 15 }, { n = 16, split = true }, { n = 17 },
	{ n = 18, game = "midnight" }, { n = 19, split = true },
	{ sec = "FAQ_SEC_PROBLEMS" },
	{ n = 20 }, { n = 21 }, { n = 22 }, { n = 23 },
	{ sec = "FAQ_SEC_OTHER" },
	{ n = 24 }, { n = 25 }, { n = 26 },
}

local function Shown(item)
	if item.game == "midnight" then
		return not ns.IS_FOREVER
	elseif item.game == "forever" then
		return ns.IS_FOREVER and true or false
	end
	return true
end

local function AnswerKey(item)
	if item.split and ns.IS_FOREVER then
		return "FAQ_A" .. item.n .. "_F"
	end
	return "FAQ_A" .. item.n
end

--- The questions this client shows, in order (also for the offline count and for a future search index).
function ns.FaqVisibleItems()
	local out = {}
	for _, item in ipairs(ITEMS) do
		if Shown(item) then
			out[#out + 1] = item
		end
	end
	return out
end

--- Build the list into `child` (a scroll child). opts:
---   text(parent, kind) -> FontString   kind = "intro" | "head" | "q" | "a"
---   onHeight(h)                         called after every layout with the new height
--- @return table faq  with :Layout(width) and :Refresh() (texts again, e.g. after a language change)
function ns.FaqBuild(child, opts)
	local faq = { rows = {}, width = 400 }
	local text = opts.text

	faq.intro = text(child, "intro")
	faq.intro:SetJustifyH("LEFT")

	-- The Discord link: a read-only box, click = all selected for Ctrl+C.
	faq.linkLabel = text(child, "a")
	faq.link = CreateFrame("EditBox", nil, child, "InputBoxTemplate")
	faq.link:SetAutoFocus(false)
	faq.link:SetSize(260, 20)
	faq.link:SetText(DISCORD_URL)
	faq.link:SetCursorPosition(0)
	faq.link:SetScript("OnEditFocusGained", function(self)
		self:HighlightText()
	end)
	faq.link:SetScript("OnTextChanged", function(self, userInput)
		if userInput then
			self:SetText(DISCORD_URL)
			self:HighlightText()
		end
	end)
	faq.link:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
	end)
	faq.link:SetScript("OnEnterPressed", function(self)
		self:ClearFocus()
	end)

	for _, item in ipairs(ns.FaqVisibleItems()) do
		local row = { item = item }
		if item.sec then
			row.head = text(child, "head")
			row.head:SetJustifyH("LEFT")
		else
			row.btn = CreateFrame("Button", nil, child)
			row.btn:SetHeight(20)
			row.q = text(row.btn, "q")
			row.q:SetPoint("TOPLEFT", 4, -3)
			row.q:SetJustifyH("LEFT")
			row.hl = row.btn:CreateTexture(nil, "BACKGROUND")
			row.hl:SetAllPoints()
			row.hl:SetColorTexture(1, 1, 1, 0.06)
			row.hl:Hide()
			row.btn:SetScript("OnEnter", function()
				row.hl:Show()
			end)
			row.btn:SetScript("OnLeave", function()
				row.hl:Hide()
			end)
			row.btn:SetScript("OnClick", function()
				row.open = not row.open
				faq:Refresh()
			end)
			row.a = text(child, "a")
			row.a:SetJustifyH("LEFT")
			row.a:Hide()
		end
		faq.rows[#faq.rows + 1] = row
	end

	function faq:Refresh()
		self.intro:SetText(ns:L("FAQ_INTRO"))
		self.linkLabel:SetText(ns:L("FAQ_DISCORD"))
		for _, row in ipairs(self.rows) do
			if row.head then
				row.head:SetText(ns:L(row.item.sec))
			else
				-- "+" closed, "-" open: plain ASCII, our fonts have no arrow glyphs everywhere.
				row.q:SetText((row.open and "-  " or "+  ") .. ns:L("FAQ_Q" .. row.item.n))
				row.a:SetText(ns:L(AnswerKey(row.item)))
			end
		end
		self:Layout(self.width)
	end

	function faq:Layout(width)
		width = (width and width > 50) and width or self.width
		self.width = width
		local y = 4
		local function Place(region, x, h)
			region:ClearAllPoints()
			region:SetPoint("TOPLEFT", child, "TOPLEFT", x, -y)
			y = y + h
		end
		self.intro:SetWidth(width - 8)
		Place(self.intro, 4, self.intro:GetStringHeight() + 8)
		self.linkLabel:SetWidth(width - 280)
		Place(self.linkLabel, 4, 0)
		self.link:ClearAllPoints()
		self.link:SetPoint("LEFT", self.linkLabel, "LEFT", math.min(width - 270, self.linkLabel:GetStringWidth() + 14), 0)
		y = y + math.max(22, self.linkLabel:GetStringHeight()) + 10
		for _, row in ipairs(self.rows) do
			if row.head then
				row.head:SetWidth(width - 8)
				y = y + 8
				Place(row.head, 4, row.head:GetStringHeight() + 6)
			else
				row.btn:SetWidth(width)
				row.q:SetWidth(width - 10)
				local qh = row.q:GetStringHeight() + 6
				row.btn:SetHeight(qh)
				Place(row.btn, 0, qh + 2)
				if row.open then
					row.a:SetWidth(width - 28)
					row.a:Show()
					Place(row.a, 20, row.a:GetStringHeight() + 10)
				else
					row.a:Hide()
				end
			end
		end
		child:SetHeight(y + 8)
		if opts.onHeight then
			opts.onHeight(y + 8)
		end
	end

	faq:Refresh()
	return faq
end

--- Midnight: the "Questions" tab of the main window (UI.lua builds the panel and calls this).
function ns.BuildFaqPanel(panel)
	if not panel or panel._mhFaqBuilt then
		return
	end
	panel._mhFaqBuilt = true
	if panel._header then panel._header:Hide() end
	if panel._body then panel._body:Hide() end
	local SF = ns.MHScalableFont or function(n) return n end

	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	title:SetFontObject(SF("GameFontHighlightLarge"))
	title:SetPoint("TOPLEFT", panel, "TOPLEFT", 14, -14)

	local scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 14)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(math.max(300, (panel:GetWidth() or 600) - 58), 1)
	scroll:SetScrollChild(child)

	local FONTS = {
		intro = { "GameFontHighlight", 0.85, 0.85, 0.88 },
		head = { "GameFontNormalLarge", 1, 0.82, 0.2 },
		q = { "GameFontNormal", 1, 0.93, 0.7 },
		a = { "GameFontHighlight", 0.9, 0.9, 0.92 },
	}
	local faq = ns.FaqBuild(child, {
		text = function(parent, kind)
			local f = FONTS[kind] or FONTS.a
			local fs = parent:CreateFontString(nil, "OVERLAY", f[1])
			fs:SetFontObject(SF(f[1]))
			fs:SetTextColor(f[2], f[3], f[4])
			fs:SetWordWrap(true)
			return fs
		end,
	})
	scroll:SetScript("OnSizeChanged", function(_, w)
		if w and w > 0 then
			child:SetWidth(w)
			faq:Layout(w)
		end
	end)
	panel:HookScript("OnShow", function()
		title:SetText(ns:L("TAB_FAQ"))
		faq:Refresh()
	end)
	title:SetText(ns:L("TAB_FAQ"))
	panel._mhFaq = faq
end

--- `/mh faq` — open the Questions tab (Forever: the overview's tab).
function ns.ShowFaq()
	if ns.IS_FOREVER then
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("faq")
		end
		return
	end
	if ns.ShowMainUI and ns.SelectTab then
		ns:ShowMainUI()
		ns.SelectTab("faq")
	end
end
