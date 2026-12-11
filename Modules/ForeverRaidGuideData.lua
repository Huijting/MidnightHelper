local _, ns = ...

--[[
	ForeverRaidGuideData.lua — WoW Forever: the three raids (open since 9 Dec 2026) in the boss guide.
	Step 0 of the raid guide (11 Dec 2026). Rob via Sparring 11-12, letterlijk: "ja, raidgids". Plan and research:
	docs/NEXT_SESSION.md block "RAIDGIDS"; research rounds A+B in C:\Users\RobHu\Tools\verhuizing\raids\ (B wins).

	Unlike ForeverDungeonGuideData.lua this file is written BY HAND (the old generator lived in a scratchpad and is
	gone). Every line names its source in a comment. Rob, 10 Dec: unsure lines may go in, but say it is an assumption —
	so a line can carry `guess = true` and then shows the label "Assumption:" (FDG_ASSUME) in front of it.

	Line format, everywhere a text key goes (info, does, tip): "KEY", or { "KEY", guess = true }.
	Raid rows (ns.FOREVER_RAIDS) work like ns.FOREVER_DUNGEONS rows: map = instance Map id (the name comes from the
	client, GetRealZoneText), zone/x/y = the entrance on that uiMap; guess = true there = the entrance is approximate.

	/mh bosses check counts the assumption lines per raid (the list for the review round of ~17 Dec).
]]

if not ns.IS_FOREVER then
	return
end

-- The list of the boss guide: a header "Raids" under the dungeons, then these, in this order.
ns.FOREVER_RAIDS = {
	-- Map 249, 40 players, level 60 (onyxia_B 1.1, GEMETEN DB2 Map + Blizzard "Raids Now Live" 9 Dec).
	-- Entrance = AreaTrigger 2848, the portal, on uiMap 1445 Dustwallow Marsh (onyxia_B 1.3: GEMETEN, conversion
	-- AFGELEID; the game's own map pin AreaPOI 1094 lies at 52.3, 76.1). Not 56, 71 (WEERLEGD there).
	{ key = "ONY", name = "Onyxia's Lair", map = 249, min = 60, max = 60, zone = 1445, x = 52.9, y = 78.2, raid = true },
	-- Map 3052 (barrow_B1: GEMETEN DB2 Map + DBM zone). Entrance on Mount Hyjal (uiMap 2482) "about 70, 62"
	-- (barrow_B2 "Ingangen": four sources agree on the place, the exact point is not measured) -> guess.
	{ key = "BARROW", name = "The Barrow Deeps", map = 3052, min = 60, max = 60, zone = 2482, x = 70.0, y = 62.0,
		guess = true, raid = true },
	-- Map 2981 (hyjal_B1), 20 players, level 60, no attunement. Entrance uiMap 2482 Mount Hyjal 89.0, 32.0
	-- (hyjal_B1: GEMETEN UiMap 2482; coordinate BEVESTIGD by WT + MMON).
	{ key = "HYJAL", name = "Hyjal Summit", map = 2981, min = 60, max = 60, zone = 2482, x = 89.0, y = 32.0, raid = true },
}

-- The raid pages. A raid without bosses yet says so (FDG_RAID_SOON); steps 1-3 fill them.
-- recheck = true: new in Forever, sources are thin; the page says so on top (FDG_RECHECK, as the new dungeons).
local G = ns.FOREVER_DGUIDE
if type(G) ~= "table" then
	G = {}
	ns.FOREVER_DGUIDE = G
end

-- Step 1 (11 Dec 2026): Onyxia. Text = onyxia_B section 4 "FINAL text proposal" (2 sources per line unless guess).
-- Boss name per language = the name plate (Wowhead Forever npc 10184 per locale, GEMETEN 11 Dec: "Onyxia" in
-- en/de/fr/es/esMX/pt, "Ониксия" in ru), as Rob chose "B" for the dungeons (18 Nov 2026).
G[249] = {
	raid = true,
	recheck = true,
	info = {
		-- Amulet in your bags: Blizzard "Raids Now Live" + the raid overview (onyxia_B 1.4; item 16309 TT).
		"FDG_ONY_INFO_AMULET",
		-- Alliance chain 4182 ... 6502 (16 quests, TT), start Helendis Riverhorn 9562, Burning Steppes (TT + Blizzard).
		{ "FDG_ONY_INFO_ALLY", side = "Alliance" },
		-- Horde chain 98325 ... 6602 (17 quests, TT), start "Blood and Thunder" from Warlord Goretooth 9077 in Kargath,
		-- Badlands (Blizzard overview; WT names the next quest 4903 as the start, same chain).
		{ "FDG_ONY_INFO_HORDE", side = "Horde" },
		-- Fire resistance: Blizzard "Raids Now Live" says build it; nobody gives a number (onyxia_B 1.6).
		"FDG_ONY_INFO_FIRE",
	},
	bosses = {
		{ npc = 10184, encounter = 1084, name = "Onyxia",
			names = { deDE = "Onyxia", frFR = "Onyxia", esES = "Onyxia", esMX = "Onyxia", ptBR = "Onyxia", ruRU = "Ониксия" },
			does = {
				"FDG_ONY_1_D1", -- phase 1: WT + IV + WH + fextra; Flame Breath 18435 front cone, Tail Sweep 15847 rear cone (TT)
				"FDG_ONY_1_D2", -- 65% air, fireballs, whelps, fire line across the room: WT + WH + fextra (+ IV), Fireball 18392 TT
				"FDG_ONY_1_D3", -- 40% lands, roar fears, cracks erupt: WT + IV + WH + fextra
				"FDG_ONY_1_D4", -- Fear Ward / Tremor Totem on the tank in phase 3: WT + IV + WH + fextra
				{ "FDG_ONY_1_D5", guess = true }, -- phase-2 guards from the entrance: A only (player comment, IV, fhub); WT silent
				{ "FDG_ONY_1_D6", guess = true }, -- Knock Away lowers the tank's threat: WT only (tooltip does not say it)
			},
			tip = "FDG_ONY_1_T", -- no taunt + sides + spread in phase 2: WT + IV + fextra (+ WH)
		},
	},
	-- "Dropped by: Onyxia" seen by A AND B on all six (onyxia_B 1.8; Wowhead Forever). Roles AFGELEID from the stats.
	loot = {
		{ item = 17966, boss = 10184, role = "FDG_ONY_L1" }, -- Onyxia Hide Backpack, 18-slot bag
		{ item = 18813, boss = 10184, role = "FDG_ONY_L2" }, -- Ring of Binding: +50 armor, +8 all res, +4 defense
		{ item = 18705, boss = 10184, role = "FDG_ONY_L3" }, -- Mature Black Dragon Sinew: Hunter only, ilvl 71
		{ item = 279031, boss = 10184, role = "FDG_ONY_L4" }, -- Corrupted Helm of the Warden: Hunter, Mage, Druid
		{ item = 279032, boss = 10184, role = "FDG_ONY_L5" }, -- Corrupted Helm of the Sentinel: Paladin, Rogue, Priest
		{ item = 279033, boss = 10184, role = "FDG_ONY_L6" }, -- Corrupted Helm of the Harbinger: Warrior, Shaman, Warlock
	},
}
G[3052] = { raid = true, recheck = true, bosses = {} }
G[2981] = { raid = true, recheck = true, bosses = {} }
