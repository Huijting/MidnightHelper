local _, ns = ...

--[[
	ForeverWinterVeil.lua — WoW Forever: the Feast of Winter Veil in steps, with an arrow per step.
	Rob, 16 Dec 2026 (via Sparring): "Ja, zet het idee maar klaar", 17 Dec: "1 en 2 ja" (research only), 18 Dec (directly,
	from London): "Begin maar met maken zover je kan".

	Source: docs/forever/WINTERVEIL_B_2026-12-17.md (mh-research round B, 17 Dec 2026; where B and A differ, B wins).
	Every fact below carries its kind in that report: GEMETEN = seen in a named source on a named date, AFGELEID = reasoned.
	Pin flags:
	  approx = true : the report gives a RANGE; x/y is its midpoint (AFGELEID), the arrow lands near, not on, the NPC.
	  cand   = true : one source only (Zygor/Polestar/warcrafttavern); a CANDIDATE until Rob has stood there (CLAUDE.md).
	OPEN, not measured (Rob measures in game, see the report, "Wat Rob in het spel moet meten"):
	  - FOR 2027: the hour the presents appear on 25 Dec (not in the client: Holidays 141 has one phase only). Known: they
	    were there on 25 Dec 2026 in the evening (Rob, Orgrimmar, 21:29);
	  - who gives quest 99145 "A Winter Veil Gift" and what item 286210 holds;
	  - a present that shows level 60: Rob met one and could open it at 21. Name not seen, no source knows it, so the guide
	    does not name it. (Only one Forever item is called "Carefully Wrapped Present": 21191.)
	  - Metzen: Wowhead Forever NPC page + 6 sources list both SG and Tanaris (19 Dec 2026); whether both spawns are active at the same time is OPEN;
	  - CLOSED 27 Dec 2026: Stormwind has other map edges in Forever than in Classic (DB2 UiMapAssignment). Wowhead's two
	    clusters for Khole and for the Operator are the same spot twice, old map and Forever map; only the Forever one is
	    used now (tools/forever_frames.py). Both are seen in game there (Rob's photos, 27 Dec);
	  - (21 Dec: Durotar + Powderfuse Port added from guides; exact spots still to be seen by Rob);
	  - the game names in de/fr/es/pt/it/ru: NOT measured per client yet, so those packs fall back to English (ns:L).

	Switch: the calendar holiday of today when it can be read (ForeverWeek.lua TodayEvents; matching on the English title
	only, AFGELEID that no other language matches), otherwise the window of DB2 Holidays 141: 15 Dec 06:00 to 2 Jan 06:00
	realm time (GEMETEN, wago build 71427, 17 Dec). /mh winterveil prints the decision AND the reason, because a quiet
	module cannot be told from a broken one.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

--------------------------------------------------------------------------------
-- NPCs and places. Maps: 1416 Alterac Mountains, 1427 Searing Gorge, 1446 Tanaris, 1453 Stormwind, 1454 Orgrimmar,
-- 1455 Ironforge, 1456 Thunder Bluff, 1458 Undercity (the ids ForeverCitySpots / ForeverVendorSpots already use).
--------------------------------------------------------------------------------
local P = {
	-- Greatfather Winter, the two trees
	gwIF = { npc = 13444, name = "Greatfather Winter", map = 1455, x = 33.2, y = 65.4 }, -- Zygor + warcrafttavern agree; GEMETEN 17-12
	gwOrg = { npc = 13445, name = "Greatfather Winter", map = 1454, x = 52.5, y = 69.2 }, -- Zygor + foreverchanges + warcrafttavern; GEMETEN 17-12
	-- The ten Smokywood Pastures vendors: one per city here (the quest giver of step 2 is also a vendor)
	wulmort = { npc = 13433, name = "Wulmort Jinglepocket", map = 1455, x = 33.7, y = 67.3 }, -- warcrafttavern; GEMETEN 17-12
	khole = { npc = 13435, name = "Khole Jinglepocket", map = 1453, x = 62.2, y = 70.4 }, -- SEEN in game 27 Dec 2026 (Rob's photo: 62.30,70.42); Wowhead 62.2,70.2-70.6; its other cluster 55,59.6 is the old Classic map (27 Dec 2026)
	kaymard = { npc = 13418, name = "Kaymard Copperpinch", map = 1454, x = 53.3, y = 66.5 }, -- Zygor + warcrafttavern; GEMETEN 17-12
	whulwert = { npc = 13431, name = "Whulwert Copperpinch", map = 1456, x = 44.0, y = 58.3, approx = true }, -- range 43.4-44.6, 57.4-59.2
	nardstrum = { npc = 13429, name = "Nardstrum Copperpinch", map = 1458, x = 67.9, y = 39.2, approx = true }, -- range 67.2-68.6, 38.4-40
	-- Step 1
	operator = { npc = 15732, name = "Wonderform Operator", map = 1453, x = 67.7, y = 71.6 }, -- SEEN in game 27 Dec 2026 (Rob's photo: 67.73,71.60, a yellow "!" above the NPC); Wowhead 67.4-67.8,71.4-71.8; its other cluster 61.9,61 is the old Classic map (27 Dec 2026); tooltip shows 1 zone only; start npc from Polestar (AFGELEID)
	-- 21 Dec 2026 (mh-research; Sparring 21-12, Rob: "we doen ze allemaal voor deze release"). Next to every PX-238 Winter
	-- Wondervolt (object 180796) stands npc 15732. Horde: Durotar by the Orgrimmar zeppelin tower, 50.0,13.5
	-- (warcrafttavern + guide.wow4ever.se 2 players + Wowhead npc page "Durotar (2)"). Powderfuse Port (neutral; the
	-- Forever hotfix of 18 Dec: "The goblins of Powderfuse Port have fixed their Winter Wonderform"): 77.8,56.2, one source
	-- with a coordinate (warcrafttavern), guide.wow4ever.se "approx. (77, 55)". Wowhead tooltip for 180796 = 404.
	operatorDur = { npc = 15732, name = "Wonderform Operator", map = 1411, x = 50.0, y = 13.5, approx = true },
	operatorRG = { npc = 15732, name = "Wonderform Operator", map = 2548, x = 77.8, y = 56.2, approx = true, cand = true },
	-- Step 3 (Treats): milk and cooking fire
	milkA = { npc = 5112, name = "Gwenna Firebrew", map = 1455, x = 19.0, y = 52.0, approx = true }, -- range 18.4-19.6, 51.4-52.6
	milkH = { npc = 5611, name = "Barkeep Morag", map = 1454, x = 54.5, y = 68.0, approx = true }, -- range 54.4-54.6, 68
	fireA = { name = "Cooking fire", map = 1455, x = 21.3, y = 54.9, cand = true }, -- report: "Kookvuur A: IF 21.3,54.9"
	fireH = { name = "Cooking fire", map = 1454, x = 54.8, y = 68.2, cand = true }, -- report: "Kookvuur H: Org 54.8,68.2"
	-- Step 4 (Reason for the Season)
	goli = { npc = 1365, name = "Goli Krumn", map = 1455, x = 30.25, y = 59.39, cand = true }, -- Zygor only
	karnik = { npc = 2916, name = "Historian Karnik", map = 1455, x = 77.54, y = 11.82, cand = true }, -- Zygor only
	magni = { npc = 2784, name = "King Magni Bronzebeard", map = 1455, x = 39.09, y = 56.20, cand = true }, -- Zygor only
	furmund = { npc = 9550, name = "Furmund", map = 1454, x = 50.7, y = 65.1, approx = true }, -- range 50.4-51, 64.2-66
	sagorne = { npc = 13417, name = "Sagorne Creststrider", map = 1454, x = 38.6, y = 36.2 }, -- tooltip zone 1637 + Zygor 38.66,35.92; GEMETEN 17-12
	cairne = { npc = 3057, name = "Cairne Bloodhoof", map = 1456, x = 60.3, y = 51.7, cand = true }, -- Zygor + warcrafttavern
	-- Step 5 (Greench)
	snowman = { npc = 13636, name = "Strange Snowman", map = 1416, x = 35.4, y = 72.5 }, -- Zygor + warcrafttavern + foreverchanges; GEMETEN 17-12
	greench = { npc = 13602, name = "Abominable Greench", map = 1416, x = 40.8, y = 67.8, approx = true, cand = true }, -- walks around; Zygor
	-- Step 6 (Metzen)
	metzenSG = { npc = 15664, name = "Metzen the Reindeer", map = 1427, x = 68.8, y = 34.2, cand = true }, -- Polestar Npcs2 + warcrafttavern
	metzenTan = { npc = 15664, name = "Metzen the Reindeer", map = 1446, x = 73.4, y = 48.1, cand = true }, -- Polestar Npcs2 + warcrafttavern
	-- Step 7 (Hero of the Day)
	hollyOrg = { name = "Holly Preserver", map = 1454, x = 53.4, y = 67.2, approx = true }, -- object 180715; 53.3,67.1 / 53.5,67.2 / 53.5,67.5
	hollyIF = { name = "Holly Preserver", map = 1455, x = 34.8, y = 68.1, cand = true }, -- warcrafttavern only
}

--------------------------------------------------------------------------------
-- The steps. quests = { A, H } ids (GEMETEN tooltip 17-12 unless the report says AFGELEID); pins = per side, in order.
--------------------------------------------------------------------------------
local STEPS = {
	{ key = "presents", lvl = 1, quests = { 8827, 8828 },
		pinsA = { "operator", "operatorRG" }, pinsH = { "operatorDur", "operatorRG" } }, -- RG = Powderfuse Port, both sides
	{ key = "gw", lvl = 10, quests = { 7022, 6961 }, -- A also 7023 (SW), H also 7021 (TB) and 7024 (UC): AFGELEID
		pinsA = { "wulmort", "khole" }, pinsH = { "kaymard", "whulwert", "nardstrum" } },
	{ key = "treats", lvl = 10, quests = { 7025, 6962 },
		pinsA = { "gwIF", "milkA", "fireA" }, pinsH = { "gwOrg", "milkH", "fireH" } },
	{ key = "reason", lvl = 10, quests = { 7062, 6964 }, -- A 7062 > 7063; H 6964 > 7061: AFGELEID (Zygor + Polestar)
		pinsA = { "goli", "karnik", "magni" }, pinsH = { "furmund", "sagorne", "cairne" } },
	{ key = "greench", lvl = 30, quests = { 7042, 6963 }, -- then 7043/6983 (elite, lvl 35 per Polestar), 7045/6984
		pinsA = { "snowman", "greench", "gwIF" }, pinsH = { "snowman", "greench", "gwOrg" } },
	{ key = "metzen", lvl = 40, quests = { 8762, 8746 },
		pinsA = { "metzenSG", "metzenTan" }, pinsH = { "metzenSG", "metzenTan" } },
	{ key = "hero", lvl = 40, quests = { 8763, 8799 }, -- Cooking 300 (tooltip + Polestar "l185,300")
		pinsA = { "hollyIF", "hollyOrg" }, pinsH = { "hollyOrg", "hollyIF" } },
	-- Presents, quest / item (25 Dec 2026: names GEMETEN in Forever build 71619 and Wowhead Forever; levels 1, 10 and 20 of the
	-- first three seen by Rob, 40 and the Gently Shaken Gift from five Forever guides):
	--   1 Carefully Wrapped Present 8744 / 21191: 5x Winter Veil Cookie 21254 (Rob's tooltip)
	--   1 Gently Shaken Gift 8767 A, 8788 H / 21270    10 Festive Gift 8803 / 21363: Wand of Holiday Cheer 21328
	--  20 Gaily Wrapped Present 8768 / 21310: one of four pets (Rob: Snowman Kit 21309)    40 Ticking Present 8769 / 21327
	{ key = "gifts", lvl = 1, quests = { 8767, 8788 }, -- 99145 OPEN
		pinsA = { "gwIF" }, pinsH = { "gwOrg" }, from = { month = 12, day = 25 } },
}

--------------------------------------------------------------------------------
-- Switch: calendar first, window second.
--------------------------------------------------------------------------------
local function RealmNow()
	if C_DateAndTime and C_DateAndTime.GetCurrentCalendarTime then
		local ok, t = pcall(C_DateAndTime.GetCurrentCalendarTime)
		if ok and type(t) == "table" and type(t.month) == "number" and not Secret(t.month) then
			return t
		end
	end
	return nil
end

--- The DB2 window (Holidays 141): 15 Dec 06:00 to 2 Jan 06:00 realm time. Year-independent (it repeats every year).
local function InWindow(t)
	if not t then
		return false
	end
	local h = t.hour or 0
	if t.month == 12 then
		return t.monthDay > 15 or (t.monthDay == 15 and h >= 6)
	elseif t.month == 1 then
		return t.monthDay < 2 or (t.monthDay == 2 and h < 6)
	end
	return false
end

--- Returns active (bool), source text (the reason, for /mh winterveil).
local function IsActive()
	if ns.ForeverTodayEvents then
		local okE, events, why = pcall(ns.ForeverTodayEvents)
		if okE and type(events) == "table" then
			for _, e in ipairs(events) do
				if type(e.title) == "string" and e.title:lower():find("winter veil", 1, true) then
					return true, ("calendar: \"%s\" (eventID %s)"):format(e.title, tostring(e.eventID))
				end
			end
			local t = RealmNow()
			if InWindow(t) then
				return true, ("window 15 Dec 06:00 - 2 Jan 06:00 (the calendar has %d holiday(s) today, none called Winter Veil in English)")
					:format(#events)
			end
			return false, ("calendar answered (%d holiday(s), none Winter Veil) and today is outside the window"):format(#events)
		end
		local t = RealmNow()
		if InWindow(t) then
			return true, ("window 15 Dec 06:00 - 2 Jan 06:00 (calendar did not answer: %s)"):format(tostring(why))
		end
		return false, ("outside the window; calendar did not answer: %s"):format(tostring(why))
	end
	local t = RealmNow()
	if InWindow(t) then
		return true, "window 15 Dec 06:00 - 2 Jan 06:00 (ns.ForeverTodayEvents missing)"
	end
	return false, "outside the window 15 Dec 06:00 - 2 Jan 06:00 (ns.ForeverTodayEvents missing)"
end

local function Side()
	local f = UnitFactionGroup and UnitFactionGroup("player")
	if f == "Horde" then
		return "H"
	elseif f == "Alliance" then
		return "A"
	end
	return nil
end

local function GiftsOpen(t)
	if not t then
		return false
	end
	return (t.month == 12 and t.monthDay >= 25) or (t.month == 1 and t.monthDay < 2)
end

local function StepText(s, side)
	local k = "FWV_" .. s.key:upper()
	if s.key == "reason" then
		k = k .. "_" .. (side or "A")
	elseif s.key == "presents" and side == "H" then
		k = "FWV_PRESENTS_H" -- 21 Dec 2026: the Horde operator in Durotar
	end
	return ns:L(k)
end

--------------------------------------------------------------------------------
-- Rows for the start page (ForeverWeek.lua appends them): only while the feast is on.
--------------------------------------------------------------------------------
function ns.ForeverWinterVeilRows()
	local rows = {}
	local active = IsActive()
	if not active then
		return rows
	end
	-- 19 Dec 2026 (Rob via Sparring 19-12, letterlijk: "Ja, en we moeten het kunnen vinden, natuurlijk, als ik het in de
	-- zoekbalk zet en zoek op winter veil"): every row opens the window (onClick; the start page draws it as a link, the
	-- overview card adds a button under its text).
	local open = ns.ForeverWinterVeilOpen
	rows[#rows + 1] = { text = ns:L("FWV_BANNER"), tone = "good", onClick = open }
	local side = Side()
	local lvl = UnitLevel and UnitLevel("player") or 1
	local t = RealmNow()
	local shown = 0
	-- From 25 Dec the presents come first: that is the one thing that is only there for a week.
	local order = {}
	for _, s in ipairs(STEPS) do
		if s.from then
			table.insert(order, 1, s)
		else
			order[#order + 1] = s
		end
	end
	for _, s in ipairs(order) do
		local open = lvl >= s.lvl and (not s.from or GiftsOpen(t))
		if open and shown < 3 then
			rows[#rows + 1] = { text = "   " .. StepText(s, side), tone = "soft", onClick = open }
			shown = shown + 1
		end
	end
	return rows
end

--------------------------------------------------------------------------------
-- Arrow (same door as /mh vendor: Blizzard waypoint + ns.lastTarget + NativeArrow).
--------------------------------------------------------------------------------
local function ZoneName(map)
	local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
	return info and info.name or tostring(map)
end

local function PlayerMap()
	return C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player") or nil
end

--- A pin on the map you stand in beats the first one in the list.
local function Choose(keys)
	local here = PlayerMap()
	for _, k in ipairs(keys) do
		if P[k] and P[k].map == here then
			return P[k], k
		end
	end
	return keys[1] and P[keys[1]] or nil, keys[1]
end

local function GoTo(pin)
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(pin.map, pin.x, pin.y)) then
		print(PREFIX .. ns:L("FWV_NO_WAYPOINT"))
		return false
	end
	ns.lastTarget = { mapID = pin.map, x = pin.x, y = pin.y, name = pin.name, via = "/mh winterveil", arriveYards = 15,
		vendorNpc = pin.npc, nearKey = "FARROW_NEAR_NPC", nearYards = 25 }
	ns._mhRouteOwner = "waypoint"
	print(PREFIX .. ns:L("FWV_ARROW_FMT"):format(pin.name, ZoneName(pin.map)))
	return true
end

--------------------------------------------------------------------------------
-- The window (Rob, 18 Dec 2026: "Alle 4"): one row per step, an Arrow button per row. Same shape as the Handy macros
-- window (ForeverMacros.lua Build): own frame on UIParent, ForeverStyle skin, registered for Shift+scroll resizing.
--------------------------------------------------------------------------------
local W, H = 520, 460
local win

local function StepState(s, lvl, t)
	if s.from and not GiftsOpen(t) then
		return "later", ns:L("FWV_LATER_DATE")
	end
	if lvl < s.lvl then
		return "later", ns:L("FWV_LATER_FMT"):format(s.lvl)
	end
	return "now", ""
end

local function Fill()
	local f = win
	if not f then
		return
	end
	local active, why = IsActive()
	local side = Side()
	local lvl = UnitLevel and UnitLevel("player") or 1
	local t = RealmNow()
	f.title:SetText(ns:L("FWV_WIN_TITLE"))
	f.sub:SetText(ns:L(active and "FWV_WIN_SUB_ON" or "FWV_WIN_SUB_OFF"))
	f.hint:SetText(ns:L("FWV_WIN_HINT"))
	-- 19 Dec 2026 (Rob: "Allebei, ja."): what the feast is, as the first block of the scroll area, so a long text in
	-- any language scrolls with the steps instead of pushing them out of the window.
	if not f.intro then
		f.intro = f.child:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		f.intro:SetJustifyH("LEFT")
		f.intro:SetJustifyV("TOP")
	end
	f.intro:ClearAllPoints()
	f.intro:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -2)
	f.intro:SetWidth(W - 64)
	f.intro:SetText(ns:L("FWV_WIN_INTRO"))
	local y = (f.intro:GetStringHeight() or 14) + 12
	for i, s in ipairs(STEPS) do
		local r = f.rows[i]
		if not r then
			r = CreateFrame("Frame", nil, f.child)
			r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
			r.text:SetPoint("TOPLEFT", 0, -4)
			r.text:SetJustifyH("LEFT")
			r.text:SetJustifyV("TOP")
			r.go = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
			r.go:SetSize(92, 22)
			r.go:SetPoint("TOPRIGHT", 0, -3)
			r.go:SetScript("OnClick", function(self)
				local pin = self._pin
				if pin then
					GoTo(pin)
				end
			end)
			f.rows[i] = r
		end
		local state, note = StepState(s, lvl, t)
		local keys = (side == "H") and s.pinsH or s.pinsA
		local pin = Choose(keys)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -y)
		r:SetWidth(W - 64)
		r.text:SetWidth(W - 64 - 104)
		local color = state == "now" and "|cffffffff" or "|cff9d9d9d"
		local flag = (pin and (pin.cand or pin.approx)) and " |cffffcc00~|r" or ""
		r.text:SetText(("%s%d. %s%s|r%s"):format(color, i, StepText(s, side), note, flag))
		r.go._pin = pin
		r.go:SetText(ns:L(pin and "FWV_BTN_ARROW" or "FWV_BTN_NOPIN"))
		if pin then
			r.go:Enable()
		else
			r.go:Disable()
		end
		local h = math.max(30, (r.text:GetStringHeight() or 14) + 10)
		r:SetHeight(h)
		r:Show()
		y = y + h + 2
	end
	for i = #STEPS + 1, #f.rows do
		f.rows[i]:Hide()
	end
	f.child:SetHeight(math.max(10, y))
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverWinterVeil", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 0, 40)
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
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 22, -18)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -6, -6)
	f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.sub:SetPoint("TOPLEFT", 22, -44)
	f.sub:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.sub:SetJustifyH("LEFT")
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 20, -78)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -40, 52)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - 64, 10)
	scroll:SetScrollChild(child)
	f.scroll, f.child, f.rows = scroll, child, {}
	f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.hint:SetPoint("BOTTOMLEFT", 22, 18)
	f.hint:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.hint:SetJustifyH("LEFT")
	f:SetScript("OnShow", Fill)
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	if ns.ForeverStyle and ns.ForeverStyle.SkinPanel then
		ns.ForeverStyle.SkinPanel(f, Fill)
	end
	f:Hide()
	win = f
	return f
end

local function ToggleWindow()
	local ok, f = pcall(Build)
	if not ok or not f then
		-- A broken window must not break the commands: say so where the player looks, and fall back to the list.
		print(PREFIX .. ns:L("FWV_WIN_FAILED"))
		return false
	end
	if f:IsShown() then
		f:Hide()
	else
		f:Show()
	end
	return true
end

--- 19 Dec 2026: open (never toggle shut) the window from a click or a search hit. Also outside the feast: the window
--- itself then says it is not on (FWV_WIN_SUB_OFF), so a search hit still explains instead of doing nothing.
function ns.ForeverWinterVeilOpen()
	local ok, f = pcall(Build)
	if not ok or not f then
		print(PREFIX .. ns:L("FWV_WIN_FAILED"))
		ns.ForeverWinterVeilSlash("why")
		return
	end
	if f:IsShown() then
		Fill()
	else
		f:Show()
	end
end

--- For the search index and the overview card: is the feast on now (and why).
function ns.ForeverWinterVeilActive()
	return IsActive()
end

--------------------------------------------------------------------------------
-- /mh winterveil            = the window
-- /mh winterveil why        = the decision and the reason, plus the steps (the diagnostic)
-- /mh winterveil go <n>     = the arrow to step n
--------------------------------------------------------------------------------
function ns.ForeverWinterVeilSlash(arg)
	local active, why = IsActive()
	local side = Side()
	local lvl = UnitLevel and UnitLevel("player") or 0
	local t = RealmNow()
	arg = (arg or ""):lower()
	local goN = arg:match("^go%s+(%d+)")
	if goN then
		local s = STEPS[tonumber(goN)]
		if not s then
			print(PREFIX .. ns:L("FWV_NO_STEP"):format(#STEPS))
			return
		end
		local keys = (side == "H") and s.pinsH or s.pinsA
		local pin = Choose(keys)
		if not pin then
			print(PREFIX .. ns:L("FWV_NO_PIN"))
			return
		end
		if pin.cand or pin.approx then
			print(PREFIX .. ns:L("FWV_CAND"))
		end
		GoTo(pin)
		return
	end
	if arg == "why" or arg == "status" or arg == "list" then
		print(PREFIX .. ns:L("FWV_DECISION_FMT"):format(tostring(active), why or "?", side or "?", lvl,
			t and ("%d-%02d-%02d %02d:%02d"):format(t.year or 0, t.month, t.monthDay, t.hour or 0, t.minute or 0) or "nil"))
		for i, s in ipairs(STEPS) do
			local _, note = StepState(s, lvl, t)
			print(("   %d. %s%s"):format(i, StepText(s, side), note))
		end
		print(PREFIX .. ns:L("FWV_GO_HINT"))
		return
	end
	if not ToggleWindow() then
		ns.ForeverWinterVeilSlash("why")
	end
end
