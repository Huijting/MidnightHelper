local _, ns = ...

--[[
	ForeverTrainerSpots.lua — class trainers in WoW Forever: map, x, y (0-100), for the arrow in ForeverTrainer.lua.
	GENERATED (scratch gen_trainer_spots.py, 7 Nov 2026) from MH's own research: every coordinate read on Wowhead's
	Forever NPC pages (mh-research), cross-checked with Zygor (0 rows more than 2 units apart). uiMapIDs from wago UiMap
	1.60.1.70790. Stormwind and Mulgore are larger in Forever: the old Classic points were dropped.
	Full table with sources per row: docs/forever/FOREVER_TRAINERS_2026-11-07.md. Pet/demon/portal trainers left out.
	31 Dec 2026 (Rob at Cain Firesong: the arrow still said 12 m): MH knew a second, more precise place for many of these
	trainers in its quest modules. Those rows now carry that one, each checked in the installed Forever Zygor guides
	(rule: Rob measured > HandyNotes > Zygor > guide); the old Wowhead value (steps of 0.2) is in the row's comment.
	NOTHING here comes from HandyNotes_ClassTrainers (All Rights Reserved); that addon is read at runtime instead.
	`cap = 6` (19 Nov 2026): the 43 starting-area trainers teach spells up to level 6 only. GEMETEN: Rob's Troll mage at
	Mai'ah (every filter on, only level 1-6 spells), Warcraft Tavern's Forever trainer list (asterisk), the Wowhead
	Forever Zephras Isle / Hunter / Priest guides, and player recordings on guide.wow4ever.se. Disputed: 2122 David Trias,
	248415 Tordrin Sternblade, 244808 Aramis (no spell list found; kept at 6). A cap MH measures at the trainer itself
	(MidnightHelperDB.foreverTrainerCap) wins over this one. ForeverTrainer.lua skips a trainer whose cap is below the
	highest spell you can learn now. Research: docs/forever/STARTER_TRAINERS_2026-11-19.md.
]]

if not ns.IS_FOREVER then
	return
end

