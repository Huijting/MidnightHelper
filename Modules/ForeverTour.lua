local _, ns = ...

--[[
	ForeverTour.lua — WoW Forever: a guided tour of the Midnight Helper window, step by step with Back / Next / Skip.
	Every step opens the right tab itself and puts a gold box around it (Tour.lua is the engine; this file only says
	WHICH steps). Rob via Sparring 16-12, letterlijk, after a screenshot of DropCounter's "Guided Tour — Step 11 of 14":
	"hij geeft een soort rondleiding met Next en hij elke keer alles keurig aangeeft. Dat wil ik ook. Bedenk daar een
	goed plan voor." and, on "Forever or Midnight first?": "forever". Only the IDEA comes from DropCounter.

	Start: "? Tour" in the window's title row, or /mh tour. /mh tour check = per step whether its target shows up.

	Asked once by itself (Rob via Sparring 16-12, letterlijk: "en over dat ander je advies" — the advice: "één keer
	vanzelf vragen, daarna alleen nog via de knop"): the first time a player opens the window, one question "Tour?" with
	Yes / No (Blizzard's own popup, its YES / NO words). Never again after that.
	  - Kept PER ACCOUNT in MidnightHelperDB.foreverTourAsked (the Forever toc has only "## SavedVariables:
	    MidnightHelperDB", no per-character file: GEMETEN 16 Dec 2026, MidnightHelper_Camelot.toc line 9). It is set the
	    moment the question shows, so a second character never sees it (also not after Escape).
	  - Never in a fight or an instance: through ns.WhenCalm (Calm.lua), like the other windows.
	  - Quiet helpers switch "Offer the tour once" (FTOUR_OFFER_SW): off = never asked. ns.db.foreverTourOffer == false.
	  - /mh tour reset = forget that it was asked (to see the question again without a new account).
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local POPUP = "MIDNIGHTHELPER_FOREVER_TOUR"

local function W()
	return rawget(_G, "MidnightHelperForeverOverview")
end

local function Page(page)
	return function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage(page)
		end
	end
end

--- The tab button for a page or a group ("class", "chars").
local function Tab(key)
	return function()
		local f = W()
		for _, b in ipairs(f and f.tabs or {}) do
			if b.page == key or b.group == key then
				return b
			end
		end
	end
end

--- Tabs in a column on the right (layout D) -> the bubble goes left of them; tabs in a row -> below.
local function TabSide()
	local f = W()
	local a, b = f and f.tabs and f.tabs[1], f and f.tabs and f.tabs[2]
	if a and b and a.GetLeft and b.GetLeft then
		local la, lb = a:GetLeft(), b:GetLeft()
		if la and lb and math.abs(la - lb) < 2 then
			return "LEFT"
		end
	end
	return "BELOW"
end

local function L(key)
	return function()
		return ns:L(key)
	end
end

local STEPS = {
	{ open = Page("now"), frameFn = function() return W() and W().leftCard end, anchor = "RIGHT",
		titleKey = "FTOUR_YOU_T", bodyKey = "FTOUR_YOU_B" },
	{ open = Page("now"), frameFn = function()
		local f = W()
		return f and f.tabs and f.tabs[1], f and f.tabs and f.tabs[#f.tabs]
	end, anchor = TabSide, titleKey = "FTOUR_TABS_T", bodyKey = "FTOUR_TABS_B" },
	{ frameFn = function() return W() and W().search and W().search:GetParent() end, anchor = "BELOW",
		titleKey = "FTOUR_SEARCH_T", bodyKey = "FTOUR_SEARCH_B" },
	{ open = Page("now"), frameFn = function() return W() and W().now, W() and W().week end, anchor = "BELOW",
		title = L("FOV_TAB_NOW"), bodyKey = "FTOUR_NOW_B" },
	{ open = Page("now"), frameFn = function() return W() and W().path end, anchor = "ABOVE",
		titleKey = "FTOUR_PATH_T", bodyKey = "FTOUR_PATH_B" },
	{ open = Page("play"), frameFn = Tab("class"), anchor = TabSide, title = L("FOV_TAB_CLASS"), bodyKey = "FTOUR_CLASS_B" },
	{ open = Page("find"), frameFn = Tab("find"), anchor = TabSide, title = L("FOV_TAB_FIND"), bodyKey = "FTOUR_FIND_B" },
	{ open = Page("profs"), frameFn = Tab("profs"), anchor = TabSide, title = L("FOV_TAB_PROFS"), bodyKey = "FTOUR_PROFS_B" },
	{ open = Page("dungeons"), frameFn = Tab("dungeons"), anchor = TabSide, title = L("FOV_TAB_DUNG"),
		bodyKey = "FTOUR_DUNG_B" },
	{ open = Page("keys"), frameFn = Tab("keys"), anchor = TabSide, title = L("FOV_TAB_KEYS"), bodyKey = "FTOUR_KEYS_B" },
	{ open = Page("chars"), frameFn = Tab("chars"), anchor = TabSide, title = L("FOV_TAB_CHARS"), bodyKey = "FTOUR_CHARS_B" },
	{ open = Page("quiet"), frameFn = function() return W() and W().gear end, anchor = "BELOW",
		titleKey = "FTOUR_QUIET_T", bodyKey = "FTOUR_QUIET_B" },
	-- The group panel. 16 Dec 2026 (Rob: "Zet hij hem dan automatisch open, of kunnen we dan een voorbeeld ervoor
	-- maken?"): when it is not on screen, the tour opens it for this step in its solo form (ForeverPartyPanelPreview, out
	-- of a fight only) and `leave` puts it back. In a fight it cannot open: then the step is skipped, as before.
	{ open = function()
		if ns.ForeverPartyPanelPreview then
			local p = rawget(_G, "MidnightHelperForeverParty")
			if not (p and p:IsShown()) or ns.IsForeverPartyPanelPreview() then
				ns.ForeverPartyPanelPreview(true)
			end
		end
	end, leave = function()
		if ns.ForeverPartyPanelPreview then
			ns.ForeverPartyPanelPreview(false)
		end
	end, frameFn = function() return rawget(_G, "MidnightHelperForeverParty") end, anchor = "RIGHT",
		titleKey = "FTOUR_PARTY_T", body = function()
			local b = ns:L("FTOUR_PARTY_B")
			if ns.IsForeverPartyPanelPreview and ns.IsForeverPartyPanelPreview() then
				b = b .. "|n|n" .. ns:L("FTOUR_PARTY_PREVIEW")
			end
			return b
		end },
	{ open = Page("now"), frameFn = function() return W() and W().tourBtn end, anchor = "BELOW",
		titleKey = "FTOUR_AGAIN_T", bodyKey = "FTOUR_AGAIN_B" },
}

ns.RegisterUITour("forever", {
	steps = STEPS,
	prepare = function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("now")
		end
	end,
	host = W,
	-- After /mh tour check: back on Now, the page the tour also ends on.
	afterCheck = function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("now")
		end
	end,
})

function ns.StartForeverTour()
	if ns.StartTour then
		return ns.StartTour("forever")
	end
end

--------------------------------------------------------------------------------
-- The one question, the first time the window opens.
--------------------------------------------------------------------------------

function ns.IsForeverTourOfferOn()
	return not (type(ns.db) == "table" and ns.db.foreverTourOffer == false)
end

function ns.SetForeverTourOffer(on)
	if type(ns.db) == "table" then
		ns.db.foreverTourOffer = on and true or false
	end
end

local offerWhy = "not checked yet"
local NewChoicesOpen -- defined below (Ask uses it)

local function Ask()
	if type(ns.db) ~= "table" then
		offerWhy = "no saved data yet"
		return
	end
	if ns.db.foreverTourAsked then
		offerWhy = "already asked on " .. tostring(ns.db.foreverTourAsked)
		return
	end
	if not ns.IsForeverTourOfferOn() then
		offerWhy = "switched off (Quiet helpers)"
		return
	end
	if not (StaticPopupDialogs and StaticPopup_Show) then
		offerWhy = "the game's popup is missing"
		return
	end
	-- Also after a wait (WhenCalm): the New choices window may have come in between.
	if NewChoicesOpen() then
		offerWhy = "waiting: the New choices window is open (the tour question comes after it)"
		return
	end
	StaticPopupDialogs[POPUP] = StaticPopupDialogs[POPUP] or {
		button1 = YES or "Yes",
		button2 = NO or "No",
		OnAccept = function()
			if C_Timer and C_Timer.After then
				C_Timer.After(0, function() ns.StartForeverTour() end)
			else
				ns.StartForeverTour()
			end
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
	StaticPopupDialogs[POPUP].text = ns:L("FTOUR_ASK")
	-- Set before showing: one question per account, whatever the answer (Yes, No or Escape).
	ns.db.foreverTourAsked = date and date("%Y-%m-%d %H:%M") or "yes"
	local dlg = StaticPopup_Show(POPUP)
	-- The window itself is DIALOG strata: lift the question above it (AFGELEID: same strata could put it behind).
	if type(dlg) == "table" and dlg.SetFrameStrata then
		pcall(dlg.SetFrameStrata, dlg, "FULLSCREEN_DIALOG")
	end
	offerWhy = "asked now"
end

--- For NewChoices.lua: the tour question is up, or the tour runs (then the New choices window waits).
function ns.ForeverTourBusy()
	if ns.IsUITourRunning and ns.IsUITourRunning() then
		return true
	end
	return StaticPopup_Visible and StaticPopup_Visible(POPUP) and true or false
end

local OnWindowShown
local ncHooked = false

--- Never at the same time as the New choices window (Sparring 16-12): while it is open, wait for it to close.
NewChoicesOpen = function()
	local nc = rawget(_G, "MidnightHelperNewChoices")
	if nc and nc.IsShown and nc:IsShown() then
		if not ncHooked and nc.HookScript then
			ncHooked = true
			nc:HookScript("OnHide", function()
				if C_Timer and C_Timer.After then
					C_Timer.After(1, function() OnWindowShown() end)
				end
			end)
		end
		return true
	end
	return false
end

OnWindowShown = function()
	if type(ns.db) ~= "table" or ns.db.foreverTourAsked or not ns.IsForeverTourOfferOn() then
		return
	end
	if ns.IsUITourRunning and ns.IsUITourRunning() then
		return
	end
	if NewChoicesOpen() then
		offerWhy = "waiting: the New choices window is open (the tour question comes after it)"
		return
	end
	if ns.WhenCalm then
		local now = ns.WhenCalm("foreverTourOffer", Ask, "the tour question (first opening of the window)")
		if not now then
			offerWhy = "waiting until you are out of a fight and out of an instance (ns.WhenCalm)"
		end
	else
		Ask()
	end
end

-- The window is built on its first opening: hook it then (and look once at load, for a window built already).
local hookedWin = false
local function HookWindow()
	local f = W()
	if hookedWin or not (f and f.HookScript) then
		return
	end
	hookedWin = true
	f:HookScript("OnShow", function()
		-- Next frame: the window's own OnShow (scale, fill) first.
		if C_Timer and C_Timer.After then
			C_Timer.After(0.3, OnWindowShown)
		else
			OnWindowShown()
		end
	end)
	if f:IsShown() then
		OnWindowShown()
	end
end

if hooksecurefunc then
	if ns.ShowForeverOverviewPage then
		hooksecurefunc(ns, "ShowForeverOverviewPage", HookWindow)
	end
	if ns.ToggleForeverOverview then
		hooksecurefunc(ns, "ToggleForeverOverview", HookWindow)
	end
end

--- /mh tour [check | reset]
function ns.ForeverTourSlash(arg)
	arg = (arg or ""):lower()
	if arg == "check" then
		ns.UITourCheck("forever")
		print(("  question once per account: %s; switch %s; last: %s"):format(type(ns.db) == "table"
			and ns.db.foreverTourAsked and ("asked " .. tostring(ns.db.foreverTourAsked)) or "not asked yet",
			ns.IsForeverTourOfferOn() and "on" or "off", offerWhy))
		return
	end
	if arg == "reset" then
		if type(ns.db) == "table" then
			ns.db.foreverTourAsked = nil
		end
		offerWhy = "reset by /mh tour reset"
		print(P .. ns:L("FTOUR_RESET"))
		return
	end
	if not ns.StartForeverTour() then
		print(P .. "tour: no step could be shown (/mh tour check says why).")
	end
end
