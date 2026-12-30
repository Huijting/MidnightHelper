local _, ns = ...

--[[
	ForeverTravel.lua — WoW Forever: the travel planner behind the route arrow. Boats, zeppelins, the Deeprun Tram and the
	Darnassus portal, so a target on another continent (or on Teldrassil, or in Ironforge seen from Stormwind) gets
	"first: the boat to Stormwind City" instead of "other continent — travel back first".
	Rob, 10 Nov 2026, in Darkshore on his way to the Two-Handed Mace trainer in Ironforge: "waar ga ik naartoe? … Kunnen we
	dat ook in de Forever versie oplossen?" → "uitzoeken en bouwen graag".

	Data: docs/forever/FOREVER_TRAVEL_LINKS_2026-11-10.md (mh-research, 10 Nov 2026). Stops from the Forever DB2
	TaxiPathNode (1.60.1.70888, GEMETEN), converted to zone x,y (AFGELEID) and matched within 1 unit by Wowhead Forever NPC
	spawns and an independent guide. Rob saw the three Auberdine boats himself that day (Teldrassil, Elwynn/Stormwind,
	Wetlands). Left out: the direct Auberdine <> Menethil boat (probably gone, AFGELEID), the Grom'gol <> Undercity zeppelin
	(both ends in the Eastern Kingdoms; this planner only knows "walk" inside a continent), the Skyborne-only portal and the
	Feathermoon ferry.

	It hooks into NativeArrow.lua through the same names the Midnight travel planner uses (ns.BuildTravelPlan, steps with
	kind/mapID/x/y/label), plus two Forever-only additions: ns.ForeverTravelNeedsLink (Teldrassil and the tram are the same
	continent, but you cannot walk there) and step.forever (a dock elsewhere on your continent may be pointed at).
	/mh travel prints what it decides and why (CLAUDE.md: a module that can stay quiet needs that).
]]

if not ns.IS_FOREVER then
	return
end

local MAP = {
	KALIMDOR = 1414, EK = 1415,
	DARKSHORE = 1439, TELDRASSIL = 1438, DARNASSUS = 1457, STORMWIND = 1453, ELWYNN = 1429, IRONFORGE = 1455,
	DUN_MOROGH = 1426, WETLANDS = 1437, HILLSBRAD = 1424, DUSTWALLOW = 1445, DUROTAR = 1411, TIRISFAL = 1420,
	STV = 1434, BARRENS = 1413, TANARIS = 1446, RIVERGLADES = 2548, ZEPHRAS = 2521, ALTERAC = 1416, MULGORE = 1412,
	FERALAS = 1444,
}

-- Rut'theran Village is on the Teldrassil map but on its own island below the portal. Boat stop 54.9,96.8, portal
-- 55.9,89.6 (GEMETEN). Everything from this line south counts as Rut'theran: AFGELEID, /mh travel shows the verdict.
local RUTTHERAN_MIN_Y = 86

-- kind, side (A/H/nil = both), the two ends, oneway. Costs below are in "minutes-ish"; walking is distance / 250 yd.
-- 18 Nov 2026 (Rob via sparring: "ja"): the boat/zeppelin/skycutter ends are now OUR OWN values - the stop (Delay > 0)
-- of each TaxiPathNode path in DB2 Forever 1.60.1.70959 (path id after the line), converted to the zone map (AFGELEID,
-- mh-research; docs/forever/REIZEN_2026-11-18.md). The old values were equal to Zygor's LibRover (All Rights Reserved).
-- A stop is the ship's centre: 10-20 yd off the dock edge is normal (the arrow arrives within 25 yd for these).
-- A5 (portal) and A6 (tram) are not in the taxi tables and keep their own measured values.
local LINKS = {
	{ id = "A1", kind = "boat", side = "A", a = { MAP.STORMWIND, 21.78, 56.86 }, b = { MAP.DARKSHORE, 30.53, 40.88 } }, -- 11616
	{ id = "A2", kind = "boat", side = "A", a = { MAP.DARKSHORE, 33.31, 39.82 }, b = { MAP.TELDRASSIL, 54.81, 97.22 } }, -- 293
	-- The loop: Menethil > Southshore > Auberdine > Menethil, one way only. Menethil > Auberdine means staying on board.
	-- Path 11167; stops Wetlands 4.49,56.66 > Hillsbrad 50.67,70.44 > Darkshore 32.34,44.13.
	{ id = "A3a", kind = "boat", side = "A", oneway = true, a = { MAP.DARKSHORE, 32.34, 44.13 }, b = { MAP.WETLANDS, 4.49, 56.66 } },
	{ id = "A3c", kind = "boat", side = "A", oneway = true, a = { MAP.HILLSBRAD, 50.67, 70.44 }, b = { MAP.DARKSHORE, 32.34, 44.13 } },
	{ id = "A3m", kind = "loop", side = "A", oneway = true, a = { MAP.WETLANDS, 4.49, 56.66 }, b = { MAP.DARKSHORE, 32.34, 44.13 },
		via = MAP.HILLSBRAD },
	{ id = "A4", kind = "boat", side = "A", a = { MAP.WETLANDS, 4.74, 63.76 }, b = { MAP.DUSTWALLOW, 71.73, 56.66 } }, -- 292
	{ id = "A5", kind = "portal", side = "A", a = { MAP.TELDRASSIL, 55.91, 89.64 }, b = { MAP.DARNASSUS, 30.06, 41.44 },
		aName = "FTRAVEL_RUTTHERAN" },
	{ id = "A6", kind = "tram", side = "A", a = { MAP.STORMWIND, 69.31, 30.56 }, b = { MAP.IRONFORGE, 76.58, 51.14 } },
	{ id = "H1", kind = "zeppelin", side = "H", a = { MAP.DUROTAR, 50.98, 13.91 }, b = { MAP.TIRISFAL, 60.64, 58.93 } }, -- 302
	{ id = "H2", kind = "zeppelin", side = "H", a = { MAP.DUROTAR, 50.47, 12.69 }, b = { MAP.STV, 31.17, 30.45 } }, -- 285
	-- 7 Dec 2026: the ports by name (AreaTable 392 Ratchet, 35 Booty Bay; client names per language, GEMETEN 71309)
	{ id = "N1", kind = "boat", a = { MAP.BARRENS, 63.80, 38.75 }, b = { MAP.STV, 25.67, 73.08 }, -- 241
		aName = "FTRAVEL_RATCHET", bName = "FTRAVEL_BOOTYBAY" },
	{ id = "N2", kind = "boat", a = { MAP.TANARIS, 68.58, 22.99 }, b = { MAP.RIVERGLADES, 80.60, 54.61 } }, -- 11391
	{ id = "S1", kind = "sky", side = "A", a = { MAP.ZEPHRAS, 65.84, 83.81 }, b = { MAP.ALTERAC, 12.83, 51.17 }, bName = "FTRAVEL_DALARAN" }, -- 11398
	{ id = "S2", kind = "sky", side = "H", a = { MAP.ZEPHRAS, 57.78, 81.01 }, b = { MAP.MULGORE, 34.33, 26.05 } }, -- 11457
}
local COST = { boat = 4, zeppelin = 4, sky = 4, loop = 7, tram = 1, portal = 0.5 }