ns.FOREVER_TRAINER_SPOTS = {
	DRUID = {
		{ npc = 3060, name = "Gart Mistrunner", side = "H", map = 1412, x = 44.65, y = 76.56, cap = 6 }, -- Zygor; Wowhead 44.60, 76.60
		{ npc = 3064, name = "Gennia Runetotem", side = "H", map = 1412, x = 47.47, y = 62.98 }, -- Zygor; Wowhead 47.40, 62.80
		{ npc = 262560, name = "Hana Lighthoof", side = "H", map = 1412, x = 33.40, y = 22.00 },
		{ npc = 270459, name = "Alfina Nightgaze", side = "A", map = 1416, x = 11.71, y = 56.53 }, -- Zygor; Wowhead 11.80, 56.40
		{ npc = 3597, name = "Mardant Strongoak", side = "A", map = 1438, x = 58.63, y = 40.29, cap = 6 }, -- Zygor; Wowhead 58.60, 40.40
		{ npc = 3602, name = "Kal", side = "A", map = 1438, x = 56.00, y = 61.40 },
		{ npc = 5504, name = "Sheldras Moontree", side = "A", map = 1453, x = 35.86, y = 67.36 }, -- Zygor; Wowhead 36.00, 67.20
		{ npc = 5505, name = "Theridran", side = "A", map = 1453, x = 36.20, y = 64.20 },
		{ npc = 5506, name = "Maldryn", side = "A", map = 1453, x = 34.40, y = 64.80 },
		{ npc = 3033, name = "Turak Runetotem", side = "H", map = 1456, x = 76.46, y = 27.23 }, -- Zygor; Wowhead 76.40, 27.40
		{ npc = 3034, name = "Sheal Runetotem", side = "H", map = 1456, x = 77.00, y = 27.60 },
		{ npc = 3036, name = "Kym Wildmane", side = "H", map = 1456, x = 76.80, y = 29.80 },
		{ npc = 4217, name = "Mathrengyl Bearwalker", side = "A", map = 1457, x = 35.38, y = 8.41 }, -- Zygor; Wowhead 35.20, 8.00
		{ npc = 4218, name = "Denatharion", side = "A", map = 1457, x = 34.77, y = 7.36 }, -- Zygor; Wowhead 34.40, 7.60
		{ npc = 4219, name = "Fylerian Nightwing", side = "A", map = 1457, x = 33.60, y = 8.40 },
		{ npc = 251373, name = "Xyton Silverwind", side = "N", map = 2521, x = 41.66, y = 23.33, cap = 6 }, -- Zygor; Wowhead 41.60, 23.40
		{ npc = 252359, name = "Lotheluum Starbreeze", side = "N", map = 2521, x = 63.98, y = 75.09 }, -- Zygor; Wowhead 64.00, 75.00
		{ npc = 254081, name = "Naeluna Swiftmend", side = "N", map = 2521, x = 45.20, y = 44.20 },
		-- 26 Nov 2026 (Rob in Orgrimmar: "nu wil die me naar 4493 meter verderop sturen"). Three Druid trainers this list
		-- missed. Source: Wowhead Forever NPC tooltips (spawns, GEMETEN 26 Nov via tools/gamedata.py); HandyNotes_ClassTrainers
		-- names the same three at the same places (only compared, nothing copied). uiMap 1450 Moonglade, 1444 Feralas, 1448
		-- Felwood. Loganaar is Cenarion Circle: both factions. Teleport: Moonglade lands next to him (ForeverTravel.lua).
		{ npc = 12042, name = "Loganaar", side = "N", map = 1450, x = 52.50, y = 40.50 },
		{ npc = 8142, name = "Jannos Lighthoof", side = "H", map = 1444, x = 76.00, y = 42.20 },
		{ npc = 9465, name = "Golhine the Hooded", side = "A", map = 1448, x = 61.80, y = 24.60 },
	},
	HUNTER = {
		{ npc = 3154, name = "Jen'shan", side = "H", map = 1411, x = 42.84, y = 69.32, cap = 6 }, -- Zygor; Wowhead 42.80, 69.20
		{ npc = 3171, name = "Thotar", side = "H", map = 1411, x = 51.85, y = 43.49 }, -- Zygor; Wowhead 51.80, 43.40
		{ npc = 3061, name = "Lanka Farshot", side = "H", map = 1412, x = 43.96, y = 76.36, cap = 6 }, -- Zygor; Wowhead 43.80, 76.60
		{ npc = 3065, name = "Yaw Sharpmane", side = "H", map = 1412, x = 46.93, y = 59.65 }, -- Zygor; Wowhead 46.80, 59.60
		{ npc = 895, name = "Thorgas Grimson", side = "A", map = 1426, x = 29.18, y = 67.46, cap = 6 }, -- Zygor; Wowhead 29.00, 67.40
		{ npc = 1231, name = "Grif Wildheart", side = "A", map = 1426, x = 45.81, y = 53.04 }, -- Zygor; Wowhead 45.80, 53.00
		{ npc = 248415, name = "Tordrin Sternblade", side = "A", map = 1429, x = 51.21, y = 40.81, cap = 6 }, -- Zygor; Wowhead 51.00, 40.40
		{ npc = 251507, name = "Josephine Carson", side = "A", map = 1429, x = 41.15, y = 66.23 }, -- Zygor; Wowhead 41.20, 66.20
		{ npc = 3596, name = "Ayanna Everstride", side = "A", map = 1438, x = 58.65, y = 40.45, cap = 6 }, -- Zygor; Wowhead 58.60, 40.60
		{ npc = 3601, name = "Dazalar", side = "A", map = 1438, x = 56.68, y = 59.49 }, -- Zygor; Wowhead 56.60, 59.40
		{ npc = 5515, name = "Einris Brightspear", side = "A", map = 1453, x = 67.40, y = 36.40 },
		{ npc = 5516, name = "Ulfir Ironbeard", side = "A", map = 1453, x = 67.40, y = 36.20 },
		{ npc = 5517, name = "Thorfin Stoneshield", side = "A", map = 1453, x = 68.00, y = 35.80 },
		{ npc = 3352, name = "Ormak Grimshot", side = "H", map = 1454, x = 66.06, y = 18.54 }, -- Zygor; Wowhead 66.20, 18.20
		{ npc = 3406, name = "Xor'juul", side = "H", map = 1454, x = 67.00, y = 19.20 },
		{ npc = 3407, name = "Sian'dur", side = "H", map = 1454, x = 67.80, y = 17.80 },
		{ npc = 5115, name = "Daera Brightspear", side = "A", map = 1455, x = 70.80, y = 89.40 },
		{ npc = 5116, name = "Olmin Burningbeard", side = "A", map = 1455, x = 70.40, y = 83.80 },
		{ npc = 5117, name = "Regnus Thundergranite", side = "A", map = 1455, x = 69.40, y = 84.40 },
		{ npc = 3038, name = "Kary Thunderhorn", side = "H", map = 1456, x = 58.20, y = 87.00 },
		{ npc = 3039, name = "Holt Thunderhorn", side = "H", map = 1456, x = 57.31, y = 89.76 }, -- Zygor; Wowhead 57.60, 88.60
		{ npc = 3040, name = "Urek Thunderhorn", side = "H", map = 1456, x = 58.80, y = 86.40 },
		{ npc = 4138, name = "Jeen'ra Nightrunner", side = "A", map = 1457, x = 39.60, y = 5.80 },
		{ npc = 4146, name = "Jocaste", side = "A", map = 1457, x = 40.38, y = 8.55 }, -- Zygor; Wowhead 40.20, 8.80
		{ npc = 4205, name = "Dorion", side = "A", map = 1457, x = 42.21, y = 7.26 }, -- Zygor; Wowhead 42.20, 7.60
		{ npc = 251376, name = "Tai'ree Farsight", side = "N", map = 2521, x = 42.47, y = 23.73, cap = 6 }, -- Zygor; Wowhead 42.40, 23.60
		{ npc = 252389, name = "Quel'ana Quickgale", side = "N", map = 2521, x = 59.57, y = 72.64 }, -- Zygor; Wowhead 59.60, 72.60
		{ npc = 254084, name = "Elayaa Easewind", side = "N", map = 2521, x = 45.20, y = 44.20 },
	},
	MAGE = {
		{ npc = 5880, name = "Un'Thuwa", side = "H", map = 1411, x = 56.31, y = 75.11 }, -- Zygor; Wowhead 56.20, 75.00
		{ npc = 5884, name = "Mai'ah", side = "H", map = 1411, x = 42.51, y = 69.04, cap = 6 }, -- Zygor; Wowhead 42.40, 69.00
		{ npc = 246797, name = "Jessa Weaver", side = "A", map = 1416, x = 17.60, y = 69.40 },
		{ npc = 2124, name = "Isabella", side = "H", map = 1420, x = 30.94, y = 66.06, cap = 6 }, -- Zygor; Wowhead 30.80, 66.00
		{ npc = 2128, name = "Cain Firesong", side = "H", map = 1420, x = 61.97, y = 52.47 }, -- Zygor; Wowhead 61.80, 52.40
		{ npc = 944, name = "Marryk Nurribit", side = "A", map = 1426, x = 28.71, y = 66.36, cap = 6 }, -- Zygor; Wowhead 28.60, 66.40
		{ npc = 1228, name = "Magis Sparkmantle", side = "A", map = 1426, x = 47.50, y = 52.08 }, -- Zygor; Wowhead 47.40, 52.00
		{ npc = 198, name = "Khelden Bremen", side = "A", map = 1429, x = 49.66, y = 39.41, cap = 6 }, -- Zygor; Wowhead 49.60, 39.60
		{ npc = 328, name = "Zaldimar Wefhellt", side = "A", map = 1429, x = 43.25, y = 66.19 }, -- Zygor; Wowhead 43.20, 66.20
		{ npc = 331, name = "Maginor Dumas", side = "A", map = 1453, x = 49.24, y = 87.78 }, -- Zygor; Wowhead 49.00, 87.60
		{ npc = 5497, name = "Jennea Cannon", side = "A", map = 1453, x = 49.50, y = 85.84 }, -- Zygor; Wowhead 49.40, 86.00
		{ npc = 5498, name = "Elsharin", side = "A", map = 1453, x = 48.40, y = 87.20 },
		{ npc = 5882, name = "Pephredo", side = "H", map = 1454, x = 38.40, y = 85.40 },
		{ npc = 5883, name = "Enyo", side = "H", map = 1454, x = 38.60, y = 85.60 },
		{ npc = 5885, name = "Deino", side = "H", map = 1454, x = 38.45, y = 86.14 }, -- Zygor; Wowhead 38.40, 85.80
		{ npc = 7311, name = "Uthel'nay", side = "H", map = 1454, x = 39.16, y = 86.26 }, -- Zygor; Wowhead 38.80, 85.40
		{ npc = 5144, name = "Bink", side = "A", map = 1455, x = 26.80, y = 8.60 },
		{ npc = 5145, name = "Juli Stormkettle", side = "A", map = 1455, x = 26.20, y = 7.60 },
		{ npc = 5146, name = "Nittlebur Sparkfizzle", side = "A", map = 1455, x = 26.00, y = 5.80 },
		{ npc = 7312, name = "Dink", side = "A", map = 1455, x = 27.16, y = 8.56 }, -- Zygor; Wowhead 26.80, 8.60
		{ npc = 3047, name = "Archmage Shymm", side = "H", map = 1456, x = 22.40, y = 15.40 },
		{ npc = 3048, name = "Ursyn Ghull", side = "H", map = 1456, x = 25.60, y = 14.60 },
		{ npc = 3049, name = "Thurston Xane", side = "H", map = 1456, x = 25.00, y = 20.60 },
		{ npc = 4566, name = "Kaelystia Hatebringer", side = "H", map = 1458, x = 85.00, y = 14.60 },
		{ npc = 4567, name = "Pierce Shackleton", side = "H", map = 1458, x = 85.60, y = 14.00 },
		{ npc = 4568, name = "Anastasia Hartwell", side = "H", map = 1458, x = 85.14, y = 10.03 }, -- Zygor; Wowhead 84.80, 10.60
		{ npc = 251379, name = "Dorii Brightwhisper", side = "A", map = 2521, x = 41.54, y = 23.68, cap = 6 }, -- Zygor; Wowhead 41.40, 23.60
		{ npc = 252373, name = "Anathamaas Aetherwind", side = "N", map = 2521, x = 65.80, y = 80.40 },
		{ npc = 254086, name = "Shenaan Spellwind", side = "N", map = 2521, x = 45.00, y = 45.80 },
	},
	PALADIN = {
		{ npc = 244808, name = "Aramis Hammerhand", side = "H", map = 1420, x = 31.11, y = 66.38, measured = true, cap = 6 }, -- Rob measured 11 Nov 2026 (2 steps in front of him); Wowhead only had 31,66.2 and the arrow pointed 12 m off. `measured` added the same day: without it HandyNotes_ClassTrainers ([was in HandyNotes]) outranked this row and the arrow still pointed 12 m off
		{ npc = 246152, name = "Shari Stilwell", side = "H", map = 1420, x = 60.20, y = 52.40 },
		{ npc = 246389, name = "Hilda the Breaker", side = "H", map = 1420, x = 22.00, y = 47.20 },
		{ npc = 926, name = "Bromos Grummner", side = "A", map = 1426, x = 28.83, y = 68.33, cap = 6 }, -- Zygor; Wowhead 28.80, 68.20
		{ npc = 1232, name = "Azar Stronghammer", side = "A", map = 1426, x = 47.40, y = 52.00 },
		{ npc = 925, name = "Brother Sammuel", side = "A", map = 1429, x = 50.43, y = 42.13, cap = 6 }, -- Zygor; Wowhead 50.40, 42.00
		{ npc = 927, name = "Brother Wilhelm", side = "A", map = 1429, x = 41.10, y = 66.04 }, -- Zygor; Wowhead 41.00, 66.00
		{ npc = 928, name = "Lord Grayson Shadowbreaker", side = "A", map = 1453, x = 48.43, y = 50.22 }, -- Zygor; Wowhead 48.40, 50.00
		{ npc = 5491, name = "Arthur the Faithful", side = "A", map = 1453, x = 49.40, y = 49.40 },
		{ npc = 5492, name = "Katherine the Pure", side = "A", map = 1453, x = 48.40, y = 49.20 },
		{ npc = 5147, name = "Valgar Highforge", side = "A", map = 1455, x = 23.40, y = 5.00 },
		{ npc = 5148, name = "Beldruk Doombrow", side = "A", map = 1455, x = 24.60, y = 5.00 },
		{ npc = 5149, name = "Brandur Ironhammer", side = "A", map = 1455, x = 23.60, y = 6.40 },
		{ npc = 246344, name = "Alodan the Hopeful", side = "H", map = 1456, x = 25.40, y = 14.60 },
		{ npc = 260093, name = "Garen Largo", side = "H", map = 1458, x = 47.39, y = 14.89 }, -- Zygor; Wowhead 47.60, 14.80
	},
	PRIEST = {
		{ npc = 3706, name = "Tai'jin", side = "H", map = 1411, x = 54.26, y = 42.93 }, -- Zygor; Wowhead 54.20, 42.80
		{ npc = 3707, name = "Ken'jai", side = "H", map = 1411, x = 42.36, y = 68.82, cap = 6 }, -- Zygor; Wowhead 42.40, 68.80
		{ npc = 2123, name = "Dark Cleric Duesten", side = "H", map = 1420, x = 31.11, y = 66.07, measured = true, cap = 6 }, -- Rob GEMETEN 8 Nov 2026 (was 31.00, 66.00)
		{ npc = 2129, name = "Dark Cleric Beryl", side = "H", map = 1420, x = 61.57, y = 52.20 }, -- Zygor; Wowhead 61.60, 52.20
		{ npc = 837, name = "Branstock Khalder", side = "A", map = 1426, x = 28.60, y = 66.39, cap = 6 }, -- Zygor; Wowhead 28.60, 66.40
		{ npc = 1226, name = "Maxan Anvol", side = "A", map = 1426, x = 47.34, y = 52.19 }, -- Zygor; Wowhead 47.20, 52.20
		{ npc = 375, name = "Priestess Anetta", side = "A", map = 1429, x = 49.81, y = 39.49, cap = 6 }, -- Zygor; Wowhead 49.80, 39.40
		{ npc = 377, name = "Priestess Josetta", side = "A", map = 1429, x = 43.28, y = 65.72 }, -- Zygor; Wowhead 43.40, 65.60
		{ npc = 3595, name = "Shanda", side = "A", map = 1438, x = 59.17, y = 40.44, cap = 6 }, -- Zygor; Wowhead 59.20, 40.40
		{ npc = 3600, name = "Laurna Morninglight", side = "A", map = 1438, x = 55.56, y = 56.75 }, -- Zygor; Wowhead 55.40, 56.80
		{ npc = 376, name = "High Priestess Laurena", side = "A", map = 1453, x = 49.53, y = 44.57 }, -- Zygor; Wowhead 49.60, 44.80
		{ npc = 5484, name = "Brother Benjamin", side = "A", map = 1453, x = 51.60, y = 46.20 },
		{ npc = 5489, name = "Brother Joshua", side = "A", map = 1453, x = 49.60, y = 45.20 },
		{ npc = 11397, name = "Nara Meideros", side = "A", map = 1453, x = 35.80, y = 63.20 },
		{ npc = 6014, name = "X'yera", side = "H", map = 1454, x = 35.80, y = 87.60 },
		{ npc = 6018, name = "Ur'kyo", side = "H", map = 1454, x = 35.59, y = 87.80 }, -- Zygor; Wowhead 35.60, 87.60
		{ npc = 5141, name = "Theodrus Frostbeard", side = "A", map = 1455, x = 23.80, y = 9.00 },
		{ npc = 5142, name = "Braenna Flintcrag", side = "A", map = 1455, x = 24.60, y = 9.20 },
		{ npc = 5143, name = "Toldren Deepiron", side = "A", map = 1455, x = 25.60, y = 10.20 },
		{ npc = 11406, name = "High Priest Rohan", side = "A", map = 1455, x = 24.72, y = 8.14 }, -- Zygor; Wowhead 25.00, 8.40
		{ npc = 258785, name = "High Priestess Mims", side = "A", map = 1455, x = 24.80, y = 10.00 },
		{ npc = 3044, name = "Miles Welsh", side = "H", map = 1456, x = 25.40, y = 15.60 },
		{ npc = 3045, name = "Malakai Cross", side = "H", map = 1456, x = 24.60, y = 22.40 },
		{ npc = 3046, name = "Father Cobb", side = "H", map = 1456, x = 25.60, y = 21.00 },
		{ npc = 4090, name = "Astarii Starseeker", side = "A", map = 1457, x = 38.40, y = 80.80 },
		{ npc = 4091, name = "Jandria", side = "A", map = 1457, x = 38.00, y = 82.40 },
		{ npc = 4092, name = "Lariia", side = "A", map = 1457, x = 40.60, y = 88.60 },
		{ npc = 11401, name = "Priestess Alathea", side = "A", map = 1457, x = 39.53, y = 81.18 }, -- Zygor; Wowhead 39.60, 80.80
		{ npc = 4606, name = "Aelthalyste", side = "H", map = 1458, x = 49.26, y = 17.12 }, -- Zygor; Wowhead 49.20, 18.20
		{ npc = 4607, name = "Father Lankester", side = "H", map = 1458, x = 49.40, y = 15.40 },
		{ npc = 4608, name = "Father Lazarus", side = "H", map = 1458, x = 47.40, y = 19.20 },
	},
	ROGUE = {
		{ npc = 3155, name = "Rwag", side = "H", map = 1411, x = 41.28, y = 68.00, cap = 6 }, -- Zygor; Wowhead 41.20, 68.00
		{ npc = 3170, name = "Kaplak", side = "H", map = 1411, x = 51.98, y = 43.69 }, -- Zygor; Wowhead 52.00, 43.40
		{ npc = 2122, name = "David Trias", side = "H", map = 1420, x = 32.53, y = 65.65, cap = 6 }, -- Zygor; Wowhead 32.40, 65.60
		{ npc = 2130, name = "Marion Call", side = "H", map = 1420, x = 61.75, y = 52.00 }, -- Zygor; Wowhead 61.60, 52.00
		{ npc = 916, name = "Solm Hargrin", side = "A", map = 1426, x = 28.37, y = 67.51, cap = 6 }, -- Zygor; Wowhead 28.40, 67.40
		{ npc = 1234, name = "Hogral Bakkan", side = "A", map = 1426, x = 47.56, y = 52.61 }, -- Zygor; Wowhead 47.60, 52.40
		{ npc = 915, name = "Jorik Kerridan", side = "A", map = 1429, x = 50.31, y = 39.92, cap = 6 }, -- Zygor; Wowhead 50.40, 39.80
		{ npc = 917, name = "Keryn Sylvius", side = "A", map = 1429, x = 43.87, y = 65.94 }, -- Zygor; Wowhead 43.80, 65.80
		{ npc = 3594, name = "Frahun Shadewhisper", side = "A", map = 1438, x = 59.64, y = 38.66, cap = 6 }, -- Zygor; Wowhead 59.40, 38.80
		{ npc = 3599, name = "Jannok Breezesong", side = "A", map = 1438, x = 56.38, y = 60.14 }, -- Zygor; Wowhead 56.20, 60.00
		{ npc = 918, name = "Osborne the Night Man", side = "A", map = 1453, x = 77.20, y = 65.20 },
		{ npc = 13283, name = "Lord Tony Romano", side = "A", map = 1453, x = 80.28, y = 68.57 }, -- Zygor; Wowhead 80.20, 68.80
		{ npc = 3327, name = "Gest", side = "H", map = 1454, x = 42.80, y = 51.40 },
		{ npc = 3328, name = "Ormok", side = "H", map = 1454, x = 43.90, y = 54.63 }, -- Zygor; Wowhead 44.00, 54.40
		{ npc = 3401, name = "Shenthul", side = "H", map = 1454, x = 43.05, y = 53.74 }, -- Zygor; Wowhead 43.00, 53.40
		{ npc = 5165, name = "Hulfdan Blackbeard", side = "A", map = 1455, x = 51.94, y = 14.82 }, -- Zygor; Wowhead 51.60, 14.60
		{ npc = 5166, name = "Ormyr Flinteye", side = "A", map = 1455, x = 52.60, y = 14.80 },
		{ npc = 5167, name = "Fenthwick", side = "A", map = 1455, x = 51.60, y = 15.00 },
		{ npc = 4163, name = "Syurna", side = "A", map = 1457, x = 36.99, y = 21.91 }, -- Zygor; Wowhead 36.20, 21.60
		{ npc = 4214, name = "Erion Shadewhisper", side = "A", map = 1457, x = 34.60, y = 25.60 },
		{ npc = 4215, name = "Anishar", side = "A", map = 1457, x = 37.80, y = 21.20 },
		{ npc = 4582, name = "Carolyn Ward", side = "H", map = 1458, x = 83.80, y = 71.60 },
		{ npc = 4583, name = "Miles Dexter", side = "H", map = 1458, x = 85.00, y = 71.20 },
		{ npc = 4584, name = "Gregory Charles", side = "H", map = 1458, x = 84.60, y = 73.20 },
		{ npc = 251389, name = "Akeri Duskblade", side = "N", map = 2521, x = 43.75, y = 24.35, cap = 6 }, -- Zygor; Wowhead 43.60, 24.20
		{ npc = 252379, name = "Eltheen Nightbreeze", side = "N", map = 2521, x = 59.80, y = 72.40 },
		{ npc = 254087, name = "Miriaan Mistblade", side = "N", map = 2521, x = 43.20, y = 43.20 },
	},
	SHAMAN = {
		{ npc = 3157, name = "Shikrik", side = "H", map = 1411, x = 42.39, y = 69.00, cap = 6 }, -- Zygor; Wowhead 42.40, 69.00
		{ npc = 3173, name = "Swart", side = "H", map = 1411, x = 54.42, y = 42.59 }, -- Zygor; Wowhead 54.40, 42.40
		{ npc = 3062, name = "Meela Dawnstrider", side = "H", map = 1412, x = 44.58, y = 76.56, cap = 6 }, -- Zygor; Wowhead 44.60, 76.60
		{ npc = 3066, name = "Narm Skychaser", side = "H", map = 1412, x = 47.40, y = 62.55 }, -- Zygor; Wowhead 47.40, 62.60
		{ npc = 262558, name = "Palah Thunderhoof", side = "H", map = 1412, x = 33.40, y = 22.40 },
		{ npc = 257446, name = "Teo Hammerstorm", side = "A", map = 1426, x = 28.79, y = 66.19, cap = 6 }, -- Zygor; Wowhead 28.80, 66.20
		{ npc = 258113, name = "Ingrid Dunwald", side = "A", map = 1426, x = 47.59, y = 51.95 }, -- Zygor; Wowhead 47.40, 52.00
		{ npc = 3344, name = "Kardris Dreamseeker", side = "H", map = 1454, x = 38.80, y = 36.60 },
		{ npc = 3403, name = "Sian'tsu", side = "H", map = 1454, x = 37.80, y = 36.60 },
		{ npc = 13417, name = "Sagorne Creststrider", side = "H", map = 1454, x = 38.60, y = 36.20 },
		{ npc = 258098, name = "Eldrun Stormbreaker", side = "A", map = 1455, x = 47.15, y = 13.87 }, -- Zygor; Wowhead 47.40, 13.40
		{ npc = 3030, name = "Siln Skychaser", side = "H", map = 1456, x = 23.60, y = 20.60 },
		{ npc = 3031, name = "Tigor Skychaser", side = "H", map = 1456, x = 23.60, y = 19.20 },
		{ npc = 3032, name = "Beram Skychaser", side = "H", map = 1456, x = 22.80, y = 19.40 }, -- Zygor; Wowhead 22.60, 19.60
		{ npc = 251374, name = "Windshaper Boro", side = "H", map = 2521, x = 42.79, y = 23.57, cap = 6 }, -- Zygor; Wowhead 42.70, 23.50
		{ npc = 252382, name = "Sessaria Skystride", side = "H", map = 2521, x = 58.20, y = 78.40 },
		{ npc = 254082, name = "Aarnor Galestrike", side = "H", map = 2521, x = 43.40, y = 44.80 },
	},
	WARLOCK = {
		{ npc = 3156, name = "Nartok", side = "H", map = 1411, x = 40.65, y = 68.51, cap = 6 }, -- Zygor; Wowhead 40.60, 68.40
		{ npc = 3172, name = "Dhugru Gorelust", side = "H", map = 1411, x = 54.20, y = 41.20 },
		{ npc = 2126, name = "Maximillion", side = "H", map = 1420, x = 30.91, y = 66.34, cap = 6 }, -- Zygor; Wowhead 30.80, 66.20
		{ npc = 2127, name = "Rupert Boch", side = "H", map = 1420, x = 61.60, y = 52.40 },
		{ npc = 460, name = "Alamar Grimm", side = "A", map = 1426, x = 28.59, y = 66.23, cap = 6 }, -- Zygor; Wowhead 28.60, 66.20
		{ npc = 5612, name = "Gimrizz Shadowcog", side = "A", map = 1426, x = 47.20, y = 53.40 },
		{ npc = 459, name = "Drusilla La Salle", side = "A", map = 1429, x = 49.87, y = 42.65, cap = 6 }, -- Zygor; Wowhead 49.80, 42.60
		{ npc = 906, name = "Maximillian Crowe", side = "A", map = 1429, x = 44.40, y = 66.00 },
		{ npc = 461, name = "Demisette Cloyce", side = "A", map = 1453, x = 39.20, y = 85.00 },
		{ npc = 5495, name = "Ursula Deline", side = "A", map = 1453, x = 40.00, y = 84.20 },
		{ npc = 5496, name = "Sandahl", side = "A", map = 1453, x = 39.60, y = 85.40 },
		{ npc = 3324, name = "Grol'dar", side = "H", map = 1454, x = 48.00, y = 46.20 },
		{ npc = 3325, name = "Mirket", side = "H", map = 1454, x = 48.40, y = 47.00 },
		{ npc = 3326, name = "Zevrost", side = "H", map = 1454, x = 48.46, y = 45.40 }, -- Zygor; Wowhead 48.40, 45.60
		{ npc = 5171, name = "Thistleheart", side = "A", map = 1455, x = 50.40, y = 6.60 },
		{ npc = 5172, name = "Briarthorn", side = "A", map = 1455, x = 50.35, y = 5.66 }, -- Zygor; Wowhead 50.20, 6.00
		{ npc = 5173, name = "Alexander Calder", side = "A", map = 1455, x = 50.60, y = 6.80 },
		{ npc = 4563, name = "Kaal Soulreaper", side = "H", map = 1458, x = 86.21, y = 15.93 }, -- Zygor; Wowhead 86.00, 15.60
		{ npc = 4564, name = "Luther Pickman", side = "H", map = 1458, x = 85.40, y = 15.40 },
		{ npc = 4565, name = "Richard Kerwin", side = "H", map = 1458, x = 88.60, y = 16.00 },
	},
	WARRIOR = {
		{ npc = 3153, name = "Frang", side = "H", map = 1411, x = 42.89, y = 69.43, cap = 6 }, -- Zygor; Wowhead 42.80, 69.40
		{ npc = 3169, name = "Tarshaw Jaggedscar", side = "H", map = 1411, x = 54.19, y = 42.47 }, -- Zygor; Wowhead 54.00, 42.60
		{ npc = 3059, name = "Harutt Thunderhorn", side = "H", map = 1412, x = 43.75, y = 76.72, cap = 6 }, -- Zygor; Wowhead 43.80, 76.60
		{ npc = 3063, name = "Krang Stonehoof", side = "H", map = 1412, x = 48.35, y = 63.74 }, -- Zygor; Wowhead 48.40, 63.60
		{ npc = 2119, name = "Dannal Stern", side = "H", map = 1420, x = 32.69, y = 65.56, cap = 6 }, -- Zygor; Wowhead 32.40, 65.60
		{ npc = 2131, name = "Austil de Mon", side = "H", map = 1420, x = 61.86, y = 52.54 }, -- Zygor; Wowhead 61.80, 52.40
		{ npc = 912, name = "Thran Khorman", side = "A", map = 1426, x = 28.83, y = 67.24, cap = 6 }, -- Zygor; Wowhead 28.80, 67.20
		{ npc = 1229, name = "Granis Swiftaxe", side = "A", map = 1426, x = 47.36, y = 52.65 }, -- Zygor; Wowhead 47.20, 52.40
		{ npc = 911, name = "Llane Beshere", side = "A", map = 1429, x = 50.24, y = 42.29, cap = 6 }, -- Zygor; Wowhead 50.20, 42.20
		{ npc = 913, name = "Lyria Du Lac", side = "A", map = 1429, x = 41.08, y = 65.77 }, -- Zygor; Wowhead 41.00, 65.80
		{ npc = 3593, name = "Alyissia", side = "A", map = 1438, x = 59.64, y = 38.44, cap = 6 }, -- Zygor; Wowhead 59.60, 38.60
		{ npc = 3598, name = "Kyra Windblade", side = "A", map = 1438, x = 56.22, y = 59.20 }, -- Zygor; Wowhead 56.20, 59.20
		{ npc = 914, name = "Ander Germaine", side = "A", map = 1453, x = 80.20, y = 61.00 },
		{ npc = 5479, name = "Wu Shen", side = "A", map = 1453, x = 80.50, y = 59.86 }, -- Zygor; Wowhead 80.60, 59.60
		{ npc = 5480, name = "Ilsa Corbin", side = "A", map = 1453, x = 80.40, y = 59.60 },
		{ npc = 3353, name = "Grezz Ragefist", side = "H", map = 1454, x = 79.40, y = 31.20 },
		{ npc = 3354, name = "Sorek", side = "H", map = 1454, x = 80.20, y = 32.40 },
		{ npc = 3408, name = "Zel'mak", side = "H", map = 1454, x = 80.20, y = 29.40 },
		{ npc = 1901, name = "Kelstrum Stonebreaker", side = "A", map = 1455, x = 67.00, y = 89.40 },
		{ npc = 5113, name = "Kelv Sternhammer", side = "A", map = 1455, x = 70.00, y = 90.60 },
		{ npc = 5114, name = "Bilban Tosslespanner", side = "A", map = 1455, x = 66.80, y = 87.60 },
		{ npc = 3041, name = "Torm Ragetotem", side = "H", map = 1456, x = 57.40, y = 87.20 },
		{ npc = 3042, name = "Sark Ragetotem", side = "H", map = 1456, x = 57.60, y = 88.60 },
		{ npc = 3043, name = "Ker Ragetotem", side = "H", map = 1456, x = 57.80, y = 85.40 },
		{ npc = 4087, name = "Arias'ta Bladesinger", side = "A", map = 1457, x = 58.40, y = 35.00 },
		{ npc = 4089, name = "Sildanair", side = "A", map = 1457, x = 61.80, y = 41.80 },
		{ npc = 7315, name = "Darnath Bladesinger", side = "A", map = 1457, x = 58.40, y = 35.40 },
		{ npc = 4593, name = "Christoph Walker", side = "H", map = 1458, x = 47.20, y = 15.20 },
		{ npc = 4594, name = "Angela Curthas", side = "H", map = 1458, x = 48.20, y = 15.40 },
		{ npc = 4595, name = "Baltus Fowler", side = "H", map = 1458, x = 47.60, y = 16.80 },
		{ npc = 251964, name = "Blademaster Ren", side = "N", map = 2521, x = 43.65, y = 24.13, cap = 6 }, -- Zygor; Wowhead 43.40, 24.20
		{ npc = 252377, name = "Seena Skybreaker", side = "N", map = 2521, x = 59.89, y = 72.86 }, -- Zygor; Wowhead 59.80, 72.80
		{ npc = 254088, name = "Corsan Earthrazer", side = "N", map = 2521, x = 44.80, y = 45.20 },
	},
}

