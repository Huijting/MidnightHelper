--[[
	Midnight Helper — Rares helper (Midnight zones).

	Dedicated sidebar tab: zone list (left) + scrollable named route buttons (right).
	Completion via this character's weekly quest flag (resets Wednesday); click routes via TomTom + Travel Assistant.
]]

local _, ns = ...

local MAP_TO_ZONE_KEY = {
	[2395] = "eversong",
	[2393] = "eversong",
	[2424] = "eversong", -- Isle of Quel'Danas: two rares, filed under Eversong like HandyNotes does
	[2437] = "zulaman",
	[2413] = "harandar",
	--- ⚠️ 2576 IS THREE ZONES ON ONE CANVAS and this row can only name one of them. It is
	--- the last-resort answer for when the player's position cannot be read; `ZoneKeyForMap`
	--- below slices it properly. See the 5 Sep sweep note in NEXT_SESSION.md.
	[2576] = "harandar",
	[2405] = "voidstorm",
	[2444] = "voidstorm",
	[2599] = "val", -- Showdown-zone (12.0.7)
	[2600] = "naigtal", -- Showdown-zone (12.0.7)
	[2646] = "naigtal", -- The Vacant Vigilant (Auredar's Chassis-gebouw), in-game bevestigd Rob 2026-07-07
}

--- 🔴 SLICE CANVAS 2576 BEFORE PICKING A RARE LIST — 5 Sep 2026, found in the sweep after
--- the fourth 2576 bug of the day.
---
--- `MAP_TO_ZONE_KEY[2576]` says "harandar", because a table keyed on map id can only give
--- one answer and that canvas carries Silvermoon, Voidstorm and Harandar side by side. The
--- rare-alert scanner uses that key to decide WHICH RARE LIST to match nearby vignettes
--- against — so standing on the Voidstorm or Silvermoon third of the canvas, it compared
--- against Harandar's rares and matched nothing. No alert, no error, no way to tell from
--- outside that anything was wrong. Exactly the silent failure CLAUDE.md warns about.
---
--- ⚠️ ONLY FOR THE PLAYER'S OWN MAP. `GetPlayerHubContext` reads where the PLAYER stands,
--- so asking it about some other map would answer a different question than the one asked.
--- For any other map we fall back to the table, which is right for every id except this one.
local HUB_TO_ZONE_KEY = {
	Silvermoon = "eversong", -- the table above files Silvermoon City under eversong too
	Harandar = "harandar",
	Voidstorm = "voidstorm",
}

--- @param mapID number|nil
--- @return string|nil zoneKey
local function ZoneKeyForMap(mapID)
	mapID = tonumber(mapID)
	if not mapID then
		return nil
	end
	if mapID == 2576 and ns.GetPlayerHubContext and C_Map and C_Map.GetBestMapForUnit then
		local okHere, here = pcall(C_Map.GetBestMapForUnit, "player")
		if okHere and tonumber(here) == 2576 then
			local okHub, hub = pcall(ns.GetPlayerHubContext, mapID)
			if okHub and hub and HUB_TO_ZONE_KEY[hub] then
				return HUB_TO_ZONE_KEY[hub]
			end
		end
		-- Unreadable position: fall through to the table rather than to nil. A stale
		-- default still scans a real rare list; nil would switch the alerts off entirely.
	end
	return MAP_TO_ZONE_KEY[mapID]
end

-- { questId, mapID, x, y, displayName[, npcId] }
-- npcId (optioneel, veld 6): exacte vignette-match via objectGUID — vul in
-- zodra in-game geverifieerd (12.0.7-rares: zie PTR_12.0.7_DATA.md §3).
local ZONES = {
	{
		key = "eversong",
		label = "Eversong Woods",
		shortLabel = "Eversong",
		rares = {
			{ 91280, 2395, 51.60, 74.63, "Warden of Weeds", 246332 },
			{ 92392, 2395, 54.80, 60.23, "Overfester Hydra", 240129 },
			{ 92391, 2395, 62.58, 49.48, "Cre'van", 250719 },
			{ 92393, 2395, 36.66, 77.16, "Lady Liminus", 250754 },
			{ 92404, 2395, 48.94, 87.93, "Bad Zed", 250841 },
			{ 92403, 2395, 56.77, 77.07, "Banuran", 250826 },
			{ 93550, 2395, 42.55, 69.09, "Duskburn", 255302 },
			{ 93561, 2395, 44.99, 38.55, "Dame Bloodshed", 255348 },
			{ 91315, 2395, 45.05, 78.25, "Harried Hawkstrider", 246633 },
			{ 92366, 2395, 37.69, 64.25, "Bloated Snapdragon", 250582 },
			{ 92389, 2395, 36.38, 36.37, "Coralfang", 250683 },
			{ 92409, 2395, 40.35, 85.20, "Terrinor", 250876 },
			{ 92395, 2395, 34.81, 20.98, "Waverly", 250780 },
			{ 92399, 2395, 59.36, 79.25, "Lost Guardian", 250806 },
			{ 93555, 2395, 51.54, 45.85, "Malfunctioning Construct", 255329 },
			--- The Isle of Quel'Danas (map 2424) belongs to this list the way Slayer's Rise belongs
			--- to Voidstorm's: a second map under one zone button. Found in the same sweep of
			--- 16 Sep 2026; MH knew neither npc nor quest. HandyNotes files them in its Eversong
			--- file and Zygor names them, with the same coordinates.
			--- ⚠️ 2424 is also the map the March on Quel'Danas raid entrance sits on -- the same
			--- island, not a mistake. `MAP_TO_ZONE_KEY` gained the id so the rare alert knows which
			--- list to match against while you stand there.
			{ 95011, 2424, 55.71, 29.13, "Tarhu the Ransacker", 252465 },
			{ 95010, 2424, 37.09, 38.30, "Dripping Shadow", 239864 },
		},
	},
	{
		key = "zulaman",
		label = "Zul'Aman",
		shortLabel = "Zul'Aman",
		rares = {
			{ 89569, 2437, 34.27, 32.91, "Necrohexxer Raz'ka", 242023 },
			{ 89571, 2437, 51.75, 72.76, "Skullcrusher Harak", 242025 },
			{ 91174, 2437, 50.90, 65.41, "Mrrlokk", 245975 },
			{ 89578, 2437, 30.80, 45.12, "Spinefrill", 242031 },
			{ 89580, 2437, 47.44, 34.35, "Tiny Vermin", 242033 },
			{ 89583, 2437, 39.49, 20.32, "The Devouring Invader", 242035 },
			{ 89573, 2437, 47.73, 20.73, "Depthborn Eelamental", 242027 },
			{ 91073, 2437, 45.29, 41.70, "Ash'an the Empowered", 245692, elite = true }, -- 3 Oct 2026: "Ash'an" (mh-research; achievement criterion + drop item). Was "Asha" after a HandyNotes node.
			{ 89570, 2437, 51.61, 18.63, "The Snapping Scourge", 242024 },
			{ 89575, 2437, 28.73, 24.03, "Lightwood Borer", 242028 },
			{ 91634, 2437, 38.99, 50.01, "Poacher Rav'ik", 247976 },
			{ 89579, 2437, 46.45, 51.93, "Oophaga", 242032 },
			{ 89581, 2437, 21.48, 70.69, "Voidtouched Crustacean", 242034 },
			{ 89572, 2437, 33.47, 88.64, "Elder Oaktalon", 242026 },
			{ 91072, 2437, 46.77, 43.85, "The Decaying Diamondback", 245691, elite = true },
		},
	},
	{
		key = "harandar",
		label = "Harandar",
		shortLabel = "Harandar",
		rares = {
			{ 91832, 2413, 51.15, 45.33, "Rhazul", 248741 },
			{ 92142, 2413, 70.17, 60.87, "Ha'kalawe", 249849 },
			{ 92154, 2413, 60.16, 47.11, "Queen Lashtongue", 249962 },
			{ 92168, 2413, 65.34, 32.95, "Stumpy", 250086, elite = true },
			{ 92172, 2413, 46.11, 32.17, "Mindrot", 250226 },
			{ 92183, 2413, 36.34, 75.35, "Treetop", 250246 },
			{ 92191, 2413, 27.27, 70.32, "Pterrock", 250321 }, -- HandyNotes 158 ("in cave"), 15 Oct 2026; was 27.39/71.39
			{ 92194, 2413, 43.76, 16.78, "Annulus the Worldshaker", 250358, elite = true },
			{ 92137, 2413, 68.70, 40.61, "Chironex", 249844 },
			{ 92148, 2413, 72.62, 69.35, "Tallcap the Truthspreader", 249902 },
			{ 92161, 2413, 64.47, 47.68, "Chlorokyll", 249997 },
			{ 92170, 2413, 56.38, 32.99, "Serrasa", 250180 }, -- HandyNotes 158, 15 Oct 2026 (= our Achievements card); was 55.94/31.63
			{ 92176, 2413, 40.53, 43.27, "Dracaena", 250231 },
			{ 92190, 2413, 28.19, 81.81, "Oro'ohna", 250317, elite = true },
			{ 92193, 2413, 39.75, 60.21, "Ahl'ua'huhi", 250347 },
		},
	},
	{
		key = "voidstorm",
		label = "Voidstorm",
		shortLabel = "Voidstorm",
		rares = {
			{ 90805, 2405, 29.50, 50.05, "Sundereth the Caller", 244272 },
			{ 91048, 2405, 35.67, 81.11, "Tremora", 241443 },
			{ 93946, 2405, 47.17, 79.82, "Bane of the Vilebloods", 256923 },
			{ 93947, 2405, 37.99, 71.64, "Lotus Darkblossom", 256925 },
			{ 93895, 2405, 48.62, 53.63, "Ravengerus", 256808, elite = true },
			{ 93884, 2405, 35.59, 49.36, "Bilemaw the Gluttonous", 256770 },
			{ 91051, 2405, 40.09, 41.36, "Nightbrood", 245044 },
			{ 91050, 2405, 34.12, 82.02, "Territorial Voidscythe", 238498 },
			{ 93966, 2405, 43.92, 51.52, "Screammaxa the Matriarch", 256922 },
			{ 93944, 2405, 39.51, 64.62, "Aeonelle Blackstar", 256924 },
			{ 93934, 2405, 55.72, 79.45, "Queen o' War", 256926 },
			{ 93953, 2444, 46.46, 41.03, "Rakshur the Bonegrinder", 257027 },
			{ 91047, 2444, 40.88, 88.99, "Eruundi", 245182 }, -- 2444 = Slayer's Rise (sub-zone van Voidstorm); coords via HandyNotes, matcht AchievementsData
			{ 93896, 2405, 53.89, 62.79, "Far'thana the Mad", 256821, elite = true },
			--- 🔴 SEVEN RARES THIS LIST HAD NEVER HEARD OF — found 16 Sep 2026, in the Season 2
			--- sweep of the areas the tip audits never touched (rares, world bosses, Prey,
			--- achievements). MH knew none of these seven by npc id OR by quest id, anywhere.
			---
			--- Two independent local sources agree on all three numbers that matter, which is why
			--- they are written here without an in-game visit first:
			---   HandyNotes_Midnight  zones/voidstorm.lua   npc id, coordinate, kill quest
			---   Zygor MID_Common_Rares.lua                 the same, plus the name
			--- The five on 2405 sit in one cluster around 24-30 / 66-70 -- the Blackcore corner --
			--- which is why a lap flown across the rest of Voidstorm never produced them.
			---
			--- ⚠️ Zygor marks all seven `|future`, meaning they were unreleased when that guide was
			--- written. HandyNotes lists them as ordinary nodes. Neither has been seen by us in the
			--- game, so this is the one thing in this batch Rob still has to confirm: TESTLIJST.
			{ 94460, 2405, 29.79, 67.87, "Nullspiral", 248068, elite = true },
			{ 94458, 2405, 28.84, 70.23, "The Many-Broken", 248459, elite = true },
			{ 94462, 2405, 28.20, 66.00, "Abysslick", 248700, elite = true },
			{ 94459, 2405, 30.33, 66.52, "Voidseer Orivane", 248791, elite = true },
			--- 🔴 SUMMONED, NOT SPAWNED — Rob, 16 Sep 2026, standing there with the alarm up: *"Blackcore
			--- alarm kwam maar ik denk dat je daar iets moet doen?"* HandyNotes' own note says what:
			--- kill npc 248462 or 248483 inside a marked circle (28.85 / 70.25, radius 0.5) for three of
			--- item 248680, then use the Singularity Lens. So this is Farthik's case again -- the
			--- coordinate is where the summon happens, and standing on it does nothing by itself.
			--- ✅ The alarm firing is also our first in-game sighting of any of the seven: the row works.
			{ 94463, 2405, 24.80, 67.80, "Blackcore", 248823, elite = true, spawnKey = "RARE_SPAWN_BLACKCORE" },
			--- ⚠️ ONE QUEST, TWO RARES, and that is what both sources say: 94461 is credited by
			--- either of these two on Slayer's Rise. So both rows tick off together, which is
			--- correct if the weekly wants one of them -- and would be visibly wrong if it wants
			--- both. Worth a glance the first week someone kills one.
			{ 94461, 2444, 28.35, 57.11, "Hardin Steellock", 257199, elite = true },
			{ 94461, 2444, 69.68, 77.30, "Gar'chak Skullcleave", 257231, elite = true },
		},
	},
	-- Showdown-zones (12.0.7): Naigtal (2600) & Val (2599), roterend via de
	-- Voidstorm-portal. questId = de weekly kill-credit-quest. npcID's, quests én
	-- coords geverifieerd via de HandyNotes_Midnight-plugin (zones/naigtal.lua +
	-- val.lua), gekruist met de Showdown Slugger-achievement-criteria (Val 62881 /
	-- Naigtal 62883). NB: deze coords wijken af van de eerdere Wowhead-gids-waarden;
	-- HandyNotes (onderhouden pin-plugin) is leidend, Rob spot-checkt in-game.
	-- Auredar's Chassis staat in het gebouw The Vacant Vigilant (map 2646); we routen
	-- naar de ingang op 2600 en de npcID skullt 'm binnen.
	{
		key = "val",
		label = "Val",
		shortLabel = "Val",
		rares = {
			{ 95939, 2599, 66.80, 86.40, "Sleet-Rune", 261965 },
			--- ⚠️ `roams = true` bestaat sinds 19 aug (zie Coin-Eye Skully) en hoort ook op de
		--- drie hieronder, die al met "-- roamt" in commentaar stonden. Nog niet gezet:
		--- die drie zijn nooit gemeten zoals Skully dat is, en een vlag zetten op een
		--- vermoeden maakt van commentaar een bewering. Wie er een tegenkomt en het ziet
		--- zwemmen, zet 'm om.
		{ 95559, 2599, 67.20, 41.80, "Glacial Broodmother", 261716, elite = true }, -- elite, roamt
			{ 96370, 2599, 28.50, 74.50, "Xirah", 264864 },
			{ 96373, 2599, 33.30, 43.00, "Opprimius", 264868 },
			{ 96375, 2599, 33.50, 58.20, "The Horror Below", 264870 },
			{ 95940, 2599, 37.90, 77.25, "Atomus", 262421 },
			{ 96371, 2599, 49.70, 79.20, "Mercilus", 264865 },
			{ 96372, 2599, 42.60, 58.30, "Krilkan", 264866 }, -- roamt
			{ 96374, 2599, 23.20, 41.40, "Nelgothar", 264869 }, -- Forgotten Depths
			{ 96465, 2599, 35.90, 59.80, "Shadowguard Destroyer", 265269 }, -- roamt
		},
	},
	{
		key = "naigtal",
		label = "Naigtal",
		shortLabel = "Naigtal",
		rares = {
			{ 96205, 2600, 37.60, 61.80, "Interminable Uarn", 263947 },
			{ 96207, 2600, 77.70, 38.30, "Swalewing Matriarch", 263954 },
			{ 96316, 2600, 28.00, 50.60, "Auredar's Chassis", 264569 }, -- in gebouw The Vacant Vigilant (map 2646); ingang op 2600
			{ 96317, 2600, 54.60, 42.30, "Indomitable Mk XII", 264571, elite = true }, -- elite
			{ 96206, 2600, 45.10, 55.40, "Broxion", 263950 },
			{ 96208, 2600, 68.50, 62.20, "Lomelith", 263955 },
			{ 96319, 2600, 70.30, 76.40, "Warp Agent Xi'grivr", 264574 },
			{ 96320, 2600, 55.20, 62.00, "Slaipaan", 264576 },
			{ 97014, 2600, 29.70, 19.20, "Warbringer Thal'kuur", 267422 }, -- not in Showdown Slugger: Naigtal (62883); see mh-research 3 Oct 2026 for Heroic Slugger 63348
			{ 96566, 2600, 48.80, 47.40, "Voidwarped Sporebat", 265698 }, -- extra rare (niet in Slugger-meta)
		},
	},
}

--------------------------------------------------------------------------------
-- The Coiled Isle (patch 12.1) — held back until the patch is actually live.
--
-- Measured on the PTR on 6 Aug, five days before the zone exists on live: the
-- vignette recorder read every name, npcID and coordinate off the client while Rob
-- flew a lap, and `/mh questdiff` paired one kill with the quest it flagged.
--
-- HOW THE questIds WERE FOUND. A kill flags more than one quest, so a single kill
-- could not say which id belonged to the rare. Eight kills settled it: each flagged
-- exactly one id from the narrow band 98344..98354, and no two rares shared one.
--
--     98344 Farthik   98345 Siltmouth   98347 Lockjaw   98348 (unidentified, 44.1/50.4)
--     98351 Nar'zira  98352 Coin-Eye    98353 Big Mon   98354 Sss'alik
--
-- The Malformed Leviathan flagged NOTHING in that band -- and it is the one that is an
-- EVENT rather than a plain rare: a scenario banner announces "Defeat the Monstrosity!"
-- when it spawns. The exception landing exactly where an exception was predicted is
-- what turned this from a pattern into a measurement.
--
-- ⚠️ Two still carry 0 and so never tick themselves off: the Leviathan (no such quest
-- appears to exist for it) and Venom Lancer Ori'kassi (never killed). Filling those from
-- the unused gaps in the band would be a guess wearing a measurement's clothes.
-- ✅ 10 Sep 2026: both have since LEFT this list. They are Curse Surge bosses, not rares;
-- see the note where the Leviathan's row stood.
--
-- ⚠️ Nar'zira sits on map 2642, an interior with its own map ID, so a lap flown over
-- 2512 alone will not have seen everything that lives here. Expect this list to grow.
--
-- ⚠️ PTR coordinates can still move before the 11th. Verify on live before trusting.
local COILED_ISLE = {
	key = "coiled_isle",
	label = "The Coiled Isle",
	shortLabel = "Coiled Isle",
	rares = {
		{ 96456, 2512, 31.72, 56.82, "Lockjaw the Snapper", 265237, ach = 63358, crit = 115284, acct = 98347 },
		{ 95447, 2512, 58.01, 40.13, "Sss'alik, The Rotten Claw", 261109, ach = 63358, crit = 115287, acct = 98354 },
		--- 🔴 Malformed Leviathan and Venom Lancer Ori'kassi LEFT THIS LIST on 10 Sep 2026.
		--- They are not rares. Each is the final boss of a Curse Surge, a scenario at a fixed
		--- spot that only runs part of the time. This list's route walks to every row it cannot
		--- see ticked off: on 9 Sep it sent Rob to Ori'kassi's spot, where there was nothing.
		---
		--- They live in AchievementsData.lua now, as 63390 "Turn the Surge", together with the
		--- three surge bosses this list never had. Each row there gets a Waypoint, and the
		--- route skips them.
		---
		--- ⚠️ THE PRICE, accepted by Rob: MatchRareInZone matches vignettes against this list,
		--- so these two no longer raise the "rare nearby" toast. RARE_QUEST_PAIRS keeps both, so
		--- `/mh rarequests` can still say whether their quest flags ever flip.
		{ 93829, 2512, 70.03, 63.44, "Big Mon", 256631, ach = 63358, crit = 115286, acct = 98353 },
		--- ✅ SETTLED 19 aug, AND NOBODY WAS WRONG. This was flagged that morning as the
		--- island's biggest coordinate disagreement — ours 4.4 away from HandyNotes 154,
		--- provably the same rare (npc 257906, criterion 115285). Rob targeted it and ran
		--- `/mh here`, and the answer was a third number again:
		---
		---     ours              57.67 / 68.54
		---     HandyNotes 154    57.21 / 64.17
		---     Rob, 19 aug       57.58 / 88.34
		---
		--- His explanation on sight: "deze rare zwemt rond dus een vaste plek is er niet."
		--- The x agrees across all three within half a point; the y runs from 64 to 88.
		--- It swims a north-south line, and every coordinate anyone has ever published for
		--- it is a snapshot of where it happened to be.
		---
		--- ⚠️ SO THE COORDINATE IS A HINT, NOT A PLACE, and `roams` says so in the data
		--- instead of leaving three files quietly disagreeing forever. The number stays
		--- ours — it is as true as the other two — but nothing should treat it as a spot
		--- where the mob will be waiting.
		---
		--- The lesson is worth more than the rare: a disagreement between careful sources
		--- can mean the thing being measured moves, not that someone measured badly. I
		--- spent the morning deciding which file to distrust.
		{ 94619, 2512, 57.67, 68.54, "Coin-Eye Skully", 257906, ach = 63358, crit = 115285, roams = true, acct = 98352 },
		-- 🔎 WATCHED on Rob's alt, 6 Sep: 97112 went from `--` to done on the kill that paid 50 shards.
		{ 97112, 2512, 50.00, 69.07, "Siltmouth, the Unflappable", 268049, ach = 63358, crit = 115280, acct = 98345 },
		--- ✅ 19 aug — HIJ SPAWNT NIET VANZELF. Rob: "deze rare verschijnt na het openen van
		--- een kist". Zijn `/mh here` gaf 53.75/71.96 en dat is de KIST, niet de rare.
		---
		--- Daarmee is ook meteen duidelijk waarom niemand het hier oneens was: wij
		--- 54.03/72.22, HandyNotes 53.77/72.04, Robs kist 53.75/71.96 — allemaal binnen
		--- een kwart punt, want ze wijzen alle drie naar hetzelfde voorwerp. En de oude
		--- notitie "circles in the air until he lands" klopt met zijn screenshot: hij
		--- hangt boven die kist voordat hij landt.
		---
		--- ⚠️ Zonder dat te zeggen sta je op de juiste plek en zie je niets — precies de
		--- stilte die eruitziet als verouderde data. Vandaar `spawnKey`.
		{ 96491, 2512, 54.03, 72.22, "Farthik the Plunderer", 264854, ach = 63358, crit = 115279,
			spawnKey = "RARE_SPAWN_FROM_CHEST", acct = 98344 },
		-- (Venom Lancer Ori'kassi stood here until 10 Sep 2026; see the note where the
		-- Malformed Leviathan's row stood, above.)
		{ 94860, 2642, 66.40, 62.90, "Nar'zira", 258920, ach = 63358, crit = 115283, acct = 98351 }, -- interior map
		--- Four rares our own lap never saw, from HandyNotes_Midnight 149 (13 Aug 2026)
		--- — the source Rob has told us to trust for rare coordinates without
		--- spot-checking. Its Coiled Isle file went from nothing to fourteen nodes with
		--- this update.
		---
		--- ⚠️ COORDINATES TAKEN, QUEST IDS NOT — AND THAT IS MEASURED, NOT CAUTION.
		---
		--- HandyNotes tracks these with 93829..97122 while our own band is 98344..98354.
		--- Both looked real: their Farthik entry even carries ours as the reputation
		--- reward (`Reputation({id = 2772, gain = 50, quest = 98344})`) beside their own
		--- `quest = 96491`. So the first guess was that a kill fires both and we had each
		--- caught a different one.
		---
		--- `/mh rarequests` on 13 Aug 2026, the day after a Wednesday reset, settled it:
		---
		---     Eversong 0/15 · Zul'Aman 0/15 · Harandar 0/15 · Voidstorm 0/14
		---     Val 0/10 · Naigtal 0/10 · Coiled Isle 2/11 (Big Mon, Nar'zira)
		---
		--- Every older zone cleared at the reset, so OUR band is the weekly flag and does
		--- exactly what this file's header claims. The two still standing are the ones
		--- Rob killed after that reset — and HandyNotes' ids for those same two kills
		--- stayed false. Their numbers did not fire.
		---
		--- 🔴 THAT LAST SENTENCE IS DEAD, 6 Sep 2026. Rob ran `/mh questsnap`, killed
		--- **Destra**, and 95452 flipped — HandyNotes' number for exactly that rare, the
		--- band this comment says does not fire. Their 98355 for the same rare did not.
		--- The weekly half still stands (a permanent flag cannot clear six zones at a
		--- reset); "their numbers did not fire" rested on two kills in a two-day-old zone.
		--- See the REOPENED block above `RARE_QUEST_PAIRS` for the three open readings.
		---
		--- ✅ FILLED IN 6 Sep 2026, and the zero is gone. Rob snapshotted, killed **Garsecg**
		--- — clean, unkilled on both bands — and watched it happen: 94856 (band B) flipped at
		--- the kill, and **98350 (band A) a few minutes later**, after the diff had already
		--- been taken. So band A does fire; it simply LAGS behind the kill, which is why the
		--- Destra measurement earlier that day looked like it contradicted August.
		---
		--- That is one previously-unknown member of the 98344..98355 run, confirmed by
		--- watching it turn. The other four come from the same source and the same run, at
		--- different strengths — say which is which, because they are not equal:
		---   98350 Garsecg   WATCHED: `--` before the kill, `done` after. Measured.
		---   98355 Destra    reads done, and Rob has killed her. Consistent, not watched.
		---   98348 Hisstara  same.
		---   98346 Kari'zah  same.
		---   98349 Szarith   reads `--`, and nobody has killed him. UNTESTED — the only one
		---                   here resting on HandyNotes plus the sequence alone. If Szarith
		---                   ever refuses to tick off, this is the line to suspect first.
		---
		--- ⚠️ Venom Lancer and Malformed Leviathan stay at `0` on purpose. HandyNotes files
		--- their band A as 96969/96970, outside the run that was just validated, they carry
		--- no achievement criterion, and our own note calls the Leviathan an EVENT with no
		--- kill quest of its own. Three reasons to leave them; none of them measured either.
		--- ✅ 10 Sep 2026: moot now. Both left this list as Curse Surge bosses. (They do carry
		--- an achievement criterion after all, in 63390, which is where they went.)
		---
		--- ⚠️ Three further HandyNotes nodes are placeholders — npc id 0 at 10.00/10.00,
		--- named Congealed Malice, Khu'tulak and Susarikk. Not imported; a coordinate
		--- that says 10/10 says nothing.
		{ 94856, 2512, 70.17, 45.29, "Garsecg", 258916, ach = 63358, crit = 118221, acct = 98350 }, -- crit was 110172 (Lady Liminus, 61507); mh-research 3 Oct 2026 -- 🔎 WATCHED
		{ 95452, 2512, 52.05, 32.29, "Destra", 261142, ach = 63358, crit = 115288, acct = 98355 }, -- 🔎 WATCHED
		{ 96464, 2512, 43.85, 50.86, "Hisstara", 265262, ach = 63358, crit = 115281, acct = 98348 },
		{ 97122, 2512, 24.89, 73.54, "Kari'zah the Forgotten", 268090, ach = 63358, crit = 115784, acct = 98346 },
		--- The Underbelly (map 2613), the level below the Vaults of Atal'Utek. One rare
		--- there, from HandyNotes_Midnight 150 — coordinates taken, quest id not.
		--- HandyNotes gives him two ids, 96030 and 98349. ⚠️ CORRECTED 2 Nov 2026: this said he "now carries 98349";
		--- the row has 96030 in field [1] (band B, the later decision above RARE_QUEST_PAIRS) and 98349 only as `acct`.
		--- mh-research, wago 12.1.7.70668: criterion 115282 of 63358 checks quest 96030; no criterion uses 98349.
		---
		--- 📌 mh-research, 2 Nov 2026 (Wowhead npc 263456 + comments, Method, Icy Veins; none of it seen in game):
		--- he is a plain rare, NOT elite ("Level 90 Humanoid (Rare)"), but Underbelly Coilguards and Szarith
		--- Revelators (both Elite) stand on his spot; several players say "bring a group", several soloed him. He
		--- shows NO rare star on the minimap, so the vignette-based auto-skip and scanners do not see him. Spawn
		--- reports range from 10-15 min to hours; outside the Underbelly strike players "ghost-walk" in past a gate
		--- (one source; not settled). Hence `noteKey` = RARE_SZARITH_HINT (chat/tooltip/alarm via RareHintText only;
		--- too long for the arrow's label, which reads RareArrivalHintKey).
		---
		--- ⚠️ He is the WEAKEST entry in this table and the only isle rare nobody has ever
		--- killed, so nothing about him has been watched — not the id, not even that the
		--- coordinates lead to a real spawn. Everything here is HandyNotes plus a sequence.
		-- ⚠️ 15 aug: gevonden in Robs screenshot toen de andere vier gekoppeld waren.
		-- Stond op questID 0 én zonder NPC-id, dus kon zichzelf net zomin afvinken.
		-- Hij telt voor twee achievements; 63358 is degene die deze tab bijhoudt.
		-- Zijn Soft Underbelly-criterium (62601 / 113661) hoort bij die andere hunt.
		-- 16 Oct 2026: HandyNotes_Midnight 159 moved him from 38.40/17.69 to 39.50/27.40.
		-- `last`: a hunt takes him after every other open rare on the isle (Rob, 2 Nov 2026: "goed idee"), because the
		-- way down is long (the Vaults door, a Windcaller, the Underbelly door). See NearestOpenRareRespectingSkips.
		{ 96030, 2613, 39.50, 27.40, "Szarith the Fanged", 263456, ach = 63358, crit = 115282, acct = 98349, last = true,
			noteKey = "RARE_SZARITH_HINT" },
	},
}
--- 2509 = Vaults of Atal'Utek, 2613 = the Underbelly beneath it. Both are children of
--- 2512 and both were measured with `/mh atal` on 13 Aug 2026.
---
--- They are listed here so the Rares tab and `ns.IsZoneCovered` keep answering once you
--- walk down into the Vaults: without them the tab would go blank exactly where a new
--- player is most lost, and "no rare list for this zone" would read as "there is nothing
--- here" — which is the one thing this file's own header says must not happen.
---
--- ⚠️ 2509 itself contributes NO rares. Congealed Malice, Khu'tulak and Susarikk live
--- there (achievement 63601) and HandyNotes still parks all three at 10.00/10.00. A
--- placeholder is not a location; they stay out until someone measures them.
local COILED_ISLE_MAPS = { 2512, 2642, 2509, 2613 }

--------------------------------------------------------------------------------
-- `/mh rarequests` — which quest id actually means "done"?
--------------------------------------------------------------------------------

--- Band A next to band B for the same rare. Band A is what our data rows use; band B is
--- what HandyNotes uses as its own completion flag. HandyNotes lists BOTH per rare, and
--- calls band A the reputation quest — so this table is entirely their data, except that
--- for the seven rares marked below we have also measured band A ourselves.
---
--- ⚠️ `ours` is a name from when we thought we had a band of our own. For the five rares
--- added on 6 Sep 2026 both columns are HandyNotes' — we have measured nothing there but
--- Destra's band B. Do not read column 2 as "our measurement" for those.
--- @field [1] npcID, [2] band A quest, [3] band B quest, [4] name
local RARE_QUEST_PAIRS = {
	{ 256631, 98353, 93829, "Big Mon" }, -- band A measured by us, 13 Aug
	{ 257906, 98352, 94619, "Coin-Eye Skully" }, -- band A measured by us, 13 Aug
	{ 258920, 98351, 94860, "Nar'zira" }, -- band A measured by us, 13 Aug
	{ 261109, 98354, 95447, "Sss'alik, The Rotten Claw" }, -- band A measured by us, 13 Aug
	{ 264854, 98344, 96491, "Farthik the Plunderer" }, -- band A measured by us, 13 Aug
	{ 265237, 98347, 96456, "Lockjaw the Snapper" }, -- band A measured by us, 13 Aug
	{ 268049, 98345, 97112, "Siltmouth, the Unflappable" }, -- band A measured by us, 13 Aug
	-- The five our data rows carry as questID 0. Both columns are HandyNotes'; the only
	-- thing measured here is Destra's 95452, which flipped on Rob's kill (6 Sep 2026).
	{ 261142, 98355, 95452, "Destra" },
	{ 258916, 98350, 94856, "Garsecg" },
	{ 265262, 98348, 96464, "Hisstara" },
	{ 268090, 98346, 97122, "Kari'zah the Forgotten" },
	{ 263456, 98349, 96030, "Szarith the Fanged" },
	-- The two with no achievement criterion. Band A here is NOT 98xxx — HandyNotes puts
	-- their reputation quests in a separate 969xx run, which is itself a reason to doubt
	-- that "band A" is one thing.
	-- ⚠️ Since 10 Sep 2026 neither is in COILED_ISLE.rares (they are Curse Surge bosses, see
	-- the note there). They stay HERE so `/mh rarequests` can still show whether a surge kill
	-- ever flips 93722/93673 or 96969/96970. That is the open question, and this is where it
	-- gets measured.
	-- 🔎 FIRST ANSWER, 10 Sep 2026 (Rob's `/mh rarequests`): Ori'kassi A 96969 done, B 93722 --;
	-- Leviathan A 96970 done, B 93673 --. A surge kill sets band A (the account's) and not band
	-- B, measured on Anna, the character that did the surge the night before (Rob
	-- confirmed the character). Achievement 63390 ticked both criteria in the same reload.
	{ 255927, 96969, 93722, "Venom Lancer Ori'kassi" },
	{ 255087, 96970, 93673, "Malformed Leviathan" },
}

--- 🔴 REOPENED 6 Sep 2026. This block said ANSWERED for three weeks and a single kill
--- contradicted it. Rob took a `/mh questsnap` on the Coiled Isle, killed **Destra**, and
--- diffed: three ids flipped, one of them **95452** — which is HandyNotes' band B for
--- exactly that rare. Band A's 98355 did **not** flip. That is the mirror image of the
--- 13 Aug result recorded below, where band A fired and band B stayed false.
---
--- Both readings cannot be complete. Three explanations survive and none is measured:
---   1. Both bands fire, at different moments or under conditions we have not isolated,
---      and each measurement caught only one of them.
---   2. Band A is weekly and 98355 was ALREADY set before the snapshot (an earlier kill
---      this week) — but then band B's 95452 should have been set by that same kill.
---   3. The bands are not two bands at all. HandyNotes files Venom Lancer and Malformed
---      Leviathan's "band A" as 96969/96970 rather than 98xxx, so the tidy 98344..98355
---      run may be a coincidence of ordering rather than a category.
---
--- ✅✅ SETTLED TWICE, and the second answer overturned the first. Read the note above
--- `IsRareDoneThisWeek` first: band A is the ACCOUNT's weekly, band B is THIS CHARACTER's,
--- and the reward follows band B. The data rows now carry band B in field [1] and band A in
--- `acct`. Everything below is how we got there, kept because the route matters.
---
--- ✅ SETTLED the same evening, by reading 1. Rob snapshotted, killed **Garsecg** — the one
--- rare that was `--` on BOTH bands, so a clean first kill with nothing already true to
--- confuse it — and the two bands fired at different times:
---
---     `/mh questsnap diff`, seconds after the kill:  94856 Garsecg   (band B, alone)
---     `/mh rarequests`, a few minutes later:         A 98350 done · B 94856 done
---
--- ⚠️ "Band A lags" was the reading that evening and it is NOT what happens. Band B fired
--- at the kill because the kill was on that character; band A followed because the account
--- credit propagates behind it. Same observation, right cause found an hour later.
---
--- Band A was still `--` at diff time and `done` shortly after. **Band A lags.** Every
--- earlier reading falls into place: Destra's band A looked like it "failed to fire" that
--- morning because it had fired on an earlier kill, and August's "band B never fires" was
--- a two-day-old zone measured before Season 2.
---
--- ⚠️ So the snapshot tool has a blind spot worth remembering: `/mh questsnap diff` taken
--- immediately after a kill sees band B and misses band A. Wait, or diff twice. The tool
--- that was built to end an inference nearly created one.
---
--- 📌 The four questID-0 rows are filled in above. Which of them is measured and which
--- rides on the sequence is written there per rare, not summarised here — the whole point
--- of this block is that "they all sit in one tidy run" is not evidence about any one of
--- them.
---
--- ⚠️ SUPERSEDED — the 13 Aug reading, kept because it is real data, not because it holds.
---
--- We measured 98344..98354 on the PTR: kill a rare, watch which id flips. HandyNotes
--- tracks the same rares with 93829..97122, and their Farthik entry carries ours as the
--- REPUTATION reward beside their own completion flag — so the first reading was that a
--- kill fires both and neither of us could tell from one kill.
---
--- Run the day after a Wednesday reset, this said otherwise:
---
---     Eversong 0/15 · Zul'Aman 0/15 · Harandar 0/15 · Voidstorm 0/14
---     Val 0/10 · Naigtal 0/10 · Coiled Isle 2/11 (Big Mon, Nar'zira)
---
--- Six zones cleared at the reset, so ours is the weekly flag and this tab's "resets
--- Wednesday" is honest. The two survivors are the ones killed after that reset — and
--- HandyNotes' ids for those very kills stayed false, so theirs did not fire at all.
---
--- ⚠️ The instrument was not the count. It was that the older zones had a whole week
--- behind them and the Coiled Isle, two days old, could not have. A zone with no
--- history cannot answer a question about resets.
---
--- Left in place because the next zone will raise this again, and because it reports
--- rather than decides: what "done this week" means for nine rares is not a call to
--- make from an inference.
---
--- 📌 What of that survives 6 Sep, stated separately because the two halves have very
--- different support. **Band A resets weekly: still standing.** Six zones reading 0/15
--- the day after a reset is not something a permanent flag can do, and Destra's kill
--- says nothing against it. **"Band B never fires": dead.** It rested on two kills in a
--- two-day-old zone — the same too-short-history objection this block raises about
--- itself two paragraphs up, applied to band A but not to band B.
--------------------------------------------------------------------------------
-- `/mh questsnap` — find the quest id a rare actually sets when you kill it
--------------------------------------------------------------------------------

--- 🔴 WHY THIS EXISTS — 6 Sep 2026. Four Coiled Isle rares (Garsecg, Destra, Hisstara,
--- Kari'zah) are recorded with **questID 0**, so nothing can tell whether they are done THIS
--- WEEK. On 15 Aug that gap was filled with an achievement criterion, which is permanent and
--- therefore answers a different question — it hid those four from every route forever, and
--- that is the bug this tool exists to end properly.
---
--- 📌 `PrintRareQuestProbe` cannot help: it compares ids we already know against HandyNotes'.
--- Discovering an unknown id needs the world to change while we watch. So: snapshot every
--- completed quest id in the Midnight band, go kill the rare, snapshot again, and print what
--- flipped. Whatever appears IS the id, measured rather than looked up.
---
--- ⚠️ ROB'S OWN CORRECTION, and it sharpens the instructions: the three isle rares he has
--- left are the ones open for his ACHIEVEMENT, which is not the same as open for the week on
--- this character. If a kill flips nothing, that rare's weekly was already done — try the
--- next one rather than concluding the tool is broken. That is exactly the distinction the
--- addon currently cannot make, so it cannot pre-select for you either.
local QUEST_SCAN_LOW, QUEST_SCAN_HIGH = 84000, 106000

--- @return table|nil set of completed quest ids, nil when the API is missing
local function ScanCompletedQuests()
	local flagged = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
	if not flagged then
		return nil
	end
	local out, n = {}, 0
	for id = QUEST_SCAN_LOW, QUEST_SCAN_HIGH do
		local ok, done = pcall(flagged, id)
		if ok and done then
			out[id] = true
			n = n + 1
		end
	end
	return out, n
end

local function QuestLabel(id)
	if C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local ok, title = pcall(C_QuestLog.GetTitleForQuestID, id)
		if ok and type(title) == "string" and title ~= "" then
			return title
		end
	end
	return "?"
end

--- `/mh questsnap` — remember which quests are complete right now.
function ns.RareQuestSnapshot()
	local prefix = ("|cffffcc00%s|r"):format(ns.L and ns:L("PRINT_PREFIX") or "MH")
	local ids, n = ScanCompletedQuests()
	if not ids then
		print(prefix .. " IsQuestFlaggedCompleted is unavailable on this client.")
		return
	end
	ns.db = ns.db or {}
	--- Kept in SavedVariables on purpose: the whole point is to survive the flight to the
	--- rare, and a /reload in between must not throw the measurement away.
	ns.db.questSnap = { ids = ids, low = QUEST_SCAN_LOW, high = QUEST_SCAN_HIGH }
	print(("%s snapshot taken: %d completed quests between %d and %d."):format(
		prefix, n, QUEST_SCAN_LOW, QUEST_SCAN_HIGH))
	print("   |cff8a8f98Ga nu de rare doden en typ daarna /mh questsnap diff.|r")
	print("   |cff8a8f98If nothing flips, that rare was already done this week — try another.|r")
end

--- `/mh questsnap diff` — what became complete since the snapshot?
function ns.RareQuestSnapshotDiff()
	local prefix = ("|cffffcc00%s|r"):format(ns.L and ns:L("PRINT_PREFIX") or "MH")
	local prev = ns.db and ns.db.questSnap
	if type(prev) ~= "table" or type(prev.ids) ~= "table" then
		print(prefix .. " no snapshot yet — run /mh questsnap first.")
		return
	end
	local ids = ScanCompletedQuests()
	if not ids then
		print(prefix .. " IsQuestFlaggedCompleted is unavailable on this client.")
		return
	end
	local found = 0
	for id in pairs(ids) do
		if not prev.ids[id] then
			found = found + 1
			print(("   |cff40c040%d|r  %s"):format(id, QuestLabel(id)))
		end
	end
	if found == 0 then
		print(prefix .. " nothing flipped since the snapshot.")
		print("   |cff8a8f98That rare was already done this week, or it sets no quest flag.|r")
		return
	end
	print(("%s %d quest id(s) flipped since the snapshot."):format(prefix, found))
	print("   |cff8a8f98One of these is the rare. Other rows can be a quest you happened to|r")
	print("   |cff8a8f98finish on the way — so read the name, not just the number.|r")
	-- 6 sep 2026: Garsecg's kill zette 94856 meteen en 98350 pas een paar minuten later.
	-- Wie hier één keer kijkt, ziet dus maar de helft.
	print("   |cff8a8f98Not every flag arrives at once. Run this AGAIN in a few minutes —|r")
	print("   |cff8a8f98the same snapshot stays, so it costs you nothing.|r")
end

function ns.PrintRareQuestProbe()
	local prefix = ("|cffffcc00%s|r"):format(ns.L and ns:L("PRINT_PREFIX") or "MH")
	local flagged = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
	if not flagged then
		print(prefix .. " IsQuestFlaggedCompleted is unavailable on this client.")
		return
	end

	local function done(id)
		local ok, res = pcall(flagged, id)
		if not ok then
			return "err"
		end
		return res and "|cff40c040done|r" or "|cff8a8f98--|r"
	end

	local rows, oursDone, theirsDone = {}, 0, 0
	print(("%s rare quest ids — band A vs band B, for %d rares:"):format(
		prefix, #RARE_QUEST_PAIRS))
	for _, p in ipairs(RARE_QUEST_PAIRS) do
		local npc, ours, theirs, name = p[1], p[2], p[3], p[4]
		local a, b = done(ours), done(theirs)
		if a:find("done") then
			oursDone = oursDone + 1
		end
		if b:find("done") then
			theirsDone = theirsDone + 1
		end
		print(("   %-26s A %d %-18s B %d %s"):format(name:sub(1, 26), ours, a, theirs, b))
		rows[#rows + 1] = {
			npc = npc, name = name, ours = ours, theirs = theirs,
			oursDone = a:find("done") ~= nil, theirsDone = b:find("done") ~= nil,
		}
	end
	print(("   |cffffd100%d of %d done on band A, %d of %d on band B.|r"):format(
		oursDone, #RARE_QUEST_PAIRS, theirsDone, #RARE_QUEST_PAIRS))
	print("   |cff8a8f98A rare you killed THIS WEEK should read done on whichever band is|r")
	print("   |cff8a8f98the weekly one. Destra flipped B on 6 Sep and not A -- if the rares|r")
	print("   |cff8a8f98you killed since read done on A and not B, the two disagree and|r")
	print("   |cff8a8f98neither band alone can be trusted yet. Report the whole screen.|r")

	--- ⚠️ THE COILED ISLE ALONE CANNOT ANSWER THIS, so the older zones come too.
	---
	--- First run, 13 Aug 2026, the day after a Wednesday reset: 2 of 7 flagged on our
	--- band, 0 of 7 on theirs. That has two readings and they are opposites. Either our
	--- band is permanent — in which case a killed rare stays ticked forever and the
	--- weekly claim in this file's header is wrong — or Rob simply killed those two
	--- today, after the reset, and HandyNotes' ids are inactive.
	---
	--- The zones we have run for weeks separate them, and Rob's own memory is the
	--- instrument. A rare he killed LAST week reading "done" today means the flag never
	--- resets. Every zone is listed for that reason; the aggregate is not the point, the
	--- one line he recognises is.
	print(("%s the same question in the zones we have run for weeks:"):format(prefix))
	local byZone = {}
	for _, zone in ipairs(ZONES) do
		if type(zone) == "table" and zone.rares then
			local names, n = {}, 0
			for _, r in ipairs(zone.rares) do
				local qid = r[1]
				if qid and qid > 0 then
					n = n + 1
					local ok, res = pcall(flagged, qid)
					if ok and res then
						names[#names + 1] = r[5]
					end
				end
			end
			byZone[zone.key] = { done = #names, total = n, names = names }
			print(("   %-18s %d of %d flagged%s"):format(
				zone.shortLabel or zone.key, #names, n,
				#names > 0 and ("  |cff8a8f98" .. table.concat(names, ", "):sub(1, 60) .. "|r") or ""))
		end
	end
	print("   |cffffd100Recognise one you killed LAST week? Then the flag never resets,|r")
	print("   |cffffd100and the weekly tracking in this tab has been permanent all along.|r")

	ns.db = ns.db or {}
	ns.db.rareQuestProbe = {
		at = (time and time()) or 0,
		character = ("%s-%s"):format(
			(UnitName and UnitName("player")) or "?", (GetRealmName and GetRealmName()) or ""),
		oursDone = oursDone,
		theirsDone = theirsDone,
		rows = rows,
		olderZones = byZone,
	}
end

local ZONE_BY_KEY = {}
local ZONE_MAP_IDS = {}

local function IndexZone(zone)
	ZONE_BY_KEY[zone.key] = zone
	ZONE_MAP_IDS[zone.key] = ZONE_MAP_IDS[zone.key] or {}
end

for i = 1, #ZONES do
	IndexZone(ZONES[i])
end
for mapID, zoneKey in pairs(MAP_TO_ZONE_KEY) do
	local list = ZONE_MAP_IDS[zoneKey]
	list[#list + 1] = mapID
end

--- Add the 12.1 zone once the patch is live.
---
--- Deferred rather than gated inline because this file loads at .toc line 133 and
--- the season gate at 157 — `ns.IsSeason2Visible` simply does not exist yet here.
---
--- ⚠️ It hangs on ADDON_LOADED, not PLAYER_LOGIN. PLAYER_LOGIN was too late: the zone
--- rail builds its buttons once, from this table, and Rob got a panel that showed the
--- Coiled Isle's rares (that part refreshes) above a rail with no button for it — so
--- once he clicked another zone he could not get back. Every file in the addon has
--- finished executing by ADDON_LOADED, so the gate exists, and nothing has drawn yet.
---
--- The gate is `IsSeason2Visible` (patch onwards), not `IsSeason2Live` (season
--- onwards): the isle opens WITH the patch on 11 Aug, a week before Season 2. On the
--- PTR the client already reports the newer season, so it appears there by itself —
--- no pretending, the same check answers correctly on both.
local function RegisterPatchZones()
	if ZONE_BY_KEY[COILED_ISLE.key] then
		return
	end
	if not (ns.IsSeason2Visible and ns.IsSeason2Visible()) then
		return
	end
	ZONES[#ZONES + 1] = COILED_ISLE
	IndexZone(COILED_ISLE)
	for _, mapID in ipairs(COILED_ISLE_MAPS) do
		MAP_TO_ZONE_KEY[mapID] = COILED_ISLE.key
		local list = ZONE_MAP_IDS[COILED_ISLE.key]
		list[#list + 1] = mapID
	end
end

local patchZoneFrame = CreateFrame("Frame")
patchZoneFrame:RegisterEvent("ADDON_LOADED")
patchZoneFrame:RegisterEvent("PLAYER_LOGIN") -- belt and braces; the call is idempotent
patchZoneFrame:SetScript("OnEvent", function(_, event, addonName)
	if event == "ADDON_LOADED" and addonName ~= "MidnightHelper" then
		return
	end
	pcall(RegisterPatchZones)
end)

--- Does Midnight Helper have zone data for this map?
---
--- Exists so that "there is nothing here" can be told apart from "we know nothing
--- about here". Those are different statements and only one of them is ours to
--- make. RARES_EMPTY_ZONE already words the visible case correctly ("No rare list
--- for this zone", not "no rares here"); this makes the same distinction available
--- to anything else that wants it, and to /mh zone.
---
--- Patch 12.1 adds the Coiled Isle. Until someone stands in it, its map id is
--- unknown to us -- it has not been datamined and inventing one is not on the
--- table -- so on the day it opens every zone feature will correctly report no
--- coverage rather than an empty list that reads as an answer.
--- @param mapID number|nil defaults to the player's current map
--- @return boolean covered, string|nil zoneKey
function ns.IsZoneCovered(mapID)
	mapID = tonumber(mapID)
	if not mapID and C_Map and C_Map.GetBestMapForUnit then
		local ok, cur = pcall(C_Map.GetBestMapForUnit, "player")
		mapID = ok and cur or nil
	end
	if not mapID then
		return false, nil
	end
	local key = ZoneKeyForMap(mapID)
	return key ~= nil, key
end

--- How many rares MH lists for a zone key. nil when the key is unknown.
--- @return number|nil
function ns.GetZoneRareCount(zoneKey)
	local zone = zoneKey and ZONE_BY_KEY[zoneKey]
	return zone and zone.rares and #zone.rares or nil
end

--------------------------------------------------------------------------------
-- Rare-doodshoofd (Rob-wens 16 jun): zet een Skull-raidmarker op een bekende
-- rare zodra z'n nameplate verschijnt → meteen herkenbaar tussen de mobs.
-- Wereld-only, alleen als 't nog niet gemarkeerd is, opt-out via ns.db.rareSkull.
-- SetRaidTarget is niet protected (werkt solo/in combat; in groep alleen met
-- assist → pcall vangt de stille fail). Set groeit mee met geleerde npcID's.
--------------------------------------------------------------------------------
local RARE_NPC_SET
-- npcID's die je actief jaagt (toast-klik/route) → krijgen ook een skull, ook
-- als we hun npcID nog niet statisch kenden.
local PENDING_SKULL = {}

local function BuildRareNpcSet()
	RARE_NPC_SET = {}
	for _, zone in ipairs(ZONES) do
		for _, rare in ipairs(zone.rares or {}) do
			local n = tonumber(rare[6])
			if n then
				RARE_NPC_SET[n] = true
			end
		end
	end
	if ns.db and type(ns.db.rareNpcIds) == "table" then
		for _, n in pairs(ns.db.rareNpcIds) do
			n = tonumber(n)
			if n then
				RARE_NPC_SET[n] = true
			end
		end
	end
end

local function NpcIdFromGUID(guid)
	-- 12.x: de GUID van een vijandige unit kan secret zijn, en een secret string is
	-- nog steeds een string — type() zegt hier niets en strsplit klapt eronder.
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	return tonumber((select(6, strsplit("-", guid))))
end

-- SetRaidTarget is PROTECTED (ADDON_ACTION_FORBIDDEN) → we tekenen onze eigen
-- skull-texture op de nameplate (taint-veilig, à la RareScanner).
local SKULL_TEX = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_8"

local function IsRareUnit(unit)
	if not unit then
		return false
	end
	if not RARE_NPC_SET then
		BuildRareNpcSet()
	end
	local npcId = NpcIdFromGUID(UnitGUID and UnitGUID(unit))
	return (npcId and (RARE_NPC_SET[npcId] or PENDING_SKULL[npcId])) and true or false
end

local function ShowSkullOnNameplate(np, show)
	if not np then
		return
	end
	local t = np._mhRareSkull
	if show then
		if not t then
			t = np:CreateTexture(nil, "OVERLAY")
			t:SetTexture(SKULL_TEX)
			t:SetSize(26, 26)
			t:SetPoint("BOTTOM", np, "TOP", 0, 2)
			np._mhRareSkull = t
		end
		t:Show()
	elseif t then
		t:Hide()
	end
end

-- Toon/verberg de skull op de nameplate van deze unit (NAME_PLATE_UNIT_ADDED;
-- nameplates worden hergebruikt, dus altijd herevalueren).
local function RefreshNameplateSkull(unit)
	if not unit or (ns.db and ns.db.rareSkull == false) then
		return
	end
	if (IsInInstance and IsInInstance()) or not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then
		return
	end
	local np = C_NamePlate.GetNamePlateForUnit(unit)
	if np then
		ShowSkullOnNameplate(np, IsRareUnit(unit))
	end
end

local function HideNameplateSkull(unit)
	if not (unit and C_NamePlate and C_NamePlate.GetNamePlateForUnit) then
		return
	end
	local np = C_NamePlate.GetNamePlateForUnit(unit)
	if np and np._mhRareSkull then
		np._mhRareSkull:Hide()
	end
end

-- Direct skullen als de rare al op het scherm staat (bijv. meteen na toast-klik).
local function MarkVisibleRareByNpc(npcId)
	if not (npcId and C_NamePlate and C_NamePlate.GetNamePlates) then
		return
	end
	if (ns.db and ns.db.rareSkull == false) or (IsInInstance and IsInInstance()) then
		return
	end
	local plates = C_NamePlate.GetNamePlates()
	if type(plates) ~= "table" then
		return
	end
	for _, np in ipairs(plates) do
		local unit = np and (np.namePlateUnitToken or (np.UnitFrame and np.UnitFrame.unit))
		if unit and NpcIdFromGUID(UnitGUID and UnitGUID(unit)) == npcId then
			ShowSkullOnNameplate(np, true)
		end
	end
end

-- Markeer een gejaagde rare (toast-klik/route): onthoud z'n npcID én skull 'm
-- meteen als 'ie al zichtbaar is.
function ns.MH_FlagRareForSkull(npcId)
	npcId = tonumber(npcId)
	if not npcId then
		return
	end
	PENDING_SKULL[npcId] = true
	MarkVisibleRareByNpc(npcId)
end

do
	local marker = CreateFrame("Frame")
	marker:RegisterEvent("NAME_PLATE_UNIT_ADDED")
	marker:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
	marker:SetScript("OnEvent", function(_, ev, unit)
		if ev == "NAME_PLATE_UNIT_ADDED" then
			RefreshNameplateSkull(unit)
		else
			HideNameplateSkull(unit)
		end
	end)
end

local ZONE_RAIL_W = 148
local ROW_H = 20
local ROW_GAP = 2
local LIST_COL_GAP = 8
local ZONE_BTN_H = 30
local ZONE_BTN_GAP = 6
local FOOTER_BTN_H = 24
local FOOTER_BOTTOM_INSET = 10
local FOOTER_GAP_ABOVE = 8
local FAR_CROSSMAP_SORT = 1e9

local frame
local titleFs
local subtitleFs
local zoneRail
local zoneBtns = {}
local listHost
local nearestBtn
local routeBtn
local rowBtns = {}
local selectedZoneKey

local vignetteCacheZoneKey = nil
local vignetteCacheAt = 0
local vignetteUpLookup = {}
local VIGNETTE_CACHE_SEC = 2.5
-- Match radius in continent world yards between a live vignette and a known
-- rare spawn point (rares roam, so this is generous).
local VIGNETTE_MATCH_YARDS = 130

-- Geleerd van RareScanner (RSConstants.IsNpcAtlas): alleen vignettes met een
-- kill-atlas zijn rares. Treasures ("VignetteLoot*"), events ("VignetteEvent*")
-- en quest-POI's vielen eerder in onze afstandsmatch → false positives.
local RARE_KILL_ATLAS = {
	["VignetteKill"] = true,
	["VignetteKillElite"] = true,
	["vignettekillboss"] = true, -- RareScanner kent deze lowercase-variant
}

-- true = zeker een rare-vignette; nil = atlas onbekend (oude client/edge case:
-- behandel als "misschien", alleen naam-match toestaan); false = zeker géén rare.
local function VignetteKillClass(info)
	local atlas = info and info.atlasName
	if type(atlas) ~= "string" or atlas == "" then
		return nil
	end
	return RARE_KILL_ATLAS[atlas] == true
end

-- npcID zit in veld 6 van objectGUID ("Creature-0-...-npcID-spawnUID"),
-- zelfde extractie als RareScanner (RSButtonHandler).
local function NpcIdFromObjectGUID(guid)
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	return tonumber((select(6, strsplit("-", guid))))
end

-- Zelflerende npcIDs (Robs idee, 12 jun): elke keer dat een vignette aan
-- een rare gekoppeld wordt, leren we het npcID (ns.db.rareNpcIds[questId])
-- — na één hunt kent de addon de modellen van de zone. Never-lie: alleen
-- live geziene koppelingen, nooit gegokt. Bron voor het hover-voorbeeld,
-- de toast-fallback én steeds sterkere npcID-first-matching.
local function LearnRareNpc(questId, npcID)
	if not (ns.db and questId and npcID) then
		return
	end
	if type(ns.db.rareNpcIds) ~= "table" then
		ns.db.rareNpcIds = {}
	end
	ns.db.rareNpcIds[questId] = npcID
end

-- Bekend npcID voor een rare: statisch dataveld (rare[6]) wint, daarna het
-- geleerde ID uit SavedVariables.
local function KnownRareNpc(rare)
	if not rare then
		return nil
	end
	local static = tonumber(rare[6])
	if static then
		return static
	end
	local m = ns.db and ns.db.rareNpcIds
	return m and m[rare[1]] or nil
end

-- Unieke sleutel per rare voor up/found-tracking. Normaal de kill-quest-ID
-- (veld 1); voor rares zonder bevestigde kill-quest (questId 0, bijv. de
-- Showdown-rares van Val/Naigtal) valt 'ie terug op het npcID (veld 6) zodat
-- ze niet allemaal op sleutel "0" botsen.
local function RareKey(rare)
	local q = tonumber(rare and rare[1])
	if q and q ~= 0 then
		return tostring(q)
	end
	local n = tonumber(rare and rare[6])
	if n then
		return "npc:" .. n
	end
	return tostring(rare and rare[1])
end

local function GetCurrentZoneKey()
	if not C_Map or not C_Map.GetBestMapForUnit then
		return nil
	end
	local mapID = C_Map.GetBestMapForUnit("player")
	return mapID and ZoneKeyForMap(mapID) or nil
end

local function GetSelectedZoneKey()
	if selectedZoneKey and ZONE_BY_KEY[selectedZoneKey] then
		return selectedZoneKey
	end
	local u = ns.db and ns.db.ui
	local saved = u and u.raresSelectedZone
	if saved and ZONE_BY_KEY[saved] then
		return saved
	end
	return GetCurrentZoneKey() or ZONES[1].key
end

local function SetSelectedZoneKey(key)
	if not key or not ZONE_BY_KEY[key] then
		return
	end
	selectedZoneKey = key
	if ns.db then
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.raresSelectedZone = key
	end
end

local function GetRareDisplayName(rare)
	if rare[5] and rare[5] ~= "" then
		return rare[5]
	end
	local questId = rare[1]
	if not questId then
		return "?"
	end
	ns._mhRaresQuestTitleCache = ns._mhRaresQuestTitleCache or {}
	local cached = ns._mhRaresQuestTitleCache[questId]
	if cached ~= nil then
		return cached or ("Rare " .. tostring(questId))
	end
	if C_TaskQuest and C_TaskQuest.GetQuestInfoByQuestID then
		local ok, title = pcall(C_TaskQuest.GetQuestInfoByQuestID, questId)
		if ok and type(title) == "string" and title ~= "" then
			ns._mhRaresQuestTitleCache[questId] = title
			return title
		end
	end
	if C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local ok, title = pcall(C_QuestLog.GetTitleForQuestID, questId)
		if ok and type(title) == "string" and title ~= "" then
			ns._mhRaresQuestTitleCache[questId] = title
			return title
		end
	end
	ns._mhRaresQuestTitleCache[questId] = false
	return "Rare " .. tostring(questId)
end

--- Is deze rare al gedaan?
---
--- ⚠️ HERSCHREVEN 15 aug 2026. Nam eerst alleen een questID. Vier Coiled
--- Isle-rares dragen questID 0 — Garsecg, Destra, Hisstara en Kari'zah — en
--- konden zichzelf dus nooit afvinken; de kaart bleef grijs terwijl je hem net
--- had gedood. De achievement-criteria van 63358 dekken ze allemaal, en dat is
--- wat het spel zélf telt. Dezelfde oplossing die op 15 aug bij The Honored
--- Dead van begin tot eind bewezen werd.
---
--- Neemt een rare-rij OF een kaal questID, zodat de aanroepplekken die alleen
--- een getal hebben blijven werken. Een rij zonder `crit` valt gewoon terug op
--- zijn quest, precies zoals eerst.
---
--- 🔴 EN DIE OPLOSSING VAN 15 AUG WAS FOUT — GEMETEN 6 sep 2026, door Rob.
---
--- Hij stond op de Coiled Isle **naast een levende Hisstara** en kreeg geen alert en geen
--- route. `/mh rarescan` ter plekke: `match=Hisstara done=true`. En het beslissende detail
--- kwam van hemzelf: **het was een nieuwe week**, dus de weekly stond open.
---
--- 📌 Een achievement-criterium is PERMANENT. Het antwoordt op "heb je hem ooit gedood", niet
--- op "heb je hem deze week gedaan". Eén kill sloot die vier rares dus voorgoed uit van élke
--- route en élke melding — stil, en juist in de weken dat ze wél lonen.
---
--- ⚠️ HET CRITERIUM MAG DEZE VRAAG DUS NIET BEANTWOORDEN. Voor die vier is er géén
--- weeksignaal, en "onbekend" hoort hier `false` te zijn: liever een rare aanbieden die al af
--- is dan er één verzwijgen die openstaat. Dat is dezelfde keuze als overal in deze addon —
--- een zichtbare onvolkomenheid is beter dan een stille.
---
--- 📌 DE PRIJS, hardop: die vier vinken zichzelf niet meer af in de lijst. Dat was precies
--- de klacht die op 15 aug tot deze code leidde, dus dit ruilt de ene onvolkomenheid voor de
--- andere — maar de nieuwe is te zien en de oude niet.
---
--- 🔴 DE ECHTE OPLOSSING is hun werkelijke quest-id vinden; dan werken beide eigenschappen.
--- `PrintRareQuestProbe` vergelijkt alleen bekende id's en kan er geen ontdekken, dus dat
--- vraagt een voor/na-scan rond een kill. Staat als open punt in NEXT_SESSION.
---
--- ⚠️ EN NIET VERWARREN MET DE ANDERE VONDST VAN DIE MIDDAG: een TWEEDE kill in dezelfde week
--- geeft **geen** shard — ook door Rob gemeten, en het is de reden dat er géén "farm-modus"
--- gebouwd is. Deze fix gaat over weken waarin de rare wél loont.
--- 🔑 WHICH FLAG THIS READS, AND WHY — settled 6 Sep 2026, in three measurements.
---
--- Every Midnight rare carries TWO quest ids and they answer different questions:
---
---     band A  98344..98355   your ACCOUNT did this rare this week
---     band B  93673..97122   THIS CHARACTER did this rare this week
---
--- 1. Rob's alt, which has never set foot on the Coiled Isle, read band A as done for
---    eleven rares — Garsecg included, whose flag had come on that afternoon after a kill
---    on a different character. So band A crosses characters.
--- 2. On that same alt, band B read done for exactly ONE rare: Siltmouth, the one it had
---    just killed. On the main, band B read done for a different set. So band B does not.
--- 3. 🔴 And the reward follows band B, not band A. The alt killed **Siltmouth while band
---    A said done** and was paid **50 Coffer Key Shards**.
---
--- Point 3 is why field [1] is band B. Reading band A meant the panel greyed out, the
--- route skipped, and the scanner stayed silent for rares an alt could still be paid for —
--- three symptoms of one wrong question, and actively harmful to the one thing Rob was
--- doing with this tab.
---
--- ⚠️ The `acct` field keeps band A beside it. Nothing reads it yet; it is there because
--- it was measured and because "your other character already did this" is worth saying
--- out loud one day.
---
--- 🔴 UNMEASURED, AND IT MATTERS ON WEDNESDAY: whether band B resets weekly. Until the
--- reset both readings agree, so nothing here is at risk yet — but if band B turns out to
--- be permanent, this becomes the 15 Aug achievement-criterion bug wearing new clothes and
--- a rare killed once will never be offered again. `/mh rarequests` after Wednesday's reset
--- answers it in one screen: band B should go back to `--`.
local function IsRareDoneThisWeek(rareOrQuest)
	local questId
	if type(rareOrQuest) == "table" then
		questId = rareOrQuest[1]
	else
		questId = tonumber(rareOrQuest)
	end

	if not questId or questId == 0 then
		return false
	end
	if not C_QuestLog or not C_QuestLog.IsQuestFlaggedCompleted then
		return false
	end
	return C_QuestLog.IsQuestFlaggedCompleted(questId) and true or false
end

local function GetPlayerPositionOnMap(mapID)
	if not mapID or not C_Map or not C_Map.GetPlayerMapPosition then
		return nil, nil
	end
	local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
	if not okPos or not pos then
		okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID)
	end
	if not okPos or not pos then
		return nil, nil
	end
	local px, py
	if type(pos.GetXY) == "function" then
		local okXY, x, y = pcall(pos.GetXY, pos)
		if okXY and type(x) == "number" and type(y) == "number" then
			px, py = x, y
		end
	end
	if px == nil and type(pos.x) == "number" and type(pos.y) == "number" then
		px, py = pos.x, pos.y
	end
	if type(px) ~= "number" or type(py) ~= "number" then
		return nil, nil
	end
	return px, py
end

-- Convert a map position (0..1) to continent world coordinates (yards). World
-- coords are isotropic and comparable across maps in the same world, unlike raw
-- 0..1 map coords whose x/y scales differ on non-square zone maps — which is
-- why plain normalized distance misranks nearby rares.
local function MapPosToWorld(mapID, xPct, yPct)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	-- GetWorldPosFromMapPos returns (continentID, worldPosition); through pcall
	-- that is (ok, continentID, worldPosition).
	local ok, _, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(xPct, yPct))
	if ok and type(world) == "table" then
		local wx, wy
		if world.GetXY then
			wx, wy = world:GetXY()
		else
			wx, wy = world.x, world.y
		end
		if type(wx) == "number" and type(wy) == "number" then
			return wx, wy
		end
	end
	return nil
end

local function GetRareWorldPos(rare)
	local m = tonumber(rare[2])
	if not m then
		return nil
	end
	return MapPosToWorld(m, (tonumber(rare[3]) or 0) / 100, (tonumber(rare[4]) or 0) / 100)
end

local function GetPlayerWorldPos()
	if not (C_Map and C_Map.GetBestMapForUnit) then
		return nil
	end
	local pmap = C_Map.GetBestMapForUnit("player")
	if not pmap then
		return nil
	end
	local px, py = GetPlayerPositionOnMap(pmap)
	if not px then
		return nil
	end
	return MapPosToWorld(pmap, px, py)
end

-- Distance (world yards) from a reference world point to a rare. With no
-- reference, the player's current world position is used. Falls back to
-- normalized same-map distance only when world coordinates are unavailable.
local function RareDistanceFromRef(rare, idx, refWX, refWY)
	local rx, ry = GetRareWorldPos(rare)
	if rx and ry then
		local ax, ay = refWX, refWY
		if not (ax and ay) then
			ax, ay = GetPlayerWorldPos()
		end
		if ax and ay then
			local dx = rx - ax
			local dy = ry - ay
			return math.sqrt(dx * dx + dy * dy)
		end
	end

	local tMap = tonumber(rare[2])
	if tMap and not (refWX and refWY) then
		local px, py = GetPlayerPositionOnMap(tMap)
		if px then
			local dx = (tonumber(rare[3]) or 0) / 100 - px
			local dy = (tonumber(rare[4]) or 0) / 100 - py
			return math.sqrt(dx * dx + dy * dy)
		end
	end

	return FAR_CROSSMAP_SORT + idx
end

local function RareSortDistance(rare, idx, refWX, refWY)
	return RareDistanceFromRef(rare, idx, refWX, refWY)
end

local function FindNearestIncompleteRare(zone)
	if not zone or not zone.rares then
		return nil
	end
	local pwx, pwy = GetPlayerWorldPos()
	local bestRare, bestDist
	for idx, rare in ipairs(zone.rares) do
		if not IsRareDoneThisWeek(rare) then
			local dist = RareDistanceFromRef(rare, idx, pwx, pwy)
			if not bestDist or dist < bestDist then
				bestDist = dist
				bestRare = rare
			end
		end
	end
	return bestRare
end

-- Rares you skipped this hunt (RareKey -> true). A skipped rare is pushed to the
-- back so the arrow moves on when a rare isn't spawned; you still get it once the
-- rest are done (or when everything left is skipped, we cycle back over them).
local skippedRares = {}

-- Nearest still-open rare, honouring skips: a non-skipped rare always wins; only if
-- every remaining rare is skipped do we clear the skip list and cycle over them.
local function NearestOpenRareRespectingSkips(zone)
	if not zone or not zone.rares then
		return nil
	end
	local pwx, pwy = GetPlayerWorldPos()
	local best, bestDist, skippedBest, skippedDist, lastBest, lastDist
	for idx, rare in ipairs(zone.rares) do
		if not IsRareDoneThisWeek(rare) then
			local dist = RareDistanceFromRef(rare, idx, pwx, pwy)
			-- A `last` rare (Szarith, far below the Vaults) waits until every other open one is done. Before the skipped
			-- ones come round again, though: those are cycled forever, so behind them a `last` rare would never come.
			if rare.last and not skippedRares[RareKey(rare)] then
				if not lastDist or dist < lastDist then
					lastDist, lastBest = dist, rare
				end
			elseif skippedRares[RareKey(rare)] then
				if not skippedDist or dist < skippedDist then
					skippedDist, skippedBest = dist, rare
				end
			elseif not bestDist or dist < bestDist then
				bestDist, best = dist, rare
			end
		end
	end
	if best then
		return best
	end
	if lastBest then
		return lastBest
	end
	if skippedBest then
		wipe(skippedRares) -- only skipped rares remain: cycle back over them
		return skippedBest
	end
	return nil
end

local huntLead -- the rare the hunt points at now (HuntNextLead keeps it until it is settled)

--- The rare a running hunt points at. Since 2 Nov 2026 that is no longer always the nearest open one (HuntNextLead
--- holds its lead), so skip, auto-advance and the arrival hint ask this instead of NearestOpenRareRespectingSkips:
--- otherwise "skip" would skip whichever rare happens to be nearest, not the one the arrow is on.
local function CurrentHuntRare(zone)
	if huntLead and zone and zone.rares and not IsRareDoneThisWeek(huntLead) then
		for _, rare in ipairs(zone.rares) do
			if rare == huntLead then
				return huntLead
			end
		end
	end
	return zone and NearestOpenRareRespectingSkips(zone) or nil
end

--- The zone a running Generate Route hunt was made for, or nil (assigned below, next to the hunt store).
local HuntZoneKey

--- 🔴 A HUNT STAYS IN THE ZONE YOU CHOSE. Rob, 25 Oct 2026, in Silvermoon: Rares tab, Coiled Isle, Generate Route,
--- and the arrow sent him round Eversong. The route pinned the Coiled Isle rares, but every "what next?" asked this
--- function, which put the zone you STAND in first. A hunt now keeps its own zone; the runner takes you there
--- (portal, flight) like a single rare route does. Without a hunt: the zone you stand in, else the selected one.
local function CurrentHuntZone()
	local key = (HuntZoneKey and HuntZoneKey()) or GetCurrentZoneKey() or GetSelectedZoneKey()
	return key and ZONE_BY_KEY[key] or nil
end

-- Public: the nearest still-open rare as a lead {mapID,x,y,name}, or nil. Used by
-- NativeArrow (no-TomTom mode) to keep the standalone arrow advancing to the next
-- rare after you kill one — TomTom does this itself, but the native path needs us
-- to re-point. Prefers the zone you're standing in, else the selected zone.
--- What the arrow should add to its label once you are nearly there, or nil.
---
--- ⚠️ ARRIVAL ONLY, and that is the whole design. A rare's coordinate is right for the
--- entire journey; it is at the destination that it can mislead, because the player
--- stands on the dot, sees nothing and blames the data. Two ways that happens, both
--- measured on 19 aug:
---   * the mob swims (Coin-Eye Skully — three sources, three points, one line);
---   * the mob is not there until you do something (Farthik — you open a chest, and the
---     coordinate everyone published is the chest).
---
--- `spawnKey` wins over `roams`: "open the chest" is an instruction, "look around" is a
--- consolation, and a player who can act should be told the action.
function ns.RareArrivalHintKey(rare)
	if type(rare) ~= "table" then
		return nil
	end
	if rare.spawnKey then
		return rare.spawnKey
	end
	if rare.roams then
		return "ARROW_TARGET_ROAMS"
	end
	return rare.elite and "RARE_ELITE_HINT" or nil
end

--- Everything worth saying about a rare before you fight it, as one resolved line, or nil.
---
--- 🆕 16 Sep 2026, Rob: *"ja doe die elite-regel er maar bij"*, after flying to Hardin Steellock
--- and finding he cannot be soloed. `elite` is a second fact next to the quirk, not instead of it:
--- Blackcore has to be summoned AND needs a group, so a single key could only ever tell half. The
--- arrow keeps using `RareArrivalHintKey` (its label has room for one word-group); every surface a
--- player reads -- the alarm, the arrival chat line, the tooltip -- uses this.
function ns.RareHintText(rare)
	if type(rare) ~= "table" then
		return nil
	end
	local parts = {}
	local function add(key)
		local t = key and ns.L and ns:L(key)
		-- A key that does not resolve is left out rather than printed by name.
		if type(t) == "string" and t ~= "" and t ~= key then
			parts[#parts + 1] = t
		end
	end
	if rare.spawnKey then
		add(rare.spawnKey)
	elseif rare.roams then
		add("ARROW_TARGET_ROAMS")
	end
	if rare.elite then
		add("RARE_ELITE_HINT")
	end
	-- A longer note for one rare (Szarith, 2 Nov 2026): said where there is room, never on the arrow's label.
	if rare.noteKey then
		add(rare.noteKey)
	end
	if #parts == 0 then
		return nil
	end
	return table.concat(parts, " ")
end

--------------------------------------------------------------------------------
--- Arrival hint, said out loud instead of drawn.
---
--- ⚠️ THE FIRST VERSION PUT THIS ON OUR ARROW'S LABEL, AND ROB NEVER SAW IT. He has
--- TomTom, and NativeArrow's own header says what happens then: "While TomTom's crazy
--- arrow is actually showing, this module stands down." So the label the hint lived on
--- is not drawn for him — nor for most of his testers, nor for anyone else running
--- TomTom. A note attached to a thing that usually is not there is not a note.
---
--- Chat does not care who draws the arrow. It costs one line, it cannot be missed, and
--- it survives TomTom, WaypointUI and having no arrow at all.
---
--- ⚠️ ONCE PER RARE, not once per tick. The ticker runs at 2s while a rare route is
--- live; without the guard this would be a sentence every two seconds for as long as
--- you stand there, which is how a useful line becomes something people switch off.
--------------------------------------------------------------------------------

local HINT_TICK_SEC = 2
local ARRIVAL_HINT_YARDS = 80
local hintTicker
local hintSaidFor = {} -- npcID -> true for rares we have already spoken about

local function PlayerWorldPos()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then
		return nil
	end
	local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
	if not okM or not mapID then
		return nil
	end
	local okP, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
	if not okP or not pos or not pos.GetXY then
		return nil
	end
	local okXY, px, py = pcall(pos.GetXY, pos)
	if not okXY or type(px) ~= "number" then
		return nil
	end
	return MapPosToWorld(mapID, px, py)
end

--- Say the hint for the rare the arrow is currently on, once per rare.
local function CheckArrivalHint()
	-- Resolve the lead per tick rather than pinning one rare: the arrow advances to the
	-- next open rare by itself, and a watcher holding the rare it started on would go on
	-- describing a mob nobody is walking to.
	local zone = CurrentHuntZone()
	local rare = zone and CurrentHuntRare(zone)
	if not rare then
		return
	end
	local text = ns.RareHintText(rare)
	if not text then
		return
	end
	local npc = rare[6]
	if hintSaidFor[npc] then
		return
	end
	local rx, ry = GetRareWorldPos(rare)
	local px, py = PlayerWorldPos()
	if not (rx and px) then
		return -- no position here (some delves refuse); silence beats a wrong nudge
	end
	local dx, dy = rx - px, ry - py
	if (dx * dx + dy * dy) > (ARRIVAL_HINT_YARDS * ARRIVAL_HINT_YARDS) then
		return
	end
	hintSaidFor[npc] = true
	print(("|cffffff78Midnight Helper:|r %s — %s"):format(GetRareDisplayName(rare), text))
end

--- Run the watcher wherever there are rares to be near, and nowhere else.
---
--- ⚠️ IT USED TO START WITH OUR ROUTE, AND ROB STILL SAW NOTHING. `_mhRouteOwner` is a
--- runtime variable: his /reload wiped it, while TomTom's waypoint survived the reload
--- untouched. So he walked the last stretch on TomTom's arrow with no route claimed on
--- our side, and a watcher waiting for `_mhRouteOwner == "rare"` waited forever.
---
--- Which was the wrong condition to begin with, and for the same reason the hint was on
--- the wrong surface an hour ago: this is a fact about a PLACE you are standing near, not
--- about a route you happened to start in this session. Tying it to our own bookkeeping
--- means it works for the player who used our button and fails for everyone else — and
--- everyone else is most of them.
---
--- Zone in, ticker on; zone out, ticker off. Costs one lookup every 2s in Midnight zones.
function ns.UpdateRareArrivalWatch()
	local inRareZone = CurrentHuntZone() ~= nil
	if not inRareZone then
		if hintTicker then
			hintTicker:Cancel()
			hintTicker = nil
		end
		return
	end
	if hintTicker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	hintTicker = C_Timer.NewTicker(HINT_TICK_SEC, CheckArrivalHint)
end

--- `/mh rarehint` — why you are or are not hearing the arrival line.
---
--- This hint has now failed twice in a row without saying a word about it: first on a
--- surface TomTom hides, then on a condition a /reload cleared. Both times the only
--- evidence was Rob standing next to a rare seeing nothing, which does not distinguish
--- between six different causes. `/mh arrow` exists for exactly this reason on the
--- arrow; this is the same idea one layer down.
function ns.PrintRareHintState()
	local p = "|cffffff78Midnight Helper:|r"
	local zone = CurrentHuntZone()
	print(("%s rare-hint state"):format(p))
	print(("   zone: %s"):format(zone and "found" or "|cffff5040none — no rares tracked here|r"))
	print(("   ticker: %s"):format(hintTicker and "|cff40c040running|r" or "|cffff5040off|r"))
	local rare = zone and NearestOpenRareRespectingSkips(zone)
	if not rare then
		print("   |cffff5040no open rare — all done this week, or none in range of the list|r")
		return
	end
	local key = ns.RareArrivalHintKey(rare)
	print(("   nearest open rare: %s  |cff8a8f98npc %s%s|r"):format(
		GetRareDisplayName(rare), tostring(rare[6]), rare.elite and ", elite" or ""))
	print(("   hint key: %s"):format(key or "|cff8a8f98none — this rare has no quirk to mention|r"))
	if key then
		local text = ns.RareHintText(rare)
		print(("   says: %s"):format(text or "|cffff5040UNRESOLVED — key missing from enUS|r"))
		print(("   already said: %s"):format(hintSaidFor[rare[6]] and "yes (once per session)" or "no"))
	end
	local rx, ry = GetRareWorldPos(rare)
	local px, py = PlayerWorldPos()
	if rx and px then
		local dx, dy = rx - px, ry - py
		local d = math.sqrt(dx * dx + dy * dy)
		print(("   distance: |cffffd100%.0f yd|r  (speaks under %d)"):format(d, ARRIVAL_HINT_YARDS))
	else
		print("   distance: |cffff5040unknown — no position here|r")
	end
end

function ns.GetNearestIncompleteRareLead()
	local zone = CurrentHuntZone()
	local rare = zone and CurrentHuntRare(zone)
	if not rare then
		return nil
	end
	return { mapID = rare[2], x = rare[3], y = rare[4], name = GetRareDisplayName(rare),
		hintKey = ns.RareArrivalHintKey(rare) }
end

-- Public: fully stop the rare hunt (used by ns.ClearActiveRoute / /mh clear). Clears
-- the shared arrow, skip list and TomTom waypoints so nothing re-draws.
--- Travel phase 4: the owner and the arrow are the route runner's; the runner drops the rare routes (running or paused)
--- and lets a paused route go on.
function ns.StopRareRoute()
	wipe(skippedRares)
	huntLead = nil
	ns.MH_TomTomClearAll()
	ns._mhLastRoutedRareQuest = nil
	if ns.Travel and ns.Travel.Has and ns.Travel.Has("rare") then
		ns.Travel.Drop("rare", "rare stopped")
	end
end

-- Public: skip the rare the arrow is on right now (e.g. it isn't spawned). Pushes it
-- to the back so the arrow flows to the next open rare; you return to it later. Only
-- meaningful during a full rare hunt (Generate Route).
function ns.SkipCurrentRare()
	if ns._mhRouteOwner ~= "rare" then
		return false
	end
	-- Skip only advances a FULL hunt (Generate Route). A single Find-Nearest route
	-- deliberately stays on its one rare, so don't pretend it moved on.
	if ns._mhLastRoutedRareQuest then
		local msg = ns:L("RARES_SKIP_SINGLE")
		if not msg or msg == "RARES_SKIP_SINGLE" then
			msg = "Skip works during Generate Route. Use it to chain past un-spawned rares."
		end
		print("|cffffff78Midnight Helper:|r " .. msg)
		return true
	end
	local zone = CurrentHuntZone()
	local cur = zone and CurrentHuntRare(zone)
	if not cur then
		return false
	end
	skippedRares[RareKey(cur)] = true
	-- The route runner points (phase 4): ask it to take the next lead now.
	if ns.Travel and ns.Travel.Refresh then
		ns.Travel.Refresh("rare", { skip = true })
	end
	local nextRare = NearestOpenRareRespectingSkips(zone)
	if nextRare and RareKey(nextRare) ~= RareKey(cur) then
		local msg = ns:L("RARES_SKIP_DONE_FMT")
		if not msg or msg == "RARES_SKIP_DONE_FMT" then
			msg = "Skipped %s — arrow moved to the next rare."
		end
		print("|cffffff78Midnight Helper:|r " .. msg:format(GetRareDisplayName(cur)))
	else
		local msg = ns:L("RARES_SKIP_LAST")
		if not msg or msg == "RARES_SKIP_LAST" then
			msg = "That's the last open rare — nothing to skip to."
		end
		print("|cffffff78Midnight Helper:|r " .. msg)
	end
	return true
end

-- Same first stop as Find Nearest Rare, then greedy nearest-neighbor for the rest.
local function BuildGreedyRareRoute(zone)
	local remaining = {}
	for idx, rare in ipairs(zone.rares) do
		if not IsRareDoneThisWeek(rare) then
			remaining[#remaining + 1] = { rare = rare, idx = idx }
		end
	end
	if #remaining == 0 then
		return {}, false
	end

	local pwx, pwy = GetPlayerWorldPos()
	if #remaining == 1 then
		return { remaining[1].rare }, RareSortDistance(remaining[1].rare, remaining[1].idx, pwx, pwy) < FAR_CROSSMAP_SORT
	end

	local ordered = {}
	local usedDistance = false
	local refWX, refWY

	local firstRare = FindNearestIncompleteRare(zone)
	if firstRare then
		for i = 1, #remaining do
			if remaining[i].rare == firstRare then
				local firstIdx = remaining[i].idx
				table.remove(remaining, i)
				ordered[#ordered + 1] = firstRare
				refWX, refWY = GetRareWorldPos(firstRare)
				if RareSortDistance(firstRare, firstIdx, pwx, pwy) < FAR_CROSSMAP_SORT then
					usedDistance = true
				end
				break
			end
		end
	end

	while #remaining > 0 do
		local bestI, bestDist, bestIdx
		for i, entry in ipairs(remaining) do
			local dist = RareDistanceFromRef(entry.rare, entry.idx, refWX, refWY)
			if dist < FAR_CROSSMAP_SORT then
				usedDistance = true
			end
			if not bestDist or dist < bestDist or (dist == bestDist and entry.idx < bestIdx) then
				bestDist = dist
				bestI = i
				bestIdx = entry.idx
			end
		end
		local pick = table.remove(remaining, bestI)
		ordered[#ordered + 1] = pick.rare
		refWX, refWY = GetRareWorldPos(pick.rare)
	end

	return ordered, usedDistance
end

-- Geroutete-rares-administratie (Rob 11 jun, iteratie 2): persistent in
-- ui.rareAlert.routedIds zodat een /reload de rare-hunt niet "vergeet", en
-- als sét omdat GenerateRaresRoute álle rares van de zone routeert. Week-
-- anker erbij zodat een set van vorige week niet blijft naspoken. Gebruik:
-- (a) alert voor een geroutete rare = "je bent er bijna"-tekst i.p.v.
-- "click to add a waypoint"; (b) instelling "alleen melden tijdens hunt".
local function RareRouteAnchor()
	if ns.MhGetWeeklyResetAnchorTs then
		local ok, ts = pcall(ns.MhGetWeeklyResetAnchorTs)
		if ok and tonumber(ts) and ts > 0 then
			return ts
		end
	end
	return 0
end

local function GetRareRouteStore(create)
	local ui = ns.db and ns.db.ui
	if type(ui) ~= "table" then
		return nil
	end
	if type(ui.rareAlert) ~= "table" then
		if not create then
			return nil
		end
		ui.rareAlert = {}
	end
	return ui.rareAlert
end

-- PER CHARACTER (Robs paladin, 12 jun: logde naast een rare in en kreeg de
-- "je bent er bijna"-tekst door de route van een ándere char — ns.db.ui is
-- account-breed). Hunts zijn van de char die de route startte.
local function GetCharRouteStore(create)
	local ra = GetRareRouteStore(create)
	local guid = UnitGUID and UnitGUID("player")
	if not ra or not guid then
		return nil
	end
	-- Legacy account-brede velden opruimen (pre-12-jun).
	ra.routedIds, ra.routedAnchor = nil, nil
	if type(ra.routedByChar) ~= "table" then
		if not create then
			return nil
		end
		ra.routedByChar = {}
	end
	local s = ra.routedByChar[guid]
	if type(s) ~= "table" then
		if not create then
			return nil
		end
		s = {}
		ra.routedByChar[guid] = s
	end
	return s
end

local function MarkRareRouted(rare, replace)
	local s = rare and GetCharRouteStore(true)
	if not s then
		return
	end
	local anchor = RareRouteAnchor()
	if replace or type(s.ids) ~= "table" or s.anchor ~= anchor then
		s.ids = {}
	end
	s.anchor = anchor
	s.ids[RareKey(rare)] = true
end

local function IsRareRouted(rare)
	local s = rare and GetCharRouteStore(false)
	if not s or type(s.ids) ~= "table" or s.anchor ~= RareRouteAnchor() then
		return false
	end
	return s.ids[RareKey(rare)] == true
end

-- Hunt is actief zolang minstens één geroutete rare nog niet gedaan is —
-- de hunt dooft dus vanzelf zodra de route is afgewerkt (of bij de reset).
local function IsRareHuntActive()
	local s = GetCharRouteStore(false)
	if not s or type(s.ids) ~= "table" or s.anchor ~= RareRouteAnchor() then
		return false
	end
	for id in pairs(s.ids) do
		if not IsRareDoneThisWeek(tonumber(id)) then
			return true
		end
	end
	return false
end

-- Saved with the hunt (per character, like its ids), so a /reload keeps the zone too. Only while the hunt runs.
HuntZoneKey = function()
	local s = GetCharRouteStore(false)
	if s and s.zone and ZONE_BY_KEY[s.zone] and IsRareHuntActive() then
		return s.zone
	end
	return nil
end

local function SetHuntZoneKey(key)
	local s = GetCharRouteStore(true)
	if s then
		s.zone = key
	end
end

--------------------------------------------------------------------------------
-- 🚌 Travel phase 4 (16 Oct 2026): the ROUTE RUNNER points (Modules/Travel/TravelRoute.lua); a rare route only
-- answers "what next?". Gone: the owner claims, `_mhRarePrevOwner`/`_mhRarePrevLead` and ResumePrevRouteOrRelease
-- (the hand-made "give the arrow back", which treasure never got back from — travel map §1b-4). A rare from a toast
-- is a DETOUR: the runner pauses what ran (a treasure hunt, an achievement, a ritual pin, a rare hunt) and that goes
-- on when the rare is done. Its suspect, 16 Oct (Rob's `stop (owner)` after a teleport, cause not measured), is gone
-- with it; the owner meter in TravelRoute.lua stays.
--------------------------------------------------------------------------------

local RARE_NEAR_YARDS = 40 -- "at the rare" (was NativeArrow.lua RARE_ARRIVAL)
local LOST_RARE_SECONDS = 10 -- parked on an empty spawn, out of combat: a detour rare is gone (was NativeArrow.lua)

local function RareLead(rare)
	-- clearDist 0: TomTom keeps the pin while you wait for, or fly over, an empty spawn; the runner moves on.
	return { mapID = rare[2], x = rare[3], y = rare[4], name = GetRareDisplayName(rare),
		hintKey = ns.RareArrivalHintKey and ns.RareArrivalHintKey(rare) or nil, near = RARE_NEAR_YARDS, clearDist = 0 }
end

--- The runner's onStop: forget the single-rare token (the skip list stays, as before).
local function RareForget()
	ns._mhLastRoutedRareQuest = nil
end

--- 🔴 NEVER MOVE ON IN THE MIDDLE OF A FIGHT. Rob, 16 Oct 2026, Generate Route: "ik was nog in gevecht toen hij me al
--- door verwees naar de volgende" — Banuran at 65%, the arrow already on Bad Zed (875 m). The phase-4 hunt skipped an
--- "empty spawn" on the FIRST second within 40 yd: before the pull, the vignette check missed it, nobody was in combat
--- yet, so it moved on (AFGELEID from the code; Rob's travelRouteLog of that moment not read yet). Now a rare route
--- holds its lead while you fight, for EMPTY_HOLD_SECONDS after a fight, and while your target is a living rare; and an
--- empty spawn only counts after standing there EMPTY_HOLD_SECONDS out of combat.
local EMPTY_HOLD_SECONDS = 8
local lastFightAt = -math.huge

local function InFight()
	return (UnitAffectingCombat and UnitAffectingCombat("player")) and true or false
end

--- Is the player's target a living rare? Fail open: an unreadable answer (secret, nil) does not hold.
local function TargetIsLiveRare()
	if not (UnitExists and UnitExists("target")) or (UnitIsDead and UnitIsDead("target")) then
		return false
	end
	local okC, c = pcall(UnitClassification, "target")
	if not okC or (issecretvalue and issecretvalue(c)) then
		return false
	end
	return c == "rare" or c == "rareelite"
end

--- true while the rare route must keep its lead: a fight now, a fight a moment ago, or a living rare targeted.
local function HoldLead()
	local now = GetTime and GetTime() or 0
	if InFight() then
		lastFightAt = now
		return true
	end
	return (now - lastFightAt) < EMPTY_HOLD_SECONDS or TargetIsLiveRare()
end

-- huntLead is declared above CurrentHuntRare (it moved up on 2 Nov 2026 so skip and auto-advance can read it).

--- A full hunt (Generate Route): the nearest open rare, skipped ones last. Standing on an empty spawn (EMPTY_HOLD_SECONDS,
--- out of combat) pushes it to the back ("fly over an empty spawn, move on" — TomTom's cleardistance did that for
--- TomTom users, MHRareTryAutoAdvance for the rest; now the same for both). Done when every routed rare is done this week.
local function HuntNextLead(ctx)
	ns._mhLastRoutedRareQuest = nil
	if not IsRareHuntActive() then
		huntLead = nil
		return nil
	end
	-- A skip by hand (/mh skip, the keybind) is the player's own choice and always moves on.
	local log = ns.Travel and ns.Travel.Log
	--- 🔴 A HUNT KEEPS ITS RARE UNTIL THAT RARE IS SETTLED — Rob, 2 Nov 2026, Coiled Isle (video + travelRouteLog).
	--- This used to keep the lead only while HoldLead() (a fight, a live rare targeted) and otherwise pick the nearest
	--- again on every ask — and the runner asks on every zone change and every QUEST_LOG_UPDATE / VIGNETTES_UPDATED.
	--- GEMETEN that night: Szarith (Underbelly, 4 steps) was dropped at the Vaults door at the one moment the player's
	--- map read nil ("player on map nil"), so every distance fell back to list order and Lockjaw, row 1, won; then
	--- Lockjaw → Siltmouth → Coin-Eye → Garsecg inside 75 s, nothing killed. Now the lead only moves when it is done
	--- this week, skipped by hand, a new hunt starts, or its spot stayed empty out of combat (the block below).
	if huntLead and not (ctx and (ctx.skip or ctx.start)) and not IsRareDoneThisWeek(huntLead) then
		local emptySpot = ctx and ctx.arrived and (ctx.parked or 0) >= EMPTY_HOLD_SECONDS and not HoldLead()
		if not emptySpot then
			if log and ctx and ctx.arrived and (ctx.parked or 0) < 1.5 then
				log("rare: hold %s (fight %s, live rare targeted %s)", GetRareDisplayName(huntLead), tostring(InFight()),
					tostring(TargetIsLiveRare()))
			end
			return RareLead(huntLead)
		end
	end
	if ctx and ctx.arrived and (ctx.parked or 0) >= EMPTY_HOLD_SECONDS and ns.MHRareTryAutoAdvance then
		if ns.MHRareTryAutoAdvance(true) and log and huntLead then
			log("rare: %s not up after %.0f s out of combat — next", GetRareDisplayName(huntLead), ctx.parked)
		end
	end
	local zone = CurrentHuntZone()
	local rare = zone and NearestOpenRareRespectingSkips(zone)
	huntLead = rare
	return rare and RareLead(rare) or nil
end

--- One rare (Find Nearest, a row, a toast): this rare until it is done this week. A detour also gives up when you
--- have stood on its spot for LOST_RARE_SECONDS, out of combat, with no rare vignette near — someone else killed it,
--- or it despawned (NativeArrow did this until phase 4, only without TomTom; Cisca, 24 Jul: a live vignette = stay).
local function SingleNextLead(rare, detour)
	local q = (rare[1] and rare[1] ~= 0) and rare[1] or nil
	return function(ctx)
		if IsRareDoneThisWeek(rare) then
			return nil
		end
		ns._mhLastRoutedRareQuest = q
		local paused = ns.Travel and ns.Travel.PausedCount and ns.Travel.PausedCount() or 0
		if detour and paused > 0 and ctx and ctx.arrived and (ctx.parked or 0) >= LOST_RARE_SECONDS
			and not HoldLead() then
			local wx, wy = GetPlayerWorldPos()
			if not (ns.IsRareVignetteNearWorld and ns.IsRareVignetteNearWorld(wx, wy, RARE_NEAR_YARDS)) then
				return nil
			end
		end
		return RareLead(rare)
	end
end

local function RouteRare(rare, clearOthers)
	if not rare or not (ns.Travel and ns.Travel.StartManaged) then
		return false
	end
	-- clearOthers=true is een nieuwe route → vervang de set; toast-klik
	-- (false) voegt de rare toe aan de lopende hunt.
	MarkRareRouted(rare, clearOthers)
	-- Gejaagde rare → skull (nu als 'ie al zichtbaar is, anders zodra z'n
	-- nameplate verschijnt). KnownRareNpc = veld 6 of geleerd npcID.
	local rnpc = KnownRareNpc(rare)
	if rnpc and ns.MH_FlagRareForSkull then
		ns.MH_FlagRareForSkull(rnpc)
	end
	if clearOthers then
		ns.MH_TomTomClearAll()
		SetHuntZoneKey(nil) -- one rare replaces the hunt: no hunt zone any more
	end
	-- A fresh rare route ends what ran; a toast click is a detour (what ran waits and goes on afterwards).
	local r = ns.Travel.StartManaged({
		owner = "rare",
		nextLead = SingleNextLead(rare, not clearOthers),
		onStop = RareForget,
		detour = not clearOthers,
		via = "rare route",
	})
	ns.UpdateRareArrivalWatch()
	return r ~= nil
end

local function NormalizeRareNameKey(name)
	local s = tostring(name or ""):lower()
	s = s:gsub("|c%x%x%x%x%x%x%x%x", "")
	s = s:gsub("|r", "")
	s = s:gsub("[^%w]", "")
	return s
end

local function RareNamesRoughMatch(a, b)
	local na, nb = NormalizeRareNameKey(a), NormalizeRareNameKey(b)
	if na == "" or nb == "" then
		return false
	end
	return na:find(nb, 1, true) or nb:find(na, 1, true)
end

local function VignetteXY(vx, vy)
	local x = tonumber(vx)
	local y = tonumber(vy)
	if not x or not y then
		return nil, nil
	end
	if x > 1 or y > 1 then
		x, y = x / 100, y / 100
	end
	return x, y
end

-- Read the world position (yards) of a live vignette. GetVignettePosition
-- returns a single CVector2D (normalized on uiMapID), not two numbers.
local function VignetteWorldPos(vignetteGUID, mapID)
	if not (C_VignetteInfo and C_VignetteInfo.GetVignettePosition) then
		return nil
	end
	local okPos, pos = pcall(C_VignetteInfo.GetVignettePosition, vignetteGUID, mapID)
	if not okPos or type(pos) ~= "table" then
		return nil
	end
	local x, y
	if type(pos.GetXY) == "function" then
		local okXY, px, py = pcall(pos.GetXY, pos)
		if okXY then
			x, y = px, py
		end
	end
	if x == nil and type(pos.x) == "number" then
		x, y = pos.x, pos.y
	end
	x, y = VignetteXY(x, y)
	if not x then
		return nil
	end
	return MapPosToWorld(mapID, x, y)
end

-- Is a killable rare vignette on the current map within `yards` of (wx, wy)?
--
-- The arrow's lost-rare timer uses this so it does NOT bail off a rare that is
-- simply still there. Cisca's test, 2026-07-24: flew to a ritual, detoured to a
-- rare, arrived while it was ALIVE, stood next to it a moment before engaging —
-- and the arrow gave up and returned to the ritual after 10s. Its vignette was
-- right there the whole time; we just were not checking. A present vignette means
-- "the rare is here, keep pointing at it".
--
-- Err on the side of NOT abandoning: VignetteKillClass nil (unknown) counts as
-- possibly-rare, so only a vignette we are SURE is a treasure/POI is ignored.
function ns.IsRareVignetteNearWorld(wx, wy, yards)
	if not (wx and wy and C_VignetteInfo and C_VignetteInfo.GetVignettes) then
		return false
	end
	local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not mapID then
		return false
	end
	local okList, vignettes = pcall(C_VignetteInfo.GetVignettes)
	if not okList or type(vignettes) ~= "table" then
		return false
	end
	local r = tonumber(yards) or 60
	local r2 = r * r
	for vi = 1, #vignettes do
		local guid = vignettes[vi]
		local okInfo, info = pcall(C_VignetteInfo.GetVignetteInfo, guid)
		if okInfo and info and VignetteKillClass(info) ~= false then
			local vx, vy = VignetteWorldPos(guid, mapID)
			if vx and vy then
				local dx, dy = vx - wx, vy - wy
				if (dx * dx + dy * dy) <= r2 then
					return true
				end
			end
		end
	end
	return false
end

-- Live "is this rare here right now" detection. C_VignetteInfo.GetVignettes()
-- (no args) returns the vignette GUIDs the client currently sees around the
-- player — the same source RareScanner uses. We only trust it while the player
-- is actually in the requested zone, then match each vignette to a rare by
-- name and/or world-coordinate proximity.
local function CollectVignettePointsForZone(zoneKey)
	local points = {}
	if not zoneKey or not (C_VignetteInfo and C_VignetteInfo.GetVignettes) then
		return points
	end

	local playerMap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not playerMap then
		return points
	end

	local mapList = ZONE_MAP_IDS[zoneKey]
	local inZone = false
	if mapList then
		for i = 1, #mapList do
			if mapList[i] == playerMap then
				inZone = true
				break
			end
		end
	end
	if not inZone then
		return points
	end

	local okList, vignettes = pcall(C_VignetteInfo.GetVignettes)
	if not okList or type(vignettes) ~= "table" then
		return points
	end

	for vi = 1, #vignettes do
		local vignetteGUID = vignettes[vi]
		local vname, kill, npcID
		if C_VignetteInfo.GetVignetteInfo then
			local okInfo, info = pcall(C_VignetteInfo.GetVignetteInfo, vignetteGUID)
			if okInfo and info then
				vname = info.name or info.vignetteName
				kill = VignetteKillClass(info)
				npcID = NpcIdFromObjectGUID(info.objectGUID)
			end
		end
		-- kill == false → zeker treasure/event/POI: helemaal overslaan.
		if kill ~= false then
			local wx, wy = VignetteWorldPos(vignetteGUID, playerMap)
			if wx or (vname and vname ~= "") then
				points[#points + 1] = { wx = wx, wy = wy, name = vname or "", kill = kill, npcID = npcID }
			end
		end
	end
	return points
end

local function RefreshVignetteUpCache(zone)
	if not zone or not zone.key then
		return
	end
	local now = (GetTime and GetTime()) or 0
	if vignetteCacheZoneKey == zone.key and (now - vignetteCacheAt) < VIGNETTE_CACHE_SEC then
		return
	end
	vignetteCacheZoneKey = zone.key
	vignetteCacheAt = now
	wipe(vignetteUpLookup)

	local points = CollectVignettePointsForZone(zone.key)
	for _, rare in ipairs(zone.rares) do
		local rname = GetRareDisplayName(rare)
		local rwx, rwy = GetRareWorldPos(rare)
		local rnpc = KnownRareNpc(rare) -- statisch veld 6 of geleerd ID
		local up = false
		for pi = 1, #points do
			local p = points[pi]
			-- 1) Hardste bewijs: npcID-match (statisch of geleerd).
			if rnpc and p.npcID and p.npcID == rnpc then
				up = true
				break
			end
			-- 2) Naam-match (kill-atlas of atlas onbekend) — en leer het npcID.
			if p.name ~= "" and RareNamesRoughMatch(p.name, rname) then
				if p.npcID then
					LearnRareNpc(rare[1], p.npcID)
				end
				up = true
				break
			end
			-- 3) Afstand: alléén voor bevestigde kill-vignettes (anti-false-positive;
			-- naamloze treasures/events matchen hier niet meer). Blijft nodig als
			-- vangnet voor gelokaliseerde vignette-namen.
			if p.kill == true and rwx and rwy and p.wx and p.wy then
				local dx = p.wx - rwx
				local dy = p.wy - rwy
				if math.sqrt(dx * dx + dy * dy) <= VIGNETTE_MATCH_YARDS then
					up = true
					break
				end
			end
		end
		vignetteUpLookup[zone.key .. ":" .. RareKey(rare)] = up
	end
end

local function IsRareVignetteUp(rare, zoneKey)
	if not rare or not zoneKey then
		return false
	end
	return vignetteUpLookup[zoneKey .. ":" .. RareKey(rare)] == true
end

-- Auto-advance for the native rare hunt (no-TomTom mode). When you've reached the
-- current lead rare but it isn't up (no vignette) and you're not in combat, push it
-- to the back so the arrow flows to the next open rare — the "fly over an empty
-- spawn, move on" behaviour TomTom gave us via cleardistance, without making users
-- type /mh skip. A skipped rare returns automatically once its vignette appears
-- (it spawned) or once everything else is done. `reached` is NativeArrow's
-- frequently-sampled "within arrival range of the lead" latch (catches fast
-- fly-overs between ticks). Returns true when it skipped one.
function ns.MHRareTryAutoAdvance(reached)
	if ns._mhRouteOwner ~= "rare" or ns._mhLastRoutedRareQuest then
		return false
	end
	local zone = CurrentHuntZone()
	if not zone or not zone.rares then
		return false
	end
	RefreshVignetteUpCache(zone)
	-- A previously-skipped rare that is now up (it spawned) becomes eligible again.
	for _, rare in ipairs(zone.rares) do
		local k = RareKey(rare)
		if skippedRares[k] and IsRareVignetteUp(rare, zone.key) then
			skippedRares[k] = nil
		end
	end
	if not reached then
		return false
	end
	local lead = CurrentHuntRare(zone)
	if not lead then
		return false
	end
	if IsRareVignetteUp(lead, zone.key) then
		return false -- it's here — don't skip, you'll kill it
	end
	if UnitAffectingCombat and UnitAffectingCombat("player") then
		return false -- in combat (likely on it) — don't skip
	end
	-- Skip it, but only if there's actually somewhere else to go (don't strand you
	-- on the last open rare — you'll want to wait it out then).
	local leadKey = RareKey(lead)
	skippedRares[leadKey] = true
	local nextRare = NearestOpenRareRespectingSkips(zone)
	if not nextRare or RareKey(nextRare) == leadKey then
		skippedRares[leadKey] = nil
		return false
	end
	return true
end

--- The new look (4.0) is on, rather than Classic.
local function RaresLookOn()
	return ns.MHLookOn ~= nil and ns.LOOK_PALETTE ~= nil and ns.MHLookOn() and true or false
end

--- Rob, 15 Sep 2026: a rare killed this week was green, right next to the green "UP" of a rare that
--- is alive now, so the two read the same. Done is grey in Classic now (its only change), and in the
--- new look it is muted with a "done" tag; up is the palette's good green with a gold name, and an
--- open rare is plain body text. Every state keeps a word, not only a colour.
--- 16 Sep 2026: an elite rare says so in its row, so nobody flies to one that needs a group
--- (Rob, at Hardin Steellock). The word is the client's own ELITE string, so it reads in the
--- game's language without a translation of ours; a done rare drops it, it no longer matters.
local function EliteTag(rare)
	if not rare.elite then
		return ""
	end
	-- AFGELEID, not measured: that the client's ELITE global is the localized word. Guarded so
	-- anything else (nil, a non-string) falls back to the English word instead of erroring.
	local word = type(_G.ELITE) == "string" and _G.ELITE ~= "" and _G.ELITE or "Elite"
	return "  |cffe0a060" .. word .. "|r"
end

local function FormatRareRowLabel(rare, zoneKey)
	local name = GetRareDisplayName(rare)
	if RaresLookOn() then
		if IsRareDoneThisWeek(rare) then
			return "|cff8f86ad" .. ns:L("RARES_TAG_DONE") .. "|r |cffb8aedb" .. name .. "|r"
		end
		if IsRareVignetteUp(rare, zoneKey) then
			return "|cff73f280" .. ns:L("RARES_TAG_UP") .. "|r |cfff4de9a" .. name .. "|r" .. EliteTag(rare)
		end
		return "|cffb8aedb" .. ns:L("RARES_TAG_DOWN") .. "|r |cfff1eefa" .. name .. "|r" .. EliteTag(rare)
	end
	if IsRareDoneThisWeek(rare) then
		return "|cff8a8f98" .. name .. "|r"
	end
	if IsRareVignetteUp(rare, zoneKey) then
		return "|cff33ff33" .. ns:L("RARES_TAG_UP") .. "|r |cffffe9b3" .. name .. "|r" .. EliteTag(rare)
	end
	return "|cff999999" .. ns:L("RARES_TAG_DOWN") .. "|r |cffffe9b3" .. name .. "|r" .. EliteTag(rare)
end

-- Model-voorbeeld bij hover (Robs idee, 12 jun): klein zwevend paneel met
-- de rare in vol ornaat, links van de rij. Toont alleen bij een bekend of
-- geleerd npcID — geen gok, geen leeg kader. Async-nalaad-tik zoals het
-- boss-venster.
local rarePreview
local rarePreviewGen = 0

local function EnsureRarePreview()
	if rarePreview then
		return rarePreview
	end
	local f = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	f:SetSize(170, 200)
	f:SetFrameStrata("TOOLTIP")
	if f.SetBackdrop then
		f:SetBackdrop({
			bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
			edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
			tile = true,
			tileSize = 32,
			edgeSize = 20,
			insets = { left = 6, right = 6, top = 6, bottom = 6 },
		})
		f:SetBackdropColor(0.05, 0.05, 0.09, 0.95)
	end
	local model = CreateFrame("PlayerModel", nil, f)
	model:SetPoint("TOPLEFT", f, "TOPLEFT", 9, -9)
	model:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -9, 9)
	model:EnableMouse(false)
	f._model = model
	f:Hide()
	rarePreview = f
	return f
end

local function ShowRarePreview(row, npcID)
	if not npcID then
		if rarePreview then
			rarePreview:Hide()
		end
		return
	end
	local f = EnsureRarePreview()
	f:ClearAllPoints()
	f:SetPoint("RIGHT", row, "LEFT", -10, 0)
	rarePreviewGen = rarePreviewGen + 1
	local gen = rarePreviewGen
	local function apply()
		f._model:ClearModel()
		f._model:SetCreature(npcID)
		if f._model.SetPortraitZoom then
			f._model:SetPortraitZoom(0)
		end
		if f._model.SetPosition then
			f._model:SetPosition(0, 0, 0)
		end
		if f._model.SetFacing then
			f._model:SetFacing(0.45)
		end
	end
	local ok = pcall(apply)
	if not ok then
		f:Hide()
		return
	end
	f:Show()
	if C_Timer and C_Timer.After then
		C_Timer.After(0.2, function()
			if gen == rarePreviewGen and f:IsShown() then
				pcall(apply)
			end
		end)
	end
end

local function HideRarePreview()
	if rarePreview then
		rarePreview:Hide()
	end
end

local function AttachRareRowTooltip(btn)
	if btn._mhRareTooltipHooked then
		return
	end
	btn._mhRareTooltipHooked = true
	btn:SetScript("OnEnter", function(self)
		local r = self._mhRare
		if not r then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
		GameTooltip:ClearLines()
		GameTooltip:AddLine(GetRareDisplayName(r), 1, 0.9, 0.55)
		if IsRareDoneThisWeek(r) then
			-- Grey-blue, not green: green is "up now" (Rob, 15 Sep 2026: the two read the same).
			GameTooltip:AddLine(ns:L("RARES_TIP_DONE"), 0.62, 0.66, 0.74)
		elseif IsRareVignetteUp(r, self._mhZoneKey) then
			GameTooltip:AddLine(ns:L("RARES_TIP_UP"), 0.25, 1, 0.35)
		else
			GameTooltip:AddLine(ns:L("RARES_TIP_DOWN"), 0.7, 0.7, 0.7)
		end
		-- Step 3 of the 15 Sep spar: the rare's quirk (a chest to open, one that roams ...) here too,
		-- not only in chat once you arrive. The same key the arrival watch and the popup use.
		local hint = ns.RareHintText and ns.RareHintText(r)
		if hint then
			GameTooltip:AddLine(hint, 0.55, 0.78, 1, true)
		end
		GameTooltip:AddLine(ns:L("RARES_TIP_VIGNETTE_NOTE"), 0.65, 0.68, 0.72, true)
		GameTooltip:Show()
		ShowRarePreview(self, KnownRareNpc(r))
	end)
	btn:SetScript("OnLeave", function()
		HideRarePreview()
		GameTooltip:Hide()
	end)
end

function ns.GenerateRaresRoute(zoneKey)
	if not ns.AddSmartTomTomWay then
		print("|cffff5555Midnight Helper:|r " .. ns:L("RARES_NEAREST_NO_TRAVEL"))
		return false
	end
	local key = zoneKey or GetSelectedZoneKey()
	local zone = key and ZONE_BY_KEY[key]
	if not zone then
		print("|cffff5555Midnight Helper:|r " .. ns:L("RARES_EMPTY_ZONE"))
		return false
	end

	ns.MH_TomTomClearAll()

	local routeRares, nearestFirst = BuildGreedyRareRoute(zone)
	if #routeRares == 0 then
		print("|cffffff78Midnight Helper:|r " .. ns:L("RARES_NEAREST_NONE"))
		return false
	end

	local added = 0
	for _, rare in ipairs(routeRares) do
		-- Every rare as a map pin only (no arrow, no travel help): the route runner points at the nearest (phase 4).
		if ns.AddSmartTomTomWay(rare[2], rare[3], rare[4], GetRareDisplayName(rare), true, true) then
			added = added + 1
			-- Hele route = hunt: eerste pin vervangt de oude set, rest vult aan
			-- (alerts voor deze rares krijgen de "je bent er bijna"-variant).
			MarkRareRouted(rare, added == 1)
		end
	end

	if added > 0 then
		wipe(skippedRares) -- fresh hunt: forget previous skips
		SetHuntZoneKey(key) -- the hunt stays in the chosen zone, wherever you stand (Rob, 25 Oct 2026)
		ns._mhLastRoutedRareQuest = nil -- a full route: done when the whole hunt is done
		-- The runner points at the nearest open rare (= the first pin, Find Nearest's choice) and moves on; a rare from a
		-- toast during the hunt is a detour and the hunt goes on after it.
		if ns.Travel and ns.Travel.StartManaged then
			ns.Travel.StartManaged({ owner = "rare", nextLead = HuntNextLead, onStop = RareForget, via = "rare route" })
		end
		ns.UpdateRareArrivalWatch()
	end

	local orderHint = nearestFirst and ns:L("RARES_ROUTE_ORDER_NEAR") or ns:L("RARES_ROUTE_ORDER_LIST")
	print(
		string.format(
			"|cffffff78Midnight Helper:|r " .. ns:L("RARES_ROUTE_DONE_FMT"),
			added,
			#routeRares,
			orderHint
		)
	)
	return added > 0
end

--- Every rare, flattened, for the global search box. Names are the English display
--- names from the data table — the same ones the panel shows — so a hit reads exactly
--- like the row it takes you to.
--- @return list of { name, zoneKey, zoneLabel, questId }
--- Which of our rares stands at this point, if any?
---
--- The arrow labels a route stop with its name, but a hand-typed coordinate has no
--- name to show and Rob got "31.7, 56.8" floating over the world where TomTom and
--- WaypointUI would have said something. Most coordinates typed here are a rare we
--- already know about, so this looks it up rather than making the player repeat it.
---
--- Tolerance is in map percent. 1.5 is about the width of the arrow's own arrival
--- check, so it matches the spot without claiming a neighbour two ridges away.
--- @return string|nil name
function ns.GetRareNameNear(mapID, x, y, tolPct)
	if not (mapID and x and y) then
		return nil
	end
	tolPct = tolPct or 1.5
	local best, bestDist
	for _, zone in ipairs(ZONES) do
		for _, rare in ipairs(zone.rares) do
			if rare[2] == mapID then
				local dx = (rare[3] or 0) - x
				local dy = (rare[4] or 0) - y
				local dist = math.sqrt(dx * dx + dy * dy)
				if dist <= tolPct and (not bestDist or dist < bestDist) then
					best, bestDist = GetRareDisplayName(rare), dist
				end
			end
		end
	end
	return best
end

function ns.GetRareSearchIndex()
	local out = {}
	for _, zone in ipairs(ZONES) do
		for _, rare in ipairs(zone.rares) do
			out[#out + 1] = {
				name = GetRareDisplayName(rare),
				zoneKey = zone.key,
				zoneLabel = zone.label,
				questId = rare[1],
			}
		end
	end
	return out
end

--- Search-result action for one rare: show its zone in the Rares tab and route to it,
--- which is exactly what clicking its row does. Anything less would leave the player
--- on a list of forty names, hunting for the one they just typed.
function ns.GoToRare(zoneKey, questId)
	local zone = zoneKey and ZONE_BY_KEY[zoneKey]
	if not zone then
		return false
	end
	SetSelectedZoneKey(zoneKey)
	if ns.ShowMainUI then
		ns:ShowMainUI()
	end
	if ns.SelectTab then
		ns.SelectTab("rares")
	end
	if ns.RefreshRaresPanel then
		ns.RefreshRaresPanel()
	end
	for _, rare in ipairs(zone.rares) do
		if rare[1] == questId then
			return RouteRare(rare, true) and true or false
		end
	end
	return false
end

function ns.RouteToNearestRare(zoneKey)
	if not ns.AddSmartTomTomWay then
		print("|cffff5555Midnight Helper:|r " .. ns:L("RARES_NEAREST_NO_TRAVEL"))
		return false
	end
	local key = zoneKey or GetSelectedZoneKey()
	local zone = key and ZONE_BY_KEY[key]
	if not zone then
		print("|cffff5555Midnight Helper:|r " .. ns:L("RARES_EMPTY_ZONE"))
		return false
	end
	local rare = FindNearestIncompleteRare(zone)
	if not rare then
		print("|cffffff78Midnight Helper:|r " .. ns:L("RARES_NEAREST_NONE"))
		return false
	end
	if RouteRare(rare, true) then
		print(string.format(ns:L("RARES_NEAREST_ROUTE"), GetRareDisplayName(rare)))
		--- ⚠️ THE ANSWER TO A BUTTON ROB ASKED FOR AND DOES NOT NEED.
		---
		--- 25 aug 2026 he wanted a second route that walks past EVERY rare, not only
		--- the open ones, because he was farming Coffer Key Shards. The cap is 600 a
		--- week and a rare pays 50, so twelve rares fill it — and this route already
		--- walks him past exactly the rares that still pay.
		---
		--- What he was missing was not a route. It was knowing when to stop. So the
		--- route says how much of the week is left, in rares, and stays quiet when it
		--- cannot say something true.
		if ns.GetCofferShardRareLine then
			local line = ns.GetCofferShardRareLine()
			if line then
				print("|cffffff78Midnight Helper:|r " .. line)
			end
		end
		return true
	end
	return false
end

local function EnsureRowButton(index)
	local btn = rowBtns[index]
	if btn then
		return btn
	end
	btn = CreateFrame("Button", nil, listHost, "UIPanelButtonTemplate")
	btn:SetHeight(ROW_H)
	local fs = btn.GetFontString and btn:GetFontString()
	if fs and fs.SetFontObject then
		fs:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	end
	-- New look only: the distance to the rare, right-aligned in the row (step 3 of the 15 Sep spar).
	local dist = btn:CreateFontString(nil, "OVERLAY")
	dist:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	dist:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
	dist:SetJustifyH("RIGHT")
	dist:Hide()
	btn._mhDist = dist
	btn:SetScript("OnClick", function(self)
		if self._mhRare then
			RouteRare(self._mhRare, true)
		end
	end)
	AttachRareRowTooltip(btn)
	rowBtns[index] = btn
	return btn
end

--- Anchor for the next rail button. Set while building, kept so buttons can still be
--- added afterwards.
local lastZoneBtn

--- Create the rail button for a zone that did not have one yet.
---
--- ⚠️ This exists because ORDERING WAS THE WRONG THING TO FIGHT. The Coiled Isle is
--- registered after this file loads (the season gate lives further down the .toc), and
--- the rail used to be built once from a snapshot of ZONES. First attempt registered
--- at PLAYER_LOGIN, second at ADDON_LOADED, and Rob still got a panel that listed the
--- isle's rares — those refresh — above a rail with no button for it, so once he
--- clicked another zone there was no way back. Rather than guess at a third moment
--- that is early enough, the rail now fills its own gaps on every refresh.
local function EnsureZoneButton(z)
	if zoneBtns[z.key] or not zoneRail then
		return
	end
	local zb = CreateFrame("Button", nil, zoneRail, "UIPanelButtonTemplate")
	zb:SetSize(ZONE_RAIL_W - 4, ZONE_BTN_H)
	zb:SetText(z.shortLabel or z.label)
	if lastZoneBtn then
		zb:SetPoint("TOPLEFT", lastZoneBtn, "BOTTOMLEFT", 0, -ZONE_BTN_GAP)
	else
		zb:SetPoint("TOPLEFT", zoneRail, "TOPLEFT", 0, 0)
	end
	zb:SetScript("OnClick", function()
		SetSelectedZoneKey(z.key)
		ns.RefreshRaresPanel()
	end)
	zoneBtns[z.key] = zb
	lastZoneBtn = zb
end

local function RefreshZoneRail(zoneKey)
	for _, z in ipairs(ZONES) do
		EnsureZoneButton(z)
		local zb = zoneBtns[z.key]
		if zb then
			local active = z.key == zoneKey
			-- The new look marks the active zone with its fill and accent bar, as the sidebar does,
			-- instead of the "> " prefix and a disabled (greyed) button.
			local lookOn = RaresLookOn()
			local prefix = (active and not lookOn) and "|cffffcc00> |r" or ""
			zb:SetText(prefix .. (z.shortLabel or z.label))
			if active and not lookOn then
				zb:Disable()
			else
				zb:Enable()
			end
		end
	end
end

local function LayoutRareRows(zone, innerW)
	-- Content-tekstschaal: rij-hoogte + Y-stap schalen mee zodat grotere tekst
	-- de twee kolommen niet laat overlappen. Bij schaal 1.0 identiek aan voorheen.
	local s = (ns.GetContentFontScale and ns.GetContentFontScale()) or 1
	local rowH = ROW_H * s
	local rowStep = rowH + ROW_GAP
	local total = zone and #zone.rares or 0
	local colW = math.max(120, math.floor((innerW - LIST_COL_GAP) / 2))
	local rowsPerCol = math.ceil(math.max(total, 1) / 2)
	local maxY = 0

	for i = 1, total do
		local btn = EnsureRowButton(i)
		local rare = zone.rares[i]
		btn._mhRare = rare
		btn._mhZoneKey = zone.key
		btn:SetText(FormatRareRowLabel(rare, zone.key))
		btn:SetWidth(colW)
		btn:SetHeight(rowH)
		btn:ClearAllPoints()

		local col = (i <= rowsPerCol) and 0 or 1
		local rowInCol = (col == 0) and i or (i - rowsPerCol)
		local xOff = col * (colW + LIST_COL_GAP)
		local y = (rowInCol - 1) * rowStep
		btn:SetPoint("TOPLEFT", listHost, "TOPLEFT", xOff, -y)
		btn:Show()
		maxY = math.max(maxY, y + rowH)
	end

	for i = total + 1, #rowBtns do
		if rowBtns[i] then
			rowBtns[i]:Hide()
		end
	end

	listHost:SetSize(innerW, math.max(1, maxY + ROW_GAP))
end

--- Yards from the player to a rare, only when both sit on the world grid; nil otherwise. The sort
--- helper RareDistanceFromRef falls back to map fractions, which are not yards and must never be
--- printed as such.
local function RareYardsNow(rare)
	local rx, ry = GetRareWorldPos(rare)
	local px, py = GetPlayerWorldPos()
	if not (rx and ry and px and py) then
		return nil
	end
	local dx, dy = rx - px, ry - py
	return math.sqrt(dx * dx + dy * dy)
end

--- The distance column of the rows (new look only; a rare done this week shows none). Called on
--- every refresh and once a second while the page is open.
local function UpdateRowDistances()
	local on = RaresLookOn()
	local c = ns.LOOK_PALETTE and ns.LOOK_PALETTE.muted
	for _, btn in ipairs(rowBtns) do
		local d = btn._mhDist
		if d then
			local rare = btn:IsShown() and btn._mhRare
			local yards = on and c and rare and not IsRareDoneThisWeek(rare) and RareYardsNow(rare)
			if yards then
				d:SetText(ns:L("RARES_DIST_FMT"):format(math.floor(yards + 0.5)))
				d:SetTextColor(c[1], c[2], c[3])
				d:Show()
			else
				d:Hide()
			end
		end
	end
end

--- The row's label sits left-aligned with room for the distance in the new look; Classic gets the
--- template's own anchors back, saved the first time the row is changed.
local function PlaceRowLabel(btn, lookOn)
	local fs = btn.GetFontString and btn:GetFontString()
	if not fs then
		return
	end
	if not btn._mhFsPoints then
		local pts = {}
		for i = 1, fs:GetNumPoints() do
			pts[i] = { fs:GetPoint(i) }
		end
		btn._mhFsPoints = pts
		btn._mhFsJustify = fs:GetJustifyH()
	end
	fs:ClearAllPoints()
	if lookOn then
		fs:SetPoint("LEFT", btn, "LEFT", 8, 0)
		fs:SetPoint("RIGHT", btn, "RIGHT", -60, 0)
		fs:SetJustifyH("LEFT")
	else
		for _, p in ipairs(btn._mhFsPoints) do
			fs:SetPoint(unpack(p))
		end
		fs:SetJustifyH(btn._mhFsJustify or "CENTER")
	end
end

--- Puts the rows, the zone rail, the two footer buttons and the title in the look that is on now
--- (step 2 of the 15 Sep spar on a modern Rares page; step 1 was the popup). Cheap, so every refresh
--- calls it; a switch in Settings or the header button reaches here through MHApplyLookChrome.
--- Classic gets the Blizzard buttons back exactly as they were.
local function ApplyRaresLook(zoneKey)
	local skin, unskin = ns.MHLookSkinButton, ns.MHLookUnskinButton
	if not (skin and unskin) then
		return
	end
	local on = RaresLookOn()
	for _, btn in ipairs(rowBtns) do
		if on then
			skin(btn, false, "row")
		else
			unskin(btn)
		end
		PlaceRowLabel(btn, on)
	end
	UpdateRowDistances()
	for key, zb in pairs(zoneBtns) do
		if on then
			skin(zb, key == zoneKey, "tab")
		else
			unskin(zb)
		end
	end
	for _, b in ipairs({ nearestBtn or false, routeBtn or false }) do
		if b then
			if on then
				skin(b, false, "chip")
			else
				unskin(b)
			end
		end
	end
	local p = ns.LOOK_PALETTE
	if titleFs then
		local c = on and p.header or { 1, 1, 1 }
		titleFs:SetTextColor(c[1], c[2], c[3])
	end
	if subtitleFs then
		local c = on and p.muted or { 0.75, 0.78, 0.82 }
		subtitleFs:SetTextColor(c[1], c[2], c[3])
	end
end

function ns.RefreshRaresPanel()
	if not frame or not frame:IsVisible() then
		return
	end

	local zoneKey = GetSelectedZoneKey()
	local zone = ZONE_BY_KEY[zoneKey]
	if not zone then
		if titleFs then
			titleFs:SetText(ns:L("RARES_TITLE"))
		end
		if subtitleFs then
			subtitleFs:SetText(ns:L("RARES_EMPTY_ZONE"))
		end
		return
	end

	if titleFs then
		titleFs:SetText(zone.label)
	end

	RefreshVignetteUpCache(zone)

	local doneCount, upCount = 0, 0
	for i = 1, #zone.rares do
		local rare = zone.rares[i]
		if IsRareDoneThisWeek(rare) then
			doneCount = doneCount + 1
		elseif IsRareVignetteUp(rare, zone.key) then
			upCount = upCount + 1
		end
	end
	if subtitleFs then
		subtitleFs:SetText(ns:L("RARES_SUBTITLE_FMT"):format(doneCount, #zone.rares, upCount))
	end

	RefreshZoneRail(zoneKey)

	local innerW = listHost:GetWidth() or 0
	if innerW < 120 and frame then
		innerW = math.max(260, (frame:GetWidth() or 500) - ZONE_RAIL_W - 40)
	end
	innerW = math.max(260, innerW)
	LayoutRareRows(zone, innerW)
	ApplyRaresLook(zoneKey)
end

function ns.BuildRaresPanel(panel)
	if not panel or panel._mhRaresBuilt then
		return
	end
	panel._mhRaresBuilt = true

	if panel._body then
		panel._body:Hide()
	end
	if panel._header then
		panel._header:Hide()
	end

	frame = CreateFrame("Frame", "MidnightHelperRaresFrame", panel)
	frame:SetAllPoints(panel)

	titleFs = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	titleFs:SetFontObject(ns.MHScalableFont("GameFontHighlightLarge"))
	titleFs:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -12)
	titleFs:SetText(ns:L("RARES_TITLE"))

	subtitleFs = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	subtitleFs:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	subtitleFs:SetPoint("TOPLEFT", titleFs, "BOTTOMLEFT", 0, -4)
	subtitleFs:SetPoint("RIGHT", frame, "RIGHT", -16, 0)
	subtitleFs:SetJustifyH("LEFT")
	subtitleFs:SetWordWrap(true)
	subtitleFs:SetTextColor(0.75, 0.78, 0.82)

	zoneRail = CreateFrame("Frame", nil, frame)
	zoneRail:SetWidth(ZONE_RAIL_W)
	zoneRail:SetPoint("TOPLEFT", subtitleFs, "BOTTOMLEFT", 0, -14)
	zoneRail:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 12, FOOTER_BOTTOM_INSET + FOOTER_BTN_H + FOOTER_GAP_ABOVE)

	nearestBtn = CreateFrame("Button", "MidnightHelperRaresNearestBtn", frame, "UIPanelButtonTemplate")
	nearestBtn:SetHeight(FOOTER_BTN_H)
	nearestBtn:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 14, FOOTER_BOTTOM_INSET)
	nearestBtn:SetPoint("RIGHT", frame, "CENTER", -6, 0)
	nearestBtn:SetText(ns:L("RARES_BTN_NEAREST"))
	nearestBtn:SetFrameLevel((frame:GetFrameLevel() or 0) + 20)
	nearestBtn:SetScript("OnClick", function()
		ns.RouteToNearestRare(GetSelectedZoneKey())
	end)

	routeBtn = CreateFrame("Button", "MidnightHelperRaresRouteBtn", frame, "UIPanelButtonTemplate")
	routeBtn:SetHeight(FOOTER_BTN_H)
	routeBtn:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -14, FOOTER_BOTTOM_INSET)
	routeBtn:SetPoint("LEFT", frame, "CENTER", 6, 0)
	routeBtn:SetText(ns:L("RARES_BTN_ROUTE"))
	routeBtn:SetFrameLevel((frame:GetFrameLevel() or 0) + 20)
	routeBtn:SetScript("OnClick", function()
		ns.GenerateRaresRoute(GetSelectedZoneKey())
	end)

	-- The rail frame above is freshly created, so any buttons remembered from an
	-- earlier build belong to a frame that no longer holds them.
	wipe(zoneBtns)
	lastZoneBtn = nil
	for _, z in ipairs(ZONES) do
		EnsureZoneButton(z)
	end

	listHost = CreateFrame("Frame", nil, frame)
	listHost:SetPoint("TOPLEFT", zoneRail, "TOPRIGHT", 14, 0)
	listHost:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -12, FOOTER_BOTTOM_INSET + FOOTER_BTN_H + FOOTER_GAP_ABOVE)

	frame:SetScript("OnShow", function()
		local here = GetCurrentZoneKey()
		if here then
			SetSelectedZoneKey(here)
		end
		ns.RefreshRaresPanel()
	end)

	frame:SetScript("OnSizeChanged", function()
		if frame:IsVisible() then
			ns.RefreshRaresPanel()
		end
	end)

	-- The distances follow you while the page is open (OnUpdate only runs while it is shown).
	local distAcc = 0
	frame:SetScript("OnUpdate", function(_, elapsed)
		distAcc = distAcc + (elapsed or 0)
		if distAcc >= 1 then
			distAcc = 0
			UpdateRowDistances()
		end
	end)

	panel:SetScript("OnShow", function()
		local here = GetCurrentZoneKey()
		if here then
			SetSelectedZoneKey(here)
		end
		ns.RefreshRaresPanel()
	end)

	ns.RaresFrame = frame
end

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		if nearestBtn then
			nearestBtn:SetText(ns:L("RARES_BTN_NEAREST"))
		end
		if routeBtn then
			routeBtn:SetText(ns:L("RARES_BTN_ROUTE"))
		end
	end
end

function ns.MH_RefreshRaresDelvesBlock(delvesFrame)
	if delvesFrame and delvesFrame._mhRaresHost then
		delvesFrame._mhRaresHost:Hide()
	end
	return 0, nil
end

--------------------------------------------------------------------------------
-- Live "rare nearby" alert: sound + on-screen toast that works with the main
-- window closed. Uses the same source as RareScanner (C_VignetteInfo.GetVignettes)
-- but only for the rares we track, deduped per spawn (objectGUID) so a persistent
-- vignette only pings once.
--------------------------------------------------------------------------------
local rareAlertSeen = {} -- dedupe key -> GetTime() when last alerted
local RARE_ALERT_TTL = 900 -- don't re-alert the same spawn within 15 min
local rareAlertScanAt = 0
local RARE_ALERT_SCAN_THROTTLE = 1.0
local RARE_ALERT_ICON = "Interface\\Icons\\INV_Misc_Head_Dragon_01"
local RARE_ALERT_DISPLAY_SEC = 14
-- Only alert for rares the player is actually close to. C_VignetteInfo can
-- surface vignettes from across the zone, so without this gate you get pinged
-- for a rare on the far side of the map. ~500 yds ≈ "in the neighbourhood".
local RARE_ALERT_MAX_YARDS = 500

local function GetRareAlertSettings()
	local ui = ns.db and ns.db.ui
	if type(ui) ~= "table" then
		return { enabled = true, sound = true }
	end
	if type(ui.rareAlert) ~= "table" then
		ui.rareAlert = { enabled = true, sound = true }
	end
	local s = ui.rareAlert
	if s.enabled == nil then
		s.enabled = true
	end
	if s.sound == nil then
		s.sound = true
	end
	return s
end
ns.GetRareAlertSettings = GetRareAlertSettings

function ns.SetRareAlertEnabled(enabled)
	GetRareAlertSettings().enabled = enabled and true or false
end

function ns.SetRareAlertOnlyWhileRouting(v)
	GetRareAlertSettings().onlyWhileRouting = v and true or false
end

-- vkill: true = kill-atlas, nil = atlas onbekend, false = zeker geen rare
-- (false wordt door de aanroepers al weggefilterd). Afstandsmatch alleen bij
-- vkill == true — zie RefreshVignetteUpCache voor de redenatie.
local function MatchRareInZone(zone, vname, vwx, vwy, vnpc, vkill)
	if not zone or not zone.rares then
		return nil
	end
	for _, rare in ipairs(zone.rares) do
		if vnpc and KnownRareNpc(rare) == vnpc then
			return rare
		end
		if vname and vname ~= "" and RareNamesRoughMatch(vname, GetRareDisplayName(rare)) then
			if vnpc then
				LearnRareNpc(rare[1], vnpc) -- naam-match → npcID leren
			end
			return rare
		end
		if vkill == true and vwx and vwy then
			local rwx, rwy = GetRareWorldPos(rare)
			if rwx and rwy then
				local dx = vwx - rwx
				local dy = vwy - rwy
				if math.sqrt(dx * dx + dy * dy) <= VIGNETTE_MATCH_YARDS then
					return rare
				end
			end
		end
	end
	return nil
end

-- npcId (optioneel): toont het 3D-model van de rare in de toast i.p.v. het
-- drakenkop-icoon. Komt live uit de vignette-objectGUID, of uit rare[6].
-- onRoute: dit is het actieve route-doel → aankomst-tekst, geen klik-aanbod.
local function FireRareAlert(rare, npcId, onRoute)
	local s = GetRareAlertSettings()
	-- Onthoud het laatste echte npcID zodat /mh raretest het model kan
	-- hertonen — finetune-loop zonder op een nieuwe spawn te wachten.
	if npcId then
		s.lastNpcId = npcId
	end
	local name = GetRareDisplayName(rare)

	--- 🔴 THE INSTRUCTION BELONGS ON THE THING YOU ARE LOOKING AT. Rob, 9 Sep 2026, standing
	--- at Farthik with this toast on his screen: *"voor deze moeten we een kist open maken,
	--- kunnen we dat vermelden?"*
	---
	--- 📌 WE ALREADY KNEW. Farthik carries `spawnKey = "RARE_SPAWN_FROM_CHEST"`, written on
	--- 19 Aug for exactly this case, and `RareArrivalHintKey` returns it. It just went to
	--- CHAT — and this toast, twice the size of every other one, sat in front of him saying
	--- the generic line while the useful sentence scrolled past behind it.
	---
	--- ⚠️ CHAT STAYS. That line won an argument it still wins: the hint used to live on our
	--- arrow's LABEL, which is not drawn at all for anyone running TomTom — most of Rob's
	--- testers. Chat cannot be taken away by another addon. But CLAUDE.md sharpened it on
	--- 3 Sep: chat is a RECORD, not an answer in place. "Open the chest" is not a record of
	--- something you missed, it is the next thing to do, so it also belongs where you are
	--- already looking. Both, not either.
	local body = ns:L(onRoute and "RARE_ALERT_TOAST_ONROUTE_BODY" or "RARE_ALERT_TOAST_BODY")
	-- ⚠️ RareHintText only returns resolved strings: a missing one would otherwise print
	-- RARE_SPAWN_FROM_CHEST across a double-size toast.
	local hint = ns.RareHintText and ns.RareHintText(rare) or nil
	if hint then
		body = body .. "|n" .. hint
	end

	if ns.QueueMidnightToast then
		local spec = {
			id = "rare:" .. RareKey(rare),
			title = name,
			body = body,
			icon = RARE_ALERT_ICON,
			npcId = npcId or KnownRareNpc(rare),
			scale = 2, -- Rob 11 jun: rare-toast 2× zo groot (andere toasts 1×)
			displaySec = RARE_ALERT_DISPLAY_SEC,
		}
		if not onRoute then
			spec.clickHintKey = "RARE_ALERT_CLICK_HINT" -- geen "delve items"-fossiel
			-- clearOthers=false: add this rare as an extra waypoint (arrow points
			-- to it) without wiping a route the player may already be following.
			spec.onClick = function()
				-- Skull de gejaagde rare (live npcID = betrouwbaarst); RouteRare
				-- vlagt 'm ook nog via KnownRareNpc als vangnet.
				if (npcId or KnownRareNpc(rare)) and ns.MH_FlagRareForSkull then
					ns.MH_FlagRareForSkull(npcId or KnownRareNpc(rare))
				end
				RouteRare(rare, false)
			end
		end
		spec.switchVar = "mh_rareAlert" -- right-click on the toast switches rare alerts off (SwitchOffMenu.lua)
		-- 15 Dec 2026: the one toast that may show in a fight (Rob: "met rare toast als je die hebt aangezet"); every other
		-- toast waits for the fight to end (MidnightToast.lua, ShowNextMidnightToast).
		spec.duringFight = true
		ns.QueueMidnightToast(spec)
	end
	if s.sound ~= false and PlaySound and SOUNDKIT then
		-- Alarm clock is the most attention-grabbing built-in; fall back through
		-- ready-check / raid warning if a client lacks the kit. Master channel so
		-- it is audible even with SFX volume low.
		local kit = SOUNDKIT.ALARM_CLOCK_WARNING_3
			or SOUNDKIT.READY_CHECK
			or SOUNDKIT.RAID_WARNING
			or SOUNDKIT.UI_WORLDQUEST_START
		if kit then
			pcall(PlaySound, kit, "Master")
			if C_Timer and C_Timer.After then
				C_Timer.After(0.7, function()
					pcall(PlaySound, kit, "Master")
				end)
			end
		end
	end
end

local function ScanForRareAlerts()
	local s = GetRareAlertSettings()
	if not s.enabled then
		return
	end
	-- Optioneel: alleen melden tijdens een rare-hunt (route gestart vanuit
	-- het Rares-paneel of een eerdere toast; persistent per week).
	if s.onlyWhileRouting and not IsRareHuntActive() then
		return
	end
	if not (C_VignetteInfo and C_VignetteInfo.GetVignettes) then
		return
	end
	local now = (GetTime and GetTime()) or 0
	if (now - rareAlertScanAt) < RARE_ALERT_SCAN_THROTTLE then
		return
	end
	rareAlertScanAt = now

	local playerMap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not playerMap then
		return
	end
	local zoneKey = ZoneKeyForMap(playerMap)
	local zone = zoneKey and ZONE_BY_KEY[zoneKey]
	if not zone then
		return
	end

	local okList, vignettes = pcall(C_VignetteInfo.GetVignettes)
	if not okList or type(vignettes) ~= "table" then
		return
	end

	for guid, t in pairs(rareAlertSeen) do
		if (now - t) > RARE_ALERT_TTL then
			rareAlertSeen[guid] = nil
		end
	end

	local pwx, pwy = GetPlayerWorldPos()

	for vi = 1, #vignettes do
		local vignetteGUID = vignettes[vi]
		local info
		local okInfo, vinfo = pcall(C_VignetteInfo.GetVignetteInfo, vignetteGUID)
		if okInfo then
			info = vinfo
		end
		local vkill = VignetteKillClass(info)
		if info and vkill ~= false then
			local dedupeKey = info.objectGUID or vignetteGUID
			if not rareAlertSeen[dedupeKey] then
				local vwx, vwy = VignetteWorldPos(vignetteGUID, playerMap)
				local rare = MatchRareInZone(zone, info.name, vwx, vwy,
					NpcIdFromObjectGUID(info.objectGUID), vkill)
				if rare and not IsRareDoneThisWeek(rare) then
					-- Distance gate: prefer the vignette's own position, fall
					-- back to the rare's known spot. Skip if we can't tell or
					-- it's farther than the alert radius.
					local tx, ty = vwx, vwy
					if not (tx and ty) then
						tx, ty = GetRareWorldPos(rare)
					end
					local near = true
					if pwx and pwy and tx and ty then
						local dx, dy = tx - pwx, ty - pwy
						near = math.sqrt(dx * dx + dy * dy) <= RARE_ALERT_MAX_YARDS
					end
					if near then
						rareAlertSeen[dedupeKey] = now
						-- "You're nearly there" only when you're ACTUALLY on a rare route
						-- right now (owner == "rare"). Being in the weekly hunt store isn't
						-- enough — otherwise it falsely fires while you're routing a treasure
						-- (or anything else) and just pass a previously-routed rare.
						local onRoute = IsRareRouted(rare) and ns._mhRouteOwner == "rare"
						FireRareAlert(rare, NpcIdFromObjectGUID(info.objectGUID), onRoute)
					end
				end
			end
		end
	end
end
ns.ScanRareAlerts = ScanForRareAlerts

--- Any rare whose name contains `text`, across every zone. Case-insensitive, plain find.
local function FindRareByName(text)
	if type(text) ~= "string" or text == "" then
		return nil
	end
	local needle = text:lower()
	for _, zone in ipairs(ZONES) do
		for _, rare in ipairs(zone.rares or {}) do
			local name = rare[5]
			if type(name) == "string" and name:lower():find(needle, 1, true) then
				return rare
			end
		end
	end
	return nil
end

--- /mh raretest [name] — fire the alert output path (toast + sound) on demand.
---
--- 🔴 IT COULD NOT TEST THE CASE IT WAS NEEDED FOR. This picked `zone.rares[1]` — the first
--- rare of whatever zone you stand in — so you could not choose one, and it fired with
--- `onRoute` nil, which is the other body text. On 9 Sep 2026 Rob wanted to check the new
--- "open the chest" line on Farthik and had just killed him; rares are weekly, so the tool
--- built to avoid waiting for a spawn could not avoid waiting for one.
---
--- 📌 A name argument fixes both: `/mh raretest farthik` fires HIS toast, as the arrival
--- case, from anywhere. Bare `/mh raretest` is unchanged, so nothing that worked stops.
---
--- ⚠️ SAME DOOR AS THE GAME. It calls `FireRareAlert`, the one the live scan calls — no
--- test-only branch, so this exercises the hint lookup, the body assembly and the card's
--- growth exactly as a real arrival would. A test that took a shortcut would pass on
--- precisely the build where the shortcut is the bug.
function ns.TestRareAlert(arg)
	local rare = FindRareByName(arg)
	local named = rare ~= nil
	if not rare then
		local playerMap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		local zoneKey = playerMap and ZoneKeyForMap(playerMap)
		local zone = zoneKey and ZONE_BY_KEY[zoneKey]
		rare = (zone and zone.rares and zone.rares[1]) or (ZONES[1] and ZONES[1].rares[1])
	end
	if not rare then
		print("|cffffcc00MH:|r raretest — no rare available")
		return
	end
	if arg and arg ~= "" and not named then
		print(("|cffffcc00MH:|r raretest — no rare matching '%s'; using the zone default."):format(arg))
	end
	-- Model-fallback: bekend/geleerd npcID, anders het laatst geziene.
	-- onRoute=true for a named test: that is the arrival card, the one carrying the hint.
	FireRareAlert(rare, KnownRareNpc(rare) or GetRareAlertSettings().lastNpcId, named or nil)
	local hint = ns.RareHintText and ns.RareHintText(rare) or nil
	print(("|cffffcc00MH:|r raretest fired for %s  (arrival hint: %s)"):format(
		GetRareDisplayName(rare), hint or "none for this rare"))
end

-- /mh rarescan — dump what the live scan currently sees and how it matches.
function ns.DebugRareScan()
	local function p(s)
		print("|cffffcc00MH rarescan:|r " .. s)
	end
	local s = GetRareAlertSettings()
	p(("enabled=%s sound=%s | toast.enabled=%s"):format(
		tostring(s.enabled),
		tostring(s.sound),
		tostring(ns.db and ns.db.ui and ns.db.ui.toast and ns.db.ui.toast.enabled)
	))
	if not (C_VignetteInfo and C_VignetteInfo.GetVignettes) then
		p("C_VignetteInfo.GetVignettes MISSING")
		return
	end
	local playerMap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local zoneKey = playerMap and ZoneKeyForMap(playerMap)
	local zone = zoneKey and ZONE_BY_KEY[zoneKey]
	p(("playerMap=%s zoneKey=%s zone=%s"):format(tostring(playerMap), tostring(zoneKey), zone and "ok" or "NIL"))
	local okList, vignettes = pcall(C_VignetteInfo.GetVignettes)
	if not okList or type(vignettes) ~= "table" then
		p("GetVignettes failed or returned non-table")
		return
	end
	p(("vignettes nearby = %d"):format(#vignettes))
	for vi = 1, #vignettes do
		local guid = vignettes[vi]
		local okInfo, info = pcall(C_VignetteInfo.GetVignetteInfo, guid)
		if okInfo and type(info) == "table" then
			local vwx, vwy = VignetteWorldPos(guid, playerMap)
			local vkill = VignetteKillClass(info)
			local vnpc = NpcIdFromObjectGUID(info.objectGUID)
			local matched = zone and vkill ~= false
				and MatchRareInZone(zone, info.name, vwx, vwy, vnpc, vkill)
			p(("  [%d] name=%q atlas=%s kill=%s npc=%s onMM=%s onWM=%s worldpos=%s -> match=%s done=%s"):format(
				vi,
				tostring(info.name),
				tostring(info.atlasName),
				tostring(vkill),
				tostring(vnpc),
				tostring(info.onMinimap),
				tostring(info.onWorldMap),
				(vwx and "yes" or "no"),
				matched and GetRareDisplayName(matched) or "NONE",
				matched and tostring(IsRareDoneThisWeek(matched)) or "-"
			))
		else
			p(("  [%d] GetVignetteInfo returned nothing"):format(vi))
		end
	end
end

-- 🚌 Travel phase 4: "the routed rare is done, give the arrow back to whatever it interrupted" was
-- ResumePrevRouteOrRelease here (with a special case for achievement/treasure, whose own watcher was meant to reclaim
-- the arrow — treasure's never did). The route runner's stack does it now for every kind of route; see RouteRare.

local ev = CreateFrame("Frame")
ev:RegisterEvent("QUEST_LOG_UPDATE")
ev:RegisterEvent("ZONE_CHANGED_NEW_AREA")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
if C_EventUtils and C_EventUtils.IsEventValid then
	if C_EventUtils.IsEventValid("VIGNETTES_UPDATED") then
		ev:RegisterEvent("VIGNETTES_UPDATED")
	end
	if C_EventUtils.IsEventValid("VIGNETTE_MINIMAP_UPDATED") then
		ev:RegisterEvent("VIGNETTE_MINIMAP_UPDATED")
	end
else
	pcall(function()
		ev:RegisterEvent("VIGNETTES_UPDATED")
	end)
	pcall(function()
		ev:RegisterEvent("VIGNETTE_MINIMAP_UPDATED")
	end)
end
ev:SetScript("OnEvent", function(_, event)
	-- A rare done (quest flag) or a skipped one now up (vignette): the runner asks the rare route what next — nil = done,
	-- and whatever it interrupted goes on (phase 4). Zone changes are the runner's own.
	if (event == "QUEST_LOG_UPDATE" or event == "VIGNETTES_UPDATED" or event == "VIGNETTE_MINIMAP_UPDATED")
		and ns.Travel and ns.Travel.Runs and ns.Travel.Runs("rare") then
		ns.Travel.Refresh("rare", { quiet = true })
	end
	if
		event == "VIGNETTES_UPDATED"
		or event == "VIGNETTE_MINIMAP_UPDATED"
		or event == "ZONE_CHANGED_NEW_AREA"
		or event == "PLAYER_ENTERING_WORLD"
	then
		ScanForRareAlerts()
	end
	if event == "ZONE_CHANGED_NEW_AREA" or event == "PLAYER_ENTERING_WORLD" then
		ns.UpdateRareArrivalWatch()
	end
	if frame and frame:IsVisible() then
		if event == "ZONE_CHANGED_NEW_AREA" then
			local here = GetCurrentZoneKey()
			if here then
				SetSelectedZoneKey(here)
			end
			vignetteCacheAt = 0
		elseif event == "VIGNETTES_UPDATED" or event == "VIGNETTE_MINIMAP_UPDATED" then
			vignetteCacheAt = 0
		end
		-- 5 Dec 2026 (code review B6): QUEST_LOG_UPDATE and the vignette events come in bursts; one panel redraw per
		-- 0.2 s window instead of one per event (same pattern as Profession.lua's event bridge).
		if not ev._mhPanelPending then
			ev._mhPanelPending = true
			C_Timer.After(0.2, function()
				ev._mhPanelPending = nil
				if frame and frame:IsVisible() then
					ns.RefreshRaresPanel()
				end
			end)
		end
	end
end)
