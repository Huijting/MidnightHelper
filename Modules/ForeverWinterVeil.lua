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
	  - the hour the presents appear on 25 Dec (not in the client: Holidays 141 has one phase only);
	  - who gives quest 99145 "A Winter Veil Gift" and what item 286210 holds; the id of "Carefully Wrapped Present";
	  - which Stormwind cluster is right for Khole (55,59.6 or 62.2,70.4); where Metzen stands (SG, Tanaris or both);
	  - where the Wonderform Operator stands outside Stormwind (so the Horde has no pin for step 1);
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
	kholeA = { npc = 13435, name = "Khole Jinglepocket", map = 1453, x = 55.0, y = 59.6, approx = true, cand = true }, -- cluster 1 of 2; OPEN which is right
	kholeB = { npc = 13435, name = "Khole Jinglepocket", map = 1453, x = 62.2, y = 70.4, approx = true, cand = true }, -- cluster 2 of 2
	kaymard = { npc = 13418, name = "Kaymard Copperpinch", map = 1454, x = 53.3, y = 66.5 }, -- Zygor + warcrafttavern; GEMETEN 17-12
	whulwert = { npc = 13431, name = "Whulwert Copperpinch", map = 1456, x = 44.0, y = 58.3, approx = true }, -- range 43.4-44.6, 57.4-59.2
	nardstrum = { npc = 13429, name = "Nardstrum Copperpinch", map = 1458, x = 67.9, y = 39.2, approx = true }, -- range 67.2-68.6, 38.4-40
	-- Step 1
	operator = { npc = 15732, name = "Wonderform Operator", map = 1453, x = 61.9, y = 61.0, approx = true, cand = true }, -- tooltip shows 1 zone only; start npc from Polestar (AFGELEID)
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
		pinsA = { "operator" }, pinsH = {} }, -- Horde: operator place OPEN
	{ key = "gw", lvl = 10, quests = { 7022, 6961 }, -- A also 7023 (SW), H also 7021 (TB) and 7024 (UC): AFGELEID
		pinsA = { "wulmort", "kholeA", "kholeB" }, pinsH = { "kaymard", "whulwert", "nardstrum" } },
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
	{ key = "gifts", lvl = 1, quests = { 8767, 8788 }, -- A/H Gently Shaken Gift; also 8768, 8769, 8803; hour of 25 Dec OPEN; 99145 OPEN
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
	rows[#rows + 1] = { text = ns:L("FWV_BANNER"), tone = "good" }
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
			rows[#rows + 1] = { text = "   " .. StepText(s, side), tone = "soft" }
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
-- /mh winterveil [go <n>]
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
	print(PREFIX .. ns:L("FWV_DECISION_FMT"):format(tostring(active), why or "?", side or "?", lvl,
		t and ("%d-%02d-%02d %02d:%02d"):format(t.year or 0, t.month, t.monthDay, t.hour or 0, t.minute or 0) or "nil"))
	for i, s in ipairs(STEPS) do
		local mark = (lvl >= s.lvl and (not s.from or GiftsOpen(t))) and "" or ns:L("FWV_LATER_FMT"):format(s.lvl)
		print(("   %d. %s%s"):format(i, StepText(s, side), mark))
	end
	print(PREFIX .. ns:L("FWV_GO_HINT"))
end