-- 26 Nov 2026: field trainers this list missed (Sparring: "een diff van alle classes is goedkoop"). Found by comparing
-- npc ids with HandyNotes_ClassTrainers (All Rights Reserved: only compared, nothing copied); every row below is from
-- the Wowhead Forever NPC tooltip (subtitle "<Class> Trainer", zone, spawns; GEMETEN 26 Nov via tools/gamedata.py),
-- the middle of its spawns. uiMaps GEMETEN in DB2 UiMap 71139. Left out: 5994 Zayus ("High Priest") and 6707 Fahrad
-- ("Grand Master Rogue", Ravenholdt) - Wowhead does not call them trainers.
local FIELD = {
	HUNTER = {
		{ npc = 987, name = "Ogromm", side = "H", map = 1435, x = 47.40, y = 53.20 },
		{ npc = 1404, name = "Kragg", side = "H", map = 1434, x = 31.20, y = 28.50 },
		{ npc = 3963, name = "Danlaar Nightstride", side = "A", map = 1440, x = 50.00, y = 67.80 },
		{ npc = 5501, name = "Kaerbrus", side = "A", map = 1448, x = 61.80, y = 23.50 },
		{ npc = 8308, name = "Alenndaar Lapidaar", side = "A", map = 1440, x = 18.00, y = 59.80 },
		{ npc = 10930, name = "Dargh Trueaim", side = "A", map = 1432, x = 82.30, y = 62.50 },
		{ npc = 270280, name = "Torin Treehame", side = "A", map = 1425, x = 14.50, y = 43.00 },
	},
	PALADIN = { { npc = 8140, name = "Brother Karman", side = "A", map = 1445, x = 67.40, y = 47.50 } },
	ROGUE = { { npc = 1411, name = "Ian Strom", side = "N", map = 1434, x = 26.80, y = 77.20 } },
	SHAMAN = {
		{ npc = 986, name = "Haromm", side = "H", map = 1435, x = 47.90, y = 57.60 },
		{ npc = 270263, name = "Farseer Maret Firetend", side = "A", map = 1425, x = 14.40, y = 42.60 },
	},
	WARLOCK = { { npc = 988, name = "Kartosh", side = "H", map = 1435, x = 48.50, y = 55.50 } },
	WARRIOR = {
		{ npc = 985, name = "Malosh", side = "H", map = 1435, x = 44.80, y = 57.50 },
		{ npc = 8141, name = "Captain Evencane", side = "A", map = 1445, x = 67.90, y = 48.40 },
		{ npc = 270278, name = "Bordolf Axegrim", side = "A", map = 1425, x = 14.50, y = 43.10 },
	},
}
for cls, rows in pairs(FIELD) do
	local t = ns.FOREVER_TRAINER_SPOTS[cls]
	if t then
		for _, r in ipairs(rows) do
			t[#t + 1] = r
		end
	end
end