-- 21 Nov 2026 (Rob at the tower outside Orgrimmar: "Maar er zijn er twee hier. Hoe weet ik nu precies welke ik moet
-- hebben? Kunnen we het nauwkeuriger maken?"). A tower with two zeppelins: the step points at the zeppelin master of
-- THAT platform and names him. Masters, spots and names per client: Wowhead Forever NPC tooltips, 21 Nov 2026
-- (GEMETEN; neither HandyNotes_WoWForever nor Zygor Forever has them, grep with a positive control). Each master stands
-- next to the DB2 stop of his own crossing (H1a 50.98,13.91 ↔ Frezza 50.8,13.5; H2a 50.47,12.69 ↔ Snurk 50.6,12.8; …).
-- [link id .. boarding end] = { npc, x, y, names }. The map is the link's own end.
local MASTERS = {
	-- dir: GEMETEN by Rob in the game, 21 Nov 2026: he took the SOUTH platform of the Orgrimmar tower and arrived in
	-- Tirisfal Glades. The other one is then the north platform (two platforms; the map agrees: Frezza y 13.5 > Snurk 12.8).
	H1a = { npc = 9564, x = 50.8, y = 13.5, en = "Frezza", ruRU = "Фрезза", dir = "SOUTH" },
	H2a = { npc = 12136, x = 50.6, y = 12.8, dir = "NORTH", en = "Snurk Bucksquick", esES = "Esnur Ciervoveloz", esMX = "Snurk Oroveloz",
		ptBR = "Odete Cobrafrete", ruRU = "Снорк Следопутка" },
	H1b = { npc = 9566, x = 60.8, y = 58.8, en = "Zapetta", ruRU = "Запота" },
	X1b = { npc = 3150, x = 61.8, y = 59.0, en = "Hin Denburg", ruRU = "Гин Денбург" },
	H2b = { npc = 3149, x = 31.4, y = 29.8, en = "Nez'raz", ruRU = "Нез'раз" },
	X1a = { npc = 12137, x = 31.5, y = 29.4, en = "Squibby Overspeck", esES = "Petardo Porsiacaso",
		esMX = "Petardo Porsiacaso", ptBR = "Squibby Talotado", ruRU = "Сквибби Сверхпятнист" },
}
local function MasterName(m)
	local loc = GetLocale and GetLocale() or "enUS"
	return m[loc] or m.en
end

--- "(the south platform, with Frezza)" where the side is known, else "(the platform with Frezza)".
local function PlatformText(m)
	if m.dir then
		return ns:L("FTRAVEL_PLATFORM_" .. m.dir .. "_FMT"):format(MasterName(m))
	end
	return ns:L("FTRAVEL_PLATFORM_FMT"):format(MasterName(m))
end

-- No Hearthstone + a route over the water = a long way back (Rob, 11 Nov 2026, on a Paladin who had sold his to make room:
-- "bouw het stukje maar van, je hebt geen hearthstone, zeker in het begin"). Item 6948 "Hearthstone" in the Forever DB2
-- ItemSparse, 1.60.1.70888 (GEMETEN). The tram and the portal are short hops, so only these kinds count.
local HEARTHSTONE = 6948
local CROSSING = { boat = true, zeppelin = true, loop = true, sky = true }

--- How many Hearthstones you carry; nil when the count cannot be read (then we say nothing).
local function HearthCount()
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return nil
	end
	local ok, n = pcall(fn, HEARTHSTONE)
	return ok and tonumber(n) or nil
end

--- True when the plan crosses the water and you have no Hearthstone (counted, not guessed).
local function NoHearthForTrip(steps)
	if not steps then
		return false
	end
	local crosses = false
	for _, s in ipairs(steps) do
		if s.linkKind and CROSSING[s.linkKind] then
			crosses = true
		end
	end
	return crosses and HearthCount() == 0
end
--------------------------------------------------------------------------------
-- Teleports as a first step (20 Nov 2026, Rob via sparring: "Ik volg voorlopig eerst je advies. Dus doe inderdaad dan
-- maar je advies, als those teleports."). Idea from Shortest Path Forever (GPL-3): no code taken.
-- Spell ids, cast 10 s, cooldowns, reagent and levels: GEMETEN in the Forever DB2 1.60.1.70959 (SpellMisc, SpellCastTimes,
-- SpellCooldowns, SpellReagents, SkillLineAbility; mh-research, 20 Nov 2026). Hearthstone 8690: 60 min. Astral Recall 556:
-- 15 min, shaman 30. City teleports: no cooldown, 1 Rune of Teleportation (17031), mage 20 (Darnassus/Thunder Bluff 30).
-- Moonglade 18960: no cooldown, druid 10. Dalaran 1297659: Alliance mage 50.
-- WHERE they land is decided by the server (SpellEffect target 17/9), so not in client data. We do NOT use another
-- addon's landing table (Zygor's is All Rights Reserved). Until MH has seen you land, the destination is that city's
-- innkeeper from our own list (ForeverCitySpots, GEMETEN) — AFGELEID as "somewhere in the city", good enough to choose;
-- after the teleport the arrow plans again from where you really are. Every landing is learned: ns.db.foreverLandings.
-- Hearthstone and Astral Recall go to your bind point: learned from your own landing (per character), else the inn or
-- learned rest place whose name is GetBindLocation().
local MapName, Side, PlayerPos -- defined below; declared here so the teleport code can use them (lint [6])
local TELEPORTS = {
	{ id = "hs", item = HEARTHSTONE, spell = 8690, bind = true },
	{ id = "astral", spell = 556, bind = true },
	{ id = "tp_sw", spell = 3561, side = "A", reagent = 17031, dest = { MAP.STORMWIND, 60.38, 75.27 } },
	{ id = "tp_if", spell = 3562, side = "A", reagent = 17031, dest = { MAP.IRONFORGE, 18.15, 51.44 } },
	{ id = "tp_dar", spell = 3565, side = "A", reagent = 17031, dest = { MAP.DARNASSUS, 67.42, 15.64 } },
	{ id = "tp_dal", spell = 1297659, side = "A", reagent = 17031, dest = { MAP.ALTERAC, 12.20, 66.50 } },
	{ id = "tp_org", spell = 3567, side = "H", reagent = 17031, dest = { 1454, 54.09, 68.40 } },
	{ id = "tp_tb", spell = 3566, side = "H", reagent = 17031, dest = { 1456, 45.81, 64.71 } },
	{ id = "tp_uc", spell = 3563, side = "H", reagent = 17031, dest = { 1458, 67.73, 37.89 } },
	-- Moonglade (uiMap 1450) has no inn in our list. 26 Nov 2026 (Rob in Orgrimmar: the trainer arrow pointed 4493 m to
	-- Thunder Bluff): until MH has seen you land, the destination is Loganaar, the Druid trainer of Moonglade (Wowhead
	-- Forever npc 12042, 52.5,40.5, GEMETEN) — AFGELEID as "somewhere in Moonglade", the same rule as the city inns.
	{ id = "moonglade", spell = 18960, dest = { 1450, 52.5, 40.5 } },
}
-- Costs in the planner's own "minutes-ish" units (AFGELEID): 10 s cast + a loading screen ≈ 0.5, plus the cooldown still
-- to wait, plus TP_MIN so a teleport only wins when it clearly saves time (Shortest Path Forever's idea of a floor).
-- Cast 10 s (GEMETEN in SpellCastTimes, see above). TP_MIN = the loading screen until MH has timed yours (TpLoadMin):
-- 20 s, AFGELEID. Was 0.5 + 1.5 = 2 min, a guess that made every teleport look 2 minutes long (Rob's panel, 26 Nov 2026).
local TP_CAST, TP_MIN = 10 / 60, 20 / 60

local function TpLoadMin()
	local L = type(ns.db) == "table" and ns.db.foreverTpLoad
	if type(L) == "table" and (L.n or 0) >= 1 and type(L.sec) == "number" then
		return L.sec / 60
	end
	return TP_MIN
end
local tpWhy = {} -- id -> why it was (not) offered, for /mh travel
-- 5 Dec 2026 (Rob: "b"): the Hearthstone on your own map only when walking is more than 3 minutes longer (see Plan).
local HEARTH_SAME_MAP_MIN = 3
local hearthSameMap = "not planned yet" -- the last same-map verdict, for /mh travel

local function Known(spell)
	if IsPlayerSpell then
		local ok, v = pcall(IsPlayerSpell, spell)
		if ok and v then
			return true
		end
	end
	if IsSpellKnown then
		local ok, v = pcall(IsSpellKnown, spell)
		if ok and v then
			return true
		end
	end
	return false
end

local function ItemCount(item)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return nil
	end
	local ok, n = pcall(fn, item)
	return ok and tonumber(n) or nil
end

--- Minutes still to wait before this can be used (0 = ready), or nil when unreadable.
local function WaitMin(t)
	local start, dur
	if t.item then
		local fn = (C_Container and C_Container.GetItemCooldown) or (C_Item and C_Item.GetItemCooldown) or GetItemCooldown
		if not fn then
			return nil
		end
		local ok, a, b = pcall(fn, t.item)
		if not ok then
			return nil
		end
		start, dur = a, b
	else
		if C_Spell and C_Spell.GetSpellCooldown then
			local ok, info = pcall(C_Spell.GetSpellCooldown, t.spell)
			if ok and type(info) == "table" then
				start, dur = info.startTime, info.duration
			end
		elseif GetSpellCooldown then
			local ok, a, b = pcall(GetSpellCooldown, t.spell)
			if ok then
				start, dur = a, b
			end
		end
	end
	start, dur = tonumber(start) or 0, tonumber(dur) or 0
	if start <= 0 or dur <= 2 then -- 0, or only the global cooldown
		return 0
	end
	local left = start + dur - GetTime()
	return left > 0 and left / 60 or 0
end

-- 21 Nov 2026 (Rob: "A"): the player GUID through ForeverCharKey.lua. whole: a Hearthstone place is never mixed.
local function CharKey(tbl)
	local n, r = UnitName and UnitName("player"), GetRealmName and GetRealmName()
	local legacy = tostring(n) .. "-" .. tostring(r)
	return ns.ForeverCharKey and ns.ForeverCharKey("hearthstone place (bind)", legacy, tbl, { whole = true }) or legacy
end

local function Bind()
	if not GetBindLocation then
		return nil
	end
	local ok, b = pcall(GetBindLocation)
	return (ok and type(b) == "string" and b ~= "") and b or nil
end

--- Where your bind point is: { map, x, y, how } or nil + why.
local function BindDest()
	local bind = Bind()
	if not bind then
		return nil, "bind location unreadable"
	end
	local db = type(ns.db) == "table" and ns.db.foreverLandings
	local own = db and db.bind and db.bind[CharKey(db.bind)]
	if own and own.name == bind and own.map then
		return { own.map, own.x, own.y, "landed here before" }
	end
	-- An inn or a learned rest place with the same name (ForeverCitySpots / ForeverRestXP).
	for _, s in ipairs(ns.FOREVER_CITY_SPOTS or {}) do
		-- 20 Nov 2026: the village inns carry their town (area id + English name), so "bound to Ratchet" finds one too.
		local town = s.town
		if s.area and C_Map and C_Map.GetAreaInfo then
			local okA, n = pcall(C_Map.GetAreaInfo, s.area)
			if okA and type(n) == "string" and n ~= "" and not (issecretvalue and issecretvalue(n)) then
				town = n
			end
		end
		if s.kind == "inn" and s.map and (MapName(s.map) == bind or (town and town == bind)) then
			return { s.map, s.x, s.y, "inn of " .. bind }
		end
	end
	for _, s in pairs((type(ns.db) == "table" and ns.db.foreverRestSpots) or {}) do
		if s.name == bind then
			return { s.map, s.x, s.y, "rested there before" }
		end
	end
	return nil, ("bound to %s, but MH does not know where that is yet (use your Hearthstone once)"):format(bind)
end

--- The teleports you can use right now: { t, dest = {map,x,y}, cost, waitMin, label }.
local function Teleports()
	local side, out = Side(), {}
	for _, t in ipairs(TELEPORTS) do
		local why
		if t.side and t.side ~= side then
			why = "other faction"
		elseif t.item and (ItemCount(t.item) or 0) < 1 then
			why = "not in your bags"
		elseif not t.item and not Known(t.spell) then
			why = "spell not known"
		elseif t.reagent and (ItemCount(t.reagent) or 0) < 1 then
			why = "no Rune of Teleportation"
		end
		local dest, how
		if not why then
			if t.bind then
				local d, w = BindDest()
				if d then
					dest, how = d, d[4]
				else
					why = w
				end
			else
				local db = type(ns.db) == "table" and ns.db.foreverLandings
				local seen = db and db.spell and db.spell[t.spell]
				if seen then
					dest, how = { seen.map, seen.x, seen.y }, "landed here before"
				elseif t.dest then
					dest, how = t.dest, "the city's inn (until MH sees where you land)"
				else
					why = "landing place not known yet (cast it once)"
				end
			end
		end
		local wait = not why and WaitMin(t) or nil
		if not why and wait == nil then
			why = "cooldown unreadable"
		end
		if why then
			tpWhy[t.id] = why
		else
			tpWhy[t.id] = ("offered: %s, wait %d min"):format(how or "?", math.ceil(wait))
			local name
			if t.item then
				local getName = (C_Item and C_Item.GetItemNameByID) or GetItemInfo
				local ok, n = pcall(getName or function() return nil end, t.item)
				name = ok and n or nil
			else
				local getName = (C_Spell and C_Spell.GetSpellName) or GetSpellInfo
				local ok, n = pcall(getName or function() return nil end, t.spell)
				name = ok and n or nil
			end
			name = (type(name) == "string" and name ~= "") and name or ("spell " .. tostring(t.spell))
			out[#out + 1] = { t = t, dest = dest, waitMin = wait, cost = TP_CAST + TpLoadMin() + wait,
				label = ns:L(t.item and "FTRAVEL_USE_FMT" or "FTRAVEL_CAST_FMT"):format(name) }
		end
	end
	return out
end

-- Learn where a teleport really lands: the spell is cast, the next loading screen ends, we read the position.
local pendingLand
do
	local lev = CreateFrame("Frame")
	pcall(lev.RegisterUnitEvent, lev, "UNIT_SPELLCAST_SUCCEEDED", "player")
	lev:RegisterEvent("PLAYER_ENTERING_WORLD")
	pcall(lev.RegisterEvent, lev, "ZONE_CHANGED_NEW_AREA")
	lev:SetScript("OnEvent", function(_, event, _, _, spellID)
		if event == "UNIT_SPELLCAST_SUCCEEDED" then
			for _, t in ipairs(TELEPORTS) do
				if t.spell == spellID then
					pendingLand = { t = t, at = GetTime(), bind = Bind() }
				end
			end
			return
		end
		if not pendingLand or GetTime() - pendingLand.at > 60 or type(ns.db) ~= "table" then
			return
		end
		local p = pendingLand
		-- 26 Nov 2026: how long from the end of the cast to being there (the loading screen), learned per account: a running
		-- average of the last 10 (ns.db.foreverTpLoad = { n, sec }). Replaces the guessed 1.5 min (Rob's route panel said
		-- "cast Teleport: Moonglade 2 min").
		local took = GetTime() - p.at
		if took > 0 and took < 60 then
			local L = type(ns.db.foreverTpLoad) == "table" and ns.db.foreverTpLoad or { n = 0, sec = 0 }
			local n = math.min((L.n or 0) + 1, 10)
			L.sec = ((L.sec or 0) * (n - 1) + took) / n
			L.n = n
			ns.db.foreverTpLoad = L
		end
		C_Timer.After(1, function()
			local map, x, y = PlayerPos()
			if not (map and x) then
				return
			end
			ns.db.foreverLandings = ns.db.foreverLandings or {}
			local db = ns.db.foreverLandings
			if p.t.bind then
				db.bind = db.bind or {}
				db.bind[CharKey(db.bind)] = { name = p.bind, map = map, x = x, y = y }
			else
				db.spell = db.spell or {}
				db.spell[p.t.spell] = { map = map, x = x, y = y }
			end
		end)
		pendingLand = nil
	end)
end

local LABEL = { boat = "FTRAVEL_BOAT_FMT", zeppelin = "FTRAVEL_ZEPPELIN_FMT", tram = "FTRAVEL_TRAM_FMT",
	portal = "FTRAVEL_PORTAL_FMT", sky = "FTRAVEL_SKY_FMT", loop = "FTRAVEL_LOOP_FMT" }
-- Stormwind and Ironforge are one walk apart on paper, but the walk is long and dangerous: a penalty makes the tram win.
local SUB = { [MAP.STORMWIND] = "SW", [MAP.ELWYNN] = "SW", [MAP.IRONFORGE] = "IF", [MAP.DUN_MOROGH] = "IF" }
local SUB_PENALTY = 8
local ZONE_CHANGE = 2

local function World(map, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local ok, cont, pos = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x / 100, y / 100))
	if not ok or not cont or not pos then
		return nil
	end
	local okXY, wx, wy = pcall(pos.GetXY, pos)
	if not okXY or not wx or (issecretvalue and (issecretvalue(wx) or issecretvalue(wy) or issecretvalue(cont))) then
		return nil
	end
	return cont, wx, wy
end

local function ParentMap(map)
	local ok, info = pcall(C_Map.GetMapInfo, map)
	return ok and info and info.parentMapID or nil
end

function MapName(map) -- the local declared above the teleport code
	local ok, info = pcall(C_Map.GetMapInfo, map)
	return ok and info and info.name or ("map " .. tostring(map))
end

--- Which piece of land a point is on: you can walk between two points only when this is the same.
local function Group(map, x, y)
	if map == MAP.DARNASSUS then
		return "TELD"
	elseif map == MAP.TELDRASSIL then
		return (y and y >= RUTTHERAN_MIN_Y) and "RUT" or "TELD"
	elseif map == MAP.ZEPHRAS then
		return "ZEPH"
	end
	local m, hops = map, 0
	while m and hops < 8 do
		if m == MAP.KALIMDOR then
			return "KAL"
		elseif m == MAP.EK then
			return "EK"
		end
		m = ParentMap(m)
		hops = hops + 1
	end
	local cont = World(map, x or 50, y or 50)
	return (cont == 0 and "EK") or (cont == 1 and "KAL") or nil
end

function Side() -- the local declared above the teleport code
	local f = UnitFactionGroup and UnitFactionGroup("player")
	return (f == "Alliance" and "A") or (f == "Horde" and "H") or nil
end

function PlayerPos() -- the local declared above the teleport code
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not map or not C_Map.GetPlayerMapPosition then
		return map
	end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, map, "player")
	if not ok or not pos then
		return map
	end
	local okXY, x, y = pcall(pos.GetXY, pos)
	if not okXY or not x or (issecretvalue and (issecretvalue(x) or issecretvalue(y))) then
		return map
	end
	return map, x * 100, y * 100
end

--- A graph point: map, x, y, plus its land group and world position (cached on the point).
local function Point(map, x, y)
	local p = { map = map, x = x, y = y, group = Group(map, x, y) }
	p.cont, p.wx, p.wy = World(map, x, y)
	return p
end

local function WalkCost(p, q)
	if not (p.group and p.group == q.group) then
		return nil
	end
	local c = 6 -- unreadable world position: a fixed guess, only used to compare
	if p.wx and q.wx and p.cont == q.cont then
		c = math.sqrt((p.wx - q.wx) ^ 2 + (p.wy - q.wy) ^ 2) / 250
	end
	local sp, sq = SUB[p.map], SUB[q.map]
	if sp and sq and sp ~= sq then
		c = c + SUB_PENALTY
	end
	-- A straight line into another zone is shorter than the road around the mountains: a small price per zone change
	-- (AFGELEID). It is what makes "boat to Stormwind + tram" beat "boat to Menethil + walk through the Wetlands".
	if p.map ~= q.map then
		c = c + ZONE_CHANGE
	end
	return c
end

local function Label(link, toEnd)
	local key = LABEL[link.kind]
	local named
	if toEnd == "b" then
		named = link.bName
	else
		named = link.aName
	end
	local dest = named and ns:L(named) or MapName(link[toEnd][1])
	if link.kind == "loop" then
		return ns:L(key):format(dest, MapName(link.via))
	end
	return ns:L(key):format(dest)
end

--------------------------------------------------------------------------------
-- Flight paths (26 Nov 2026). Rob, at the zeppelin tower outside Orgrimmar with the class quest arrow pointing 4405 m to
-- Thunder Bluff: "waarom zegt hij niet tegen mij nu van, hey, joh, je moet nu de Zeppelin nemen … Waarom alleen maar een
-- pijl die kant op en niet hoe ik kom?" → via sparring "Ja, stuur maar.".
-- Research: docs/forever/VLUCHTEN_2026-11-26.md (mh-research, 26 Nov 2026).
-- - Nodes and paths GEMETEN in the Forever DB2 1.60.1.71139: TaxiNodes (Flags 0x1 = Alliance, 0x2 = Horde; continent 0/1,
--   CharacterBitNumber > 0, at least one TaxiPath), TaxiPath, and the length of each path = 3D sum over TaxiPathNode.
--   Zone x,y AFGELEID from the world position; 64 of 65 within 0.44 map-% of the Wowhead Forever flight master.
-- - Speed 30 yd/s, GEMETEN from 12 of Rob's own flights (yards / 30 within 1 s of each). Frequent Flier (+20%) ignored.
-- - Classic rule (warcraft.wiki.gg patch history: only 6.1.0 allowed flying through unknown points): you fly only INTO
--   points you know, and the point you board at you can learn right there by talking to its master (AFGELEID that you can
--   fly on at once). Whether Forever follows the old or new rule: NOT measured, the old one is the safe one.
-- - Which points you know: learned per character at every flight map (C_TaxiMap.GetAllTaxiNodes, state Current/Reachable;
--   API GEMETEN in Blizzard's forever UI source), plus the world map's list (GetTaxiNodesForMap) only when it shows that
--   it filters (see KnownTaxi). /mh travel prints both.
-- Left out: Nighthaven (druid-only, one way, CharacterBitNumber 0).
-- { id, side, map, x, y, English name }
local FLIGHT_NODES = {
	{ 43, "A", 1425, 11.11, 46.09, "Aerie Peak, The Hinterlands" }, { 18, "H", 1434, 26.82, 77.00, "Booty Bay, Stranglethorn" },
	{ 19, "A", 1434, 27.53, 77.67, "Booty Bay, Stranglethorn" }, { 66, "A", 1422, 42.95, 84.95, "Chillwind Camp, Western Plaguelands" },
	{ 12, "A", 1431, 77.59, 44.38, "Darkshire, Duskwood" }, { 3276, "A", 2548, 60.59, 81.57, "Farholde Keep, Riverglades" },
	{ 70, "H", 1428, 65.58, 24.22, "Flame Crest, Burning Steppes" }, { 20, "H", 1434, 32.51, 29.28, "Grom'gol, Stranglethorn" },
	{ 17, "H", 1417, 73.06, 32.62, "Hammerfall, Arathi" }, { 6, "A", 1455, 55.89, 47.87, "Ironforge, Dun Morogh" },
	{ 21, "H", 1418, 4.06, 44.89, "Kargath, Badlands" }, { 5, "A", 1433, 25.34, 58.99, "Lakeshire, Redridge" },
	{ 67, "A", 1423, 71.70, 49.56, "Light's Hope Chapel, Eastern Plaguelands" },
	{ 68, "H", 1423, 70.45, 47.59, "Light's Hope Chapel, Eastern Plaguelands" },
	{ 7, "A", 1437, 9.52, 59.66, "Menethil Harbor, Wetlands" }, { 71, "A", 1428, 84.38, 68.30, "Morgan's Vigil, Burning Steppes" },
	{ 45, "A", 1419, 65.49, 24.43, "Nethergarde Keep, Blasted Lands" }, { 16, "A", 1417, 45.79, 46.13, "Refuge Pointe, Arathi" },
	{ 76, "H", 1425, 81.70, 81.89, "Revantusk Village, The Hinterlands" }, { 3203, "H", 2548, 59.61, 45.06, "Rog'mar, Riverglades" },
	{ 4, "A", 1436, 56.57, 52.67, "Sentinel Hill, Westfall" }, { 14, "A", 1424, 49.44, 52.10, "Southshore, Hillsbrad" },
	{ 56, "H", 1435, 46.05, 54.68, "Stonard, Swamp of Sorrows" }, { 2, "A", 1453, 71.61, 72.25, "Stormwind, Elwynn" },
	{ 13, "H", 1424, 60.21, 18.75, "Tarren Mill, Hillsbrad" }, { 10, "H", 1421, 45.56, 42.42, "The Sepulcher, Silverpine Forest" },
	{ 8, "A", 1432, 33.94, 50.79, "Thelsamar, Loch Modan" }, { 74, "A", 1427, 37.89, 30.43, "Thorium Point, Searing Gorge" },
	{ 75, "H", 1427, 34.83, 30.58, "Thorium Point, Searing Gorge" }, { 11, "H", 1458, 63.09, 48.32, "Undercity, Tirisfal" },
	{ 28, "A", 1440, 34.50, 48.01, "Astranaar, Ashenvale" }, { 26, "A", 1439, 36.40, 45.62, "Auberdine, Darkshore" },
	{ 48, "H", 1448, 34.42, 53.87, "Bloodvenom Post, Felwood" }, { 55, "H", 1445, 35.57, 31.83, "Brackenwall Village, Dustwallow Marsh" },
	{ 42, "H", 1444, 75.43, 44.31, "Camp Mojache, Feralas" }, { 77, "H", 1413, 44.46, 59.10, "Camp Taurajo, The Barrens" },
	{ 72, "H", 1451, 48.83, 36.72, "Cenarion Hold, Silithus" }, { 73, "A", 1451, 50.68, 34.59, "Cenarion Hold, Silithus" },
	{ 25, "H", 1413, 51.50, 30.41, "Crossroads, The Barrens" }, { 52, "A", 1452, 62.33, 36.64, "Everlook, Winterspring" },
	{ 53, "H", 1452, 60.49, 36.34, "Everlook, Winterspring" }, { 41, "A", 1444, 30.26, 43.32, "Feathermoon, Feralas" },
	{ 30, "H", 1441, 45.02, 49.13, "Freewind Post, Thousand Needles" }, { 39, "A", 1446, 50.95, 29.33, "Gadgetzan, Tanaris" },
	{ 40, "H", 1446, 51.62, 25.52, "Gadgetzan, Tanaris" }, { 79, nil, 1449, 45.30, 5.97, "Marshal's Refuge, Un'Goro Crater" },
	{ 49, "A", 1450, 47.91, 67.11, "Moonglade" }, { 69, "H", 1450, 32.15, 66.33, "Moonglade" },
	{ 37, "A", 1443, 64.67, 10.44, "Nijel's Point, Desolace" }, { 23, "H", 1454, 45.28, 63.75, "Orgrimmar, Durotar" },
	{ 80, nil, 1413, 63.12, 37.11, "Ratchet, The Barrens" }, { 27, "A", 1438, 58.40, 93.93, "Rut'theran Village, Teldrassil" },
	{ 38, "H", 1443, 21.56, 74.04, "Shadowprey Village, Desolace" }, { 61, "H", 1440, 73.26, 61.67, "Splintertree Post, Ashenvale" },
	{ 33, "A", 1442, 36.54, 7.23, "Stonetalon Peak, Stonetalon Mountains" }, { 559, nil, 2482, 68.64, 44.11, "Summit of Eternity, Mount Hyjal" },
	{ 29, "H", 1442, 45.16, 59.89, "Sun Rock Retreat, Stonetalon Mountains" }, { 3242, nil, 2482, 55.10, 82.55, "Tainted Foothills, Mount Hyjal" },
	{ 65, "A", 1448, 62.46, 24.19, "Talonbranch Glade, Felwood" }, { 64, "A", 1447, 11.90, 77.48, "Talrendis Point, Azshara" },
	{ 31, "A", 1444, 89.46, 45.87, "Thalanaar, Feralas" }, { 32, "A", 1445, 67.46, 51.20, "Theramore, Dustwallow Marsh" },
	{ 22, "H", 1456, 46.65, 49.90, "Thunder Bluff, Mulgore" }, { 44, "H", 1447, 21.95, 49.69, "Valormok, Azshara" },
	{ 58, "H", 1440, 12.19, 33.77, "Zoram'gar Outpost, Ashenvale" },
	-- 26 Nov 2026 (Rob in Moonglade: MH sent him to Winterspring, "Polestar die gaf aan … daar is ook een Flightmaster"):
	-- the druid-only Nighthaven masters. DB2 71139 TaxiNodes 62 (A) / 63 (H), CharacterBitNumber 0 (never "discovered":
	-- every druid has them). Zone x,y AFGELEID from their world position, scaled by the two Moonglade nodes 49 and 69;
	-- Wowhead Forever puts Bunthen Plainswind (11798) at 44.4,45.4 and Silva Fil'naveth (11800) at 44.2,45.2 (GEMETEN).
	-- 7th field = the only class that may use it.
	{ 62, "A", 1450, 44.28, 45.22, "Nighthaven, Moonglade", "DRUID" },
	{ 63, "H", 1450, 44.31, 45.61, "Nighthaven, Moonglade", "DRUID" },
}
-- { from, to, yards }: every TaxiPath between those nodes (each pair exists both ways, measured separately).
local FLIGHT_PATHS = {
	{ 2, 4, 2329 }, { 2, 5, 3380 }, { 2, 6, 7757 }, { 2, 12, 3480 }, { 2, 19, 7318 }, { 2, 45, 5282 }, { 2, 71, 4706 },
	{ 4, 2, 2443 }, { 4, 5, 3890 }, { 4, 12, 2897 }, { 4, 19, 5561 },
	{ 5, 2, 3374 }, { 5, 4, 4003 }, { 5, 12, 1812 }, { 5, 71, 1825 }, { 5, 3276, 3962 },
	{ 6, 2, 6310 }, { 6, 7, 3861 }, { 6, 8, 3037 }, { 6, 14, 7938 }, { 6, 16, 7585 }, { 6, 43, 8941 }, { 6, 66, 8816 }, { 6, 67, 10440 }, { 6, 74, 2594 },
	{ 7, 6, 2658 }, { 7, 8, 4877 }, { 7, 14, 3215 }, { 7, 16, 3388 },
	{ 8, 6, 3266 }, { 8, 7, 4564 }, { 8, 16, 4902 }, { 8, 3276, 5531 },
	{ 10, 11, 3345 }, { 10, 13, 2868 },
	{ 11, 10, 3180 }, { 11, 13, 4222 }, { 11, 17, 9014 }, { 11, 21, 14837 }, { 11, 68, 7849 }, { 11, 76, 8530 },
	{ 12, 2, 2629 }, { 12, 4, 2794 }, { 12, 5, 1787 }, { 12, 19, 5135 }, { 12, 45, 2903 },
	{ 13, 10, 2989 }, { 13, 11, 4172 }, { 13, 17, 3532 }, { 13, 76, 5840 },
	{ 14, 6, 6174 }, { 14, 7, 3304 }, { 14, 16, 2214 }, { 14, 43, 2139 }, { 14, 66, 2418 },
	{ 16, 6, 8109 }, { 16, 7, 3776 }, { 16, 8, 5113 }, { 16, 14, 2596 }, { 16, 43, 2152 },
	{ 17, 11, 7763 }, { 17, 13, 3493 }, { 17, 21, 7760 }, { 17, 76, 2705 }, { 17, 3203, 9767 },
	{ 18, 20, 3047 }, { 18, 21, 12190 }, { 18, 56, 7986 },
	{ 19, 2, 6585 }, { 19, 4, 5439 }, { 19, 12, 5242 },
	{ 20, 18, 2422 }, { 20, 21, 9802 }, { 20, 56, 6151 },
	{ 21, 11, 14918 }, { 21, 17, 7881 }, { 21, 18, 12493 }, { 21, 20, 9376 }, { 21, 56, 8424 }, { 21, 70, 2593 }, { 21, 75, 1682 }, { 21, 3203, 3821 },
	{ 22, 23, 6213 }, { 22, 25, 4752 }, { 22, 29, 5439 }, { 22, 30, 6113 }, { 22, 38, 4752 }, { 22, 40, 8693 }, { 22, 42, 7563 }, { 22, 44, 8070 }, { 22, 55, 7149 }, { 22, 77, 2599 },
	{ 23, 22, 6745 }, { 23, 25, 3304 }, { 23, 40, 12500 }, { 23, 44, 2965 }, { 23, 48, 7558 }, { 23, 53, 9582 }, { 23, 55, 6853 }, { 23, 61, 2680 },
	{ 25, 22, 5461 }, { 25, 23, 4252 }, { 25, 29, 4495 }, { 25, 30, 5532 }, { 25, 40, 9093 }, { 25, 42, 7547 }, { 25, 44, 5051 }, { 25, 48, 7603 }, { 25, 55, 4878 }, { 25, 58, 6902 }, { 25, 61, 4871 }, { 25, 77, 2705 }, { 25, 80, 1545 },
	{ 26, 27, 2525 }, { 26, 28, 5270 }, { 26, 32, 20225 }, { 26, 33, 5432 }, { 26, 37, 8723 }, { 26, 41, 14168 }, { 26, 49, 4525 }, { 26, 64, 8981 }, { 26, 65, 5682 },
	{ 27, 26, 2551 },
	{ 28, 26, 4426 }, { 28, 33, 4599 }, { 28, 64, 4428 },
	{ 29, 22, 5227 }, { 29, 25, 4477 }, { 29, 38, 4297 },
	{ 30, 22, 6764 }, { 30, 25, 5810 }, { 30, 40, 2782 }, { 30, 42, 3685 }, { 30, 77, 4111 },
	{ 31, 32, 4780 }, { 31, 39, 5122 }, { 31, 41, 5335 },
	{ 32, 26, 18633 }, { 32, 31, 4887 }, { 32, 37, 10017 }, { 32, 39, 4694 }, { 32, 64, 7052 }, { 32, 80, 3446 },
	{ 33, 26, 5304 }, { 33, 28, 4613 }, { 33, 37, 3803 },
	{ 37, 26, 8458 }, { 37, 32, 9202 }, { 37, 33, 3581 }, { 37, 41, 6949 },
	{ 38, 22, 5331 }, { 38, 29, 5966 }, { 38, 42, 5873 },
	{ 39, 31, 5304 }, { 39, 32, 4606 }, { 39, 73, 5907 }, { 39, 79, 3115 },
	{ 40, 22, 9107 }, { 40, 23, 10495 }, { 40, 25, 9008 }, { 40, 30, 2602 }, { 40, 42, 5973 }, { 40, 55, 6647 }, { 40, 72, 6976 }, { 40, 79, 3218 },
	{ 41, 26, 14014 }, { 41, 31, 4635 }, { 41, 37, 6797 }, { 41, 73, 4774 },
	{ 42, 22, 7777 }, { 42, 25, 7915 }, { 42, 30, 3215 }, { 42, 38, 6016 }, { 42, 40, 6024 }, { 42, 72, 3897 },
	{ 43, 6, 7658 }, { 43, 14, 2039 }, { 43, 16, 2267 }, { 43, 66, 1590 }, { 43, 67, 4922 },
	{ 44, 22, 7700 }, { 44, 23, 3622 }, { 44, 25, 5163 }, { 44, 48, 6955 }, { 44, 53, 3905 }, { 44, 61, 2795 },
	{ 45, 2, 5672 }, { 45, 12, 2748 }, { 45, 71, 6251 },
	{ 48, 23, 7747 }, { 48, 25, 7227 }, { 48, 44, 7221 }, { 48, 53, 5700 }, { 48, 69, 4947 },
	{ 49, 26, 4247 }, { 49, 52, 3900 }, { 49, 65, 1840 },
	{ 52, 49, 3639 }, { 52, 64, 5265 }, { 52, 65, 3670 }, { 52, 3242, 4057 },
	{ 53, 23, 9115 }, { 53, 44, 4078 }, { 53, 48, 5853 }, { 53, 69, 4016 }, { 53, 3242, 4078 },
	{ 55, 22, 6729 }, { 55, 23, 6496 }, { 55, 25, 4848 }, { 55, 40, 6660 },
	{ 56, 18, 7798 }, { 56, 20, 5646 }, { 56, 21, 8555 }, { 56, 70, 5916 }, { 56, 3203, 5085 },
	{ 58, 25, 6827 }, { 58, 61, 5013 },
	{ 61, 23, 2869 }, { 61, 25, 4806 }, { 61, 44, 2870 }, { 61, 58, 4995 },
	{ 64, 26, 9038 }, { 64, 28, 4578 }, { 64, 32, 7242 }, { 64, 52, 5355 }, { 64, 65, 8502 }, { 64, 80, 4062 },
	{ 65, 26, 5622 }, { 65, 49, 2005 }, { 65, 52, 3601 }, { 65, 64, 8465 },
	{ 66, 6, 7782 }, { 66, 14, 2559 }, { 66, 43, 1958 }, { 66, 67, 4390 },
	{ 67, 6, 11024 }, { 67, 43, 4871 }, { 67, 66, 4484 },
	{ 68, 11, 7837 }, { 68, 76, 4232 },
	{ 69, 48, 4713 }, { 69, 53, 4256 },
	{ 70, 21, 2994 }, { 70, 56, 6376 }, { 70, 75, 2154 }, { 70, 3203, 4113 },
	{ 71, 2, 4528 }, { 71, 5, 1884 }, { 71, 45, 6288 }, { 71, 74, 3090 }, { 71, 3276, 3936 },
	{ 72, 40, 7224 }, { 72, 42, 3895 }, { 72, 79, 2896 },
	{ 73, 39, 5652 }, { 73, 41, 5239 }, { 73, 79, 2745 },
	{ 74, 6, 2802 }, { 74, 71, 2865 },
	{ 75, 21, 2090 }, { 75, 70, 2297 },
	{ 76, 11, 8538 }, { 76, 13, 4767 }, { 76, 17, 2785 }, { 76, 68, 4159 },
	{ 77, 22, 3407 }, { 77, 25, 2380 }, { 77, 30, 3750 },
	{ 79, 39, 3100 }, { 79, 40, 3396 }, { 79, 72, 3003 }, { 79, 73, 2823 },
	{ 80, 25, 2041 }, { 80, 32, 3149 }, { 80, 64, 3960 },
	{ 559, 3242, 1866 },
	{ 3203, 17, 9845 }, { 3203, 21, 3607 }, { 3203, 56, 4624 }, { 3203, 70, 3993 },
	{ 3242, 52, 3745 }, { 3242, 53, 3967 }, { 3242, 559, 1849 },
	{ 3276, 5, 3917 }, { 3276, 8, 5193 }, { 3276, 71, 3676 },
	-- Nighthaven, one way (DB2 TaxiPath 315: 62 > 27 Rut'theran; 316: 63 > 22 Thunder Bluff), lengths by mh-research.
	{ 62, 27, 4559 }, { 63, 22, 16313 },
}
local FLY_YD_PER_MIN = 30 * 60 -- GEMETEN 30 yd/s
local FLY_HOP = 0.3 -- landing and taking off again at a point on the way (AFGELEID, small: only to prefer fewer hops)
local NODE_BY_ID = {}
for _, n in ipairs(FLIGHT_NODES) do
	NODE_BY_ID[n[1]] = n
end
--- Step 3 (26 Nov 2026): real minutes. Walking uses your own run speed (GetUnitSpeed's runSpeed: 7 yd/s on foot, more
--- on a mount), with a detour factor for roads and hills (DETOUR, AFGELEID). Returns the multiplier for the planner's
--- base walk unit (distance / 250).
local DETOUR = 1.4
local function WalkFactor()
	local spd = 7
	if GetUnitSpeed then
		local ok, _, run = pcall(GetUnitSpeed, "player")
		if ok and type(run) == "number" and not (issecretvalue and issecretvalue(run)) and run > 0 then
			spd = run
		end
	end
	spd = math.max(7, math.min(spd, 21))
	return 250 * DETOUR / (spd * 60)
end

--- Your own measured flight time from one master to another (seconds), learned at landing; nil = never flown.
local function FlightSeconds(from, to)
	local t = from and to and type(ns.db) == "table" and ns.db.foreverFlightTimes
	return t and t[from .. ">" .. to] or nil
end

local taxiNames = {} -- nodeID -> the client's own (localized) name, read from the world map list
local taxiWhy = "not looked yet" -- for /mh travel

local function TaxiCharKey(tbl)
	local n, r = UnitName and UnitName("player"), GetRealmName and GetRealmName()
	local legacy = tostring(n) .. "-" .. tostring(r)
	return ns.ForeverCharKey and ns.ForeverCharKey("known flight points", legacy, tbl, { whole = true }) or legacy
end

local function LearnedTaxi(create)
	if type(ns.db) ~= "table" then
		return nil
	end
	if create then
		ns.db.foreverTaxiKnown = ns.db.foreverTaxiKnown or {}
	end
	local db = ns.db.foreverTaxiKnown
	if not db then
		return nil
	end
	local k = TaxiCharKey(db)
	if create then
		db[k] = db[k] or {}
	end
	return db[k]
end

--- 7 Dec 2026 (sleeping bag card, Rob: "ik volg jouw advies" = option B): how many flight points MH learned for this
--- character (at a flight map). 0 = MH cannot count flying yet; the card then asks to open a flight map once.
function ns.ForeverTaxiLearnedCount()
	local n = 0
	for id in pairs(LearnedTaxi(false) or {}) do
		if type(id) == "number" then
			n = n + 1
		end
	end
	return n
end

--- The world map's flight point list (GetTaxiNodesForMap) for one continent map: { [nodeID] = true } of the points it
--- calls discovered, and whether that list can be trusted. Trusted only when it visibly filters: it marks a point of
--- your side undiscovered, or it gives fewer points of your side than exist on that continent. (A list with every point
--- of your side, all "discovered", could be a filter that does not work on Forever: ForeverDungeonJournal says exactly
--- that, OpenMap trusts it; candidates both, so the list proves itself or is not used.)
local function WorldMapTaxi(contMap, side)
	if not (C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap) then
		return nil, "GetTaxiNodesForMap missing"
	end
	local ok, list = pcall(C_TaxiMap.GetTaxiNodesForMap, contMap)
	if not ok or type(list) ~= "table" then
		return nil, "GetTaxiNodesForMap unreadable"
	end
	-- 26 Nov 2026: NOT used for "known" any more. GEMETEN by Rob (/mh travel): Forever calls every point discovered
	-- (21/21 and 13/13). Only the client's own (localized) names come from here, for the flight map's slot list below.
	local n = 0
	for _, info in ipairs(list) do
		local id = type(info) == "table" and info.nodeID
		if id and NODE_BY_ID[id] and type(info.name) == "string" and info.name ~= ""
			and not (issecretvalue and issecretvalue(info.name)) then
			taxiNames[id] = info.name
			n = n + 1
		end
	end
	return nil, ("%d names read (not used for known: Forever calls every point discovered)"):format(n)
end

--- Which world continent (0 = Eastern Kingdoms, 1 = Kalimdor) a node is on; cached.
local nodeCont = {}
local function NodeCont(id)
	if nodeCont[id] == nil then
		local nd = NODE_BY_ID[id]
		nodeCont[id] = nd and World(nd[3], nd[4], nd[5]) or false
	end
	return nodeCont[id] or nil
end

--- This class may use this node (the druid-only Nighthaven masters).
local function NodeForMe(nd)
	if not nd[7] then
		return true
	end
	local _, cls = UnitClass("player")
	if cls ~= nd[7] then
		return false
	end
	-- And your own side's master (26 Nov 2026, Rob's /mh travel listed both Nighthaven nodes). GEMETEN in DB2 TaxiNodes
	-- 71139: 62 Flags 1025 + MountCreatureID_1 (as Auberdine, Alliance), 63 Flags 1026 + MountCreatureID_0 (as Thunder
	-- Bluff, Horde) — so nd[2] "A"/"H" is right.
	local fac = UnitFactionGroup and UnitFactionGroup("player")
	local side = (fac == "Alliance" and "A") or (fac == "Horde" and "H") or nil
	return side == nil or nd[2] == side
end

--- { [nodeID] = true } of the flight points this character knows, and how MH knows.
local knownCache = { at = -10, side = nil, set = nil }
local function KnownTaxi(side)
	local now = GetTime and GetTime() or 0
	if knownCache.set and knownCache.side == side and now - knownCache.at < 5 then
		return knownCache.set
	end
	local known, parts = {}, {}
	local learned = LearnedTaxi(false)
	local nl = 0
	for id in pairs(learned or {}) do
		if type(id) == "number" then
			known[id] = true
			nl = nl + 1
		end
	end
	-- Class-only masters (Nighthaven) are known to every character of that class (CharacterBitNumber 0 in DB2).
	for _, nd in ipairs(FLIGHT_NODES) do
		if nd[7] and NodeForMe(nd) then
			known[nd[1]] = true
		end
	end
	local seen = learned and learned.seen or {}
	parts[#parts + 1] = ("learned: %d; flight map seen on Kalimdor: %s, Eastern Kingdoms: %s"):format(nl,
		seen[1] and "yes" or "no (open a flight master there once)", seen[0] and "yes" or "no (open a flight master there once)")
	WorldMapTaxi(MAP.KALIMDOR, side) -- names only
	WorldMapTaxi(MAP.EK, side)
	taxiWhy = table.concat(parts, "; ")
	knownCache.at, knownCache.side, knownCache.set = now, side, known
	return known
end

--- 26 Nov 2026: what MH learned last, for /mh travel (how, when, how many).
local taxiLast = "nothing yet this session"

--- The nearest flight master of your side within `yards`, by world position; nil when none.
local function NearestNode(yards)
	local pmap, px, py = PlayerPos()
	if not (pmap and px) then
		return nil
	end
	local cont, wx, wy = World(pmap, px, py)
	if not wx then
		return nil
	end
	local side, best, bestD = Side(), nil, yards
	for _, nd in ipairs(FLIGHT_NODES) do
		if (not nd[2] or nd[2] == side) and NodeForMe(nd) then
			local c, x, y = World(nd[3], nd[4], nd[5])
			if c == cont and x then
				local d = math.sqrt((x - wx) ^ 2 + (y - wy) ^ 2)
				if d < bestD then
					best, bestD = nd[1], d
				end
			end
		end
	end
	return best
end

--- Name of a flight map slot -> node id of your side (the client's names from the world map list, else English).
local function NodeByName(name)
	if type(name) ~= "string" or name == "" or (issecretvalue and issecretvalue(name)) then
		return nil
	end
	local side = Side()
	for _, nd in ipairs(FLIGHT_NODES) do
		if (not nd[2] or nd[2] == side) and (taxiNames[nd[1]] == name or nd[6] == name) then
			return nd[1]
		end
	end
	return nil
end

-- Learn which flight points you know (26 Nov 2026, Sparring: Rob's SavedVariables had no foreverTaxiKnown at all, because
-- the old code stopped silently when GetTaxiMapID was missing). Method learned by READING Polestar (GPL-3; no code, no
-- table, no number taken): ask every door the client has, and say in /mh travel which one answered.
--  1. At a flight map: C_TaxiMap.GetAllTaxiNodes(GetTaxiMapID()) when both exist (state 0 Current / 1 Reachable), AND the
--     slot list NumTaxiNodes / TaxiNodeGetType / TaxiNodeName (CURRENT, REACHABLE and UNREACHABLE = a point you know;
--     the types are Blizzard's TaxiFrame.lua). A flight map shows every point you know on that continent, so after it
--     the continent counts as "seen" and points that were not on it are forgotten (a reset, a wrong guess).
--  2. "New flight path discovered" (ERR_NEWTAXIPATH): the master within 60 yd.
--  3. Landing after a flight: the master within 60 yd is a point you know.
do
	local function Learn(ids, cont, how)
		local db = LearnedTaxi(true)
		if not db then
			return
		end
		local n = 0
		for id in pairs(ids) do
			if not db[id] then
				n = n + 1
			end
			db[id] = true
		end
		if cont ~= nil then
			db.seen = db.seen or {}
			db.seen[cont] = true
			for id in pairs(db) do
				if type(id) == "number" and NodeCont(id) == cont and not ids[id] then
					db[id] = nil
				end
			end
		end
		taxiLast = ("%s: %d point(s), %d new"):format(how, (function() local c = 0 for _ in pairs(ids) do c = c + 1 end return c end)(), n)
		knownCache.set = nil -- plan again with what you just learned
	end

	local function AtFlightMap()
		local ids, cont, how = {}, nil, {}
		if C_TaxiMap and C_TaxiMap.GetAllTaxiNodes and GetTaxiMapID then
			local okM, map = pcall(GetTaxiMapID)
			if okM and map then
				local ok, list = pcall(C_TaxiMap.GetAllTaxiNodes, map)
				if ok and type(list) == "table" then
					for _, info in ipairs(list) do
						if type(info) == "table" and info.nodeID and NODE_BY_ID[info.nodeID]
							and (info.state == 0 or info.state == 1) then
							ids[info.nodeID] = true
							cont = cont or NodeCont(info.nodeID)
						end
					end
					how[#how + 1] = "GetAllTaxiNodes"
				end
			end
		end
		if NumTaxiNodes and TaxiNodeName and TaxiNodeGetType then
			local okN, num = pcall(NumTaxiNodes)
			if okN and type(num) == "number" then
				local KNOWN = { CURRENT = true, REACHABLE = true, UNREACHABLE = true }
				for i = 1, num do
					local okT, kind = pcall(TaxiNodeGetType, i)
					local okS, name = pcall(TaxiNodeName, i)
					if okT and KNOWN[kind] and okS then
						local id = NodeByName(name)
						if id then
							ids[id] = true
							cont = cont or NodeCont(id)
						end
					end
				end
				how[#how + 1] = "slot list"
			end
		end
		if next(ids) then
			Learn(ids, cont, "flight map (" .. table.concat(how, " + ") .. ")")
		else
			taxiLast = "flight map opened, but no door gave a point (" .. (#how > 0 and table.concat(how, ", ") or "no API") .. ")"
		end
	end

	-- 6 Dec 2026, Forever flights (Rob via Sparring 06-12, letterlijk: "1, 2 ,3 ja , 4 nee"; idea read in FlightGames, which
	-- has no licence: no code or text taken). 1 = a countdown during the flight (ForeverFlightTimer.lua), 2 = the flight
	-- time in the flight map's tooltip, 3 = tidier learning: a loading screen during the flight does not count, nor a
	-- landing far under the known time (< 70%); a weighted average over up to 5 flights instead of (old + new) / 2; and a
	-- /reload in the air keeps the clock (the start is stored per character in server time). 4 (open the flight map by
	-- itself) is NO.
	local PATH_YD = {}
	for _, p in ipairs(FLIGHT_PATHS) do
		PATH_YD[p[1] .. ">" .. p[2]] = p[3]
	end
	local YD_PER_SEC = FLY_YD_PER_MIN / 60
	local HOP_SEC = FLY_HOP * 60 -- landing and taking off again at a stop on the way (AFGELEID, as the planner)

	--- Seconds from node a to node b over the flight paths, through points of your side only (shortest, with the hop
	--- surcharge). Used when the flight map's own route cannot be read.
	local function GraphSeconds(a, b, side)
		local dist, done = { [a] = 0 }, {}
		while true do
			local cur, cd
			for id, d in pairs(dist) do
				if not done[id] and (not cd or d < cd) then
					cur, cd = id, d
				end
			end
			if not cur then
				return nil
			end
			if cur == b then
				return cd
			end
			done[cur] = true
			for _, p in ipairs(FLIGHT_PATHS) do
				if p[1] == cur and not done[p[2]] then
					local nd = NODE_BY_ID[p[2]]
					if nd and (not nd[2] or nd[2] == side) and NodeForMe(nd) then
						local d = cd + p[3] / YD_PER_SEC + (cur ~= a and HOP_SEC or 0)
						if not dist[p[2]] or d < dist[p[2]] then
							dist[p[2]] = d
						end
					end
				end
			end
		end
	end

	--- Seconds of the route the open flight map shows for `slot` (its hops, GetNumRoutes / TaxiGetNodeSlot), or nil.
	local function RouteSeconds(slot)
		if not (GetNumRoutes and TaxiGetNodeSlot and TaxiNodeName) then
			return nil
		end
		local okR, n = pcall(GetNumRoutes, slot)
		if not (okR and type(n) == "number") or (issecretvalue and issecretvalue(n)) or n < 1 or n > 20 then
			return nil
		end
		local secs = 0
		for hop = 1, n do
			local okA, sa = pcall(TaxiGetNodeSlot, slot, hop, true)
			local okB, sb = pcall(TaxiGetNodeSlot, slot, hop, false)
			if not (okA and okB) then
				return nil
			end
			local okNa, na = pcall(TaxiNodeName, sa)
			local okNb, nb = pcall(TaxiNodeName, sb)
			local ia, ib = okNa and NodeByName(na), okNb and NodeByName(nb)
			local yd = ia and ib and PATH_YD[ia .. ">" .. ib]
			if not yd then
				return nil
			end
			secs = secs + yd / YD_PER_SEC + (hop > 1 and HOP_SEC or 0)
		end
		return secs
	end

	--- The trip to flight map slot `slot` from where you stand: seconds, learned (true) or estimated (false), from, to.
	--- nil seconds = unknown (not a point MH knows, or the point you stand at).
	function ns.ForeverFlightSlotTime(slot)
		if not TaxiNodeName then
			return nil
		end
		local okS, name = pcall(TaxiNodeName, slot)
		local to = okS and NodeByName(name) or nil
		local from = NearestNode(60)
		if not (from and to) or from == to then
			return nil, nil, from, to
		end
		local own = FlightSeconds(from, to)
		if own then
			return own, true, from, to
		end
		local secs = RouteSeconds(slot) or GraphSeconds(from, to, Side())
		return secs, false, from, to
	end

	-- 6 Dec 2026 (punt V, Rob: "Ja."): the trip in the air, the countdown's data and the learning moved to the shared
	-- FlightTrips.lua, unchanged, so Midnight uses the same core. This is Forever's door into it (same db keys as before).
	ns.FlightTripSetup({
		keys = { times = "foreverFlightTimes", counts = "foreverFlightCounts", now = "foreverFlightNow" },
		slotTime = ns.ForeverFlightSlotTime,
		nodeName = function(id)
			return ns.ForeverFlightNodeName and ns.ForeverFlightNodeName(id) or "?"
		end,
		whereNow = function()
			return NearestNode(60)
		end,
		landedAt = function()
			return NearestNode(60)
		end,
		checkLanding = true,
		onLanded = function(id)
			if id then
				Learn({ [id] = true }, nil, "landed")
			end
		end,
		onTimed = function(k, secs)
			taxiLast = ("landed, flight %s timed: %d s"):format(k, math.floor(secs + 0.5))
			knownCache.set = nil
		end,
		testDest = function()
			return NearestNode(1e6)
		end,
	})

	local tf = CreateFrame("Frame")
	for _, e in ipairs({ "TAXIMAP_OPENED", "UI_INFO_MESSAGE" }) do
		pcall(tf.RegisterEvent, tf, e)
	end
	tf:SetScript("OnEvent", function(_, event, a, b)
		if event == "TAXIMAP_OPENED" then
			C_Timer.After(0.2, AtFlightMap)
		elseif event == "UI_INFO_MESSAGE" then
			local msg = (type(b) == "string" and b) or (type(a) == "string" and a) or nil
			if msg and ERR_NEWTAXIPATH and msg == ERR_NEWTAXIPATH then
				local id = NearestNode(60)
				if id then
					Learn({ [id] = true }, nil, "new flight path")
				end
			end
		end
	end)
	-- The landing, the flight's time and the TakeTaxiNode hook are in FlightTrips.lua now (ns.FlightTripSetup above).
end

--- /mh travel: which taxi doors this client has (so a silent "no flights" can be told apart from a missing API).
local function TaxiApiLine()
	local function has(f)
		return f and "yes" or "no"
	end
	return ("taxi API: GetTaxiMapID %s, C_TaxiMap.GetAllTaxiNodes %s, NumTaxiNodes %s, TaxiNodeGetType %s, TaxiNodeName %s, GetTaxiNodesForMap %s; last learned: %s"):format(
		has(GetTaxiMapID), has(C_TaxiMap and C_TaxiMap.GetAllTaxiNodes), has(NumTaxiNodes), has(TaxiNodeGetType),
		has(TaxiNodeName), has(C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap), taxiLast)
end

local function TaxiName(id)
	if taxiNames[id] then
		return taxiNames[id]
	end
	local n = NODE_BY_ID[id]
	if not n then
		return "?"
	end
	if (GetLocale and GetLocale() or "enUS") == "enUS" then
		return n[6]
	end
	return MapName(n[3]) -- the zone, in the client's language, rather than an English name
end
ns.ForeverFlightNodeName = TaxiName -- for the flight countdown (ForeverFlightTimer.lua)

--- The link ends and the edges between them never change for one faction: build them once.
local staticBySide = {}
local function StaticGraph(side)
	local _, cls = UnitClass("player")
	local key = (side or "?") .. ":" .. tostring(cls) -- the class decides the druid-only masters
	if staticBySide[key] then
		return staticBySide[key]
	end
	local g = { points = {}, edges = {}, taxiIndex = {} }
	-- 26 Nov 2026: every flight master of your side is a point too (walks to and from it are fixed; which flights you may
	-- take depends on what you know, so those edges are added in Plan).
	for _, n in ipairs(FLIGHT_NODES) do
		if (not n[2] or n[2] == side) and NodeForMe(n) then
			local p = Point(n[3], n[4], n[5])
			p.taxi = n[1]
			g.points[#g.points + 1] = p
			g.taxiIndex[n[1]] = #g.points
		end
	end
	for _, l in ipairs(LINKS) do
		if not l.side or l.side == side then
			g.points[#g.points + 1] = Point(l.a[1], l.a[2], l.a[3])
			local ia = #g.points
			g.points[#g.points + 1] = Point(l.b[1], l.b[2], l.b[3])
			local ib = #g.points
			g.edges[#g.edges + 1] = { from = ia, to = ib, cost = COST[l.kind] or 4, link = l, toEnd = "b" }
			if not l.oneway then
				g.edges[#g.edges + 1] = { from = ib, to = ia, cost = COST[l.kind] or 4, link = l, toEnd = "a" }
			end
		end
	end
	for i = 1, #g.points do
		for j = 1, #g.points do
			if i ~= j then
				local c = WalkCost(g.points[i], g.points[j])
				if c then
					g.edges[#g.edges + 1] = { from = i, to = j, cost = c }
				end
			end
		end
	end
	-- Only keep it when every point could be read; a half-read graph at login is rebuilt on the next call.
	local complete = true
	for _, p in ipairs(g.points) do
		if not (p.group and p.wx) then
			complete = false
		end
	end
	if complete then
		staticBySide[key] = g
	end
	return g
end

--- The plan from the player to (map, x, y): a list of steps, or nil when you can simply walk (or nothing is known).
--- Dijkstra over: the player, every link end on your side, the target. Small (about 30 points), cached for a second.
local cache = { key = nil, at = 0, steps = nil, why = nil }
local pins, SWITCH = {}, 1.5 -- the start each target's plan chose last, and the price of changing it (AFGELEID)
local function Plan(tmap, tx, ty)
	local pmap, px, py = PlayerPos()
	if not (pmap and px and tmap and tx and ty) then
		return nil, "player or target position unreadable"
	end
	-- On a flight (26 Nov 2026): the route is underway; planning again from the air would send you to a master below.
	if UnitOnTaxi and UnitOnTaxi("player") then
		return nil, "on a flight"
	end
	-- The arrow asks ~30 times a second while it waits on a plan: recompute at most once a second for the same target
	-- and map. Moving inside a map does not change which boat is best often enough to matter.
	local key = ("%d>%d:%.1f:%.1f"):format(pmap, tmap, tx, ty)
	local now = GetTime and GetTime() or 0
	if cache.key == key and now - cache.at < 1 then
		return cache.steps, cache.why
	end
	local side = Side()
	local static = StaticGraph(side)
	local nodes = { Point(pmap, px, py) } -- 1 = start, then the link ends (same order as static.points), then the target
	for _, p in ipairs(static.points) do
		nodes[#nodes + 1] = p
	end
	local target = Point(tmap, tx, ty)
	nodes[#nodes + 1] = target
	local it = #nodes
	local edges = {} -- from index -> list of { to, cost, link, toEnd }
	local walkF = WalkFactor()
	local function add(from, to, cost, link, toEnd, tp)
		if not link and not tp then
			cost = cost * walkF -- a walk: your own speed (step 3, 26 Nov 2026)
		end
		edges[from] = edges[from] or {}
		edges[from][#edges[from] + 1] = { to = to, cost = cost, link = link, toEnd = toEnd, tp = tp }
	end
	for _, e in ipairs(static.edges) do -- link rides and walks between link ends: computed once per side
		-- Step 4: a boat or zeppelin you have ridden before: the wait until its next departure + its own ride time.
		add(e.from + 1, e.to + 1, e.link and ns.ForeverLinkCost and ns.ForeverLinkCost(e.link, e.toEnd, e.cost) or e.cost,
			e.link, e.toEnd)
	end
	-- 26 Nov 2026: flights, only INTO points this character knows (the one you board at you learn there).
	local known = KnownTaxi(side)
	for _, f in ipairs(FLIGHT_PATHS) do
		local ia, ib = static.taxiIndex[f[1]], static.taxiIndex[f[2]]
		if ia and ib and known[f[2]] then
			edges[ia + 1] = edges[ia + 1] or {}
			local list = edges[ia + 1]
			-- Your own measured time for this flight wins over yards / 30 (step 3: learned at every landing).
			local own = FlightSeconds(f[1], f[2])
			list[#list + 1] = { to = ib + 1, cost = own and (own / 60 + FLY_HOP) or (f[3] / FLY_YD_PER_MIN + FLY_HOP),
				fly = f[2] }
		end
	end
	-- 26 Nov 2026 (Rob in Moonglade: "The way there: the flight master in Winterspring …" and a moment later "Way to The
	-- Barrens: first use your Hearthstone", both "about 22 min"): two routes of almost the same length, and the
	-- Hearthstone's cooldown ticking down made the plan flip between them. Now the first choice for a target sticks for
	-- 10 minutes unless another start is clearly (SWITCH) quicker: one piece of advice, not two.
	local pinKey = ("%d:%.0f:%.0f"):format(tmap, tx, ty)
	local pin = pins[pinKey]
	if pin and now - pin.at > 600 then
		pin = nil
	end
	local function startCost(identity, c)
		if pin and pin.id ~= identity then
			return c + SWITCH
		end
		return c
	end
	for j = 1, it do -- walks from the start, and walks into the target
		if j ~= 1 then
			local c = WalkCost(nodes[1], nodes[j])
			if c then
				add(1, j, startCost("walk", c), nil)
			end
		end
		if j ~= it and j ~= 1 then
			local c = WalkCost(nodes[j], target)
			if c then
				add(j, it, c, nil)
			end
		end
	end
	-- Teleports (20 Nov 2026): from where you stand to their landing place, then walking from there to the target or to
	-- any link end. Added after the target, so `it` stays the target.
	local okT, tps = pcall(Teleports)
	-- 30 Nov 2026 (Rob in Moonglade, Druid 20: "dan zegt hij cast teleport naar Moonglade, terwijl ik er al ben"): a
	-- teleport that lands on the map you are already on is never a step (Teleport: Moonglade in Moonglade, a Mage city
	-- teleport in that city, the Hearthstone in its town): walking there is the way. Cheap teleports (no cooldown) beat a
	-- long walk inside the same map before. Bug since the planner got teleports (20 Nov), also in 5.13.0. One exception
	-- since 5 Dec, right below: the Hearthstone.
	-- 5 Dec 2026 (Rob in Durotar, Rogue 10, Hearthstone in Razor Hill: "Ga maar 977 meter lopen"; on the options, "b"):
	-- the Hearthstone (and Astral Recall: the same bind point) MAY be a step on your own map, but only when it is ready
	-- (no cooldown left) and walking is more than HEARTH_SAME_MAP_MIN minutes longer. That extra price sits on its edge,
	-- so Dijkstra only picks it when it saves more than that; it is taken off the shown minutes again below. Moonglade
	-- and the Mage city teleports stay out on their own map (the 30 Nov rule).
	local useTps, sameMap = {}, nil
	hearthSameMap = "not on your map (or not ready)"
	for _, tp in ipairs(okT and tps or {}) do
		if tp.dest[1] == pmap then
			if tp.t.bind and tp.waitMin == 0 then
				tp.extra = HEARTH_SAME_MAP_MIN
				useTps[#useTps + 1] = tp
				sameMap = sameMap or tp
			elseif tp.t.bind then
				tpWhy[tp.t.id] = "on your own map, but not ready (cooldown)"
				hearthSameMap = tpWhy[tp.t.id]
			else
				tpWhy[tp.t.id] = "you are already on its landing map"
			end
		else
			tp.extra = nil
			useTps[#useTps + 1] = tp
		end
	end
	for _, tp in ipairs(useTps) do
		local p = Point(tp.dest[1], tp.dest[2], tp.dest[3])
		nodes[#nodes + 1] = p
		local ip = #nodes
		add(1, ip, startCost(tp.t.id, tp.cost + (tp.extra or 0)), nil, nil, tp)
		local c = WalkCost(p, target)
		if c then
			add(ip, it, c, nil)
		end
		for j = 2, it - 1 do
			local cj = WalkCost(p, nodes[j])
			if cj then
				add(ip, j, cj, nil)
			end
		end
	end
	local dist, prev, done = { [1] = 0 }, {}, {}
	for _ = 1, #nodes do
		local u, best = nil, math.huge
		for i = 1, #nodes do
			if not done[i] and dist[i] and dist[i] < best then
				u, best = i, dist[i]
			end
		end
		if not u or u == it then
			break
		end
		done[u] = true
		for _, e in ipairs(edges[u] or {}) do
			local nd = best + e.cost
			if not dist[e.to] or nd < dist[e.to] then
				dist[e.to], prev[e.to] = nd, { from = u, edge = e }
			end
		end
	end
	local steps, why
	if not dist[it] then
		why = ("no route known from %s to %s"):format(tostring(nodes[1].group), tostring(target.group))
	else
		local chain, i = {}, it
		while prev[i] do
			table.insert(chain, 1, prev[i])
			i = prev[i].from
		end
		-- Time per step (20 Nov 2026): the walk to the step plus the ride, in the planner's own units, which are rough
		-- minutes (AFGELEID: chosen to order routes, not measured). Shown as "about N min".
		local lastAt = 0
		local prevFly -- the flight step a next hop extends: one trip, one step ("fly to Thunder Bluff")
		for _, c in ipairs(chain) do
			if c.edge.fly and prevFly then
				prevFly.flyTo = TaxiName(c.edge.fly)
				prevFly.flyToId = c.edge.fly
				prevFly.label = ns:L("FTRAVEL_FLY_FMT"):format(prevFly.flyTo)
				prevFly.min = prevFly.min + c.edge.cost
				prevFly.hops = prevFly.hops + 1
				-- A whole trip you have flown before: its measured time (the hops add their own landings).
				local own = FlightSeconds(prevFly.fromId, c.edge.fly)
				if own then
					prevFly.min = own / 60
				end
				lastAt = lastAt + c.edge.cost
			elseif c.edge.link or c.edge.tp or c.edge.fly then
				local from = nodes[c.from]
				steps = steps or {}
				local min = (dist[c.from] or 0) - lastAt + c.edge.cost
				lastAt = (dist[c.from] or 0) + c.edge.cost
				prevFly = nil
				if c.edge.fly then
					local dest = TaxiName(c.edge.fly)
					prevFly = { kind = "travel", forever = true, mapID = from.map, x = from.x, y = from.y,
						label = ns:L("FTRAVEL_FLY_FMT"):format(dest), flyTo = dest, flyToId = c.edge.fly, fromId = from.taxi,
						link = "fly" .. tostring(from.taxi),
						linkKind = "flight", min = min, hops = 1 }
					prevFly.atRadius = 1
					steps[#steps + 1] = prevFly
				elseif c.edge.tp then
					steps[#steps + 1] = { kind = "travel", forever = true, cast = true, mapID = from.map, x = from.x,
						y = from.y, label = c.edge.tp.label, link = c.edge.tp.t.id, linkKind = "teleport", min = min,
						spell = c.edge.tp.t.spell, item = c.edge.tp.t.item }
				else
					local st = { kind = "travel", forever = true, mapID = from.map, x = from.x, y = from.y,
						label = Label(c.edge.link, c.edge.toEnd), link = c.edge.link.id, linkKind = c.edge.link.kind,
						min = min }
					-- 21 Nov 2026: the platform's master (two zeppelins at one tower), and how close counts as "you are
					-- at it" (half the way to the nearest other stop on that map, at most 2 map-%).
					local fromEnd = (c.edge.toEnd == "b") and "a" or "b"
					st.fromName = c.edge.link[fromEnd .. "Name"] -- 7 Dec 2026: a named port says where you board
						local m = MASTERS[(c.edge.link.id or "") .. fromEnd]
					if m then
						st.x, st.y = m.x, m.y
						st.label = st.label .. " " .. PlatformText(m)
						st.master, st.masterNpc = MasterName(m), m.npc
					end
					st.atRadius = ns.ForeverStopRadius and ns.ForeverStopRadius(st.mapID, st.x, st.y) or nil
					steps[#steps + 1] = st
				end
			else
				prevFly = nil -- a walk in between: a later flight is a new trip
			end
		end
		-- 14 Dec 2026 (idea 7 of 9 from other Forever addons, the idea only): every point of the chosen way, in order, for
		-- the line on the world map. kind = how you get to this point: walk, ride (boat, zeppelin, tram, portal), fly, tp.
		if steps then
			local path = { { map = nodes[1].map, x = nodes[1].x, y = nodes[1].y, cont = nodes[1].cont, wx = nodes[1].wx,
				wy = nodes[1].wy, kind = "start" } }
			for _, c in ipairs(chain) do
				local n = nodes[c.edge.to]
				if n then
					local kind = (c.edge.tp and "tp") or (c.edge.fly and "fly") or (c.edge.link and "ride") or "walk"
					path[#path + 1] = { map = n.map, x = n.x, y = n.y, cont = n.cont, wx = n.wx, wy = n.wy, kind = kind }
				end
			end
			steps.path = path
		end
		if steps then
			steps[#steps + 1] = { kind = "arrive", mapID = tmap, x = tx, y = ty, min = dist[it] - lastAt }
			steps.totalMin = dist[it]
		else
			why = "same land: walk"
		end
		-- Remember the start this plan chose; a start that paid the switch price had it added once: take it off again.
		local first = chain[1] and chain[1].edge
		local identity = (first and first.tp and first.tp.t.id) or "walk"
		-- The same-map Hearthstone price (5 Dec 2026) was only there to choose: the shown minutes do not include it.
		local extra = first and first.tp and first.tp.extra
		if extra and steps then
			steps.totalMin = math.max(0, steps.totalMin - extra)
			if steps[1] and steps[1].min then
				steps[1].min = math.max(0, steps[1].min - extra)
			end
		end
		if sameMap then
			if extra then
				hearthSameMap = ("used: it saves more than %d min of walking"):format(HEARTH_SAME_MAP_MIN)
			else
				hearthSameMap = ("ready, but walking is not more than %d min longer: walk"):format(HEARTH_SAME_MAP_MIN)
			end
			tpWhy[sameMap.t.id] = "on your own map: " .. hearthSameMap
		end
		if pin and pin.id ~= identity then
			if steps then
				steps.totalMin = math.max(0, steps.totalMin - SWITCH)
				if steps[1] and steps[1].min then
					steps[1].min = math.max(0, steps[1].min - SWITCH)
				end
			end
		end
		pins[pinKey] = { id = identity, at = now }
	end
	cache.key, cache.at, cache.steps, cache.why = key, now, steps, why
	return steps, why
end

-- The arrow asks for a plan many times a second; the "no Hearthstone" chat line comes once per target per session.
-- Chat is right here (CLAUDE.md, route arrow): it is an event you might miss, and it stays readable afterwards.
local hearthWarned = {}
if not ns.BuildTravelPlan then
	function ns.BuildTravelPlan(mapID, x, y)
		local ok, steps = pcall(Plan, mapID, x, y)
		steps = ok and steps or nil
		if steps then
			local k = ("%s:%.0f:%.0f"):format(tostring(mapID), x or 0, y or 0)
			if not hearthWarned[k] and NoHearthForTrip(steps) then
				hearthWarned[k] = true
				print("|cffffcc00Midnight Helper:|r " .. ns:L("FTRAVEL_NO_HEARTH_CHAT"))
			end
		end
		return steps
	end
end

--- NativeArrow: true when the target is on the same continent but cannot be walked to (Teldrassil, Rut'theran) or the
--- tram beats the walk (Stormwind <> Ironforge). Then the arrow asks for the plan instead of pointing across the sea.
function ns.ForeverTravelNeedsLink(_, mapID, x, y)
	local ok, steps = pcall(Plan, mapID, x, y)
	return ok and steps ~= nil
end

--- The words for one travel step (shared by the sentence and the route panel); nil for the final walk.
function ns.ForeverTravelStepText(s)
	if s.kind == "travel" and s.cast then
		return s.label -- "cast Teleport: Stormwind" happens where you stand: no "in <zone>"
	elseif s.kind == "travel" and s.flyTo then
		return ns:L("FTRAVEL_FLY_IN_FMT"):format(MapName(s.mapID), s.flyTo)
	elseif s.kind == "travel" then
		return ns:L("FTRAVEL_IN_FMT"):format(s.label, s.fromName and ns:L(s.fromName) or MapName(s.mapID))
	end
	return nil
end

--- One sentence for a window ("The way there: …"). nil, true = you can walk there; nil = not known.
function ns.ForeverTravelSentence(mapID, x, y)
	local ok, steps, why = pcall(Plan, mapID, x, y)
	if not (ok and steps) then
		return nil, ok and why == "same land: walk"
	end
	local parts = {}
	for _, s in ipairs(steps) do
		local p = ns.ForeverTravelStepText(s)
		if p then
			parts[#parts + 1] = p
		end
	end
	local sentence = table.concat(parts, ns:L("FTRAVEL_THEN")) .. "."
	if steps.totalMin then
		sentence = sentence .. " " .. ns:L("FTRAVEL_ABOUT_FMT"):format(math.max(1, math.floor(steps.totalMin + 0.5)))
	end
	if NoHearthForTrip(steps) then
		sentence = sentence .. " " .. ns:L("FTRAVEL_NO_HEARTH")
	end
	return sentence
end

--- 26 Nov 2026 (trainer arrow by travel time, not by straight line): the planner's minutes from where you stand to
--- (map, x, y), and how ("plan" = boats/teleports, "walk" = same land). nil when unknown (position unreadable, no route).
--- The minutes are the planner's own rough units (AFGELEID), good for choosing, shown as "about N min".
function ns.ForeverTravelMinutes(mapID, x, y)
	local ok, steps, why = pcall(Plan, mapID, x, y)
	if not ok then
		return nil
	end
	if steps and steps.totalMin then
		return steps.totalMin, "plan"
	end
	if why == "same land: walk" then
		local pmap, px, py = PlayerPos()
		if pmap and px then
			local c = WalkCost(Point(pmap, px, py), Point(mapID, x, y))
			if c then
				return c * WalkFactor(), "walk"
			end
		end
	end
	return nil
end

--- 11 Dec 2026 ("I have 30 minutes", ForeverTime.lua): walking minutes between two places that are NOT where you stand,
--- with the planner's own walk cost and your run speed. nil when they are not on the same land (boats are only planned
--- from where you stand: ns.ForeverTravelMinutes). Rough, like every planner minute (AFGELEID).
function ns.ForeverWalkMinutes(m1, x1, y1, m2, x2, y2)
	local ok, c = pcall(function()
		return WalkCost(Point(m1, x1, y1), Point(m2, x2, y2))
	end)
	if ok and type(c) == "number" then
		return c * WalkFactor()
	end
	return nil
end

--- 26 Nov 2026 (class quest card, Rob: "waarom alleen maar een pijl die kant op en niet hoe ik kom?"): one line for a
--- card or chat, "The way there: the zeppelin … (about N min)." or "The way there: walk (about N min).". nil = unknown.
function ns.ForeverWayLine(mapID, x, y)
	local s, walk = ns.ForeverTravelSentence(mapID, x, y)
	if s then
		return ns:L("FWEAP_ROUTE_LABEL") .. " " .. s
	end
	if walk then
		local min = ns.ForeverTravelMinutes(mapID, x, y)
		if min then
			return ns:L("FWEAP_ROUTE_LABEL") .. " " .. ns:L("FTRAVEL_WALK_FMT"):format(math.max(1, math.floor(min + 0.5)))
		end
	end
	return nil
end

--- /mh travel: where MH thinks you are, and the plan to the arrow's current target.
function ns.ForeverTravelSlash()
	local P = "|cffffcc00Midnight Helper:|r "
	local pmap, px, py = PlayerPos()
	print(P .. ("travel: you are on %s (%s) %s, land %s, side %s"):format(MapName(pmap or 0), tostring(pmap),
		px and ("%.1f,%.1f"):format(px, py) or "?", tostring(pmap and Group(pmap, px, py)), tostring(Side())))
	local hs = HearthCount()
	print(("  hearthstone (item %d): %s; bound to %s"):format(HEARTHSTONE, hs == nil and "count unreadable" or tostring(hs),
		tostring(Bind() or "?")))
	-- Flight points (26 Nov 2026): which ones MH thinks you know, and from where. Compare with your flight map.
	knownCache.set = nil
	local okK, known = pcall(KnownTaxi, Side())
	local names = {}
	for id in pairs(okK and known or {}) do
		names[#names + 1] = ("%s (%d)"):format(TaxiName(id), id)
	end
	table.sort(names)
	print(("  flight points you know: %d — %s"):format(#names, taxiWhy))
	print("  " .. TaxiApiLine())
	print(("  walking speed used: %.1f yd/s (run speed, with a detour factor %.1f); flights you timed yourself: %d"):format(
		250 * DETOUR / (WalkFactor() * 60), DETOUR, (function()
			local c = 0
			for _ in pairs(type(ns.db) == "table" and ns.db.foreverFlightTimes or {}) do
				c = c + 1
			end
			return c
		end)()))
	if ns.ForeverRoutePanelLine then
		print("  " .. ns.ForeverRoutePanelLine())
	end
	if ns.ForeverRouteMapLine then
		print("  " .. ns.ForeverRouteMapLine())
	end
	if ns.ForeverTransportLine then
		print("  " .. ns.ForeverTransportLine())
	end
	if #names > 0 then
		print("    " .. table.concat(names, ", "))
	end
	-- Teleports: which ones the planner may use now, and why the others are left out (20 Nov 2026).
	pcall(Teleports)
	for _, t in ipairs(TELEPORTS) do
		if tpWhy[t.id] and tpWhy[t.id] ~= "other faction" then
			print(("  teleport %s (%s %d): %s"):format(t.id, t.item and "item" or "spell", t.item or t.spell, tpWhy[t.id]))
		end
	end
	if ns.ForeverSeenCount then
		print(("  NPC places learned by talking to them (trainers, vendors): %d"):format(ns.ForeverSeenCount()))
	end
	local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
	if not lead then
		print("  no arrow target. Set one (a trainer, a vendor) and type /mh travel again.")
		return
	end
	local steps, why = Plan(lead.mapID, lead.x, lead.y)
	print(("  target: %s on %s (%s) %.1f,%.1f, land %s"):format(tostring(lead.name), MapName(lead.mapID),
		tostring(lead.mapID), lead.x or 0, lead.y or 0, tostring(Group(lead.mapID, lead.x, lead.y))))
	print(("  hearthstone on your own map (only when walking is more than %d min longer): %s"):format(HEARTH_SAME_MAP_MIN,
		hearthSameMap))
	if not steps then
		print("  no travel step: " .. tostring(why))
		return
	end
	-- 26 Nov 2026 (Sparring on Rob's /mh travel): say per step where its minutes come from, not one blanket "rough".
	local crosses = false
	for i, s in ipairs(steps) do
		if s.kind == "travel" then
			local src
			if s.linkKind == "flight" then
				src = FlightSeconds(s.fromId, s.flyToId) and "flight timed by you" or "flight: distance / 30 yd/s"
			elseif s.linkKind and CROSSING[s.linkKind] then
				src = "ride + wait: learned departures, else an estimate"
			else
				src = "estimated"
			end
			if s.linkKind and CROSSING[s.linkKind] then
				crosses = true
			end
			print(("  %d. %s — %s %.1f,%.1f (%s), about %.1f min (%s)"):format(i, s.label, MapName(s.mapID), s.x, s.y,
				s.link, s.min or 0, src))
		elseif s.kind == "arrive" then
			print(("  then walk to the target, about %.1f min (walk: estimated from your run speed)"):format(s.min or 0))
		end
	end
	print(("  total: about %.1f min (the sum of the steps above)"):format(steps.totalMin or 0))
	-- Only the real reason (MH knows which one it is).
	local hc = HearthCount()
	local hearthWhy
	if NoHearthForTrip(steps) then
		hearthWhy = "YES (crosses the water, no Hearthstone in your bags)"
	elseif not crosses then
		hearthWhy = "no (the route does not cross the water)"
	elseif hc == nil then
		hearthWhy = "no (the Hearthstone count is unreadable here)"
	else
		hearthWhy = ("no (you have a Hearthstone: %d)"):format(hc)
	end
	print("  no-hearthstone warning: " .. hearthWhy)
end

--------------------------------------------------------------------------------
-- Find → Travel (18 Nov 2026, Rob via sparring: "ik ben nu op zoek naar de zeppelins in ogrimar en heb geen idee hoe ik
-- daar kom … kortom … HELP !!!" → "ja"). Every boat, zeppelin, tram, portal and skycutter stop as a place to walk to,
-- named after where it goes. The planner's LINKS above, plus TRAVEL_EXTRA: crossings the planner leaves out (both ends
-- on one continent) but a player still looks for. Nothing here changes the planner.
--------------------------------------------------------------------------------
-- Research of 18 Nov 2026 (mh-research; docs/forever/REIZEN_2026-11-18.md). Stops = DB2 TaxiPathNode stops (Delay > 0)
-- of build 1.60.1.70959, converted to the zone map (AFGELEID). Whether the server really runs them: NOT measured.
local TRAVEL_EXTRA = {
	-- Grom'gol <> Undercity, path 301. Masters Squibby Overspeck 12137 (STV 31.5,29.4) and Hin Denburg 3150
	-- (Tirisfal 61.8,59.0), Wowhead Forever; object 176495 "Zeppelin - Grom'Gol to Undercity". Same towers as H1/H2.
	{ id = "X1", kind = "zeppelin", side = "H", a = { MAP.STV, 31.48, 29.10 }, b = { MAP.TIRISFAL, 61.92, 58.92 } },
	-- Feathermoon ferry, path 303: mainland dock <> Sardor Isle. Wowhead Forever object 177233 "Feathermoon Ferry".
	-- side A = it lands at the Alliance stronghold (AFGELEID; DB2 has no side for transports).
	{ id = "X2", kind = "boat", side = "A", a = { MAP.FERALAS, 43.13, 42.76 }, b = { MAP.FERALAS, 31.01, 39.51 },
		-- aName (Fable check, 18 Nov 2026): the way back left Feathermoon "to Feralas" while you are in Feralas; it goes to
		-- the Forgotten Coast (games.gg; DB2 AreaTable 1108).
		aName = "FTRAVEL_FORGOTTEN_COAST", bName = "FTRAVEL_FEATHERMOON" },
}

-- A line under a stop that is hard to find from the nearest city. [link id .. "a"/"b"] = locale key. Directions from the
-- Wowhead Classic guide "Flight Points, Zeppelins, and Ships" + Warcraft Wiki; platform sides fit the DB2 stops.
local STOP_NOTE = {
	H1a = "FTRAVEL_NOTE_ORG", H2a = "FTRAVEL_NOTE_ORG",
	H1b = "FTRAVEL_NOTE_UC", X1b = "FTRAVEL_NOTE_UC",
	-- Thunder Bluff has no zeppelin (no zeppelin path touches Mulgore in DB2, GEMETEN); the flight TB <> Orgrimmar exists
	-- (TaxiPath 387/42). The skycutter in Mulgore is the stop a Thunder Bluff player sees first, so the line goes there.
	S2b = "FTRAVEL_NOTE_TB",
}

local function TitleCase(s)
	return (s:gsub("^%l", string.upper))
end

--- 21 Nov 2026: the board point of a stop (the master when the platform has one) and how near counts as "there".
local function BoardPoint(link, endKey)
	local m = MASTERS[(link.id or "") .. endKey]
	local e = link[endKey]
	if m then
		return e[1], m.x, m.y, m
	end
	return e[1], e[2], e[3], nil
end

--- Radius in map-% within which you stand AT a stop: half the way to the nearest other stop on the same map, at most
--- 2 (the old fixed value). At Orgrimmar's tower the two platforms are 1.3 apart (GEMETEN in the DB2 stops), at
--- Grom'gol the masters 0.4; at Auberdine three piers 3.0-4.4 apart.
function ns.ForeverStopRadius(map, x, y)
	local best
	for _, list in ipairs({ LINKS, TRAVEL_EXTRA }) do
		for _, link in ipairs(list) do
			for _, k in ipairs({ "a", "b" }) do
				local m, px, py = BoardPoint(link, k)
				if m == map then
					local d = math.sqrt((px - x) ^ 2 + (py - y) ^ 2)
					if d > 0.05 and (not best or d < best) then
						best = d
					end
				end
			end
		end
	end
	return best and math.min(2, best / 2) or 2
end

--- { kind = "transport", name, side ("A"/"H"/"both"), map, x, y, note } for every stop of every crossing, both ends
--- unless the crossing runs one way.
function ns.ForeverTravelTransportSpots()
	local out = {}
	local function add(link, from, to, toName, endKey)
		local dest = toName and ns:L(toName) or MapName(to[1])
		local label = LABEL[link.kind] or "FTRAVEL_BOAT_FMT"
		local name
		if link.kind == "loop" then
			name = ns:L(label):format(dest, MapName(link.via))
		else
			name = ns:L(label):format(dest)
		end
		local side = (link.side == "A" or link.side == "H") and link.side or "both"
		local noteKey = STOP_NOTE[(link.id or "") .. endKey]
		local map, x, y, m = BoardPoint(link, endKey)
		if m then
			name = name .. " " .. PlatformText(m)
		end
		out[#out + 1] = { kind = "transport", name = TitleCase(name), side = side, map = map, x = x, y = y,
			note = noteKey and ns:L(noteKey) or nil, linkKind = link.kind, master = m and m.npc or nil }
	end
	for _, list in ipairs({ LINKS, TRAVEL_EXTRA }) do
		for _, link in ipairs(list) do
			add(link, link.a, link.b, link.bName, "a")
			if not link.oneway then
				add(link, link.b, link.a, link.aName, "b")
			end
		end
	end
	return out
end

--------------------------------------------------------------------------------
-- Step 3 (26 Nov 2026): the route as a small panel, and a mark on the flight map. Rob via Sparring: "Ik volg sowieso
-- jouw advies … gaan we door tot jullie eigenlijk klaar zijn". Idea (numbered steps with an icon and a time, a total,
-- steps that drop off when done; a label on the flight map's button) from READING Polestar (GPL-3): no code taken.
-- The panel shows the same plan the arrow follows (Plan), so they cannot disagree; a step you finished is simply not in
-- the next plan any more. Switch in Quiet helpers (on); the cross hides it until the target changes.
-- The flight map: the destination's button (TaxiButton<slot>, Blizzard's TaxiFrame) gets a gold ring and "MH: fly
-- here". MH never calls TakeTaxiNode: you click yourself.
--------------------------------------------------------------------------------
local RP_W, RP_ROWS = 320, 7
local rp, rpClosedFor, rpWhy = nil, nil, "not looked yet"

function ns.IsForeverRoutePanelOn()
	return not (type(ns.db) == "table" and ns.db.foreverRoutePanel == false)
end

function ns.SetForeverRoutePanel(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverRoutePanel = nil
	else
		ns.db.foreverRoutePanel = false
		if rp then
			rp:Hide()
		end
	end
end

local ICON_WALK = "Interface\\Icons\\Ability_Rogue_Sprint"
local ICON_RIDE = "Interface\\Icons\\INV_Misc_Map_01"
local function StepIcon(s)
	if s.kind == "arrive" then
		return ICON_WALK
	end
	if s.spell and C_Spell and C_Spell.GetSpellTexture then
		local ok, t = pcall(C_Spell.GetSpellTexture, s.spell)
		if ok and t then
			return t
		end
	end
	if s.item then
		local fn = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
		local ok, t = pcall(fn or function() return nil end, s.item)
		if ok and t then
			return t
		end
	end
	if s.linkKind == "flight" then
		return Side() == "A" and "Interface\\Icons\\Ability_Mount_Gryphon_01" or "Interface\\Icons\\Ability_Mount_Wyvern_01"
	end
	return ICON_RIDE
end

local function BuildPanel()
	if rp then
		return rp
	end
	local Style = ns.ForeverStyle
	local f = CreateFrame("Frame", "MidnightHelperForeverRoutePanel", UIParent, "BackdropTemplate")
	f:SetSize(RP_W, 80)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local pos = type(ns.db) == "table" and ns.db.foreverRoutePanelPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -40, 60)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rpp, x, y = self:GetPoint(1)
			ns.db.foreverRoutePanelPos = { p, rpp, x, y }
		end
	end)
	local t = Style and Style.T and Style.T() or { gold = { 1, 0.82, 0 }, text = { 1, 1, 1 }, dim = { 0.7, 0.7, 0.7 } }
	local function fs(role, size, color, w)
		local s = (Style and Style.Text) and Style.Text(f, role, size, color) or f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		s._mhSkinned = true
		s:SetJustifyH("LEFT")
		if w then
			s:SetWidth(w)
		end
		return s
	end
	f.head = fs("head2", 12, t.gold, RP_W - 40)
	f.head:SetPoint("TOPLEFT", 12, -10)
	f.total = fs("text", 12, t.dim, RP_W - 24)
	f.total:SetPoint("TOPLEFT", f.head, "BOTTOMLEFT", 0, -3)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	close:HookScript("OnClick", function()
		rpClosedFor = f.leadKey
	end)
	f.rows = {}
	for i = 1, RP_ROWS do
		local r = {}
		r.icon = f:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(20, 20)
		r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
		r.text = fs("text", 12, t.text, RP_W - 24 - 26 - 52)
		r.text:SetWordWrap(true)
		r.min = fs("text", 12, t.gold, 50)
		r.min:SetJustifyH("RIGHT")
		f.rows[i] = r
	end
	if Style and Style.SkinOnShow then
		Style.SkinOnShow(f)
	end
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size, Escape closes
	end
	f:Hide()
	rp = f
	return f
end

-- 26 Nov 2026: minutes:seconds per step, and the total is the sum of exactly those rounded steps, so the panel adds up.
-- (Was whole minutes with a minimum of 1 per step: "2 min" + "1 min" under a total of "about 2 min" in Rob's panel.)
local function StepSec(m)
	return math.max(1, math.floor((m or 0) * 60 + 0.5))
end

local function MssText(sec)
	return ("%d:%02d"):format(math.floor(sec / 60), sec % 60)
end

local function MinText(m)
	return MssText(StepSec(m))
end
ns.ForeverRouteMss = MssText -- for the scratch test

local function PanelUpdate()
	if not ns.IsForeverRoutePanelOn() then
		rpWhy = "switched off (Quiet helpers)"
		if rp then
			rp:Hide()
		end
		return
	end
	local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
	if not (lead and lead.mapID and lead.x) then
		rpWhy = "no arrow target"
		if rp then
			rp:Hide()
		end
		return
	end
	local key = ("%d:%.1f:%.1f"):format(lead.mapID, lead.x, lead.y)
	if rpClosedFor == key then
		rpWhy = "you closed it for this target"
		return
	end
	rpClosedFor = nil
	local ok, steps, why = pcall(Plan, lead.mapID, lead.x, lead.y)
	if not (ok and steps) then
		rpWhy = "no travel steps: " .. tostring(ok and why or steps)
		if rp then
			rp:Hide()
		end
		return
	end
	local f = BuildPanel()
	f.leadKey = key
	f.head:SetText(ns.UTF8Upper(ns:L("FROUTE_TITLE") .. ": " .. tostring(lead.name or MapName(lead.mapID))))
	-- Total time, and the straight distance when it can be read (same continent).
	local sum = 0
	for _, s in ipairs(steps) do
		sum = sum + StepSec(s.min)
	end
	local total = ns:L("FROUTE_ABOUT_FMT"):format(MssText(sum))
	local pmap, px, py = PlayerPos()
	if pmap and px then
		local c1, x1, y1 = World(pmap, px, py)
		local c2, x2, y2 = World(lead.mapID, lead.x, lead.y)
		if c1 and c1 == c2 and x1 and x2 then
			local yd = math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2)
			total = total .. "  ·  " .. (ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(yd)
				or ("%d yd"):format(math.floor(yd + 0.5)))
		end
	end
	f.total:SetText(total)
	local y = 10 + (f.head:GetStringHeight() or 12) + 3 + (f.total:GetStringHeight() or 12) + 8
	local n = 0
	for i, s in ipairs(steps) do
		local r = f.rows[i]
		if not r then
			break
		end
		n = i
		local text = (s.kind == "arrive") and ns:L("FROUTE_WALK_FMT"):format(tostring(lead.name or MapName(lead.mapID)))
			or ns.ForeverTravelStepText(s) or s.label or "?"
		r.icon:SetTexture(StepIcon(s))
		r.text:SetText(("%d. %s"):format(i, (ns.CapFirst and ns.CapFirst(text)) or text)) -- 19 Dec 2026: capital, the text stays lower case
		r.min:SetText(MinText(s.min))
		r.icon:ClearAllPoints()
		r.icon:SetPoint("TOPLEFT", 12, -y)
		r.text:ClearAllPoints()
		r.text:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, -2)
		r.min:ClearAllPoints()
		r.min:SetPoint("TOPRIGHT", f, "TOPRIGHT", -12, -y - 2)
		r.icon:Show()
		r.text:Show()
		r.min:Show()
		y = y + math.max(22, (r.text:GetStringHeight() or 12) + 8)
	end
	for i = n + 1, RP_ROWS do
		f.rows[i].icon:Hide()
		f.rows[i].text:Hide()
		f.rows[i].min:Hide()
	end
	f:SetHeight(y + 8)
	f:Show()
	rpWhy = ("shown: %d step(s) to %s"):format(n, tostring(lead.name))
end

function ns.ForeverRoutePanelLine()
	return "route panel: " .. (ns.IsForeverRoutePanelOn() and "on" or "off") .. "; " .. rpWhy
end

if C_Timer and C_Timer.NewTicker then
	C_Timer.NewTicker(2, function()
		local ok, err = pcall(PanelUpdate)
		if not ok then
			rpWhy = "error: " .. tostring(err) -- /mh travel shows it (silence rule)
		end
	end)
end

-- The flight map mark.
do
	local mark
	local function Mark(btn)
		if not mark then
			mark = CreateFrame("Frame", nil, UIParent)
			mark:SetFrameStrata("TOOLTIP")
			mark.ring = mark:CreateTexture(nil, "OVERLAY")
			mark.ring:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
			mark.ring:SetBlendMode("ADD")
			mark.ring:SetVertexColor(1, 0.82, 0.2, 1)
			mark.label = mark:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
			mark.label:SetTextColor(1, 0.85, 0.3)
			mark.label:SetShadowOffset(1, -1)
		end
		mark:SetParent(btn)
		mark:SetFrameStrata("TOOLTIP")
		mark:ClearAllPoints()
		mark:SetAllPoints(btn)
		local w = (btn:GetWidth() or 16) * 3.2
		mark.ring:SetSize(w, w)
		mark.ring:ClearAllPoints()
		mark.ring:SetPoint("CENTER", btn, "CENTER")
		mark.label:ClearAllPoints()
		mark.label:SetPoint("BOTTOM", btn, "TOP", 0, 6)
		mark.label:SetText(ns:L("FTRAVEL_MAP_HERE"))
		mark:Show()
	end
	local ev = CreateFrame("Frame")
	pcall(ev.RegisterEvent, ev, "TAXIMAP_OPENED")
	pcall(ev.RegisterEvent, ev, "TAXIMAP_CLOSED")
	ev:SetScript("OnEvent", function(_, event)
		if event == "TAXIMAP_CLOSED" then
			if mark then
				mark:Hide()
			end
			return
		end
		C_Timer.After(0.3, function()
			local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
			if not (lead and NumTaxiNodes and TaxiNodeName) then
				return
			end
			local okP, steps = pcall(Plan, lead.mapID, lead.x, lead.y)
			local here = NearestNode(60)
			local dest
			for _, s in ipairs(okP and steps or {}) do
				if s.linkKind == "flight" and s.fromId == here then
					dest = s.flyToId
					break
				end
			end
			if not dest then
				return
			end
			local okN, num = pcall(NumTaxiNodes)
			for i = 1, (okN and num or 0) do
				local okS, name = pcall(TaxiNodeName, i)
				if okS and NodeByName(name) == dest then
					local btn = _G["TaxiButton" .. i]
					if btn then
						Mark(btn)
					end
					return
				end
			end
		end)
	end)
end

--------------------------------------------------------------------------------
-- The way on the world map (14 Dec 2026; idea 7 of 9 from other Forever addons: Twinmap draws a travel line. The idea
-- only, no code; Rob via Sparring 14-12 on the list 1-9: "Ehm, alle 9"). The same plan as the arrow and the route
-- panel (Plan's steps.path), drawn as dots on the open world map: walking white, boat/zeppelin/tram/portal blue, a flight
-- gold (a straight line between the two flight masters: the real flight path bends, AFGELEID). A teleport is a jump:
-- no line, only the dot where you land. Shown with the route panel's switch (Quiet helpers). Drawn the way the gather
-- spots are (ForeverGatherSpots.lua): Blizzard's canvas, or OpenMap's stitched view through its public API.
-- NOT GEMETEN: C_Map.GetMapPosFromWorldPos onto a continent or the whole world in Forever. A point it cannot place is
-- skipped and counted; /mh travel prints "map line: ...".
--------------------------------------------------------------------------------
do
	local LINE_COLOR = { walk = { 1, 1, 1 }, ride = { 0.35, 0.7, 1 }, fly = { 1, 0.82, 0.2 } }
	local CAP = 900
	local overlay, dots, shown = nil, {}, nil
	local lineWhy = "the world map was not opened yet"

	local function Canvas()
		local wm = _G.WorldMapFrame
		if wm and wm.GetCanvas then
			local ok, c = pcall(wm.GetCanvas, wm)
			if ok and c then
				return c, wm
			end
		end
		return nil, wm
	end

	local function OpenMap()
		local api = _G.OpenMapAPI
		if type(api) == "table" and type(api.IsStitched) == "function" then
			local ok, on = pcall(api.IsStitched)
			return api, ok and on == true
		end
		return nil, false
	end

	--- A path point on the shown map (0..1, may lie a bit outside), or nil.
	local function OnShown(p, map, api, stitched)
		if stitched then
			local okU, u, v = pcall(api.WorldFromMap, p.map, p.x / 100, p.y / 100)
			if okU and u then
				local okC, cx, cy = pcall(api.MapFromWorld, map, u, v)
				if okC and cx then
					return cx, cy
				end
			end
			return nil
		end
		if p.map == map then
			return p.x / 100, p.y / 100
		end
		if not (p.cont and p.wx and C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D) then
			return nil
		end
		local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, p.cont, CreateVector2D(p.wx, p.wy), map)
		if not (ok and pos) then
			return nil
		end
		local okXY, x, y = pcall(pos.GetXY, pos)
		if not okXY or not x or (issecretvalue and (issecretvalue(x) or issecretvalue(y))) then
			return nil
		end
		return x, y
	end

	local function Dot(i)
		local d = dots[i]
		if not d then
			d = overlay:CreateTexture(nil, "OVERLAY")
			d:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
			dots[i] = d
		end
		return d
	end

	local function Draw()
		local canvas, wm = Canvas()
		if not canvas then
			lineWhy = "no WorldMapFrame canvas on this client"
			return
		end
		if not overlay then
			overlay = CreateFrame("Frame", nil, canvas)
			overlay:SetAllPoints(canvas)
		end
		-- Above everything on the canvas, measured each draw (same reason as the gather dots).
		local level = (canvas:GetFrameLevel() or 1) + 20
		if canvas.GetChildren then
			for _, k in ipairs({ canvas:GetChildren() }) do
				if k ~= overlay and k.GetFrameLevel then
					level = math.max(level, (k:GetFrameLevel() or 0) + 12)
				end
			end
		end
		local api, stitched = OpenMap()
		if stitched and api.ArtTopLevel then
			local ok, top = pcall(api.ArtTopLevel)
			if ok and type(top) == "number" then
				level = math.max(level, top + 6)
			end
		end
		overlay:SetFrameLevel(math.min(level, 9000))
		for _, d in ipairs(dots) do
			d:Hide()
		end
		if not ns.IsForeverRoutePanelOn() then
			lineWhy = "switched off (Quiet helpers, the route panel's switch)"
			return
		end
		local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
		if not (lead and lead.mapID and lead.x) then
			lineWhy = "no arrow target"
			return
		end
		local ok, steps, why = pcall(Plan, lead.mapID, lead.x, lead.y)
		local path = ok and steps and steps.path
		if not path then
			lineWhy = "no travel steps: " .. tostring(ok and why or steps)
			return
		end
		local map = wm.GetMapID and wm:GetMapID()
		local w, h = canvas:GetWidth() or 0, canvas:GetHeight() or 0
		if not map or w <= 0 or h <= 0 then
			lineWhy = "the world map has no map id or no size yet"
			shown = nil
			return
		end
		local size = math.max(5, w / 220)
		local gap = size * 1.8
		local i, skipped = 0, 0
		local function Put(x, y, c, s)
			if i >= CAP or x < -0.05 or x > 1.05 or y < -0.05 or y > 1.05 then
				return
			end
			i = i + 1
			local d = Dot(i)
			d:SetSize(s, s)
			d:SetVertexColor(c[1], c[2], c[3], 0.95)
			d:ClearAllPoints()
			d:SetPoint("CENTER", overlay, "TOPLEFT", x * w, -y * h)
			d:Show()
		end
		local px, py
		for n, p in ipairs(path) do
			local x, y = OnShown(p, map, api, stitched)
			if not x then
				skipped = skipped + 1
			end
			local c = LINE_COLOR[p.kind]
			if x and px and c then
				local dx, dy = (x - px) * w, (y - py) * h
				local len = math.sqrt(dx * dx + dy * dy)
				local count = math.min(200, math.floor(len / gap))
				for k = 1, count - 1 do
					local f = k / count
					Put(px + (x - px) * f, py + (y - py) * f, c, size)
				end
			end
			if x then
				-- The stops: bigger gold dots; the target a little bigger still.
				Put(x, y, LINE_COLOR.fly, (n == #path) and size * 2.6 or size * 2)
			end
			px, py = x, y
		end
		lineWhy = ("map %d (%s): %d dot(s) for %d point(s), %d point(s) not placeable on this map"):format(map,
			stitched and "OpenMap" or "Blizzard", i, #path, skipped)
	end

	local function Redraw()
		local ok, err = pcall(Draw)
		if not ok then
			lineWhy = "error: " .. tostring(err) -- /mh travel shows it (silence rule)
		end
	end

	-- While the world map is open: draw again when the shown map or the plan changes (checked twice a second).
	local watch = CreateFrame("Frame")
	watch:Hide()
	watch:SetScript("OnUpdate", function(self, el)
		self.t = (self.t or 0) + el
		if self.t < 0.5 then
			return
		end
		self.t = 0
		local _, wm = Canvas()
		if not (wm and wm:IsShown()) then
			self:Hide()
			return
		end
		local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
		local key = ("%s|%s|%s"):format(tostring(wm.GetMapID and wm:GetMapID()),
			lead and lead.mapID and ("%d:%.1f:%.1f"):format(lead.mapID, lead.x or 0, lead.y or 0) or "-",
			tostring(cache.steps and cache.steps.path and #cache.steps.path))
		if key ~= shown then
			shown = key
			Redraw()
		end
	end)
	local ev = CreateFrame("Frame")
	ev:RegisterEvent("PLAYER_ENTERING_WORLD")
	ev:SetScript("OnEvent", function(self)
		self:UnregisterEvent("PLAYER_ENTERING_WORLD")
		local _, wm = Canvas()
		if wm and wm.HookScript then
			wm:HookScript("OnShow", function()
				shown = nil
				watch:Show()
			end)
		end
		local api = _G.OpenMapAPI
		if type(api) == "table" and type(api.RegisterCallback) == "function" then
			local owner = {}
			pcall(api.RegisterCallback, owner, "OpenMap_ViewChanged", function()
				shown = nil
			end)
			pcall(api.RegisterCallback, owner, "OpenMap_StitchedChanged", function()
				shown = nil
			end)
		end
	end)

	function ns.ForeverRouteMapLine()
		return "map line: " .. (ns.IsForeverRoutePanelOn() and "on" or "off") .. "; " .. lineWhy
	end
end

--------------------------------------------------------------------------------
-- Step 4 (26 Nov 2026): boats and zeppelins on their own clock, learned from your own rides. There is no API with a
-- timetable (Sparring's mh-research): a ride is seen when you move while GetUnitSpeed says 0 (you stand on a moving
-- ship). Its start next to a stop = a departure of that crossing, stamped with GetServerTime per realm; the stop where it
-- ends = the ride time. Two departures give the period (the smallest gap under 30 minutes), and then the wait for the
-- next one; until then the planner keeps its average (COST). Idea read in Polestar (GPL-3), no code or number taken.
-- Elevators (Undercity, Thunder Bluff): DB2 TransportAnimation has their timing but NOT their place, so MH cannot point
-- at them yet: left out on purpose, not forgotten.
-- /mh walkrec on|off|clear: a recording mode that stores where you walk (every 4 yd) in ns.db.foreverWalkRec[map], for
-- the Undercity paths later. It only records; nothing routes over it yet.
--------------------------------------------------------------------------------
local function TransportStore(name)
	if type(ns.db) ~= "table" then
		return nil
	end
	ns.db[name] = ns.db[name] or {}
	local realm = (GetRealmName and GetRealmName()) or "?"
	ns.db[name][realm] = ns.db[name][realm] or {}
	return ns.db[name][realm]
end

local function Period(list)
	local best
	for i = 2, #(list or {}) do
		local d = list[i] - list[i - 1]
		if d > 60 and d < 1800 and (not best or d < best) then
			best = d
		end
	end
	return best
end

--- Planner cost of a crossing in minutes: measured wait + ride when known, else the planner's average (base).
function ns.ForeverLinkCost(link, toEnd, base)
	if not (link and link.id and CROSSING[link.kind]) then
		return base
	end
	local fromEnd = (toEnd == "b") and "a" or "b"
	local key = link.id .. fromEnd
	local deps = TransportStore("foreverDepartures")
	local rides = TransportStore("foreverRideTimes")
	local list = deps and deps[key]
	local per = Period(list)
	local ride = rides and rides[key]
	if not (per or ride) then
		return base
	end
	local cost = base
	if ride then
		cost = ride / 60 + 1.5 -- 1.5 = the average wait while the period is unknown (AFGELEID, half of a short cycle)
	end
	if per and list and GetServerTime then
		local now = GetServerTime()
		local wait = per - ((now - list[#list]) % per)
		cost = wait / 60 + (ride and ride / 60 or (base - 1.5))
	end
	return math.max(0.5, cost)
end

local rideState = { riding = false, still = 0 }
local function NearestLinkEnd(cont, wx, wy, maxYd)
	local best, bestD, bestEnd
	for _, l in ipairs(LINKS) do
		if CROSSING[l.kind] then
			for _, k in ipairs({ "a", "b" }) do
				local e = l[k]
				local c, x, y = World(e[1], e[2], e[3])
				if c == cont and x then
					local d = math.sqrt((x - wx) ^ 2 + (y - wy) ^ 2)
					if d < (bestD or maxYd) then
						best, bestD, bestEnd = l, d, k
					end
				end
			end
		end
	end
	return best, bestEnd
end

local walkLast
if C_Timer and C_Timer.NewTicker then
	C_Timer.NewTicker(1, function()
		if UnitOnTaxi and UnitOnTaxi("player") then
			return
		end
		local pmap, px, py = PlayerPos()
		if not (pmap and px) then
			return
		end
		local cont, wx, wy = World(pmap, px, py)
		if not wx then
			return
		end
		-- The walk recorder.
		if type(ns.db) == "table" and ns.db.foreverWalkRecOn then
			if not walkLast or math.sqrt((walkLast[1] - wx) ^ 2 + (walkLast[2] - wy) ^ 2) >= 4 then
				ns.db.foreverWalkRec = ns.db.foreverWalkRec or {}
				local list = ns.db.foreverWalkRec[pmap] or {}
				ns.db.foreverWalkRec[pmap] = list
				list[#list + 1] = { math.floor(px * 100 + 0.5) / 100, math.floor(py * 100 + 0.5) / 100 }
				walkLast = { wx, wy }
			end
		end
		-- The ride detector.
		local spd = 0
		if GetUnitSpeed then
			local ok, cur = pcall(GetUnitSpeed, "player")
			spd = (ok and type(cur) == "number" and not (issecretvalue and issecretvalue(cur))) and cur or 0
		end
		-- 12 dec 2026 (checkup S5): one table for the whole session; the old values go to locals first.
		local pos = rideState.pos
		local hadPos = pos ~= nil
		local lastCont, lastX, lastY
		if hadPos then
			lastCont, lastX, lastY = pos[1], pos[2], pos[3]
		else
			pos = {}
			rideState.pos = pos
		end
		pos[1], pos[2], pos[3] = cont, wx, wy
		if not (hadPos and lastCont == cont) then
			return
		end
		local moved = math.sqrt((lastX - wx) ^ 2 + (lastY - wy) ^ 2)
		if not rideState.riding then
			if spd == 0 and moved > 3 then
				local l, fromEnd = NearestLinkEnd(cont, lastX, lastY, 120)
				if l and GetServerTime then
					rideState.riding = true
					rideState.key = l.id .. fromEnd
					rideState.toEnd = (fromEnd == "a") and "b" or "a"
					rideState.link = l
					rideState.start = GetServerTime()
					rideState.still = 0
					local deps = TransportStore("foreverDepartures")
					if deps then
						local list = deps[rideState.key] or {}
						list[#list + 1] = rideState.start
						while #list > 6 do
							table.remove(list, 1)
						end
						deps[rideState.key] = list
					end
					taxiLast = ("departure of %s seen (%s)"):format(rideState.key, l.kind)
				end
			end
		else
			if moved < 1 or spd > 0 then
				rideState.still = rideState.still + 1
			else
				rideState.still = 0
			end
			if rideState.still >= 5 then
				-- Stopped (or walked off): the ride ended. Count it only at the crossing's other end.
				rideState.riding = false
				local l, atEnd = NearestLinkEnd(cont, wx, wy, 200)
				if l == rideState.link and atEnd == rideState.toEnd and GetServerTime then
					local secs = GetServerTime() - rideState.start - 5
					if secs > 20 and secs < 1800 then
						local rides = TransportStore("foreverRideTimes")
						if rides then
							local old = rides[rideState.key]
							rides[rideState.key] = old and math.floor((old + secs) / 2 + 0.5) or secs
						end
						taxiLast = ("ride %s timed: %d s"):format(rideState.key, secs)
					end
				end
			end
		end
	end)
end

--- /mh walkrec on|off|clear
function ns.ForeverWalkRecSlash(arg)
	arg = (arg or ""):lower()
	if type(ns.db) ~= "table" then
		return
	end
	if arg == "on" then
		ns.db.foreverWalkRecOn = true
	elseif arg == "off" then
		ns.db.foreverWalkRecOn = nil
	elseif arg == "clear" then
		ns.db.foreverWalkRec = nil
	end
	local n = 0
	for _, list in pairs(ns.db.foreverWalkRec or {}) do
		n = n + #list
	end
	print(("|cffffcc00Midnight Helper:|r walk recorder: %s; %d point(s) stored (for MH's Undercity paths; /reload to save)"):format(
		ns.db.foreverWalkRecOn and "ON" or "off", n))
end

--- For /mh travel: what step 4 learned.
function ns.ForeverTransportLine()
	local deps, rides = TransportStore("foreverDepartures") or {}, TransportStore("foreverRideTimes") or {}
	local parts = {}
	for key, list in pairs(deps) do
		local per = Period(list)
		parts[#parts + 1] = ("%s: %d departure(s)%s%s"):format(key, #list, per and (", every %d s"):format(per) or "",
			rides[key] and (", ride %d s"):format(rides[key]) or "")
	end
	table.sort(parts)
	return "boats/zeppelins learned: " .. (#parts > 0 and table.concat(parts, "; ") or "none yet (ride one once)")
end

--------------------------------------------------------------------------------
-- After you die (26 Nov 2026). Rob sent Polestar's death lines ("Run back to your corpse: 889 m (≈1m). The Spirit
-- Healer costs 10m of resurrection sickness.") → "weer nuttige info"; Sparring's advice, which Rob follows. On the screen,
-- not only in chat (CLAUDE.md: chat is a record, not an answer in place). Facts: docs/forever/DOOD_EN_RARELOOT_2026-11-26.md
-- (mh-research, Forever 71139 + Blizzard's forever UI source):
--   - Resurrection Sickness 15007: -75% stats, damage, armor (GEMETEN); none below MIN_RES_SICKNESS_LEVEL 11 (GEMETEN,
--     LevelConstants Camelot), 11-19 = level-10 minutes, from 20 = 10 minutes (DB2 duration, rule AFGELEID like Classic).
--   - Spirit Healer: 25% durability on gear and bags (GlobalStrings CONFIRM_XP_LOSS, GEMETEN).
--   - C_DeathInfo.GetCorpseMapPosition / GetDeathReleasePosition (GEMETEN in the forever docs): dead but not released =
--     where you will appear vs your corpse; as a ghost = you vs your corpse. Ghost speed: GetUnitSpeed's run speed (the
--     ghost aura is in it), else 7 × 1.25. The Spirit Healer's own place is not readable (no API; AreaPOI only has Alterac
--     Valley graveyards): the release point is the graveyard, which is where the Spirit Healer stands.
-- Switch in Quiet helpers (on). /mh ghost [why|test].
--------------------------------------------------------------------------------
local dp, dpWhy = nil, "not dead this session"
local dpDismissed = false -- you closed the window: it stays away until you live again or die anew

-- The corpse arrow (26 Nov 2026, Rob: "je kan vaak al wat van verderop … resurrecten. En op dat moment blijft de pijl
-- staan tot ik eroverheen loop … op het moment dat ik weer tot leven kom, zou de pijl moeten verdwijnen."): the target
-- table MH set, the map pin it read back, and the route that ran before (put back when you live again).
local corpseArrow = { target = nil, pin = nil, prev = nil, why = "no corpse arrow set" }
local DeathPos -- defined below (the corpse / release position); declared here for ns.ForeverCorpseArrow
local DiedIn, EntranceFor, DiedInName -- defined below (idea 3: died inside a dungeon or raid)

local function ReadPin()
	if not (C_Map and C_Map.GetUserWaypoint) then
		return nil
	end
	local ok, pt = pcall(C_Map.GetUserWaypoint)
	if not (ok and pt and pt.uiMapID and pt.position) then
		return nil
	end
	local okXY, x, y = pcall(pt.position.GetXY, pt.position)
	return okXY and { m = pt.uiMapID, x = x, y = y } or nil
end

--- "Arrow to my corpse": the arrow and the map pin on your corpse; the route that ran before is remembered.
--- `testMap` = /mh ghost test <dungeon key> (the entrance of that place, as if you died there).
function ns.ForeverCorpseArrow(testMap)
	local m, x, y = DeathPos("corpse")
	local label = ns:L("FDEATH_CORPSE")
	-- Idea 3 (14 Dec 2026): the corpse lies inside a dungeon/raid and you stand outside: the arrow goes to its entrance.
	local place = testMap or (DiedIn() and DiedIn().map)
	if not m and place and not (IsInInstance and IsInInstance()) then
		local d = EntranceFor(place)
		if d then
			m, x, y = d.zone, d.x, d.y
			label = ns:L("FDEATH_ENTRANCE"):format(DiedInName(d))
		end
	end
	-- The route that ran before (a trainer, a quest): put back once you live again (Sparring, 26 Nov 2026).
	if ns.lastTarget and ns.lastTarget ~= corpseArrow.target then
		corpseArrow.prev = { target = ns.lastTarget, owner = ns._mhRouteOwner }
	end
	if m and ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(m, x, y) then
		ns.lastTarget = { mapID = m, x = x, y = y, name = label, via = "/mh ghost", arriveYards = 15 }
		ns._mhRouteOwner = "waypoint"
		corpseArrow.target = ns.lastTarget
		corpseArrow.pin = ReadPin()
		corpseArrow.why = "set on " .. (label == ns:L("FDEATH_CORPSE") and "your corpse" or ("the entrance (" .. label .. ")"))
			.. (corpseArrow.prev and " (the route from before comes back when you live)" or "")
		return true
	end
	corpseArrow.why = "could not set (no corpse position)"
	return false
end

--- You live again: the corpse arrow goes, wherever you are. Only when the arrow is still the corpse's; a route that ran
--- before the death comes back.
local function ReleaseCorpseArrow()
	if not corpseArrow.target then
		return
	end
	if ns.lastTarget ~= corpseArrow.target then
		corpseArrow.why = "alive again; the arrow was already something else, left alone"
		corpseArrow.target, corpseArrow.prev, corpseArrow.pin = nil, nil, nil
		return
	end
	-- The map pin only when it is still the one MH put at the corpse.
	local now = ReadPin()
	local mine = corpseArrow.pin
	if now and mine and now.m == mine.m and math.abs(now.x - mine.x) < 0.0005 and math.abs(now.y - mine.y) < 0.0005
		and C_Map and C_Map.ClearUserWaypoint then
		pcall(C_Map.ClearUserWaypoint)
	end
	local prev = corpseArrow.prev
	if prev and prev.target and prev.target.mapID and ns.SetBlizzardUserWaypoint
		and ns.SetBlizzardUserWaypoint(prev.target.mapID, prev.target.x, prev.target.y) then
		ns.lastTarget, ns._mhRouteOwner = prev.target, prev.owner
		corpseArrow.why = "alive again: corpse arrow off, the route from before is back (" .. tostring(prev.target.name) .. ")"
	else
		ns.lastTarget, ns._mhRouteOwner = nil, nil
		corpseArrow.why = "alive again: corpse arrow off"
	end
	corpseArrow.target, corpseArrow.prev, corpseArrow.pin = nil, nil, nil
end

--- Hide by MH itself (not "closed by you"). OnHide only fires for a shown frame, so the flag is set only then.
local function SelfHide(f)
	if f and f:IsShown() then
		f._selfHide = true
		f:Hide()
	end
end

function ns.IsForeverDeathPanelOn()
	return not (type(ns.db) == "table" and ns.db.foreverDeathPanel == false)
end

function ns.SetForeverDeathPanel(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverDeathPanel = nil
	else
		ns.db.foreverDeathPanel = false
		SelfHide(dp)
	end
end

function DeathPos(fnName)
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not map then
		return nil
	end
	local fn = (fnName == "corpse") and (C_DeathInfo and C_DeathInfo.GetCorpseMapPosition)
		or (C_DeathInfo and C_DeathInfo.GetDeathReleasePosition)
	if not fn then
		return nil
	end
	local ok, v = pcall(fn, map)
	if not (ok and v and v.GetXY) then
		return nil
	end
	local okXY, x, y = pcall(v.GetXY, v)
	if not okXY or not x or (issecretvalue and (issecretvalue(x) or issecretvalue(y))) or (x == 0 and y == 0) then
		return nil
	end
	return map, x * 100, y * 100
end

local function Yards(m1, x1, y1, m2, x2, y2)
	local c1, a1, b1 = World(m1, x1, y1)
	local c2, a2, b2 = World(m2, x2, y2)
	if c1 and c1 == c2 and a1 and a2 then
		return math.sqrt((a1 - a2) ^ 2 + (b1 - b2) ^ 2)
	end
	return nil
end

-- 14 Dec 2026 (idea 3 of the 9 Forever ideas, Rob via Sparring 14-12: "Ehm, alle 9"; an idea, nothing taken over):
-- you died inside a dungeon or raid. As a ghost you stand at a graveyard OUTSIDE, and the corpse lies inside, so the
-- corpse position is not readable there (AFGELEID: the "(instance?)" reason below; what C_DeathInfo really gives there
-- is NOT measured yet, /mh ghost prints it). Then: the arrow goes to the ENTRANCE of the place you died in. The place =
-- GetInstanceInfo's instance id at PLAYER_DEAD (kept in ns.db.foreverDiedIn, so a /reload as a ghost keeps it); the
-- entrance = MH's own lists ns.FOREVER_DUNGEONS + ns.FOREVER_RAIDS (same `map` = instance id). Places with several
-- entrances (Scarlet Monastery, Dire Maul, Stratholme) = the nearest one. Only when the corpse itself is not readable:
-- a readable corpse always wins.
local diedIn -- { map = instance id, name = the client's name } while dead
function DiedIn()
	if not diedIn and type(ns.db) == "table" and type(ns.db.foreverDiedIn) == "table" then
		diedIn = ns.db.foreverDiedIn
	end
	return diedIn
end

local function RememberDeathPlace()
	diedIn = nil
	if IsInInstance and IsInInstance() and GetInstanceInfo then
		local ok, name, _, _, _, _, _, _, id = pcall(GetInstanceInfo)
		if ok and type(id) == "number" and not (issecretvalue and issecretvalue(id)) then
			diedIn = { map = id, name = (type(name) == "string" and not (issecretvalue and issecretvalue(name))) and name or nil }
		end
	end
	if type(ns.db) == "table" then
		ns.db.foreverDiedIn = diedIn
	end
end

local function ForgetDeathPlace()
	diedIn = nil
	if type(ns.db) == "table" then
		ns.db.foreverDiedIn = nil
	end
end

--- The entrance of instance `map` nearest to you: row, yards (nil = not measurable here), or nil + the reason.
function EntranceFor(map)
	local rows = {}
	for _, list in ipairs({ ns.FOREVER_DUNGEONS or {}, ns.FOREVER_RAIDS or {} }) do
		for _, d in ipairs(list) do
			if d.map == map and d.zone and d.x and d.y then
				rows[#rows + 1] = d
				-- 21 Dec 2026: a second way in that is not its own guide row (Barrow Deeps, Winterspring).
				for _, e in ipairs(d.entrances or {}) do
					if e.zone and e.x and e.y then
						rows[#rows + 1] = setmetatable({ zone = e.zone, x = e.x, y = e.y, warden = e.warden }, { __index = d })
					end
				end
			end
		end
	end
	if #rows == 0 then
		return nil, ("instance map %s is not in MH's dungeon/raid list"):format(tostring(map))
	end
	local pmap, px, py = PlayerPos()
	local best, bestYd
	for _, d in ipairs(rows) do
		local yd = pmap and px and Yards(pmap, px, py, d.zone, d.x, d.y)
		if not best or (yd and (not bestYd or yd < bestYd)) then
			best, bestYd = d, yd
		end
	end
	return best, bestYd
end

--- The place's name for the texts: the client's own name (what this player's client shows), else MH's English one.
function DiedInName(d)
	local di = DiedIn()
	return (di and di.name) or (d and d.name) or "?"
end

local function TimeText(secs)
	if secs < 90 then
		return ns:L("FDEATH_SEC_FMT"):format(math.max(5, math.floor(secs / 5 + 0.5) * 5))
	end
	return ns:L("FDEATH_MIN_FMT"):format(math.floor(secs / 60 + 0.5))
end

local function DistText(yd)
	return ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(yd) or ("%d yd"):format(math.floor(yd + 0.5))
end

local function GhostSpeed()
	local spd
	if GetUnitSpeed then
		local ok, _, run = pcall(GetUnitSpeed, "player")
		if ok and type(run) == "number" and not (issecretvalue and issecretvalue(run)) and run > 0 then
			spd = run
		end
	end
	return spd or (7 * 1.25)
end

local function SicknessMinutes()
	local lv = UnitLevel and UnitLevel("player") or 1
	if lv < 11 then
		return 0
	end
	return math.min(10, lv - 10)
end

local function BuildDeathPanel()
	if dp then
		return dp
	end
	local Style = ns.ForeverStyle
	local f = CreateFrame("Frame", "MidnightHelperForeverDeathPanel", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FDEATH_SW" }) end -- right-click: switch this off
	f:SetSize(340, 120)
	f:SetFrameStrata("HIGH")
	f:SetClampedToScreen(true)
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size, Escape closes
	end
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:SetBackdropColor(0.05, 0.05, 0.07, 0.94)
	f:SetBackdropBorderColor(0.55, 0.65, 0.9, 1)
	local pos = type(ns.db) == "table" and ns.db.foreverDeathPanelPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("TOP", UIParent, "TOP", 0, -220)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rp2, x, y = self:GetPoint(1)
			ns.db.foreverDeathPanelPos = { p, rp2, x, y }
		end
	end)
	local function fs(font, r, g, b)
		local s = f:CreateFontString(nil, "OVERLAY", font)
		s:SetTextColor(r, g, b)
		s:SetJustifyH("LEFT")
		s:SetWidth(312)
		return s
	end
	f.head = fs("GameFontNormalLarge", 0.75, 0.85, 1)
	f.head:SetPoint("TOPLEFT", 14, -12)
	f.head:SetText(ns.UTF8Upper(ns:L("FDEATH_HEAD")))
	f.line1 = fs("GameFontHighlight", 1, 1, 1)
	f.line1:SetPoint("TOPLEFT", f.head, "BOTTOMLEFT", 0, -6)
	f.line2 = fs("GameFontHighlightSmall", 0.85, 0.85, 0.8)
	f.line2:SetPoint("TOPLEFT", f.line1, "BOTTOMLEFT", 0, -6)
	f.line3 = fs("GameFontHighlightSmall", 1, 0.75, 0.45)
	f.line3:SetPoint("TOPLEFT", f.line2, "BOTTOMLEFT", 0, -6)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	f.arrow = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.arrow:SetSize(170, 22)
	f.arrow:SetText(ns:L("FDEATH_ARROW"))
	f.arrow:SetScript("OnClick", function()
		ns.ForeverCorpseArrow(f.testMap)
		-- The arrow does the work now: the window goes away for the rest of this death (Sparring 26 Nov: "jouw keuze").
		f:Hide()
	end)
	-- Closed by you (the X, Escape, or the arrow button) = gone for the rest of THIS death. Rob, 26 Nov 2026: "Daarna
	-- klik ik het weg, maar hij blijft nu terugkomen." Our own hides (alive, switched off) set _selfHide first.
	f:HookScript("OnHide", function(self)
		if self._selfHide then
			self._selfHide = nil
		else
			dpDismissed = true
		end
	end)
	if Style and Style.SkinOnShow then
		Style.SkinOnShow(f)
	end
	SelfHide(f)
	dp = f
	return f
end

--- `testMap` (/mh ghost test <dungeon key>): show the entrance lines for that instance as if you died there.
local function DeathUpdate(force, testMap)
	-- Alive again: the corpse arrow goes first, also with the window switched off.
	if not (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then
		ReleaseCorpseArrow()
		ForgetDeathPlace()
	end
	if not ns.IsForeverDeathPanelOn() then
		dpWhy = "switched off (Quiet helpers)"
		SelfHide(dp)
		return
	end
	local dead = UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")
	-- 30 Dec 2026: on a Hardcore realm death is final, so no run back, no Spirit Healer advice and no arrow.
	if (dead or force) and ns.IsHardcore and ns.IsHardcore() then
		dpWhy = "Hardcore: death is final there, no run back, so no window"
		SelfHide(dp)
		return
	end
	if not dead and not force then
		dpWhy = "alive"
		dpDismissed = false
		SelfHide(dp)
		return
	end
	if force then
		dpDismissed = false -- /mh ghost test always shows it
	elseif dpDismissed then
		dpWhy = "dead, but you closed the window: it stays away until you are alive again"
		return
	end
	local ghost = UnitIsGhost and UnitIsGhost("player")
	local f = BuildDeathPanel()
	local speed = GhostSpeed()
	local l1, l2
	local cm, cx, cy = DeathPos("corpse")
	local entrance = false -- idea 3: the lines (and the arrow) are about the entrance, not the corpse
	local inside = IsInInstance and IsInInstance()
	local placeMap = testMap or (DiedIn() and DiedIn().map)
	if (ghost or testMap) and not cm and placeMap and not inside then
		local d, yd = EntranceFor(placeMap)
		if d and yd then
			local name = testMap and (GetRealZoneText and select(2, pcall(GetRealZoneText, d.map)) or d.name) or DiedInName(d)
			if type(name) ~= "string" or name == "" then
				name = d.name
			end
			l1 = ns:L("FDEATH_ENTRANCE_FMT"):format(name, DistText(yd), TimeText(yd / speed))
			l2 = ns:L("FDEATH_ENTRANCE_ADVICE")
			-- 21 Dec 2026 (Forever hotfix 17 Dec): at the Barrow Deeps' Winterspring entrance a ghost can be sent on.
			if d.warden then
				l2 = l2 .. " " .. ns:L("FDEATH_BARROW_WARDEN")
			end
			entrance = true
		elseif not d then
			dpWhy = "dead in an instance; " .. tostring(yd)
		end
	elseif ghost and cm then
		local pmap, px, py = PlayerPos()
		local yd = pmap and px and Yards(pmap, px, py, cm, cx, cy)
		if yd then
			l1 = ns:L("FDEATH_CORPSE_FMT"):format(DistText(yd), TimeText(yd / speed))
			l2 = (yd / speed <= 180) and ns:L("FDEATH_ADVICE_RUN") or ns:L("FDEATH_ADVICE_LONG")
		end
	elseif not ghost then
		-- Dead, not released yet: where you will appear (the graveyard) and how far that is from your corpse (= here).
		local rm, rx, ry = DeathPos("release")
		local pmap, px, py = PlayerPos()
		local yd = rm and pmap and px and Yards(rm, rx, ry, pmap, px, py)
		if yd then
			l1 = ns:L("FDEATH_RELEASE_FMT"):format(DistText(yd), TimeText(yd / (7 * 1.25)))
			l2 = (yd / (7 * 1.25) <= 180) and ns:L("FDEATH_ADVICE_RUN") or ns:L("FDEATH_ADVICE_LONG")
		elseif inside and DiedIn() and EntranceFor(DiedIn().map) then
			-- Idea 3: dead inside a dungeon/raid, not released: say where you will appear and what MH does then.
			l1 = ns:L("FDEATH_INSTANCE_RELEASE"):format(DiedInName(EntranceFor(DiedIn().map)))
			l2 = ""
		end
	end
	if force and not l1 then
		l1 = ns:L("FDEATH_CORPSE_FMT"):format(DistText(889), TimeText(889 / speed)) -- /mh ghost test: Rob's example
		l2 = ns:L("FDEATH_ADVICE_RUN")
	end
	if not l1 then
		dpWhy = "dead, but the corpse/release position is not readable here" .. (placeMap
			and (" (died in instance map %s%s; %s)"):format(tostring(placeMap), inside and ", you are inside it" or "",
				select(2, EntranceFor(placeMap)) and "entrance known" or "no entrance measurable")
			or " (instance? the place you died in is not known)")
		SelfHide(f)
		return
	end
	local sick = SicknessMinutes()
	local l3 = (sick > 0) and ns:L("FDEATH_COST_FMT"):format(sick) or ns:L("FDEATH_COST_NONE")
	f.line1:SetText(l1)
	f.line2:SetText(l2)
	f.line3:SetText(l3)
	f.testMap = testMap
	f.arrow:SetText(ns:L(entrance and "FDEATH_ARROW_ENTRANCE" or "FDEATH_ARROW"))
	f.arrow:SetShown(((ghost or testMap) and (cm or entrance)) and true or false)
	f.arrow:ClearAllPoints()
	f.arrow:SetPoint("TOPLEFT", f.line3, "BOTTOMLEFT", 0, -8)
	local h = 12 + (f.head:GetStringHeight() or 16) + 6 + (f.line1:GetStringHeight() or 14) + 6
		+ (f.line2:GetStringHeight() or 12) + 6 + (f.line3:GetStringHeight() or 12) + 10 + (f.arrow:IsShown() and 30 or 0)
	f:SetHeight(h)
	f:Show()
	dpWhy = ("shown: %s; %s"):format(ghost and "ghost" or (force and "test" or "dead, not released"), l1)
end

do
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST", "PLAYER_ENTERING_WORLD", "CORPSE_IN_RANGE",
		"CORPSE_OUT_OF_RANGE" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function(_, event)
		if event == "PLAYER_DEAD" then
			dpDismissed = false -- a new death: the window may come once more
			RememberDeathPlace() -- idea 3: inside a dungeon/raid? (now, before the release takes you outside)
		end
		-- PLAYER_ALIVE also fires on release (you are a ghost then): that keeps a closed window closed.
		C_Timer.After(0.5, function()
			pcall(DeathUpdate, false)
		end)
	end)
	-- As a ghost the distance counts down while you run (every 2 s, only while dead).
	if C_Timer and C_Timer.NewTicker then
		C_Timer.NewTicker(2, function()
			if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
				pcall(DeathUpdate, false)
			end
		end)
	end
end

--- /mh ghost [why|test]
function ns.ForeverGhostSlash(arg)
	local a = (arg or ""):lower()
	if a == "test" then
		DeathUpdate(true)
		if ns.IsHardcore and ns.IsHardcore() then
			print("|cffffcc00Midnight Helper:|r after-death window: " .. dpWhy)
		end
		return
	end
	-- Idea 3: /mh ghost test <key> (rfc, dm, sm_gy, ony, ...) = the entrance window for that place, as if you died there.
	local key = a:match("^test%s+(%S+)$")
	if key then
		for _, list in ipairs({ ns.FOREVER_DUNGEONS or {}, ns.FOREVER_RAIDS or {} }) do
			for _, d in ipairs(list) do
				if d.key and d.key:lower() == key then
					DeathUpdate(true, d.map)
					print("|cffffcc00Midnight Helper:|r test: died in " .. tostring(d.name) .. " (map " .. tostring(d.map)
						.. "); " .. dpWhy)
					return
				end
			end
		end
		print("|cffffcc00Midnight Helper:|r no dungeon or raid with key '" .. key .. "' (try rfc, dm, sm_gy, brd, ony)")
		return
	end
	print(("|cffffcc00Midnight Helper:|r after-death window: %s; %s; resurrection sickness at your level: %d min; ghost speed %.1f yd/s; corpse API %s, release API %s"):format(
		ns.IsForeverDeathPanelOn() and "on" or "off", dpWhy, SicknessMinutes(), GhostSpeed(),
		(C_DeathInfo and C_DeathInfo.GetCorpseMapPosition) and "yes" or "no",
		(C_DeathInfo and C_DeathInfo.GetDeathReleasePosition) and "yes" or "no"))
	-- The client's own value, the one the Spirit Healer popup shows (EventImplementation.lua CONFIRM_XP_LOSS). Whether it
	-- answers while you are alive is not measured.
	local okR, res = false, nil
	if GetResSicknessDuration then
		okR, res = pcall(GetResSicknessDuration)
	end
	print("  corpse arrow: " .. corpseArrow.why)
	-- Idea 3: where you died (instance or not), its entrance, and what the corpse API gives right here.
	local di = DiedIn()
	if di then
		local d, yd = EntranceFor(di.map)
		print(("  died in: %s (instance map %s); entrance: %s"):format(tostring(di.name), tostring(di.map),
			d and (("%s, %s %.1f %.1f, %s"):format(d.key, tostring(d.zone), d.x, d.y,
				yd and ("%d yd from you"):format(yd) or "distance not measurable here")) or tostring(yd)))
	else
		print("  died in: not inside a dungeon or raid (or alive)")
	end
	local cm, cx, cy = DeathPos("corpse")
	local inInst, instType = false, nil
	if IsInInstance then
		inInst, instType = IsInInstance()
	end
	print(("  corpse position here: %s; you are %s"):format(cm and ("map %s %.1f %.1f"):format(cm, cx, cy) or "not readable",
		inInst and ("inside an instance (" .. tostring(instType) .. ")") or "not in an instance"))
	print(("  client's own sickness duration (GetResSicknessDuration): %s"):format(
		GetResSicknessDuration and (okR and tostring(res) or "error") or "API missing"))
end
