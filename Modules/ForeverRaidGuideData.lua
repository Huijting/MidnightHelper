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

G[249] = { raid = true, recheck = true, bosses = {} }
G[3052] = { raid = true, recheck = true, bosses = {} }
G[2981] = { raid = true, recheck = true, bosses = {} }
