local _, ns = ...

--[[
	ForeverClassQuests.lua — WoW Forever: class quests that unlock something, step by step, with the arrow.

	Rob, 16 Nov 2026 (via sparring), letterlijk: "Carola is net, of die kan al beervorm krijgen, maar we weten niet hoe.
	Ik weet dat er een questlijn is … Maar begin inderdaad met de Druid, dan kan ze daar zo meteen alvast mee beginnen."
	First chain: Druid Bear Form (level 10), Alliance (Night Elf) and Horde (Tauren). Same day (Bouwchat 16-11 (2)): Cure
	Poison (14), Aquatic Form (16) and Torwa Pathfinder (50), with steps inside a quest (objs) and other starter quests (alt),
	plus a block in How you play (ns.ForeverClassQuestOverview). Cat Form (20) is a NEW Forever quest chain (98393…,
	Wowhead) that Zygor does not have: built from Wowhead tooltips + the Spoken addon's quest data (see Cat() below).

	Source: the Forever Zygor guide "Leveling Guides\Druid Class Quests" (GEMETEN 16 Nov 2026; after Zygor's 17 Nov update
	the guide sits at ZygorLevelingAllianceCLASSIC.lua:21514-21814 and ZygorLevelingHordeCLASSIC.lua:22830-23140). Coordinates are Zygor's (rule:
	Rob measured > HandyNotes > Zygor > guide; HandyNotes: Class Trainers is only read live), not yet seen in game. Map ids GEMETEN in wago UiMap 1.60.1.70938.
	Quest ids are unproven until the client ticks them off; `/mh classquest` prints what the client says per quest.

	How the current step is found: the LAST quest of the chain that is done or in your log decides where you are, so a
	player who skipped the first pickup (Zygor: only offered while you do not have the second) is not sent back.
	  quest done          → next quest
	  in log, objective   → go to the objective (unless the client says it is complete)
	  in log, no objective/complete → go to the NPC who takes it
	  not in log          → go to the NPC who gives it
	The chain is over once the spell is known (Bear Form 5487) or the last quest is done.
	NPC names come from NPC_NAMES per client language (measured; English when a language is missing); zone names from the client.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "

-- Places: m = UiMap id, x/y in %. Map ids GEMETEN in wago UiMap 70938 (mh-research, 16 Nov 2026): Darnassus 1457,
-- Moonglade 1450, Darkshore 1439, Thunder Bluff 1456, The Barrens 1413, Silverpine Forest 1421, Westfall 1436,
-- Un'Goro Crater 1449, Swamp of Sorrows 1435. All coordinates are Zygor's (Druid Class Quests, both factions).
local P = {
	denatharion = { npc = "Denatharion", id = 4218, m = 1457, x = 34.77, y = 7.36, z = true },
	mathrengyl = { npc = "Mathrengyl Bearwalker", id = 4217, m = 1457, x = 35.38, y = 8.41, z = true },
	dendrite = { npc = "Dendrite Starblaze", id = 11802, m = 1450, x = 56.21, y = 30.64 },
	bearspirit = { npc = "Great Bear Spirit", id = 11956, m = 1450, x = 39.11, y = 27.51 },
	lunaclawA = { m = 1439, x = 43.48, y = 45.96 },
	gennia = { npc = "Gennia Runetotem", id = 3064, m = 1412, x = 47.47, y = 62.98 },
	turak = { npc = "Turak Runetotem", id = 3033, m = 1456, x = 76.46, y = 27.23 },
	lunaclawH = { m = 1413, x = 42.00, y = 60.86 },
	-- Cure Poison (level 14)
	alanndarian = { npc = "Alanndarian Nightsong", id = 3702, m = 1439, x = 37.69, y = 40.66 },
	samplerA = { m = 1439, x = 54.93, y = 33.32 },
	fungus = { m = 1439, x = 43.07, y = 45.55 },
	deer = { m = 1439, x = 41.51, y = 46.08 },
	tonga = { npc = "Tonga Runetotem", id = 3448, m = 1413, x = 52.26, y = 31.93 },
	samplerH = { m = 1413, x = 48.41, y = 18.89 },
	kodo = { m = 1413, x = 51.93, y = 43.65 },
	gazelle = { m = 1413, x = 50.17, y = 31.12 },
	-- Aquatic Form (level 16)
	bauble = { m = 1450, x = 54.33, y = 55.65 },
	shrine = { m = 1450, x = 35.92, y = 41.40 },
	tajarri = { npc = "Tajarri", id = 11799, m = 1450, x = 36.51, y = 40.11 },
	boxDarkshore = { m = 1439, x = 48.87, y = 11.32 },
	boxWestfall = { m = 1436, x = 17.87, y = 33.11 },
	boxSilverpine = { m = 1421, x = 29.54, y = 29.53 },
	boxBarrens = { m = 1413, x = 56.68, y = 8.32 },
	-- Cat Form (level 20): a NEW Forever chain, not in Zygor. Spawns from Wowhead Forever tooltips (zone map space; equal
	-- to UiMap AFGELEID, cross-checked against Zygor on 4 NPCs). Givers/enders from the Spoken addon data (third party).
	catspirit = { npc = "Great Cat Spirit", id = 11957, m = 1450, x = 54.50, y = 75.00 },
	-- 30 Nov 2026 (klus 10, Rob at the door, Tauren Druid 20: "ons pijltje reist naar 116 meter verder. Dat zou best wel
	-- eens verwarrend kunnen zijn"): the relics lie INSIDE the Stormrage Barrow Dens (AreaTable 2363, GEMETEN wowf 71139);
	-- the arrow first points at the door (71.40, 61.59 GEMETEN by Rob, his screenshot), then at the relic. label = what the
	-- arrow calls it (the area's client name) instead of just "Moonglade".
	barrowDoor = { m = 1450, x = 71.40, y = 61.59, label = "FCQ_AREA_BARROW" },
	relicClaw = { m = 1450, x = 75.25, y = 67.45, label = "FCQ_AREA_BARROW" },
	relicFang = { m = 1450, x = 72.45, y = 66.00, label = "FCQ_AREA_BARROW" },
	relicShadow = { m = 1450, x = 74.50, y = 65.40, label = "FCQ_AREA_BARROW" },
	-- Skyborne (16 Nov 2026, mh-research): Cat Form via the Avatar (Wowhead spawn 43.9-44.0, 73.4-73.6); Bear Form on
	-- Zephras Isle (UiMap 2521 GEMETEN in DB2; "Zephras Isle/0" = 2521 AFGELEID), coordinates Zygor
	-- ZygorLevelingCommonCLASSIC.lua:1142-1344. Ur'endra's cave: entered from the top (Wowhead comments).
	avatar = { npc = "Avatar of Saeyleenan", id = 272054, m = 1450, x = 43.95, y = 73.50 },
	lotheluum = { npc = "Lotheluum Starbreeze", id = 252359, m = 2521, x = 63.98, y = 75.09 },
	ursendris = { npc = "Urs'endris", id = 255853, m = 2521, x = 69.85, y = 61.75 },
	urendra = { m = 2521, x = 54.41, y = 65.94 },
	-- Torwa Pathfinder (from level 50)
	torwa = { npc = "Torwa Pathfinder", id = 9619, m = 1449, x = 71.63, y = 75.96 },
	gorishi = { m = 1449, x = 50.40, y = 78.60 },
	bloodcap = { m = 1449, x = 71.90, y = 57.40 },
	devilsaur = { m = 1449, x = 67.31, y = 33.89 },
	sunken = { m = 1435, x = 69.36, y = 56.89 },
}
-- the door in front of each relic (one shared door)
P.relicClaw.door, P.relicFang.door, P.relicShadow.door = P.barrowDoor, P.barrowDoor, P.barrowDoor

-- q = quest id; alt = other quest ids that count as this step (another starter NPC); from/to = places.
-- objs = what to do between taking and handing in, in order. Each: { place (or nil), textKey, idx = objective index in
-- C_QuestLog.GetQuestObjectives, or items = { item ids: done once one of them is in your bags } }. Objective order
-- GEMETEN in Wowhead tooltips + Zygor "q <id>/<n>" (mh-research, 16 Nov); that it equals the client's index = AFGELEID.
-- Rewards GEMETEN on Wowhead Forever (mh-research, 16 Nov): 6125/6130 teach Cure Poison 8946, 5061/31 Aquatic Form 1066
-- (+ Aquarius Belt, Idol of Shifting Tides), 9053 a choice of Forest's Embrace / Grizzled Pelt / Moonshadow Stave.
local function O(place, textKey, idx, items, count)
	return { place = place, textKey = textKey, idx = idx, items = items, count = count }
end

local CHAINS = {
	DRUID = {
		{
			key = "bear", spell = 5487, level = 10, faction = "Alliance", races = { NightElf = true },
			quests = {
				-- 5924/5925: the same letter from another druid trainer (Wowhead series, mh-research 16 Nov).
				{ q = 5923, alt = { 5924, 5925 }, from = P.denatharion, to = P.mathrengyl },
				{ q = 5921, from = P.mathrengyl, to = P.dendrite },
				{ q = 5929, from = P.dendrite, objs = { O(P.bearspirit, "FCQ_OBJ_BEARSPIRIT", 1) }, to = P.dendrite },
				{ q = 5931, from = P.dendrite, to = P.mathrengyl },
				{ q = 6001, from = P.mathrengyl, objs = { O(P.lunaclawA, "FCQ_OBJ_LUNACLAW", 1) }, to = P.mathrengyl },
			},
		},
		{
			key = "bear", spell = 5487, level = 10, faction = "Horde", races = { Tauren = true },
			quests = {
				{ q = 5928, alt = { 5926, 5927 }, from = P.gennia, to = P.turak },
				{ q = 5922, from = P.turak, to = P.dendrite },
				{ q = 5930, from = P.dendrite, objs = { O(P.bearspirit, "FCQ_OBJ_BEARSPIRIT", 1) }, to = P.dendrite },
				{ q = 5932, from = P.dendrite, to = P.turak },
				-- Horde has no cave: the Moonkin Stone stands outside, behind the first hut (Wowhead Forever 6002 + comments;
				-- Zygor Horde has no cave step). Found by the Fable check of 17 Nov 2026 (Sparring 17-11).
				{ q = 6002, from = P.turak, objs = { O(P.lunaclawH, "FCQ_OBJ_LUNACLAW_H", 1) }, to = P.turak },
			},
		},
		{
			key = "poison", spell = 8946, level = 14, faction = "Alliance",
			quests = {
				{ q = 6121, from = P.mathrengyl, to = P.dendrite },
				{ q = 6122, from = P.dendrite, objs = { O(P.samplerA, "FCQ_OBJ_SAMPLER_A", 1) }, to = P.alanndarian },
				{ q = 6123, from = P.alanndarian, objs = { O(P.fungus, "FCQ_OBJ_FUNGUS", 2), O(nil, "FCQ_OBJ_EARTHROOT", 1) },
					to = P.alanndarian },
				{ q = 6124, from = P.alanndarian, objs = { O(P.deer, "FCQ_OBJ_DEER", 1) }, to = P.dendrite },
				{ q = 6125, from = P.dendrite, to = P.mathrengyl },
			},
		},
		{
			key = "poison", spell = 8946, level = 14, faction = "Horde",
			quests = {
				{ q = 6126, from = P.turak, to = P.dendrite },
				{ q = 6127, from = P.dendrite, objs = { O(P.samplerH, "FCQ_OBJ_SAMPLER_H", 1) }, to = P.tonga },
				{ q = 6128, from = P.tonga, objs = { O(P.kodo, "FCQ_OBJ_KODO", 2), O(nil, "FCQ_OBJ_EARTHROOT", 1) }, to = P.tonga },
				{ q = 6129, from = P.tonga, objs = { O(P.gazelle, "FCQ_OBJ_GAZELLE", 1) }, to = P.dendrite },
				{ q = 6130, from = P.dendrite, to = P.turak },
			},
		},
		{
			key = "aquatic", spell = 1066, level = 16, faction = "Alliance",
			quests = {
				{ q = 26, from = P.mathrengyl, to = P.dendrite },
				-- The Shrine Bauble (15877) is used up at the shrine; the quest is then complete.
				{ q = 29, from = P.dendrite, objs = { O(P.bauble, "FCQ_OBJ_BAUBLE", nil, { 15877 }), O(P.shrine, "FCQ_OBJ_SHRINE", 1) },
					to = P.tajarri },
				-- Two half pendants (15883 Agility, 15882 Endurance) become the Pendant of the Sea Lion (15885).
				{ q = 272, from = P.tajarri, objs = {
					O(P.boxDarkshore, "FCQ_OBJ_LOCKBOX_DARKSHORE", nil, { 15883, 15885 }),
					O(P.boxWestfall, "FCQ_OBJ_LOCKBOX_WESTFALL", nil, { 15882, 15885 }),
					O(P.shrine, "FCQ_OBJ_PENDANT", 1),
				}, to = P.dendrite },
				{ q = 5061, from = P.dendrite, to = P.mathrengyl },
			},
		},
		{
			key = "aquatic", spell = 1066, level = 16, faction = "Horde",
			quests = {
				{ q = 27, from = P.turak, to = P.dendrite },
				{ q = 28, from = P.dendrite, objs = { O(P.bauble, "FCQ_OBJ_BAUBLE", nil, { 15877 }), O(P.shrine, "FCQ_OBJ_SHRINE", 1) },
					to = P.tajarri },
				{ q = 30, from = P.tajarri, objs = {
					O(P.boxSilverpine, "FCQ_OBJ_LOCKBOX_SILVERPINE", nil, { 15882, 15885 }),
					O(P.boxBarrens, "FCQ_OBJ_LOCKBOX_BARRENS", nil, { 15883, 15885 }),
					O(P.shrine, "FCQ_OBJ_PENDANT", 1),
				}, to = P.dendrite },
				{ q = 31, from = P.dendrite, to = P.turak },
			},
		},
	},
}

-- Torwa Pathfinder (9063 → 9052 → 9051 → 9053), the same for both factions from the druid trainer; requires level 50
-- (Wowhead/fan databases, mh-research 16 Nov). Reward: an item, no spell, so the chain ends when 9053 is done.
local function Torwa(faction, trainer)
	return {
		key = "torwa", nameKey = "FCQ_CHAIN_TORWA", level = 50, faction = faction,
		quests = {
			{ q = 9063, from = trainer, to = P.torwa },
			{ q = 9052, from = P.torwa, objs = { O(P.gorishi, "FCQ_OBJ_GORISHI", 1), O(P.bloodcap, "FCQ_OBJ_BLOODCAP", 2) },
				to = P.torwa },
			{ q = 9051, from = P.torwa, objs = { O(P.devilsaur, "FCQ_OBJ_DEVILSAUR", 1) }, to = P.torwa },
			{ q = 9053, from = P.torwa, objs = { O(P.sunken, "FCQ_OBJ_SUNKEN", 1) }, to = P.torwa },
		},
	}
end
-- Cat Form 768 (level 20; "Requires level 20" GEMETEN in the spell tooltip). A: 98393 → 98394 → 98396 → 98731 → 98397,
-- H: 98340 → 98405 → 98342 → 98739 → 98362 (Wowhead series, mh-research 16 Nov). The relic quest's objectives: 1 Fang,
-- 2 Claw, 3 Silent Shadow (Wowhead order; = client index AFGELEID). Asked in the order you walk the Barrow Dens (Claw in
-- the first room, Fang a level down, Silent Shadow at the bottom: guide + Wowhead comments, AFGELEID).
-- Skyborne (both factions): 98393/98340 → 98341 → 98404 → 98738 → 98397/98362, the spirit is the Avatar of Saeyleenan.
-- 98404→98738 and Dendrite starting 98397/98362 after 98738 GEMETEN (Wowhead series, classic-wow.com NPC lists, Warcraft
-- Tavern); the formal links 98341→98404 and 98738→98397/98362 AFGELEID (strong), mh-research 16 Nov 2026.
local function Cat(faction, races, trainer, spirit, ids)
	return {
		key = "cat", spell = 768, level = 20, faction = faction, races = races,
		quests = {
			{ q = ids[1], from = trainer, to = P.dendrite },
			{ q = ids[2], from = P.dendrite, to = spirit },
			{ q = ids[3], from = spirit, objs = {
				O(P.relicClaw, "FCQ_OBJ_RELIC_CLAW", 2),
				O(P.relicFang, "FCQ_OBJ_RELIC_FANG", 1),
				O(P.relicShadow, "FCQ_OBJ_RELIC_SHADOW", 3),
			}, to = spirit },
			{ q = ids[4], from = spirit, to = P.dendrite },
			{ q = ids[5], from = P.dendrite, to = trainer },
		},
	}
end
local SKYBORNE = { Skyborne = true }
table.insert(CHAINS.DRUID, Cat("Alliance", { NightElf = true }, P.mathrengyl, P.catspirit, { 98393, 98394, 98396, 98731, 98397 }))
table.insert(CHAINS.DRUID, Cat("Horde", { Tauren = true }, P.turak, P.catspirit, { 98340, 98405, 98342, 98739, 98362 }))
table.insert(CHAINS.DRUID, Cat("Alliance", SKYBORNE, P.mathrengyl, P.avatar, { 98393, 98341, 98404, 98738, 98397 }))
table.insert(CHAINS.DRUID, Cat("Horde", SKYBORNE, P.turak, P.avatar, { 98340, 98341, 98404, 98738, 98362 }))

-- Skyborne Bear Form (level 10): 94006 Lotheluum Starbreeze → Urs'endris; 94638 "Strength and Mercy": defeat Ur'endra in
-- the cave, back to Urs'endris, who teaches Bear Form (quest text + Warcraft Tavern; that it is spell 5487 AFGELEID).
-- Steps GEMETEN in Zygor (ZygorLevelingCommonCLASSIC.lua:1142-1344). The Skyborne Moonglade intro (94913/94914) is no
-- bear quest: its own chain "moonglade" below (1 Dec 2026).
for _, faction in ipairs({ "Alliance", "Horde" }) do
	table.insert(CHAINS.DRUID, {
		key = "bear", spell = 5487, level = 10, faction = faction, races = SKYBORNE,
		quests = {
			{ q = 94006, from = P.lotheluum, to = P.ursendris },
			{ q = 94638, from = P.ursendris, objs = { O(P.urendra, "FCQ_OBJ_URENDRA", 1) }, to = P.ursendris },
		},
	})
end
-- Skyborne Moonglade intro (level 10), 1 Dec 2026 (mh-research, Sparring 01-12 list 7 point 3). Their classic bear chain
-- (5921/5922, the Night Elf/Tauren Moonglade step) is closed to Skyborne, so they get their own way to Dendrite:
-- H (Windshaper only): 94911 "Child of Nature" Muln Earthfury → Turak, then 94913 "Moonglade" Turak → Dendrite.
-- A (High Order only): 94912 Alfina Nightgaze (or Archmage Ansirem Runeweaver 2543) → Sheldras Moontree, then 94914
-- Sheldras → Dendrite. Givers, enders, level 10 and race masks GEMETEN (Wowhead Forever, Spoken, QuestieDB, Zygor
-- Common 1624-1653 / Horde 4836-4839 / Common 1806-1809). 94912 → 94914 is in no source: AFGELEID like Horde. The quest
-- text says "I'll teach you the spell … Use the spell Teleport: Moonglade", so the chain ends once 18960 is known
-- (that the quest teaches it = AFGELEID). Coordinates: Zygor; Sheldras = Wowhead tooltip 36.0,67.2 (Zygor's two values
-- disagree; the 35.86,67.36 one is 0.2 away).
P.muln = { npc = "Muln Earthfury", id = 259118, m = 1412, x = 33.41, y = 22.57 }
P.alfina = { npc = "Alfina Nightgaze", id = 270459, m = 1416, x = 11.71, y = 56.53 }
P.sheldras = { npc = "Sheldras Moontree", id = 5504, m = 1453, x = 35.86, y = 67.36 }
table.insert(CHAINS.DRUID, { key = "moonglade", spell = 18960, untilDone = true, level = 10, faction = "Horde", races = SKYBORNE, quests = {
	{ q = 94911, from = P.muln, to = P.turak },
	{ q = 94913, from = P.turak, to = P.dendrite },
} })
table.insert(CHAINS.DRUID, { key = "moonglade", spell = 18960, untilDone = true, level = 10, faction = "Alliance", races = SKYBORNE, quests = {
	{ q = 94912, from = P.alfina, to = P.sheldras },
	{ q = 94914, from = P.sheldras, to = P.dendrite },
} })
table.insert(CHAINS.DRUID, Torwa("Alliance", P.mathrengyl))
table.insert(CHAINS.DRUID, Torwa("Horde", P.turak))

--[[ Warlock (17 Nov 2026, Bouwchat 17-11, stap 3). All facts: docs/forever/WARLOCK_CLASSQUESTS_2026-11-17.md (mh-research):
	Zygor Forever "Warlock Class Quests", the Spoken addon, wago DB2 1.60.1.70938, Wowhead Forever tooltips, gidsen.
	NOT copied from Zygor (three Zygor mistakes, GEMETEN): the felhunter binding is 1795 (Zygor says 1471, the Undercity
	voidwalker), the Horde hand-in at Jorah is 1801 (Zygor 1758), Demisette gives 4488 and Briarthorn 4487.
	Not in Zygor, built from Wowhead + Spoken + guides: the Undercity succubus (1472-1476-1474) and the incubus (Forever).
	AFGELEID: incubus = spell 713; 65602 is given by Takar; Orc/Troll take the Orgrimmar routes (the Wowhead record says
	"Orc, Undead" for most of them, the guides say trolls walk Orgrimmar); the Dreadsteed order below (a choice; the
	guides take 7623 early, then the arrow jumps to Banehollow while 7626-7628 are still open: still a valid place).
	No Skyborne warlock (DB2 CharBaseInfo). CORRECTED 17 Nov 2026 (Fable check, Sparring 17-11): Inferno 1122 IS a quest
	reward (7603, built below as WlInferno) and Ritual of Doom 18540 too (7583 "Suppression", after 7581/7582, Daio the
	Decrepit: NOT built yet, givers and places not measured). Not built: An Imp's Request (8419-8422). Coordinates: Zygor (trainers too, since 22 Nov 2026),
	else Wowhead/Questie pins; Stormwind uses the 39.x set (the 25.x Wowhead set is another map space). ]]
local WL_P = {
	drusilla = { npc = "Drusilla La Salle", id = 459, m = 1429, x = 49.87, y = 42.65, z = true },
	alamar = { npc = "Alamar Grimm", id = 460, m = 1426, x = 28.59, y = 66.23, z = true },
	ruzan = { npc = "Ruzan", id = 5765, m = 1411, x = 42.59, y = 69.00 },
	venya = { npc = "Venya Marthand", id = 5667, m = 1420, x = 30.98, y = 66.41 },
	remen = { npc = "Remen Marcot", id = 6121, m = 1429, x = 44.49, y = 66.27 },
	lago = { npc = "Lago Blackwrench", id = 6120, m = 1455, x = 47.63, y = 9.26 },
	gakin = { npc = "Gakin the Darkbinder", id = 6122, m = 1453, x = 39.22, y = 85.23 },
	ophek = { npc = "Ophek", id = 3294, m = 1411, x = 54.37, y = 41.29 },
	ganrul = { npc = "Gan'rul Bloodeye", id = 5875, m = 1454, x = 48.24, y = 45.29 },
	ageron = { npc = "Ageron Kargal", id = 5724, m = 1420, x = 61.62, y = 52.67 },
	carendin = { npc = "Carendin Halgar", id = 5675, m = 1458, x = 85.04, y = 26.01 },
	takar = { npc = "Takar the Seer", id = 6244, m = 1413, x = 49.31, y = 57.10 },
	cazul = { npc = "Cazul", id = 5909, m = 1454, x = 47.06, y = 46.48 },
	zankaja = { npc = "Zankaja", id = 5910, m = 1454, x = 37.03, y = 59.45 },
	gazrog = { npc = "Gazrog", id = 3464, m = 1413, x = 51.93, y = 30.32 },
	kenzigla = { npc = "Ken'zigla", id = 4197, m = 1442, x = 73.25, y = 95.12 },
	logmar = { npc = "Grunt Logmar", id = 5911, m = 1413, x = 44.62, y = 59.27 },
	dogran = { npc = "Grunt Dogran", id = 5908, m = 1413, x = 43.31, y = 47.89 },
	magar = { npc = "Magar", id = 3363, m = 1454, x = 63.7, y = 49.9 },
	godrick = { npc = "Godrick Farsan", id = 5693, m = 1458, x = 84.81, y = 14.83 },
	strahad = { npc = "Strahad Farsan", id = 6251, m = 1413, x = 62.63, y = 35.50 },
	krom = { npc = "Krom Stoutarm", id = 6294, m = 1455, x = 74.21, y = 9.42 },
	jorah = { npc = "Jorah Annison", id = 6293, m = 1458, x = 75.91, y = 37.87 },
	demisette = { npc = "Demisette Cloyce", id = 461, m = 1453, x = 39.24, y = 84.96, z = true },
	briarthorn = { npc = "Briarthorn", id = 5172, m = 1455, x = 50.35, y = 5.66, z = true },
	zevrost = { npc = "Zevrost", id = 3326, m = 1454, x = 48.46, y = 45.40, z = true },
	kaal = { npc = "Kaal Soulreaper", id = 4563, m = 1458, x = 86.21, y = 15.93, z = true },
	spackle = { npc = "Spackle Thornberry", id = 5520, m = 1453, x = 39.53, y = 84.53, z = true },
	jubahl = { npc = "Jubahl Corpseseeker", id = 6382, m = 1455, x = 52.69, y = 6.07, z = true },
	kurgul = { npc = "Kurgul", id = 5815, m = 1454, x = 47.52, y = 46.72, z = true },
	martha = { npc = "Martha Strain", id = 5753, m = 1458, x = 85.70, y = 16.08, z = true },
	morzul = { npc = "Mor'zul Bloodbringer", id = 14436, m = 1428, x = 12.69, y = 31.64 },
	gorzeeki = { npc = "Gorzeeki Wildeyes", id = 14437, m = 1428, x = 12.43, y = 31.63 },
	banehollow = { npc = "Lord Banehollow", id = 9516, m = 1448, x = 35.93, y = 44.41 },
	-- npc + id (Fable check, 18 Nov 2026): without a name the gold line said "you pay it at Felwood". GEMETEN WH-F 14522.
	urdan = { npc = "Ur'dan", id = 14522, m = 1448, x = 36.17, y = 44.46 },
	-- Inferno chain (facts file §7a/§8, Zygor A).
	niby = { npc = "Niby the Almighty", id = 14469, m = 1448, x = 41.38, y = 44.86 },
	impsy = { npc = "Impsy", id = 14470, m = 1448, x = 41.36, y = 45.02 },
	essAzshara = { m = 1447, x = 52.03, y = 18.65 },
	essJaedenar = { m = 1448, x = 36.25, y = 55.94 },
	essBlasted = { m = 1419, x = 61.32, y = 54.18 },
	kroshius = { m = 1448, x = 45.73, y = 34.81 },
	-- The spirit has no spawn on Wowhead; the arrow points at the Dire Maul West door (ZH 25438, AFGELEID).
	dreadsteedSpirit = { npc = "Dreadsteed Spirit", id = 14504, m = 1444, x = 60.32, y = 30.16 },
	-- Objective places (no NPC).
	circleSW = { m = 1453, x = 39.11, y = 84.37 },
	circleOrg = { m = 1454, x = 49.44, y = 50.02 },
	circleUC = { m = 1458, x = 86.62, y = 27.10 },
	circleRatchet = { m = 1413, x = 62.60, y = 35.28 },
	stolenBooks = { m = 1429, x = 56.71, y = 43.95 },
	featherCharms = { m = 1426, x = 28.73, y = 82.58 },
	familiars = { m = 1411, x = 45.34, y = 56.36 },
	rattlecage = { m = 1420, x = 32.73, y = 60.10 },
	surena = { m = 1429, x = 71.02, y = 80.78 },
	verga = { m = 1411, x = 51.62, y = 9.74 },
	grimoire = { m = 1420, x = 51.06, y = 67.57 },
	heartswood = { m = 1440, x = 31.49, y = 31.45 },
	figurine = { m = 1440, x = 26.6, y = 22.0 },
	scarf = { m = 1440, x = 64.0, y = 79.0 },
	dalin = { m = 1421, x = 44.4, y = 83.4 },
	corma = { m = 1437, x = 50.0, y = 12.8 },
	avelina = { m = 1421, x = 63.5, y = 65.3 },
	isaac = { m = 1413, x = 61.8, y = 38.5 },
	moldyTome = { m = 1424, x = 27.78, y = 72.78 },
	manuscript = { m = 1441, x = 43.43, y = 32.69 },
	rods = { m = 1437, x = 45.09, y = 43.08 },
	owlbeasts = { m = 1452, x = 63.65, y = 16.33 },
	ulathek = { m = 1448, x = 40.77, y = 48.42 },
}

local HUM, GNO = { Human = true }, { Gnome = true }
local ORCTROLL, UD = { Orc = true, Troll = true }, { Scourge = true }
-- Warlock 20/30/40 (succubus, incubus, felhunter, felsteed). On 17 Nov 2026 the Wowhead Forever record listed only
-- Orc + Undead, so a troll was left out. CHANGED 1 Dec 2026 (mh-research, Sparring 01-12 list 7 point 2): Wowhead Forever
-- now says "Orc, Undead, Troll" on 1507-1513/1515, 65601/65604/65610, 2996, 3001, 1801/1803/1805 and 3631, and 1507's
-- change log reads "Updated … Warlock Orc, Troll, Undead" (GEMETEN). Spoken + QuestieDB: whole Horde; Zygor: only "if
-- Warlock". No troll-only variant exists past level 1 (98575). Not seen in game by a troll: TESTLIJST 1 dec.
local WL_ORC = ORCTROLL
local W = WL_P

local function WlVoid(faction, races, first, steps)
	local quests = { first }
	for _, s in ipairs(steps) do
		quests[#quests + 1] = s
	end
	return { key = "voidwalker", spell = 697, level = 10, faction = faction, races = races, quests = quests }
end
local VOID_A = {
	{ q = 1688, from = W.gakin, objs = { O(W.surena, "FCQ_OBJ_WL_SURENA", 1) }, to = W.gakin },
	{ q = 1689, from = W.gakin, objs = { O(W.circleSW, "FCQ_OBJ_WL_BIND_VOID", 1) }, to = W.gakin },
}

local function WlFelhunter(faction, races, first, tome, tomeQ, rodsQ)
	return {
		key = "felhunter", spell = 691, level = 30, faction = faction, races = races,
		quests = {
			first,
			{ q = tomeQ[1], from = W.strahad, to = tome },
			{ q = tomeQ[2], from = tome, objs = { O(W.moldyTome, "FCQ_OBJ_WL_MOLDYTOME", 1), O(W.manuscript, "FCQ_OBJ_WL_MANUSCRIPT", 2) },
				to = tome },
			{ q = rodsQ, from = tome, objs = { O(W.rods, "FCQ_OBJ_WL_RODS", 1) }, to = W.strahad },
			{ q = 1795, from = W.strahad, objs = { O(W.circleRatchet, "FCQ_OBJ_WL_BIND_FEL", 1) }, to = W.strahad },
		},
	}
end

local function WlFelsteed(faction, races, q, alt, trainer)
	return {
		key = "felsteed", spell = 5784, level = 40, faction = faction, races = races,
		quests = {
			{ q = q, alt = alt, from = trainer, to = W.strahad },
			{ q = 4490, from = W.strahad, to = W.strahad },
		},
	}
end

-- Dreadsteed (60): 7562 from the race's demon trainer. Quests run side by side (Mor'zul gives 7626, 7627, 7628 at once;
-- 7623 can be taken early), so the chain is strict: the first quest in your log comes first, otherwise the first one
-- whose `needs` are done. The needs are AFGELEID from the Questie Forever data + warcraft.wiki (Classic data): 7630 after
-- 7626-7628, 7629 after 7625, 7631 after 7629 and 7630 (Fable check, Sparring 17-11).
local function WlDreadsteed(faction, races, starter)
	return {
		key = "dreadsteed", spell = 23161, level = 60, faction = faction, races = races, strict = true,
		quests = {
			{ q = 7562, from = starter, to = W.morzul },
			{ q = 7563, needs = { 7562 }, from = W.morzul, objs = { O(W.owlbeasts, "FCQ_OBJ_WL_BEASTBLOOD", 1) }, to = W.morzul },
			{ q = 7564, needs = { 7563 }, from = W.morzul, to = W.gorzeeki },
			{ q = 7626, needs = { 7564 }, from = W.morzul, objs = { O(nil, "FCQ_OBJ_WL_ELIXIR", 1) }, to = W.gorzeeki },
			{ q = 7627, needs = { 7564 }, from = W.morzul, objs = { O(nil, "FCQ_OBJ_WL_SHARDS", 1), O(nil, "FCQ_OBJ_WL_IRONORE", 2) },
				to = W.gorzeeki },
			{ q = 7628, needs = { 7564 }, from = W.morzul, objs = { O(nil, "FCQ_OBJ_WL_DRAGONSCALE", 1) }, to = W.gorzeeki },
			{ q = 7630, needs = { 7626, 7627, 7628 }, from = W.gorzeeki, objs = { O(nil, "FCQ_OBJ_WL_ARCANITE", 1) }, to = W.gorzeeki },
			-- 7623: "Purchase Shadowy Potions from Gorzeeki … to travel through Jaedenar" (Wowhead Forever, GEMETEN); item
			-- 18802, DB2 BuyPrice 6 gold with VendorStackCount 3 (= 6 gold for 3, AFGELEID; warcraft.wiki "Buys 3").
			-- How many: NOT measured. Only said in the Burning Steppes (onlyMap), where you can buy them: elsewhere an empty
			-- bag may mean used up. The 150 gold for 7625's Stardust goes along from here too (second check, 18 Nov: 7625 is
			-- handed out next to Ur'dan, so a check there comes when the trip is already made).
			{ q = 7623, needs = { 7564 }, from = W.gorzeeki, to = W.banehollow,
				pre = { { items = { 18802 }, place = W.gorzeeki, textKey = "FCQ_PRE_WL_POTION", onlyMap = 1428 },
					{ gold = 1500000, unlessItem = 18687, at = W.urdan } } },
			{ q = 7624, needs = { 7623 }, from = W.banehollow, objs = { O(W.ulathek, "FCQ_OBJ_WL_ULATHEK", 1) }, to = W.banehollow,
				-- 1 Jan 2027 (R3): you leave Jaedenar for the gold, so the potions are asked again here and at 7625.
				pre = { { items = { 18802 }, place = W.gorzeeki, textKey = "FCQ_PRE_WL_POTION", onlyMap = 1428 },
					{ gold = 1500000, unlessItem = 18687, at = W.urdan } } },
			-- 7625: Xorothian Stardust 18687, DB2 BuyPrice 150 gold (that Ur'dan asks exactly that = AFGELEID).
			-- With the Stardust in your bags you are done in Jaedenar: no potions needed (18687 counts as enough).
			{ q = 7625, needs = { 7624 }, from = W.banehollow, objs = { O(W.urdan, "FCQ_OBJ_WL_STARDUST", 1) }, to = W.gorzeeki,
				pre = { { items = { 18802, 18687 }, place = W.gorzeeki, textKey = "FCQ_PRE_WL_POTION", onlyMap = 1428 },
					{ gold = 1500000, unlessItem = 18687, at = W.urdan } } },
			{ q = 7629, needs = { 7625 }, from = W.gorzeeki, objs = { O(nil, "FCQ_OBJ_WL_IMPJAR", 1) }, to = W.gorzeeki },
			-- Objective 1 = defeat the Xorothian Dreadsteed (14502): AFGELEID (the tooltip shows no objective).
			-- 7631: the ritual needs J'eevee's Jar 18663, Black Lodestone 18629 and Xorothian Glyphs 18670 from Gorzeeki
			-- (DB2 BuyPrice 150 + 50 + 50 gold, GEMETEN; second check 18 Nov 2026). All three; only said in the Burning Steppes.
			{ q = 7631, needs = { 7629, 7630 }, from = W.morzul, objs = { O(W.dreadsteedSpirit, "FCQ_OBJ_WL_RITUAL", 1) },
				to = W.dreadsteedSpirit,
				pre = { { allItems = { 18663, 18629, 18670 }, place = W.gorzeeki, textKey = "FCQ_PRE_WL_RITUAL", onlyMap = 1428 } } },
		},
	}
end

-- Inferno 1122 (50): reward of 7603 Kroshius' Infernal Core (Wowhead Forever 7603, Fable check 17 Nov 2026). Chain
-- 7601 → 7602 → 7603 from Niby and Impsy in Felwood (facts file §7a, Zygor A 24083-24190). The quest also gives the
-- Shard of the Green Flame. Same for both factions.
local function WlInferno(faction)
	return {
		key = "inferno", spell = 1122, level = 50, faction = faction,
		quests = {
			{ q = 7601, from = W.niby, to = W.impsy },
			{ q = 7602, from = W.impsy, objs = {
				O(W.essAzshara, "FCQ_OBJ_WL_ESS_AZSHARA", 1),
				O(W.essJaedenar, "FCQ_OBJ_WL_ESS_JAEDENAR", 2),
				O(W.essBlasted, "FCQ_OBJ_WL_ESS_PORTAL", 3),
			}, to = W.impsy },
			{ q = 7603, from = W.impsy, objs = { O(W.kroshius, "FCQ_OBJ_WL_KROSHIUS", 1) }, to = W.niby },
		},
	}
end

CHAINS.WARLOCK = {
	-- Imp (1): the first class quest teaches it in Forever (Wowhead Forever record, GEMETEN for 1598/1485).
	{ key = "imp", spell = 688, level = 1, faction = "Alliance", races = HUM, quests = {
		{ q = 1598, from = W.drusilla, objs = { O(W.stolenBooks, "FCQ_OBJ_WL_POWERSVOID", 1) }, to = W.drusilla } } },
	{ key = "imp", spell = 688, level = 1, faction = "Alliance", races = GNO, quests = {
		{ q = 1599, from = W.alamar, objs = { O(W.featherCharms, "FCQ_OBJ_WL_FEATHERCHARM", 1) }, to = W.alamar } } },
	{ key = "imp", spell = 688, level = 1, faction = "Horde", races = ORCTROLL, quests = {
		{ q = 1485, from = W.ruzan, objs = { O(W.familiars, "FCQ_OBJ_WL_FAMILIARHEAD", 1) }, to = W.ruzan } } },
	{ key = "imp", spell = 688, level = 1, faction = "Horde", races = UD, quests = {
		{ q = 1470, from = W.venya, objs = { O(W.rattlecage, "FCQ_OBJ_WL_RATTLESKULL", 1) }, to = W.venya } } },
	-- Voidwalker (10)
	WlVoid("Alliance", HUM, { q = 1685, from = W.remen, to = W.gakin }, VOID_A),
	WlVoid("Alliance", GNO, { q = 1715, from = W.lago, to = W.gakin }, VOID_A),
	WlVoid("Horde", ORCTROLL, { q = 1506, from = W.ophek, to = W.ganrul }, {
		{ q = 1501, from = W.ganrul, objs = { O(W.verga, "FCQ_OBJ_WL_VERGA", 1) }, to = W.ganrul },
		{ q = 1504, from = W.ganrul, objs = { O(W.circleOrg, "FCQ_OBJ_WL_BIND_VOID", 1) }, to = W.ganrul },
	}),
	WlVoid("Horde", UD, { q = 1478, from = W.ageron, to = W.carendin }, {
		{ q = 1473, from = W.carendin, objs = { O(W.grimoire, "FCQ_OBJ_WL_GRIMOIRE", 1) }, to = W.carendin },
		{ q = 1471, from = W.carendin, objs = { O(W.circleUC, "FCQ_OBJ_WL_BIND_VOID", 1) }, to = W.carendin },
	}),
	-- Succubus and Incubus (20): the same first quest; you can do both.
	{ key = "succubus", spell = 712, level = 20, faction = "Alliance", quests = {
		{ q = 1716, from = W.gakin, to = W.takar },
		{ q = 1738, from = W.takar, objs = { O(W.heartswood, "FCQ_OBJ_WL_HEARTSWOOD", 1) }, to = W.gakin },
		{ q = 1739, from = W.gakin, objs = { O(W.circleSW, "FCQ_OBJ_WL_BIND_SUCC", 1) }, to = W.gakin } } },
	{ key = "incubus", spell = 713, level = 20, faction = "Alliance", quests = {
		{ q = 1716, from = W.gakin, to = W.takar },
		{ q = 65602, from = W.takar, objs = { O(W.figurine, "FCQ_OBJ_WL_FIGURINE", 1) }, to = W.gakin },
		{ q = 65603, from = W.gakin, objs = { O(W.circleSW, "FCQ_OBJ_WL_BIND_INC", 1) }, to = W.gakin } } },
	{ key = "succubus", spell = 712, level = 20, faction = "Horde", races = WL_ORC, quests = {
		{ q = 1507, from = W.ganrul, to = W.cazul },
		{ q = 1508, from = W.cazul, to = W.zankaja },
		{ q = 1509, from = W.zankaja, to = W.gazrog },
		{ q = 1510, from = W.gazrog, to = W.kenzigla },
		{ q = 1511, from = W.kenzigla, to = W.logmar },
		{ q = 1515, from = W.logmar, to = W.dogran },
		{ q = 1512, from = W.dogran, to = W.ganrul },
		{ q = 1513, from = W.ganrul, objs = { O(W.circleOrg, "FCQ_OBJ_WL_BIND_SUCC", 1) }, to = W.ganrul } } },
	{ key = "incubus", spell = 713, level = 20, faction = "Horde", races = WL_ORC, quests = {
		{ q = 1507, from = W.ganrul, to = W.cazul },
		{ q = 65601, from = W.cazul, to = W.magar },
		{ q = 65610, from = W.magar, objs = { O(W.scarf, "FCQ_OBJ_WL_SCARF", 1) }, to = W.ganrul },
		{ q = 65604, from = W.ganrul, objs = { O(W.circleOrg, "FCQ_OBJ_WL_BIND_INC", 1) }, to = W.ganrul } } },
	{ key = "succubus", spell = 712, level = 20, faction = "Horde", races = UD, quests = {
		{ q = 1472, from = W.carendin, to = W.godrick },
		{ q = 1476, from = W.godrick, objs = { O(W.dalin, "FCQ_OBJ_WL_DALIN", 1), O(W.corma, "FCQ_OBJ_WL_CORMA", 2) }, to = W.carendin },
		{ q = 1474, from = W.carendin, objs = { O(W.circleUC, "FCQ_OBJ_WL_BIND_SUCC", 1) }, to = W.carendin } } },
	{ key = "incubus", spell = 713, level = 20, faction = "Horde", races = UD, quests = {
		{ q = 1472, from = W.carendin, to = W.godrick },
		{ q = 65593, from = W.godrick, objs = { O(W.avelina, "FCQ_OBJ_WL_AVELINA", 1), O(W.isaac, "FCQ_OBJ_WL_ISAAC", 2) }, to = W.carendin },
		{ q = 65597, from = W.carendin, objs = { O(W.circleUC, "FCQ_OBJ_WL_BIND_INC", 1) }, to = W.carendin } } },
	-- Felhunter (30): 2996 and 3001 exclude each other, so each is the other's alt.
	WlFelhunter("Alliance", nil, { q = 1798, from = W.gakin, to = W.strahad }, W.krom, { 1758, 1802 }, 1804),
	WlFelhunter("Horde", WL_ORC, { q = 2996, alt = { 3001 }, from = W.ganrul, to = W.strahad }, W.jorah, { 1801, 1803 }, 1805),
	WlFelhunter("Horde", UD, { q = 3001, alt = { 2996 }, from = W.carendin, to = W.strahad }, W.jorah, { 1801, 1803 }, 1805),
	-- Felsteed (40): one starter per race (they exclude each other), then 4490 at Strahad. In Forever the Felsteed is also
	-- a collection mount: whether the spell check sees it = NOT measured; the chain also ends once 4490 is done.
	WlFelsteed("Alliance", HUM, 4488, { 4487 }, W.demisette),
	WlFelsteed("Alliance", GNO, 4487, { 4488 }, W.briarthorn),
	WlFelsteed("Horde", WL_ORC, 3631, { 4489 }, W.zevrost),
	WlFelsteed("Horde", UD, 4489, { 3631 }, W.kaal),
	-- Inferno (50)
	WlInferno("Alliance"),
	WlInferno("Horde"),
	-- Dreadsteed (60)
	WlDreadsteed("Alliance", HUM, W.spackle),
	WlDreadsteed("Alliance", GNO, W.jubahl),
	WlDreadsteed("Horde", ORCTROLL, W.kurgul),
	WlDreadsteed("Horde", UD, W.martha),
}

--[[ Warrior (17 Nov 2026, Bouwchat 17-11). All facts: docs/forever/WARRIOR_CLASSQUESTS_2026-11-17.md (mh-research):
	Zygor Forever "Warrior Class Quests" + Common (Skyborne), Spoken, wago DB2 1.60.1.70938 (teach spells GEMETEN: 8121
	"Path of Defense" = 71 + 7386 + 355, 8616 "Path of the Berserker" = 2458 + 20252), Wowhead Forever, HandyNotes.
	AFGELEID: Taunt/Sunder come with the level 10 quest and Intercept with 1719 (Wowhead shows only the first spell);
	Skyborne 94003 = Defensive Stance GEMETEN, Taunt/Sunder for Skyborne NOT measured; which race walks which level 10
	route (every route is open to the whole faction; the split by starting zone is Zygor's). 1719 has no objective
	index on purpose (Wowhead and Zygor disagree): its step waits until the client says the quest is complete.
	Zygor mistakes not copied: 1821 sword /1 (not built), 1719 order, Sunken Temple |q 9053 in the Alliance guide (= 8425).
	Not built yet: the level 10 weapon and level 20 armour follow-ups (places of most materials unknown). ]]
local WR_P = {
	lyria = { npc = "Lyria Du Lac", id = 913, m = 1429, x = 41.08, y = 65.77, z = true },
	harry = { npc = "Harry Burlguard", id = 6089, m = 1453, x = 77.13, y = 53.27 },
	bartleby = { npc = "Bartleby", id = 6090, m = 1453, x = 76.80, y = 53.20 },
	granis = { npc = "Granis Swiftaxe", id = 1229, m = 1426, x = 47.36, y = 52.65, z = true },
	muren = { npc = "Muren Stormpike", id = 6114, m = 1455, x = 70.78, y = 90.27 },
	kyra = { npc = "Kyra Windblade", id = 3598, m = 1438, x = 56.22, y = 59.20, z = true },
	elanaria = { npc = "Elanaria", id = 4088, m = 1457, x = 57.29, y = 34.61 },
	tarshaw = { npc = "Tarshaw Jaggedscar", id = 3169, m = 1411, x = 54.19, y = 42.47, z = true },
	krang = { npc = "Krang Stonehoof", id = 3063, m = 1412, x = 48.35, y = 63.74, z = true },
	uzzek = { npc = "Uzzek", id = 5810, m = 1413, x = 61.38, y = 21.11 },
	austil = { npc = "Austil de Mon", id = 2131, m = 1420, x = 61.86, y = 52.54, z = true },
	dillinger = { npc = "Deathguard Dillinger", id = 1496, m = 1420, x = 58.20, y = 51.45 },
	seena = { npc = "Seena Skybreaker", id = 252377, m = 2521, x = 59.89, y = 72.86, z = true },
	wushen = { npc = "Wu Shen", id = 5479, m = 1453, x = 80.50, y = 59.86, z = true },
	sorek = { npc = "Sorek", id = 3354, m = 1454, x = 80.39, y = 32.38, z = true },
	klannoc = { npc = "Klannoc Macleod", id = 6236, m = 1413, x = 68.62, y = 49.17 },
	bathrah = { npc = "Bath'rah the Windwatcher", id = 6176, m = 1416, x = 80.50, y = 66.92 },
	fallenHero = { npc = "Fallen Hero of the Horde", id = 7572, m = 1435, x = 34.29, y = 66.15 },
	-- Objective places (no NPC), Zygor.
	vejrek = { m = 1426, x = 27.83, y = 57.95 },
	vorlus = { m = 1438, x = 47.26, y = 63.52 },
	lizards = { m = 1411, x = 39.27, y = 28.29 },
	-- The Mausoleum Trigger (skull stone, object 104593/706178, Wowhead Forever; Fable check 17 Nov). Zygor said "Doors".
	ulag = { m = 1420, x = 59.2, y = 48.6 },
	zaal = { m = 2521, x = 56.61, y = 50.37 },
	grate = { m = 1413, x = 68.61, y = 48.72 },
	tusks = { m = 1434, x = 25.85, y = 11.25 },
	charmBurning = { m = 1417, x = 26.60, y = 31.80 },
	charmThundering = { m = 1417, x = 52.60, y = 52.20 },
	charmCresting = { m = 1417, x = 68.00, y = 30.00 },
	cauldron = { m = 1416, x = 79.31, y = 66.81 },
	cyclonian = { m = 1416, x = 80.57, y = 62.56 },
	helboar = { m = 1419, x = 51.34, y = 53.45 },
	shadowsworn = { m = 1419, x = 65.17, y = 32.83 },
}
local R = WR_P
local DWGN, NELF, TAUREN = { Dwarf = true, Gnome = true }, { NightElf = true }, { Tauren = true }

local function WrDefense(faction, races, quests)
	return { key = "defensive", spell = 71, level = 10, faction = faction, races = races, quests = quests }
end
local function WrUzzek(races, starter)
	return WrDefense("Horde", races, {
		{ q = 1505, from = starter, to = R.uzzek },
		{ q = 1498, from = R.uzzek, objs = { O(R.lizards, "FCQ_OBJ_WR_SCALES", 1) }, to = R.uzzek },
	})
end

CHAINS.WARRIOR = {
	WrDefense("Alliance", HUM, {
		{ q = 1638, from = R.lyria, to = R.harry },
		{ q = 1639, from = R.harry, to = R.bartleby },
		{ q = 1640, from = R.bartleby, objs = { O(R.bartleby, "FCQ_OBJ_WR_BEATBARTLEBY", 1) }, to = R.bartleby },
		{ q = 1665, from = R.bartleby, to = R.harry },
	}),
	WrDefense("Alliance", DWGN, {
		{ q = 1679, from = R.granis, to = R.muren },
		{ q = 1678, from = R.muren, objs = { O(R.vejrek, "FCQ_OBJ_WR_VEJREK", nil, { 6799 }) }, to = R.muren },
	}),
	WrDefense("Alliance", NELF, {
		{ q = 1684, from = R.kyra, to = R.elanaria },
		{ q = 1683, from = R.elanaria, objs = { O(R.vorlus, "FCQ_OBJ_WR_VORLUS", nil, { 6805 }) }, to = R.elanaria },
	}),
	WrUzzek(ORCTROLL, R.tarshaw),
	WrUzzek(TAUREN, R.krang),
	WrDefense("Horde", UD, {
		{ q = 1818, from = R.austil, to = R.dillinger },
		{ q = 1819, from = R.dillinger, objs = { O(R.ulag, "FCQ_OBJ_WR_ULAG", 1) }, to = R.dillinger },
	}),
}
for _, faction in ipairs({ "Alliance", "Horde" }) do
	local trainer = faction == "Alliance" and R.wushen or R.sorek
	table.insert(CHAINS.WARRIOR, WrDefense(faction, SKYBORNE, {
		{ q = 94003, from = R.seena, objs = { O(R.zaal, "FCQ_OBJ_WR_ZAAL", nil, { 263993 }) }, to = R.seena },
	}))
	table.insert(CHAINS.WARRIOR, { key = "berserker", spell = 2458, level = 30, faction = faction, quests = {
		{ q = 1718, from = trainer, to = R.klannoc },
		{ q = 1719, from = R.klannoc, objs = { O(R.grate, "FCQ_OBJ_WR_AFFRAY") }, to = R.klannoc },
	} })
	-- Item chain: opens after 1719 (Spoken prev, GEMETEN). Cyclonian is a level 40 elite. The three charms are quest
	-- 1714 at the cauldron (an object, not an NPC): asked inside 1712; one charm in your bags counts as done (a limit).
	table.insert(CHAINS.WARRIOR, { key = "whirlwind", nameKey = "FCQ_CHAIN_WR_WHIRLWIND", level = 30, needs = 1719,
		faction = faction, quests = {
			{ q = 1791, from = R.klannoc, to = R.bathrah },
			{ q = 1712, from = R.bathrah, objs = {
				O(nil, "FCQ_OBJ_WR_LIFEROOT", 1),
				O(R.tusks, "FCQ_OBJ_WR_TUSKS", 2),
				-- 8 of each charm (Wowhead Forever 1714), or the Essence of the Exile 6851 once the cauldron made it.
				O(R.charmBurning, "FCQ_OBJ_WR_CHARM_BURNING", nil, { 4479, 6851 }, 8),
				O(R.charmThundering, "FCQ_OBJ_WR_CHARM_THUNDERING", nil, { 4480, 6851 }, 8),
				O(R.charmCresting, "FCQ_OBJ_WR_CHARM_CRESTING", nil, { 4481, 6851 }, 8),
				O(R.cauldron, "FCQ_OBJ_WR_ESSENCE", 3),
			}, to = R.bathrah },
			{ q = 1713, from = R.bathrah, objs = { O(R.cyclonian, "FCQ_OBJ_WR_CYCLONIAN", nil, { 6894 }) }, to = R.bathrah },
			{ q = 1792, from = R.bathrah, to = R.bathrah },
		} })
	table.insert(CHAINS.WARRIOR, { key = "fallenhero", nameKey = "FCQ_CHAIN_WR_FALLENHERO", level = 50, faction = faction,
		quests = {
			{ q = 8417, from = trainer, to = R.fallenHero },
			{ q = 8423, from = R.fallenHero, objs = { O(R.helboar, "FCQ_OBJ_WR_HELBOAR", 1) }, to = R.fallenHero },
			{ q = 8424, from = R.fallenHero, objs = {
				O(R.shadowsworn, "FCQ_OBJ_WR_ADEPT", 1),
				O(R.shadowsworn, "FCQ_OBJ_WR_CULTIST", 2),
				O(R.shadowsworn, "FCQ_OBJ_WR_THUG", 3),
			}, to = R.fallenHero },
			{ q = 8425, from = R.fallenHero, objs = {
				O(P.sunken, "FCQ_OBJ_WR_FEATHER_AMBER", 1),
				O(P.sunken, "FCQ_OBJ_WR_FEATHER_BLUE", 2),
				O(P.sunken, "FCQ_OBJ_WR_FEATHER_GREEN", 3),
			}, to = R.fallenHero },
		} })
end

--[[ Hunter (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Fable after Rob's "ja" via Sparring 17-11). All
	facts: docs/forever/HUNTER_CLASSQUESTS_2026-11-17.md: Zygor Forever "Hunter Class Quests" + the leveling guides
	(Human, Skyborne), Spoken, wago DB2 1.60.1.70938, Wowhead Forever, HandyNotes.
	GEMETEN: teach spell 1579 = Tame Beast 1515 + Call Pet 883 + Dismiss Pet 2641; 5300 = Beast Training 5149 + Feed Pet
	6991 + Revive Pet 982 (DB2); Wowhead shows "You will learn" Tame Beast on the third taming quest and Beast Training on
	Training the Beast. AFGELEID: the Human quests (Wowhead: Taming Lesson 23356 / Training Lesson 23357, dummy spells)
	teach the same six; the Elwynn chain is for Humans (Spoken: every Alliance race may take it); the objective index;
	which trainer starts the level 50 chain per race (five trainers give 8151). No Gnome or Undead hunter (CharBaseInfo).
	Not built: the breadcrumb The Hunter's Path (optional), and the level 60 chain The Ancient Leaf (starts from an item).
	Zygor mistakes not copied: |q 8425 in the Horde hunter guide (= 8232), "Vartus". Trainers and the rest: Zygor (22 Nov 2026). ]]
local HU_P = {
	dazalar = { npc = "Dazalar", id = 3601, m = 1438, x = 56.68, y = 59.49, z = true },
	jocaste = { npc = "Jocaste", id = 4146, m = 1457, x = 40.38, y = 8.55, z = true },
	grif = { npc = "Grif Wildheart", id = 1231, m = 1426, x = 45.81, y = 53.04, z = true },
	belia = { npc = "Belia Thundergranite", id = 10090, m = 1455, x = 70.86, y = 85.83, z = true },
	josephine = { npc = "Josephine Carson", id = 251507, m = 1429, x = 41.15, y = 66.23, z = true },
	isaac = { npc = "Isaac Chan", id = 258930, m = 1429, x = 41.79, y = 66.37, z = true },
	thotar = { npc = "Thotar", id = 3171, m = 1411, x = 51.85, y = 43.49, z = true },
	ormak = { npc = "Ormak Grimshot", id = 3352, m = 1454, x = 66.06, y = 18.54, z = true },
	yaw = { npc = "Yaw Sharpmane", id = 3065, m = 1412, x = 46.93, y = 59.65, z = true },
	holt = { npc = "Holt Thunderhorn", id = 3039, m = 1456, x = 57.31, y = 89.76, z = true },
	quelana = { npc = "Quel'ana Quickgale", id = 252389, m = 2521, x = 59.57, y = 72.64, z = true },
	queldora = { npc = "Quel'dora Quickgale", id = 254411, m = 2521, x = 59.60, y = 72.53, z = true },
	dorion = { npc = "Dorion", id = 4205, m = 1457, x = 42.21, y = 7.26, z = true },
	olmin = { npc = "Olmin Burningbeard", id = 5116, m = 1455, x = 70.88, y = 83.61, z = true },
	ulfir = { npc = "Ulfir Ironbeard", id = 5516, m = 1453, x = 67.59, y = 35.75, z = true },
	ogtinc = { npc = "Ogtinc", id = 8405, m = 1447, x = 42.40, y = 42.62 },
	-- Where to tame (no NPC), Zygor. Azshara = UiMap 1447 (DB2).
	webwood = { m = 1438, x = 59.81, y = 59.06 },
	nightsaber = { m = 1438, x = 55.95, y = 71.98 },
	screecher = { m = 1438, x = 43.99, y = 51.16 },
	cragboar = { m = 1426, x = 48.26, y = 56.81 },
	snowleopard = { m = 1426, x = 48.68, y = 58.93 },
	iceclaw = { m = 1426, x = 49.06, y = 62.12 },
	rockhide = { m = 1429, x = 46.04, y = 77.92 },
	graywolf = { m = 1429, x = 65.73, y = 63.52 },
	forestbear = { m = 1429, x = 46.92, y = 78.34 },
	direboar = { m = 1411, x = 51.84, y = 47.23 },
	surfcrawler = { m = 1411, x = 59.01, y = 27.64 },
	scorpid = { m = 1411, x = 45.21, y = 45.77 },
	plainstrider = { m = 1412, x = 43.58, y = 56.46 },
	stalker = { m = 1412, x = 45.81, y = 54.16 },
	swoop = { m = 1412, x = 45.81, y = 54.16 },
	windsong = { m = 2521, x = 53.72, y = 77.80 },
	galestrider = { m = 2521, x = 57.30, y = 71.27 },
	vuldren = { m = 2521, x = 56.63, y = 67.74 },
	coursers = { m = 1447, x = 49.47, y = 17.62 },
	wavethrashers = { m = 1447, x = 52.61, y = 41.87 },
}
local H = HU_P

-- Three times Taming the Beast at one trainer: the Taming Rod is in your bags, objective 1 = tame the beast.
-- t = { { quest id, place, textKey }, ... }
local function HuTame(faction, races, trainer, t)
	local quests = {}
	for i, s in ipairs(t) do
		quests[i] = { q = s[1], from = trainer, objs = { O(s[2], s[3], 1) }, to = trainer }
	end
	return { key = "tame", spell = 1515, level = 10, faction = faction, races = races, quests = quests }
end
-- Training the Beast: opens after the third taming quest (Spoken prev, GEMETEN).
local function HuTrain(faction, races, q, needs, trainer, petTrainer)
	return { key = "training", spell = 5149, level = 10, needs = needs, faction = faction, races = races,
		quests = { { q = q, from = trainer, to = petTrainer } } }
end
-- The Hunter's Charm (level 50): an item chain. Any of the five trainers gives 8151 (Spoken).
local function HuCharm(faction, races, trainer)
	return { key = "charm", nameKey = "FCQ_CHAIN_HU_CHARM", level = 50, faction = faction, races = races, quests = {
		{ q = 8151, from = trainer, to = H.ogtinc },
		{ q = 8153, from = H.ogtinc, objs = { O(H.coursers, "FCQ_OBJ_HU_ANTLERS", 1) }, to = H.ogtinc },
		{ q = 8231, from = H.ogtinc, objs = { O(H.wavethrashers, "FCQ_OBJ_HU_SCALES", 1) }, to = H.ogtinc },
		{ q = 8232, from = H.ogtinc, objs = { O(P.sunken, "FCQ_OBJ_HU_MORPHAZ", 1) }, to = H.ogtinc },
	} }
end

CHAINS.HUNTER = {
	HuTame("Alliance", NELF, H.dazalar, {
		{ 6063, H.webwood, "FCQ_OBJ_HU_WEBWOOD" },
		{ 6101, H.nightsaber, "FCQ_OBJ_HU_NIGHTSABER" },
		{ 6102, H.screecher, "FCQ_OBJ_HU_SCREECHER" },
	}),
	HuTrain("Alliance", NELF, 6103, 6102, H.dazalar, H.jocaste),
	-- DWGN: there is no Gnome hunter (CharBaseInfo), so the extra race does nothing.
	HuTame("Alliance", DWGN, H.grif, {
		{ 6064, H.cragboar, "FCQ_OBJ_HU_CRAGBOAR" },
		{ 6084, H.snowleopard, "FCQ_OBJ_HU_SNOWLEOPARD" },
		{ 6085, H.iceclaw, "FCQ_OBJ_HU_ICECLAW" },
	}),
	HuTrain("Alliance", DWGN, 6086, 6085, H.grif, H.belia),
	-- Human: NEW in Forever. Wowhead shows Taming Lesson / Training Lesson; the same spells AFGELEID.
	HuTame("Alliance", HUM, H.josephine, {
		{ 94792, H.rockhide, "FCQ_OBJ_HU_ROCKHIDE" },
		{ 94863, H.graywolf, "FCQ_OBJ_HU_GRAYWOLF" },
		{ 94864, H.forestbear, "FCQ_OBJ_HU_FORESTBEAR" },
	}),
	HuTrain("Alliance", HUM, 94793, 94864, H.josephine, H.isaac),
	-- Orc/Troll: mind the order 6062, 6083, 6082.
	HuTame("Horde", ORCTROLL, H.thotar, {
		{ 6062, H.direboar, "FCQ_OBJ_HU_DIREBOAR" },
		{ 6083, H.surfcrawler, "FCQ_OBJ_HU_SURFCRAWLER" },
		{ 6082, H.scorpid, "FCQ_OBJ_HU_SCORPID" },
	}),
	HuTrain("Horde", ORCTROLL, 6081, 6082, H.thotar, H.ormak),
	HuTame("Horde", TAUREN, H.yaw, {
		{ 6061, H.plainstrider, "FCQ_OBJ_HU_PLAINSTRIDER" },
		{ 6087, H.stalker, "FCQ_OBJ_HU_STALKER" },
		{ 6088, H.swoop, "FCQ_OBJ_HU_SWOOP" },
	}),
	HuTrain("Horde", TAUREN, 6089, 6088, H.yaw, H.holt),
}
for _, faction in ipairs({ "Alliance", "Horde" }) do
	-- Skyborne: NEW in Forever, the same quests for both factions (Zephras Isle).
	table.insert(CHAINS.HUNTER, HuTame(faction, SKYBORNE, H.quelana, {
		{ 94978, H.windsong, "FCQ_OBJ_HU_WINDSONG" },
		{ 94979, H.galestrider, "FCQ_OBJ_HU_GALESTRIDER" },
		{ 94013, H.vuldren, "FCQ_OBJ_HU_VULDREN" },
	}))
	table.insert(CHAINS.HUNTER, HuTrain(faction, SKYBORNE, 94050, 94013, H.quelana, H.queldora))
end
-- Level 50: the trainer per race is a choice (AFGELEID); any of them gives 8151.
for _, c in ipairs({
	{ "Alliance", HUM, H.ulfir }, { "Alliance", DWGN, H.olmin }, { "Alliance", NELF, H.dorion }, { "Alliance", SKYBORNE, H.ulfir },
	{ "Horde", ORCTROLL, H.ormak }, { "Horde", TAUREN, H.holt }, { "Horde", SKYBORNE, H.ormak },
}) do
	table.insert(CHAINS.HUNTER, HuCharm(c[1], c[2], c[3]))
end

--[[ Rogue (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Fable). All facts:
	docs/forever/ROGUE_CLASSQUESTS_2026-11-17.md: Zygor Forever (class guides + main leveling guides), Spoken, wago DB2
	1.60.1.70938 (local cache), Wowhead Forever, Icy Veins, Polestar, HandyNotes.
	Poisons 2842 comes from 2359 (Alliance) / 2480 (Horde): GEMETEN on Wowhead Forever. Pick Lock is a trainer spell.
	NEW in Forever, not in Zygor: The Horn of Xelthos (78261-78307) and The Eye of Bhossca (78676-78699); the hand-in
	quests come after a letter from C, so their step says to wait (e.wait). No Tauren rogue (CharBaseInfo).
	AFGELEID: Troll starts at 1963; Skyborne (Alliance) walks the Human route; 2379 without its pointer quest;
	level 23/30 for the two Dead Drop chains; what 8236 pays in Forever is NOT measured.
	CORRECTED 23 Nov 2026 (Rob via sparring: "Ja, 1, 2 en 3" = weetjes A; docs/forever/POLESTAR_NAKIJK_2026-11-22.md):
	the Eye waits for 78307 (R12, AllTheThings + MailTemplate 614), and both chains start after a letter from C (78261:
	MailTemplate 612, R11; 78676: at 30 in a capital city, R14), so their first step says to wait for it too.
	Not built (bouwchat choice, Rob may reverse): the Touch of Zanzil cure (a player who cures it another way would keep
	the line forever), the level 16 race pointers, Ravenholdt reputation quests.
	Zygor mistakes not copied: Varimathras 59.75,84.64, the 1978 pickup at 65.53,79.73, |q 8232 / 8425 (= 8236). ]]
local RO_P = {
	keryn = { npc = "Keryn Sylvius", id = 917, m = 1429, x = 43.87, y = 65.94, z = true },
	shaw = { npc = "Master Mathias Shaw", id = 332, m = 1453, x = 78.31, y = 70.75 },
	hogral = { npc = "Hogral Bakkan", id = 1234, m = 1426, x = 47.56, y = 52.61, z = true },
	hulfdan = { npc = "Hulfdan Blackbeard", id = 5165, m = 1455, x = 51.94, y = 14.82, z = true },
	onin = { npc = "Onin MacHammar", id = 6886, m = 1426, x = 25.16, y = 44.45 },
	jannok = { npc = "Jannok Breezesong", id = 3599, m = 1438, x = 56.38, y = 60.14, z = true },
	syurna = { npc = "Syurna", id = 4163, m = 1457, x = 36.99, y = 21.91, z = true },
	renzik = { npc = "Renzik \"The Shiv\"", id = 6946, m = 1453, x = 78.25, y = 71.13 },
	lucius = { npc = "Lucius", id = 6966, m = 1433, x = 22.97, y = 52.04 },
	kearnen = { npc = "Agent Kearnen", id = 7024, m = 1436, x = 68.49, y = 70.08 },
	romano = { npc = "Lord Tony Romano", id = 13283, m = 1453, x = 80.28, y = 68.57, z = true },
	kaplak = { npc = "Kaplak", id = 3170, m = 1411, x = 51.98, y = 43.69, z = true },
	therzok = { npc = "Therzok", id = 6446, m = 1454, x = 42.74, y = 53.54 },
	marion = { npc = "Marion Call", id = 2130, m = 1420, x = 61.75, y = 52.00, z = true },
	mennet = { npc = "Mennet Carkad", id = 6467, m = 1458, x = 83.51, y = 69.11 },
	andron = { npc = "Andron Gant", id = 6522, m = 1458, x = 54.82, y = 76.30 },
	varimathras = { npc = "Varimathras", id = 2425, m = 1458, x = 56.24, y = 92.22 },
	shenthul = { npc = "Shenthul", id = 3401, m = 1454, x = 43.05, y = 53.74, z = true },
	zandozan = { npc = "Zando'zan", id = 3402, m = 1454, x = 42.73, y = 52.95 },
	wrenix = { npc = "Wrenix the Wretched", id = 7161, m = 1413, x = 63.07, y = 36.32 },
	fizzule = { npc = "Taskmaster Fizzule", id = 7233, m = 1413, x = 55.44, y = 5.56 },
	hinott = { npc = "Serge Hinott", id = 2391, m = 1424, x = 61.63, y = 19.19 },
	ormok = { npc = "Ormok", id = 3328, m = 1454, x = 43.90, y = 54.63, z = true },
	jorach = { npc = "Lord Jorach Ravenholdt", id = 6768, m = 1416, x = 86.03, y = 78.88 },
	xylem = { npc = "Archmage Xylem", id = 8379, m = 1447, x = 29.71, y = 40.52 },
	-- The Dead Drop is a chest (object 410369), not an NPC: no id, so the English name shows in every language.
	deadDrop = { npc = "Dead Drop", m = 1421, x = 47.1, y = 71.1 },
	veenix = { npc = "Veenix", id = 4086, m = 1442, x = 58.2, y = 51.6 },
	-- Objective places (no NPC).
	dockmaster = { m = 1429, x = 48.0, y = 87.0 },
	sethir = { m = 1438, x = 37.52, y = 24.29 },
	luciusBox = { m = 1433, x = 46.95, y = 44.69 },
	towerKey = { m = 1436, x = 71.63, y = 73.91 },
	duskChest = { m = 1436, x = 70.41, y = 73.93 },
	tazan = { m = 1413, x = 62.92, y = 44.07 },
	gamon = { m = 1454, x = 54.00, y = 68.03 },
	-- He walks the whole road Brill - The Sepulcher (Wowhead Forever: 26 points in Tirisfal). The north end, where you come from.
	astor = { m = 1420, x = 60, y = 63 },
	bookshelf = { m = 1458, x = 55.42, y = 77.05 },
	gizmo = { m = 1413, x = 63.12, y = 36.32 },
	jewel = { m = 1413, x = 64.95, y = 45.44 },
	flare = { m = 1413, x = 55.47, y = 6.08 },
	silixiz = { m = 1413, x = 54.80, y = 5.97 },
	vtower = { m = 1413, x = 54.75, y = 5.59 },
	timbermaw = { m = 1447, x = 43.77, y = 25.56 },
	oozes = { m = 1447, x = 73.40, y = 25.20 },
	sfk = { m = 1421, x = 44.8, y = 67.8 },
	sm = { m = 1420, x = 82.65, y = 32.88 },
}
local RO = RO_P
local HUMSKY, ORC, TROLL = { Human = true, Skyborne = true }, { Orc = true }, { Troll = true }

local function RoBlade(faction, races, quests)
	return { key = "blade", nameKey = "FCQ_CHAIN_RO_BLADE", level = 10, faction = faction, races = races, quests = quests }
end
-- 1963: the satchel is objective 1 (handed in, then given back for 1858). 1858: 1 = Logbook, 2 = Key (Wowhead order).
local RO_HAND1 = { q = 1963, from = RO.therzok, objs = { O(RO.tazan, "FCQ_OBJ_RO_TAZAN", 1) }, to = RO.therzok }
local RO_HAND2 = { q = 1858, from = RO.therzok, objs = {
	O(RO.gamon, "FCQ_OBJ_RO_TAZANKEY", 2),
	O(nil, "FCQ_OBJ_RO_LOGBOOK", 1),
}, to = RO.therzok }

CHAINS.ROGUE = {
	-- Blade of Cunning (10). Skyborne (Alliance) on the Human route: Polestar + the quest's race mask, not seen in game.
	RoBlade("Alliance", HUMSKY, {
		{ q = 2205, from = RO.keryn, to = RO.shaw },
		{ q = 2206, from = RO.shaw, objs = { O(RO.dockmaster, "FCQ_OBJ_RO_SCHEDULE", 1) }, to = RO.shaw },
	}),
	RoBlade("Alliance", DWGN, {
		{ q = 2218, from = RO.hogral, to = RO.hulfdan },
		{ q = 2238, from = RO.hulfdan, to = RO.onin },
		{ q = 2239, from = RO.onin, to = RO.hulfdan },
	}),
	RoBlade("Alliance", NELF, {
		{ q = 2241, from = RO.jannok, to = RO.syurna },
		{ q = 2242, from = RO.syurna, objs = { O(RO.sethir, "FCQ_OBJ_RO_SETHIR", 1) }, to = RO.syurna },
	}),
	-- 1859 is Orc only (a pointer); a Troll takes 1963 straight from Therzok (Polestar; AFGELEID that it needs no 1859).
	RoBlade("Horde", ORC, { { q = 1859, from = RO.kaplak, to = RO.therzok }, RO_HAND1, RO_HAND2 }),
	RoBlade("Horde", TROLL, { RO_HAND1, RO_HAND2 }),
	RoBlade("Horde", UD, {
		{ q = 1885, from = RO.marion, to = RO.mennet },
		{ q = 1886, from = RO.mennet, objs = { O(RO.astor, "FCQ_OBJ_RO_ASTOR", 1) }, to = RO.mennet },
		{ q = 1898, from = RO.mennet, to = RO.andron },
		{ q = 1899, from = RO.andron, objs = { O(RO.bookshelf, "FCQ_OBJ_RO_LEDGER", 1) }, to = RO.mennet },
		{ q = 1978, from = RO.mennet, to = RO.varimathras },
	}),
	-- Thieves' Tools and the first lock (16). The race pointers (2300, 2299-2298, 2259-2260; 2380, 2378) are left out.
	{ key = "tools", nameKey = "FCQ_CHAIN_RO_TOOLS", level = 16, faction = "Alliance", quests = {
		{ q = 2281, from = RO.renzik, to = RO.lucius },
		{ q = 2282, from = RO.lucius, objs = { O(RO.luciusBox, "FCQ_OBJ_RO_LUCIUSBOX", 1) }, to = RO.lucius },
	} },
	{ key = "tools", nameKey = "FCQ_CHAIN_RO_TOOLS", level = 16, faction = "Horde", quests = {
		{ q = 2379, from = RO.shenthul, to = RO.zandozan },
		{ q = 2382, from = RO.zandozan, to = RO.wrenix },
		-- E.C.A.C. (7970) in your bags, or the treasure already: the machine step is done.
		{ q = 2381, from = RO.wrenix, objs = {
			O(RO.gizmo, "FCQ_OBJ_RO_GIZMO", nil, { 7970, 7968 }),
			O(RO.jewel, "FCQ_OBJ_RO_SOUTHSEA", 1),
		}, to = RO.wrenix },
	} },
	-- Poisons (20).
	{ key = "poisons", spell = 2842, level = 20, faction = "Alliance", quests = {
		{ q = 2360, from = RO.shaw, to = RO.kearnen },
		{ q = 2359, from = RO.kearnen, objs = {
			O(RO.towerKey, "FCQ_OBJ_RO_TOWERKEY", 2),
			O(RO.duskChest, "FCQ_OBJ_RO_JOURNAL", 1),
		}, to = RO.shaw },
	} },
	{ key = "poisons", spell = 2842, level = 20, faction = "Horde", quests = {
		{ q = 2460, from = RO.shenthul, objs = { O(RO.shenthul, "FCQ_OBJ_RO_SALUTE", 1) }, to = RO.shenthul },
		-- No index on purpose (Wowhead shows no objective, Zygor says /1): waits until the client says complete.
		{ q = 2458, from = RO.shenthul, objs = { O(RO.flare, "FCQ_OBJ_RO_FLARE") }, to = RO.fizzule },
		{ q = 2478, from = RO.fizzule, objs = {
			O(RO.silixiz, "FCQ_OBJ_RO_SILIXIZ", 5),
			O(RO.vtower, "FCQ_OBJ_RO_DRONES", 1),
			O(RO.vtower, "FCQ_OBJ_RO_PATROLLERS", 3),
			O(RO.vtower, "FCQ_OBJ_RO_LOOKOUTS", 2),
			O(RO.vtower, "FCQ_OBJ_RO_GALLYWIX", 4),
			O(RO.vtower, "FCQ_OBJ_RO_CACHE", 6),
		}, to = RO.shenthul },
		{ q = 2479, from = RO.shenthul, to = RO.hinott },
		{ q = 2480, from = RO.hinott, objs = { O(RO.hinott, "FCQ_OBJ_RO_CURE", 1) }, to = RO.hinott },
	} },
}
for _, faction in ipairs({ "Alliance", "Horde" }) do
	-- NEW in Forever. 78270 Goblin Lockpicks (Veenix) is a side quest inside 78261, not a step (missing from QuestV2).
	-- 78307 and 78699 are hand-ins only, offered after a letter from C (minutes to hours later): e.wait.
	table.insert(CHAINS.ROGUE, { key = "xelthos", nameKey = "FCQ_CHAIN_RO_XELTHOS", level = 23, faction = faction, quests = {
		{ q = 78261, from = RO.deadDrop, wait = "FCQ_WAIT_RO_INVITE", objs = {
			O(RO.veenix, "FCQ_OBJ_RO_VEENIX", 2),
			O(RO.sfk, "FCQ_OBJ_RO_HORN", 1),
		}, to = RO.deadDrop },
		{ q = 78307, from = RO.deadDrop, wait = "FCQ_WAIT_RO_LETTER", to = RO.deadDrop },
	} })
	table.insert(CHAINS.ROGUE, { key = "bhossca", nameKey = "FCQ_CHAIN_RO_BHOSSCA", level = 30, needs = 78307,
		faction = faction, quests = {
			{ q = 78676, from = RO.deadDrop, wait = "FCQ_WAIT_RO_EYE", objs = { O(RO.sm, "FCQ_OBJ_RO_EYE", 1) }, to = RO.deadDrop },
			{ q = 78699, from = RO.deadDrop, wait = "FCQ_WAIT_RO_LETTER", to = RO.deadDrop },
		} })
	-- The Azure Key (50). What 8236 pays in Forever is not measured (the Classic item choice may be gone).
	local trainer = faction == "Alliance" and RO.romano or RO.ormok
	table.insert(CHAINS.ROGUE, { key = "azure", nameKey = "FCQ_CHAIN_RO_AZURE", level = 50, faction = faction, quests = {
		{ q = 8233, from = trainer, to = RO.jorach },
		{ q = 8234, from = RO.jorach, objs = { O(RO.timbermaw, "FCQ_OBJ_RO_AZUREBAG", 1) }, to = RO.xylem },
		{ q = 8235, from = RO.xylem, objs = { O(RO.oozes, "FCQ_OBJ_RO_FRAGMENTS", 1) }, to = RO.xylem },
		{ q = 8236, from = RO.xylem, objs = { O(P.sunken, "FCQ_OBJ_RO_AZUREKEY", 1) }, to = RO.jorach },
	} })
end

--[[ Shaman (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Opus, Fable check by Sparring 17-11 follows).
	All facts: docs/forever/SHAMAN_CLASSQUESTS_2026-11-17.md: Zygor Forever "Shaman Class Quests" (Horde) + Alliance/Common
	leveling, Spoken (givers/enders per NPC/object), wago DB2 1.60.1.70938 (CharBaseInfo: Orc, Tauren, Troll, Dwarf,
	Windshaper Skyborne 96; no High Order 95), Wowhead Forever (rewards: 8071/3599/5394 + Earth/Fire/Water Totem, Air
	Totem item only), HandyNotes. NEW in Forever: the Dwarf shaman chains (94373-94375, 94449-94468, 94494-94505, 94789,
	98581/96243) and the Windshaper chains (92466-92484, 97243-97257).
	AFGELEID: objective order = client index; 96243 as alt of 98581; the Windshaper walks the Horde water/air route; no
	Alliance Elemental Mastery; the three Alliance waterskin places come from a guide only (gitm.gg, 15 Nov).
	The sapta steps have no objective: their step waits until the client says the quest is complete (like warrior 1719).
	Not copied from Zygor: 8425 in the shaman Sunken Temple step (= 8413). Not built: The Tempest's Weapons (30-40, places
	unknown), the breadcrumb 98517, the "lost your sapta" replacement quests. ]]
local SH_P = {
	-- Earth: Orc/Troll (Durotar), Tauren (Mulgore), Dwarf (Dun Morogh), Windshaper (Zephras Isle)
	canaga = { npc = "Canaga Earthcaller", id = 5887, m = 1411, x = 42.41, y = 69.17 },
	earthDurotar = { npc = "Minor Manifestation of Earth", id = 5891, m = 1411, x = 44.03, y = 76.20 },
	ravenfeather = { npc = "Seer Ravenfeather", id = 5888, m = 1412, x = 44.35, y = 76.76 },
	earthMulgore = { npc = "Minor Manifestation of Earth", id = 5891, m = 1412, x = 51.97, y = 80.41 },
	sten = { npc = "Sten Stoutarm", id = 658, m = 1426, x = 29.93, y = 71.20 },
	teo = { npc = "Teo Hammerstorm", id = 257446, m = 1426, x = 28.79, y = 66.19, z = true },
	earthDunMorogh = { npc = "Minor Manifestation of Earth", id = 5891, m = 1426, x = 24.89, y = 61.86 },
	rorian = { npc = "Rorian the Dayseeker", id = 251361, m = 2521, x = 42.06, y = 23.48 },
	boro = { npc = "Windshaper Boro", id = 251374, m = 2521, x = 42.79, y = 23.57, z = true },
	earthZephras = { npc = "Minor Manifestation of Earth", id = 251166, m = 2521, x = 49.67, y = 23.83 },
	-- Fire
	swart = { npc = "Swart", id = 3173, m = 1411, x = 54.42, y = 42.59, z = true },
	narm = { npc = "Narm Skychaser", id = 3066, m = 1412, x = 47.40, y = 62.55, z = true },
	kranal = { npc = "Kranal Fiss", id = 5907, m = 1413, x = 56.03, y = 19.89 },
	telf = { npc = "Telf Joolam", id = 5900, m = 1411, x = 38.55, y = 58.96 },
	brazierDurotar = { npc = "Brazier of the Dormant Flame", obj = 61934, m = 1411, x = 38.95, y = 58.22 },
	ingrid = { npc = "Ingrid Dunwald", id = 258113, m = 1426, x = 47.59, y = 51.95, z = true },
	bruegs = { npc = "Bruegs Kindleborn", id = 257597, m = 1426, x = 87.56, y = 43.65 },
	braldir = { npc = "Braldir Ashmantle", id = 257808, m = 1432, x = 32.16, y = 65.99 },
	brazierLoch = { npc = "Brazier of the Dormant Flame", obj = 61934, m = 1432, x = 31.79, y = 64.52 },
	sessaria = { npc = "Sessaria Skystride", id = 252382, m = 2521, x = 58.20, y = 78.50, z = true },
	olariaan = { npc = "Olariaan Swiftburn", id = 268592, m = 2521, x = 51.24, y = 86.19 },
	-- Water
	searn = { npc = "Searn Firewarder", id = 5892, m = 1454, x = 37.96, y = 37.74 },
	islen = { npc = "Islen Waterseer", id = 5901, m = 1413, x = 65.83, y = 43.78 },
	brine = { npc = "Brine", id = 5899, m = 1413, x = 43.42, y = 77.41 },
	everfount = { npc = "Brazier of Everfount", obj = 113791, m = 1421, x = 38.28, y = 44.56 },
	waterSilverpine = { npc = "Minor Manifestation of Water", id = 5895, m = 1421, x = 38.75, y = 44.62 },
	-- 8 Dec 2026: quest 1103 "Call of Water" (helps you see the pure water spirit again). Place: Polestar_QuestDB Npcs.lua
	-- (Wowhead Forever lists no spawn); not seen in game.
	tiev = { npc = "Tiev Mordune", id = 7007, m = 1421, x = 37.3, y = 44.2 },
	eldrun = { npc = "Eldrun Stormbreaker", id = 258098, m = 1455, x = 47.40, y = 13.40, w = true },
	norric = { npc = "Norric Lochthane", id = 258043, m = 1432, x = 41.8, y = 19.0 },
	hervdana = { npc = "Hervdana Saegrund", id = 258203, m = 1437, x = 65.6, y = 76.4 },
	shrine = { npc = "Forgotten Shrine", obj = 619896, m = 1436, x = 45.4, y = 59.7 },
	waterWestfall = { npc = "Minor Manifestation of Water", id = 5895, m = 1436, x = 46.3, y = 59.3 },
	-- Air, Elemental Mastery
	prate = { npc = "Prate Cloudseer", id = 5905, m = 1441, x = 53.54, y = 42.65 },
	veyric = { npc = "Veyric Thunderhame", id = 259023, m = 1417, x = 59.8, y = 27.4 },
	beram = { npc = "Beram Skychaser", id = 3032, m = 1456, x = 22.80, y = 19.40, z = true },
	-- Objective places (no NPC). Zygor, except the three Alliance waterskins (guide only, gitm.gg 15 Nov 2026).
	felstalkers = { m = 1411, x = 44.82, y = 54.59 },
	bristleback = { m = 1412, x = 60.30, y = 80.23 },
	whelps = { m = 1426, x = 26.80, y = 79.86 },
	converts = { m = 2521, x = 46.72, y = 19.83 },
	razormane = { m = 1413, x = 54.15, y = 25.01 },
	dustwind = { m = 1411, x = 52.12, y = 24.95 },
	fireDurotar = { m = 1411, x = 38.84, y = 58.24 },
	silverStream = { m = 1432, x = 35.48, y = 18.86 },
	stonesplinter = { m = 1432, x = 35.14, y = 84.04 },
	fireLoch = { m = 1432, x = 31.90, y = 64.34 },
	faladiel = { m = 2521, x = 64.46, y = 63.71 },
	kuramaa = { m = 2521, x = 42.39, y = 68.89 },
	ritual = { m = 2521, x = 51.20, y = 86.01 },
	brazierEternal = { m = 2521, x = 58.35, y = 78.83 },
	skinBrownH = { m = 1413, x = 44.19, y = 76.90 },
	skinRedH = { m = 1424, x = 62.15, y = 20.75 },
	skinBlueH = { m = 1440, x = 33.55, y = 67.44 },
	corruptSilverpine = { m = 1421, x = 38.84, y = 44.25 },
	skinBrownA = { m = 1437, x = 65.0, y = 74.9 },
	skinRedA = { m = 1433, x = 68.6, y = 60.6 },
	skinBlueA = { m = 1440, x = 32.7, y = 50.6 },
	spiders = { m = 1422, x = 33.60, y = 60.40 },
}
local S = SH_P
local DWARF = { Dwarf = true }

local function ShEarth(faction, races, quests, level)
	return { key = "earth", spell = 8071, level = level or 4, faction = faction, races = races, quests = quests }
end
-- Horde fire, Orc/Troll and Tauren: four starters that all lead to Kranal Fiss (Wowhead series "1522, 1523, 2983, 2984").
local function ShFireH(races, q, alt, starter)
	return { key = "fire", spell = 3599, level = 10, faction = "Horde", races = races, quests = {
		{ q = q, alt = alt, from = starter, to = S.kranal },
		{ q = 1524, from = S.kranal, to = S.telf },
		{ q = 1525, from = S.telf, objs = { O(S.razormane, "FCQ_OBJ_SH_FIRETAR_H", 1), O(S.dustwind, "FCQ_OBJ_SH_POUCH_H", 2) },
			to = S.telf },
		{ q = 1526, from = S.telf, objs = { O(S.fireDurotar, "FCQ_OBJ_SH_EMBER", 1) }, to = S.brazierDurotar },
		{ q = 1527, from = S.brazierDurotar, to = S.kranal },
	} }
end

CHAINS.SHAMAN = {
	-- Earth (4): Stoneskin Totem 8071 + Earth Totem 5175. The sapta steps have no objective (Wowhead): text only.
	ShEarth("Horde", ORCTROLL, {
		{ q = 1516, from = S.canaga, objs = { O(S.felstalkers, "FCQ_OBJ_SH_HOOVES", 1) }, to = S.canaga },
		{ q = 1517, from = S.canaga, objs = { O(S.earthDurotar, "FCQ_OBJ_SH_EARTHSAPTA") }, to = S.earthDurotar },
		{ q = 1518, from = S.earthDurotar, to = S.canaga },
	}),
	ShEarth("Horde", TAUREN, {
		{ q = 1519, from = S.ravenfeather, objs = { O(S.bristleback, "FCQ_OBJ_SH_SALVE", 1) }, to = S.ravenfeather },
		{ q = 1520, from = S.ravenfeather, objs = { O(S.earthMulgore, "FCQ_OBJ_SH_EARTHSAPTA") }, to = S.earthMulgore },
		{ q = 1521, from = S.earthMulgore, to = S.ravenfeather },
	}),
	-- Skyborne from level 3 (Polestar + Questie, Fable check 17 Nov); the others from 4.
	ShEarth("Horde", SKYBORNE, {
		{ q = 92484, gate = 92461, from = S.rorian, to = S.boro },
		{ q = 92466, from = S.boro, objs = { O(S.converts, "FCQ_OBJ_SH_SIGNET", 1) }, to = S.boro },
		{ q = 92467, from = S.boro, objs = { O(S.earthZephras, "FCQ_OBJ_SH_EARTHSAPTA") }, to = S.earthZephras },
		{ q = 92468, from = S.earthZephras, to = S.boro },
	}, 3),
	-- 96243 ("Find Teo", from Eldrun or Ingrid) is the other way in (Spoken, Wowhead series).
	ShEarth("Alliance", DWARF, {
		{ q = 98581, gate = 179, alt = { 96243 }, from = S.sten, to = S.teo },
		{ q = 94373, from = S.teo, objs = { O(S.whelps, "FCQ_OBJ_SH_PENDANTS", 1) }, to = S.teo },
		-- lost: 94472 "Earth Sapta", giver + ender Teo 257446, after 94373 (GEMETEN Polestar Quests.lua:5291).
		{ q = 94374, from = S.teo, objs = { O(S.earthDunMorogh, "FCQ_OBJ_SH_EARTHSAPTA") }, to = S.earthDunMorogh,
			lost = { q = 94472, name = "Earth Sapta", from = S.teo, item = 6635 } }, -- 6635 Earth Sapta (ItemSparse 71309)
		{ q = 94375, from = S.earthDunMorogh, to = S.teo },
	}),
	-- Fire (10): Searing Totem 3599 + Fire Totem 5176. Windshapers may not take 1522-1524/2983/2984 (Spoken races 178).
	ShFireH(ORCTROLL, 2983, { 2984, 1522, 1523 }, S.swart),
	ShFireH(TAUREN, 2984, { 2983, 1522, 1523 }, S.narm),
	{ key = "fire", spell = 3599, level = 10, faction = "Horde", races = SKYBORNE, quests = {
		-- Aarnor Galestrike gives 97243 too (Spoken, Wowhead 98517).
		{ q = 97243, from = S.sessaria, to = S.olariaan },
		{ q = 97244, from = S.olariaan, objs = { O(S.faladiel, "FCQ_OBJ_SH_FALADIEL", 1) }, to = S.olariaan },
		{ q = 97245, from = S.olariaan, objs = { O(S.kuramaa, "FCQ_OBJ_SH_KURAMAA", 1) }, to = S.olariaan },
		{ q = 97257, from = S.olariaan, objs = { O(S.ritual, "FCQ_OBJ_SH_RITUAL", 1), O(S.brazierEternal, "FCQ_OBJ_SH_ETERNAL", 2) },
			to = S.sessaria },
	} },
	{ key = "fire", spell = 3599, level = 10, faction = "Alliance", races = DWARF, quests = {
		-- Eldrun Stormbreaker gives 94449 too (Spoken).
		{ q = 94449, from = S.ingrid, to = S.bruegs },
		{ q = 94465, from = S.bruegs, to = S.braldir },
		{ q = 94466, from = S.braldir, objs = { O(S.silverStream, "FCQ_OBJ_SH_FIRETAR_A", 1), O(S.stonesplinter, "FCQ_OBJ_SH_POUCH_A", 2) },
			to = S.braldir },
		-- lost: 94473 "Fire Sapta", giver + ender Braldir 257808, after 94466 (GEMETEN Polestar Quests.lua:5292).
		{ q = 94467, from = S.braldir, objs = { O(S.fireLoch, "FCQ_OBJ_SH_EMBER", 1) }, to = S.brazierLoch,
			lost = { q = 94473, name = "Fire Sapta", from = S.braldir } },
		{ q = 94468, from = S.brazierLoch, to = S.bruegs },
	} },
	-- Water (20): Healing Stream Totem 5394 + Water Totem 5177. Horde = every Horde shaman, Windshapers too (Spoken).
	{ key = "water", spell = 5394, level = 20, faction = "Horde", quests = {
		{ q = 1528, alt = { 1529, 2985, 2986 }, from = S.searn, to = S.islen },
		{ q = 1530, from = S.islen, to = S.brine },
		{ q = 1535, from = S.brine, objs = { O(S.skinBrownH, "FCQ_OBJ_SH_SKIN_BROWN_H", 1) }, to = S.brine },
		{ q = 1536, from = S.brine, objs = { O(S.skinRedH, "FCQ_OBJ_SH_SKIN_RED_H", 1) }, to = S.brine },
		{ q = 1534, from = S.brine, objs = { O(S.skinBlueH, "FCQ_OBJ_SH_SKIN_BLUE_H", 1) }, to = S.brine },
		{ q = 220, from = S.brine, to = S.islen },
		-- lost (8 Dec 2026, Rob drank the sapta and lost the fight): 972 "Water Sapta", giver + ender Islen 5901, after 220
		-- (GEMETEN Polestar_QuestDB Quests.lua:968 + Spoken Compendium:941). See LostLine.
		{ q = 63, from = S.islen, objs = { O(S.corruptSilverpine, "FCQ_OBJ_SH_BRACERS", 1) }, to = S.everfount,
			lost = { q = 972, name = "Water Sapta", from = S.islen, item = 6637 } }, -- 6637 Water Sapta (ItemSparse 71309)
		-- lost.help (8 Dec 2026, Sparring 08-12): 1103 "Call of Water" from Tiev Mordune 7007, after 63, asks a Water Sapta
		-- (GEMETEN Polestar Quests.lua:1100). Spoken text: "Tiev can help you plenty if you be needin' to see the pure water
		-- spirit again. Bring me a water sapta from Islen".
		{ q = 100, from = S.everfount, to = S.waterSilverpine,
			lost = { q = 1103, name = "Call of Water", from = S.tiev, turn = true,
				help = { q = 972, name = "Water Sapta", from = S.islen, item = 6637 } } },
		{ q = 96, from = S.waterSilverpine, to = S.islen },
	} },
	-- 94502 ends at the Forgotten Shrine, not at Norric (Spoken, Polestar; confirmed by Zygor + the quest text, S3).
	-- The ritual calls the spirit (quest text); how long that takes is not measured (S6, 23 Nov 2026).
	{ key = "water", spell = 5394, level = 20, faction = "Alliance", races = DWARF, quests = {
		{ q = 94494, from = S.eldrun, to = S.norric },
		{ q = 94495, from = S.norric, to = S.hervdana },
		{ q = 94497, from = S.hervdana, objs = { O(S.skinBrownA, "FCQ_OBJ_SH_SKIN_BROWN_A", 1) }, to = S.hervdana },
		{ q = 94499, from = S.hervdana, objs = { O(S.skinRedA, "FCQ_OBJ_SH_SKIN_RED_A", 1) }, to = S.hervdana },
		{ q = 94500, from = S.hervdana, objs = { O(S.skinBlueA, "FCQ_OBJ_SH_SKIN_BLUE_A", 1) }, to = S.hervdana },
		{ q = 94501, from = S.hervdana, to = S.norric },
		-- lost: 94616 "Water Sapta", giver + ender Norric 258043, after 94501 (GEMETEN Polestar Quests.lua:5324).
		{ q = 94502, from = S.norric, objs = { O(S.shrine, "FCQ_OBJ_SH_BRACERS_A", 1) }, to = S.shrine,
			lost = { q = 94616, name = "Water Sapta", from = S.norric } },
		{ q = 94503, from = S.shrine, to = S.waterWestfall },
		{ q = 94505, from = S.waterWestfall, to = S.norric },
	} },
	-- Air (30): only the Air Totem 5178, no spell, so the chain ends when the quest is done. `always`: a totem you always
	-- need is never "outgrown", so it does not leave "Do this now" 10 levels later (Fable check 17 Nov).
	{ key = "air", nameKey = "FCQ_CHAIN_SH_AIR", level = 30, always = true, faction = "Horde", quests = {
		{ q = 1531, alt = { 1532, 96136 }, from = S.searn, to = S.prate } } },
	{ key = "air", nameKey = "FCQ_CHAIN_SH_AIR", level = 30, always = true, faction = "Alliance", races = DWARF, quests = {
		{ q = 94789, from = S.eldrun, to = S.veyric } } },
	-- Elemental Mastery (Horde, 52): 8411 is Bath'rah's own start. The feathers are the warrior's (same items, same order).
	-- Level 50 (Fable check 17 Nov: Wowhead Forever guide "Sunken Temple Class Quests" 16 Nov, Polestar, Questie minlvl 50;
	-- Zygor's "ding 52" is pace, not a gate).
	{ key = "mastery", nameKey = "FCQ_CHAIN_SH_MASTERY", level = 50, faction = "Horde", quests = {
		{ q = 8410, alt = { 8411 }, from = S.beram, objs = {
			O(nil, "FCQ_OBJ_SH_ELEM_AIR", nil, { 7069 }),
			O(nil, "FCQ_OBJ_SH_ELEM_FIRE", nil, { 7068 }),
			O(nil, "FCQ_OBJ_SH_ELEM_EARTH", nil, { 7067 }),
			O(nil, "FCQ_OBJ_SH_ELEM_WATER", nil, { 7070 }),
		}, to = R.bathrah },
		{ q = 8412, from = R.bathrah, objs = { O(S.spiders, "FCQ_OBJ_SH_SPIDEREYE", 1), O(S.spiders, "FCQ_OBJ_SH_CLAW", 2) },
			to = R.bathrah },
		{ q = 8413, from = R.bathrah, objs = {
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_AMBER", 1),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_BLUE", 2),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_GREEN", 3),
		}, to = R.bathrah },
	} },
}

--[[ Priest (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Fable). All facts:
	docs/forever/PRIEST_CLASSQUESTS_2026-11-17.md: wago DB2 1.60.1.70938, Wowhead Forever, Icy Veins (guide of 4 Nov +
	database), Spoken, HandyNotes, Zygor Forever.
	Six priest races (CharBaseInfo): Human, Dwarf, Night Elf, Gnome (new), Undead, Troll. No Skyborne, Orc or Tauren.
	Each race learns one spell at 10 and one at 20 from its own high priest. GEMETEN (QuestV2.UniqueBitFlag): the high
	priest's quest and the "go and see your high priest" quests of the other trainers share one completion bit, so they
	are one quest with several ids: one step, the other ids as alt. Handing in any of them ends the chain (AFGELEID that
	the client then says "done" for all ids), also when a later rank has pushed rank 1 out of the spellbook.
	NOT copied from Zygor (GEMETEN): Dwarf Desperate Prayer is handed in to Rohan in Ironforge (Zygor: Laurena); Humans
	learn Divine Grace 94773 (Zygor: Desperate Prayer 5637); Tai'jin gives 5654, Miles Welsh 5642, Ur'kyo 5646 (Zygor:
	5652, 5643, 5644); Zygor has no Gnome steps. Spoken's ender 376 for 5634-5640 is the Classic value.
	AFGELEID: Touch of Weakness 5658 starts at Aelthalyste (Classic sources: Father Lankester, who stands next to her);
	which trainer gives Cenarion Aid per faction (three are known); the objective index.
	The first robe (level 5) is an item chain: since 17 Nov it comes after the spell chains and leaves "Do this now" at 15.
	Not built: Benediction/Anathema (7621-7622: starts with a raid item). Trainers and the rest: Zygor (22 Nov 2026). ]]
local PR_P = {
	-- The race's high priest: gives and takes the spell quest at 10 and at 20.
	laurena = { npc = "High Priestess Laurena", id = 376, m = 1453, x = 49.53, y = 44.57, z = true },
	rohan = { npc = "High Priest Rohan", id = 11406, m = 1455, x = 24.72, y = 8.14, z = true },
	mims = { npc = "High Priestess Mims", id = 258785, m = 1455, x = 24.80, y = 10.00, z = true },
	alathea = { npc = "Priestess Alathea", id = 11401, m = 1457, x = 39.53, y = 81.18, z = true },
	urkyo = { npc = "Ur'kyo", id = 6018, m = 1454, x = 35.59, y = 87.80, z = true },
	aelthalyste = { npc = "Aelthalyste", id = 4606, m = 1458, x = 49.26, y = 17.12, z = true },
	-- First robe (level 5): the trainer of the starting area, then the trainer of the first village.
	anetta = { npc = "Priestess Anetta", id = 375, m = 1429, x = 49.81, y = 39.49, z = true },
	josetta = { npc = "Priestess Josetta", id = 377, m = 1429, x = 43.28, y = 65.72, z = true },
	branstock = { npc = "Branstock Khalder", id = 837, m = 1426, x = 28.60, y = 66.39, z = true },
	maxan = { npc = "Maxan Anvol", id = 1226, m = 1426, x = 47.34, y = 52.19, z = true },
	shanda = { npc = "Shanda", id = 3595, m = 1438, x = 59.17, y = 40.44, z = true },
	laurna = { npc = "Laurna Morninglight", id = 3600, m = 1438, x = 55.56, y = 56.75, z = true },
	kenjai = { npc = "Ken'jai", id = 3707, m = 1411, x = 42.36, y = 68.82, z = true },
	taijin = { npc = "Tai'jin", id = 3706, m = 1411, x = 54.26, y = 42.93, z = true },
	duesten = { npc = "Dark Cleric Duesten", id = 2123, m = 1420, x = 31.11, y = 66.07 }, -- Rob measured 8 Nov 2026 (ForeverTrainerSpots.lua)
	beryl = { npc = "Dark Cleric Beryl", id = 2129, m = 1420, x = 61.57, y = 52.20, z = true },
	-- Whom to heal (no NPC name here: the text names them), Zygor.
	roberts = { m = 1429, x = 48.15, y = 68.05 },
	dolf = { m = 1426, x = 45.81, y = 54.57 },
	shaya = { m = 1438, x = 57.24, y = 63.51 },
	korja = { m = 1411, x = 53.10, y = 46.46 },
	kel = { m = 1420, x = 59.18, y = 46.50 },
	-- Cenarion Aid (level 50). Ogtinc and the coursers are the hunter's places (H); Winterspring = UiMap 1452 (DB2).
	joshua = { npc = "Brother Joshua", id = 5489, m = 1453, x = 49.47, y = 45.16, z = true },
	greta = { npc = "Greta Mosshoof", id = 10922, m = 1448, x = 51.20, y = 82.20 },
	highborne = { m = 1452, x = 52.59, y = 40.68 },
}
local PR = PR_P

-- One quest, several ids: q = the high priest's own, alt = the same quest from another trainer.
local function PrSpell(key, spell, level, faction, races, priest, q, alt)
	return { key = key, spell = spell, level = level, faction = faction, races = races,
		quests = { { q = q, alt = alt, from = priest, to = priest } } }
end
-- t = { first quest, its giver, second quest, the village trainer, where the guard stands, textKey }
local function PrRobe(faction, races, t)
	return { key = "robe", nameKey = "FCQ_CHAIN_PR_ROBE", level = 5, faction = faction, races = races, quests = {
		{ q = t[1], from = t[2], to = t[4] },
		-- "heal his wounds using Lesser Heal (Rank 2)" (Wowhead Forever): rank 2 = spell 2052, level 4 (DB2 SpellLevels,
		-- GEMETEN). That the client reports a known RANK this way = AFGELEID (TESTLIJST).
		{ q = t[3], from = t[4], objs = { O(t[5], t[6], 1) }, to = t[4],
			-- Rank 3 (2053, level 10) counts too: should it replace rank 2 in the spellbook, nobody gets stuck (second check).
			pre = { { spell = { 2052, 2053 }, place = t[4], textKey = "FCQ_PRE_PR_HEAL2" } } },
	} }
end
-- Cenarion Aid (level 50): an item chain; the last quest is handed in to Greta Mosshoof in Felwood.
local function PrCenarion(faction, trainer)
	return { key = "cenarion", nameKey = "FCQ_CHAIN_PR_CENARION", level = 50, faction = faction, quests = {
		{ q = 8254, from = trainer, to = H.ogtinc },
		{ q = 8255, from = H.ogtinc, objs = { O(H.coursers, "FCQ_OBJ_PR_GLANDS", 1) }, to = H.ogtinc },
		{ q = 8256, from = H.ogtinc, objs = { O(PR.highborne, "FCQ_OBJ_PR_ICHOR", 1) }, to = H.ogtinc },
		{ q = 8257, from = H.ogtinc, objs = { O(P.sunken, "FCQ_OBJ_PR_MORPHAZ", 1) }, to = PR.greta },
	} }
end

CHAINS.PRIEST = {
	-- First robe (level 5). DWGN: Dwarf and Gnome share these two quests (Spoken races 68).
	PrRobe("Alliance", HUM, { 5623, PR.anetta, 5624, PR.josetta, PR.roberts, "FCQ_OBJ_PR_ROBERTS" }),
	PrRobe("Alliance", DWGN, { 5626, PR.branstock, 5625, PR.maxan, PR.dolf, "FCQ_OBJ_PR_DOLF" }),
	PrRobe("Alliance", NELF, { 5622, PR.shanda, 5621, PR.laurna, PR.shaya, "FCQ_OBJ_PR_SHAYA" }),
	-- ORCTROLL: there is no Orc priest (CharBaseInfo), so the extra race does nothing.
	PrRobe("Horde", ORCTROLL, { 5649, PR.kenjai, 5648, PR.taijin, PR.korja, "FCQ_OBJ_PR_KORJA" }),
	PrRobe("Horde", UD, { 5651, PR.duesten, 5650, PR.beryl, PR.kel, "FCQ_OBJ_PR_KEL" }),
	-- Race spell, level 10
	PrSpell("divinegrace", 1277370, 10, "Alliance", HUM, PR.laurena, 94773, { 94774, 94775, 94776, 94777, 94778, 94779 }),
	PrSpell("desperateprayer", 13908, 10, "Alliance", DWARF, PR.rohan, 5639, { 5634, 5635, 5636, 5637, 5638, 5640 }),
	PrSpell("confoundingflash", 1277455, 10, "Alliance", GNO, PR.mims, 94817, { 94821, 94822, 94823, 94824, 94825, 94826 }),
	PrSpell("starshards", 10797, 10, "Alliance", NELF, PR.alathea, 5627, { 5628, 5629, 5630, 5631, 5632, 5633 }),
	PrSpell("hexofweakness", 9035, 10, "Horde", ORCTROLL, PR.urkyo, 5652, { 5654, 5655, 5656, 5657 }),
	PrSpell("touchofweakness", 2652, 10, "Horde", UD, PR.aelthalyste, 5658, { 5660, 5661, 5662, 5663 }),
	-- Race spell, level 20
	PrSpell("feedback", 13896, 20, "Alliance", HUM, PR.laurena, 5676, { 5677, 5678 }),
	PrSpell("chastise", 1277331, 20, "Alliance", DWARF, PR.rohan, 5641, { 5645, 5647 }),
	PrSpell("contingencyplan", 1277462, 20, "Alliance", GNO, PR.mims, 94818, { 94819, 94820 }),
	PrSpell("elunesgrace", 2651, 20, "Alliance", NELF, PR.alathea, 5672, { 5673, 5674, 5675 }),
	PrSpell("shadowguard", 18137, 20, "Horde", ORCTROLL, PR.urkyo, 5680, { 5642, 5643 }),
	PrSpell("darksacrifice", 1277324, 20, "Horde", UD, PR.aelthalyste, 5679, { 5644, 5646 }),
	-- Level 50: the trainer per faction is a choice (AFGELEID); Malakai Cross in Thunder Bluff gives 8254 too.
	PrCenarion("Alliance", PR.joshua),
	PrCenarion("Horde", PR.urkyo),
}

--[[ Paladin (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Fable). All facts:
	docs/forever/PALADIN_CLASSQUESTS_2026-11-17.md: Zygor Forever "Paladin Class Quests" + the leveling guides (Undead),
	Spoken, wago DB2 1.60.1.70938, Wowhead Forever, azeroth.wiki, the Icy Veins database, HandyNotes.
	Paladins: Human, Dwarf, Undead (CharBaseInfo, Undead NEW); no Tauren, no Skyborne.
	AFGELEID: the trainer breadcrumbs (2998/2999, 4485, 7638, 97022) are optional; 4485 is given by Arthur the Faithful
	(Spoken, forg.gg; azeroth.wiki says Tiza Battleforge); the objective index; Summon Charger = 23214 on 7647.
	1786/1783 have no objective index on purpose (Wowhead shows none): the step waits until the quest is complete.
	`item` = the quest starts from that tome in your bags (step "use … in your bags").
	Zygor mistakes not copied: 2997 at Brandur (= 2999), 1794 at Duthorian (= Tiza), |q 8232 at the Sunken Temple step
	(= 8418), Lost Soul as 7647/1. Trainers and the rest: Zygor (22 Nov 2026); Undead level 12+: azeroth.wiki / Wowhead.
	The Undead Forsaken Charger (97174-97186) is built since 1 Dec 2026 (the old note "nothing followed after 97177" was
	wrong: players finished it, see the chain below). Not built (bouwchat choice, Rob may reverse): Cloak of the Divine
	Storm (starts at an object), the Aeonas quests, The Reliquary of Tyr, The Errant Knight (found, not researched). ]]
local PA_P = {
	-- Alliance
	wilhelm = { npc = "Brother Wilhelm", id = 927, m = 1429, x = 41.10, y = 66.04, z = true },
	duthorian = { npc = "Duthorian Rall", id = 6171, m = 1453, x = 50.48, y = 47.49 },
	stephanie = { npc = "Stephanie Turner", id = 6174, m = 1453, x = 63.84, y = 72.21 },
	gazin = { npc = "Gazin Tenorm", id = 6173, m = 1453, x = 49.51, y = 44.90 },
	henze = { npc = "Henze Faulk", id = 6172, m = 1429, x = 72.60, y = 51.41 },
	brandur = { npc = "Brandur Ironhammer", id = 5149, m = 1455, x = 23.13, y = 6.14, z = true },
	tiza = { npc = "Tiza Battleforge", id = 6179, m = 1455, x = 27.64, y = 12.19 },
	johnTurner = { npc = "John Turner", id = 6175, m = 1455, x = 21.55, y = 50.80 },
	muiredon = { npc = "Muiredon Battleforge", id = 6178, m = 1455, x = 23.53, y = 8.29 },
	narm = { npc = "Narm Faulk", id = 6177, m = 1426, x = 78.32, y = 58.09 },
	daphne = { npc = "Daphne Stilwell", id = 6182, m = 1436, x = 42.71, y = 88.40 },
	jordan = { npc = "Jordan Stilwell", id = 6181, m = 1426, x = 52.48, y = 36.92 },
	bailor = { npc = "Bailor Stonehand", id = 6241, m = 1432, x = 35.96, y = 44.92 },
	thundris = { npc = "Thundris Windweaver", id = 3649, m = 1439, x = 37.40, y = 40.13 },
	arthur = { npc = "Arthur the Faithful", id = 5491, m = 1453, x = 49.61, y = 49.91, z = true },
	grayson = { npc = "Lord Grayson Shadowbreaker", id = 928, m = 1453, x = 48.43, y = 50.22, z = true },
	ashlam = { npc = "Commander Ashlam Valorfist", id = 10838, m = 1422, x = 42.70, y = 84.03 },
	-- The Argent Dawn Commission (quest 5401): Wowhead Forever, 1 Jan 2027.
	pureheart = { npc = "Argent Officer Pureheart", id = 10840, m = 1422, x = 43, y = 83.5, w = true },
	theldanis = { npc = "High Priest Thel'danis", id = 1854, m = 1422, x = 52.09, y = 83.35 },
	-- He walks around: Wowhead Forever has him on 9 spots, 23.4-26.8,7-9 (1 Jan 2027). Was 26.98,7.30 (also on his walk); now
	-- the same point as the priest chains and the trainer list.
	rohan = { npc = "High Priest Rohan", id = 11406, m = 1455, x = 24.72, y = 8.14, z = true },
	grimand = { npc = "Grimand Elmore", id = 1416, m = 1453, x = 59.71, y = 33.77 },
	merideth = { npc = "Merideth Carlson", id = 2357, m = 1424, x = 52.18, y = 55.50 },
	-- Inside a dungeon: the arrow points at the Dire Maul West door / the stairs to Scholomance (AFGELEID).
	equineSpirit = { npc = "Ancient Equine Spirit", id = 14566, m = 1444, x = 60.32, y = 30.16 },
	fallenCharger = { npc = "Darkreaver's Fallen Charger", id = 14568, m = 1422, x = 69.94, y = 74.03 },
	-- Horde (Undead)
	sarvis = { npc = "Shadow Priest Sarvis", id = 1569, m = 1420, x = 30.84, y = 66.20 },
	aramis = { npc = "Aramis Hammerhand", id = 244808, m = 1420, x = 31.11, y = 66.38 }, -- Rob measured 11 Nov 2026 (ForeverTrainerSpots.lua)
	shari = { npc = "Shari Stilwell", id = 246152, m = 1420, x = 60.20, y = 52.50, z = true },
	breton = { npc = "Breton Samuels", id = 246349, m = 1420, x = 21.85, y = 45.21 },
	jorin = { npc = "Jorin Croge", id = 246393, m = 1420, x = 22.70, y = 44.68 },
	danitha = { npc = "Danitha Morr", id = 246378, m = 1420, x = 22.09, y = 44.66 },
	sylvanas = { npc = "Lady Sylvanas Windrunner", id = 10181, m = 1458, x = 58.06, y = 91.78 },
	tanis = { npc = "Tanis Alderwood", id = 257648, m = 1458, x = 65.45, y = 37.47 },
	billmuth = { npc = "Deathguard Billmuth", id = 257655, m = 1420, x = 21.9, y = 44.5 },
	falgan = { npc = "Deathguard Falgan", id = 257663, m = 1420, x = 86.7, y = 47.7 },
	trevan = { npc = "Trevan Rol", id = 248840, m = 1421, x = 43.3, y = 41.0 },
	baldren = { npc = "Deathguard Baldren", id = 259611, m = 1421, x = 45.8, y = 41.8 },
	charredRemains = { npc = "Charred Remains", m = 1421, x = 64.9, y = 34.4 }, -- an object: no id, English name
	luminaFenris = { npc = "Lumina Windsinger", id = 248755, m = 1421, x = 65.5, y = 23.5 },
	luminaSepulcher = { npc = "Lumina Windsinger", id = 259620, m = 1421, x = 43.3, y = 41.0 },
	ulric = { npc = "Ulric Frostveil", id = 259649, m = 1440, x = 11.8, y = 34.5 },
	ott = { npc = "Ott", id = 3539, m = 1424, x = 60.4, y = 26.2 },
	garen = { npc = "Garen Largo", id = 260093, m = 1458, x = 47.39, y = 14.89, z = true },
	-- Forsaken Charger (60), 1 Dec 2026. Zayus: Wowhead Forever tooltip, 4 spawns 35.2-35.8 / 87.2-87.6 (middle; not in
	-- Zygor). Nathanos: Zygor Horde dungeon guide (Eastern Plaguelands 22.23,63.52; Wowhead also has 22.2,63.4/63.6).
	zayus = { npc = "Zayus", id = 5994, m = 1454, x = 35.5, y = 87.4, w = true },
	nathanos = { npc = "Nathanos Blightcaller", id = 11878, m = 1423, x = 22.23, y = 63.52, z = true },
	-- Objective places (no NPC)
	defiasWizards = { m = 1429, x = 74.07, y = 51.57 },
	darkIronSpies = { m = 1426, x = 77.39, y = 61.27 },
	bailorsOre = { m = 1432, x = 71.62, y = 21.55 },
	deadmines = { m = 1436, x = 42.57, y = 71.83 },
	bfd = { m = 1440, x = 14.12, y = 13.88 },
	scourgestones = { m = 1422, x = 40.65, y = 70.27 },
	terrordale = { m = 1423, x = 15.97, y = 25.26 },
	stratGate = { m = 1423, x = 41.43, y = 17.71 },
	deathguards = { m = 1420, x = 31.98, y = 64.72 },
	vileFin = { m = 1420, x = 14.68, y = 54.75 },
	hilda = { m = 1420, x = 21.95, y = 47.24 },
	ander = { m = 1420, x = 25.41, y = 50.41 },
	lumberCellar = { m = 1420, x = 10.42, y = 65.69 },
	gelhardt = { m = 1420, x = 11.53, y = 64.21 },
	tarnished = { m = 1420, x = 12.87, y = 63.45 },
	oldFireEye = { m = 1421, x = 49.4, y = 86.8 },
}
local PA = PA_P

-- The horse feed quest (7645 at Merideth, 97186 at Nathanos) is asked inside 7643 / 97182. GEMETEN Wowhead Forever, 1 Jan
-- 2027, both: 20 Enriched Manna Biscuits 13724 and Money:50. Asked before the trip, until the feed 18775 is in your bags
-- or that quest is done.
local function HorseFeedPre(feedQuest, giver)
	return {
		{ items = { 13724, 18775 }, count = 20, unlessDone = { feedQuest }, textKey = "FCQ_PRE_PA_BISCUITS" },
		{ gold = 500000, unlessItem = 18775, unlessDone = { feedQuest }, at = giver },
	}
end

CHAINS.PALADIN = {
	-- Redemption (12). DWGN: there is no Gnome paladin (CharBaseInfo), so the extra race does nothing.
	{ key = "redemption", spell = 7328, level = 12, faction = "Alliance", races = HUM, quests = {
		{ q = 2998, alt = { 3681 }, from = PA.wilhelm, to = PA.duthorian },
		{ q = 1641, from = PA.duthorian, to = PA.duthorian },
		{ q = 1642, item = 6775, from = PA.duthorian, to = PA.duthorian },
		{ q = 1643, from = PA.duthorian, to = PA.stephanie },
		{ q = 1644, from = PA.stephanie, objs = { O(nil, "FCQ_OBJ_PA_LINEN", 1) }, to = PA.stephanie },
		{ q = 1780, from = PA.stephanie, to = PA.duthorian },
		{ q = 1781, from = PA.duthorian, to = PA.gazin },
		-- lost: 1790 "The Symbol of Life" from Duthorian 6171 after 1781 (GEMETEN Polestar Quests.lua:1511; Spoken text:
		-- "If for some reason you fail to help Gazin and Henze, then return to me and I will give you another Symbol of Life").
		{ q = 1786, from = PA.gazin, objs = { O(PA.henze, "FCQ_OBJ_PA_RESURRECT") }, to = PA.henze,
			lost = { q = 1790, name = "The Symbol of Life", from = PA.duthorian, item = 6866 } }, -- 6866 Symbol of Life
		{ q = 1787, from = PA.henze, objs = { O(PA.defiasWizards, "FCQ_OBJ_PA_DEFIAS_SCRIPT", 1) }, to = PA.gazin },
		{ q = 1788, from = PA.gazin, to = PA.duthorian },
	} },
	{ key = "redemption", spell = 7328, level = 12, faction = "Alliance", races = DWGN, quests = {
		{ q = 2999, alt = { 2997, 3000 }, from = PA.brandur, to = PA.tiza },
		{ q = 1645, from = PA.tiza, to = PA.tiza },
		{ q = 1646, item = 6916, from = PA.tiza, to = PA.tiza },
		{ q = 1647, from = PA.tiza, to = PA.johnTurner },
		{ q = 1648, from = PA.johnTurner, objs = { O(nil, "FCQ_OBJ_PA_LINEN", 1) }, to = PA.johnTurner },
		{ q = 1778, from = PA.johnTurner, to = PA.tiza },
		{ q = 1779, from = PA.tiza, to = PA.muiredon },
		-- lost: 1789 "The Symbol of Life" from Tiza 6179 after 1779 (GEMETEN Polestar Quests.lua:1510; same Spoken text).
		{ q = 1783, from = PA.muiredon, objs = { O(PA.narm, "FCQ_OBJ_PA_RESURRECT") }, to = PA.narm,
			lost = { q = 1789, name = "The Symbol of Life", from = PA.tiza, item = 6866 } },
		{ q = 1784, from = PA.narm, objs = { O(PA.darkIronSpies, "FCQ_OBJ_PA_DARKIRON_SCRIPT", 1) }, to = PA.muiredon },
		{ q = 1785, from = PA.muiredon, to = PA.tiza },
	} },
	-- Verigan's Fist (20). The two side quests of 1654 stand first, so they are asked before the dungeons; they open
	-- after 1653 (AFGELEID). 1652 also teaches Sense Undead 5502 (Wowhead).
	-- doneAfter 1654 (6 Dec 2026, same Discord report on the Horde twin): 1654 asks for the ore and the gems.
	{ key = "veriganore", nameKey = "FCQ_CHAIN_PA_VERIGAN_ORE", level = 20, needs = 1653, doneAfter = 1654,
		faction = "Alliance", quests = {
		{ q = 1655, from = PA.bailor, objs = { O(PA.bailorsOre, "FCQ_OBJ_PA_ORECRATE", 1) }, to = PA.bailor } } },
	{ key = "verigangem", nameKey = "FCQ_CHAIN_PA_VERIGAN_GEM", level = 20, needs = 1653, doneAfter = 1654,
		faction = "Alliance", quests = {
		{ q = 1442, from = PA.thundris, objs = { O(PA.bfd, "FCQ_OBJ_PA_KORGEM", 1) }, to = PA.thundris } } },
	{ key = "verigan", nameKey = "FCQ_CHAIN_PA_VERIGAN", level = 20, faction = "Alliance", quests = {
		{ q = 1793, alt = { 1794 }, from = PA.duthorian, to = PA.duthorian },
		{ q = 1649, item = 6776, from = PA.duthorian, to = PA.duthorian },
		{ q = 1650, from = PA.duthorian, to = PA.daphne },
		{ q = 1651, from = PA.daphne, objs = { O(PA.daphne, "FCQ_OBJ_PA_DEFEND_DAPHNE", 1) }, to = PA.daphne },
		{ q = 1652, from = PA.daphne, to = PA.duthorian },
		{ q = 1653, from = PA.duthorian, to = PA.jordan },
		{ q = 1654, from = PA.jordan, objs = {
			O(PA.bailor, "FCQ_OBJ_PA_ORE", 2),
			O(PA.thundris, "FCQ_OBJ_PA_PURIFIEDGEM", 4),
			O(PA.deadmines, "FCQ_OBJ_PA_LUMBER", 1),
			O(nil, "FCQ_OBJ_PA_HAMMER", 3),
		}, to = PA.jordan },
		{ q = 1806, from = PA.jordan, to = PA.jordan },
	} },
	-- Warhorse (40). A collection mount in Forever? Whether the spell check sees it = NOT measured; the chain also ends
	-- once 1661 is done.
	{ key = "warhorse", spell = 13819, level = 40, faction = "Alliance", quests = {
		{ q = 4485, alt = { 4486 }, from = PA.arthur, to = PA.duthorian },
		{ q = 1661, from = PA.duthorian, to = PA.duthorian },
	} },
	-- Level 50 (quest level 52): an item to choose. Brandur Ironhammer in Ironforge gives 8415 too.
	{ key = "mightstone", nameKey = "FCQ_CHAIN_PA_MIGHTSTONE", level = 50, faction = "Alliance", quests = {
		{ q = 8415, from = PA.grayson, to = PA.ashlam },
		{ q = 8414, from = PA.ashlam, objs = { O(PA.scourgestones, "FCQ_OBJ_PA_SCOURGESTONES", 1) }, to = PA.theldanis,
			-- Argent Dawn Commission, Seal of the Dawn, Rune of the Dawn: one of them must be WORN (DB2: an on-equip effect).
			-- The item count sees worn and bags, not the bank; that you must put it on is in the objective's text.
			pre = { { items = { 12846, 13209, 19812 }, open = true, place = PA.pureheart, textKey = "FCQ_PRE_PA_COMMISSION" } } },
		{ q = 8416, from = PA.theldanis, to = PA.ashlam },
		{ q = 8418, from = PA.ashlam, objs = {
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_AMBER", 1),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_BLUE", 2),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_GREEN", 3),
		}, to = PA.ashlam },
	} },
	-- Charger (60). 7645 (Merideth's horse feed) is asked inside 7643.
	{ key = "charger", spell = 23214, level = 60, faction = "Alliance", quests = {
		{ q = 7638, alt = { 7670 }, from = PA.duthorian, to = PA.grayson },
		-- 7637: "a donation of 150 gold", Requirements Money:150 (Wowhead Forever, GEMETEN, 18 Nov 2026).
		{ q = 7637, from = PA.grayson, to = PA.rohan, pre = { { gold = 1500000, at = PA.rohan } } },
		{ q = 7639, from = PA.rohan, to = PA.grayson },
		{ q = 7640, from = PA.grayson, objs = { O(PA.terrordale, "FCQ_OBJ_PA_TERRORDALE", 1) }, to = PA.grayson },
		{ q = 7641, from = PA.grayson, to = PA.grimand },
		{ q = 7642, from = PA.grimand, objs = {
			O(PA.stratGate, "FCQ_OBJ_PA_HOLYWATER", 1),
			O(nil, "FCQ_OBJ_PA_ARTHAS", 2),
			O(nil, "FCQ_OBJ_PA_RUNECLOTH", 3),
			O(nil, "FCQ_OBJ_PA_ARCANITE", 4),
		}, to = PA.grimand,
			-- Money:150 too (Wowhead Forever, GEMETEN by the second check, 18 Nov 2026).
			-- turn = true: only once the four objectives are done, so the Stratholme steps still show first.
			pre = { { gold = 1500000, at = PA.grimand, turn = true } } },
		{ q = 7648, from = PA.grimand, to = PA.grayson },
		{ q = 7643, from = PA.grayson, objs = { O(PA.merideth, "FCQ_OBJ_PA_HORSEFEED", 1) }, to = PA.equineSpirit,
			pre = HorseFeedPre(7645, PA.merideth) },
		{ q = 7644, from = PA.equineSpirit, to = PA.grayson },
		{ q = 7646, from = PA.grayson, objs = { O(nil, "FCQ_OBJ_PA_AZEROTHIAN", 1), O(nil, "FCQ_OBJ_PA_BLACKDIAMOND", 2) },
			to = PA.grayson },
		-- Open the satchel (objective 2 = the barding), then the Scholomance fight (objective 1 = the soul).
		-- lost: 7666 "Again Into the Great Ossuary" from Grayson 928 after 7647, a new Divination Scryer (GEMETEN Polestar
		-- Quests.lua:3194; Spoken text: "perhaps you'd like to take another one with you").
		{ q = 7647, from = PA.grayson, objs = { O(nil, "FCQ_OBJ_PA_SATCHEL", 2), O(PA.fallenCharger, "FCQ_OBJ_PA_SCRYER", 1) },
			to = PA.fallenCharger, lost = { q = 7666, name = "Again Into the Great Ossuary", from = PA.grayson,
				obj = "FCQ_OBJ_PA_SCRYER", item = 18746 } }, -- 18746 Divination Scryer (ItemSparse 71309)
	} },

	-- Undead. Holy Light (2): opens after The Mindless Ones 364 (Spoken prev). The spell comes when you take 90902
	-- (AFGELEID), so the chain may end there; the quest itself is then in your log.
	{ key = "holylight", spell = 635, level = 2, needs = 364, faction = "Horde", races = UD, quests = {
		{ q = 98601, from = PA.sarvis, to = PA.aramis },
		{ q = 90902, from = PA.aramis, objs = { O(PA.deathguards, "FCQ_OBJ_PA_HEAL_DEATHGUARDS", 1) }, to = PA.aramis },
	} },
	-- Bandarion Keep (from 8): a mace and a shield. Optional; Making Repairs is a side quest of Jorin Croge.
	{ key = "keep", nameKey = "FCQ_CHAIN_PA_KEEP", level = 8, faction = "Horde", races = UD, quests = {
		{ q = 91282, from = PA.shari, to = PA.breton },
		{ q = 91285, from = PA.breton, objs = {
			O(PA.vileFin, "FCQ_OBJ_PA_VILEFIN_ATTACKERS", 1), O(PA.vileFin, "FCQ_OBJ_PA_VILEFIN_SEERS", 2) }, to = PA.breton },
		{ q = 91294, from = PA.breton, objs = {
			O(PA.jorin, "FCQ_OBJ_PA_TOUR_JORIN", 2), O(PA.hilda, "FCQ_OBJ_PA_TOUR_HILDA", 1),
			O(PA.ander, "FCQ_OBJ_PA_TOUR_ANDER", 3), O(PA.danitha, "FCQ_OBJ_PA_TOUR_DANITHA", 4) }, to = PA.danitha },
		{ q = 91316, from = PA.jorin, objs = { O(PA.lumberCellar, "FCQ_OBJ_PA_STURDY_LUMBER", 1) }, to = PA.jorin },
		{ q = 91317, from = PA.danitha, objs = {
			O(PA.gelhardt, "FCQ_OBJ_PA_GELHARDT", 1), O(PA.tarnished, "FCQ_OBJ_PA_DRUDGES", 2),
			O(PA.tarnished, "FCQ_OBJ_PA_ZEALOTS", 3) }, to = PA.danitha },
		{ q = 95803, from = PA.danitha, to = PA.sylvanas },
	} },
	-- Redemption (12), NEW in Forever. The Scarlet camp is at Falgan's spot in Venomweb Vale (AFGELEID).
	{ key = "redemption", spell = 7328, level = 12, faction = "Horde", races = UD, quests = {
		{ q = 94427, from = PA.danitha, to = PA.tanis },
		{ q = 94434, from = PA.tanis, objs = { O(nil, "FCQ_OBJ_PA_LINEN", 1) }, to = PA.tanis },
		{ q = 94435, from = PA.tanis, to = PA.danitha },
		{ q = 94436, from = PA.danitha, to = PA.billmuth },
		{ q = 94438, from = PA.billmuth, objs = { O(PA.falgan, "FCQ_OBJ_PA_RESURRECT_UD", 1) }, to = PA.falgan },
		{ q = 94440, from = PA.falgan, objs = { O(PA.falgan, "FCQ_OBJ_PA_ATTACK_PLANS", 1) }, to = PA.billmuth },
		{ q = 94441, from = PA.billmuth, to = PA.danitha },
	} },
	-- Wolfsbane (item 267369), NEW in Forever. 91858 can be taken from level 18, 95036 needs 20: level 20 here.
	-- doneAfter 95036: that quest asks for the 4 purified gems (objective below), so once it is in, this one is not needed.
	{ key = "wolfsbanegem", nameKey = "FCQ_CHAIN_PA_WOLFSBANE_GEM", level = 20, needs = 95034, doneAfter = 95036,
		faction = "Horde", races = UD,
		quests = { { q = 95042, from = PA.ulric, objs = { O(PA.bfd, "FCQ_OBJ_PA_KORGEM", 1) }, to = PA.ulric } } },
	{ key = "wolfsbane", nameKey = "FCQ_CHAIN_PA_WOLFSBANE", level = 20, faction = "Horde", races = UD, quests = {
		{ q = 91858, from = PA.danitha, to = PA.trevan },
		{ q = 91859, from = PA.trevan, to = PA.baldren },
		{ q = 91860, from = PA.baldren, to = PA.charredRemains },
		{ q = 91861, from = PA.charredRemains, to = PA.luminaFenris },
		{ q = 91862, from = PA.luminaFenris, objs = { O(PA.luminaFenris, "FCQ_OBJ_PA_FENRIS_KEY", 1) }, to = PA.luminaFenris },
		{ q = 96204, from = PA.luminaFenris, objs = { O(PA.luminaFenris, "FCQ_OBJ_PA_ESCORT_LUMINA", 1) }, to = PA.luminaSepulcher },
		{ q = 95034, from = PA.luminaSepulcher, objs = { O(PA.luminaSepulcher, "FCQ_OBJ_PA_TALK_LUMINA", 1) },
			to = PA.luminaSepulcher },
		{ q = 95036, from = PA.luminaSepulcher, objs = {
			O(PA.trevan, "FCQ_OBJ_PA_WEAPON_NOTES", 1),
			O(PA.ulric, "FCQ_OBJ_PA_PURIFIEDGEM", 4),
			O(PA.deadmines, "FCQ_OBJ_PA_LUMBER", 2),
			O(nil, "FCQ_OBJ_PA_SILVER_INGOT", 3),
		}, to = PA.trevan },
		{ q = 95111, from = PA.trevan, to = PA.ott },
		{ q = 95125, from = PA.ott, objs = { O(PA.ott, "FCQ_OBJ_PA_WATCH_OTT", 1) }, to = PA.ott },
		{ q = 95126, from = PA.ott, to = PA.trevan },
		{ q = 95140, from = PA.luminaSepulcher, objs = { O(PA.oldFireEye, "FCQ_OBJ_PA_OLD_FIREEYE", 1) }, to = PA.luminaSepulcher },
	} },
	-- Warhorse (40), NEW in Forever. Alodan the Hopeful in Thunder Bluff gives 97022 too.
	{ key = "warhorse", spell = 1279399, level = 40, faction = "Horde", races = UD, quests = {
		{ q = 97022, from = PA.garen, to = PA.danitha },
		{ q = 94971, from = PA.danitha, to = PA.danitha },
	} },
	-- Forsaken Charger (60), NEW in Forever (built 1 Dec 2026; research C:\Users\RobHu\Tools\verhuizing\
	-- F4_undead_charger_2026-12-01.md, mh-research). GEMETEN: 12 quests 97174-97180 + 97182-97186 (QuestV2 wowf 71139, no
	-- 97181), names/objectives/gold (Wowhead Forever tooltips), Mount 3001 = spell 1296534 behind PlayerCondition 157535
	-- (Undead paladin, PrevQuestID 97185). Players finished it 14 and 19 Nov; Blizzard's hotfix of 25 Nov names "Justice
	-- and Retribution" (it also teaches Journeyman Riding 33391 since then).
	-- Strict: two branches run side by side (Zayus' censer, Ott's barding). needs AFGELEID from Zygor Chains.lua + Polestar
	-- (cross-check only); 97182 waits for 97180 because it hands you the barding back (guides + the Alliance order).
	-- AFGELEID: 97182 ends and 97183 starts at the Ancient Equine Spirit (Dire Maul West), 97185 ends at Darkreaver's
	-- Fallen Charger (Scholomance); the objective indexes (tooltip order). 97186 (Nathanos' horse feed, 50 gold) is asked
	-- inside 97182, like 7645 in the Alliance chain. Breton Samuels stands next to Danitha; Garen Largo (Undercity) and
	-- Alodan the Hopeful (Thunder Bluff) give 97174 too (same quest id).
	{ key = "charger", spell = 1296534, level = 60, faction = "Horde", races = UD, strict = true, quests = {
		{ q = 97174, from = PA.breton, to = PA.danitha },
		-- 97175: "donation" Money:150, paid to Zayus in Orgrimmar (Wowhead Forever, GEMETEN).
		{ q = 97175, needs = { 97174 }, from = PA.danitha, to = PA.zayus, pre = { { gold = 1500000, at = PA.zayus } } },
		{ q = 97177, needs = { 97175 }, from = PA.zayus, to = PA.danitha },
		{ q = 97176, needs = { 97177 }, from = PA.danitha, objs = { O(PA.terrordale, "FCQ_OBJ_PA_TERRORDALE", 1) },
			to = PA.danitha },
		{ q = 97178, needs = { 97174 }, from = PA.danitha, to = PA.ott },
		{ q = 97179, needs = { 97178 }, from = PA.ott, objs = {
			O(PA.stratGate, "FCQ_OBJ_PA_HOLYWATER", 1),
			O(nil, "FCQ_OBJ_PA_ARTHAS", 2),
			O(nil, "FCQ_OBJ_PA_RUNECLOTH", 3),
			O(nil, "FCQ_OBJ_PA_ARCANITE", 4),
		}, to = PA.ott,
			-- Money:150 (Wowhead Forever, GEMETEN); paid at the hand-in, so the Stratholme steps show first.
			pre = { { gold = 1500000, at = PA.ott, turn = true } } },
		{ q = 97180, needs = { 97179 }, from = PA.ott, to = PA.danitha },
		{ q = 97182, needs = { 97176, 97180 }, from = PA.danitha, objs = { O(PA.nathanos, "FCQ_OBJ_PA_HORSEFEED", 1) },
			to = PA.equineSpirit, pre = HorseFeedPre(97186, PA.nathanos) },
		{ q = 97183, needs = { 97182 }, from = PA.equineSpirit, to = PA.danitha },
		{ q = 97184, needs = { 97183 }, from = PA.danitha,
			objs = { O(nil, "FCQ_OBJ_PA_AZEROTHIAN", 1), O(nil, "FCQ_OBJ_PA_BLACKDIAMOND", 2) }, to = PA.danitha },
		-- Danitha's Satchel 276785 (the Scryer + the barding), then the Scholomance fight: objective 1 = Spirit of
		-- Retribution, 2 = the barding (tooltip order; same shape as 7647).
		{ q = 97185, needs = { 97184 }, from = PA.danitha,
			objs = { O(nil, "FCQ_OBJ_PA_SATCHEL", 2), O(PA.fallenCharger, "FCQ_OBJ_PA_SCRYER", 1) }, to = PA.fallenCharger },
	} },
}

--[[ Mage (17 Nov 2026, Bouwchat 17-11; researched by mh-research on Fable). All facts:
	docs/forever/MAGE_CLASSQUESTS_2026-11-17.md: Zygor Forever "Mage Class Quests" + Common + the Sunken Temple dungeon
	guide, Spoken, wago DB2 1.60.1.70938 (local cache), Wowhead Forever, Icy Veins DB, azeroth.wiki, Polestar, HandyNotes.
	GEMETEN on Wowhead Forever: 7463 teaches Conjure Water 10140, 9364 teaches Polymorph 28272 (the pig), 97286 teaches
	Study 1302508. There are no rank quests and no teleport or portal quests (trainers). Mage races (CharBaseInfo): Human,
	Gnome, High Order Skyborne, Orc, Troll, Undead.
	NEW in Forever: Boughs in the Wind (93791-93797), Research Access (97286), A Lesson in Literacy (82084), Scalebeard
	(90789; shares its completion bit with 9362 Warlord Krellian).
	AFGELEID: which race walks which route; that a pointer quest may be skipped (Troll starts at 1884, Skyborne at 1861);
	Orc and Skyborne on the level 15 and 26 chains (sources disagree: item chains, so at worst the line leaves "Do this
	now" 10 levels later); 90789 before 9362; the trainer per race from level 30; level 6 for Study; Lydros' place = the
	Dire Maul West door; the objective index. 1955 has no objective index on purpose (Wowhead shows two lines).
	1948 runs beside 1949-1951: its own chain, first. Not built: Tabetha's Task / Tiara of the Deep (any class), The
	Arcanist's Cookbook (starts from an item), the level 1 letters (experience only). Destroy Morphaz pays Glacial Spike
	20035 (Wowhead Forever, 17 Nov); that it is missing from the local ItemSparse 70938 proves nothing (hotfix items).
	Zygor mistakes not copied: ding 15 before the level 10 quest, |q 18299 (= 7463), Return to the Marsh at 40 (= 35). ]]
local MA_P = {
	zaldimar = { npc = "Zaldimar Wefhellt", id = 328, m = 1429, x = 43.25, y = 66.19, z = true },
	jennea = { npc = "Jennea Cannon", id = 5497, m = 1453, x = 49.50, y = 85.84, z = true },
	magis = { npc = "Magis Sparkmantle", id = 1228, m = 1426, x = 47.50, y = 52.08, z = true },
	bink = { npc = "Bink", id = 5144, m = 1455, x = 27.24, y = 8.29, z = true },
	dink = { npc = "Dink", id = 7312, m = 1455, x = 27.16, y = 8.56, z = true },
	anathamaas = { npc = "Anathamaas Aetherwind", id = 252373, m = 2521, x = 65.80, y = 80.50, z = true },
	belann = { npc = "Belann Windwood", id = 256507, m = 2521, x = 62.90, y = 77.44 },
	wynne = { npc = "Wynne Larson", id = 1309, m = 1453, x = 51.84, y = 83.51 },
	andromath = { npc = "High Sorcerer Andromath", id = 5694, m = 1453, x = 48.71, y = 87.61 },
	maginor = { npc = "Maginor Dumas", id = 331, m = 1453, x = 49.24, y = 87.78, z = true },
	garion = { npc = "Garion Wendell", id = 211033, m = 1453, x = 48.9, y = 86.5 },
	uthelnay = { npc = "Uthel'nay", id = 7311, m = 1454, x = 39.16, y = 86.27, z = true },
	unthuwa = { npc = "Un'Thuwa", id = 5880, m = 1411, x = 56.31, y = 75.11, z = true },
	cain = { npc = "Cain Firesong", id = 2128, m = 1420, x = 61.97, y = 52.47, z = true },
	anastasia = { npc = "Anastasia Hartwell", id = 4568, m = 1458, x = 85.14, y = 10.03, z = true },
	josef = { npc = "Josef Gregorian", id = 4576, m = 1458, x = 70.75, y = 30.69 },
	deino = { npc = "Deino", id = 5885, m = 1454, x = 38.45, y = 86.14, z = true },
	kilhala = { npc = "Kil'hala", id = 3484, m = 1413, x = 52.20, y = 31.70 },
	pierce = { npc = "Pierce Shackleton", id = 4567, m = 1458, x = 85.44, y = 13.50, z = true },
	owen = { npc = "Owen Thadd", id = 211022, m = 1458, x = 73.4, y = 33.0 },
	tabetha = { npc = "Tabetha", id = 6546, m = 1445, x = 46.06, y = 57.09 },
	tirth = { npc = "Magus Tirth", id = 6548, m = 1441, x = 78.29, y = 75.70 },
	sanath = { npc = "Sanath Lim-yo", id = 8395, m = 1447, x = 28.11, y = 50.09 },
	-- Lydros stands inside Dire Maul (the Athenaeum): the arrow points at the West door (AFGELEID).
	lydros = { npc = "Lorekeeper Lydros", id = 14368, m = 1444, x = 60.32, y = 30.16 },
	-- Objective places (no NPC).
	mirrorLake = { m = 1429, x = 28.78, y = 61.47 },
	toolbox = { m = 1426, x = 27.7, y = 36.4 },
	bough = { m = 2521, x = 48.72, y = 67.77 },
	juju = { m = 1411, x = 67.76, y = 83.50 },
	snapdragons = { m = 1420, x = 76.94, y = 62.38 },
	cofferChestSW = { m = 1453, x = 49.54, y = 85.61 },
	cantationSW = { m = 1453, x = 49.62, y = 85.40 },
	blueRecluse = { m = 1453, x = 51.12, y = 95.56 },
	riftGems = { m = 1432, x = 35.85, y = 22.58 },
	cofferChestUC = { m = 1458, x = 85.65, y = 10.00 },
	alchemist = { m = 1458, x = 52.99, y = 74.92 },
	manaGems = { m = 1421, x = 62.26, y = 64.24 },
	treatise = { m = 1433, x = 73.78, y = 47.64 },
	-- Carrion Recluse 949 (25-26), 1 Jan 2027: 15 of its 77 Wowhead Forever spawns within 2 of this point, none within 4 of
	-- the old one (31.38,26.95). That it drops the silk: one addon's drop data (candidate) -> TESTLIJST.
	spiderSilk = { m = 1431, x = 20.0, y = 43.1 },
	xavian = { m = 1440, x = 76.33, y = 41.43 },
	sisters = { m = 1440, x = 58.61, y = 59.49 },
	plucky = { m = 1441, x = 79.60, y = 75.60 },
	witherbark = { m = 1417, x = 66.66, y = 64.37 },
	bramble = { m = 1417, x = 52.06, y = 50.69 },
	summoners = { m = 1443, x = 53.34, y = 79.05 },
	demon = { m = 1445, x = 46.04, y = 57.10 },
	uldaman = { m = 1418, x = 65.05, y = 43.45 },
	surges = { m = 1445, x = 45.85, y = 56.76 },
	-- Primitive Owlbeast 2928 (44-45), 1 Jan 2027: the first place from the old point (55.2,51.4, only Savage Owlbeasts 2929)
	-- where they are in the majority: Wowhead Forever has 11 of 2928 and 2 of 2929 within 2. Drop seen for 2928, not for 2929
	-- (one addon's drop data, candidate).
	owlbeasts = { m = 1425, x = 50.1, y = 57.3 },
	zukkash = { m = 1444, x = 75.4, y = 61.4 },
	zulfarrak = { m = 1446, x = 38.7, y = 19.5 },
	dust = { m = 1447, x = 56.94, y = 29.30 },
	coral = { m = 1447, x = 47.65, y = 43.93 },
	dmEast = { m = 1444, x = 64.85, y = 30.18 },
	scalebeard = { m = 1447, x = 54.20, y = 48.60 },
}
local MA = MA_P

-- Level 10: one staff-or-orb quest per character (1861/1880 and 1882/1884 share a completion bit in QuestV2), so each
-- route names the other as alt.
local function MaFocus(faction, races, quests)
	return { key = "focus", nameKey = "FCQ_CHAIN_MA_FOCUS", level = 10, faction = faction, races = races, quests = quests }
end
local MA_MIRROR = { q = 1861, alt = { 1880 }, from = MA.jennea, objs = { O(MA.mirrorLake, "FCQ_OBJ_MA_MIRRORLAKE", 1) },
	to = MA.jennea }
local MA_JUJU = { q = 1884, alt = { 1882 }, from = MA.unthuwa, objs = { O(MA.juju, "FCQ_OBJ_MA_JUJU", 1) }, to = MA.unthuwa }

-- Level 15: the robe. Orc and Skyborne: the sources disagree whether they may take it (not seen in game).
local function MaRobeA(races, starter)
	return { key = "robe", nameKey = "FCQ_CHAIN_MA_ROBE_A", level = 15, faction = "Alliance", races = races, quests = {
		{ q = 1919, from = starter, to = MA.jennea },
		{ q = 1920, from = MA.jennea, objs = {
			O(MA.cofferChestSW, "FCQ_OBJ_MA_COFFERCHEST", 2),
			O(MA.cantationSW, "FCQ_OBJ_MA_CANTATION", 3),
			O(MA.blueRecluse, "FCQ_OBJ_MA_COFFERS_A", 1),
		}, to = MA.jennea },
		{ q = 1921, from = MA.jennea, objs = { O(MA.riftGems, "FCQ_OBJ_MA_RIFTGEMS", 2), O(nil, "FCQ_OBJ_MA_LINEN", 1) },
			to = MA.wynne },
		{ q = 1941, from = MA.wynne, to = MA.wynne },
	} }
end
local function MaRobeH(races, starter)
	return { key = "robe", nameKey = "FCQ_CHAIN_MA_ROBE_H", level = 15, faction = "Horde", races = races, quests = {
		{ q = 1959, from = starter, to = MA.anastasia },
		{ q = 1960, from = MA.anastasia, objs = {
			O(MA.cofferChestUC, "FCQ_OBJ_MA_COFFERCHEST", 2),
			O(MA.cofferChestUC, "FCQ_OBJ_MA_CANTATION", 3),
			O(MA.alchemist, "FCQ_OBJ_MA_COFFERS_H", 1),
		}, to = MA.anastasia },
		{ q = 1961, from = MA.anastasia, objs = { O(MA.manaGems, "FCQ_OBJ_MA_MANAGEMS", 2), O(nil, "FCQ_OBJ_MA_LINEN", 1) },
			to = MA.josef },
		{ q = 1962, from = MA.josef, to = MA.josef },
	} }
end
local function MaGarmentA(races, starter)
	return { key = "garment", nameKey = "FCQ_CHAIN_MA_GARMENT_A", level = 26, faction = "Alliance", races = races, quests = {
		{ q = 1939, from = starter, to = MA.andromath },
		{ q = 1938, from = MA.andromath, objs = { O(MA.treatise, "FCQ_OBJ_MA_TREATISE", 1) }, to = MA.andromath },
		{ q = 1940, from = MA.andromath, objs = { O(MA.spiderSilk, "FCQ_OBJ_MA_SILK", 1) }, to = MA.wynne },
		{ q = 1942, from = MA.wynne, to = MA.wynne },
	} }
end

CHAINS.MAGE = {
	MaFocus("Alliance", HUM, { { q = 1860, alt = { 1879 }, from = MA.zaldimar, to = MA.jennea }, MA_MIRROR }),
	MaFocus("Alliance", GNO, {
		{ q = 1879, alt = { 1860 }, from = MA.magis, to = MA.bink },
		{ q = 1880, alt = { 1861 }, from = MA.bink, objs = { O(MA.toolbox, "FCQ_OBJ_MA_GIZMONITOR", 1) }, to = MA.bink },
	}),
	-- Skyborne: NEW in Forever. The wand on Zephras Isle first (table order), Mirror Lake once they reach Stormwind
	-- (1860 is an optional Alliance pointer, not a gate: AllTheThings marks it a breadcrumb, M1 corrected 23 Nov 2026;
	-- Jennea gives 1861 without it: Polestar + AllTheThings, not seen in game).
	{ key = "windbough", nameKey = "FCQ_CHAIN_MA_WINDBOUGH", level = 10, faction = "Alliance", races = SKYBORNE, quests = {
		{ q = 93791, from = MA.anathamaas, to = MA.belann },
		{ q = 93797, from = MA.belann, objs = { O(MA.bough, "FCQ_OBJ_MA_BOUGH", 1) }, to = MA.belann },
	} },
	MaFocus("Alliance", SKYBORNE, { MA_MIRROR }),
	-- 1883 is a pointer from Orgrimmar; a Troll in Sen'jin takes 1884 straight from Un'Thuwa (Polestar).
	MaFocus("Horde", ORC, { { q = 1883, alt = { 1881 }, from = MA.uthelnay, to = MA.unthuwa }, MA_JUJU }),
	MaFocus("Horde", TROLL, { MA_JUJU }),
	MaFocus("Horde", UD, {
		{ q = 1881, alt = { 1883 }, from = MA.cain, to = MA.anastasia },
		{ q = 1882, alt = { 1884 }, from = MA.anastasia, objs = { O(MA.snapdragons, "FCQ_OBJ_MA_SNAPDRAGONS", 1) },
			to = MA.anastasia },
	}),
	MaRobeA(HUMSKY, MA.zaldimar),
	MaRobeA(GNO, MA.dink),
	MaRobeH(ORCTROLL, MA.uthelnay),
	MaRobeH(UD, MA.cain),
	MaGarmentA(HUMSKY, MA.jennea),
	MaGarmentA(GNO, MA.bink),
	{ key = "garment", nameKey = "FCQ_CHAIN_MA_GARMENT_H", level = 26, faction = "Horde", quests = {
		{ q = 1943, from = MA.anastasia, to = MA.deino },
		{ q = 1944, from = MA.deino, objs = { O(MA.xavian, "FCQ_OBJ_MA_XAVIAN", 1) }, to = MA.deino },
		{ q = 1945, from = MA.deino, objs = { O(MA.sisters, "FCQ_OBJ_MA_SISTERS", 1) }, to = MA.kilhala },
		{ q = 1946, from = MA.kilhala, to = MA.kilhala },
	} },
}
-- From level 30 every mage trainer hands out the pointer; the trainer per race is a choice (AFGELEID).
-- c = { faction, races, trainer (1947/1953), giver of Magecraft, librarian }
for _, c in ipairs({
	{ "Alliance", HUMSKY, MA.jennea, MA.maginor, MA.garion },
	{ "Alliance", GNO, MA.bink, MA.dink, MA.garion },
	{ "Horde", ORCTROLL, MA.deino, MA.uthelnay, MA.owen },
	{ "Horde", UD, MA.anastasia, MA.pierce, MA.owen },
}) do
	local faction, races, trainer, master, librarian = c[1], c[2], c[3], c[4], c[5]
	-- NEW in Forever. The librarian only offers 97286 after your first library book: e.wait says so. Study is a recipe in
	-- the Comprehension tab: whether the spell check sees it = NOT measured; the chain also ends once 97286 is done.
	-- low = true (18 Nov 2026, Rob via sparring: "Een studie, laten we inderdaad jouw advies volgen, lager zetten"):
	-- Study comes after every other class quest, and in "Do this now" as a tip after the to-dos, not on top.
	table.insert(CHAINS.MAGE, { key = "study", low = true, spell = 1302508, nameKey = "FCQ_CHAIN_MA_STUDY", level = 6, faction = faction,
		races = races, quests = {
			-- book = true (18 Nov 2026): first a library book, the arrow goes to the nearest one (BookStep).
			{ q = 97286, from = librarian, book = true, wait = "FCQ_WAIT_MA_BOOK", to = librarian },
		} })
	-- Items of Power runs beside 1949-1951 and Mage's Wand needs both: its own chain, BEFORE the wand chain (table order),
	-- open once 1947 is done. The sticks are no objective: one stick or the bramble in your bags counts (a limit).
	table.insert(CHAINS.MAGE, { key = "items", nameKey = "FCQ_CHAIN_MA_ITEMS", level = 30, needs = 1947, faction = faction,
		races = races, quests = {
			{ q = 1948, from = MA.tabetha, objs = {
				-- 10 sticks (Wowhead Forever 1948 "Witherbark Totem Stick x 10", GEMETEN 18 Nov 2026); before, 1 counted.
				O(MA.witherbark, "FCQ_OBJ_MA_STICKS", nil, { 7273, 7272 }, 10),
				O(MA.bramble, "FCQ_OBJ_MA_BRAMBLE", 2),
				O(nil, "FCQ_OBJ_MA_JADE", 1),
			}, to = MA.tabetha },
		} })
	table.insert(CHAINS.MAGE, { key = "wand", nameKey = "FCQ_CHAIN_MA_WAND", level = 30, faction = faction, races = races,
		quests = {
			{ q = 1947, from = trainer, to = MA.tabetha },
			{ q = 1949, from = MA.tabetha, to = MA.tirth },
			{ q = 1950, from = MA.tirth, objs = { O(MA.plucky, "FCQ_OBJ_MA_PLUCKY", 1) }, to = MA.tirth },
			{ q = 1951, from = MA.tirth, objs = { O(RO.sm, "FCQ_OBJ_MA_RITUALS", 1) }, to = MA.tabetha },
			-- Offered a few seconds after 1951 and 1948 are both handed in (Tabetha's ritual).
			{ q = 1952, from = MA.tabetha, wait = "FCQ_WAIT_MA_RITUAL", to = MA.tabetha },
		} })
	table.insert(CHAINS.MAGE, { key = "celestial", nameKey = "FCQ_CHAIN_MA_CELESTIAL", level = 35, faction = faction,
		races = races, quests = {
			{ q = 1953, from = trainer, to = MA.tabetha },
			{ q = 1954, from = MA.tabetha, objs = { O(MA.summoners, "FCQ_OBJ_MA_ORB", 1) }, to = MA.tabetha },
			-- No index on purpose (Wowhead shows two lines, Zygor says /1): waits until the client says complete.
			{ q = 1955, from = MA.tabetha, objs = { O(MA.demon, "FCQ_OBJ_MA_DEMON") }, to = MA.tabetha },
			{ q = 1956, from = MA.tabetha, objs = { O(MA.uldaman, "FCQ_OBJ_MA_POWERSOURCE", 1) }, to = MA.tabetha },
			{ q = 1957, from = MA.tabetha, objs = { O(MA.surges, "FCQ_OBJ_MA_SURGES", 1) }, to = MA.tabetha },
			{ q = 1958, from = MA.tabetha, to = MA.tabetha },
		} })
	-- NEW in Forever. Whether it needs Research Access first = NOT measured.
	table.insert(CHAINS.MAGE, { key = "spellbook", nameKey = "FCQ_CHAIN_MA_SPELLBOOK", level = 42, faction = faction,
		races = races, quests = {
			{ q = 82084, from = librarian, objs = {
				O(MA.owlbeasts, "FCQ_OBJ_MA_QUILL", 1),
				O(MA.zukkash, "FCQ_OBJ_MA_RESIN", 2),
				O(MA.zulfarrak, "FCQ_OBJ_MA_PAPYRUS", 3),
			}, to = librarian },
		} })
	-- Magecraft (50). 8253 pays Glacial Spike 20035 (Wowhead Forever; not in the local ItemSparse = no proof either way).
	table.insert(CHAINS.MAGE, { key = "magecraft", nameKey = "FCQ_CHAIN_MA_MAGECRAFT", level = 50, faction = faction,
		races = races, quests = {
			{ q = 8250, from = master, to = MA.sanath },
			{ q = 8251, from = RO.xylem, objs = { O(MA.dust, "FCQ_OBJ_MA_DUST", 1) }, to = RO.xylem },
			{ q = 8252, from = RO.xylem, objs = { O(MA.coral, "FCQ_OBJ_MA_CORAL", 1) }, to = RO.xylem },
			{ q = 8253, from = RO.xylem, objs = { O(P.sunken, "FCQ_OBJ_MA_SHARD", 1) }, to = RO.xylem },
		} })
	-- Conjure Water Rank 7 (60): the giver stands inside Dire Maul.
	table.insert(CHAINS.MAGE, { key = "water", spell = 10140, nameKey = "FCQ_CHAIN_MA_WATER", level = 60, faction = faction,
		races = races, quests = {
			{ q = 7463, from = MA.lydros, objs = { O(MA.dmEast, "FCQ_OBJ_MA_HYDROSPAWN", 1) }, to = MA.lydros },
		} })
	-- Polymorph: Pig (60). 90789 Scalebeard is NEW and shares its completion bit with 9362 Warlord Krellian: alt.
	table.insert(CHAINS.MAGE, { key = "pig", spell = 28272, nameKey = "FCQ_CHAIN_MA_PIG", level = 60, faction = faction,
		races = races, quests = {
			{ q = 90789, alt = { 9362 }, from = RO.xylem, objs = { O(MA.scalebeard, "FCQ_OBJ_MA_SHELL", 1) }, to = RO.xylem },
			{ q = 9364, from = RO.xylem, objs = { O(MA.coral, "FCQ_OBJ_MA_CLONES", 1) }, to = RO.xylem },
		} })
end

-- Weapon class quests (Rob via sparring: "Oh en 1 t/m 3 mag ook", 18 Nov 2026): data by mh-research (Fable) with
-- a source per line; second check: docs/forever/WAPENQUESTS_*_2026-11-18.md. Pasted here because the warlock
-- chains use MA/PA/RO places defined above. None seen in game.
local WQ_P = {
	-- Warrior, first weapon (level 10)
	thungrim = { npc = "Thun'grim Firegaze", id = 5878, m = 1413, x = 57.23, y = 30.34 }, -- ZY H 23551; WH-F spawn 57.2,30.2 (2)
	ironChest = { m = 1413, x = 55.05, y = 26.66 }, -- Stolen Iron Chest, object 58369: ZY H 23557; WH-F object 55.0,26.6; QF item 6534 (3)
	haggard = { npc = "Marshal Haggard", id = 294, m = 1429, x = 84.5, y = 69.4 }, -- WH-F spawns 84.4-84.6,69.2-69.6 (1 source)
	deadtooth = { m = 1429, x = 88.5, y = 79.3 }, -- Dead-Tooth Jack, npc 6093, level 11 normal: WH-F 12 spawns 86.2-89.6,78.0-80.6 (centre AFGELEID)
	strongbox = { m = 1429, x = 89.4, y = 79.0 }, -- Dead-tooth's Strongbox, object 85563: WH-F 89.3-89.5,78.9-79.0; QF item 6782 (2)
	tormus = { npc = "Tormus Deepforge", id = 6031, m = 1455, x = 48.6, y = 43.0 }, -- WH-F spawns 48.4-49.8,42.4-44.2 (1 source)
	ironband = { m = 1426, x = 77.9, y = 62.2 }, -- Ironband's Strongbox, object 85562: WH-F; QF item 6800 (2)
	eluniteCrates = { m = 1439, x = 31.9, y = 44.0 }, -- Crate of Elunite, object 86492: WH-F 16 spawns 31.1-33.1,42.4-46.6; QF item 6808 (2)
	shadeElura = { m = 1439, x = 31.5, y = 44.8 }, -- Shade of Elura, npc 6133, level 11 normal: WH-F; QF item 6809 (2)
	mathiel = { npc = "Mathiel", id = 6142, m = 1457, x = 59.2, y = 45.5 }, -- WH-F spawns 59.2,45.4-45.6 (1 source)
	coleman = { npc = "Coleman Farthing", id = 1500, m = 1420, x = 61.72, y = 52.29 }, -- ZY H 23588; WH-F 61.8,52.4-52.6 (2)
	-- 30 Nov 2026 (klus 10, the door stop of the Barrow Dens, Sparring 30-11 for Rob: "dezelfde deur-stop"): the racks
	-- stand INSIDE the Agamand Family Crypt (AreaTable 158, GEMETEN wowf 71139). Door = Zygor's "crypt door" 52.25,26.86
	-- (coordinate rule: Rob > HandyNotes > Zygor; neither of the first two measured here).
	cryptDoor = { m = 1420, x = 52.25, y = 26.86, label = "FCQ_AREA_AGAMAND" },
	rackAxe = { m = 1420, x = 51.70, y = 25.69, label = "FCQ_AREA_AGAMAND" }, -- Agamand Weapon Rack 105169, ZY H 23608-23611 (1 source)
	rackSword = { m = 1420, x = 52.65, y = 25.86, label = "FCQ_AREA_AGAMAND" }, -- rack 105170, ZY H 23614-23617
	rackMace = { m = 1420, x = 52.66, y = 27.04, label = "FCQ_AREA_AGAMAND" }, -- rack 105172, ZY H 23596-23599
	rackDagger = { m = 1420, x = 51.89, y = 27.12, label = "FCQ_AREA_AGAMAND" }, -- rack 105171, ZY H 23602-23605
	-- Warlock
	doan = { npc = "Doan Karhan", id = 6247, m = 1413, x = 49.2, y = 57.2 }, -- WH-F spawn; FQL 49.3,57.2 (2)
	menara = { npc = "Menara Voidrender", id = 6266, m = 1413, x = 62.5, y = 35.4 }, -- WH-F 62.4-62.6,35.4; FQL 62.5,35.5 (2)
	-- Acolyte Wytula (6254, Shard of a Felhound 4962) and Acolyte Magaz (6252, Shard of an Infernal 4963) stand on one
	-- spot: WH-F 62.6,35.2 for both; who gives which = QF (1 source). Used as an objective place only (no npc name).
	acolytes = { m = 1413, x = 62.6, y = 35.2 },
	-- Mannoroc Coven: Burning Blade Summoner 4668 (WH-F 19 spawns 50.2-53.0,72.1-84.2), Lesser Infernal 4676 (48-51,68-78),
	-- Mage Hunter 4681, a felhound (52-54,76-83). FQL says "80.3, 77.0" for the summoner: NOT used (conflicts with WH-F).
	mannoroc = { m = 1443, x = 51.5, y = 80.0 },
	rottingWood = { m = 1448, x = 46.89, y = 24.16 }, -- ZY A 24106 (more at 52.81,21.50); WH-F Withered Protector 7149 from 43.2,23.2 (2)
	bloodvenom = { m = 1448, x = 40.92, y = 46.83 }, -- ZY A 24101 (more at 41.93,49.75); WH-F Tainted Ooze 7092 38.4-40.2,48.2-56.6 (2)
	-- Shaman, The Tempest's Weapons
	rau = { npc = "Rau Cliffrunner", id = 4722, m = 1441, x = 46.0, y = 51.5 }, -- WH-F 46.0,51.4-51.6; FQL 46.1,51.7 (2)
	rfk = { m = 1413, x = 42.2, y = 89.8 }, -- Razorfen Kraul entrance: HN Entrances.lua (1 source)
	totemWater = { m = 1445, x = 57.4, y = 20.5 }, -- Mirefin Murloc 4359: WH-F 12 spawns 56.2-57.8,19.4-22.8 (centre AFGELEID)
	totemEarth = { m = 1435, x = 55.5, y = 28.5 }, -- Lost One Hunter 759 / Fisherman 757: WH-F 54.4-57.6,23.4-30.6 (centre AFGELEID)
	-- 1 Jan 2027: the north-east camp, Dustbelcher Warrior 2906 (35-37) and Mystic 2907 (36-37): WH-F 25 of their 29 spawns
	-- there within 2. Was the west camp (26.2,58.5, Ogre 2701, 38-39): not proven wrong, but these are lower and have known
	-- drops (candidate) -> TESTLIJST. The elite troggs (2892, 6733) start 6.6 south of it.
	totemFire = { m = 1418, x = 65.6, y = 24.4 },
	totemAir = { m = 1443, x = 29.8, y = 54.5 }, -- Maraudine Mauler 4656: WH-F 29.0-30.5,52.0-60.8; guide "Valley of Spears ~31.7,57.4" (2)
	-- Ravaging Tempest 216474: WH-F 5 spawns 36.7-37.5,37.9-41.4 (centre AFGELEID; a 6th, 54.0,41.2, is the old Season of
	-- Discovery ledge). The steam pools = Scalding/Boiling Elemental 10756/10757, WH-F 32.4-40.6,32.4-39.8; lfcarry
	-- (16 Nov): "beneath Darkcloud Pinnacle". FQL "31.0,45.8" NOT used (conflicts with WH-F; second check 18 Nov).
	steamPools = { m = 1441, x = 36.8, y = 39.2 },
}
local Q = WQ_P
for _, k in ipairs({ "rackAxe", "rackSword", "rackMace", "rackDagger" }) do
	Q[k].door = Q.cryptDoor
end

--------------------------------------------------------------------------------
-- WARRIOR: the first weapon (level 10), one route per starting zone. Opens after that route's Defensive Stance quest
-- (prequest: QF preQuestSingle + SP prev, 2 sources). Min level 10 (QF). Race masks: whole faction (QF + SP), the split
-- by starting zone is the same choice as WrDefense. Rewards = choose 1 of 4, item level 15, no level requirement
-- (WH-Fp names + DB2 ids): GEMETEN. No elite, no group (WH-F: Dead-Tooth Jack and Shade of Elura level 11 normal).
-- Skyborne: no weapon follow-up found after 94003 (SP lists only 92532 + 94003 for them): not built.
--------------------------------------------------------------------------------
local function WrFirstWeapon(faction, races, needs, quests)
	return { key = "firstweapon", nameKey = "FCQ_CHAIN_WR_FIRSTWEAPON", level = 10, needs = needs, faction = faction,
		races = races, quests = quests }
end
-- Human: reward of 1667 = Haggard's Axe 6979 / Hammer 6983 / Dagger 6980 / Sword 6985 (WH-Fp 1667, DB2).
table.insert(CHAINS.WARRIOR, WrFirstWeapon("Alliance", HUM, 1665, {
	{ q = 1666, from = R.harry, to = Q.haggard }, -- QF start 6089 end 294, pre 1665; SP prev 1665, ender 294 (2)
	-- 1667: WH-F lists "Marshal Haggard's Badge" and "Dead-tooth's Key". QF: only the badge (6782, from the strongbox)
	-- is an objective; the key 6783 drops from Dead-Tooth Jack 6093 and is a required source item. That the key opens
	-- the strongbox = AFGELEID. The key step counts as done with the key OR the badge in your bags.
	{ q = 1667, from = Q.haggard, objs = {
		O(Q.deadtooth, "FCQ_OBJ_WR_DEADTOOTH_KEY", nil, { 6783, 6782 }),
		O(Q.strongbox, "FCQ_OBJ_WR_HAGGARD_BADGE", 1),
	}, to = Q.haggard }, -- QF start/end 294, pre 1666; SP prev 1666 (2)
}))
-- Dwarf/Gnome: reward of 1682 = Umbral Axe 6978 / Mace 6982 / Dagger 6981 / Sword 6984 (WH-Fp 1682, DB2).
table.insert(CHAINS.WARRIOR, WrFirstWeapon("Alliance", DWGN, 1678, {
	{ q = 1680, from = R.muren, to = Q.tormus }, -- QF start 6114 end 6031, pre 1678; SP prev 1678, ender 6031 (2)
	{ q = 1681, from = Q.tormus, objs = { O(Q.ironband, "FCQ_OBJ_WR_UMBRAL_ORE", 1) }, to = Q.tormus }, -- WH-F "Umbral Ore"; QF item 6800 ← object 85562
	{ q = 1682, from = Q.tormus, to = Q.tormus }, -- QF pre 1681; SP prev 1681 (2); no objective (WH-F)
}))
-- Night Elf: reward of 1693 = Elunite Axe 6966 / Hammer 6968 / Dagger 6969 / Sword 6967 (WH-Fp 1693, DB2).
table.insert(CHAINS.WARRIOR, WrFirstWeapon("Alliance", NELF, 1683, {
	-- WH-F: "Elunite Ore x 8" (line 1), "Elura's Medallion" (line 2). QF: ore 6808 ← Crate of Elunite 86492, medallion
	-- 6809 ← Shade of Elura 6133. The crates lie off the Darkshore coast (x 31-33 is west of Auberdine): under water = AFGELEID.
	{ q = 1686, from = R.elanaria, objs = {
		O(Q.eluniteCrates, "FCQ_OBJ_WR_ELUNITE_ORE", 1),
		O(Q.shadeElura, "FCQ_OBJ_WR_ELURA_MEDALLION", 2),
	}, to = R.elanaria }, -- QF start/end 4088, pre 1683; SP prev 1683 (2)
	{ q = 1692, from = R.elanaria, to = Q.mathiel }, -- QF start 4088 end 6142, pre 1686; SP prev 1686, ender 6142 (2); you carry the Case of Elunite 6812
	{ q = 1693, from = Q.mathiel, to = Q.mathiel }, -- QF pre 1692; SP prev 1692 (2)
}))
-- Orc, Troll, Tauren (all via Uzzek): reward of 1503 = Thun'grim's Axe 7326 / Mace 7328 / Dagger 7327 / Sword 7329
-- (WH-Fp 1503 + series "Veteran Uzzek, Path of Defense, Thun'grim Firegaze, Forged Steel"; DB2).
table.insert(CHAINS.WARRIOR, WrFirstWeapon("Horde", { Orc = true, Troll = true, Tauren = true }, 1498, {
	{ q = 1502, from = R.uzzek, to = Q.thungrim }, -- QF start 5810 end 5878, pre 1498; SP prev 1498, ender 5878; ZY H 23546-23551 (3)
	{ q = 1503, from = Q.thungrim, objs = { O(Q.ironChest, "FCQ_OBJ_WR_STEEL_BARS", 1) }, to = Q.thungrim }, -- ZY H 23552-23562; QF item 6534 ← object 58369 (2)
}))
-- Undead: reward of 1822 = Heirloom Axe 7115 / Hammer 7117 / Dagger 7116 / Sword 7118 (WH-Fp 1822, DB2).
table.insert(CHAINS.WARRIOR, WrFirstWeapon("Horde", UD, 1819, {
	{ q = 1820, from = R.dillinger, to = Q.coleman }, -- QF start 1496 end 1500, pre 1819; SP prev 1819, ender 1500; ZY H 23582-23588 (3)
	-- Four weapon racks in the crypt at Agamand Mills (ZY: crypt door 52.25,26.86). Index = WH-F line order: 1 Axe,
	-- 2 Dagger, 3 Mace, 4 Sword (= QF 7567, 7568, 7569, 7566). Zygor's "sword /1" is a Zygor mistake (already noted in
	-- the file header). Asked in walking order (axe and sword in the back, mace and dagger in front: AFGELEID from x/y).
	{ q = 1821, from = Q.coleman, objs = {
		O(Q.rackMace, "FCQ_OBJ_WR_AGAMAND_MACE", 3),
		O(Q.rackDagger, "FCQ_OBJ_WR_AGAMAND_DAGGER", 2),
		O(Q.rackAxe, "FCQ_OBJ_WR_AGAMAND_AXE", 1),
		O(Q.rackSword, "FCQ_OBJ_WR_AGAMAND_SWORD", 4),
	}, to = Q.coleman }, -- QF pre 1820; SP prev 1820; ZY H 23589-23624 (3)
	{ q = 1822, from = Q.coleman, to = Q.coleman }, -- QF pre 1821; SP prev 1821, ender 1500 (2); not in Zygor
}))

--------------------------------------------------------------------------------
-- WARLOCK
--------------------------------------------------------------------------------
-- The Orb of Soran'ruk (min level 20, quest level 25: QF + FQL + WH-F "Level 25"). One quest, both factions, no
-- prequest (QF, FQL "Previous quest: none listed"; SP has no prev). Reward: choose Orb of Soran'ruk 6898 (off-hand,
-- +9 fire/+9 shadow) or Staff of Soran'ruk 15109 (WH-Fp 1740, FQL, DB2; tooltips WH-F). Both objectives are in
-- dungeons: Twilight Acolyte 4809 in Blackfathom Deeps (3 fragments), Shadowfang Darksoul 3855 in Shadowfang Keep
-- (1 large fragment; FQL shows 20% drop: 1 source). Entrances reuse PA.bfd and RO.sfk (already in the file).
for _, faction in ipairs({ "Alliance", "Horde" }) do
	table.insert(CHAINS.WARLOCK, { key = "soranruk", nameKey = "FCQ_CHAIN_WL_SORANRUK", level = 20, faction = faction, quests = {
		{ q = 1740, from = Q.doan, objs = {
			O(PA.bfd, "FCQ_OBJ_WL_SORANRUK_FRAGMENTS", 1), -- WH-F "Soran'ruk Fragment x 3"; QF item 6914 ← npc 4809; FQL (3)
			O(RO.sfk, "FCQ_OBJ_WL_SORANRUK_LARGE", 2), -- WH-F "Large Soran'ruk Fragment"; QF item 6915 ← npc 3855; FQL (3)
		}, to = Q.doan }, -- QF start/end 6247; FQL start/end Doan Karhan (2)
	} })
end

-- The Orb of Orahil (min level 35, quest level 40: QF + FQL). Order (QF pre/next + SP prev + FQL "step 2 of 5"):
--   Knowledge of the Orb of Orahil (a pointer from a demon trainer: 4965 Briarthorn/Ironforge, 4968 Demisette Cloyce/
--   Stormwind, 4967 Zevrost/Orgrimmar, 4969 Kaal Soulreaper/Undercity; they exclude each other, QF exclusiveTo)
--   → 1799 Fragments of the Orb of Orahil (Menara → Tabetha) → 4961 Cleansing of the Orb (Tabetha: Demon of the Orb,
--   npc 6549, level 40 ELITE, WH-F) → 4976 Returning the Cleansed Orb (Tabetha → Menara) → the finished item.
--   Side by side with 1799 you take ONE of two shard quests from Menara's acolytes (they exclude each other, QF):
--     4962 Shard of a Felhound  → 4964 The Completed Orb of Dar'Orahil: Orb 15108 (shadow) or Staff 15106
--     4963 Shard of an Infernal → 4975 The Completed Orb of Noh'Orahil: Orb 15107 (fire) or Staff 15105
--   (which shard leads to which orb: SP prev 4964←4962, 4975←4963; rewards WH-Fp + DB2; shadow/fire from WH-F tooltips).
-- The shard quest is no step of its own (the engine has no "either of two side quests"): it is asked INSIDE 1799 with
-- item checks, in the order you walk: the gem (Felhas Ruby 12647 / Infus Emerald 12646) in your bags = path chosen;
-- an Imprisoned Spirit (12648 / 12649) in your bags = gem used. Second check 18 Nov: these are `pre` steps with
-- `unlessDone` (the shard quest handed in = done), not `objs`: objs are skipped once 1799 is complete (its only
-- objective is the Infernal Orb), so a player who loots the orb first never saw them and left Desolace without a spirit.
-- The gem: use it when the demon is close to dying (WH-F 4962/4963 description, GEMETEN 18 Nov 2026).
-- NOT measured: whether 1799 needs the pointer quest
-- (QF: no prequest; SP: prev 4965). Race masks: QF has 4967/4968 swapped (it gives 4967 from Zevrost in Orgrimmar an
-- Alliance mask); SP says 4965 + 4968 Alliance, 4967 + 4969 Horde, which matches where the givers stand: SP followed.
-- Which trainer per race = AFGELEID (same split as the Felsteed starters).
local function WlOrahil(faction, races, q, alt, trainer)
	return { key = "orahil", nameKey = "FCQ_CHAIN_WL_ORAHIL", level = 35, faction = faction, races = races, quests = {
		{ q = q, alt = alt, from = trainer, to = Q.menara }, -- QF start 5172/461/3326/4563, end 6266; SP ender 6266 (2)
		{ q = 1799, from = Q.menara,
			pre = {
				{ items = { 12647, 12646, 12648, 12649 }, place = Q.acolytes, textKey = "FCQ_OBJ_WL_ORAHIL_PATH", unlessDone = { 4962, 4963 } }, -- QF 4962 start 6254 (ruby 12647), 4963 start 6252 (emerald 12646)
				{ items = { 12648, 12649 }, place = Q.mannoroc, textKey = "FCQ_OBJ_WL_ORAHIL_SPIRIT", unlessDone = { 4962, 4963 } }, -- WH-F 4962/4963
			},
			objs = { O(Q.mannoroc, "FCQ_OBJ_WL_INFERNAL_ORB", 1) }, -- WH-F "Infernal Orb"; QF item 7291 ← Burning Blade Summoner 4668; FQL (3)
			to = MA.tabetha }, -- QF start 6266 end 6546; SP ender 6546; FQL (3)
		{ q = 4961, from = MA.tabetha, objs = { O(MA.demon, "FCQ_OBJ_WL_ORB_DEMON", 1) }, to = MA.tabetha }, -- QF pre 1799, kill 6549; SP prev 1799; WH-F "Level 40" (3)
		{ q = 4976, from = MA.tabetha, to = Q.menara }, -- QF start 6546 end 6266, pre 4961; SP prev 4961, ender 6266 (2)
		-- One step for both endings: the objective is "Wait for Menara Voidrender to complete your item" (WH-F).
		{ q = 4964, alt = { 4975 }, from = Q.menara, to = Q.menara }, -- QF pre 4976, exclusive to each other (1 source for the prequest)
	} }
end
table.insert(CHAINS.WARLOCK, WlOrahil("Alliance", HUM, 4968, { 4965 }, W.demisette))
table.insert(CHAINS.WARLOCK, WlOrahil("Alliance", GNO, 4965, { 4968 }, W.briarthorn))
table.insert(CHAINS.WARLOCK, WlOrahil("Horde", ORCTROLL, 4967, { 4969 }, W.zevrost))
table.insert(CHAINS.WARLOCK, WlOrahil("Horde", UD, 4969, { 4967 }, W.kaal))

-- An Imp's Request (min level 50, quest level 52: QF; WH-F "Level 52" on 8422): the warlock's Sunken Temple round, the
-- only class that was still missing. 8419 comes from a warlock trainer (QF starters 461, 988, 3324-3326, 4563-4565,
-- 5171, 5173, 5495, 5496; ZY: Demisette Cloyce in Stormwind, Zevrost in Orgrimmar); 8420 Hot and Itchy is the same
-- quest straight from Impsy (they exclude each other, QF) = alt. 8421 needs 8419 or 8420 (QF); 8422 needs 8421.
-- The trainer comes first on purpose: you need 1 Felcloth BEFORE the trip to Felwood, and with the quest in your log
-- the step says so. Reward of 8422: choose Soul Harvester 20536 (staff, item level 52), Abyss Shard 20534 (trinket)
-- or Robes of Servitude 20530 (WH-Fp 8422 + WH-F item tooltips; the three are missing from ItemSparse 70959, which
-- proves nothing: hotfix items, like Glacial Spike). Briarthorn (5172) is NOT in QF's starter list: Gnomes go to
-- Demisette too. Kaal Soulreaper (4563) is in the list: Undead start there.
local function WlImpRequest(faction, races, trainer)
	return { key = "imprequest", nameKey = "FCQ_CHAIN_WL_IMPREQUEST", level = 50, faction = faction, races = races, quests = {
		{ q = 8419, alt = { 8420 }, from = trainer, objs = { O(nil, "FCQ_OBJ_WL_FELCLOTH", 1) }, to = W.impsy }, -- WH-F "Felcloth" (14256); QF end 14470; SP ender 14470; ZY A 24079-24097 (3)
		{ q = 8421, from = W.impsy, objs = {
			O(Q.rottingWood, "FCQ_OBJ_WL_ROTTING_WOOD", 1), -- WH-F "Rotting Wood x 10"; QF 20613 ← npcs 7138, 7139, 7149; ZY "8421/1" (3)
			O(Q.bloodvenom, "FCQ_OBJ_WL_BLOODVENOM", 2), -- WH-F "Bloodvenom Essence x 4"; QF 20614 ← Tainted Ooze 7092; ZY "8421/2" (3)
		}, to = W.impsy },
		-- 2 of each feather (WH-F 8422 "x 2" three times; ZY "collect 2"). The warrior texts already say "get 2 …".
		{ q = 8422, from = W.impsy, objs = {
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_AMBER", 1),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_BLUE", 2),
			O(P.sunken, "FCQ_OBJ_WR_FEATHER_GREEN", 3),
		}, to = W.impsy }, -- QF pre 8421; SP prev 8421; ZY A 24153-24175 (3)
	} }
end
table.insert(CHAINS.WARLOCK, WlImpRequest("Alliance", nil, W.demisette))
table.insert(CHAINS.WARLOCK, WlImpRequest("Horde", ORCTROLL, W.zevrost))
table.insert(CHAINS.WARLOCK, WlImpRequest("Horde", UD, W.kaal))

--------------------------------------------------------------------------------
-- SHAMAN: The Tempest's Weapons (NEW in Forever). Min level 30 on every step (QF + FQL + guides); quest levels 33
-- (Elemental Aid, a dungeon), 38 (totems), 40 (ritual, ELITE). Reward of the last quest (WH-Fp 79442, raw page text):
-- choose Lightning's Grasp 280607 (fist), Tidebringer's Claw 280605 (fist) or Rage of the Storm 280604 (two-handed
-- mace), "you will also receive" Elementalist's Guard 280696 (shield) and, on the Horde page, a Rune of the Storm
-- (a Season of Discovery leftover per foreverwisp). Ids: DB2 ItemSparse 70959 + QF. FQL shows only Rage of the Storm
-- for 79442: conflict, Wowhead followed.
-- ALLIANCE (Dwarf): every step from Veyric Thunderhame (QF, FQL 96135, 4 guides): solid.
-- HORDE: the sources DISAGREE on who gives and takes each step (QF and FQL list Rau Cliffrunner, Prate Cloudseer AND
--   Bath'rah; three guides say "follow your quest log"). Built here: the NPC that the quest's own objective text names
--   (GEMETEN: 79364 "Speak with Prate Cloudseer", 79361 "for Prate Cloudseer", 79442 "to Bath'rah"), Rau for the rest
--   (FQL primary start/end; wowforeversite.wiki 16 Nov). 79360 hand-in: Rau (FQL, wiki) or Bath'rah (QF, lfcarry) =
--   NOT settled. 79365 With Wind Beneath Your Wings (Bath'rah → Rau, FQL; not in the Wowhead series) is left out.
--   → TESTLIJST: a Horde shaman must check every "hand in to" of this chain in game.
-- Races, Horde: QF and FQL list only Orc, Tauren, Troll on 79361 and 79442 (lfcarry says Windshapers do the chain too):
--   Skyborne was first NOT built (silence beats a wrong trip, as with WL_ORC). 19 Nov 2026: Rob chose to show it —
--   Skyborne is now in the Horde chain's races below (no MyChains change needed).
-- Prequest: Call of Air (Alliance 94789 = needs; Horde has three ids 1531/1532/96136, so no `needs`: the Air chain
--   stands earlier in the table at the same level and is shown first). That Call of Air is required: Wowhead comment
--   (beta) + 3 guides; AFGELEID for the live game.
-- Totem order = WH-F lines: 1 Water, 2 Earth, 3 Fire, 4 Air (QF items 274046, 274045, 274044, 274047). Mobs are level
--   34-42 (guides), far above 30. Drop lists: QF (older) has only Stonevault troggs for Fire; three guides (Blizzard notes
--   of 8 Oct 2026) add Dustbelcher ogres, Murdaloc, Maraudine Scouts and Ongeku.
--------------------------------------------------------------------------------
local SH_TWISTED = {
	O(Q.totemWater, "FCQ_OBJ_SH_TWISTED_WATER", 1), -- QF 274046 ← Mirefin 4358-4363; guides: Dustwallow Marsh NE coast
	O(Q.totemEarth, "FCQ_OBJ_SH_TWISTED_EARTH", 2), -- QF 274045 ← Lost Ones 755-763, 1106; guides: Swamp of Sorrows
	O(Q.totemFire, "FCQ_OBJ_SH_TWISTED_FIRE", 3), -- QF 274044 ← Stonevault 2891, 2893, 2894 (WH-F Bonesnapper 47.2-49.4,63.7-71.8); guides: + Dustbelcher ogres
	O(Q.totemAir, "FCQ_OBJ_SH_TWISTED_AIR", 4), -- QF 274047 ← Maraudine 4655-4659, 4704; guides: Desolace, Valley of Spears
}
-- The ritual: "the steam pools" in Thousand Needles (quest text, WH-Fp 96135). Wowhead comments (96135): a small blue
-- summoning circle in the southern part with a bag on top; four waves of two elementals, then a quilboar and the elite
-- Ravaging Tempest (level 40, FQL; "38-40", conquestcapped); "kill the water elemental within a few yards of the
-- circle or it will not give you credit". The Eye of the Tempest 212792 drops from Ravaging Tempest (WH-F item
-- tooltip, 100%); multi-drop since the 8 Oct notes (3 guides). Click the bag vs. use the Corrupted Totems 268582 from
-- your bags: the sources differ, the text names both.
table.insert(CHAINS.SHAMAN, { key = "tempest", nameKey = "FCQ_CHAIN_SH_TEMPEST", level = 30, needs = 94789,
	faction = "Alliance", races = DWARF, quests = {
		{ q = 96264, from = S.veyric, objs = { O(Q.rfk, "FCQ_OBJ_SH_TATTERED_NOTE", 1) }, to = S.veyric }, -- QF start/end 259023; WH-F "Tattered Note" (274463 ← Charlga Razorflank 4421, QF); guides (3)
		{ q = 79358, from = S.veyric, objs = SH_TWISTED, to = S.veyric }, -- WH-F "… for Veyric Thunderhame in Arathi Highlands"; QF start 259023 (its end "4722" is not followed); guides (3)
		{ q = 96135, from = S.veyric, objs = { O(Q.steamPools, "FCQ_OBJ_SH_TEMPEST_RITUAL", 1) }, to = S.veyric }, -- QF + FQL start/end Veyric (2)
		{ q = 96016, from = S.veyric, to = R.bathrah }, -- QF end 6176; WH-F "Deliver the Eye of the Tempest to Bath'rah"; guides (3). Giver Veyric: guides (QF has no starter)
	} })
-- 19 Nov 2026 (Rob via sparring, letterlijk: "Ja, die mogen door" on the advice to let the Windshaper see it): Skyborne
-- added (lfcarry: Windshapers do this chain; QF/FQL list only Orc/Tauren/Troll on 79361/79442 — a source conflict, Rob
-- chose to show it). RaceToken() folds both Skyborne races into "Skyborne"; faction = "Horde" keeps High Order out.
-- If a Windshaper cannot take a step in game: TESTLIJST, and back out "Skyborne" here.
table.insert(CHAINS.SHAMAN, { key = "tempest", nameKey = "FCQ_CHAIN_SH_TEMPEST", level = 30, faction = "Horde",
	races = { Orc = true, Tauren = true, Troll = true, Skyborne = true }, quests = {
		{ q = 79360, from = S.prate, objs = { O(Q.rfk, "FCQ_OBJ_SH_TATTERED_NOTE", 1) }, to = Q.rau }, -- giver: QF 4722 + 5905, Wowhead comment "same person as Call of Air"; hand-in Rau (FQL, wiki) or Bath'rah (QF, lfcarry): NOT settled
		{ q = 79364, from = Q.rau, to = S.prate }, -- WH-F "Speak with Prate Cloudseer"; FQL start Rau, end Prate; QF also lists Bath'rah (2)
		{ q = 79361, from = S.prate, objs = SH_TWISTED, to = S.prate }, -- WH-F "… for Prate Cloudseer in Thousand Needles"; FQL start/end Prate; QF says Bath'rah (2 vs 1)
		{ q = 79366, from = S.prate, objs = { O(Q.steamPools, "FCQ_OBJ_SH_TEMPEST_RITUAL", 1) }, to = Q.rau }, -- hand-in Rau: QF + FQL + wiki (3). Giver: FQL lists Rau and Prate, QF Rau; Prate = where you hand in the totems (AFGELEID)
		{ q = 79442, from = Q.rau, to = R.bathrah }, -- QF + FQL start Rau, end Bath'rah; WH-F objective (3)
	} })

--

--------------------------------------------------------------------------------
-- Cozy Sleeping Bag (6 Dec 2026). Idea of Samtat (Discord #suggestions); Rob via Sparring 06-12, letterlijk: "Ja
-- slaapzak". Not a class chain: CHAINS.ALL is read for every class (MyChains), `general` keeps it off the class quest
-- page and away from the card until you started it (the tip in "Do this now" comes first, `low`).
-- Research: Tools\verhuizing\slaapzak_ronde_A/B_2026-12-06.md (B = second, independent round, source per cell).
-- Chain GEMETEN in Polestar (P, GPL: only compared), QuestieDB (Q), Zygor (Z) and Wowhead Forever (W):
--   H 79007 / A 79008 -> 79192 -> 79980 -> 79974 -> 79975 -> 79976; required level 14 (P); reward item 211527 (W, D).
-- Every start and end is a world object you click (P: no objectives). Places: Zygor (Z) unless noted; map ids GEMETEN
-- in UiMap 1.60.1.71309 (1413 Barrens, 1436 Westfall, 1442 Stonetalon, 1432 Loch Modan, 1417 Arathi).
-- NOT SURE (said in /mh classquest, not guessed): the object that ENDS step 1 — P and Q say Burned-Out Remains
-- (415107 in Westfall / 415106 in the Barrens), Z lets the Horde click Nailed Plank 424010. Both lie on the same spot,
-- so the arrow is right either way; the name on the card follows P and Q. And Wowhead's tooltip puts 415106 in
-- Westfall, while P, Q and Z put it in the Barrens (used here: three sources against one).
-- Object names per client language: docs/forever/SLAAPZAK_OBJNAMEN_2026-12-06.md (63 of 63 GEMETEN, Wowhead tooltips).
--------------------------------------------------------------------------------
do
	local SB = {
		remainsBarrens = { npc = "Burned-Out Remains", obj = 415106, m = 1413, x = 46.36, y = 73.90 }, -- P, Q, Z
		remainsWestfall = { npc = "Burned-Out Remains", obj = 415107, m = 1436, x = 37.41, y = 50.70 }, -- P, Q, Z
		plankWestfall = { npc = "Nailed Plank", obj = 424010, m = 1436, x = 37.43, y = 50.81 }, -- Z
		plankBarrens = { npc = "Nailed Plank", obj = 417072, m = 1413, x = 46.39, y = 73.82 }, -- Q
		litter = { npc = "Pocket Litter", obj = 424005, m = 1442, x = 40.75, y = 52.57, tip = "FCQ_SB_TIP_LITTER",
			-- 16 Dec 2026 (Rob: "hij zet pijlen rechtstreeks en niet waar je bijvoorbeeld door een passage erheen moet";
			-- "zygor gaat voor"): the path up into the hills, Z "Follow the path up" 51.02,52.41 and "through the mountains"
			-- 46.10,53.58 (P has the first one too, 50.9,52.3)
			doors = {
				{ m = 1442, x = 51.02, y = 52.41, r = 30, lab = "FCQ_SB_WAY_PATH" },
				{ m = 1442, x = 46.10, y = 53.58, r = 30, lab = "FCQ_SB_WAY_PATH" },
			} },
		-- the drop to the ledge: only P has a point (39.9,52.2, the camp's west edge); Rob: "polestar gaf wel de juiste richting"
		dirt = { npc = "Mound of Dirt", obj = 424012, m = 1442, x = 39.62, y = 49.80, tip = "FCQ_SB_TIP_DIRT",
			doors = { { m = 1442, x = 39.9, y = 52.2, r = 8, lab = "FCQ_SB_WAY_DROP", say = "FCQ_SB_SAY_DROP" } } },
		-- over the dam: Z "Run onto the dam" 40.61,13.54 and "Jump down carefully here" 49.50,13.38
		figurine = { npc = "Carved Figurine", obj = 424007, m = 1432, x = 49.42, y = 12.90, tip = "FCQ_SB_TIP_FIGURINE",
			doors = {
				{ m = 1432, x = 40.61, y = 13.54, r = 30, lab = "FCQ_SB_WAY_DAM" },
				{ m = 1432, x = 49.50, y = 13.38, r = 10, lab = "FCQ_SB_WAY_JUMP" },
			} },
		-- On top of Thoradin's Wall; on foot you climb up from the Hillsbrad side over a cart (Z: Hillsbrad 87.58, 47.88,
		-- "only if walking"). tipMap 1424 = Hillsbrad Foothills: the zone name comes from the client.
		-- 16 Dec 2026: first out of the river below the dam (only P: west bank 64.4,79.4 in the Wetlands, before the
		-- waterfall), then the cart (Z). Already past the river (a Hearthstone, a flight)? NextDoor skips it.
		bag = { npc = "Messenger Bag", obj = 406918, m = 1417, x = 22.48, y = 24.13, tip = "FCQ_SB_TIP_WALL", tipMap = 1424,
			doors = {
				{ m = 1437, x = 64.4, y = 79.4, r = 12, lab = "FCQ_SB_WAY_BANK", say = "FCQ_SB_SAY_BANK", sayMap = 1417 },
				{ m = 1424, x = 87.58, y = 47.88, r = 10, lab = "FCQ_SB_WAY_CART" },
			} },
		satchel = { npc = "Hastily Rolled-Up Satchel", obj = 424006, m = 1417, x = 22.48, y = 24.13, tip = "FCQ_SB_TIP_WALL",
			tipMap = 1424 },
	}
	-- figurine tip: Z "small eagle statue ... on the ledge, overlooking the waterfall" and the route over the dam
	-- (Loch Modan 40.61, 13.54) with "jump down carefully" at 49.50, 13.38 (facts only, our own words)
	-- Step 2 starts at the plank where you handed in step 1 (Q traces: Horde at 424010; P lists both planks).
	-- 16 Dec 2026, a tip for one side only (P, our own words): Alliance does not come in from the Barrens (Horde camps on
	-- that road; P: Honor's Stand, Malaka'jin, Sun Rock Retreat) but from Ashenvale in the north; Horde meets dwarf guards
	-- on the dam and in the pass from the Wetlands (P: Mountaineers, level 30). tipMap as a list = several zone names.
	local function Side(p, tip, tipMap)
		local c = {}
		for k, v in pairs(p) do
			c[k] = v
		end
		c.tip, c.tipMap = tip, tipMap
		return c
	end
	local litterA = Side(SB.litter, "FCQ_SB_TIP_LITTER_A", { 1413, 1440 })
	local figurineH = Side(SB.figurine, "FCQ_SB_TIP_FIGURINE_H", 1437)
	local function Bag(faction, q, start, finish, plank)
		local litter = faction == "Alliance" and litterA or SB.litter
		local figurine = faction == "Horde" and figurineH or SB.figurine
		-- optIn (6 Dec 2026, Rob via Sparring: "in 'doe dit nu' wordt het een beetje verplicht, en dat klopt niet" →
		-- "optie A"): an extra. Never in "Do this now", never picked by the arrow by itself; only once you pressed "Help
		-- me with this" on the Extras page (per character: ExtraDB) or took its first quest yourself.
		return { key = "sleepingbag", general = true, optIn = true, low = true, always = true, doneItem = 211527,
			nameItem = 211527, extraBody = "FCQ_SB_BODY",
			unsure = { "step 1 ends at Burned-Out Remains (Polestar, QuestieDB) or Nailed Plank 424010 (Zygor, Horde);"
				.. " same spot. Wowhead puts object 415106 in Westfall, the other three sources in the Barrens." },
			nameFallback = "Cozy Sleeping Bag", level = 14, faction = faction, quests = {
			{ q = q, from = start, to = finish },
			{ q = 79192, from = plank, to = litter },
			{ q = 79980, from = litter, to = SB.dirt },
			{ q = 79974, from = SB.dirt, to = figurine },
			{ q = 79975, from = figurine, to = SB.bag },
			{ q = 79976, from = SB.bag, to = SB.satchel },
		} }
	end
	CHAINS.ALL = {
		-- Horde: Barrens -> Westfall; Alliance: Westfall -> Barrens (P, Q, Z agree).
		Bag("Horde", 79007, SB.remainsBarrens, SB.remainsWestfall, SB.plankWestfall),
		Bag("Alliance", 79008, SB.remainsWestfall, SB.remainsBarrens, SB.plankBarrens),
	}
end

--------------------------------------------------------------------------------
-- More extras (7 Dec 2026). Rob via Sparring 07-12, letterlijk: "Zijn er meer dingen die we in de extras kunnen
-- stoppen, zoals grotere tassen …" → "Alles bouwen". Research: Tools\verhuizing\extras_tassen_A/B_2026-12-07.md (which)
-- and extras_data_<chain>_2026-12-07.md (places, ids, names per language; source per cell). Same rules as the sleeping
-- bag: opt-in, per character, never in "Do this now". A chain for both factions is listed once per faction.
--------------------------------------------------------------------------------
local function BothFactions(make)
	CHAINS.ALL[#CHAINS.ALL + 1] = make("Alliance")
	CHAINS.ALL[#CHAINS.ALL + 1] = make("Horde")
end

-- Explorer's Knapsack 11324 (14 slots). Item 4056 Cortello's Riddle (begins 624, WH) lies in object 2554 on the pirate
-- ships in Stranglethorn (8 WH spawns in three groups; Zygor 29.20,88.60 / 30.64,90.17 / 33.39,88.17; the middle one is
-- the arrow's point). 624 → object 2553 (Swamp of Sorrows) → 625 → 2555 (Dustwallow) → 626 → 2556 (Hinterlands).
-- Give/hand-in: Zygor, Polestar (compared only) and Spoken agree. Places: Zygor. UiMap 1434 STV, 1435 Swamp of Sorrows,
-- 1445 Dustwallow Marsh, 1425 The Hinterlands (DB2 71309). Req level 35 (WH item, Polestar); no faction limit found.
-- Bloodsail on the ships: Sea Dog 1565 and Elder Magus 1653 level 44-45, captains 46-48 (WH).
do
	local KS = {
		-- pickup: you pick the scroll up here (it starts the quest); nobody gives it to you
		riddle = { npc = "Cortello's Riddle", obj = 2554, m = 1434, x = 30.64, y = 90.17, tip = "FCQ_KS_TIP_SHIPS",
			pickup = true },
		soggy = { npc = "A Soggy Scroll", obj = 2553, m = 1435, x = 22.86, y = 48.19, tip = "FCQ_KS_TIP_BRIDGE" },
		musty = { npc = "Musty Scroll", obj = 2555, m = 1445, x = 31.10, y = 66.15, tip = "FCQ_KS_TIP_CAVE" },
		treasure = { npc = "Cortello's Treasure", obj = 2556, m = 1425, x = 80.81, y = 46.81, tip = "FCQ_KS_TIP_FALLS" },
	}
	BothFactions(function(faction)
		return { key = "knapsack", general = true, optIn = true, low = true, always = true, doneItem = 11324,
			nameItem = 11324, nameFallback = "Explorer's Knapsack", extraBody = "FCQ_KS_BODY", level = 35,
			faction = faction,
			bodyArgs = function(c, H)
				return H.Chain(c), c.level, H.Zone(1434), H.Zone(1435), H.Zone(1445), H.Zone(1425)
			end,
			unsure = { "the three quests have no objective index in any source: each step waits until the client says"
				.. " the quest is complete; the scroll on the ships lies in one of 8 spots (arrow: the middle ship)" },
			quests = {
				{ q = 624, item = 4056, from = KS.riddle, to = KS.soggy },
				{ q = 625, from = KS.soggy, to = KS.musty },
				{ q = 626, from = KS.musty, to = KS.treasure },
			} }
	end)
end

-- Hyjal Postal Satchel 260307 (18 slots) + Hyjal Postal Clasp 260308 (trinket, 5% faster running and swimming; WH,
-- Icy Veins DB), both from the last quest. 93197 Sebelia 243815 → Innkeeper Vizzie 11118 (Everlook); 93406 Vizzie →
-- Vizzie, objective 1 = 4 Missing Mail 258323 from Ice Thistle yetis 7458/7459/7460 (Zygor q 93406/1, point 67.65,41.75;
-- guides: the quest text says north, the yetis are east/south-east); 93269 Vizzie → Sebelia. Both factions, the same
-- places (Zygor Alliance + Horde, QuestieDB; Polestar compared only). Req level 56 (Icy Veins DB, tassen_B row 1).
-- UiMap 2482 Mount Hyjal, 1452 Winterspring (DB2 71309). Places: Zygor (Alliance file).
do
	local HY = {
		sebelia = { npc = "Sebelia", id = 243815, m = 2482, x = 70.88, y = 51.57, tip = "FCQ_HY_TIP_INSIDE" },
		vizzie = { npc = "Innkeeper Vizzie", id = 11118, m = 1452, x = 61.36, y = 38.84 },
		yetis = { m = 1452, x = 67.65, y = 41.75 },
	}
	BothFactions(function(faction)
		return { key = "hyjalsatchel", general = true, optIn = true, low = true, always = true, doneItem = 260307,
			nameItem = 260307, nameFallback = "Hyjal Postal Satchel", extraBody = "FCQ_HY_BODY", level = 56,
			faction = faction,
			bodyArgs = function(c, H)
				return H.Chain(c), H.Item(260308, "Hyjal Postal Clasp"), c.level, H.Zone(2482), H.Zone(1452)
			end,
			unsure = { "req level 56 comes from one database (Icy Veins); Polestar names it only on 93406. Zygor and"
				.. " Polestar differ by 0.2 on Sebelia's y (51.57 vs 51.38): Zygor used" },
			quests = {
				{ q = 93197, from = HY.sebelia, to = HY.vizzie },
				{ q = 93406, from = HY.vizzie, objs = { O(HY.yetis, "FCQ_OBJ_HY_MAIL", 1) }, to = HY.vizzie },
				{ q = 93269, from = HY.vizzie, to = HY.sebelia },
			} }
	end)
end

-- Red Bag 226697 (16 slots). 84135 Half-Buried Mech 456682 → Access Hatch 456685 (Tanaris, same spot); 84137 Access
-- Hatch → Sebastian Jurgens 228956 on the oil rig out at sea (swim with the quest's Guided Buoyancy Accelerant: +125%
-- swim speed, 4 min, 3 charges, WH News 19 Nov 2026); 84138 Sebastian → Nami 228216 (Everlook); 84146 Nami → the Red
-- Bag 457056 on a table in a camp in Burning Steppes. Both factions, req 55 (WH Forever, Icy Veins DB). Places: WH
-- Forever tooltips (Zygor has no coordinates for it); Sebastian has none there: 59.2, 99.6 from Icy Veins DB and a WH
-- comment (Zephras says 55.3, 95.5). UiMap 1446 Tanaris, 1452 Winterspring, 1428 Burning Steppes (DB2 71309).
do
	local RB = {
		mech = { npc = "Half-Buried Mech", obj = 456682, m = 1446, x = 59.2, y = 91.5 },
		hatch = { npc = "Access Hatch", obj = 456685, m = 1446, x = 59.2, y = 91.5 },
		-- 7 Dec 2026 (second look, local addons): Zephras 55.3, 95.5 and Polestar's NPC data (compared only) agree; Icy
		-- Veins DB and one WH comment say 59.2, 99.6. Two against one: 55.3, 95.5.
		sebastian = { npc = "Sebastian Jurgens", id = 228956, m = 1446, x = 55.3, y = 95.5, tip = "FCQ_RB_TIP_SWIM" },
		nami = { npc = "Nami", id = 228216, m = 1452, x = 61.2, y = 37.0 },
		bag = { npc = "Red Bag", obj = 457056, m = 1428, x = 53.0, y = 24.5, tip = "FCQ_RB_TIP_CAMP" },
	}
	BothFactions(function(faction)
		return { key = "redbag", general = true, optIn = true, low = true, always = true, doneItem = 226697,
			nameItem = 226697, nameFallback = "Red Bag", extraBody = "FCQ_RB_BODY", level = 55, faction = faction,
			bodyArgs = function(c, H)
				return H.Chain(c), c.level, H.Zone(1446), H.Zone(1452), H.Zone(1428)
			end,
			unsure = { "Sebastian Jurgens (oil rig) has no spawn on Wowhead: the arrow uses 55.3, 95.5 (Zephras, Polestar"
				.. " agrees); Icy Veins DB and one comment say 59.2, 99.6",
				"the Red Bag as the reward: WH News and Icy Veins say so; Polestar lists no reward item for 84146 and the"
				.. " quest text only says you find the bag on the table (Nami offers a book). Wowhead's item page still said"
				.. " 'unconfirmed'" },
			quests = {
				{ q = 84135, from = RB.mech, to = RB.hatch },
				{ q = 84137, from = RB.hatch, to = RB.sebastian },
				{ q = 84138, from = RB.sebastian, to = RB.nami },
				{ q = 84146, from = RB.nami, to = RB.bag },
			} }
	end)
end

-- Small free bags from ordinary quests (14 Dec 2026, idee 8 of the Forever-addon ideas; Rob via Sparring 14-12: "Ehm, alle
-- 9"). Idea from Forever Coop (no licence: only the idea, no code, no data taken over). Facts: ronde A + B,
-- Tools\verhuizing\idee8_library_tassen_{A,B}_2026-12-14.md (Wowhead Forever quest/npc tooltips 14 Dec 2026, Zygor places).
-- One shared text (FCQ_FB_BODY_FMT) + an optional note per bag. Left out: Captain Sander's Booty Bag (quest 140 gives a
-- locker with the bag ~87% of the time; earlier quest ids and the place NOT GEMETEN). UiMap ids as used elsewhere in MH.
do
	local FB = {
		buzz323 = { npc = "Buzzbox 323", obj = 17184, m = 1439, x = 51.28, y = 24.58, pickup = true },
		buzz525 = { npc = "Buzzbox 525", obj = 17185, m = 1439, x = 41.40, y = 80.56 },
		verna = { npc = "Verna Furlbrow", id = 238, m = 1436, x = 59.8, y = 19.6 },
		wrenix = { npc = "Wrenix the Wretched", id = 7161, m = 1413, x = 63.0, y = 36.4 },
		nalpak = { npc = "Nalpak", id = 5767, m = 1413, x = 45.98, y = 35.66, tip = "FCQ_FB_TIP_NALPAK" },
		daryl = { npc = "Daryl the Youngling", id = 1187, m = 1432, x = 83.4, y = 65.2 },
		vyrin = { npc = "Vyrin Swiftwind", id = 1156, m = 1432, x = 81.8, y = 64.2 },
		althea = { npc = "Commander Althea Ebonlocke", id = 264, m = 1431, x = 73.4, y = 46.8 },
		sida = { npc = "Sida", id = 2111, m = 1437, x = 11.8, y = 58.0 },
		yorn = { npc = "Yorn Grimtotem", id = 264072, m = 1412, x = 32.4, y = 20.0 },
	}
	-- bag item, fallback name, slots, required level, faction(s), quests, optional note key, optional unsure line
	local function FreeBag(key, item, name, slots, level, factions, quests, note, unsure)
		for _, faction in ipairs(factions) do
			CHAINS.ALL[#CHAINS.ALL + 1] = { key = "fb_" .. key, general = true, optIn = true, low = true, always = true,
				doneItem = item, nameItem = item, nameFallback = name, extraBody = "FCQ_FB_BODY_FMT", level = level,
				faction = faction, quests = quests, unsure = unsure and { unsure } or nil,
				bodyArgs = function(c, H)
					local giver = c.quests[1].from
					return H.Chain(c), slots, H.Npc(giver), H.Zone(giver.m), c.level,
						note and (" " .. ns:L(note):format(H.Zone(1442))) or ""
				end }
		end
	end
	local ALLI, HORDE, BOTH = { "Alliance" }, { "Horde" }, { "Alliance", "Horde" }
	FreeBag("wizbang", 2082, "Wizbang's Gunnysack", 8, 7, ALLI, { { q = 1003, from = FB.buzz323, to = FB.buzz525 } }, nil,
		"quest 1003 is itself called 'Buzzbox 525' and follows 1002 'Buzzbox 323' (series 827, 411, 323, 525); the card"
			.. " starts at the last one")
	FreeBag("blanchy", 1537, "Old Blanchy's Feed Pouch", 8, 9, ALLI, { { q = 151, from = FB.verna, to = FB.verna } })
	FreeBag("crate", 277332, "Scuffed Shipping Crate", 8, 9, BOTH, { { q = 97253, from = FB.wrenix, to = FB.wrenix } })
	FreeBag("deviate", 918, "Deviate Hide Pack", 10, 13, BOTH, { { q = 1486, from = FB.nalpak, to = FB.nalpak } },
		"FCQ_FB_NOTE_DEVIATE")
	FreeBag("hunting", 270017, "Hunting Satchel", 10, 15, ALLI, {
		{ q = 271, from = FB.vyrin, to = FB.daryl },
		{ q = 531, from = FB.daryl, to = FB.vyrin },
	}, "FCQ_FB_NOTE_ELITE", "271 needs 'A Hunter's Challenge' first (Wowhead Forever quest 271); the card starts at 271")
	FreeBag("nightwatch", 1729, "Gunnysack of the Night Watch", 10, 18, ALLI,
		{ { q = 58, from = FB.althea, to = FB.althea } }, "FCQ_FB_NOTE_SERIES",
		"the two earlier Night Watch quests are not in the chain: the card starts at the third (58)")
	FreeBag("ooze", 3352, "Ooze-covered Bag", 10, 19, ALLI, { { q = 470, from = FB.sida, to = FB.sida } },
		"FCQ_FB_NOTE_RARE", "hand-in at Sida herself: AFGELEID (ronde B names only the giver)")
	FreeBag("spidersilk", 276891, "Spidersilk Pouch", 12, 23, HORDE, { { q = 96260, from = FB.yorn, to = FB.yorn } },
		"FCQ_FB_NOTE_SPIDER", "hand-in at Yorn himself: AFGELEID; the other choice (Spidersilk Sack) NOT GEMETEN")
end

-- The free first mount at level 40, per race (extras_data_mount_2026-12-07.md). Two quests: "Learning to Ride" (objective
-- 1 = learn Apprentice Riding: you buy it at the trainer; 100 gold, 90 at Honored: Wowhead guide Nodge 21 Nov 2026,
-- Warcraft Tavern, tassen_B row 3; Zygor's discountgold(…, 1000000)) and "Your First <mount>" (look at the mounts
-- standing there, objectives /1-/4, then pick one). Givers, places and objective indexes: Zygor (Alliance file for
-- Human, Dwarf, Gnome, Night Elf, Skyborne; Horde file for Orc, Troll, Undead); NPC names WH Forever tooltips. UiMap DB2
-- 71309. Race limits: Zygor's "only if <race>" (no DB2 table found). Tauren (7 Dec 2026, Sparring 07-12 found it in the
-- local addons): 97204 Kar Stormsinger 3690 → hand in at Harb Clawhoof 3685, who gives and takes 96982 (Spoken
-- questlog_npc_lookups + quest_id_lookups "Harb Clawhoof" = 96982; Polestar the same, compared only; Zygor's Tauren block
-- is a copy of the Orc one). Objectives Grey /1, Brown /2, White /3 (WH quest tooltip order; Polestar the same). Harb:
-- WH spawn 46.6, 62.0; Kar and the kodos: Zygor. 97446 at Tylana Clawhoof (Stonetalon) is the same quest elsewhere.
-- Every "Your First …" quest is in one group of which a character can do only one (Polestar, compared only): doneAny.
local MOUNT_NOT_SHOWN = {} -- race → why a race gets no first-mount chain (said in /mh classquest); none left
local MOUNT_GROUP = { 95511, 96982, 96989, 96994, 96996, 96997, 97017, 97045, 97046, 97171, 97446, 98166, 99326 }
do
	local function M(m, npc, id, x, y)
		return { npc = npc, id = id, m = m, x = x, y = y }
	end
	local function Spot(m, x, y)
		return { m = m, x = x, y = y }
	end
	-- race, faction, learn quest, trainer, mount quest, mount giver, the mounts to look at (objective order)
	local RACES = {
		{ "Human", "Alliance", 97170, M(1429, "Randal Hunter", 4732, 84.32, 64.86), 97045,
			M(1429, "Katie Hunter", 384, 84.15, 65.49),
			{ Spot(1429, 83.99, 64.84), Spot(1429, 84.26, 64.51), Spot(1429, 84.73, 64.75) } },
		{ "Dwarf", "Alliance", 97018, M(1426, "Ultham Ironhorn", 4772, 63.94, 50.10), 97017,
			M(1426, "Veron Amberstill", 1261, 63.47, 50.58),
			{ Spot(1426, 64.34, 50.16), Spot(1426, 64.09, 50.15), Spot(1426, 63.98, 50.49) } },
		{ "Gnome", "Alliance", 97188, M(1426, "Binjy Featherwhistle", 7954, 49.15, 48.13), 97046,
			M(1426, "Milli Featherwhistle", 7955, 49.12, 47.96),
			{ Spot(1426, 49.03, 48.08), Spot(1426, 49.10, 48.22), Spot(1426, 49.06, 48.17), Spot(1426, 49.17, 48.25) } },
		{ "NightElf", "Alliance", 97074, M(1457, "Jartsam", 4753, 38.42, 15.82), 95511,
			M(1457, "Lelanai", 4730, 38.00, 15.35),
			{ Spot(1457, 38.68, 15.17), Spot(1457, 38.89, 15.34), Spot(1457, 39.22, 15.76), Spot(1457, 39.09, 15.49) } },
		{ "Orc", "Horde", 97194, M(1454, "Kildar", 4752, 69.39, 13.11), 96994,
			M(1454, "Ogunaro Wolfrunner", 3362, 69.60, 12.60),
			{ Spot(1454, 69.88, 12.50), Spot(1454, 69.82, 11.99), Spot(1454, 69.58, 12.89), Spot(1454, 69.51, 11.59) } },
		{ "Troll", "Horde", 97200, M(1411, "Xar'Ti", 7953, 55.25, 75.57), 96989,
			M(1411, "Zjolnir", 7952, 55.22, 75.64),
			{ Spot(1411, 55.19, 75.70), Spot(1411, 55.18, 75.28), Spot(1411, 55.16, 75.79) } },
		{ "Scourge", "Horde", 97203, M(1420, "Velma Warnam", 4773, 60.09, 52.56), 96997,
			M(1420, "Zachariah Post", 4731, 59.87, 52.68),
			{ Spot(1420, 60.00, 52.70), Spot(1420, 59.84, 52.50), Spot(1420, 59.90, 52.86), Spot(1420, 59.92, 52.34) } },
		{ "Tauren", "Horde", 97204, M(1412, "Kar Stormsinger", 3690, 46.77, 61.98), 96982,
			M(1412, "Harb Clawhoof", 3685, 46.6, 62.0),
			{ Spot(1412, 46.88, 62.05), Spot(1412, 46.81, 62.05), Spot(1412, 46.94, 62.00) } },
	}
	-- Skyborne: Genn Fairweather 265756 does all of it, for both factions (Zephras Isle).
	local genn = M(2521, "Genn Fairweather", 265756, 53.83, 81.33)
	local gennMounts = { Spot(2521, 53.60, 81.38), Spot(2521, 53.66, 81.42), Spot(2521, 53.73, 81.36) }
	RACES[#RACES + 1] = { "Skyborne", "Alliance", 97205, genn, 96996, genn, gennMounts }
	RACES[#RACES + 1] = { "Skyborne", "Horde", 97205, genn, 96996, genn, gennMounts }
	for _, r in ipairs(RACES) do
		local race, faction, learnQ, trainer, mountQ, giver, mounts = r[1], r[2], r[3], r[4], r[5], r[6], r[7]
		local look = {}
		for i, spot in ipairs(mounts) do
			look[i] = O(spot, "FCQ_OBJ_MOUNT_LOOK", i)
		end
		CHAINS.ALL[#CHAINS.ALL + 1] = { key = "firstmount", general = true, optIn = true, low = true, always = true,
			nameKey = "FCQ_MOUNT_NAME", extraBody = "FCQ_MOUNT_BODY", level = 40, faction = faction,
			-- the card's icon (no reward item: you pick one of three or four); a stock riding icon
			icon = "Interface\\Icons\\Ability_Mount_RidingHorse",
			races = { [race] = true }, doneAny = MOUNT_GROUP,
			bodyArgs = function(c, H)
				return c.level, H.Zone(trainer.m)
			end,
			unsure = { "the race limit comes from Zygor only; req level 40 is measured for 4 of the 16 quests; the 100 gold"
				.. " comes from Zygor's gold check and guides (the quest text says only 'for a fee'), not measured in game",
				race == "Tauren" and "Tylana Clawhoof in Stonetalon gives the same kodo quest (97446); MH points at Harb"
				.. " Clawhoof next to the trainer; either one counts" or nil },
			quests = {
				-- handed in at the mount seller next to the trainer (controleronde B: QuestieDB; Skyborne: Genn both)
				{ q = learnQ, from = trainer, objs = { O(trainer, "FCQ_OBJ_MOUNT_LEARN", 1) }, to = giver },
				{ q = mountQ, from = giver, objs = look, to = giver },
			} }
	end
end

--------------------------------------------------------------------------------
-- The level 1 notes (Rob 22 Nov 2026 via sparring, verbatim: "b"): the quest that sends a new character to the class
-- trainer. All 56 class/race combinations of CharBaseInfo 71037; Skyborne have theirs at level 2. A note opens once
-- one quest of the same giver is handed in (needs): Zygor's order 52 of 52, Spoken prev 45 and 7 silent. It teaches
-- no spell, so it never comes before a spell chain, and a skipped one is shown up to level 5 (AFGELEID: the valleys
-- are 1-5, their trainers stop at 6). intro: the note is also the first step of a spell chain, so as a note it only
-- shows until that chain starts. Not seen in game. Places: Rob measured > this module > Zygor; nothing new from
-- HandyNotes_ClassTrainers (All Rights Reserved). Full table: docs/forever/CLASS_NOTES_2026-11-22.md.
--------------------------------------------------------------------------------
do -- a block of its own: Lua allows 200 locals in the main chunk
	local LAST = 5
	local N = {
		[197] = { npc = "Marshal McBride", id = 197, m = 1429, x = 48.92, y = 41.61 },
		[198] = { npc = "Khelden Bremen", id = 198, m = 1429, x = 49.66, y = 39.41 },
		[895] = { npc = "Thorgas Grimson", id = 895, m = 1426, x = 29.18, y = 67.46 },
		[911] = { npc = "Llane Beshere", id = 911, m = 1429, x = 50.24, y = 42.29 },
		[912] = { npc = "Thran Khorman", id = 912, m = 1426, x = 28.83, y = 67.24 },
		[915] = { npc = "Jorik Kerridan", id = 915, m = 1429, x = 50.31, y = 39.92 },
		[916] = { npc = "Solm Hargrin", id = 916, m = 1426, x = 28.37, y = 67.51 },
		[925] = { npc = "Brother Sammuel", id = 925, m = 1429, x = 50.43, y = 42.13 },
		[926] = { npc = "Bromos Grummner", id = 926, m = 1426, x = 28.83, y = 68.33 },
		[944] = { npc = "Marryk Nurribit", id = 944, m = 1426, x = 28.71, y = 66.36 },
		[2079] = { npc = "Conservator Ilthalaine", id = 2079, m = 1438, x = 58.70, y = 44.27 },
		[2119] = { npc = "Dannal Stern", id = 2119, m = 1420, x = 32.69, y = 65.56 },
		[2122] = { npc = "David Trias", id = 2122, m = 1420, x = 32.53, y = 65.65 },
		[2124] = { npc = "Isabella", id = 2124, m = 1420, x = 30.94, y = 66.06 },
		[2126] = { npc = "Maximillion", id = 2126, m = 1420, x = 30.91, y = 66.34 },
		[2980] = { npc = "Grull Hawkwind", id = 2980, m = 1412, x = 44.47, y = 77.51 },
		[3059] = { npc = "Harutt Thunderhorn", id = 3059, m = 1412, x = 43.75, y = 76.72 },
		[3060] = { npc = "Gart Mistrunner", id = 3060, m = 1412, x = 44.65, y = 76.56 },
		[3061] = { npc = "Lanka Farshot", id = 3061, m = 1412, x = 43.96, y = 76.36 },
		[3062] = { npc = "Meela Dawnstrider", id = 3062, m = 1412, x = 44.58, y = 76.56 },
		[3143] = { npc = "Gornek", id = 3143, m = 1411, x = 42.06, y = 68.33 },
		[3153] = { npc = "Frang", id = 3153, m = 1411, x = 42.89, y = 69.43 },
		[3154] = { npc = "Jen'shan", id = 3154, m = 1411, x = 42.84, y = 69.32 },
		[3155] = { npc = "Rwag", id = 3155, m = 1411, x = 41.28, y = 68.00 },
		[3156] = { npc = "Nartok", id = 3156, m = 1411, x = 40.65, y = 68.51 },
		[3157] = { npc = "Shikrik", id = 3157, m = 1411, x = 42.39, y = 69.00 },
		[3593] = { npc = "Alyissia", id = 3593, m = 1438, x = 59.64, y = 38.44 },
		[3594] = { npc = "Frahun Shadewhisper", id = 3594, m = 1438, x = 59.64, y = 38.66 },
		[3596] = { npc = "Ayanna Everstride", id = 3596, m = 1438, x = 58.65, y = 40.45 },
		[3597] = { npc = "Mardant Strongoak", id = 3597, m = 1438, x = 58.63, y = 40.29 },
		[5884] = { npc = "Mai'ah", id = 5884, m = 1411, x = 42.51, y = 69.04 },
		[248415] = { npc = "Tordrin Sternblade", id = 248415, m = 1429, x = 51.21, y = 40.81 },
		[251373] = { npc = "Xyton Silverwind", id = 251373, m = 2521, x = 41.66, y = 23.33 },
		[251376] = { npc = "Tai'ree Farsight", id = 251376, m = 2521, x = 42.47, y = 23.73 },
		[251379] = { npc = "Dorii Brightwhisper", id = 251379, m = 2521, x = 41.54, y = 23.68 },
		[251389] = { npc = "Akeri Duskblade", id = 251389, m = 2521, x = 43.75, y = 24.35 },
		[251964] = { npc = "Blademaster Ren", id = 251964, m = 2521, x = 43.65, y = 24.13 },
	}
	for _, p in pairs(N) do
		p.z = true -- every place in this table is Zygor's
	end
	local function note(class, faction, race, q, gate, level, from, to, before)
		table.insert(CHAINS[class], { key = "note", note = true, intro = before ~= nil, last = before or LAST, needs = gate,
			level = level, faction = faction, races = { [race] = true }, quests = { { q = q, from = from, to = to } } })
	end
	note("HUNTER", "Alliance", "Human", 92479, 7, 1, N[197], N[248415]) -- A Scribbled Letter
	note("MAGE", "Alliance", "Human", 3104, 7, 1, N[197], N[198]) -- Glyphic Letter
	note("PALADIN", "Alliance", "Human", 3101, 7, 1, N[197], N[925]) -- Consecrated Letter
	note("PRIEST", "Alliance", "Human", 3103, 7, 1, N[197], PR_P.anetta) -- Hallowed Letter
	note("ROGUE", "Alliance", "Human", 3102, 7, 1, N[197], N[915]) -- Encrypted Letter
	note("WARLOCK", "Alliance", "Human", 3105, 7, 1, N[197], WL_P.drusilla) -- Tainted Letter
	note("WARRIOR", "Alliance", "Human", 3100, 7, 1, N[197], N[911]) -- Simple Letter
	note("HUNTER", "Alliance", "Dwarf", 3108, 179, 1, SH_P.sten, N[895]) -- Etched Rune
	note("PALADIN", "Alliance", "Dwarf", 3107, 179, 1, SH_P.sten, N[926]) -- Consecrated Rune
	note("PRIEST", "Alliance", "Dwarf", 3110, 179, 1, SH_P.sten, PR_P.branstock) -- Hallowed Rune
	note("ROGUE", "Alliance", "Dwarf", 3109, 179, 1, SH_P.sten, N[916]) -- Encrypted Rune
	note("SHAMAN", "Alliance", "Dwarf", 98581, 179, 1, SH_P.sten, SH_P.teo, 3) -- Archaic Rune
	note("WARRIOR", "Alliance", "Dwarf", 3106, 179, 1, SH_P.sten, N[912]) -- Simple Rune
	note("MAGE", "Alliance", "Gnome", 3114, 179, 1, SH_P.sten, N[944]) -- Glyphic Memorandum
	note("PRIEST", "Alliance", "Gnome", 98574, 179, 1, SH_P.sten, PR_P.branstock) -- Hallowed Memorandum
	note("ROGUE", "Alliance", "Gnome", 3113, 179, 1, SH_P.sten, N[916]) -- Encrypted Memorandum
	note("WARLOCK", "Alliance", "Gnome", 3115, 179, 1, SH_P.sten, WL_P.alamar) -- Tainted Memorandum
	note("WARRIOR", "Alliance", "Gnome", 3112, 179, 1, SH_P.sten, N[912]) -- Simple Memorandum
	note("DRUID", "Alliance", "NightElf", 3120, 456, 1, N[2079], N[3597]) -- Verdant Sigil
	note("HUNTER", "Alliance", "NightElf", 3117, 456, 1, N[2079], N[3596]) -- Etched Sigil
	note("PRIEST", "Alliance", "NightElf", 3119, 456, 1, N[2079], PR_P.shanda) -- Hallowed Sigil
	note("ROGUE", "Alliance", "NightElf", 3118, 456, 1, N[2079], N[3594]) -- Encrypted Sigil
	note("WARRIOR", "Alliance", "NightElf", 3116, 456, 1, N[2079], N[3593]) -- Simple Sigil
	note("HUNTER", "Horde", "Orc", 3087, 788, 1, N[3143], N[3154]) -- Etched Parchment
	note("MAGE", "Horde", "Orc", 98576, 788, 1, N[3143], N[5884]) -- Glyphic Parchment
	note("ROGUE", "Horde", "Orc", 3088, 788, 1, N[3143], N[3155]) -- Encrypted Parchment
	note("SHAMAN", "Horde", "Orc", 3089, 788, 1, N[3143], N[3157]) -- Rune-Inscribed Parchment
	note("WARLOCK", "Horde", "Orc", 3090, 788, 1, N[3143], N[3156]) -- Tainted Parchment
	note("WARRIOR", "Horde", "Orc", 2383, 788, 1, N[3143], N[3153]) -- Simple Parchment
	note("HUNTER", "Horde", "Troll", 3082, 788, 1, N[3143], N[3154]) -- Etched Tablet
	note("MAGE", "Horde", "Troll", 3086, 788, 1, N[3143], N[5884]) -- Glyphic Tablet
	note("PRIEST", "Horde", "Troll", 3085, 788, 1, N[3143], PR_P.kenjai) -- Hallowed Tablet
	note("ROGUE", "Horde", "Troll", 3083, 788, 1, N[3143], N[3155]) -- Encrypted Tablet
	note("SHAMAN", "Horde", "Troll", 3084, 788, 1, N[3143], N[3157]) -- Rune-Inscribed Tablet
	note("WARLOCK", "Horde", "Troll", 98575, 788, 1, N[3143], N[3156]) -- Tainted Tablet
	note("WARRIOR", "Horde", "Troll", 3065, 788, 1, N[3143], N[3153]) -- Simple Tablet
	note("DRUID", "Horde", "Tauren", 3094, 747, 1, N[2980], N[3060]) -- Verdant Note
	note("HUNTER", "Horde", "Tauren", 3092, 747, 1, N[2980], N[3061]) -- Etched Note
	note("SHAMAN", "Horde", "Tauren", 3093, 747, 1, N[2980], N[3062]) -- Rune-Inscribed Note
	note("WARRIOR", "Horde", "Tauren", 3091, 747, 1, N[2980], N[3059]) -- Simple Note
	note("MAGE", "Horde", "Scourge", 3098, 364, 1, PA_P.sarvis, N[2124]) -- Glyphic Scroll
	note("PALADIN", "Horde", "Scourge", 98601, 364, 1, PA_P.sarvis, PA_P.aramis, 1) -- A Difficult Path
	note("PRIEST", "Horde", "Scourge", 3097, 364, 1, PA_P.sarvis, PR_P.duesten) -- Hallowed Scroll
	note("ROGUE", "Horde", "Scourge", 3096, 364, 1, PA_P.sarvis, N[2122]) -- Encrypted Scroll
	note("WARLOCK", "Horde", "Scourge", 3099, 364, 1, PA_P.sarvis, N[2126]) -- Tainted Scroll
	note("WARRIOR", "Horde", "Scourge", 3095, 364, 1, PA_P.sarvis, N[2119]) -- Simple Scroll
	note("DRUID", "Alliance", "Skyborne", 92485, 92461, 2, SH_P.rorian, N[251373]) -- A Student of Nature
	note("HUNTER", "Alliance", "Skyborne", 92482, 92461, 2, SH_P.rorian, N[251376]) -- The Way of the Hunter
	note("MAGE", "Alliance", "Skyborne", 92481, 92461, 2, SH_P.rorian, N[251379]) -- A Student of the Arcane
	note("ROGUE", "Alliance", "Skyborne", 92483, 92461, 2, SH_P.rorian, N[251389]) -- At Home in the Shadows
	note("WARRIOR", "Alliance", "Skyborne", 92532, 92461, 2, SH_P.rorian, N[251964]) -- The Warrior's Path
	note("DRUID", "Horde", "Skyborne", 92485, 92461, 2, SH_P.rorian, N[251373]) -- A Student of Nature
	note("HUNTER", "Horde", "Skyborne", 92482, 92461, 2, SH_P.rorian, N[251376]) -- The Way of the Hunter
	note("ROGUE", "Horde", "Skyborne", 92483, 92461, 2, SH_P.rorian, N[251389]) -- At Home in the Shadows
	note("SHAMAN", "Horde", "Skyborne", 92484, 92461, 2, SH_P.rorian, SH_P.boro, 2) -- Embracing the Elements
	note("WARRIOR", "Horde", "Skyborne", 92532, 92461, 2, SH_P.rorian, N[251964]) -- The Warrior's Path
end

local MOONGLADE, TELEPORT_MOONGLADE = 1450, 18960

local function Done(q)
	local f = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
	if f then
		local ok, v = pcall(f, q)
		if ok then
			return v and true or false
		end
	end
	return false
end

local function InLog(q)
	local f = C_QuestLog and C_QuestLog.GetLogIndexForQuestID
	if f then
		local ok, v = pcall(f, q)
		return ok and v ~= nil and v ~= 0
	end
	return false
end

local function ObjDone(q)
	local f = C_QuestLog and C_QuestLog.IsComplete
	if f then
		local ok, v = pcall(f, q)
		return ok and v and true or false
	end
	return false
end

--- This step's quest, or one of its alternatives, is done / in the log.
local function AnyDone(e)
	if Done(e.q) then
		return true
	end
	for _, a in ipairs(e.alt or {}) do
		if Done(a) then
			return true
		end
	end
	return false
end

--- The quest id of this step that is in your log (an alternative counts), or nil.
local function LogQuest(e)
	if InLog(e.q) then
		return e.q
	end
	for _, a in ipairs(e.alt or {}) do
		if InLog(a) then
			return a
		end
	end
	return nil
end

local function ItemCount(id)
	for _, fn in ipairs({ C_Item and C_Item.GetItemCount, GetItemCount }) do
		if fn then
			local ok, n = pcall(fn, id)
			if ok and type(n) == "number" then
				return n
			end
		end
	end
	return 0
end

local function HaveItem(id)
	return ItemCount(id) > 0
end

--- One objective of a quest in your log: finished? items = one of them in your bags (o.count: the FIRST item needs that
--- many, the others count as done when one is there: warrior charms 8 each, or the Essence; Fable check 17 Nov 2026);
--- idx = the client's objective.
local function ObjFinished(q, o)
	if o.items then
		for i, id in ipairs(o.items) do
			local n = ItemCount(id)
			if (i == 1 and o.count and n >= o.count) or ((i > 1 or not o.count) and n > 0) then
				return true
			end
		end
		return false
	end
	if o.idx and C_QuestLog and C_QuestLog.GetQuestObjectives then
		local ok, list = pcall(C_QuestLog.GetQuestObjectives, q)
		local row = ok and type(list) == "table" and list[o.idx]
		if row then
			return row.finished and true or false
		end
	end
	return false
end

--- 23 Nov 2026 (Rob via sparring: "kunnen we dat daar ook niet gewoon in hetzelfde schermpje erbij plaatsen met hoeveel ik
--- op dat moment heb?"): how far you are with this step, in the client's own words ("Vile Familiar Head: 4/6"), or nil.
--- An item step with a count reads your bags; otherwise the quest's own objective (o.idx), or every objective of it.
local function ObjProgress(q, o)
	if not q then
		return nil
	end
	if o and o.items and o.count then
		local id = o.items[1]
		local name
		if C_Item and C_Item.GetItemNameByID then
			local ok, n = pcall(C_Item.GetItemNameByID, id)
			name = ok and type(n) == "string" and n or nil
		end
		return ("%s: %d/%d"):format(name or ("#" .. tostring(id)), math.min(ItemCount(id), o.count), o.count)
	end
	if not (C_QuestLog and C_QuestLog.GetQuestObjectives) then
		return nil
	end
	local ok, list = pcall(C_QuestLog.GetQuestObjectives, q)
	if not ok or type(list) ~= "table" then
		return nil
	end
	local rows = (o and o.idx and list[o.idx]) and { list[o.idx] } or list
	local out = {}
	for _, r in ipairs(rows) do
		local t = type(r) == "table" and r.text
		if type(t) == "string" and t ~= "" and not (issecretvalue and issecretvalue(t)) then
			out[#out + 1] = t
		end
	end
	return #out > 0 and table.concat(out, " · ") or nil
end

local function Known(id)
	for _, fn in ipairs({ IsPlayerSpell, IsSpellKnown }) do
		if fn then
			local ok, k = pcall(fn, id)
			if ok and k then
				return true
			end
		end
	end
	return false
end

local function ZoneName(m)
	if C_Map and C_Map.GetMapInfo then
		local ok, info = pcall(C_Map.GetMapInfo, m)
		if ok and info and info.name then
			return info.name
		end
	end
	return "#" .. tostring(m)
end

--- A locale text with zone names filled in: maps = nil, one map id, or a list of them (16 Dec 2026).
local function ZoneText(key, maps)
	if type(maps) == "table" then
		local names = {}
		for i, m in ipairs(maps) do
			names[i] = ZoneName(m)
		end
		return ns:L(key):format(unpack(names))
	end
	return maps and ns:L(key):format(ZoneName(maps)) or ns:L(key)
end

-- NPC names per client language (rule 20 Oct 2026: every game name is the name THAT client shows). Filled from measured
-- data; a language missing here shows the English name. enUS/nlNL/itIT use English (no Dutch client; Forever itIT = English).
-- GEMETEN 16 Nov 2026 (mh-research): Wowhead Forever NPC tooltips per locale + the Spoken addon's name files (control: npc
-- 233 "Bauer Saldean" in both). English-looking de/fr names came back without Wowhead's [brackets] = that client's name.
-- 3064 esES: sources disagree (Runatótem vs Tótem de Runa), majority kept. 11799 esMX: not known, left out.
local NPC_NAMES = {
	-- the level 1 notes, 22 Nov 2026 (Wowhead Forever npc tooltips per language, checked again by the build chat)
	[197] = { deDE = "Marshal McBride", frFR = "Maréchal McBride", esES = "Alguacil McBride", esMX = "Alguacil McBride", ptBR = "Major Belmonte", ruRU = "Маршал Макбрайд" },
	[198] = { deDE = "Khelden Bremen", frFR = "Khelden Bremen", esES = "Khelden Bremen", esMX = "Khelden Bremen", ptBR = "Gaspar Melchior", ruRU = "Кельден Бремен" },
	[895] = { deDE = "Thorgas Grimson", frFR = "Thorgas Grimson", esES = "Thorgas Grimson", esMX = "Thorgas Grimson", ptBR = "Thorgas Grimson", ruRU = "Торгас Мрачнон" },
	[911] = { deDE = "Llane Beshere", frFR = "Llane Beshere", esES = "Llane Beshere", esMX = "Llane Beshere", ptBR = "Hipólito Valentim", ruRU = "Ллан Бишер" },
	[912] = { deDE = "Thran Khorman", frFR = "Thran Khorman", esES = "Thran Khorman", esMX = "Thran Khorman", ptBR = "Thran Khorman", ruRU = "Тран Корман" },
	[915] = { deDE = "Jorik Kerridan", frFR = "Jorik Kerridan", esES = "Jorik Kerridan", esMX = "Jorik Kerridan", ptBR = "Rufino Raposo", ruRU = "Джорик Керридан" },
	[916] = { deDE = "Solm Hargrin", frFR = "Solm Hargrin", esES = "Solm Hargrin", esMX = "Solm Hargrin", ptBR = "Solm Hargrin", ruRU = "Сольм Харгрин" },
	[925] = { deDE = "Bruder Sammuel", frFR = "Frère Sammuel", esES = "Hermano Sammuel", esMX = "Hermano Sammuel", ptBR = "Irmão Samuel", ruRU = "Брат Самуэль" },
	[926] = { deDE = "Bromos Grummner", frFR = "Bromos Grummner", esES = "Bromos Grummner", esMX = "Bromos Grummner", ptBR = "Bromos Grummner", ruRU = "Бромос Груммнер" },
	[944] = { deDE = "Marryk Nurribit", frFR = "Marryk Nurribit", esES = "Marryk Nurribit", esMX = "Marryk Nurribit", ptBR = "Marryk Nurribit", ruRU = "Маррик Нуррибит" },
	[2079] = { deDE = "Konservator Ilthalaine", frFR = "Conservateur Ilthalaine", esES = "Conservador Ilthalaine", esMX = "Conservador Ilthalaine", ptBR = "Conservador Ilthalaine", ruRU = "Опекун Илталайн" },
	[2119] = { deDE = "Dannal Stern", frFR = "Dannal Stern", esES = "Dannal Stern", esMX = "Dannal Stern", ptBR = "Dannal Stern", ruRU = "Даннал Штерн" },
	[2122] = { deDE = "David Trias", frFR = "David Trias", esES = "David Trias", esMX = "David Trias", ptBR = "Davi Trias", ruRU = "Давид Триас" },
	[2124] = { deDE = "Isabella", frFR = "Isabella", esES = "Isabella", esMX = "Isabella", ptBR = "Isabella", ruRU = "Изабелла" },
	[2126] = { deDE = "Maximillion", frFR = "Maximillion", esES = "Maximillion", esMX = "Maximillion", ptBR = "Maximillion", ruRU = "Максимиллион" },
	[2980] = { deDE = "Grull Hawkwind", frFR = "Grull Hawkwind", esES = "Grull Vientaguilar", esMX = "Grull Viento de Halcón", ptBR = "Grull Vento do Falcão", ruRU = "Грулл Соколиный Ветер" },
	[3059] = { deDE = "Harutt Thunderhorn", frFR = "Harutt Thunderhorn", esES = "Harutt Tronacuerno", esMX = "Harutt Tronacuerno", ptBR = "Harutt Chifre Troante", ruRU = "Харутт Громовой Рог" },
	[3060] = { deDE = "Gart Mistrunner", frFR = "Gart Mistrunner", esES = "Gart Correbruma", esMX = "Gart Correbruma", ptBR = "Gart Corre com a Névoa", ruRU = "Гарт Вестник Туманов" },
	[3061] = { deDE = "Lanka Farshot", frFR = "Lanka Farshot", esES = "Lanka Tirolargo", esMX = "Lanka Tirolejano", ptBR = "Lanka Tiro Distante", ruRU = "Ланко Дальний Выстрел" },
	[3062] = { deDE = "Meela Dawnstrider", frFR = "Meela Dawnstrider", esES = "Meela Caminalba", esMX = "Meela Caminalba", ptBR = "Meela Anda com a Aurora", ruRU = "Мила Рассветная Странница" },
	[3143] = { deDE = "Gornek", frFR = "Gornek", esES = "Gornek", esMX = "Gornek", ptBR = "Gornek", ruRU = "Горнек" },
	[3153] = { deDE = "Frang", frFR = "Frang", esES = "Frang", esMX = "Frang", ptBR = "Frang", ruRU = "Франг" },
	[3154] = { deDE = "Jen'shan", frFR = "Jen'shan", esES = "Jen'shan", esMX = "Jen'shan", ptBR = "Jen'shan", ruRU = "Джен'шан" },
	[3155] = { deDE = "Rwag", frFR = "Rwag", esES = "Rwag", esMX = "Rwag", ptBR = "Rwag", ruRU = "Руаг" },
	[3156] = { deDE = "Nartok", frFR = "Nartok", esES = "Nartok", esMX = "Nartok", ptBR = "Nartok", ruRU = "Нарток" },
	[3157] = { deDE = "Shikrik", frFR = "Shikrik", esES = "Shikrik", esMX = "Shikrik", ptBR = "Shikrik", ruRU = "Шикрик" },
	[3593] = { deDE = "Alyissia", frFR = "Alyissia", esES = "Alyissia", esMX = "Alyissia", ptBR = "Alyissia", ruRU = "Алайссия" },
	[3594] = { deDE = "Frahun Shadewhisper", frFR = "Frahun Shadewhisper", esES = "Frahun Sombrusurro", esMX = "Frahun Sombrusurro", ptBR = "Frahun Umbrurmúrio", ruRU = "Фрагун Шепот Тени" },
	[3596] = { deDE = "Ayanna Everstride", frFR = "Ayanna Everstride", esES = "Ayanna Semprerguida", esMX = "Ayanna Semprerguida", ptBR = "Ayanna Perenanda", ruRU = "Аянна Вечнобродка" },
	[3597] = { deDE = "Mardant Strongoak", frFR = "Mardant Strongoak", esES = "Mardant Cebaforte", esMX = "Mardant Fuerterroble", ptBR = "Mardant Carvalhaço", ruRU = "Мардант Крепкий Дуб" },
	[5884] = { deDE = "Mai'ah", frFR = "Mai'ah", esES = "Mai'ah", esMX = "Mai'ah", ptBR = "Mai'ah", ruRU = "Май'ах" },
	[248415] = { deDE = "Tordrin Sternblade", frFR = "Tordrin Durelame", esES = "Tordrin Hojadusta", esMX = "Tordrin Filosevero", ptBR = "Tordrin Caulâmina", ruRU = "Тордрин Мракоруб" },
	[251373] = { deDE = "Xyton Silberwind", frFR = "Xyton Vent-argent", esES = "Xyton Ventargento", esMX = "Xyton Ventargento", ptBR = "Xyton Brisaprata", ruRU = "Зитон Среброветрый" },
	[251376] = { deDE = "Tai'ree Farsight", frFR = "Tai'ree Doublevue", esES = "Tai'ree Vista Lejana", esMX = "Tai'ree Vistadista", ptBR = "Tai'ree Fitalonge", ruRU = "Тай'ри Дальний Взор" },
	[251379] = { deDE = "Dorii Brightwhisper", frFR = "Dorii Murméclat", esES = "Dorii Susurro Brillante", esMX = "Dorii Susurro Alegre", ptBR = "Dorii Soproluz", ruRU = "Дорийя Громкий Шепот" },
	[251389] = { deDE = "Akeri Duskblade", frFR = "Akeri Lamebrune", esES = "Akeri Hoja Umbría", esMX = "Akeri Hoja Umbría", ptBR = "Akeri Gumúmbrio", ruRU = "Акери Клинок Сумерек" },
	[251964] = { deDE = "Klingenmeisterin Ren", frFR = "Maître-lame Ren", esES = "Maestra del acero Ren", esMX = "Maestra del acero Ren", ptBR = "Mestre de Espadas Ren", ruRU = "Мастер клинка Рен" },
	-- weapon class quests, 18 Nov 2026 (mh-research: Wowhead Forever per locale + Spoken; [4722] ptBR 1 source)
	[5878] = { deDE = "Thun'grim Firegaze", frFR = "Thun'grim Firegaze", esES = "Thun'grim Vistafuego", esMX = "Thun'grim Vistafuego", ptBR = "Thun'grim Olhafogo", ruRU = "Тун'грим Огневзор" },
	[294] = { deDE = "Marshal Haggard", frFR = "Maréchal Haggard", esES = "Alguacil Haggard", esMX = "Mariscal Haggard", ptBR = "Delegado Fadigas", ruRU = "Маршал Хаггард" },
	[6031] = { deDE = "Tormus Deepforge", frFR = "Tormus Deepforge", esES = "Tormus Forjahonda", esMX = "Tormus Forjahonda", ptBR = "Tormus Baixaforja", ruRU = "Тормус Подземная Кузня" },
	[6142] = { deDE = "Mathiel", frFR = "Mathiel", esES = "Mathiel", esMX = "Mathiel", ptBR = "Mathiel", ruRU = "Матиль" },
	[1500] = { deDE = "Coleman Farthing", frFR = "Coleman Farthing", esES = "Coleman Lontananza", esMX = "Coleman Farthing", ptBR = "Eurico Palhares", ruRU = "Колман Фартинг" },
	[6247] = { deDE = "Doan Karhan", frFR = "Doan Karhan", esES = "Doan Karhan", esMX = "Doan Karhan", ptBR = "Doan Karhan", ruRU = "Доан Кархан" },
	[6266] = { deDE = "Menara Voidrender", frFR = "Menara Voidrender", esES = "Menara Nadiz", esMX = "Menara Nadiz", ptBR = "Menara Nihila", ruRU = "Менара Расщепительница Бездны" },
	[4722] = { deDE = "Rau Cliffrunner", frFR = "Rau Cliffrunner", esES = "Rau Abiscorredor", esMX = "Rau Abiscorredor", ptBR = "Rau Corta Montes", ruRU = "Рау Скальный Бегун" },
	[4218] = { deDE = "Denatharion", frFR = "Denatharion", esES = "Denatharion", esMX = "Denatharion", ptBR = "Denatharion", ruRU = "Денатарион" },
	[4217] = { deDE = "Mathrengyl Bearwalker", frFR = "Mathrengyl Bearwalker", esES = "Mathrengyl Garroso", esMX = "Mathrengyl Garroso", ptBR = "Mathrengyl Ursivagus", ruRU = "Матренгил Медвежья Лапа" },
	[11802] = { deDE = "Dendrite Starblaze", frFR = "Dendrite Starblaze", esES = "Dendrite Rafagaestelar", esMX = "Dendrita Rafagaestelar", ptBR = "Dendrite Stellardor", ruRU = "Дендрит Блеск Звезд" },
	[11956] = { deDE = "Großer Bärengeist", frFR = "Esprit du Grand ours", esES = "Espíritu del gran oso", esMX = "Espíritu del gran oso", ptBR = "Espírito do Grande Urso", ruRU = "Дух Великого Медведя" },
	[3064] = { deDE = "Gennia Runetotem", frFR = "Gennia Runetotem", esES = "Gennia Runatótem", esMX = "Gennia Tótem de Runa", ptBR = "Gennia Runa Totem", ruRU = "Генния Рунический Тотем" },
	-- Skyborne Moonglade intro (1 Dec 2026): GEMETEN Wowhead Forever tooltips per locale (gamedata, Turak 3033 as control).
	[259118] = { deDE = "Muln Earthfury", frFR = "Muln Rageterre", esES = "Muln Furiatierra", esMX = "Muln Furiatierra", ptBR = "Muln Terrafúria", ruRU = "Мулн Гнев Земли" },
	[270459] = { deDE = "Alfina Nightgaze", frFR = "Alfina Noctemire", esES = "Alfina Miradanocturna", esMX = "Alfina Vistanoche", ptBR = "Alfina Fitanoite", ruRU = "Альфина Ночной Взор" },
	[5504] = { deDE = "Sheldras Moontree", frFR = "Sheldras Moontree", esES = "Sheldras Moontree", esMX = "Sheldras Árbol Lunar", ptBR = "Sheldras Lunárvore", ruRU = "Шельдрас Лунное Древо" },
	[3033] = { deDE = "Turak Runetotem", frFR = "Turak Runetotem", esES = "Turak Runatótem", esMX = "Turak Tótem de Runa", ptBR = "Turak Runa Totem", ruRU = "Тюрак Рунический Тотем" },
	[3702] = { deDE = "Alanndarian Nightsong", frFR = "Alanndarian Nightsong", esES = "Alanndarian Arrullanoche", esMX = "Alanndarian Arrullanoche", ptBR = "Alanndária Noturcanto", ruRU = "Аландариан Песня Ночи" },
	[3448] = { deDE = "Tonga Runetotem", frFR = "Tonga Runetotem", esES = "Tonga Runatótem", esMX = "Tonga Tótem de Runa", ptBR = "Tonga Runa Totem", ruRU = "Тонга Рунический Тотем" },
	[11799] = { deDE = "Tajarri", frFR = "Tajarri", esES = "Tajarri", ptBR = "Tajarri", ruRU = "Таджарри" },
	[9619] = { deDE = "Torwa Pathfinder", frFR = "Torwa Pathfinder", esES = "Abrecaminos Torwa", esMX = "Torwa Abrecaminos", ptBR = "Torwa Mateiro", ruRU = "Землепроходец Торва" },
	[11957] = { deDE = "Großer Katzengeist", frFR = "Esprit du Grand félin", esES = "Gran espíritu felino", esMX = "Gran espíritu felino", ptBR = "Espírito do Grande Felino", ruRU = "Дух Великой Кошки" },
	[272054] = { deDE = "Avatar von Saeyleenan", frFR = "Avatar de Saeyleenan", esES = "Avatar de Saeyleenan", esMX = "Avatar de Saeyleenan", ptBR = "Avatar de Saeyleenan", ruRU = "Аватара Сэйлинан" },
	[252359] = { deDE = "Lotheluum Starbreeze", frFR = "Lotheluum Brise-Stellaire", esES = "Lotheluum Brisa Estelar", esMX = "Lotheluum Brisa Estelar", ptBR = "Lotheluum Brisastral", ruRU = "Лотелум Звездный Ветер" },
	[255853] = { deDE = "Urs'endris", frFR = "Urs'endris", esES = "Urs'endris", esMX = "Urs'endris", ptBR = "Urs'endris", ruRU = "Урс'ендрис" },
	-- Warlock (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale; esMX gaps from Spoken esMX.lua; control npc
	-- 233 again). Missing esMX = not measured, English shows. 460 ruRU "Мрачнн" is as Wowhead has it (kept).
	[459] = { deDE = "Drusilla La Salle", frFR = "Drusilla La Salle", esES = "Drusilla La Salle", esMX = "Drusilla La Salle", ptBR = "Drusilla La Salle", ruRU = "Друзилла ла Салле" },
	[460] = { deDE = "Alamar Grimm", frFR = "Alamar Grimm", esES = "Alamar Grimm", esMX = "Alamar Grimm", ptBR = "Alamar Carranca", ruRU = "Аламар Мрачнн" },
	[5765] = { deDE = "Ruzan", frFR = "Ruzan", esES = "Ruzan", esMX = "Ruzan", ptBR = "Ruzan", ruRU = "Рузан" },
	[5667] = { deDE = "Venya Marthand", frFR = "Venya Marthand", esES = "Venya Martmani", esMX = "Venya Marthand", ptBR = "Vênia Martingil", ruRU = "Вения Мартанд" },
	[6121] = { deDE = "Remen Marcot", frFR = "Remen Marcot", esES = "Remen Marcot", esMX = "Remen Marcot", ptBR = "Rêmulo Marcos", ruRU = "Ремен Маркот" },
	[6120] = { deDE = "Lago Blackwrench", frFR = "Lago Blackwrench", esES = "Llago Llavenegra", esMX = "Yago Llavenegra", ptBR = "Iago Chavenegra", ruRU = "Лаго Злобноверт" },
	[6122] = { deDE = "Gakin der Dunkelbinder", frFR = "Gakin le Tisse-noir", esES = "Gakin el Presotenebra", esMX = "Gakin el Presotenebra", ptBR = "Gakin, o Neromante", ruRU = "Гакин Темнопряд" },
	[3294] = { deDE = "Ophek", frFR = "Ophek", esES = "Ophek", esMX = "Ophek", ptBR = "Ophek", ruRU = "Офек" },
	[5875] = { deDE = "Gan'rul Bloodeye", frFR = "Gan'rul Bloodeye", esES = "Ojo sangriento de Gan'rul", esMX = "Gan'rul Ojosangre", ptBR = "Gan'rul Olho de Sangue", ruRU = "Ган'рул Кровавый Глаз" },
	[5724] = { deDE = "Ageron Kargal", frFR = "Ageron Kargal", esES = "Ageron Kargal", esMX = "Ageron Kargal", ptBR = "Ageron Karhal", ruRU = "Агерон Каргал" },
	[5675] = { deDE = "Carendin Halgar", frFR = "Carendin Halgar", esES = "Carendin Halgar", esMX = "Carendin Halgar", ptBR = "Silvério Hidalgo", ruRU = "Карендин Халгар" },
	[6244] = { deDE = "Takar der Seher", frFR = "Takar le Prophète", esES = "Takar el Profeta", esMX = "Takar el Vidente", ptBR = "Takar, o Vidente", ruRU = "Такар Провидец" },
	[5909] = { deDE = "Cazul", frFR = "Cazul", esES = "Cazul", esMX = "Cazul", ptBR = "Cazul", ruRU = "Казул" },
	[5910] = { deDE = "Zankaja", frFR = "Zankaja", esES = "Zankaja", esMX = "Zankaja", ptBR = "Zankaja", ruRU = "Занкайя" },
	[3464] = { deDE = "Gazrog", frFR = "Gazrog", esES = "Gazrog", esMX = "Gazrog", ptBR = "Gazrog", ruRU = "Газрог" },
	[4197] = { deDE = "Ken'zigla", frFR = "Ken'zigla", esES = "Ken'zigla", esMX = "Ken'zigla", ptBR = "Ken'zigla", ruRU = "Кен'зигла" },
	[5911] = { deDE = "Grunzer Logmar", frFR = "Grunt Logmar", esES = "Bruto Logmar", esMX = "Bruto Logmar", ptBR = "Bruto Logmar", ruRU = "Рубака Логмар" },
	[5908] = { deDE = "Grunzer Dogran", frFR = "Grunt Dogran", esES = "Bruto Dogran", esMX = "Bruto Dogran", ptBR = "Bruto Dogran", ruRU = "Рубака Догран" },
	[3363] = { deDE = "Magar", frFR = "Magar", esES = "Magar", esMX = "Magar", ptBR = "Magar", ruRU = "Магар" },
	[5693] = { deDE = "Godrick Farsan", frFR = "Godrick Farsan", esES = "Godrick Farsan", esMX = "Godrick Farsan", ptBR = "Godofredo Fasano", ruRU = "Годрик Фарсан" },
	[6251] = { deDE = "Strahad Farsan", frFR = "Strahad Farsan", esES = "Strahad Farsan", esMX = "Strahad Farsan", ptBR = "Strahad Farsan", ruRU = "Страхад Фарсан" },
	[6294] = { deDE = "Krom Stoutarm", frFR = "Krom Stoutarm", esES = "Krom Brazorrecio", esMX = "Krom Brazorrecio", ptBR = "Krom Braçoforte", ruRU = "Кром Крепкорук" },
	[6293] = { deDE = "Jorah Annison", frFR = "Jorah Annison", esES = "Jorah Annison", esMX = "Jorah Annison", ptBR = "Jonas Anísio", ruRU = "Йорах Аннисон" },
	[461] = { deDE = "Demisette Cloyce", frFR = "Demisette Cloyce", esES = "Demisette Cloyce", esMX = "Demisette Cloyce", ptBR = "Joyce Lopes", ruRU = "Демизетта Клойс" },
	[5172] = { deDE = "Briarthorn", frFR = "Eglantine", esES = "Brezospina", esMX = "Brezospina", ptBR = "Cravespinho", ruRU = "Остротерн" },
	[3326] = { deDE = "Zevrost", frFR = "Zevrost", esES = "Zevrost", esMX = "Zevrost", ptBR = "Zevrost", ruRU = "Зеврост" },
	[4563] = { deDE = "Kaal Soulreaper", frFR = "Kaal Soulreaper", esES = "Revientalmas Kaal", esMX = "Kaal Segador de Almas", ptBR = "Kaal Ceifalma", ruRU = "Каел Жнец Душ" },
	[5520] = { deDE = "Spackle Thornberry", frFR = "Spackle Thornberry", esES = "Spackle Espinamora", esMX = "Spackle Zarzamora", ptBR = "Spackle Cardopomo", ruRU = "Шпакл Шиповникс" },
	[6382] = { deDE = "Jubaal Corpseseeker", frFR = "Jubahl Cherche-corps", esES = "Jubahl Buscadáver", esMX = "Jubahl Buscador de cadáveres", ptBR = "Jubahl Catadefunto", ruRU = "Жубал Труполов" },
	[5815] = { deDE = "Kurgul", frFR = "Kurgul", esES = "Kurgul", esMX = "Kurgul", ptBR = "Kurgul", ruRU = "Кургул" },
	[5753] = { deDE = "Martha Strain", frFR = "Martha Strain", esES = "Martha Forza", esMX = "Martha Strain", ptBR = "Marta Seixas", ruRU = "Марта Стрейн" },
	[14436] = { deDE = "Mor'zul Bloodbringer", frFR = "Mor'zul Bloodbringer", esES = "Mor'zul Sangredoble", esMX = "Mor'zul Sangredoble", ptBR = "Mor'zul Trazangre", ruRU = "Мор'зул Кровопуск" },
	[14522] = { ruRU = "Ур'дан" }, -- Ur'dan (GEMETEN WH-F ruRU, 18 Nov 2026); other languages: "Ur'dan"
	[14437] = { deDE = "Gorzeeki Wildeyes", frFR = "Gorzeeki Wildeyes", esES = "Gorzeeki Ojosalvajes", esMX = "Gorzeeki Ojovago", ptBR = "Gorzeeki Olholouco", ruRU = "Горзиеки Дикоглаз" },
	[9516] = { deDE = "Lord Banehollow", frFR = "Seigneur Banehollow", esES = "Lord Pesadilla", ptBR = "Lorde Nihilus", ruRU = "Лорд Гиблопуст" },
	[14469] = { deDE = "Niby der Allmächtige", frFR = "Niby le Tout-puissant", esES = "Niby el Todopoderoso", esMX = "Niby el Todopoderoso", ptBR = "Niby, o Todo-poderoso", ruRU = "Ниби Всемогущий" },
	[14470] = { deDE = "Impsy", frFR = "Démonet", esES = "Diblis", ptBR = "Diabretim", ruRU = "Бесенок" },
	[14504] = { deDE = "Schreckensrossgeist", frFR = "Esprit de Destrier de l'effroi", esES = "Espíritu Corcelorror", ptBR = "Espírito de Corcel Medonho", ruRU = "Дух коня погибели" },
	-- Warrior (17 Nov 2026, mh-research, same way; second source Spoken agreed where both had a name). 6236 esMX: not measured.
	[913] = { deDE = "Lyria Du Lac", frFR = "Lyria Du Lac", esES = "Lyria Du Lac", esMX = "Lyria Du Lac", ptBR = "Lyria Du Lac", ruRU = "Лирия дю Лак" },
	[6089] = { deDE = "Harry Burlguard", frFR = "Harry Burlguard", esES = "Harry Burlguard", esMX = "Harry Burlguard", ptBR = "Ari Barbotina", ruRU = "Гарри Берлгард" },
	[6090] = { deDE = "Bartleby", frFR = "Bartleby", esES = "Bartleby", esMX = "Bartleby", ptBR = "Bartolino", ruRU = "Бартлби" },
	[1229] = { deDE = "Granis Swiftaxe", frFR = "Granis Swiftaxe", esES = "Granis Hachaveloz", esMX = "Granis Hachaveloz", ptBR = "Granis Celeraxa", ruRU = "Гранис Быстрый Топор" },
	[6114] = { deDE = "Muren Stormpike", frFR = "Muren Foudrepique", esES = "Muren Pico Tormenta", esMX = "Muren Pico Tormenta", ptBR = "Muren Lançatroz", ruRU = "Марен Грозовая Вершина" },
	[3598] = { deDE = "Kyra Windblade", frFR = "Kyra Windblade", esES = "Kyra Espada del Viento", esMX = "Kyra Espada del Viento", ptBR = "Kyra Laminéola", ruRU = "Кайра Ветрорез" },
	[4088] = { deDE = "Elanaria", frFR = "Elanaria", esES = "Elanaria", esMX = "Elanaria", ptBR = "Elanaria", ruRU = "Эланария" },
	[3169] = { deDE = "Tarshaw Jaggedscar", frFR = "Tarshaw Jaggedscar", esES = "Tarshaw Marcauna", esMX = "Tarshaw Marcauna", ptBR = "Tarshaw Zigatriz", ruRU = "Таршо Рваный Шрам" },
	[3063] = { deDE = "Krang Stonehoof", frFR = "Krang Stonehoof", esES = "Krang Pezuñapétrea", esMX = "Krang Pezuña Pétrea", ptBR = "Krang Casco de Pedra", ruRU = "Кранг Каменное Копыто" },
	[5810] = { deDE = "Uzzek", frFR = "Uzzek", esES = "Uzzek", esMX = "Uzzek", ptBR = "Uzzek", ruRU = "Уззек" },
	[2131] = { deDE = "Austil de Mon", frFR = "Austil de Mon", esES = "Austil de Mon", esMX = "Austil de Mon", ptBR = "Austil de Mon", ruRU = "Остил де Мон" },
	[1496] = { deDE = "Todeswache Dillinger", frFR = "Garde noir Dillinger", esES = "Guardia de la Muerte Dillinger", esMX = "Guardia de la Muerte Dillinger", ptBR = "Necroguarda Dinis", ruRU = "Страж смерти Диллинжер" },
	[252377] = { deDE = "Seena Skybreaker", frFR = "Seena Briseciel", esES = "Seena Rompecielos", esMX = "Seena Rompecielos", ptBR = "Seena Rompe-céus", ruRU = "Сиина Небовержица" },
	[5479] = { deDE = "Wu Shen", frFR = "Wu Shen", esES = "Wu Shen", esMX = "Wu Shen", ptBR = "Wu Shen", ruRU = "Ву Шен" },
	[3354] = { deDE = "Sorek", frFR = "Sorek", esES = "Sorek", esMX = "Sorek", ptBR = "Sorek", ruRU = "Сорек" },
	[6236] = { deDE = "Klannoc Macleod", frFR = "Klannoc Macleod", esES = "Klannoc Macleod", ptBR = "Klannoc Macleod", ruRU = "Кланнок Маклеод" },
	[6176] = { deDE = "Bath'rah der Windbehüter", frFR = "Bath'rah la Vigie des vents", esES = "Bath'rah el Cazavientos", esMX = "Bath'rah el Vigía del viento", ptBR = "Bath'rah, o Vigia dos Ventos", ruRU = "Бат'ра Ветростраж" },
	[7572] = { deDE = "Gefallener Held der Horde", frFR = "Héros déchu de la Horde", esES = "Héroe caído de la Horda", esMX = "Héroe caído de la Horda", ptBR = "Herói Caído da Horda", ruRU = "Павший герой Орды" },
	-- Hunter (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale; control npc 233; Spoken agreed where it had a name).
	-- 3065 esES: Spoken says "Guin Crinafilada", Wowhead kept. 8405 esMX: not on Wowhead, left out. 3352 de/fr: Zygor's
	-- language file has other names; Wowhead Forever kept (AFGELEID which one the client shows).
	[3601] = { deDE = "Dazalar", frFR = "Dazalar", esES = "Dazalar", esMX = "Dazalar", ptBR = "Dazalar", ruRU = "Дазалар" },
	[4146] = { deDE = "Jocaste", frFR = "Jocaste", esES = "Jocaste", esMX = "Jocaste", ptBR = "Jocasta", ruRU = "Иокаста" },
	[1231] = { deDE = "Grif Wildheart", frFR = "Grif Wildheart", esES = "Grif Corazón Salvaje", esMX = "Grif Corazón Salvaje", ptBR = "Grif Selvacuore", ruRU = "Гриф Дикое Сердце" },
	[10090] = { deDE = "Belia Thundergranite", frFR = "Belia Thundergranite", esES = "Belia Tronagranito", esMX = "Belia Tronagranito", ptBR = "Bélia Granitrondo", ruRU = "Белия Громовой Гранит" },
	[3171] = { deDE = "Thotar", frFR = "Thotar", esES = "Thotar", esMX = "Thotar", ptBR = "Thotar", ruRU = "Тотар" },
	[3352] = { deDE = "Ormak Grimshot", frFR = "Ormak Grimshot", esES = "Ormak Tirosiniestro", esMX = "Ormak Tirosiniestro", ptBR = "Ormak Tiroatroz", ruRU = "Ормак Лютострел" },
	[3065] = { deDE = "Yaw Sharpmane", frFR = "Yaw Sharpmane", esES = "Yaw Crinafilada", esMX = "Yaw Crinafilada", ptBR = "Yaw Crina Cortante", ruRU = "Йо Колкая Грива" },
	[3039] = { deDE = "Holt Thunderhorn", frFR = "Holt Thunderhorn", esES = "Holt Tronacuerno", esMX = "Holt Tronacuerno", ptBR = "Holto Chifre Troante", ruRU = "Холь Громовой Рог" },
	[251507] = { deDE = "Josephine Carson", frFR = "Joséphine Carson", esES = "Josephine Carson", esMX = "Josephine Carson", ptBR = "Josefina Carsom", ruRU = "Жозефина Карсон" },
	[258930] = { deDE = "Isaac Chan", frFR = "Isaac Chan", esES = "Isaac Chan", esMX = "Isaac Chan", ptBR = "Isaac Chan", ruRU = "Исаак Чан" },
	[252389] = { deDE = "Quel'ana Quickgale", frFR = "Quel'ana Vent-Vif", esES = "Quel'ana Prestovendaval", esMX = "Quel'ana Ventarrápido", ptBR = "Quel'ana Ventiágil", ruRU = "Кве'лана Быстрый Порыв" },
	[254411] = { deDE = "Quel'dora Quickgale", frFR = "Quel'dora Vent-Vif", esES = "Quel'dora Prestovendaval", esMX = "Quel'dora Ventarrápido", ptBR = "Quel'dora Ventiágil", ruRU = "Кель'дора Стремительный Шторм" },
	[4205] = { deDE = "Dorion", frFR = "Dorion", esES = "Dorion", esMX = "Dorion", ptBR = "Dorion", ruRU = "Дорион" },
	[5116] = { deDE = "Olmin Burningbeard", frFR = "Olmin Burningbeard", esES = "Olmin Barbanllamas", esMX = "Olmin Barbardiente", ptBR = "Olmin Barbardente", ruRU = "Олмин Пламебород" },
	[5516] = { deDE = "Ulfir Ironbeard", frFR = "Ulfir Ironbeard", esES = "Ulfir Barbaférrea", esMX = "Ulfir Barbaférrea", ptBR = "Ulfir Barbaférrea", ruRU = "Ульфир Железнобород" },
	[8405] = { deDE = "Ogtinc", frFR = "Ogtinc", esES = "Ogtinc", ptBR = "Ogtinc", ruRU = "Огтинк" },
	-- Rogue (17 Nov 2026, mh-research: Spoken name files; 13283, 3328, 2425 from Wowhead Forever tooltips per locale;
	-- control npc 233). A name equal to English = Spoken's rule "missing = not translated" (12 spot checks on Wowhead).
	-- Veenix (4086) and the Dead Drop: not measured, English shows.
	[917] = { deDE = "Keryn Sylvius", frFR = "Keryn Sylvius", esES = "Keryn Sylvius", esMX = "Keryn Sylvius", ptBR = "Anabela Cabreira", ruRU = "Керин Сильвиус" },
	[332] = { deDE = "Meister Mathias Shaw", frFR = "Maître Mathias Shaw", esES = "Maestro Mathias Shaw", esMX = "Maestro Mathias Shaw", ptBR = "Mestre Mathias Shaw", ruRU = "Мастер Матиас Шоу" },
	[1234] = { deDE = "Hogral Bakkan", frFR = "Hogral Bakkan", esES = "Hogral Bakkan", esMX = "Hogral Bakkan", ptBR = "Hogral Bakkan", ruRU = "Хограл Баккан" },
	[5165] = { deDE = "Hulfdan Blackbeard", frFR = "Hulfdan Blackbeard", esES = "Hulfdan Barbanegra", esMX = "Hulfdan Barbanegra", ptBR = "Hulfdan Barbanegra", ruRU = "Хальфдан Чернобород" },
	[6886] = { deDE = "Onin MacHammar", frFR = "Onin MacHammar", esES = "Onin MacHammar", esMX = "Onin MacHammar", ptBR = "Onin MacHammar", ruRU = "Онин МакМолот" },
	[3599] = { deDE = "Jannok Breezesong", frFR = "Jannok Breezesong", esES = "Jannok Brisón", esMX = "Jannok Brisón", ptBR = "Jannok Brisacanto", ruRU = "Джаннок Поющий Ветерок" },
	[4163] = { deDE = "Syurna", frFR = "Syurna", esES = "Syurna", esMX = "Syurna", ptBR = "Syurna", ruRU = "Сиарна" },
	[6946] = { deDE = "Renzik \"Das Messer\"", frFR = "Renzik \"le kriss\"", esES = "Renzik \"Cuchillo\"", esMX = "Renzik \"Chafarote\"", ptBR = "Renzik, \"O Bicudo\"", ruRU = "Рензик Нож" },
	[6966] = { deDE = "Lucius", frFR = "Lucius", esES = "Lucius", esMX = "Lucius", ptBR = "Lucius", ruRU = "Люций" },
	[7024] = { deDE = "Agentin Kearnen", frFR = "Agent Kearnen", esES = "Agente Kearnen", esMX = "Agente Kearnen", ptBR = "Agente Marta Hari", ruRU = "Посланница Кеарнен" },
	[13283] = { deDE = "Lord Tony Romano", frFR = "Seigneur Tony Romano", esES = "Lord Tony Romano", esMX = "Lord Tony Romano", ptBR = "Lorde Tony Romano", ruRU = "Лорд Тони Романо" },
	[3170] = { deDE = "Kaplak", frFR = "Kaplak", esES = "Kaplak", esMX = "Kaplak", ptBR = "Kaplak", ruRU = "Каплак" },
	[6446] = { deDE = "Therzok", frFR = "Therzok", esES = "Therzok", esMX = "Therzok", ptBR = "Therzok", ruRU = "Терзок" },
	[2130] = { deDE = "Marion Call", frFR = "Marion Call", esES = "Marion Call", esMX = "Marion Call", ptBR = "Marion Calder", ruRU = "Марион Зов" },
	[6467] = { deDE = "Mennet Carkad", frFR = "Mennet Carkad", esES = "Mennet Carkad", esMX = "Mennet Carkad", ptBR = "Júnio Aquino", ruRU = "Меннит Каркад" },
	[6522] = { deDE = "Andron Gant", frFR = "Andron Gant", esES = "Andron Gant", esMX = "Andron Gant", ptBR = "Andron Gante", ruRU = "Андрон Гант" },
	[2425] = { deDE = "Varimathras", frFR = "Varimathras", esES = "Varimathras", esMX = "Varimathras", ptBR = "Varimatras", ruRU = "Вариматрас" },
	[3401] = { deDE = "Shenthul", frFR = "Shenthul", esES = "Shenthul", esMX = "Shenthul", ptBR = "Shenthul", ruRU = "Шентул" },
	[3402] = { deDE = "Zando'zan", frFR = "Zando'zan", esES = "Zando'zan", esMX = "Zando'zan", ptBR = "Zando'zan", ruRU = "Зандо'зан" },
	[7161] = { deDE = "Wrenix der Jämmerliche", frFR = "Wrenix le Misérable", esES = "Desdio el Desdichado", esMX = "Desdio el Desdichado", ptBR = "Wrenix, o Ignóbil", ruRU = "Реникс Презренный" },
	[7233] = { deDE = "Zuchtmeister Fizzule", frFR = "Sous-chef Fizzule", esES = "Capataz Burbujita", esMX = "Capataz Fizzule", ptBR = "Capataz Arruela", ruRU = "Надсмотрщик Физзул" },
	[2391] = { deDE = "Serge Hinott", frFR = "Serge Hinott", esES = "Serge Hinott", esMX = "Serge Hinott", ptBR = "Serguei Hinoto", ruRU = "Серж Хинотт" },
	[3328] = { deDE = "Ormok", frFR = "Ormok", esES = "Ormok", esMX = "Ormok", ptBR = "Ormok", ruRU = "Ормок" },
	[6768] = { deDE = "Lord Jorach Ravenholdt", frFR = "Seigneur Jorach Ravenholdt", esES = "Lord Jorach Ravenholdt", esMX = "Lord Jorach Ravenholdt", ptBR = "Lorde Jorach Corvoforte", ruRU = "Лорд Джорах Черный Ворон" },
	[8379] = { deDE = "Erzmagier Xylem", frFR = "Archimage Xylem", esES = "Archimago Xylem", esMX = "Archimago Xylem", ptBR = "Arquimago Tauriel", ruRU = "Верховный маг Ксилем" },
	-- Shaman (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale, control npc 233; 5899 esMX from Spoken).
	-- Left out (not on Wowhead in that language): esMX 5891/251166/5895/258098/257808/258203, ptBR 251166/257808/258203.
	-- 251374 ptBR left out on purpose: Wowhead says "Moldavento" without "Boro" (looks broken). 5887 ptBR "Ranago" kept
	-- as Wowhead has it (doubt in TESTLIJST).
	[5887] = { deDE = "Canaga Earthcaller", frFR = "Canaga Earthcaller", esES = "Clamor de Tierra Canaga", esMX = "Canaga Clamatierras", ptBR = "Ranago Arauto da Terra", ruRU = "Канага заклинатель земли" },
	[5888] = { deDE = "Seherin Ravenfeather", frFR = "Prophétesse Ravenfeather", esES = "Profeta Plumacuervo", esMX = "Vidente Pluma de Cuervo", ptBR = "Vidente Pena do Corvo", ruRU = "Провидица Воронье Перо" },
	[5891] = { deDE = "Schwache Erdmanifestation", frFR = "Manifestation de terre mineure", esES = "Manifestación de tierra menor", ptBR = "Manifestação Menor de Terra", ruRU = "Низшее воплощение земли" },
	[251166] = { deDE = "Schwache Erdmanifestation", frFR = "Manifestation de terre mineure", esES = "Manifestación de tierra menor", ruRU = "Низшее воплощение земли" },
	[3173] = { deDE = "Swart", frFR = "Swart", esES = "Swart", esMX = "Swart", ptBR = "Swart", ruRU = "Злобр" },
	[3066] = { deDE = "Narm Skychaser", frFR = "Narm Skychaser", esES = "Narm Cazacielo", esMX = "Narm Cazacielo", ptBR = "Narm Persegue-céus", ruRU = "Нарм Небесный Охотник" },
	[5892] = { deDE = "Searn Firewarder", frFR = "Searn Firewarder", esES = "Searn Guardafogo", esMX = "Searn Guardafogo", ptBR = "Searn Guardafogo", ruRU = "Огнир хранитель Огня" },
	[5907] = { deDE = "Kranal Fiss", frFR = "Kranal Fiss", esES = "Kranal Fiss", esMX = "Kranal Fiss", ptBR = "Kranal Fiss", ruRU = "Кранал Фисс" },
	[5900] = { deDE = "Telf Joolam", frFR = "Telf Joolam", esES = "Telf Joolam", esMX = "Telf Joolam", ptBR = "Telf Joolam", ruRU = "Телф Джулам" },
	[5901] = { deDE = "Islen Waterseer", frFR = "Islen Waterseer", esES = "Islen Vident'aqua", esMX = "Islen Vidente del Agua", ptBR = "Islen Vidente da Água", ruRU = "Ислен Заклинатель Воды" },
	[5899] = { deDE = "Brine", frFR = "Brine", esES = "Salmuera", esMX = "Salmuera", ptBR = "Salma", ruRU = "Брин" },
	-- GEMETEN 8 Dec 2026: gamedata npc 7007 --game forever per locale (control: 5901 matches the row above).
	[7007] = { deDE = "Tiev Mordune", frFR = "Tiev Mordune", esES = "Tiev Mordune", esMX = "Tiev Mordune", ptBR = "Tiev Borduno", ruRU = "Тьев Мордун" },
	[5895] = { deDE = "Schwache Wassermanifestation", frFR = "Manifestation d'eau mineure", esES = "Manifestación de agua menor", ptBR = "Manifestação Menor da Água", ruRU = "Низшее воплощение воды" },
	[5905] = { deDE = "Prate Cloudseer", frFR = "Prate Cloudseer", esES = "Prate Nubeprofeta", esMX = "Prate Vidente de las Nubes", ptBR = "Pradosa Fita Nuvens", ruRU = "Пратта Заклинательница Туч" },
	[3032] = { deDE = "Beram Skychaser", frFR = "Beram Skychaser", esES = "Beram Cazacielo", esMX = "Beram Cazacielo", ptBR = "Beram Persegue-céus", ruRU = "Берам Небесный Охотник" },
	[251361] = { deDE = "Rorian der Tagsucher", frFR = "Rorian le Cherchejour", esES = "Rorian el Buscadía", esMX = "Rorian, el Buscadías", ptBR = "Rorian, o Caça-alva", ruRU = "Рориан Искатель Утра" },
	[251374] = { deDE = "Windformer Boro", frFR = "Sculpte-vent Boro", esES = "Formavientos Boro", esMX = "Formavientos Boro", ruRU = "Ваятель Ветра Боро" },
	[252382] = { deDE = "Sessaria Skystride", frFR = "Sessaria Marcheciel", esES = "Sessaria Caminante del Cielo", esMX = "Sessaria Zancacielo", ptBR = "Sessaria Andacéu", ruRU = "Сессария Небесная Странница" },
	[268592] = { deDE = "Olariaan Swiftburn", frFR = "Olariaan Vivebrûle", esES = "Olariaan Ardeveloz", esMX = "Olariaan Fuegoveloz", ptBR = "Olariaan Queimabreve", ruRU = "Олариан Быстрая Вспышка" },
	[658] = { deDE = "Sten Stoutarm", frFR = "Sten Stoutarm", esES = "Sten Brazofuerte", esMX = "Sten Brazorrecio", ptBR = "Sten Braçoforte", ruRU = "Стен Крепкорук" },
	[257446] = { deDE = "Teo Hammerstorm", frFR = "Teo Martel-tempête", esES = "Teo Mazatormenta", esMX = "Teo Mazatormenta", ptBR = "Teo Tempestelo", ruRU = "Тео Молотошторм" },
	[258113] = { deDE = "Ingrid Dunwald", frFR = "Ingrid Dunwald", esES = "Ingrid Montocre", esMX = "Ingrid Montocre", ptBR = "Ingrid Dunwald", ruRU = "Ингрид Дунвальд" },
	[258098] = { deDE = "Eldrun Stormbreaker", frFR = "Eldrun Brise-tempête", esES = "Eldrun Rompetormentas", ptBR = "Eldrun Rompe-procelas", ruRU = "Элдрун Тучегон" },
	[257597] = { deDE = "Bruegs Kindleborn", frFR = "Bruegs Flammené", esES = "Bruegs Prendecirios", esMX = "Bruegs Sangrellamas", ptBR = "Bruegs Igninato", ruRU = "Брюкс Дитя Искр" },
	[257808] = { deDE = "Braldir Ashmantle", frFR = "Braldir Houppecendre", esES = "Braldir Mantoceniza", ruRU = "Бралдир Пеплоплащ" },
	[258043] = { deDE = "Norric Lochthane", frFR = "Norric Lochthane", esES = "Norric Lochthane", esMX = "Norric Lagolord", ptBR = "Norric Lochthane", ruRU = "Норрик Тан Лока" },
	[258203] = { deDE = "Hervdana Saegrund", frFR = "Hervdana Saegrund", esES = "Hervdana Saegrund", ruRU = "Гервдана Саэгрунд" },
	-- Priest (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale; Spoken agreed where it has the name; control
	-- npc 233 again). 2129 esES: Wowhead "Clérigo", Spoken "Clérico" (Wowhead kept). 10922 esMX: Spoken only.
	[376] = { deDE = "Hohepriesterin Laurena", frFR = "Grande prêtresse Laurena", esES = "Suma Sacerdotisa Laurena", esMX = "Suma sacerdotisa Laurena", ptBR = "Alta-sacerdotisa Laurena", ruRU = "Верховная жрица Лорена" },
	[11406] = { deDE = "Hohepriester Rohan", frFR = "Grandprêtre Rohan", esES = "Sumo Sacerdote Rohan", esMX = "Sumo sacerdote Rohan", ptBR = "Sumo Sacerdote Rohan", ruRU = "Верховный жрец Рохан" },
	[258785] = { deDE = "Hohepriesterin Mims", frFR = "Grande prêtresse Mims", esES = "Suma sacerdotisa Mims", esMX = "Suma sacerdotisa Mims", ptBR = "Alta-sacerdotisa Mims", ruRU = "Верховная жрица Мимс" },
	[11401] = { deDE = "Priesterin Alathea", frFR = "Prêtresse Alathea", esES = "Sacerdotisa Alathea", esMX = "Sacerdotisa Alathea", ptBR = "Sacerdotisa Alathea", ruRU = "Жрица Алатея" },
	[6018] = { deDE = "Ur'kyo", frFR = "Ur'kyo", esES = "Ur'kyo", esMX = "Ur'kyo", ptBR = "Ur'kyo", ruRU = "Ур'кьо" },
	[4606] = { deDE = "Aelthalyste", frFR = "Aelthalyste", esES = "Aelthalyste", esMX = "Aelthalyste", ptBR = "Aelthalyste", ruRU = "Эльталисте" },
	[375] = { deDE = "Priesterin Anetta", frFR = "Prêtresse Anetta", esES = "Sacerdotisa Anetta", esMX = "Sacerdotisa Anetta", ptBR = "Sacerdotisa Anita", ruRU = "Жрица Анетта" },
	[377] = { deDE = "Priesterin Josetta", frFR = "Prêtresse Josetta", esES = "Sacerdotisa Josetta", esMX = "Sacerdotisa Josetta", ptBR = "Sacerdotisa Joselita", ruRU = "Жрица Жозетта" },
	[837] = { deDE = "Branstock Khalder", frFR = "Branstock Khalder", esES = "Silo Khalder", esMX = "Silo Khalder", ptBR = "Branstock Khalder", ruRU = "Брансток Халдер" },
	[1226] = { deDE = "Maxan Anvol", frFR = "Maxan Anvol", esES = "Maxan Anvol", esMX = "Maxan Anvol", ptBR = "Maxan Begurno", ruRU = "Максан Анвол" },
	[3595] = { deDE = "Shanda", frFR = "Shanda", esES = "Shanda", esMX = "Shanda", ptBR = "Shanda", ruRU = "Шанда" },
	[3600] = { deDE = "Laurna Morninglight", frFR = "Laurna Morninglight", esES = "Laurna Luzdelalba", esMX = "Laurna Luzdelalba", ptBR = "Laurna Luzalbor", ruRU = "Лорна Утренний Свет" },
	[3707] = { deDE = "Ken'jai", frFR = "Ken'jai", esES = "Ken'jai", esMX = "Ken'jai", ptBR = "Ken'jai", ruRU = "Кен'джай" },
	[3706] = { deDE = "Tai'jin", frFR = "Tai'jin", esES = "Tai'jin", esMX = "Tai'jin", ptBR = "Tai'jin", ruRU = "Тай'джин" },
	[2123] = { deDE = "Dunkler Kleriker Duesten", frFR = "Sombre clerc Duesten", esES = "Clérico oscuro Duesten", esMX = "Clérigo oscuro Duesten", ptBR = "Clérigo das Trevas Duesten", ruRU = "Темный священник Дьюстен" },
	[2129] = { deDE = "Dunkler Kleriker Beryl", frFR = "Sombre clerc Beryl", esES = "Clérigo oscuro Beryl", esMX = "Clérigo oscuro Beryl", ptBR = "Clérigo das Trevas Beryl", ruRU = "Темный священник Берил" },
	[5489] = { deDE = "Bruder Joshua", frFR = "Frère Joshua", esES = "Hermano Joshua", esMX = "Hermano Joshua", ptBR = "Irmão Josué", ruRU = "Брат Джошуа" },
	-- Paladin (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale, control npc 233). Missing esMX/ptBR = Wowhead
	-- has no name there. 5149 and 1854 esMX from Spoken. 927 esES, 6179/10838/1569 ruRU: Spoken disagrees, Wowhead kept.
	-- 11406 (Rohan) is already in the priest lines above.
	[927] = { deDE = "Bruder Wilhelm", frFR = "Frère Wilhelm", esES = "Hermano Wilhelm", esMX = "Hermano Wilhelm", ptBR = "Irmão Guilhermino", ruRU = "Брат Вильгельм" },
	[6171] = { deDE = "Duthorian Rall", frFR = "Duthorian Rall", esES = "Duthorian Rall", esMX = "Duthorian Rall", ptBR = "Benedito Brião", ruRU = "Даториан Ралл" },
	[6174] = { deDE = "Stephanie Turner", frFR = "Stephanie Turner", esES = "Stephanie Turner", esMX = "Stephanie Turner", ptBR = "Stephanie Turner", ruRU = "Стефани Тернер" },
	[6173] = { deDE = "Gazin Tenorm", frFR = "Gazin Tenorm", esES = "Gazin Tenorm", esMX = "Gazin Tenorm", ptBR = "Gazin Tenorm", ruRU = "Газин Тенорм" },
	[6172] = { deDE = "Henze Faulk", frFR = "Henze Faulk", esES = "Henze Faulk", esMX = "Henze Faulk", ptBR = "Henze Faulk", ruRU = "Хенз Фолк" },
	[5149] = { deDE = "Brandur Ironhammer", frFR = "Brandur Ironhammer", esES = "Brandur Martiyerro", esMX = "Brandur Martiyerro", ptBR = "Brandur Ferromalho", ruRU = "Брандар Железный Молот" },
	[6179] = { deDE = "Tiza Battleforge", frFR = "Tiza Battleforge", esES = "Tiza Forjabatalla", esMX = "Tiza Forjabatalla", ptBR = "Tiza Beloforja", ruRU = "Тиза Кузнебой" },
	[6175] = { deDE = "John Turner", frFR = "John Turner", esES = "John Turner", esMX = "John Turner", ptBR = "João Turner", ruRU = "Джон Тернер" },
	[6178] = { deDE = "Muiredon Battleforge", frFR = "Muiredon Battleforge", esES = "Muiredon Forjabatalla", esMX = "Muiredon Forjabatalla", ptBR = "Muiredon Beloforja", ruRU = "Майридон Кузнебой" },
	[6177] = { deDE = "Narm Faulk", frFR = "Narm Faulk", esES = "Narm Faulk", esMX = "Narm Faulk", ptBR = "Narm Faulk", ruRU = "Нарм Фолк" },
	[6182] = { deDE = "Daphne Stilwell", frFR = "Daphne Stilwell", esES = "Daphne Fontana", esMX = "Daphne Fontana", ptBR = "Dafne Calmafonte", ruRU = "Дафна Стилвелл" },
	[6181] = { deDE = "Jordan Stilwell", frFR = "Jordan Stilwell", esES = "Jordan Fontana", esMX = "Jordan Fontana", ptBR = "Jardel Calmafonte", ruRU = "Джордан Стилвелл" },
	[6241] = { deDE = "Bailor Stonehand", frFR = "Bailor Stonehand", esES = "Bailor Petramano", esMX = "Bailor Petramano", ptBR = "Bailor Manopedra", ruRU = "Балор Крепкорук" },
	[3649] = { deDE = "Thundris Windwirker", frFR = "Thundris Windweaver", esES = "Thundris Tejevientos", esMX = "Thundris Tejevientos", ptBR = "Trovejius Tecevento", ruRU = "Тандрис Ветропряд" },
	[5491] = { deDE = "Arthur der Treue", frFR = "Arthur le Fidèle", esES = "Arthur el Leal", esMX = "Arthur el Leal", ptBR = "Artur, o Fiel", ruRU = "Артур Верный" },
	[928] = { deDE = "Lord Grayson Shadowbreaker", frFR = "Seigneur Grayson Shadowbreaker", esES = "Lord Grisillo Quiebrasombras", esMX = "Lord Grisillo Quiebrasombras", ptBR = "Lorde Grayson Quebrassombra", ruRU = "Лорд Грейсон Тенелом" },
	[10838] = { deDE = "Kommandant Ashlam Valorfist", frFR = "Commandant Ashlam Valorfist", esES = "Comandante Ashlam Puñovalor", esMX = "Comandante Ashlam Puñovalor", ptBR = "Comandante Ashlam Punhobom", ruRU = "Командир Ашлам Отважный Кулак" },
	[1854] = { deDE = "Hohepriester Thel'danis", frFR = "Grand prêtre Thel'danis", esES = "Sumo Sacerdote Thel'danis", esMX = "Sumo sacerdote Thel'danis", ptBR = "Sumo Sacerdote Thel'danis", ruRU = "Верховный жрец Тель'данис" },
	[1416] = { deDE = "Grimand Elmore", frFR = "Grimand Elmore", esES = "Grimand Elmore", esMX = "Grimand Elmore", ptBR = "Grimand Elmore", ruRU = "Гриманд Элмор" },
	[2357] = { deDE = "Merideth Carlson", frFR = "Merideth Carlson", esES = "Merideth Carlson", ptBR = "Judite Castanheira", ruRU = "Меридет Карлсон" },
	[14566] = { deDE = "Uralter Pferdegeist", frFR = "Ancien esprit équin", esES = "Antiguo espíritu equino", ptBR = "Espírito Equino Antigo", ruRU = "Дух древнего коня" },
	[14568] = { deDE = "Schattensichels gefallenes Streitross", frFR = "Destrier déchu de Ravassombre", esES = "Arremetedor Atracoscuro", ptBR = "Corcel Caído de Noctilatrus", ruRU = "Падший скакун Темного Терзателя" },
	[1569] = { deDE = "Schattenpriester Sarvis", frFR = "Prêtre des ombres Sarvis", esES = "Sacerdote de las Sombras Sarvis", esMX = "Sacerdote de las Sombras Sarvis", ptBR = "Sacerdote Sombrio Sarvis", ruRU = "Жрец Тьмы Сарвис" },
	[244808] = { deDE = "Aramis Hammerhand", frFR = "Aramis Mainmartel", esES = "Aramis Manomartillo", esMX = "Aramis Manomartillo", ptBR = "Aramis Cerramartelo", ruRU = "Арамис Хаммерхенд" },
	[246152] = { deDE = "Shari Stilwell", frFR = "Shari Morpuits", esES = "Shari Fontana", esMX = "Shari Fontana", ptBR = "Shária Calmafonte", ruRU = "Шари Стилвелл" },
	[246349] = { deDE = "Brenton Samuels", frFR = "Breton Samuels", esES = "Breton Samuels", esMX = "Breton Samuels", ptBR = "Bretônio Samuel", ruRU = "Бретон Самуэльс" },
	[246393] = { deDE = "Jorin Croge", frFR = "Jorin Croge", esES = "Jorin Croge", esMX = "Jorin Croge", ptBR = "Jorin Croge", ruRU = "Джорин Крог" },
	[246378] = { deDE = "Danitha Morr", frFR = "Danitha Morr", esES = "Danitha Morr", esMX = "Danitha Morr", ptBR = "Danitha Morr", ruRU = "Данита Морр" },
	[10181] = { deDE = "Fürstin Sylvanas Windrunner", frFR = "Dame Sylvanas Windrunner", esES = "Lady Sylvanas Brisaveloz", esMX = "Lady Sylvanas Brisaveloz", ptBR = "Grande Dama Sylvana Correventos", ruRU = "Леди Сильвана Ветрокрылая" },
	[257648] = { deDE = "Tanis Alderwood", frFR = "Tanis Aulnebois", esES = "Tanis Alderwood", esMX = "Tanis Alisero", ptBR = "Tanis Amieiro", ruRU = "Танис Элдервуд" },
	[257655] = { deDE = "Todeswache Billmuth", frFR = "Nécrogarde Billmuth", esES = "Guardia de la Muerte Billmuth", esMX = "Guardia de la Muerte Billmuth", ptBR = "Necroguarda Billmuth", ruRU = "Страж смерти Билмут" },
	[257663] = { deDE = "Todeswache Falgan", frFR = "Nécrogarde Falgan", esES = "Guardia de la Muerte Falgan", esMX = "Guardia de la Muerte Falgan", ptBR = "Necroguarda Falgan", ruRU = "Страж смерти Фалган" },
	[248840] = { deDE = "Trevan Rol", frFR = "Trevan Rol", esES = "Trevan Rol", esMX = "Trevan Rol", ptBR = "Trevano Rol", ruRU = "Треван Рол" },
	[259611] = { deDE = "Todeswache Baldren", frFR = "Nécrogarde Baldren", esES = "Guardia de la Muerte Baldren", esMX = "Guardia de la muerte Baldren", ptBR = "Necroguarda Baldreno", ruRU = "Страж смерти Балдрен" },
	[248755] = { deDE = "Lumina Windsinger", frFR = "Lumina Chantelevent", esES = "Lumina Vientocantor", esMX = "Lumina Vientocantor", ptBR = "Lúmina Cantavento", ruRU = "Люмина Песнь Ветра" },
	[259620] = { deDE = "Lumina Windsinger", frFR = "Lumina Chantelevent", esES = "Lumina Vientocantor", ruRU = "Люмина Песнь Ветра" },
	[259649] = { deDE = "Ulric Frostveil", frFR = "Ulric Voile-de-givre", esES = "Ulric Veloescarcha", esMX = "Ulric Veloscarcha", ptBR = "Ulorico Glacivéu", ruRU = "Ульрик Фроствейл" },
	[3539] = { deDE = "Ott", frFR = "Ott", esES = "Ott", esMX = "Ott", ptBR = "Ott", ruRU = "Отт" },
	[260093] = { deDE = "Garen Largo", frFR = "Garen Largo", esES = "Garen Largo", esMX = "Garen Largo", ptBR = "Gareno Largo", ruRU = "Гарен Ларго" },
	-- Forsaken Charger (1 Dec 2026): Wowhead Forever tooltips per locale (control: the subtitle changed per locale).
	[5994] = { deDE = "Zayus", frFR = "Zayus", esES = "Zayus", esMX = "Zayus", ptBR = "Zayus", ruRU = "Зайус" },
	[11878] = { deDE = "Nathanos Blightcaller", frFR = "Nathanos le Flétrisseur", esES = "Nathanos Clamorinfecto", esMX = "Nathanos Clamañublo", ptBR = "Nathanos Arauto da Praga", ruRU = "Натанос Гнилостень" },
	-- Mage (17 Nov 2026, mh-research: Wowhead Forever tooltips per locale; control npc 233; Spoken agreed where it had a
	-- name). 252373 and 8395 esMX: not on Wowhead, left out. 14368 esMX: from Spoken (Wowhead has none).
	[328] = { deDE = "Zaldimar Wefhellt", frFR = "Zaldimar Wefhellt", esES = "Zaldimar Wefhellt", esMX = "Zaldimar Wefhellt", ptBR = "Zaldimar Wefhellt", ruRU = "Залдимар Вефхеллт" },
	[5497] = { deDE = "Jennea Cannon", frFR = "Jennea Cannon", esES = "Jennea Cannon", esMX = "Jennea Cañón", ptBR = "Jana Catão", ruRU = "Джинния Пушка" },
	[1228] = { deDE = "Magis Sparkmantle", frFR = "Magis Sparkmantle", esES = "Magis Chispamanto", esMX = "Magis Chispamanto", ptBR = "Magis Fagulhamanto", ruRU = "Магис Искроплащ" },
	[5144] = { deDE = "Bink", frFR = "Bink", esES = "Bink", esMX = "Bink", ptBR = "Bink", ruRU = "Бинк" },
	[7312] = { deDE = "Dink", frFR = "Dink", esES = "Dink", esMX = "Dink", ptBR = "Dink", ruRU = "Динк" },
	[252373] = { deDE = "Anathamaas Aetherwind", frFR = "Anathamaas Vent-d'éther", esES = "Anathamaas Vientoéter", ptBR = "Anathamaas Brisetéria", ruRU = "Анатамаас Эфирный Ветер" },
	[256507] = { deDE = "Belann Windwood", frFR = "Belann Vif-Bois", esES = "Belann Vientomadera", esMX = "Belann Vientosauco", ptBR = "Belann Lenhéolo", ruRU = "Беланн Древо Ветров" },
	[1309] = { deDE = "Wynne Larson", frFR = "Wynne Larson", esES = "Wynne Larson", esMX = "Wynne Larson", ptBR = "Manoela Galante", ruRU = "Уинн Ларсон" },
	[5694] = { deDE = "Zaubermeister Andromath", frFR = "Grand sorcier Andromath", esES = "Sumo Hechicero Andromath", esMX = "Sumo Hechicero Andromath", ptBR = "Grão-Feiticeiro Andromath", ruRU = "Верховный колдун Андромат" },
	[331] = { deDE = "Maginor Dumas", frFR = "Maginor Dumas", esES = "Maginor Dumas", esMX = "Maginor Dumas", ptBR = "Maginor Dumas", ruRU = "Магинор Дюма" },
	[211033] = { deDE = "Garion Wendell", frFR = "Garion Wendell", esES = "Garion Wendell", esMX = "Garion Wendell", ptBR = "Garion Wendell", ruRU = "Гэрион Уэнделл" },
	[7311] = { deDE = "Uthel'nay", frFR = "Uthel'nay", esES = "Uthel'nay", esMX = "Uthel'nay", ptBR = "Uthel'nay", ruRU = "Утель'най" },
	[5880] = { deDE = "Un'Thuwa", frFR = "Un'Thuwa", esES = "Un'Thuwa", esMX = "Un'Thuwa", ptBR = "Un'Thuwa", ruRU = "Ун'Тува" },
	[2128] = { deDE = "Cain Firesong", frFR = "Cain Firesong", esES = "Cain Pirosón", esMX = "Cain Pirosón", ptBR = "Caio Cantígnea", ruRU = "Кейн Песнь Пламени" },
	[4568] = { deDE = "Anastasia Hartwell", frFR = "Anastasia Hartwell", esES = "Anastasia Pozovenado", esMX = "Anastasia Hartwell", ptBR = "Anastácia Cordato", ruRU = "Анастасия Хартвелл" },
	[4576] = { deDE = "Josef Gregorian", frFR = "Josef Gregorian", esES = "Josef Gregorian", esMX = "Josef Gregorian", ptBR = "Josefo Gregório", ruRU = "Джозеф Грегориан" },
	[5885] = { deDE = "Deino", frFR = "Deino", esES = "Deino", esMX = "Deino", ptBR = "Denya", ruRU = "Дейно" },
	[3484] = { deDE = "Kil'hala", frFR = "Kil'hala", esES = "Kil'hala", esMX = "Kil'hala", ptBR = "Kil'hala", ruRU = "Кил'хала" },
	[4567] = { deDE = "Pierce Shackleton", frFR = "Pierce Shackleton", esES = "Pierce Esqueletonio", esMX = "Pierce Shackleton", ptBR = "Frederico Grilhões", ruRU = "Пирс Шеклтон" },
	[211022] = { deDE = "Owen Thadd", frFR = "Owen Thadd", esES = "Owen Thadd", esMX = "Owen Thadd", ptBR = "Adélio Tadeu", ruRU = "Оуэн Тадд" },
	[6546] = { deDE = "Tabetha", frFR = "Tabetha", esES = "Tabetha", esMX = "Tabetha", ptBR = "Tabetha", ruRU = "Табета" },
	[6548] = { deDE = "Magus Tirth", frFR = "Magus Tirth", esES = "Magus Tirth", esMX = "Magus Tirth", ptBR = "Tirth, o Mago", ruRU = "Волхв Тирт" },
	[8395] = { deDE = "Sanath Lim-yo", frFR = "Sanath Lim-yo", esES = "Sanath Lim-yo", ptBR = "Sanath Lim-yo", ruRU = "Санат Лим-Йо" },
	[14368] = { deDE = "Hüter des Wissens Lydros", frFR = "Gardien du savoir Lydros", esES = "Tradicionalista Lydros", esMX = "Tradicionalista Lydros", ptBR = "Erudito Lydros", ruRU = "Сказитель Лидрос" },
	[10922] = { deDE = "Greta Mosshoof", frFR = "Greta Mosshoof", esES = "Greta Pezuñamusgo", esMX = "Greta Pezuñamusgo", ptBR = "Greta Musgo no Casco", ruRU = "Грета Замшелое Копыто" },
	-- Extras (7 Dec 2026): extras_data_hyjal/redbag_2026-12-07.md, GEMETEN in Wowhead Forever tooltips (esMX Sebelia
	-- not translated there: English). Sebastian Jurgens 228956 is English in every language.
	[243815] = { deDE = "Sebelia", frFR = "Sebelia", esES = "Sebelia", ptBR = "Sabélia", ruRU = "Себелия" },
	[11118] = { deDE = "Gastwirt Vizzie", frFR = "Aubergiste Vizzie", esES = "Tabernera Vizzie", esMX = "Tabernera Vizzie", ptBR = "Estalajadeira Vizzi", ruRU = "Хозяйка таверны Виззи" },
	[228216] = { ruRU = "Нами" },
	-- 14 Dec 2026 (idee 8, free bags + library): Wowhead Forever npc tooltips per locale (Tools\verhuizing\idee8_namen_2026-12-14.md)
	[238] = { deDE = "Verna Furlbrow", frFR = "Verna Froncebouille", esES = "Verna Cejade", esMX = "Verna Cejade", ptBR = "Vera Taturana", ruRU = "Верна Хмуробров" },
	[5767] = { ruRU = "Налпак" },
	[1187] = { deDE = "Daryl der Jüngling", frFR = "Daryl le Jeune", esES = "Daryl el Jovenzuelo", esMX = "Daryl el Jovenzuelo", ptBR = "Dário, o Novato", ruRU = "Дэрил Юный" },
	[1156] = { esES = "Vyrin Vientoveloz", esMX = "Vyrin Vientoveloz", ptBR = "Vyrin Velozvento", ruRU = "Вайрина Быстрый Ветер" },
	[264] = { deDE = "Kommandantin Althea Ebonlocke", frFR = "Commandant Althea Ebonlocke", esES = "Comandante Althea Cerranegro", esMX = "Comandante Althea Cerranegro", ptBR = "Comandante Aldora Ebanez", ruRU = "Командир Алтея Чернодрев" },
	[2111] = { frFR = "Sidonie", esES = "Shida", esMX = "Shida", ptBR = "Cida", ruRU = "Сида" },
	[264072] = { deDE = "Yorn Grimmtotem", frFR = "Yorn Totem-sinistre", esES = "Yorn Tótem Siniestro", esMX = "Yorn Tótem Siniestro", ptBR = "Yorn Temível Totem", ruRU = "Йорн Зловещий Тотем" },
	-- First mount (7 Dec 2026): extras_data_mount_2026-12-07.md point 7, WH Forever tooltips per locale.
	[4732] = { esES = "Randal Predatio", esMX = "Randal Predatio", ptBR = "Randal Caçador", ruRU = "Рандал Охотник" },
	[384] = { esMX = "Katie Cazadora", ptBR = "Carina Caçador", ruRU = "Кати Охотница" },
	[4772] = { esES = "Ulthaan Ferrocorno", esMX = "Ulthaan Ferrocorno", ptBR = "Ultham Chifrerro", ruRU = "Ультам Громовой Рог" },
	[1261] = { esES = "Veron Calmámbar", esMX = "Veron Semperámbar", ptBR = "Veron Ambarmanso", ruRU = "Верон Янтарлен" },
	[7954] = { esES = "Binjy Plumasilba", esMX = "Binjy Plumasilba", ptBR = "Binjy Penapita", ruRU = "Бинджи Перосвист" },
	[7955] = { esES = "Milli Plumasilba", esMX = "Milli Plumasilba", ptBR = "Milli Penapita", ruRU = "Милли Перосвист" },
	[4753] = { ruRU = "Джартсам" },
	[4730] = { ruRU = "Леланай" },
	[4752] = { ruRU = "Кильдар" },
	[3362] = { esES = "Ogunaro Correlobo", esMX = "Ogunaro Correlobo", ptBR = "Ogunaro Correlobos", ruRU = "Огунаро Волкопас" },
	[7953] = { ruRU = "Ксар'Ти" },
	[7952] = { ruRU = "Зьольнир" },
	[4773] = { ptBR = "Vilma Warnam", ruRU = "Вельма Варнам" },
	[4731] = { esES = "Zacarías Posta", ptBR = "Zacarias Pústulo", ruRU = "Захария Пост" },
	[3690] = { esES = "Kar Tormensón", esMX = "Kar Tormensón", ptBR = "Kar Tormenta Cantante", ruRU = "Кар Певец Бури" },
	[3685] = { esES = "Harb Faucegarra", esMX = "Harb Garrapezuña", ptBR = "Harb Casco Afiado", ruRU = "Харб Острое Копыто" },
	[265756] = { frFR = "Genn Beautemps", esES = "Genn Buentiempo", esMX = "Genn Buentiempo", ptBR = "Genn Bontempo", ruRU = "Генн Чистое Небо" },
	[259023] = { deDE = "Veyric Thunderhame", frFR = "Veyric Hametonne", esES = "Veyric Tronador", esMX = "Veyric Horcatrueno", ptBR = "Veyric Tonitrular", ruRU = "Вейрик Громоцеп" },
}

-- Objects that give or take a quest (shaman braziers and a shrine, 17 Nov 2026): name per client language, GEMETEN in
-- Wowhead Forever object tooltips per locale (mh-research). A place with `obj` instead of `id` uses this table.
local OBJ_NAMES = {
	-- 14 Dec 2026 (idee 8): Buzzbox 323 / 525, Wowhead Forever object tooltips per locale
	[17184] = { deDE = "Dröhnkiste 323", frFR = "Bigobox 323", esES = "Caja mecánica 323", esMX = "Caja mecánica 323", ptBR = "Caixazorra 323", ruRU = "Жужжалка 323" },
	[17185] = { deDE = "Dröhnkiste 525", frFR = "Bigobox 525", esES = "Caja mecánica 525", esMX = "Caja mecánica 525", ptBR = "Caixazorra 525", ruRU = "Жужжалка 525" },
	[61934] = { deDE = "Kohlenpfanne der schlafenden Flamme", frFR = "Brasero de la Flamme Dormante", esES = "Blandón de la Llama Latente", esMX = "Blandón de la Llama Latente", ptBR = "Braseiro da Chama Latente", ruRU = "Жаровня Дремлющего Пламени" },
	[113791] = { deDE = "Kohlenpfanne von Everfount", frFR = "Brasero d'Everfount", esES = "Blandón de Siemprefuente", ptBR = "Braseiro da Fonteterna", ruRU = "Жаровня Вечного источника" },
	[619896] = { deDE = "Vergessener Schrein", frFR = "Sanctuaire oublié", esES = "Santuario olvidado", esMX = "Santuario olvidado", ptBR = "Santuário Esquecido", ruRU = "Забытое святилище" },
	-- Cozy Sleeping Bag chain (6 Dec 2026): docs/forever/SLAAPZAK_OBJNAMEN_2026-12-06.md, 63 of 63 GEMETEN in Wowhead
	-- Forever tooltips. The two Nailed Planks have different names in deDE/frFR: per id, not per name. deDE 424007
	-- "Geschnitzte Figure" is copied as the source has it.
	[415106] = { deDE = "Ausgebrannte Überreste", frFR = "Restes brûlés", esES = "Restos carbonizados", esMX = "Restos quemados", ptBR = "Restos Queimados", ruRU = "Прогоревшие останки" },
	[415107] = { deDE = "Ausgebrannte Überreste", frFR = "Restes brûlés", esES = "Restos carbonizados", esMX = "Restos quemados", ptBR = "Restos Queimados", ruRU = "Прогоревшие останки" },
	[424010] = { deDE = "Planke mit Nagel", frFR = "Planche clouée", esES = "Tablón claveteado", esMX = "Tabla clavada", ptBR = "Tábua com Pregos", ruRU = "Доска с гвоздями" },
	[417072] = { deDE = "Festgenagelte Planke", frFR = "Planche à clous", esES = "Tablón claveteado", esMX = "Tabla clavada", ptBR = "Tábua com Pregos", ruRU = "Доска с гвоздями" },
	[424005] = { deDE = "Taschenmüll", frFR = "Litière de poche", esES = "Basura de bolsillo", esMX = "Basura de bolsillo", ptBR = "Lixo de Bolso", ruRU = "Карманный мусор" },
	[424012] = { deDE = "Erdhaufen", frFR = "Monticule de terre", esES = "Túmulo de barro", esMX = "Túmulo de barro", ptBR = "Monturo de Terra", ruRU = "Куча грязи" },
	[424007] = { deDE = "Geschnitzte Figure", frFR = "Figurine sculptée", esES = "Figurilla tallada", esMX = "Figurilla tallada", ptBR = "Estatueta Entalhada", ruRU = "Вырезанная статуэтка" },
	[406918] = { deDE = "Kuriertasche", frFR = "Sac de messager", esES = "Bolsa de mensajero", esMX = "Bolso de mensajero", ptBR = "Bolsa de Mensageiro", ruRU = "Сумка посланника" },
	-- Explorer's Knapsack chain (7 Dec 2026): Tools\verhuizing\extras_data_knapsack_2026-12-07.md, GEMETEN in Wowhead
	-- Forever tooltips per locale.
	-- Red Bag chain (7 Dec 2026): extras_data_redbag_2026-12-07.md, GEMETEN in Wowhead Forever tooltips; es has no
	-- translation for the mech and the hatch (English there).
	[456682] = { deDE = "Halbvergrabener Mech", frFR = "Méca à moitié enterré", ptBR = "Meca Semienterrado", ruRU = "Полузакопанный механизм" },
	[456685] = { deDE = "Zugangsluke", frFR = "Trappe d'accès", ptBR = "Escotilha de Acesso", ruRU = "Люк" },
	[457056] = { deDE = "Rote Tasche", frFR = "Sac rouge", esES = "Bolsa roja", esMX = "Bolsa roja", ptBR = "Bolsa Vermelha", ruRU = "Красная сумка" },
	[2553] = { deDE = "Eine glitschige Rolle", frFR = "Un parchemin trempé", esES = "Un viejo pergamino", esMX = "Un viejo pergamino", ptBR = "Pergaminho Encharcado", ruRU = "Промокший свиток" },
	[2554] = { deDE = "Cortellos Rätsel", frFR = "Devinette de Cortello", esES = "El enigma de Cortello", esMX = "El enigma de Cortello", ptBR = "Charada do Cortello", ruRU = "Загадка Кортелло" },
	[2555] = { deDE = "Modrige Rolle", frFR = "Parchemin moisi", esES = "Pergamino enmohecido", esMX = "Pergamino mohoso", ptBR = "Pergaminho Mofado", ruRU = "Заплесневелый свиток" },
	[2556] = { deDE = "Cortellos Schatz", frFR = "Trésor de Cortello", esES = "El tesoro de Cortello", esMX = "El tesoro de Cortello", ptBR = "Tesouro de Cortello", ruRU = "Сокровище Кортелло" },
	[424006] = { deDE = "Hastig eingerollter Beutel", frFR = "Besace roulée à la hâte", esES = "Cartera enrollada a toda prisa", esMX = "Cartera enrollada a las apuradas", ptBR = "Algibeira Enrolada às Pressas", ruRU = "Наскоро завернутая сумка" },
}

local function NpcName(p)
	if not (p and p.npc) then
		return "?"
	end
	local loc = GetLocale and GetLocale()
	local row = (p.id and NPC_NAMES[p.id]) or (p.obj and OBJ_NAMES[p.obj])
	return (row and loc and row[loc]) or p.npc
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and n then
			return n
		end
	end
	return "#" .. tostring(id)
end

--- Every spell a chain's quest teaches, not only the one in c.spell (1 Jan 2027, Sparring: a Warrior of 10 also misses
--- Taunt and Sunder Armor). GEMETEN in Forever's SpellEffect (build 71619, Effect 36 = learn spell), all teach spells of
--- all chain spells: 8121 Path of Defense, 8616 Path of the Berserker, 1579 Tame Beast, 5300 Beast Training, 5488/19179
--- Bear Form, 1309050 Cat Form; the other chains teach one spell. No trainer has them (ns.FOREVER_QUEST_FIRST).
--- Left out: riding (33388/33391 with the horses, a trainer teaches it too), and what the Skyborne warrior and cat quests
--- teach besides the stance and the form (not measured). Human hunter: the same six, AFGELEID.
do
	local ALSO = {
		[71] = { 7386, 355 }, [2458] = { 20252 }, -- Sunder Armor, Taunt; Intercept
		[1515] = { 883, 2641 }, [5149] = { 6991, 982 }, -- Call Pet, Dismiss Pet; Feed Pet, Revive Pet
		[5487] = { 6795, 6807 }, [768] = { 5215, 1082, 1079 }, -- Growl, Maul; Prowl, Claw, Rip
	}
	local NOT_SKYBORNE = { [71] = true, [768] = true }

	--- @param missing only the ones you do not know
	function ns.ForeverCQSpellList(c, missing)
		local out = {}
		local function add(id)
			if not (missing and Known(id)) then
				out[#out + 1] = id
			end
		end
		if c.spell then
			add(c.spell)
			if not (c.races == SKYBORNE and NOT_SKYBORNE[c.spell]) then
				for _, id in ipairs(ALSO[c.spell] or {}) do
					add(id)
				end
			end
		end
		return out
	end

	--- Their names, "A, B, C"; nil when there is none.
	function ns.ForeverCQSpellNames(c, missing)
		local out = ns.ForeverCQSpellList(c, missing)
		for i, id in ipairs(out) do
			out[i] = SpellName(id)
		end
		return #out > 0 and table.concat(out, ", ") or nil
	end
end

--- The race token, with the two Skyborne races folded into "Skyborne": ChrRaces 95 High Order (Alliance) and 96
--- Windshaper (Horde) both have ClientFileString "Skyborne" (GEMETEN DB2 70938); that UnitRace returns it = AFGELEID,
--- so the race id counts too.
local function RaceToken()
	if not UnitRace then
		return nil
	end
	local _, race, id = UnitRace("player")
	if id == 95 or id == 96 then
		return "Skyborne"
	end
	return race
end

--- The chains for this character (class + faction + race where a chain names races).
local function MyChains()
	local token = select(2, UnitClass("player"))
	local faction = UnitFactionGroup and UnitFactionGroup("player")
	local race = RaceToken()
	-- 17 Nov 2026 (Fable check, Sparring 17-11): every race route is open to the whole faction (race masks), so a player
	-- may take another race's route (a Night Elf warrior in Goldshire). Per key: if your own route shows no quest done or
	-- in your log but another race's route of your faction does, follow that one (the first such) instead of sending you
	-- to your own giver, who offers nothing any more.
	local function Active(c)
		for _, e in ipairs(c.quests) do
			if AnyDone(e) or LogQuest(e) then
				return true
			end
		end
		return false
	end
	local own, foreign, ownActive = {}, {}, {}
	-- 6 Dec 2026: the class chains, then the ones for every class (CHAINS.ALL, the Cozy Sleeping Bag)
	local src = {}
	for _, list in ipairs({ CHAINS[token] or {}, CHAINS.ALL or {} }) do
		for _, c in ipairs(list) do
			src[#src + 1] = c
		end
	end
	for _, c in ipairs(src) do
		if c.faction == faction then
			if not c.races or (race and c.races[race]) then
				own[#own + 1] = c
				if c.races and Active(c) then
					ownActive[c.key] = true
				end
			elseif not foreign[c.key] and Active(c) then
				foreign[c.key] = c
			end
		end
	end
	local out, pos, swapped = {}, {}, {}
	for _, c in ipairs(own) do
		local f = c.races and not ownActive[c.key] and foreign[c.key]
		if f then
			if not swapped[c.key] then
				swapped[c.key] = true
				out[#out + 1] = f
				pos[f] = #out
			end
		else
			out[#out + 1] = c
			pos[c] = #out
		end
	end
	-- Lowest level first, so "Do this now" names the oldest open chain (the table order is not the level order). Same
	-- level: the table order (17 Nov 2026: warrior Berserker before Whirlwind; table.sort alone is not stable).
	table.sort(out, function(a, b)
		if a.level ~= b.level then
			return a.level < b.level
		end
		return pos[a] < pos[b]
	end)
	return out
end

--- Can this chain start now? Level reached, and its `needs` quest done (a chain that only opens after another one,
--- e.g. the warrior Whirlwind weapon after The Affray 1719).
--- A quest of this chain is done or in your log.
local function Started(c)
	for _, e in ipairs(c.quests) do
		if AnyDone(e) or LogQuest(e) then
			return true
		end
	end
	return false
end

local function Ready(c, level)
	if level < c.level or (c.needs and not Done(c.needs)) then
		return false
	end
	-- e.gate on the first quest (22 Nov 2026): its giver offers it only after that quest. A chain you are already in
	-- (or came into by the other way) is not held back.
	local gate = c.quests[1] and c.quests[1].gate
	if gate and not Done(gate) then
		return Started(c)
	end
	return true
end

--- Is this chain on the class quest lists? A note only while you can take it, carry it or once it is done (an intro
--- never as done: its spell chain lists that quest). Everything else always.
local function Listed(c, level)
	-- 6 Dec 2026: a chain for every class (Cozy Sleeping Bag) is not a class quest: not on those lists
	if c.general then
		return false
	end
	if not c.note then
		return true
	end
	local e = c.quests[1]
	if c.intro and (level > c.last or AnyDone(e)) then
		return false
	end
	if AnyDone(e) or LogQuest(e) then
		return true
	end
	return Ready(c, level) and level <= c.last
end

--- Where you are in a chain: step = { kind = "get"/"do"/"turn", place (may be nil), textKey, q }, or nil + why.
--- Every quest in e.needs is done (strict chains only).
local function NeedsMet(e)
	for _, n in ipairs(e.needs or {}) do
		if not Done(n) then
			return false
		end
	end
	return true
end

--- The quest a chain is at. Normal chains: the LAST quest that is done or in the log decides (so a skipped pickup
--- does not send you back). c.strict (17 Nov 2026, warlock Dreadsteed, found by the Fable check of Sparring 17-11):
--- quests run side by side (three from Mor'zul at once) and some wait for several others. There the first quest of the
--- table that is in your log comes first; otherwise the first one not done whose `needs` are all done.
local function Current(c)
	if c.strict then
		for _, e in ipairs(c.quests) do
			if not AnyDone(e) and LogQuest(e) then
				return e
			end
		end
		for _, e in ipairs(c.quests) do
			if not AnyDone(e) and NeedsMet(e) then
				return e
			end
		end
		return nil
	end
	local last = 0
	for i, e in ipairs(c.quests) do
		if AnyDone(e) or LogQuest(e) then
			last = i
		end
	end
	local i = math.max(1, last)
	while c.quests[i] and AnyDone(c.quests[i]) do
		i = i + 1
	end
	return c.quests[i]
end

--------------------------------------------------------------------------------
-- What you must HAVE before the trip (18 Nov 2026). Rob, via sparring, letterlijk: "Ik ben de halve wereld over gereisd
-- om bij dit quest te doen, deze class quest. Maar dan kom ik aan, dan had ik een boek moeten hebben. … misschien was er
-- een waarschuwing geweest" → "ja". Research: docs/forever/CLASSQUEST_VOORWAARDEN_2026-11-18.md (mh-research).
--------------------------------------------------------------------------------
-- Mage library books. The librarian offers Research Access 97286 after you handed in ANY ONE book (azeroth.wiki,
-- foreverquestlog, warcraft.wiki: "first book"; that one is enough in today's build = AFGELEID). Each book has its own
-- hand-in quest that needs the book in your bags (Wowhead Forever tooltips, GEMETEN). Books are world objects you click.
-- Book items + quests GEMETEN: DB2 ItemSparse 1.60.1.70959 (40 items, unique) + Wowhead Forever quest tooltips.
local BOOK_ITEMS = {
	203754, 203755, 207972, 208185, 208800, 208860, 209843, 209844, 209845, 209846, 209847, 209848, 209849, 209850,
	209851, 210177, 213165, 215683, 215815, 215816, 215817, 215820, 215822, 215824, 220345, 220346, 220347, 220348,
	220349, 220350, 220352, 220353, 228132, 228133, 228134, 228135, 228136, 228138, 228140, 228141,
}
local BOOK_QUESTS = {
	78124, 78127, 78142, 78143, 78145, 78146, 78147, 78148, 78149, 79091, 79092, 79093, 79094, 79095, 79096, 79097,
	79535, 79947, 79948, 79949, 79950, 79951, 79952, 79953, 81947, 81949, 81951, 81952, 81953, 81954, 81955, 81956,
	84395, 84396, 84397, 84398, 84399, 84400, 84401, 84402,
}
-- The books a level-6 mage can fetch safely near the starting cities, per side; the arrow goes to the nearest one on
-- your continent, else the first of your side. Spawns GEMETEN (Wowhead Forever object tooltips) unless guide = true
-- (Wowhead Forever guide "Collecting Library Books", 13 Nov 2026: object id not found). Left out on purpose: books
-- behind elites, in caves or dungeons (Mo'grosh, Sludge Fen, Wailing Caverns, Raven Hill crypt, Grimtotem Post).
local START_BOOKS = {
	Alliance = {
		{ item = 203755, name = "Archmage Theocritus' Research Journal", m = 1429, x = 65.4, y = 70.1 }, -- Tower of Azora, object 386759
		{ item = 203754, name = "Archmage Antonidas: The Unabridged Autobiography", m = 1455, x = 75.7, y = 10.5 }, -- Hall of Explorers, 386691
		{ item = 208860, name = "Rumi of Gnomeregan: The Collected Works", m = 1432, x = 35.6, y = 48.9 }, -- Thelsamar inn, 408014
		{ item = 208860, name = "Rumi of Gnomeregan: The Collected Works", m = 1436, x = 52.7, y = 53.8, guide = true }, -- Sentinel Hill
		-- Bewitchments and Glamours (Moonbrook) left out: a level 25 book (second check, 18 Nov 2026).
	},
	Horde = {
		{ item = 208185, name = "The Apothecary's Metaphysical Primer", m = 1420, x = 59.4, y = 52.3 }, -- Brill, 405879
		-- A painted tablet on the wall, not a book on a table (second check): the text says "click it where it lies".
		{ item = 207972, name = "The Lessons of Ta'zo", m = 1454, x = 38.7, y = 78.4, guide = true }, -- Valley of Spirits
		{ item = 208800, name = "Baxtan: On Destructive Magics", m = 1413, x = 62.7, y = 36.3 }, -- Ratchet, 407566
		{ item = 210177, name = "Ataeric: On Arcane Curiosities", m = 1421, x = 43.4, y = 41.2 }, -- Sepulcher inn, 410299
		-- The Dalaran Digest (Ambermill) left out: a level 25 book (second check, 18 Nov 2026).
	},
}

-- 14 Dec 2026 (idee 8, Forever Coop's idea; facts ronde A + B, Tools\verhuizing\idee8_library_tassen_{A,B}_2026-12-14.md):
-- every class can hand books in (78124: Side Both, no class line, GEMETEN; the other 39 AFGELEID). Rewards = quests
-- 78150 (10 books, req 1), 79536 (20, req 20), 82208 (25, req 35; "25" from comments only), 84394 (35, req 50; Jennea
-- Cannon 5497 / Oran Snakewrithe 7825, the mage trainers next to the librarians; who gives it to the Horde NOT GEMETEN).
-- The game counts handed-in books (AFGELEID from comments), so we count completed BOOK_QUESTS. 81951 does not exist on
-- Wowhead Forever (B): that is why the row shows a count and the next reward, never "x of 40".
function ns.ForeverLibraryRow()
	if not (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) then
		return nil
	end
	local n = 0
	for _, q in ipairs(BOOK_QUESTS) do
		if C_QuestLog.IsQuestFlaggedCompleted(q) then
			n = n + 1
		end
	end
	local tiers = { { q = 78150, books = 10, level = 1 }, { q = 79536, books = 20, level = 20 },
		{ q = 82208, books = 25, level = 35 }, { q = 84394, books = 35, level = 50 } }
	local nextTier
	for _, t in ipairs(tiers) do
		if not C_QuestLog.IsQuestFlaggedCompleted(t.q) then
			nextTier = t
			break
		end
	end
	local garion = { npc = "Garion Wendell", id = 211033 }
	local owen = { npc = "Owen Thadd", id = 211022 }
	local e = { key = "library", title = ns:L("FCQ_LIB_TITLE"), done = nextTier == nil,
		body = ns:L("FCQ_LIB_BODY_FMT"):format(NpcName(garion), ZoneName(1453), NpcName(owen), ZoneName(1458)) }
	if nextTier then
		e.state = ns:L("FCQ_LIB_ST_FMT"):format(n, nextTier.books, nextTier.level)
	else
		e.state = ns:L("FCQ_LIB_ST_ALL_FMT"):format(n)
	end
	return e
end

local function ItemName(id, fallback)
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return fallback or ("#" .. tostring(id))
end

--- World position of a map point (continent, x, y in yards), or nil.
local function WorldPos(m, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local ok, cont, v = pcall(C_Map.GetWorldPosFromMapPos, m, CreateVector2D(x / 100, y / 100))
	if ok and cont and v and v.GetXY then
		local wx, wy = v:GetXY()
		return cont, wx, wy
	end
	return nil
end

local function PlayerWorldPos()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then
		return nil
	end
	local okM, m = pcall(C_Map.GetBestMapForUnit, "player")
	if not (okM and m) then
		return nil
	end
	local okP, pos = pcall(C_Map.GetPlayerMapPosition, m, "player")
	if not (okP and pos and pos.GetXY) then
		return nil
	end
	local px, py = pos:GetXY()
	return WorldPos(m, px * 100, py * 100)
end

local function NearestBook()
	local faction = UnitFactionGroup and UnitFactionGroup("player")
	local list = START_BOOKS[faction]
	if not list then
		return nil
	end
	local pc, px, py = PlayerWorldPos()
	-- A spot from a guide counts as 1.5 times as far as a measured one: still the Ta'zo tablet for an orc in Orgrimmar,
	-- but a measured book when the two are about as near (AFGELEID weighting).
	local best, bestD
	for _, b in ipairs(list) do
		local bc, bx, by = WorldPos(b.m, b.x, b.y)
		if pc and bc and bc == pc then
			local d = math.sqrt((bx - px) ^ 2 + (by - py) ^ 2) * (b.guide and 1.5 or 1)
			if not bestD or d < bestD then
				best, bestD = b, d
			end
		end
	end
	return best or list[1]
end

--- Research Access: where to go first. Any book handed in → the librarian offers it; a book in your bags → hand it
--- in; else → the nearest book, never the librarian with empty hands.
local function BookStep(e)
	for _, q in ipairs(BOOK_QUESTS) do
		if Done(q) then
			return { kind = "get", place = e.from, q = e.q }
		end
	end
	local who = NpcName(e.from)
	for _, id in ipairs(BOOK_ITEMS) do
		if HaveItem(id) then
			return { kind = "do", place = e.from, q = e.q,
				text = ns:L("FCQ_MA_BOOK_HANDIN_FMT"):format(ItemName(id), who) }
		end
	end
	local b = NearestBook()
	if not b then
		return { kind = "do", place = nil, q = e.q, text = ns:L("FCQ_MA_BOOK_UNKNOWN") }
	end
	return { kind = "do", place = { m = b.m, x = b.x, y = b.y }, q = e.q,
		text = ns:L("FCQ_MA_BOOK_GET_FMT"):format(ItemName(b.item, b.name), who)
			.. (b.guide and ns:L("FCQ_MA_BOOK_GUIDE") or "") }
end

local function MoneyText(c)
	local S = ns.ForeverStyle
	if S and S.Money then
		return S.Money(c)
	end
	return tostring(math.floor(c / 10000)) .. "g"
end

local function MapNow()
	if C_Map and C_Map.GetBestMapForUnit then
		local ok, m = pcall(C_Map.GetBestMapForUnit, "player")
		if ok then
			return m
		end
	end
	return nil
end

--- e.pre: what you need before the destination makes sense. Each entry, checked while the quest is in your log:
---   { gold = copper, unlessItem = id, at = place } — not enough money (and not yet bought the item it pays for);
---   { items = { ids }, place, textKey, unlessMap = mapID } — none of the items in your bags (unless you are on that map:
---     the potions get used up in Jaedenar, so in Felwood an empty bag is no reason to go back). count = the FIRST item
---     needs that many, one of the others is enough (as in ObjFinished);
---   { allItems = { ids }, place, textKey } — every one of the items is needed;
---   { spell = id or { ids }, place, textKey } — a spell rank the quest asks for (any of the ids known is enough).
--- unlessDone = { quest ids } (gold and items): nothing is missing once one of these quests is done.
--- open = true: only while the objectives are still open (a trinket you need to collect, not to hand in).
--- onlyMap = mapID: only checked while you are on that map (where you can buy it). turn = true: only checked once the
--- objectives are done (the gold you pay at the hand-in), else before them.
--- @return a "do" step, or nil when nothing is missing
local function PreStep(e, q, atTurn)
	local here
	for _, p in ipairs(e.pre or {}) do
		-- The items or the gold went with one of these quests (Orahil's shard quests, second check 18 Nov 2026; the horse feed).
		local paid = false
		for _, dq in ipairs(p.unlessDone or {}) do
			paid = paid or Done(dq)
		end
		if p.onlyMap then
			here = here or MapNow() or -1
		end
		if (p.turn == true) ~= (atTurn == true) or (p.onlyMap and here ~= p.onlyMap) or (p.open and ObjDone(q)) then
			-- not this phase / not on the map where it can be fixed
		elseif p.allItems then
			for _, id in ipairs(p.allItems) do
				if not HaveItem(id) then
					return { kind = "do", place = p.place, q = q, textKey = p.textKey }
				end
			end
		elseif p.gold then
			local have = GetMoney and GetMoney() or 0
			if have < p.gold and not paid and not (p.unlessItem and HaveItem(p.unlessItem)) then
				-- Ur'dan has no npc name in our data: then the zone ("Felwood").
				local where = (p.at and p.at.npc and NpcName(p.at)) or (p.at and ZoneName(p.at.m)) or "?"
				return { kind = "do", place = nil, q = q, text = ns:L("FCQ_PRE_GOLD_FMT"):format(MoneyText(p.gold),
					where, MoneyText(have)) }
			end
		elseif p.items then
			local any = paid
			for i, id in ipairs(p.items) do
				if ItemCount(id) >= (i == 1 and p.count or 1) then
					any = true
				end
			end
			if not any and not (p.unlessMap and MapNow() == p.unlessMap) then
				return { kind = "do", place = p.place, q = q, textKey = p.textKey }
			end
		elseif p.spell then
			local known = false
			for _, id in ipairs(type(p.spell) == "table" and p.spell or { p.spell }) do
				if Known(id) then
					known = true
				end
			end
			if not known then
				return { kind = "do", place = p.place, q = q, textKey = p.textKey }
			end
		end
	end
	return nil
end

-- The item behind a "collect" objective that has no `items` of its own, for the tooltip on the card (26 Nov 2026, Rob:
-- "Kunnen we daar ook een tooltip van maken, zodat ik kan zien of een van mijn andere karakters hem heeft."):
-- textKey -> { itemID, how many }. Earthroot 2449 (GEMETEN: Wowhead Forever tooltip + DB2 Item 7/9 = herb), 5 (the
-- objective text, FCQ_OBJ_EARTHROOT).
local TIP_ITEMS = {
	FCQ_OBJ_EARTHROOT = { 2449, 5 },
}

-- An item with a fixed number of uses that the quest does not refill (26 Nov 2026: Rob lost his Curative Animal Salve at
-- 9/10 on "Curing the Sick"). GEMETEN: item 15826 for both sides (Zygor H :24729, A :22489); 10 uses; the Blizzard EU
-- forum (10 Nov 2026, via mh-research): a use in combat spends a dose but does not count, and no NPC refills it — the
-- only fix is to abandon the quest and take it again. Doses left: C_Item.GetItemCount(item, false, true) (includeUses,
-- GEMETEN in Forever's ItemDocumentation.lua 71139).
local SALVE = {
	FCQ_OBJ_GAZELLE = { item = 15826, uses = 10 },
	FCQ_OBJ_DEER = { item = 15826, uses = 10 },
}

--- The salve line for a step, or nil: the warning, and "doses left: N, still needed: M" (red when N < M).
local function SalveLine(s)
	local sv = s and s.textKey and SALVE[s.textKey]
	if not sv then
		return nil
	end
	local giver = s.giver and NpcName(s.giver) or "?"
	local left
	if C_Item and C_Item.GetItemCount then
		local ok, n = pcall(C_Item.GetItemCount, sv.item, false, true)
		left = ok and type(n) == "number" and n or nil
	end
	local still
	if s.q and s.idx and C_QuestLog and C_QuestLog.GetQuestObjectives then
		local ok, list = pcall(C_QuestLog.GetQuestObjectives, s.q)
		local row = ok and type(list) == "table" and list[s.idx]
		if row and type(row.numRequired) == "number" and type(row.numFulfilled) == "number" then
			still = math.max(0, row.numRequired - row.numFulfilled)
		end
	end
	local short = left and still and left < still
	-- Short: the orange line only says the combat rule, the red line holds the fix (Rob's screenshot showed the
	-- "abandon and take it again" sentence twice, 26 Nov 2026).
	local out = short and ns:L("FCQ_SALVE_COMBAT") or ns:L("FCQ_SALVE_TIP_FMT"):format(sv.uses, giver)
	if left and still then
		out = out .. "\n" .. (short and "|cffff5050" or "|cff7fff7f") .. ns:L("FCQ_SALVE_LEFT_FMT"):format(left, still)
			.. (short and (" " .. ns:L("FCQ_SALVE_SHORT_FMT"):format(giver)) or "") .. "|r"
	end
	return out
end

--------------------------------------------------------------------------------
-- 8 Dec 2026 — "Get a new one" (Rob via Sparring 08-12, after dying at Call of Water: "ik heb ook een stap nodig
-- waarmee ik weer terug kan. Dus die optie moet erin zitten. Ik zal echt niet de enige zijn die doodgaat."). A step with
-- e.lost gets a button on the card; pressed, the step becomes "get the quest from the giver" (the arrow follows, as for
-- any step). Once the detour quest is in your log: hand it in; then the normal step is back by itself. A detour quest
-- you took without the button is handled the same way. The button stays away while the step's item (lost.item,
-- GEMETEN in ItemSparse 71309) is still in your bags. lost.help (Tiev, 1103) wants lost.help.item first: get that
-- from lost.help.from. Kept per character in ns.db.fcqLost[guid][step quest]; /mh classquest prints the decision.
--------------------------------------------------------------------------------
local lostWhy = "no step with a 'get a new one' quest right now"

local function LostStore()
	if type(ns.db) ~= "table" then
		return {}
	end
	ns.db.fcqLost = ns.db.fcqLost or {}
	local me = (UnitGUID and UnitGUID("player")) or "?"
	if issecretvalue and issecretvalue(me) then
		me = "?"
	end
	ns.db.fcqLost[me] = ns.db.fcqLost[me] or {}
	return ns.db.fcqLost[me]
end

local function InLog(q)
	if not (q and C_QuestLog and C_QuestLog.GetLogIndexForQuestID) then
		return false
	end
	local ok, i = pcall(C_QuestLog.GetLogIndexForQuestID, q)
	return ok and i ~= nil
end

--- The detour for step e (its quest in your log), or nil. Sets lostWhy.
local function LostStep(e)
	local l = e.lost
	local key = e.q
	local help = l.help
	local needHelp = help and help.item and not HaveItem(help.item)
	if InLog(l.q) then
		LostStore()[key] = nil -- the detour quest is taken: from here the quest log leads
		if needHelp then
			if InLog(help.q) then
				lostWhy = ("quest %d in your log, item %d missing: hand in %d first"):format(l.q, help.item, help.q)
				return { kind = "turn", place = help.from, q = help.q, qname = help.name, detour = key }
			end
			lostWhy = ("quest %d in your log, item %d missing: get it with quest %d"):format(l.q, help.item, help.q)
			return { kind = "get", place = help.from, q = help.q, qname = help.name, detour = key }
		end
		lostWhy = ("quest %d in your log: hand it in, then back to quest %d"):format(l.q, key)
		return { kind = "turn", place = l.to or l.from, q = l.q, qname = l.name, detour = key }
	end
	if help and InLog(help.q) then
		lostWhy = ("quest %d in your log (for %d): hand it in"):format(help.q, l.q)
		return { kind = "turn", place = help.from, q = help.q, qname = help.name, detour = key }
	end
	if not LostStore()[key] then
		lostWhy = ("quest %d: 'get a new one' not pressed; quest %d not in your log"):format(key, l.q)
		return nil
	end
	if needHelp then
		lostWhy = ("pressed for %d: first item %d via quest %d"):format(key, help.item, help.q)
		return { kind = "get", place = help.from, q = help.q, qname = help.name, detour = key }
	end
	lostWhy = ("pressed for %d: get quest %d"):format(key, l.q)
	return { kind = "get", place = l.from, q = l.q, qname = l.name, detour = key }
end

--- Card button for "get a new one": nil (no button), or { key, on }. Hidden while the step's item is in your bags.
local function LostButton(s)
	if s.detour then
		-- a detour quest in your log cannot be "cancelled"; before that, the button takes you back
		if InLog(s.q) then
			return nil
		end
		return { key = s.detour, on = true }
	end
	local l = s.lost
	if not l then
		return nil
	end
	if l.item and HaveItem(l.item) then
		lostWhy = ("quest %d: item %d still in your bags, so no 'get a new one' button"):format(s.lostKey or 0, l.item)
		return nil
	end
	return { key = s.lostKey, on = false }
end

function ns.ForeverCQLostToggle(key)
	if not key then
		return
	end
	local store = LostStore()
	store[key] = (not store[key]) or nil
	if ns.ForeverCQCardRefresh then
		ns.ForeverCQCardRefresh()
	end
	ns.ForeverClassQuestGo()
end

local function StepRaw(c)
	-- untilDone (1 Dec 2026, controleronde Druid A F1 + B T1): the spell comes when you ACCEPT the last quest (Skyborne
	-- Moonglade: learn spell 19027 -> 18960, guides), so the chain runs until that quest is handed in.
	if c.spell and not c.untilDone and Known(c.spell) then
		return nil, "spell known"
	end
	-- doneAfter (6 Dec 2026, Discord, Samtat: "How can I get rid of it? I completed that questline the day before
	-- yesterday."): a side chain that only fetches something for a quest of the main chain is done once THAT quest is
	-- handed in, whether or not its own quest ever was (e.g. Kor Gem 95042 -> Wolfsbane 95036 asks for the 4 gems).
	if c.doneAfter and Done(c.doneAfter) then
		return nil, ("not needed any more: quest %d of the main chain is done"):format(c.doneAfter)
	end
	-- doneItem (6 Dec 2026, Cozy Sleeping Bag): the reward is in your bags = done, also when the quest flags say nothing
	-- doneAny (7 Dec 2026, the first mount): quests of which a character can do only one (Polestar exclusive group,
	-- compared only); one of them done = this chain is done too, wherever it was done.
	for _, dq in ipairs(c.doneAny or {}) do
		if Done(dq) then
			return nil, ("done: quest %d is done (only one of this group per character)"):format(dq)
		end
	end
	if c.doneItem and HaveItem(c.doneItem) then
		return nil, ("done: item %d is in your bags"):format(c.doneItem)
	end
	local e = Current(c)
	if not e then
		return nil, "all quests done"
	end
	-- Strict chains run quests side by side (Fable check, 18 Nov 2026): the warlock takes 7626-7628 from Mor'zul and 7623
	-- from Gorzeeki together, and then 7626 is "current" — so 7623's "first buy Shadowy Potions here" never showed. A
	-- "buy it here" warning (a pre with onlyMap) of ANY quest of the chain in your log now comes first.
	if c.strict then
		for _, o in ipairs(c.quests) do
			local oq = (o ~= e) and not AnyDone(o) and LogQuest(o)
			if oq then
				for _, p in ipairs(o.pre or {}) do
					if p.onlyMap then
						local s = PreStep({ pre = { p } }, oq)
						if s then
							return s
						end
					end
				end
			end
		end
	end
	local q = LogQuest(e)
	if not q then
		-- e.book: Research Access, see BookStep (18 Nov 2026). A failure falls back to the wait text below.
		if e.book then
			local ok, s = pcall(BookStep, e)
			if ok and s then
				return s
			end
		end
		-- e.wait: a quest that is only offered later (rogue: after a letter from C), so "get the quest" would send the
		-- player to a place where nothing is yet. The text says to wait (17 Nov 2026).
		if e.wait then
			return { kind = "wait", place = e.from, textKey = e.wait, q = e.q }
		end
		-- e.item: the quest starts from that item in your bags (paladin tomes, 17 Nov 2026; ItemSparse StartQuestID).
		if e.item and HaveItem(e.item) then
			return { kind = "use", place = e.from, item = e.item, q = e.q }
		end
		return { kind = "get", place = e.from, q = e.q }
	end
	local pre = PreStep(e, q)
	if pre then
		return pre
	end
	-- 8 Dec 2026: the "get a new one" detour (LostStep), while the objective is still open (or on a lost.turn step)
	if e.lost and (e.lost.turn or (e.objs and not ObjDone(q))) then
		local d = LostStep(e)
		if d then
			return d
		end
	end
	if e.objs and not ObjDone(q) then
		for _, o in ipairs(e.objs) do
			if not ObjFinished(q, o) then
				local ti = TIP_ITEMS[o.textKey]
				-- e.lost (8 Dec 2026): where to get a new one-use item for this step; lost.obj limits it to one objective.
				local lost = e.lost and (not e.lost.obj or e.lost.obj == o.textKey) and e.lost or nil
				return { kind = "do", place = o.place, textKey = o.textKey, q = q, progress = ObjProgress(q, o),
					item = (o.items and o.items[1]) or (ti and ti[1]), need = o.count or (ti and ti[2]), idx = o.idx,
					giver = e.from, lost = lost, lostKey = lost and e.q }
			end
		end
	end
	local preTurn = PreStep(e, q, true)
	if preTurn then
		return preTurn
	end
	-- e.lost on a turn-in step only with lost.turn (8 Dec 2026: quest 100, talk to the spirit you can only see with the
	-- sapta). Without it a finished objective step (63, 1786 …) would still say "went wrong?" at the turn-in.
	local turnLost = (e.lost and e.lost.turn) and e.lost or nil
	return { kind = "turn", place = e.to, q = q, lost = turnLost, lostKey = turnLost and e.q }
end

--------------------------------------------------------------------------------
-- Where a trainer stands (Rob 22 Nov 2026 via sparring, verbatim: "Plekken b"; his choice of 7 Nov for the trainer arrow).
-- The places in this file hold no copy of HandyNotes: Class Trainers (All Rights Reserved). Rank, as in ForeverTrainer.lua:
--   Rob's measurement (measured in FOREVER_TRAINER_SPOTS) > where you talked to that trainer > /mh trainer here >
--   HandyNotes: Class Trainers, read while you play and stored nowhere > this file (p.z = Zygor, p.w = Wowhead).
-- A place keeps p.static, so a better place is not a new step for the card. /mh classquest says the source.
--------------------------------------------------------------------------------
local LivePlace
do
	local function Spot(npc, map)
		local known = false
		for _, list in pairs(ns.FOREVER_TRAINER_SPOTS or {}) do
			for _, s in ipairs(list) do
				if s.npc == npc then
					known = true
					if s.measured and s.map == map then
						return true, s.x, s.y
					end
				end
			end
		end
		return known
	end
	local function Yours(npc, map)
		local db = type(ns.db) == "table" and ns.db.foreverTrainerSpots
		if type(db) ~= "table" then
			return nil
		end
		for key, list in pairs(db) do
			if type(list) == "table" and not tostring(key):find("^PROF_") then
				for _, s in ipairs(list) do
					if s.npc == npc and s.map == map and s.x and s.y then
						return s.x, s.y
					end
				end
			end
		end
		return nil
	end
	local function Best(p)
		local known, x, y = Spot(p.id, p.m)
		if x then
			return x, y, "measured in game"
		end
		local hx, hy, why
		if ns.ForeverHandyNotesPlace then
			local ok, a, b, c = pcall(ns.ForeverHandyNotesPlace, p.id, p.m)
			if ok then
				hx, hy, why = a, b, c
			else
				why = "unreadable"
			end
		end
		local trainer = known or p.z or p.w or hx
		if not trainer then
			return nil
		end
		if ns.ForeverSeenPlace then
			local sx, sy = ns.ForeverSeenPlace(p.id, p.m)
			if sx then
				return sx, sy, "seen: where you talked to this trainer"
			end
		end
		local yx, yy = Yours(p.id, p.m)
		if yx then
			return yx, yy, "yours: /mh trainer here"
		end
		if hx then
			return hx, hy, "HandyNotes: Class Trainers (read live)"
		end
		return nil, nil, why
	end
	--- @return the place to use: p itself, or a copy with a better x, y (src = where that came from).
	LivePlace = function(p)
		if not (p and p.id) then
			return p
		end
		local ok, x, y, src = pcall(Best, p)
		if not ok then
			x, y, src = nil, nil, "reading failed"
		end
		local list = (p.z and "Zygor") or (p.w and "Wowhead") or "MH's own list"
		local out = { static = p }
		for k, v in pairs(p) do
			out[k] = v
		end
		if x and y then
			out.x, out.y, out.src = x, y, src
		elseif not (p.x and p.y) and ns.ForeverQuestieNpcPlace then
			-- 23 Nov 2026 (Rob via sparring: "Ik volg jullie advies weer."): the very last step, only when this file has no
			-- place at all: QuestieDB read live (ForeverQuestieDB.lua). Today every place here has x, y (268 of 268).
			local okQ, qm, qx, qy = pcall(ns.ForeverQuestieNpcPlace, p.id, p.m)
			if okQ and qm then
				out.m, out.x, out.y, out.src = qm, qx, qy, "QuestieDB (read live)"
			else
				out.src = list
			end
		else
			out.src = list .. (src and (" (HandyNotes: Class Trainers: " .. src .. ")") or "")
		end
		return out
	end
end

--------------------------------------------------------------------------------
-- Several areas for one objective (26 Nov 2026). Rob: "Overigens heeft Polestar wel in de gaten dat er meer gebieden
-- zijn dan alleen maar dit, waarbij ik deze [Kodo Horns] kan pakken." ns.FOREVER_CQ_AREAS[textKey] = { { m, x, y, n }, …
-- } (ForeverClassQuestAreas.lua, generated: every spawn point of the objective's creatures from Wowhead Forever's
-- tooltip data, grouped into areas; no Polestar/GPL data). The step points at the area you reach soonest: travel
-- minutes (ForeverTravel) when they can be worked out, else the straight distance; cached 20 s.
--------------------------------------------------------------------------------
local areaCache = {} -- textKey -> { t, area, n }

local function AreaScore(a)
	if ns.ForeverTravelMinutes then
		local ok, min = pcall(ns.ForeverTravelMinutes, a.m, a.x, a.y)
		if ok and type(min) == "number" then
			return min
		end
	end
	return math.huge
end

local function NearestArea(textKey)
	local list = ns.FOREVER_CQ_AREAS and ns.FOREVER_CQ_AREAS[textKey]
	if type(list) ~= "table" or #list == 0 then
		return nil
	end
	local now = GetTime and GetTime() or 0
	local c = areaCache[textKey]
	if c and now - c.t < 20 then
		return c.area, c.n
	end
	local best, bestS
	for _, a in ipairs(list) do
		local sc = AreaScore(a)
		if not best or sc < bestS then
			best, bestS = a, sc
		end
	end
	-- Nothing could be timed (no position): the biggest area (the list is biggest first).
	if bestS == math.huge then
		best = list[1]
	end
	areaCache[textKey] = { t = now, area = best, n = #list }
	return best, #list
end

--- Within an area: the spawn point nearest to you when you are on that map (a.p = x, y, x, y …), else its centre spot.
--- 26 Nov 2026 (Rob, "zieke gazelles": 93 spawns, one big area): the arrow goes to the nearest gazelle spot.
local function NearestSpot(a)
	if type(a.p) ~= "table" or #a.p < 2 or not (C_Map and C_Map.GetPlayerMapPosition) then
		return a.x, a.y
	end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, a.m, "player")
	local px, py
	if ok and pos and pos.GetXY then
		local okXY, x, y = pcall(pos.GetXY, pos)
		if okXY and type(x) == "number" and not (issecretvalue and issecretvalue(x)) and x > 0 then
			px, py = x * 100, y * 100
		end
	end
	if not px then
		return a.x, a.y
	end
	local bx, by, bd = a.x, a.y, nil
	for i = 1, #a.p - 1, 2 do
		local d = (a.p[i] - px) ^ 2 + (a.p[i + 1] - py) ^ 2
		if not bd or d < bd then
			bx, by, bd = a.p[i], a.p[i + 1], d
		end
	end
	return bx, by
end

local function Step(c)
	local s, why = StepRaw(c)
	if s and s.place then
		s.place = LivePlace(s.place)
	end
	if s and s.kind == "do" and s.textKey then
		local a, n = NearestArea(s.textKey)
		-- More than one area, or one area with many spawns (creatures that roam a region): point at the data. One
		-- fixed npc with a few spawns keeps the hand-set place of this file.
		if a and n and (n > 1 or (a.n or 0) >= 5) then
			local x, y = NearestSpot(a)
			-- static = the area itself: the card's step id stays the same while the nearest spot moves with you.
			s.place = { m = a.m, x = x, y = y, src = "areas (Wowhead Forever spawns)", areas = n > 1 and n or nil,
				static = { m = a.m, x = a.x, y = a.y } }
		end
	end
	return s, why
end

-- The client's own title of a quest. It arrives late the first time: asked for once, and the card looks again on
-- QUEST_DATA_LOAD_RESULT (as ForeverDungeonQuests.lua does).
local titleAsked = {}
local function QuestTitle(q)
	if not (q and C_QuestLog) then
		return nil
	end
	if C_QuestLog.GetTitleForQuestID then
		local ok, v = pcall(C_QuestLog.GetTitleForQuestID, q)
		if ok and type(v) == "string" and v ~= "" then
			return v
		end
	end
	if not titleAsked[q] and C_QuestLog.RequestLoadQuestByID then
		titleAsked[q] = true
		pcall(C_QuestLog.RequestLoadQuestByID, q)
	end
	return nil
end

local function ChainName(c)
	-- A level 1 note is one quest: its own name, as the client says it.
	if c.note then
		return QuestTitle(c.quests[1].q) or ns:L("FCQ_CHAIN_NOTE")
	end
	if c.nameKey then
		return ns:L(c.nameKey)
	end
	-- 6 Dec 2026: the reward item's own name, as this client says it (Cozy Sleeping Bag)
	if c.nameItem then
		return ItemName(c.nameItem, c.nameFallback)
	end
	return SpellName(c.spell)
end

-- 26 Nov 2026 (Rob in Nighthaven, via Sparring: Dendrite Starblaze stands upstairs and the arrow only pointed at the
-- building). NPCs that stand on an upper floor INSIDE a building or tower: the npc ids whose Zygor step says so
-- (Forever guides, "|tip Upstairs inside the building/tower" or "Top of the building/tower"; only the fact, not the
-- text). Scanned 26 Nov 2026: 37 class quest NPCs had such a tip; left out the 6 on a hill, mountain or platform
-- (outside) and Gakin (6122, "in the basement above the crypt": unclear). Positive control 11802 = Dendrite: GEMETEN.
local UPSTAIRS = {
	[328] = true, [331] = true, [332] = true, [377] = true, [460] = true, [917] = true, [1228] = true, [2128] = true,
	[2129] = true, [2130] = true, [3170] = true, [3352] = true, [3595] = true, [4146] = true, [4205] = true,
	[4217] = true, [4568] = true, [5479] = true, [5497] = true, [5694] = true, [5724] = true, [6018] = true,
	[6114] = true, [6178] = true, [6179] = true, [11401] = true, [11802] = true, [246378] = true, [257446] = true,
	[258113] = true,
}

local function UpNote(p)
	local id = p and (p.id or (p.static and p.static.id))
	if id and UPSTAIRS[id] then
		return " · " .. ns:L("FCQ_UPSTAIRS")
	end
	return ""
end
ns.ForeverCQUpNote = UpNote -- for the scratch test

--- 30 Nov 2026 (Rob in Moonglade: "cast teleport naar Moonglade, terwijl ik er al ben"): true when you stand in Moonglade.
local function InMoonglade()
	local m = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	return m == MOONGLADE
end

local function Where(p)
	local s = ("%s (%.1f, %.1f)"):format(ZoneName(p.m), p.x, p.y) .. UpNote(p)
	-- Moonglade is far for everyone; the druid's own teleport goes there (level 10, GEMETEN SpellLevels 70938).
	if p.m == MOONGLADE and Known(TELEPORT_MOONGLADE) and not InMoonglade() then
		s = s .. ns:L("FCQ_MOONGLADE_TIP")
	end
	if p.areas then
		s = s .. " · " .. ns:L("FCQ_AREAS_FMT"):format(p.areas)
	end
	-- 6 Dec 2026: how to reach a small object (the sleeping bag chain: on top of Thoradin's Wall, a ledge in Loch Modan)
	if p.tip then
		s = s .. " · " .. ZoneText(p.tip, p.tipMap)
	end
	return s
end

--- 1 Jan 2027 (Rob's screenshot: "You need 3" and then "0/3 Filled Containment Coffer"): a text whose last sentence only
--- says how many. That sentence is left out once the client's own counter stands next to it; `plain` = no counter shown
--- there, so always say it. A number inside the instruction itself ("defeat 7 Helboars") stays.
--- ns.ForeverCQCap: a capital for a text that starts its own line; the texts start small, for after "class quest: ".
do
	local NEED = { FCQ_OBJ_MA_COFFERS_A = 3, FCQ_OBJ_MA_COFFERS_H = 3 }
	function ns.ForeverCQStepWords(s, plain)
		local t = s.text or ns:L(s.textKey)
		local n = not s.text and NEED[s.textKey]
		if n and (plain or not (s.progress and s.progress:find("%d%s*/%s*%d"))) then
			t = t .. ". " .. ns:L("FCQ_NEED_FMT"):format(n)
		end
		return t
	end
	function ns.ForeverCQCap(t)
		return type(t) == "string" and (t:gsub("^[\1-\127\194-\244][\128-\191]*", ns.UTF8Upper)) or t
	end
end

--- What to do now, without the chain name ("get the quest from …").
local function StepWhat(s)
	local p = s.place
	if s.kind == "get" then
		return ns:L(p and p.pickup and "FCQ_PICKUP_FMT" or "FCQ_GET_FMT"):format(NpcName(p), Where(p))
	elseif s.kind == "use" then
		local name
		if C_Item and C_Item.GetItemNameByID then
			local ok, n = pcall(C_Item.GetItemNameByID, s.item)
			name = ok and n or nil
		end
		return ns:L("FCQ_USE_ITEM_FMT"):format(name or ("#" .. tostring(s.item)))
	elseif s.kind == "do" or s.kind == "wait" then
		-- |n = steps under each other on the card, in the tooltip and on the page (the Dreadsteed ritual); one line here
		return ns.ForeverCQStepWords(s):gsub("|n", " ") .. (s.progress and (" (" .. s.progress .. ")") or "")
			.. (p and (" — " .. Where(p)) or "")
	end
	return ns:L("FCQ_TURN_FMT"):format(NpcName(p), Where(p))
end

--------------------------------------------------------------------------------
-- 27 Dec 2026 (IDEEEN "no ! at the class quest giver"; Rob via Sparring: "Door eerst B ma en dan door naar A."): the game
-- can hide the ! of a quest that is low level (grey) for you. GEMETEN in Blizzard's Forever UI source 1.60.1.71619:
-- C_Minimap.IsTrackingHiddenQuests, C_QuestLog.IsQuestTrivial, Enum.MinimapTrackingFilter.TrivialQuests (a normal choice in
-- the minimap's tracking menu). That switching it on brings the ! back is a game master's advice on Blizzard's forum
-- (13-14 Dec 2026, The Tome of Divinity), so the line says "can". Only for a real giver, and only when the client says
-- both: this quest is grey AND the filter is off. Not known = no line; /mh classquest prints the reason.
--------------------------------------------------------------------------------
local HiddenLine
do
	--- A client call that may be missing, fail or answer with a secret value. @return the value, or nil
	local function Ask(tbl, fn, ...)
		local f = tbl and tbl[fn]
		if type(f) ~= "function" then
			return nil
		end
		local ok, v = pcall(f, ...)
		if not ok or (issecretvalue and issecretvalue(v)) then
			return nil
		end
		return v
	end

	--- The filter's name as this client's own menu shows it, or nil.
	local function FilterName()
		local want = Enum and Enum.MinimapTrackingFilter and Enum.MinimapTrackingFilter.TrivialQuests
		if want then
			for i = 1, Ask(C_Minimap, "GetNumTrackingTypes") or 0 do
				local filter = Ask(C_Minimap, "GetTrackingFilter", i)
				if type(filter) == "table" and filter.filterID == want then
					local info = Ask(C_Minimap, "GetTrackingInfo", i)
					if type(info) == "table" and type(info.name) == "string" and info.name ~= "" then
						return info.name
					end
				end
			end
		end
		local g = _G.MINIMAP_TRACKING_TRIVIAL_QUESTS
		return type(g) == "string" and g ~= "" and g or nil
	end

	--- @return line or nil, why (for /mh classquest)
	HiddenLine = function(s)
		local p = s and s.place
		if not s or s.kind ~= "get" then
			return nil, "this step is not getting a quest"
		end
		if not (p and p.npc) or p.pickup then
			return nil, "this quest does not come from an NPC with a !"
		end
		local shown = Ask(C_Minimap, "IsTrackingHiddenQuests")
		if shown == nil then
			return nil, "the client does not say whether low-level quests are shown"
		end
		if shown then
			return nil, "low-level quests are already shown"
		end
		if not QuestTitle(s.q) then
			return nil, "low-level quests are hidden; quest data not loaded yet, so grey or not is unknown"
		end
		local grey = Ask(C_QuestLog, "IsQuestTrivial", s.q)
		if grey == nil then
			return nil, "low-level quests are hidden; the client does not say whether this quest is grey"
		end
		if not grey then
			return nil, "low-level quests are hidden, but this quest is not grey for you"
		end
		local name = FilterName()
		if not name then
			return nil, "grey and hidden, but the client gave no name for the filter"
		end
		local menu = type(_G.TRACKING) == "string" and _G.TRACKING or "Tracking"
		return ns:L("FCQ_HIDDEN_FMT"):format(NpcName(p), menu, name), "grey for you, and low-level quests are hidden"
	end

	--- For /mh classquest: the raw answers about one quest (quest level and grey range only help to read them).
	function ns.ForeverCQHiddenRaw(q)
		return ("low-level quests shown: %s; quest %s grey: %s, quest level %s, grey range %s, filter name: %s"):format(
			tostring(Ask(C_Minimap, "IsTrackingHiddenQuests")), tostring(q), tostring(Ask(C_QuestLog, "IsQuestTrivial", q)),
			tostring(Ask(C_QuestLog, "GetQuestDifficultyLevel", q)), tostring(Ask(C_QuestLog, "GetTrivialRange")),
			tostring(FilterName()))
	end
end
ns.ForeverCQHiddenLine = HiddenLine -- for the scratch test

--------------------------------------------------------------------------------
-- 1 Jan 2027 (Rob, Mage 15 at the Rift Spawns: "ik sla deze quest over, ik ga telkens dood"; the rule is Sparring's choice,
-- not Rob's words): one line when the enemies of a step are too strong for you. It goes away by itself as you level.
-- Levels: Wowhead Forever npc tooltips, GEMETEN 1 Jan 2027, lowest and highest of all creatures of the step. The limits are
-- ours (AFGELEID): 3 or more levels under the lowest one; an elite until you are 3 levels above it; `till` = its own limit.
-- more = several can attack at once (Rift Spawns: one scroll shows all ghosts nearby; Classic players and the quest text, Rob saw 5).
-- That sentence stays when the level line is gone (Sparring 01-01): more of them at once is no matter of level.
-- said = the step's own text already names the level or says to bring help. note = what we still do not know.
-- Summoned enemies are in here too since 1 Jan 2027 (job 6; two research rounds, the second by another helper). A step
-- that is left out on purpose has its reason in WHY_NOT; /mh classquest prints it, or "level not known".
--------------------------------------------------------------------------------
do
	local LEVELS = {
		DEER = { 5, 5 }, DEVILSAUR = { 54, 55, elite = true }, GAZELLE = { 3, 3 }, GORISHI = { 51, 56 },
		HU_ANTLERS = { 52, 60 }, HU_SCALES = { 52, 53 }, HY_MAIL = { 55, 58 }, KODO = { 14, 15 }, LUNACLAW = { 12, 12 }, LUNACLAW_H = { 12, 12 },
		MA_BRAMBLE = { 38, 39 },
		MA_CLONES = { 50, 52 }, MA_COFFERS_A = { 16, 17, till = 18, more = true },
		MA_COFFERS_H = { 16, 17, till = 18, more = true }, MA_CORAL = { 51, 52 },
		MA_DEMON = { 40, 40, elite = true, said = true }, MA_DUST = { 51, 53 }, MA_MANAGEMS = { 14, 20 }, MA_ORB = { 38, 39 },
		MA_QUILL = { 44, 45 }, MA_RESIN = { 44, 46 }, MA_SHELL = { 52, 52, elite = true, said = true }, MA_SILK = { 25, 26 },
		MA_SISTERS = { 24, 25 }, MA_STICKS = { 32, 35 }, MA_SURGES = { 40, 40 }, MA_XAVIAN = { 28, 30, said = true },
		PA_ATTACK_PLANS = { 8, 10 },
		PA_DARKIRON_SCRIPT = { 9, 11 }, PA_DEFEND_DAPHNE = { 17, 18, more = true, said = true }, PA_DEFIAS_SCRIPT = { 9, 10 },
		PA_DRUDGES = { 8, 11 }, PA_FENRIS_KEY = { 18, 19 }, PA_GELHARDT = { 10, 12 },
		PA_KORGEM = { 20, 22, elite = true, said = true }, PA_OLD_FIREEYE = { 25, 25, elite = true, said = true },
		PA_SCOURGESTONES = { 54, 56 }, PA_TERRORDALE = { 59, 60, said = true }, PA_VILEFIN_ATTACKERS = { 9, 11 },
		PA_VILEFIN_SEERS = { 9, 10 }, PA_ZEALOTS = { 8, 11 }, PR_GLANDS = { 52, 60 }, PR_ICHOR = { 54, 56 },
		RO_ASTOR = { 13, 13 }, RO_AZUREBAG = { 50, 51 }, RO_DRONES = { 25, 25 }, RO_FRAGMENTS = { 52, 53 },
		RO_GALLYWIX = { 23, 23, elite = true, said = true }, RO_LOOKOUTS = { 23, 23 }, RO_PATROLLERS = { 22, 22 },
		RO_SOUTHSEA = { 18, 18 }, RO_TAZAN = { 13, 13 }, RO_TOWERKEY = { 23, 24, till = 22 }, SAMPLER_A = { 15, 17, said = true },
		SH_BRACERS = { 22, 22 }, SH_BRACERS_A = { 22, 22, said = true }, SH_CLAW = { 50, 52 }, SH_EMBER = { 12, 12 },
		SH_FALADIEL = { 10, 10 }, SH_FIRETAR_A = { 12, 13 }, SH_FIRETAR_H = { 10, 14 }, SH_HOOVES = { 3, 4 },
		SH_KURAMAA = { 10, 10 }, SH_PENDANTS = { 3, 4 }, SH_POUCH_A = { 13, 14, said = true }, SH_POUCH_H = { 10, 11 },
		SH_SALVE = { 3, 4 }, SH_SIGNET = { 2, 3 }, SH_SPIDEREYE = { 50, 52 },
		SH_TEMPEST_RITUAL = { 38, 40, elite = true, more = true, said = true, note = "the two elites; the waves before them: not known" }, SH_TWISTED_AIR = { 37, 40, said = true },
		SH_TWISTED_EARTH = { 34, 39, said = true }, SH_TWISTED_FIRE = { 35, 39, said = true },
		SH_TWISTED_WATER = { 35, 38, said = true }, URENDRA = { 10, 10 }, WL_AVELINA = { 22, 22 }, WL_BEASTBLOOD = { 56, 59 },
		WL_BIND_FEL = { 30, 30 }, WL_BIND_INC = { 20, 20 }, WL_BIND_SUCC = { 20, 20 }, WL_BIND_VOID = { 10, 10 },
		WL_BLOODVENOM = { 51, 52 }, WL_CORMA = { 22, 22 }, WL_DALIN = { 20, 20 }, WL_ESS_AZSHARA = { 51, 53 },
		WL_ESS_JAEDENAR = { 55, 55 }, WL_ESS_PORTAL = { 54, 55 }, WL_FAMILIARHEAD = { 3, 4 }, WL_FEATHERCHARM = { 3, 4 },
		WL_GRIMOIRE = { 7, 9, said = true },
		WL_INFERNAL_ORB = { 38, 39 }, WL_ISAAC = { 22, 22 }, WL_KROSHIUS = { 55, 55, elite = true },
		WL_ORB_DEMON = { 40, 40, elite = true, said = true }, WL_RATTLESKULL = { 2, 3 },
		WL_RITUAL = { 62, 62, elite = true, said = true, note = "the Dreadsteed and Lord Hel'nurath; the waves: 59-60" },
		WL_RODS = { 27, 29 },
		WL_ROTTING_WOOD = { 52, 56 }, WL_SCARF = { 25, 30 }, WL_SURENA = { 9, 9 }, WL_ULATHEK = { 57, 57 },
		WR_ADEPT = { 52, 53 }, WR_AFFRAY = { 26, 33, till = 31 }, WR_BEATBARTLEBY = { 10, 10 }, WR_CHARM_BURNING = { 38, 39 },
		WR_CHARM_CRESTING = { 38, 39 }, WR_CHARM_THUNDERING = { 38, 39 }, WR_CULTIST = { 51, 52 },
		WR_CYCLONIAN = { 40, 40, elite = true, said = true }, WR_DEADTOOTH_KEY = { 11, 11 }, WR_ELURA_MEDALLION = { 11, 11 },
		WR_HELBOAR = { 52, 53 }, WR_SCALES = { 9, 11 }, WR_THUG = { 52, 53 }, WR_TUSKS = { 33, 37 }, WR_ULAG = { 11, 11 },
		WR_VEJREK = { 11, 11 }, WR_VORLUS = { 10, 10 }, WR_ZAAL = { 10, 10 },
	}

	local WHY_NOT = {
		PA_ESCORT_LUMINA = "Rot Hide gnolls, level 16-17; the quest comes later than that, so the line would never show",
		RO_EYE = "you must do this alone, so 'bring help' would be wrong",
		RO_FLARE = "you salute Fizzule (level 30 elite), you do not fight him; the step's own text says so",
		RO_HORN = "you must do this alone, so 'bring help' would be wrong",
		RO_JOURNAL = "you Sap Klaven Mortwake (level 23 elite), you do not fight him; the step's own text says so",
		WL_FIGURINE = "no enemy: you take an object",
	}
	-- Taming: the beasts are level 5-10 and the quests start at 10.
	for _, k in ipairs({
		"HU_WEBWOOD", "HU_NIGHTSABER", "HU_SCREECHER", "HU_CRAGBOAR", "HU_SNOWLEOPARD", "HU_ICECLAW",
		"HU_ROCKHIDE", "HU_GRAYWOLF", "HU_FORESTBEAR", "HU_DIREBOAR", "HU_SURFCRAWLER", "HU_SCORPID",
		"HU_PLAINSTRIDER", "HU_STALKER", "HU_SWOOP", "HU_WINDSONG", "HU_GALESTRIDER", "HU_VULDREN",
	}) do
		WHY_NOT[k] = "you tame this beast, you do not defeat it; it is not above your level, so the line would never show"
	end

	--- @return line or nil, why (for /mh classquest)
	function ns.ForeverCQHeavyLine(s)
		if not s or s.kind ~= "do" or not s.textKey then
			return nil, "this step is not a fight"
		end
		local key = s.textKey:gsub("^FCQ_OBJ_", "")
		local e = LEVELS[key]
		if not e then
			return nil, WHY_NOT[key] or "level not known (or this step has no enemy)"
		end
		local range = e[1] == e[2] and tostring(e[1]) or (e[1] .. "-" .. e[2])
		local about = ("enemies level %s%s"):format(range, e.elite and " elite" or "") .. (e.note and (" (" .. e.note .. ")") or "")
		if e.said then
			return nil, about .. ": the step's own text already says so"
		end
		local level = UnitLevel and UnitLevel("player") or 1
		local till = e.till or (e.elite and e[2] + 3) or (e[1] - 2)
		if level >= till then
			if e.more then
				return ns:L("FCQ_HEAVY_MORE"), ("%s: you are %d, so only the 'several at once' sentence"):format(about, level)
			end
			return nil, ("%s: you are %d, the line is for below %d"):format(about, level, till)
		end
		local text = ns:L(e.elite and "FCQ_HEAVY_ELITE_FMT" or "FCQ_HEAVY_FMT"):format(range, level, till)
		return e.more and (text .. " " .. ns:L("FCQ_HEAVY_MORE")) or text,
			("%s: you are %d, shown until %d"):format(about, level, till)
	end
end

--- 1 Jan 2027 (quest texts part 2): one tip that several steps share, or that belongs to the walk to someone.
--- @return line or nil
do
	local TAME = {}
	for _, cls in ipairs(CHAINS.HUNTER or {}) do
		for _, e in ipairs(cls.key == "tame" and cls.quests or {}) do
			TAME[e.q] = true
		end
	end
	function ns.ForeverCQHint(s)
		if s and s.kind == "do" and TAME[s.q] then
			return ns:L("FCQ_HINT_TAME")
		elseif s and s.q == 7463 and (s.kind == "get" or s.kind == "turn") then
			return ns:L("FCQ_HINT_LYDROS") -- behind a locked door in Dire Maul
		end
		return nil
	end
end

local function StepText(c, s)
	-- 6 Dec 2026: a chain for every class does not say "class quest"
	return ns:L(c.general and "FCQ_GEN_LINE_FMT" or "FCQ_LINE_FMT"):format(ChainName(c), c.level, StepWhat(s))
end

--- For "Do this now": the line for the first chain you can do now, and its step (for the arrow).
-- An item chain (no spell: a weapon, a trinket) is optional. 17 Nov 2026 (Sparring 17-11, a read-only check): one
-- that is skipped would sit on top of "Do this now" for ever. So spell chains come first, and an item chain only
-- shows until this many levels above its start (its reward is outgrown by then; AFGELEID, Rob may change the number).
local ITEM_CHAIN_SPAN = 10

--- This character's own table in ns.db[field] (create = make it), or nil. Key = the player GUID (ForeverCharKey.lua).
function ns.ForeverCQCharTable(field, label, create)
	if type(ns.db) ~= "table" then
		return nil
	end
	local name = UnitName and UnitName("player") or "?"
	local realm = GetRealmName and GetRealmName() or "?"
	local key = ns.ForeverCharKey and ns.ForeverCharKey(label, tostring(name) .. "-" .. tostring(realm), nil,
		{ copy = false }) or (tostring(name) .. "-" .. tostring(realm))
	local all = type(ns.db[field]) == "table" and ns.db[field] or nil
	if not all and create then
		all = {}
		ns.db[field] = all
	end
	if not all then
		return nil
	end
	if type(all[key]) ~= "table" and create then
		all[key] = {}
	end
	return type(all[key]) == "table" and all[key] or nil
end

--- 1 Jan 2027: did the player put this chain away with "Not now" on the card (this character only)?
function ns.ForeverCQParked(key)
	local t = key and ns.ForeverCQCharTable("fcqParkedChar", "fcqParked", false)
	return t ~= nil and t[key] ~= nil
end

--- 1 Jan 2027 (Rob: "Misschien moeten we sowieso wel voor de class quests de optie geven om ze over te slaan"): all class
--- quests off for THIS character (ns.ForeverCQSetAllOff). Extras (c.general) are no class quests and stay.
function ns.ForeverCQAllOff()
	local t = ns.ForeverCQCharTable("fcqAllOffChar", "fcqAllOff", false)
	return t ~= nil and t.off ~= nil
end

--- Why a chain is (not) shown in "Do this now"; nil = it can be shown.
local function NowSkip(c, level)
	if not Ready(c, level) then
		return "not open yet"
	end
	if not c.general and ns.ForeverCQAllOff() then
		return "YOU switched all class quests off for this character (on again: overview, Class quests)"
	end
	-- 1 Jan 2027: before the "never hide" rule on purpose: the player's own choice also counts with the quest in the log
	if ns.ForeverCQParked(c.key) then
		return "YOU put it away with Not now (put it back: overview, "
			.. (c.optIn and "Extras, Help me with this)" or "Class quests, Put back)")
	end
	-- Never hide one you are in the middle of (a quest of it in your log; Fable check: Cyclonian is a level 40 elite).
	local inLog = false
	for _, e in ipairs(c.quests) do
		if LogQuest(e) then
			inLog = true
			break
		end
	end
	if c.note then
		if level > c.last and (c.intro or not inLog) then
			return ("level 1 note, shown up to level %d"):format(c.last)
		end
	elseif not c.spell and not c.always and level > c.level + ITEM_CHAIN_SPAN and not inLog then
		return ("item chain, you are more than %d levels past it"):format(ITEM_CHAIN_SPAN)
	end
	return nil
end

--- 6 Dec 2026 (the Extras page): is this opt-in extra switched on? Chosen with "Help me with this", or a quest of it
--- taken / done by the player. @return on, why
--- 6 Dec 2026 (Rob, level-14 Shaman: "Ik krijg onverwachts deze meldingen tussendoor"; Sparring GEMETEN: the old
--- ns.db.fcqExtras was ACCOUNT-wide, so "Help me with this" on one character switched it on for all): per character
--- now, ns.db.fcqExtrasChar[<player GUID>][key]. The old account flag is thrown away, not copied to every character.
--- @return the table for this character (create = make it), or nil
local function ExtraDB(create)
	if type(ns.db) ~= "table" then
		return nil
	end
	if ns.db.fcqExtras ~= nil then
		ns.db.fcqExtras = nil
		ns.db.fcqExtrasOldDropped = true
	end
	return ns.ForeverCQCharTable("fcqExtrasChar", "fcqExtras", create)
end

local function ExtraOn(c)
	if not c.optIn then
		return true, "not an extra"
	end
	if ns.ForeverCQParked(c.key) then
		return false, "you put it away with Not now on its card"
	end
	local db = ExtraDB(false)
	if type(db) == "table" and db[c.key] then
		return true, "chosen on THIS character's Extras page (Help me with this)"
	end
	if Started(c) then
		return true, "you took a quest of it yourself"
	end
	return false, "an extra, not started on this character: only on the Extras page until you press Help me with this"
		.. " or take its first quest" .. ((type(ns.db) == "table" and ns.db.fcqExtrasOldDropped)
		and " (the old account-wide switch was thrown away on 6 Dec)" or "")
end

--- withExtras: also the extras you switched on (the card and the arrow); "Do this now" never shows extras.
local function NowPick(withExtras)
	local level = UnitLevel and UnitLevel("player") or 1
	local chains = MyChains()
	-- Pass 1: spell chains; 2: the level 1 notes (22 Nov 2026, never before a spell chain); 3: item chains; 4: the low
	-- ones (c.low, mage Study).
	for pass = 1, 4 do
		for _, c in ipairs(chains) do
			local own = (c.low and 4) or (c.spell and 1) or (c.note and 2) or 3
			if own == pass and not NowSkip(c, level) and (not c.optIn or (withExtras and ExtraOn(c))) then
				local s = Step(c)
				if s then
					return c, s
				end
			end
		end
	end
	return nil
end

--- 1 Jan 2027 (Rob's screenshot: the tooltip in Do this now was one white block): the same step as separate lines.
--- @return { { text, r, g, b }, … }: the quest, what to do, how far you are, the warning (orange), the place
function ns.ForeverCQTipLines(c, s)
	local p, what = s.place, nil
	if s.kind == "get" then
		what = ns:L(p and p.pickup and "FCQ_CARD_PICKUP_FMT" or "FCQ_CARD_GET_FMT"):format(NpcName(p))
	elseif s.kind == "turn" then
		what = ns:L("FOV_CQ_TURN_FMT"):format(NpcName(p))
	elseif s.kind == "use" then
		what = StepWhat(s)
	else
		what = ns.ForeverCQStepWords(s)
	end
	local out = { { ns:L(c.general and "FCQ_GEN_TITLE_FMT" or "FOV_CQ_TITLE_FMT"):format(ChainName(c)) .. " ("
		.. ns:L("FOV_FROM_LEVEL_FMT"):format(c.level) .. ")", 1, 0.82, 0 }, { ns.ForeverCQCap(what), 1, 1, 1 } }
	if s.progress and (s.kind == "do" or s.kind == "wait") then
		out[#out + 1] = { s.progress, 0.5, 1, 0.5 }
	end
	local warn = HiddenLine(s) or ns.ForeverCQHeavyLine(s)
	if warn then
		out[#out + 1] = { warn, 1, 0.69, 0.38 }
	end
	local hint = ns.ForeverCQHint(s)
	if hint then
		out[#out + 1] = { hint, 0.6, 0.8, 1 }
	end
	if p and s.kind ~= "use" then
		out[#out + 1] = { Where(p), 0.75, 0.75, 0.75 }
	end
	return out
end

--- @return line, step, low (true = a low-priority chain: "Do this now" lists it as a tip, after the to-dos)
function ns.ForeverClassQuestNow()
	local c, s = NowPick()
	if c then
		local hidden = HiddenLine(s) or ns.ForeverCQHeavyLine(s)
		return StepText(c, s) .. (hidden and (" " .. hidden) or ""), s, c.low == true
	end
	return nil
end

--- 17 Nov 2026 (the new overview, ForeverOverview.lua): the same step in parts, so a card can show a title, what to do
--- and the place on its own line (Rob: coordinates out of the sentence, an arrow button per place).
--- @return { chain, level, kind, npc, zone, x, y, what } or nil
function ns.ForeverClassQuestNowParts()
	local c, s = NowPick()
	if not c then
		return nil
	end
	local p = s.place
	local out = { key = c.key, chain = ChainName(c), level = c.level, kind = s.kind, general = c.general == true, low = c.low == true }
	if p then
		out.npc = p.npc and NpcName(p) or nil
		out.zone, out.x, out.y = ZoneName(p.m) .. UpNote(p), p.x, p.y
	end
	if s.kind == "do" or s.kind == "wait" then
		out.what = ns.ForeverCQCap(ns.ForeverCQStepWords(s)) .. (s.progress and (" (" .. s.progress .. ")") or "")
	elseif s.kind == "use" then
		out.what = ns.ForeverCQCap(StepWhat(s))
	end
	out.lines = ns.ForeverCQTipLines(c, s)
	out.item, out.need = s.item, s.need
	out.salve = SalveLine(s)
	out.hidden = HiddenLine(s) or ns.ForeverCQHeavyLine(s) -- 27 Dec 2026: no ! above the giver? 1 Jan 2027: too strong?
	if p and p.areas then
		out.zone = out.zone .. " · " .. ns:L("FCQ_AREAS_FMT"):format(p.areas)
	end
	return out
end

--- The same step for the small card (22 Nov 2026, Rob: "b"): short lines.
--- @return { id, level, title, who, place, note } or nil
-- 7 Dec 2026 (offline test of the bags): "Help me with this" on an extra while a class quest is open showed the class
-- quest's card (NowPick puts extras last); only the arrow went to the extra. The card now follows the extra you asked
-- for, until it is done or you press Show the way in Do this now.
local cardPrefer

--- "Quest N of M" for a chain, or nil when it cannot be counted honestly. 7 Dec 2026 (Rob via Sparring 07-12: "Kunnen
--- wij ook aangeven in ons schermpje hoeveel stappen het zijn" … "Ja, doe alleen maar de stappen, en de tijd doen we
--- niet"). N = the place of the current quest in the chain (Current: an alternative quest of a step is the same step);
--- M = the quests in the chain. Left out: a chain of one quest (the level 1 note: "1 of 1" says nothing) and a strict
--- chain, whose branches run side by side (Dreadsteed, Charger): there "the next one" is not one number.
local function StepLineOf(c)
	if c.strict or not (c.quests and #c.quests >= 2) then
		return nil
	end
	local e = Current(c)
	for i, x in ipairs(c.quests) do
		if x == e then
			return ns:L("FCQ_CARD_STEP_FMT"):format(i, #c.quests)
		end
	end
	return nil
end
ns.ForeverCQStepLineOf = StepLineOf -- for the scratch test

--------------------------------------------------------------------------------
-- What a chain pays, as a picture and a tooltip on the card (1 Jan 2027). Rob's Mage saw the class picture (a staff) and
-- thought the quests paid a staff; they pay a robe. Rob via Sparring, letterlijk: "Ja, doe dat maar en geef me dan gelijk
-- een tooltip. Dan weet ik of het de moeite waard is om te gaan halen."
-- RW[quest] = what THAT quest pays: choose = one of these, also = on top of it. Item names and icons GEMETEN in the
-- Wowhead Forever item tooltips (1 Jan 2027); which quest pays what: docs/forever/CLASSQUEST_REWARDS_2027-01-01.md.
-- A chain shows what its quests that are not handed in yet still pay. No row = the class picture stays (never guessed).
-- unsure = the sources disagree whether you get one of these or all of them (the nine Sunken Temple quests: Wowhead lists
-- the three items under both headings); the tooltip says so. { id, unless = quest }: not for you once that other quest is taken or done (the warlock's two orbs).
--------------------------------------------------------------------------------
do
	local RW = {
		-- Mage
		[1861] = { choose = { 7508, 9513 } }, [1884] = { choose = { 7508, 9513 } },
		[1880] = { choose = { 7507, 9514 } }, [1882] = { choose = { 7507, 9514 } },
		[93797] = { also = { 263430 } },
		[1941] = { also = { 7509 } }, [1962] = { also = { 7510 } },
		[1942] = { choose = { 7511, 9516 } }, [1946] = { choose = { 7512, 9515 } },
		[1952] = { choose = { 7514, 11263, 7513 } }, [1958] = { choose = { 7515, 9517 } },
		[82084] = { also = { 221344 } }, [8253] = { unsure = true, choose = { 20035, 20036, 20037 } },
		-- Warrior
		[1667] = { choose = { 6979, 6983, 6980, 6985 } }, [1682] = { choose = { 6978, 6982, 6981, 6984 } },
		[1693] = { choose = { 6966, 6968, 6969, 6967 } }, [1503] = { choose = { 7326, 7328, 7327, 7329 } },
		[1822] = { choose = { 7115, 7117, 7116, 7118 } }, [1792] = { choose = { 6975, 6977, 6976 } },
		[8425] = { unsure = true, choose = { 20130, 20517, 20521 } },
		-- Hunter
		[8232] = { unsure = true, choose = { 19991, 19992, 20083 } },
		-- Rogue
		[2206] = { also = { 7298 } }, [2239] = { also = { 7298 } }, [2242] = { also = { 7298 } },
		[1858] = { also = { 7298 } }, [1978] = { also = { 7298 } },
		[2282] = { also = { 5060 } }, [2381] = { also = { 5060 } },
		[78307] = { also = { 277210 } }, [78699] = { also = { 277246 } }, [8236] = { unsure = true, choose = { 19984, 20255, 19982 } },
		-- Shaman
		[1531] = { also = { 5178 } }, [94789] = { also = { 5178 } }, [8413] = { unsure = true, choose = { 20369, 20503, 20556 } },
		[79442] = { choose = { 280607, 280605, 280604 }, also = { 280696 } },
		[96016] = { choose = { 280607, 280605, 280604 }, also = { 280696 } },
		-- Priest (the last quest of each race's robe)
		[5624] = { also = { 16605 } }, [5625] = { also = { 16605 } }, [5621] = { also = { 16604 } },
		[5648] = { also = { 16606 } }, [5650] = { also = { 16607 } }, [8257] = { unsure = true, choose = { 19990, 20006, 20082 } },
		-- Paladin
		[1806] = { also = { 6953 } }, [8418] = { unsure = true, choose = { 20504, 20505, 20512 }, also = { 20620 } },
		[91285] = { choose = { 246164, 246165 } }, [91316] = { also = { 246265 } }, [95140] = { also = { 267369 } },
		-- Warlock
		[1740] = { choose = { 6898, 15109 } },
		[4964] = { choose = { { 15108, unless = 4963 }, { 15106, unless = 4963 }, { 15107, unless = 4962 },
			{ 15105, unless = 4962 } } },
		[4975] = { choose = { 15107, 15105 } },
		[8422] = { unsure = true, choose = { 20536, 20534, 20530 } },
		-- Druid
		[9053] = { unsure = true, choose = { 22274, 22458, 22272 } },
	}
	-- A side chain pays nothing itself: it gets a part for the quest named here, so it shows what that one pays.
	local AIM = { veriganore = 1806, verigangem = 1806, wolfsbanegem = 95140, items = 1952 }
	local NO_ICON = 134400 -- the question mark: the client does not know the item (yet)
	local asked = {} -- item ids asked for once (a load that fails must not ask again and again)

	local function Ask(id)
		if not asked[id] and C_Item and C_Item.RequestLoadItemDataByID then
			asked[id] = true
			pcall(C_Item.RequestLoadItemDataByID, id)
		end
	end

	--- What this chain pays you now: { ids = {…}, nChoose = how many of them (the first ones) you pick one from } or
	--- { spell = id }, or nil plus why there is no picture.
	function ns.ForeverCQReward(c)
		if c.optIn then
			if c.nameItem then
				return { ids = { c.nameItem }, nChoose = 0 }
			end
			return nil, "an extra without a reward item"
		end
		if c.note then
			return nil, "a letter to your trainer pays nothing"
		end
		if c.spell then
			return { spell = c.spell }
		end
		local choose, also, known, unsure = {}, {}, false, false
		local function take(q)
			local row = RW[q]
			if not row then
				return
			end
			known, unsure = true, unsure or row.unsure or false
			for list, out in pairs({ [row.choose or {}] = choose, [row.also or {}] = also }) do
				for _, e in ipairs(list) do
					local id, unless = e, nil
					if type(e) == "table" then
						id, unless = e[1], e.unless
					end
					if not (unless and (Done(unless) or InLog(unless))) then
						out[#out + 1] = id
					end
				end
			end
		end
		if AIM[c.key] then
			take(AIM[c.key])
		else
			for _, e in ipairs(c.quests) do
				if not AnyDone(e) then
					take(LogQuest(e) or e.q)
				end
			end
		end
		if #choose + #also == 0 then
			return nil, known and "nothing left to get" or "the quests you still have to do pay no item MH knows"
		end
		local rw = { ids = {}, nChoose = #choose > 1 and #choose or 0, unsure = unsure }
		for _, list in ipairs({ choose, also }) do
			for _, id in ipairs(list) do
				rw.ids[#rw.ids + 1] = id
			end
		end
		return rw
	end

	local function ItemIcon(id)
		local get = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
		local ok, tex = false, nil
		if get then
			ok, tex = pcall(get, id)
		end
		return ok and tex and tex ~= NO_ICON and tex or nil
	end

	--- The pictures for the card (at most 4, side by side = you choose), or nil plus why the class picture stays.
	function ns.ForeverCQRewardIcons(rw)
		if not rw then
			return nil, "no reward"
		end
		if rw.spell then
			local ok, tex = false, nil
			if C_Spell and C_Spell.GetSpellTexture then
				ok, tex = pcall(C_Spell.GetSpellTexture, rw.spell)
			end
			if ok and tex then
				return { tex }, "spell " .. rw.spell
			end
			return nil, "no picture for spell " .. rw.spell
		end
		local out, why = {}, {}
		for i, id in ipairs(rw.ids) do
			Ask(id)
			local tex = ItemIcon(id)
			why[#why + 1] = id .. (tex and "" or " (no picture yet)")
			if tex and i <= 4 then
				out[#out + 1] = tex
			end
		end
		return #out > 0 and out or nil, "item " .. table.concat(why, ", ")
	end

	-- A Blizzard line template ("%s Armor", "(%.1f damage per second)") as a Lua pattern.
	local function Pattern(tpl)
		if type(tpl) ~= "string" then
			return nil
		end
		tpl = tpl:gsub("%%[%d%.%$]*[sdf]", "\1"):gsub("[%(%)%.%+%-%*%?%[%]%^%$%%]", "%%%0"):gsub("\1", "[%%d%%.,]+")
		return "^" .. tpl .. "$"
	end

	--- The few tooltip lines that help you choose: slot and kind, the numbers, what it does, and a red line (not for you yet).
	local function Describe(id)
		local get = C_TooltipInfo and C_TooltipInfo.GetItemByID
		local ok, data = false, nil
		if get then
			ok, data = pcall(get, id)
		end
		if not ok or type(data) ~= "table" or type(data.lines) ~= "table" then
			return nil
		end
		local slotName
		local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
		if info then
			local okI, _, _, _, loc = pcall(info, id)
			slotName = okI and type(loc) == "string" and loc ~= "" and _G[loc] or nil
		end
		local numbers = { Pattern(ARMOR_TEMPLATE), Pattern(DPS_TEMPLATE), Pattern(SHIELD_BLOCK_TEMPLATE), "^[%+%-]%d" }
		local d = { stats = {}, does = {}, red = {}, data = data }
		for i, line in ipairs(data.lines) do
			local txt, right = line.leftText, line.rightText
			if i > 1 and type(txt) == "string" and not (issecretvalue and issecretvalue(txt)) and txt ~= "" then
				if ns.ForeverTipRed and ns.ForeverTipRed({ lines = { line } }) then
					d.red[#d.red + 1] = txt
				end
				if slotName and txt == slotName then
					right = type(right) == "string" and not (issecretvalue and issecretvalue(right)) and right ~= "" and right
					table.insert(d.stats, 1, right and (txt .. ", " .. right) or txt)
				else
					for n = 1, 4 do
						if numbers[n] and txt:find(numbers[n]) then
							d.stats[#d.stats + 1] = txt
							break
						end
					end
					for _, head in ipairs({ ITEM_SPELL_TRIGGER_ONEQUIP or "Equip:", ITEM_SPELL_TRIGGER_ONUSE or "Use:",
						ITEM_SPELL_TRIGGER_ONPROC or "Chance on hit:" }) do
						if txt:sub(1, #head) == head then
							d.does[#d.does + 1] = txt
							break
						end
					end
				end
			end
		end
		return d
	end

	--- MH's verdict against what you wear, as the gear tooltip says it, plus "not better" (only when MH is sure).
	local function Verdict(id, red)
		if red or not ns.ForeverGearTipText or (ns.ForeverGearTipOn and not ns.ForeverGearTipOn()) then
			return nil
		end
		local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
		local ok, _, link = pcall(info, id)
		if not ok or type(link) ~= "string" then
			return nil
		end
		local okT, text, _, _, _, _, _, side, spellsLost, enchCost, notBetter = pcall(ns.ForeverGearTipText, link)
		if not okT then
			return nil
		elseif text then
			return text, 0.37, 1, 0.33
		elseif spellsLost then
			return "MH: " .. spellsLost, 1, 0.6, 0.25
		elseif enchCost then
			return enchCost, 0.62, 0.62, 0.62
		elseif side then
			return side, 1, 0.82, 0.3
		end
		return notBetter, 0.62, 0.62, 0.62, true
	end

	local function AddItem(id)
		Ask(id)
		local name = ItemName(id, "")
		local quality
		if C_Item and C_Item.GetItemQualityByID then
			local ok, q = pcall(C_Item.GetItemQualityByID, id)
			quality = ok and q or nil
		end
		local color = quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
		local icon = ItemIcon(id)
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine((icon and ("|T" .. icon .. ":20:20|t ") or "") .. (name ~= "" and name or RETRIEVING_ITEM_INFO or "…"),
			color and color.r or 1, color and color.g or 1, color and color.b or 1, true)
		local d = Describe(id)
		if d then
			if #d.stats > 0 then
				GameTooltip:AddLine(table.concat(d.stats, " · "), 1, 1, 1, true)
			end
			for _, txt in ipairs(d.does) do
				GameTooltip:AddLine(txt, 0.5, 0.9, 0.5, true)
			end
			for _, txt in ipairs(d.red) do
				GameTooltip:AddLine(txt, 1, 0.13, 0.13, true)
			end
		end
		local text, r, g, b = Verdict(id, d and #d.red > 0)
		if text then
			GameTooltip:AddLine(text, r, g, b, true)
		end
	end

	--- The tooltip on the card's picture. One item or spell = the game's own tooltip (for gear with what you wear beside
	--- it); more = each of them with its numbers and MH's verdict.
	function ns.ForeverCQRewardTip(owner, rw)
		if not (GameTooltip and rw) then
			return
		end
		GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
		if rw.spell or #rw.ids == 1 then
			local id = rw.spell or rw.ids[1]
			local set = rw.spell and GameTooltip.SetSpellByID or GameTooltip.SetItemByID
			local ok = pcall(set, GameTooltip, id)
			if not ok or (GameTooltip:NumLines() or 0) == 0 then
				local name = rw.spell and SpellName(id) or ItemName(id, RETRIEVING_ITEM_INFO)
				GameTooltip:SetText(name, 1, 0.82, 0, 1, true)
			end
			if not rw.spell then
				Ask(id)
				local d = Describe(id)
				local text, r, g, b, onlyHere = Verdict(id, d and #d.red > 0)
				if text and onlyHere then -- the other verdicts are on every item tooltip already (ForeverQuestHint.lua)
					GameTooltip:AddLine(text, r, g, b, true)
				end
			end
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(ns:L("FCQ_RW_ONE"), 1, 0.82, 0, true)
			GameTooltip:Show()
			if not rw.spell and GameTooltip_ShowCompareItem then
				pcall(GameTooltip_ShowCompareItem, GameTooltip)
			end
			return
		end
		GameTooltip:SetText(ns:L(rw.nChoose > 0 and not rw.unsure and "FCQ_RW_CHOOSE" or "FCQ_RW_ONE"), 1, 0.82, 0, 1, true)
		if rw.unsure then
			GameTooltip:AddLine(ns:L("FCQ_RW_UNSURE"), 0.62, 0.62, 0.62, true)
		end
		for i, id in ipairs(rw.ids) do
			if rw.nChoose > 0 and i == rw.nChoose + 1 then
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine(ns:L("FCQ_RW_ALSO"), 1, 0.82, 0, true)
			end
			AddItem(id)
		end
		GameTooltip:Show()
	end

	-- An item the client had to fetch first: draw the picture (and an open tooltip) again once it is there.
	local ev = CreateFrame("Frame")
	pcall(ev.RegisterEvent, ev, "ITEM_DATA_LOAD_RESULT")
	pcall(ev.RegisterEvent, ev, "GET_ITEM_INFO_RECEIVED")
	ev:SetScript("OnEvent", function(_, _, id)
		if asked[id] and ns.ForeverCQRewardRedraw then
			ns.ForeverCQRewardRedraw()
		end
	end)
end

local function CardData()
	-- 6 Dec 2026: an extra (Cozy Sleeping Bag) only once you switched it on (ExtraOn), never before
	local c, s = nil, nil
	if cardPrefer then
		for _, x in ipairs(MyChains()) do
			if x.key == cardPrefer then -- an extra, or the mount quest of Do this now's short version
				local st = Step(x)
				if st then
					c, s = x, st
				end
			end
		end
		if not c then
			cardPrefer = nil
		end
	end
	if not c then
		c, s = NowPick(true)
	end
	if not c then
		return nil
	end
	local p, who = s.place, nil
	if s.kind == "get" then
		-- 7 Dec 2026 (Rob: "Haal hem bij Cortello's Riddle" while the scroll itself has that name): a place where you
		-- pick up the item that starts the quest says so
		who = ns:L(p and p.pickup and "FCQ_CARD_PICKUP_FMT" or "FCQ_CARD_GET_FMT"):format(NpcName(p))
		local hidden = HiddenLine(s)
		if hidden then
			who = who .. "\n|cffffb060" .. hidden .. "|r"
		end
	elseif s.kind == "turn" then
		who = ns:L("FOV_CQ_TURN_FMT"):format(NpcName(p))
	elseif s.kind == "use" then
		who = StepWhat(s)
	else
		who = ns.ForeverCQStepWords(s)
		-- 23 Nov 2026: how far you are, on its own line in green ("Vile Familiar Head: 4/6"), live from the quest log.
		if s.progress then
			who = who .. "\n|cff7fff7f" .. s.progress .. "|r"
		end
		local salve = SalveLine(s)
		if salve then
			who = who .. "\n|cffffb060" .. salve .. "|r"
		end
		local heavy = ns.ForeverCQHeavyLine(s)
		if heavy then
			who = who .. "\n|cffffb060" .. heavy .. "|r"
		end
	end
	who = ns.ForeverCQCap(who)
	local hint = ns.ForeverCQHint(s)
	if hint then
		who = who .. "\n|cff99ccff" .. hint .. "|r"
	end
	-- 8 Dec 2026 (Rob, Shaman Call of Water: "dat ze weten dat ze gewoon terug moeten om een nieuw flesje te halen"):
	-- a one-use item (a sapta, the Symbol of Life, the Divination Scryer) used up or the fight lost -> where to get a new one.
	-- lost.help: a helper quest that needs that item first (Tiev Mordune, 1103: "Bring me a water sapta from Islen").
	if s.lost and s.lost.from then
		local l = s.lost
		local title = QuestTitle(l.q) or l.name or ("#" .. tostring(l.q))
		if l.help then
			who = who .. "\n|cffffb060" .. ns:L("FCQ_LOST_HELP_FMT"):format(NpcName(l.from), ZoneName(l.from.m), title,
				NpcName(l.help.from), QuestTitle(l.help.q) or l.help.name) .. "|r"
		else
			who = who .. "\n|cffffb060" .. ns:L("FCQ_LOST_FMT"):format(NpcName(l.from), ZoneName(l.from.m), title) .. "|r"
		end
	end
	local where = p and (ZoneName(p.m) .. UpNote(p)) or nil
	if p and p.m == MOONGLADE and Known(TELEPORT_MOONGLADE) and not InMoonglade() then
		where = where .. ns:L("FCQ_MOONGLADE_TIP")
	end
	if p and p.areas then
		where = where .. "  ·  " .. ns:L("FCQ_AREAS_FMT"):format(p.areas)
	end
	if p and p.tip then
		where = where .. "\n" .. ZoneText(p.tip, p.tipMap)
	end
	local note
	if c.note then
		note = ns:L("FCQ_CARD_NOTE")
	elseif c.general then
		note = ns:L("FCQ_CARD_GEN_FMT"):format(ChainName(c))
	elseif c.spell then
		note = ns:L("FCQ_CARD_SPELL_FMT"):format(ns.ForeverCQSpellNames(c))
	else
		note = ns:L("FCQ_CARD_FOR_FMT"):format(ChainName(c))
	end
	-- 7 Dec 2026 (Samtat's idea; Rob via Sparring: "ik volg jouw advies met betrekking tot de slaapzak" = option B): an
	-- extra's card says which quest of the chain this is, and asks to open a flight map once when MH knows none of this
	-- character's flight points yet (then the way line can only count walking, boats and teleports).
	-- 7 Dec 2026 (Rob on the sleeping bag card: "bovenaan grooter gewoon staan dat dit dus voor de cozy bag is … Dus dat
	-- plaatje moet fysiek iets anders"): an extra's card leads with its reward (big, with the reward's icon); the quest
	-- and "Quest N of M" go small above it; the "reward: …" line at the bottom is gone.
	-- 7 Dec 2026: every card says "Quest N of M" now, not only an extra's (StepLineOf; it used to match s.q against e.alt,
	-- which is a list, so an alternative quest never matched).
	local stepLine = StepLineOf(c)
	local reward, rewardIcon
	if c.optIn then
		reward = ChainName(c)
		rewardIcon = c.icon
		if c.nameItem then
			local getIcon = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
			if getIcon then
				local ok, tex = pcall(getIcon, c.nameItem)
				rewardIcon = ok and tex or rewardIcon
			end
		end
		note = ""
		if ns.ForeverTaxiLearnedCount and ns.ForeverTaxiLearnedCount() == 0 then
			note = ns:L("FCQ_CARD_OPEN_TAXI")
		end
	end
	local at = p and (p.static or p)
	local rw, rwWhy = ns.ForeverCQReward(c) -- 1 Jan 2027: the picture on the card and its tooltip
	return {
		key = c.key, rw = rw, rwWhy = rwWhy,
		-- Which step this is, whatever the words say (a name or an item that loads late is not a new step).
		id = table.concat({ c.key, tostring(s.q), s.kind, tostring(s.textKey), p and tostring(p.m) or "-",
			at and tostring(at.x) or "-", at and tostring(at.y) or "-" }, "|"),
		level = c.level,
		title = QuestTitle(s.q) or s.qname or ChainName(c),
		who = who,
		place = where,
		way = p and ns.ForeverWayLine and ns.ForeverWayLine(p.m, p.x, p.y) or nil,
		note = note,
		item = s.item, need = s.need,
		lostBtn = LostButton(s), -- 8 Dec 2026: "Get a new one" / "Back to the step"
		extra = c.optIn and c.key or nil, -- 6 Dec 2026: an opt-in extra (its own head; comes up only when asked)
		stepLine = stepLine, reward = reward, rewardIcon = rewardIcon,
	}
end

--- Tooltip for an item a step needs: the game's own item tooltip (MH's other item lines come with it), then how many you
--- have, and how many your other characters have (Syndicator, when it is installed: bags, bank, mail).
function ns.ForeverCQItemTip(owner, item, need)
	if not (GameTooltip and item) then
		return
	end
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	local okS = pcall(GameTooltip.SetItemByID, GameTooltip, item)
	if not okS or (GameTooltip:NumLines() or 0) == 0 then
		GameTooltip:SetText(ItemName(item), 1, 0.82, 0, 1, true)
	end
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine(ns.ForeverCQItemBody(item, need), 1, 1, 1, true)
	GameTooltip:Show()
end

--- MH's lines under that tooltip, one string (also for the overview's hover: S.Tip with tipLink + tipBody).
function ns.ForeverCQItemBody(item, need)
	local out = {}
	local have = ItemCount(item)
	if need then
		out[#out + 1] = (have >= need and "|cff7fff7f" or "|cffffd100") .. ns:L("FCQ_TIP_HAVE_FMT"):format(math.min(have, need),
			need) .. "|r"
	end
	-- 30 Dec 2026: a Self-Found character gets no mail from your other characters, so what they have is no help.
	if ns.IsSelfFound and ns.IsSelfFound() then
		return table.concat(out, "\n")
	end
	-- 26 Nov 2026 (Rob: one of his characters "is een alliance en die kan dus niks naar mij toesturen. Dus dat moet … vermelden"):
	-- EVERY character (Syndicator asked without its faction/realm filter), yours that can mail first, the others grey with
	-- why. Faction: Syndicator.API.GetCharacter(name-realm).details.faction (GEMETEN in Syndicator Initialize.lua:86);
	-- realm: realmNormalized vs yours and GetAutoCompleteRealms (connected realms). That mail does not cross factions in
	-- Forever: Rob's own words (Classic rule; AFGELEID for Forever, not tried).
	local api = rawget(_G, "Syndicator") and Syndicator.API
	if api and api.GetInventoryInfoByItemID then
		local mine, other, canMail = {}, {}, 0
		local ok, info = pcall(api.GetInventoryInfoByItemID, item, false, false)
		-- 26 Nov 2026: Syndicator names Forever characters with their surname ("Anna Example", realm "RP"; GEMETEN in Rob's
		-- Syndicator SV), and Forever's GetNormalizedRealmName is "" (GEMETEN, foreverNameProbe). So "you" = first name OR
		-- full name, and with no readable realm of our own the realm test is skipped (else every alt read "other realm").
		local me = UnitName and UnitName("player")
		local meFull = ns.KeyBlockShownName and ns.KeyBlockShownName() or me
		local myFaction = UnitFactionGroup and UnitFactionGroup("player")
		local myRealm = GetNormalizedRealmName and GetNormalizedRealmName()
		if myRealm == "" then
			myRealm = nil
		end
		local realms = {}
		if myRealm then
			realms[myRealm] = true
		end
		if myRealm and GetAutoCompleteRealms then
			local okR, list = pcall(GetAutoCompleteRealms)
			for _, r in ipairs(okR and type(list) == "table" and list or {}) do
				realms[r] = true
			end
		end
		if ok and type(info) == "table" and type(info.characters) == "table" then
			for _, c in ipairs(info.characters) do
				local n = (c.bags or 0) + (c.bank or 0) + (c.mail or 0)
				local self_ = (c.character == me or c.character == meFull) and (not myRealm or c.realmNormalized == myRealm)
				if n > 0 and not self_ and not (ns.ForeverCharIsSelfFound and ns.ForeverCharIsSelfFound(c.character)) then
					local fac
					if api.GetCharacter and c.realmNormalized then
						local okC, d = pcall(api.GetCharacter, c.character .. "-" .. c.realmNormalized)
						fac = okC and type(d) == "table" and d.details and d.details.faction or nil
					end
					if fac and myFaction and fac ~= myFaction then
						other[#other + 1] = ns:L("FCQ_TIP_ALT_FACTION_FMT"):format(c.character, n,
							(fac == "Alliance" and (FACTION_ALLIANCE or "Alliance")) or (FACTION_HORDE or "Horde"))
					elseif c.realmNormalized and next(realms) and not realms[c.realmNormalized] then
						other[#other + 1] = ns:L("FCQ_TIP_ALT_REALM_FMT"):format(c.character, n)
					else
						mine[#mine + 1] = ns:L("FCQ_TIP_ALT_MAIL_FMT"):format(c.character, n)
						canMail = canMail + n
					end
				end
			end
		end
		if #mine + #other == 0 then
			out[#out + 1] = "|cff99ccff" .. ns:L("FCQ_TIP_ALTS_NONE") .. "|r"
		else
			out[#out + 1] = "|cff99ccff" .. ns:L("FCQ_TIP_ALTS_HEAD") .. "|r"
			for _, s in ipairs(mine) do
				out[#out + 1] = "|cff99ccff  " .. s .. "|r"
			end
			for _, s in ipairs(other) do
				out[#out + 1] = "|cff808080  " .. s .. "|r"
			end
			if need and canMail > 0 then
				out[#out + 1] = "|cff99ccff" .. ns:L("FCQ_TIP_CAN_MAIL_FMT"):format(math.min(canMail, need), need) .. "|r"
			end
		end
	else
		out[#out + 1] = "|cff999999" .. ns:L("FCQ_TIP_ALTS_NOSYN") .. "|r"
	end
	return table.concat(out, "\n")
end

-- 30 Nov 2026 (klus 10): yards between two map points on one continent (nil when it cannot be measured).
local function WorldXY(m, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D and m) then
		return nil
	end
	local ok, cont, w = pcall(C_Map.GetWorldPosFromMapPos, m, CreateVector2D(x / 100, y / 100))
	if ok and type(w) == "table" then
		if w.GetXY then
			local wx, wy = w:GetXY()
			return wx, wy, cont
		end
		return w.x, w.y, cont
	end
	return nil
end
local function PlayerXY()
	local pm = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pos = pm and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(pm, "player")
	if not pos then
		return nil
	end
	local px, py = pos:GetXY()
	if not (px and py) then
		return nil
	end
	return WorldXY(pm, px * 100, py * 100)
end
local function Yards(ax, ay, ac, bx, by, bc)
	if not (ax and bx) or (ac and bc and ac ~= bc) then
		return nil
	end
	return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2)
end

local function PlaceName(p)
	return (p.npc and NpcName(p)) or (p.label and ns:L(p.label)) or ZoneName(p.m)
end

--- Point the arrow at p (name = its label). false when the waypoint could not be set.
local function PointAt(p, name, arrive)
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(p.m, p.x, p.y)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(PREFIX .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	ns.lastTarget = { mapID = p.m, x = p.x, y = p.y, name = name, via = "/mh classquest", arriveYards = arrive or 15 }
	ns._mhRouteOwner = "waypoint"
	return true
end

-- 30 Nov 2026 (klus 10): a place inside a cave or barrow (p.door): first the door, then (within 10 yd of it, or once you
-- are nearer the place than the door is) the place itself. Checked once a second; stops when another route takes the
-- arrow. ns.db.fcqDoor keeps the last decision for /mh classquest (silence rule).
-- 16 Dec 2026 (Cozy Sleeping Bag, Rob: "hij zet pijlen rechtstreeks en niet waar je door een passage erheen moet"):
-- p.doors = an ordered list of such points (a path up the hills, the dam, a cart against a wall). Each one is a door:
-- the arrow goes to the first one you are not past yet, then on. "Past" = you are nearer the place than that point is.
-- A point may carry its own label (lab, a locale key) and arrive distance (r, yards). p.door stays the one-door form.
local function DoorList(p)
	return p.doors or (p.door and { p.door }) or nil
end

--- The first door of p you are not past yet (index), or nil when you are past them all.
local function NextDoor(p, list)
	local px, py, pc = PlayerXY()
	local tx, ty, tc = WorldXY(p.m, p.x, p.y)
	local toPlace = Yards(px, py, pc, tx, ty, tc)
	if not toPlace then
		return 1 -- position unknown (other continent): start at the first door
	end
	for i = #list, 1, -1 do
		local d = list[i]
		local dx, dy, dc = WorldXY(d.m, d.x, d.y)
		local doorToPlace = Yards(dx, dy, dc, tx, ty, tc)
		local toDoor = Yards(px, py, pc, dx, dy, dc)
		if (doorToPlace and toPlace < doorToPlace) or (toDoor and toDoor <= (d.r or 10)) then
			return list[i + 1] and (i + 1) or nil
		end
	end
	return 1
end

local function DoorLabel(p, d)
	return d.lab and ns:L(d.lab) or ns:L("FCQ_ARROW_DOOR_FMT"):format(PlaceName(p))
end

--- What to do at this point (d.say), said in chat when the arrow turns to it; the card's tip says it too.
local function DoorSay(d)
	if d.say then
		print(PREFIX .. ZoneText(d.say, d.sayMap))
	end
end

local doorTicker
local function WatchDoor(p, doorTarget, list, i)
	if doorTicker then
		doorTicker:Cancel()
		doorTicker = nil
	end
	if not (C_Timer and C_Timer.NewTicker) then
		return
	end
	local tx, ty, tc = WorldXY(p.m, p.x, p.y)
	local d = list[i]
	local dx, dy, dc = WorldXY(d.m, d.x, d.y)
	doorTicker = C_Timer.NewTicker(1, function(self)
		if ns.lastTarget ~= doorTarget then -- another route (or the place itself) has the arrow
			self:Cancel()
			doorTicker = nil
			return
		end
		local px, py, pc = PlayerXY()
		local toDoor = Yards(px, py, pc, dx, dy, dc)
		local toPlace = Yards(px, py, pc, tx, ty, tc)
		local doorToPlace = Yards(dx, dy, dc, tx, ty, tc)
		if (toDoor and toDoor <= (d.r or 10)) or (toPlace and doorToPlace and toPlace < doorToPlace) then
			self:Cancel()
			doorTicker = nil
			local nxt = list[i + 1] and NextDoor(p, list)
			if nxt and nxt > i then
				if type(ns.db) == "table" then
					ns.db.fcqDoor = ("point %d of %d passed (%.0f yd from it) -> point %d"):format(i, #list, toDoor or -1, nxt)
				end
				if PointAt(list[nxt], DoorLabel(p, list[nxt]), list[nxt].r or 5) then
					DoorSay(list[nxt])
					WatchDoor(p, ns.lastTarget, list, nxt)
				end
				return
			end
			if type(ns.db) == "table" then
				ns.db.fcqDoor = ("through the door (%.0f yd from it) -> %s"):format(toDoor or -1, PlaceName(p))
			end
			PointAt(p, PlaceName(p))
		end
	end)
end

--- Route to a place of a chain and say `line` in chat. Shared by "Do this now" and the overview page (17 Nov 2026).
local function GoPlace(p, line)
	if not p then
		-- Something to collect anywhere (Earthroot): no spot to point at, the line says what to do.
		print(PREFIX .. line)
		return false
	end
	-- 30 Nov 2026 (klus 10): through the door first, unless you are already nearer the place than the door is (inside)
	-- 16 Dec 2026: or along a list of points (p.doors), the first one you are not past yet
	local list = DoorList(p)
	if list then
		local i = NextDoor(p, list)
		if type(ns.db) == "table" then
			ns.db.fcqDoor = (not i) and "already inside: straight to the place"
				or (#list > 1 and ("point %d of %d first"):format(i, #list)) or "door first"
		end
		if i then
			local d = list[i]
			if not PointAt(d, DoorLabel(p, d), d.r or 5) then
				return false
			end
			WatchDoor(p, ns.lastTarget, list, i)
			print(PREFIX .. line)
			print(PREFIX .. ns:L(p.doors and "FCQ_WAY_SAY_FMT" or "FCQ_DOOR_SAY_FMT"):format(PlaceName(p)))
			DoorSay(d)
			return true
		end
	end
	if not PointAt(p, PlaceName(p)) then
		return false
	end
	print(PREFIX .. line)
	-- 26 Nov 2026: and how you get there (the arrow follows the same plan step by step).
	local way = ns.ForeverWayLine and ns.ForeverWayLine(p.m, p.x, p.y)
	if way then
		print(PREFIX .. way)
	end
	return true
end

ns.ForeverCQGoPlace = GoPlace -- for the scratch test (door first, 30 Nov 2026)
ns.ForeverCQCardData = CardData -- for the scratch test (the "lost it?" line, 8 Dec 2026)
ns.ForeverCQTestPlace = function(k) -- same: a place by its key (P, then the Warrior/other places)
	return P[k] or WQ_P[k]
end

-- 30 Nov 2026 (klus 11, Rob: "de pijl gaat automatisch verder, maar dat is niet zo. Ik moet elke keer weer opnieuw drukken
-- op wijs de weg"): after "Show the way" the arrow FOLLOWS the chain: when the step changes (quest accepted, objective
-- done, turned in) it points at the new step by itself. It stops when the chains are done, when another route took the
-- arrow (ns.lastTarget from someone else), or when the new step has no place. The arrow rules (CLAUDE.md): we never
-- decide on ns.lastTarget alone being nil (the arrow releases it on arrival, and that is normal here); only a target of
-- ANOTHER route ends the follow. ns.db.fcqFollow = the last decision, for /mh classquest.
local follow -- { id = step id } while following
local function StepId(c, s)
	local p = s and s.place
	-- 30 Nov 2026 (release check A2): an area step's nearest spot moves with you; the fixed spot keeps the id the same,
	-- as the card does (p.static), so following does not reset the arrow and repeat the chat line after every fight
	p = p and (p.static or p)
	return ("%s:%s:%s:%s"):format(tostring(c and (c.key or c.nameKey)), tostring(s and s.q), tostring(s and s.kind),
		p and (tostring(p.m) .. "," .. tostring(p.x) .. "," .. tostring(p.y)) or "-")
end
local function FollowWhy(t)
	if type(ns.db) == "table" then
		ns.db.fcqFollow = t
	end
end

--- The arrow to the current step. key (30 Dec 2026): that chain when it can be done now ("Learn: Summon Felsteed" in the
--- short Do this now), else the usual pick. @return ok, the key of the chain that was asked for and found
function ns.ForeverClassQuestGo(key)
	-- 6 Dec 2026: with the extras you switched on (the card's button); a class chain still comes first
	local c, s, own = nil, nil, nil
	if key then
		local level = UnitLevel and UnitLevel("player") or 1
		for _, x in ipairs(MyChains()) do
			if not own and x.key == key and not NowSkip(x, level) then
				local st = Step(x)
				if st then
					c, s, own = x, st, key
				end
			end
		end
	end
	if not c then
		c, s = NowPick(true)
	end
	if not s then
		follow = nil
		print(PREFIX .. (ns.ForeverCQAllOff() and ns.ForeverCQSkipSay() or ns:L("FCQ_NOTHING")))
		return false
	end
	local ok = GoPlace(s.place, StepText(c, s))
	-- 8 Dec 2026: an extra you chose here (its card's Show the way) is followed as its own chain, like Help me with this
	follow = ok and { id = StepId(c, s), chain = (c.optIn or own) and c or nil } or nil
	FollowWhy(ok and ("following from " .. follow.id) or "not following: the arrow could not be set")
	return ok, own
end

--- Called after quest events: move the arrow on when the step changed (klus 11).
local function FollowStep()
	if not follow then
		return
	end
	local lt = ns.lastTarget
	if lt and lt.via ~= "/mh classquest" then
		follow = nil
		FollowWhy("stopped: another route took the arrow (" .. tostring(lt.via) .. ")")
		return
	end
	-- release check 2 N2: a chain picked by its own "Show the way" is followed by its own steps
	-- 8 Dec 2026 (Rob, Shaman, right after handing in Call of Water: "in één keer krijg ik Route Burnout Remains"): moving
	-- on by itself picks class chains only. NowPick(true) let a switched-on extra (sleeping bag, ON for his Shaman since
	-- he pressed Help me with this there, GEMETEN in his SavedVariables fcqExtrasChar) take the arrow by itself, against
	-- Rob's choice of 6 Dec ("never picked by the arrow by itself"). An extra you chose is followed through follow.chain.
	local c, s = NowPick()
	if follow.chain then
		c = follow.chain
		s = Step(c)
		if not s then
			c = nil
		end
	end
	if not c then
		follow = nil
		FollowWhy("stopped: no class quest step left")
		if lt and lt.via == "/mh classquest" then
			ns.lastTarget = nil
			if ns._mhRouteOwner == "waypoint" then
				ns._mhRouteOwner = nil
			end
		end
		return
	end
	local id = StepId(c, s)
	if id == follow.id then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		FollowWhy("waiting: in combat (next step " .. id .. ")")
		return -- the next event after the fight tries again
	end
	if not s.place then
		follow = nil
		FollowWhy("stopped: the next step has no place (" .. id .. ")")
		print(PREFIX .. StepText(c, s))
		return
	end
	follow.id = id
	FollowWhy("moved on to " .. id)
	GoPlace(s.place, StepText(c, s))
end
ns.ForeverCQFollowStep = FollowStep -- for the scratch test

--- /mh classquest [go]: per chain and quest what the client says, and the step MH picks (silence rule).
function ns.ForeverClassQuestSlash(arg)
	if (arg or ""):lower() == "go" then
		ns.ForeverClassQuestGo()
		return
	end
	local chains = MyChains()
	print(PREFIX .. ("class quests: %d chain(s) for your class and faction; level %s"):format(#chains,
		tostring(UnitLevel and UnitLevel("player"))))
	print("  " .. ns.ForeverCQAllOffLine())
	local level = UnitLevel and UnitLevel("player") or 1
	-- 7 Dec 2026: an extra left out for this race on purpose says so (silence rule)
	local notShown = MOUNT_NOT_SHOWN[RaceToken() or ""]
	if notShown then
		print("  " .. notShown)
	end
	for _, c in ipairs(chains) do
		local s, why = Step(c)
		local skip = NowSkip(c, level)
		print(("  %s (level %d, spell %s known: %s): %s%s"):format(ChainName(c), c.level, tostring(c.spell),
			c.spell and tostring(Known(c.spell)) or "-", s and (s.kind .. " quest " .. s.q) or why,
			skip and (" — not in Do this now: " .. skip) or ""))
		if s then
			local rw, rwWhy = ns.ForeverCQReward(c) -- 1 Jan 2027: the card's picture, or why it stays the class picture
			local icons, iconWhy = ns.ForeverCQRewardIcons(rw)
			print(("    picture on the card: %s (%s)"):format(icons and "the reward" or "your class", rwWhy or iconWhy))
			if s.kind == "do" then
				local heavy, heavyWhy = ns.ForeverCQHeavyLine(s)
				print(("    too-strong line: %s (%s)"):format(heavy and "SHOWN" or "not shown", heavyWhy))
			end
		end
		if s and s.place and s.place.src then
			print(("    place of %s from: %s"):format(NpcName(s.place), s.place.src))
		end
		-- 27 Dec 2026: the "no ! above the giver" line, its reason and the raw answers
		if s and s.kind == "get" then
			local hidden, hiddenWhy = HiddenLine(s)
			print(("    no-! tip: %s (%s)"):format(hidden and "SHOWN" or "not shown", hiddenWhy))
			print("      " .. ns.ForeverCQHiddenRaw(s.q))
		end
		-- 6 Dec 2026 (Cozy Sleeping Bag): what the sources do not agree on, said here instead of guessed
		if c.general then
			local on, onWhy = ExtraOn(c)
			print(("    extra switched on for this character: %s (%s); never in Do this now"):format(tostring(on), onWhy))
			print(("    for every class; reward item %d in your bags: %s; fireworks: %s"):format(c.doneItem or 0,
				tostring(c.doneItem and HaveItem(c.doneItem)), tostring(ns._fcqGeneralFireworks or "last quest not handed in this session")))
			-- 7 Dec 2026: per extra (c.unsure), no longer only the sleeping bag's
			for _, u in ipairs(c.unsure or {}) do
				print("    NOT SURE: " .. u)
			end
		end
		for _, e in ipairs(c.quests) do
			local q = LogQuest(e) or e.q
			local objs = {}
			for n, o in ipairs(e.objs or {}) do
				objs[#objs + 1] = ("%d=%s"):format(n, tostring(ObjFinished(q, o)))
			end
			print(("    quest %d%s: done %s, in log %s, complete %s%s"):format(q, e.alt and " (or alt)" or "",
				tostring(AnyDone(e)), tostring(LogQuest(e) ~= nil), tostring(ObjDone(q)),
				#objs > 0 and (", steps " .. table.concat(objs, " ")) or ""))
		end
	end
	-- 2 Jan 2027: the trainer rows on the Class quests page (no quest, never counted)
	for _, t in ipairs(ns.ForeverCQTrainerRows()) do
		print(("  trainer row: %s (level %d, spell %d known: %s), no quest, only on the Class quests page and How you play")
			:format(t.chain, t.level, t.spell, tostring(t.state == "done")))
	end
	local line = ns.ForeverClassQuestNow()
	print("  line in Do this now: " .. (line or "none"))
	-- 30 Nov 2026 (klus 10): the last door decision (a place inside a cave: door first, then the place)
	print("  door: " .. tostring(type(ns.db) == "table" and ns.db.fcqDoor or "no door step yet"))
	-- 8 Dec 2026: the "get a new one" decision (LostStep / LostButton) and what is pressed for this character
	local pressed = {}
	for k, v in pairs(LostStore()) do
		if v then
			pressed[#pressed + 1] = tostring(k)
		end
	end
	print(("  get a new one: %s; pressed for: %s"):format(lostWhy, #pressed > 0 and table.concat(pressed, ", ") or "nothing"))
	-- 30 Nov 2026 (klus 11): does the arrow follow the chain, and why not
	print("  follow: " .. tostring(type(ns.db) == "table" and ns.db.fcqFollow or "never started (press Show the way)"))
	-- 8 Dec 2026: which extras are switched on for THIS character, and why (the arrow only follows one you chose)
	local extras = {}
	for _, c in ipairs(chains) do
		if c.optIn then
			local on, why = ExtraOn(c)
			extras[#extras + 1] = ("%s %s (%s)"):format(tostring(c.key), on and "ON" or "off", why)
		end
	end
	print("  extras here: " .. (#extras > 0 and table.concat(extras, "; ") or "none for this character")
		.. ". The arrow moves on by itself to class chains only; an extra only after its Help me with this or Show the way.")
	if ns.ForeverCQWindowLine then
		print("  " .. ns.ForeverCQWindowLine())
	end
end

--- 17 Nov 2026 (overview card + Class quests page): every class quest of this character as data, in table order:
--- { { chain, level, state = "done"|"now"|"later", spell, kind, npc, what, zone, x, y, go }, … }; empty when the class
--- has none. "now" = the current step; "later" = who starts it and where (the first quest's giver, kind "get").
--- go = a function that sets the arrow there (nil without a place).
function ns.ForeverClassQuestList()
	local out = {}
	local level = UnitLevel and UnitLevel("player") or 1
	local chains = {}
	for _, c in ipairs(MyChains()) do
		if Listed(c, level) then
			chains[#chains + 1] = c
		end
	end
	for _, c in ipairs(chains) do
		local s = Step(c)
		local e = { chain = ChainName(c), level = c.level, spell = c.spell, key = c.key, low = c.low,
			state = (not s and "done") or (not Ready(c, level) and "later") or "now" }
		-- 30 Nov 2026 (Shaman check N7/N8): the chain key ("air") and where the chain STARTS, in the client's own names,
		-- for the trainer's totem note and the order panel (the Air chain has no spell).
		local p1 = LivePlace(c.quests[1] and c.quests[1].from)
		if p1 and p1.npc then
			e.startAt = ("%s, %s"):format(NpcName(p1), ZoneName(p1.m))
		end
		-- Same parts as ForeverClassQuestNowParts: kind, npc, and `what` only for a step that is not "go to someone"
		-- (the place is its own line on the page, so it is not in the sentence).
		local p
		if e.state == "now" then
			p = s.place
			e.kind = s.kind
			e.hidden = HiddenLine(s)
			e.heavy, e.hint = ns.ForeverCQHeavyLine(s), ns.ForeverCQHint(s)
			-- 1 Jan 2027: put away with "Not now": the page's button puts it back
			if ns.ForeverCQParked(c.key) then
				e.parked = true
				e.back = function()
					return ns.ForeverCQPark(c.key, false)
				end
			end
			-- 19 Nov 2026 (tooltips, Rob: "Op beide vragen ja"): the quest of this step and the item a "use" step names, so
			-- the page can show the game's own tooltips for them.
			e.quest = s.q
			e.item = s.kind == "use" and s.item or nil
			if s.kind == "do" or s.kind == "wait" then
				e.what = ns.ForeverCQCap(ns.ForeverCQStepWords(s, true)) -- no counter on that page
			elseif s.kind == "use" then
				e.what = ns.ForeverCQCap(StepWhat(s))
			end
			local line = StepText(c, s)
			e.go = function()
				-- 30 Nov 2026 (release check B2): the step "Do this now" picks follows the chain from here too (the order
				-- panel's and the overview's "Show the way"), as the card does (klus 11)
				local nc = NowPick()
				if nc == c and ns.ForeverClassQuestGo then
					return ns.ForeverClassQuestGo()
				end
				-- release check 2 N2: another chain (the Cat Form row while an older chain is open) is followed too
				local ok = GoPlace(p, line)
				follow = ok and { id = StepId(c, s), chain = c } or nil
				FollowWhy(ok and ("following " .. tostring(c.key) .. " from " .. follow.id) or "not following")
				return ok
			end
		elseif e.state == "later" then
			p = LivePlace(c.quests[1] and c.quests[1].from)
			e.quest = c.quests[1] and c.quests[1].q
			if p then
				e.kind = "get"
				local line = ("%s: %s"):format(e.chain, ns:L("FCQ_ST_LATER_FMT"):format(NpcName(p), ZoneName(p.m)))
				e.go = function()
					return GoPlace(p, line)
				end
			end
		end
		if p then
			e.npc = p.npc and NpcName(p) or nil
			e.zone, e.x, e.y = ZoneName(p.m), p.x, p.y
		end
		-- 1 Jan 2027: all class quests off: still readable, but no arrow, no warning and no "now" (the page's switch)
		if e.state ~= "done" and ns.ForeverCQAllOff() then
			e.off = true
			e.go, e.hidden, e.heavy, e.hint = nil, nil, nil, nil
		end
		out[#out + 1] = e
	end
	return out
end

--------------------------------------------------------------------------------
-- The Extras page (6 Dec 2026). Rob via Sparring, letterlijk: "We moeten iets anders vinden op de extra's, zoals de
-- sleeping bag, zodat dat ergens een soort iets apart wordt. Want hierbij, 'doe dit nu', wordt het een beetje verplicht,
-- en dat klopt niet. Mensen moeten ook verteld worden: hé, je kan een sleeping bag krijgen, je moet dan dit en zus en
-- zo doen" → "Ik kies voor optie A". Every optional chain of CHAINS.ALL for your faction, with what you get and what to
-- do; "Help me with this" switches it on for this character (ExtraDB) and points the arrow at its step.
--------------------------------------------------------------------------------
local function ExtraBody(c)
	if not c.extraBody then
		return ""
	end
	-- 7 Dec 2026 (the bags and the first mount): an extra with its own words passes its own values. The chain tables sit
	-- above these helpers, so they get them handed in.
	if c.bodyArgs then
		local ok, s = pcall(function()
			return ns:L(c.extraBody):format(c.bodyArgs(c, { Zone = ZoneName, Chain = ChainName, Item = ItemName,
				Spell = SpellName, Npc = NpcName }))
		end)
		return ok and s or ""
	end
	local e1 = c.quests[1]
	local function zone(p)
		return p and ZoneName(p.m) or "?"
	end
	-- FCQ_SB_BODY: item, Well-Rested (client names), level, start zone, then the three zones after it
	return ns:L(c.extraBody):format(ChainName(c), SpellName(429959), c.level, zone(e1 and e1.from),
		zone(c.quests[2] and c.quests[2].to), zone(c.quests[4] and c.quests[4].to), zone(c.quests[5] and c.quests[5].to))
end

--- @return { { key, title, body, state, done, on, label, go }, … } for this character
function ns.ForeverExtrasList()
	local out = {}
	local level = UnitLevel and UnitLevel("player") or 1
	for _, c in ipairs(MyChains()) do
		if c.optIn then
			local s, why = Step(c)
			local on = ExtraOn(c)
			local e = { key = c.key, title = ChainName(c), body = ExtraBody(c), on = on, done = s == nil }
			if not s then
				e.state = ns:L("FCQ_EXTRA_DONE")
			elseif on then
				e.state = ns:L("FCQ_EXTRA_ST_ON_FMT"):format(StepWhat(s))
				e.label = ns:L("FCQ_EXTRA_GO")
			else
				e.state = level < c.level and ns:L("FCQ_EXTRA_ST_LATER_FMT"):format(c.level) or ns:L("FCQ_EXTRA_ST_OFF")
				e.label = ns:L("FCQ_EXTRA_HELP")
			end
			e.why = why
			if s then
				e.go = function()
					return ns.ForeverExtraStart(c.key)
				end
			end
			out[#out + 1] = e
		end
	end
	-- 14 Dec 2026 (idee 8): library books are for every class; one row with your count, no button.
	if ns.ForeverLibraryRow then
		local ok, row = pcall(ns.ForeverLibraryRow)
		if ok and row then
			out[#out + 1] = row
		end
	end
	return out
end

--- Spells players look for between the class quests, while the trainer teaches them (2 Jan 2027, Rob missed Travel Form
--- between Cat Form (20) and Torwa (50): "Ja, laat die regels maar toe voegen"). On purpose NOT in CHAINS and not in
--- ns.ForeverClassQuestList: so they are never in Do this now, on the card, in a count, in Not now or in the skip switch.
--- Only the Class quests page and How you play draw them. GEMETEN: levels in SpellLevels 1.60.1.71619; trainer spells:
--- docs/FOREVER_DRUID_SPELLS_2026-11-05.md.
--- @return { { chain, level, spell, trainer = true, state = "done"|"trainer" }, … } in level order
do
	local TRAINER_ROWS = { DRUID = { { level = 30, spell = 783 }, { level = 40, spell = 9634 } } } -- Travel, Dire Bear Form

	function ns.ForeverCQTrainerRows()
		local out = {}
		for _, t in ipairs(TRAINER_ROWS[select(2, UnitClass("player")) or ""] or {}) do
			out[#out + 1] = { chain = SpellName(t.spell), level = t.level, spell = t.spell, trainer = true,
				state = Known(t.spell) and "done" or "trainer" }
		end
		return out
	end
end

--- For "How you play": every class quest of this character, with where it stands. nil when the class has none.
function ns.ForeverClassQuestOverview()
	local chains = MyChains()
	if #chains == 0 then
		return nil
	end
	local level = UnitLevel and UnitLevel("player") or 1
	local lines = { ns:L("FCQ_HOWTO_INTRO") }
	local listed = {}
	for _, c in ipairs(chains) do
		if Listed(c, level) then
			listed[#listed + 1] = c
		end
	end
	if #listed == 0 then
		return nil
	end
	if ns.ForeverCQAllOff() then
		return ns.ForeverCQSkipSay()
	end
	-- 2 Jan 2027: the trainer's spells in between, after the quests of the same level (`listed` is in level order)
	local trainer, nextT = ns.ForeverCQTrainerRows(), 1
	local function TrainerLines(below)
		while trainer[nextT] and trainer[nextT].level < below do
			local t = trainer[nextT]
			lines[#lines + 1] = ("- **%d: %s**. %s"):format(t.level, t.chain,
				t.state == "done" and ns:L("FCQ_ST_DONE") or (ns:L("FCQ_TRAINER_ROW") .. "."))
			nextT = nextT + 1
		end
	end
	for _, c in ipairs(listed) do
		TrainerLines(c.level)
		local s = Step(c)
		local state
		if not s then
			state = ns:L("FCQ_ST_DONE")
		elseif not Ready(c, level) then
			local first = c.quests[1].from
			state = ns:L("FCQ_ST_LATER_FMT"):format(NpcName(first), ZoneName(first.m))
		else
			state = ns:L("FCQ_ST_NOW_FMT"):format(StepWhat(s))
		end
		lines[#lines + 1] = ("- **%d: %s**. %s"):format(c.level, ChainName(c), state)
	end
	TrainerLines(math.huge)
	lines[#lines + 1] = ns:L("FCQ_HOWTO_BTN")
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- A small window with only the class quest step you are on (Rob, 19 Nov 2026, doing the mage quest: "ik moet heel goed
-- lezen in Do This Now wat ik precies moet doen. En, ja, het valt een beetje weg. Kunnen we misschien de optie maken
-- dat we een extra venstertje krijgen wat we los kunnen plaatsen. Al dan niet met een aan- en uitknop in onze
-- settings." → "Doe het nu maar."). Since 22 Nov 2026 a card (Rob via sparring: "b"): class icon (since 1 Jan 2027
-- the picture of the reward, with its tooltip) and border in the class colour, the quest's own name, who, where, what the step is for, and Show the way.
-- It follows the step by itself; no step = hidden. Movable (place remembered), Shift+scroll = size; since 7 Dec 2026 it
-- only comes UP for a new step (or Show the way), so the cross and Escape both hide it until the next step. Switch in Quiet helpers, on by default: ns.db.foreverCQWindow ~= false.
-- Silence rule: /mh classquest prints whether it shows and why.
--------------------------------------------------------------------------------
local CQW_W, CQW_ICON, CQW_LEFT = 340, 40, 62
local cqw
local cqwWhy = "not looked yet"
local cqwClosedFor -- the id of the step the player closed the window on
-- 6 Dec 2026 (Rob: "ineens stond hij weer in beeld"): an extra's card only comes UP after "Help me with this" or when
-- you take or hand in one of its quests yourself (extraWake = why); never on login, a zone or a quest-log refresh. A
-- card that is up already keeps following its steps.
local extraWake
-- 7 Dec 2026 (Rob on "the class quest cards quieter, like the sleeping bag": "Ja maar dat doen we morgen"): a class quest
-- card only comes UP for a NEW step, one this character's card has not come up for (or quietly noted) before. Login, a
-- loading screen, a zone or a quest-log refresh never bring it up; a card that is up keeps following its steps. The step
-- it last came up for is kept per character (ns.db.fcqCardSeenChar[<player GUID>]), so the cross and Escape also hold
-- after /reload. "Show the way" and switching the card on bring it up on purpose (cardWake = why).
local cardWake
local CARD_QUIET_S = 10 -- after a login or loading screen: steps are noted, the card stays down
local cardQuietUntil, cardQuietCap = 0, 0

local function CardSeenKey()
	local legacy = tostring(UnitName and UnitName("player") or "?") .. "-" .. tostring(GetRealmName and GetRealmName() or "?")
	return ns.ForeverCharKey and ns.ForeverCharKey("fcqCardSeen", legacy, nil, { copy = false }) or legacy
end

--- id given = remember it as this character's last card step; returns the remembered id (or nil)
local function CardSeen(id)
	if type(ns.db) ~= "table" then
		return nil
	end
	local all = type(ns.db.fcqCardSeenChar) == "table" and ns.db.fcqCardSeenChar or nil
	if id ~= nil then
		if not all then
			all = {}
			ns.db.fcqCardSeenChar = all
		end
		all[CardSeenKey()] = id
		return id
	end
	return all and all[CardSeenKey()] or nil
end

function ns.IsForeverCQWindowOn()
	return not (type(ns.db) == "table" and ns.db.foreverCQWindow == false)
end

local CQWUpdate -- forward
-- 8 Dec 2026: the "get a new one" button redraws the card at once (CQWUpdate is set further down)
ns.ForeverCQCardRefresh = function()
	if CQWUpdate then
		CQWUpdate()
	end
end

function ns.SetForeverCQWindow(on)
	if type(ns.db) ~= "table" then
		return
	end
	-- plain branches, not `and false or` (lint [29])
	if on then
		ns.db.foreverCQWindow = nil
		cqwClosedFor = nil
		cardWake = "you switched the card on"
	else
		ns.db.foreverCQWindow = false
	end
	CQWUpdate()
end

local function CQWBuild()
	if cqw then
		return cqw
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverClassQuestWindow", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FCQWIN_SW" }) end -- right-click: switch this off
	f:SetSize(CQW_W, 130)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local pos = type(ns.db) == "table" and ns.db.foreverCQWindowPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -220)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rp, x, y = self:GetPoint(1)
			ns.db.foreverCQWindowPos = { p, rp, x, y }
		end
	end)
	local Style = ns.ForeverStyle
	local t = Style.T()
	local r, g, b = Style.Accent()
	local _, token = UnitClass("player")
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(CQW_ICON, CQW_ICON)
	f.icon:SetPoint("TOPLEFT", 12, -12)
	if token then
		f.classIcon = "Interface\\Icons\\ClassIcon_" .. token:sub(1, 1) .. token:sub(2):lower()
		f.icon:SetTexture(f.classIcon)
	end
	local width = CQW_W - CQW_LEFT - 12
	local function line(role, size, color, w)
		local fs = Style.Text(f, role, size, color)
		fs._mhSkinned = true -- its own font and colour: the window skin leaves it alone
		fs:SetJustifyV("TOP")
		fs:SetWidth(w or width)
		return fs
	end
	f.head = line("head2", 13, { r, g, b }, width - 20) -- free of the cross
	f.title = line("head2", 19, t.gold)
	f.who = line("text", 15, t.text)
	-- Mouse on what to do: the item's tooltip when the step needs an item (Earthroot), with who has it.
	f.whoHover = CreateFrame("Frame", nil, f)
	f.whoHover:SetAllPoints(f.who)
	f.whoHover:SetScript("OnEnter", function(self)
		if f.item and ns.ForeverCQItemTip then
			ns.ForeverCQItemTip(self, f.item, f.need)
		end
	end)
	f.whoHover:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.whoHover:RegisterForDrag("LeftButton") -- dragging from the text still moves the card
	f.whoHover:SetScript("OnDragStart", function()
		f:StartMoving()
	end)
	f.whoHover:SetScript("OnDragStop", function()
		f:GetScript("OnDragStop")(f)
	end)
	f.where = line("text", 14, t.dim)
	-- 26 Nov 2026 (Rob at the Orgrimmar zeppelin tower, arrow 4405 m to Thunder Bluff: "waarom alleen maar een pijl die
	-- kant op en niet hoe ik kom?" → "Ja, stuur maar."): how you get there, from the travel planner, under the place.
	f.way = line("text", 13, t.text, CQW_W - 24)
	f.note = line("text", 13, t.label, CQW_W - 24)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	close:HookScript("OnClick", function()
		cqwClosedFor = f.stepId or cqwClosedFor -- back with the next step
	end)
	f.go = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.go:SetSize(130, 22)
	f.go:SetPoint("BOTTOMRIGHT", -10, 10)
	f.go:SetText(ns:L("FCQ_BTN"))
	f.go:SetScript("OnClick", function()
		if not ns.ForeverCQParkNoteClose() then ns.ForeverClassQuestGo() end
	end)
	function f:Fit()
		local y = 12
		for _, row in ipairs({ { self.head, 2 }, { self.title, 4 }, { self.who, 2 }, { self.where, 0 } }) do
			local fs = row[1]
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", CQW_LEFT, -y)
			if (fs:GetText() or "") ~= "" then
				y = y + (fs:GetStringHeight() or 14) + row[2]
			end
		end
		y = math.max(y, 12 + CQW_ICON) + 10
		self.way:ClearAllPoints()
		self.way:SetPoint("TOPLEFT", 12, -y)
		if (self.way:GetText() or "") ~= "" then
			y = y + (self.way:GetStringHeight() or 13) + 6
		end
		self.note:ClearAllPoints()
		self.note:SetPoint("TOPLEFT", 12, -y)
		y = y + (self.note:GetStringHeight() or 13) + 8
		self:SetHeight(y + self:FitPark())
	end
	Style.SkinOnShow(f)
	-- After the skin: its first pass draws a gold border, its late pass (0.1 s) sets the fonts again.
	f:HookScript("OnShow", function(self)
		self:SetBackdropBorderColor(r, g, b, 1)
		self:Fit()
		C_Timer.After(0.15, function()
			if self:IsShown() then
				self:Fit()
			end
		end)
	end)
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size (every MH window), Escape closes
	end
	-- 8 Dec 2026: "Get a new one" / "Back to the step" (LostButton, LostStep). Made after the register call above, so the
	-- window check still finds that call close to CreateFrame.
	f.lostBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.lostBtn:SetSize(130, 22)
	f.lostBtn:SetPoint("BOTTOMLEFT", 10, 10)
	f.lostBtn:SetScript("OnClick", function(self)
		ns.ForeverCQLostToggle(self.key)
	end)
	f.lostBtn:Hide()
	-- 1 Jan 2027: "Not now" (ns.ForeverCQPark). Where every button stands: f:FitPark.
	f.parkBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.parkBtn:SetSize(157, 22)
	f.parkBtn:SetPoint("BOTTOMLEFT", 10, 10)
	f.parkBtn:SetScript("OnClick", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
		local n = ns._fcqParkNote
		if n and n.all then
			ns.ForeverCQSetAllOff(false, "card")
			return
		end
		ns.ForeverCQPark(n and n.key or f.chainKey, n == nil)
	end)
	f.parkBtn:SetScript("OnEnter", function(self)
		if ns._fcqParkNote or not GameTooltip then
			return
		end
		local where, miss = ns.ForeverCQParkWords(f.chainKey)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(ns:L("FCQ_PARK_BTN"), 1, 0.82, 0)
		GameTooltip:AddLine(ns:L("FCQ_PARK_TIP"), 1, 1, 1, true)
		if miss then
			GameTooltip:AddLine(miss, 1, 0.69, 0.38, true)
		end
		GameTooltip:AddLine(where, 0.8, 0.8, 0.8, true)
		GameTooltip:Show()
	end)
	f.parkBtn:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	-- 1 Jan 2027: "Skip all" next to it: every class quest off for this character (ns.ForeverCQSetAllOff). Not on an extra.
	f.skipBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.skipBtn:SetSize(157, 22)
	f.skipBtn:SetPoint("LEFT", f.parkBtn, "RIGHT", 6, 0)
	f.skipBtn:SetScript("OnClick", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
		ns.ForeverCQSetAllOff(true, "card")
	end)
	f.skipBtn:SetScript("OnEnter", function(self)
		ns.ForeverCQSkipTip(self)
	end)
	f.skipBtn:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	--- The buttons as one block with straight edges (1 Jan 2027, Rob's screenshot: "Show the way" stood askew under the other
	--- two). Show the way on top: full width, higher and marked. Under it "Get a new one" when it is there, then Not now and
	--- Skip all, equally wide (157 px: the longest words, de "Alle überspringen", fit). The "put away" note: one row, its
	--- own button and OK. Returns the height of the block with its margins.
	function f:FitPark()
		local full, gap, y = CQW_W - 20, 6, 10
		local function Place(h, one, two)
			local w = two and (full - gap) / 2 or full
			for i, b in ipairs({ one, two }) do
				b:ClearAllPoints()
				b:SetSize(w, h)
				b:SetPoint("BOTTOMLEFT", 10 + (i - 1) * (w + gap), y)
			end
			y = y + h + gap
		end
		local note = ns._fcqParkNote ~= nil
		if note then
			Place(22, self.parkBtn, self.go)
		else
			Place(22, self.parkBtn, self.skipBtn:IsShown() and self.skipBtn or nil)
			if self.lostBtn:IsShown() then
				Place(22, self.lostBtn)
			end
			if self.go:IsShown() then
				Place(28, self.go)
			end
		end
		Style.SetMarked(self.go, not note)
		return y
	end
	-- The "put away" note closed with the cross or Escape: the next quest's card waits for its next step. Not when only the
	-- whole interface was hidden (then the card itself still counts as shown).
	f:HookScript("OnHide", function(self)
		if ns._fcqParkNote and not self:IsShown() then
			ns._fcqParkNote = nil
			local ok, d = pcall(CardData)
			cqwClosedFor = ok and d and d.id or nil
		end
	end)
	-- 1 Jan 2027 (Rob): the reward's picture; more than one = small ones side by side, up to 4.
	f.icons = { f.icon }
	for i = 2, 4 do
		f.icons[i] = f:CreateTexture(nil, "ARTWORK")
		f.icons[i]:Hide()
	end
	function f:SetPictures(list)
		local n = #list
		local size = n > 1 and (CQW_ICON - 2) / 2 or CQW_ICON
		for i, tex in ipairs(self.icons) do
			tex:SetShown(i <= n)
			if i <= n then
				local x, y = 0, 0
				if n > 1 then
					x = ((i - 1) % 2) * (size + 2)
					y = i > 2 and size + 2 or 0
					if n == 2 then
						y = (CQW_ICON - size) / 2 -- two: one row, in the middle
					elseif n == 3 and i == 3 then
						x = (CQW_ICON - size) / 2
					end
				end
				tex:SetSize(size, size)
				tex:ClearAllPoints()
				tex:SetPoint("TOPLEFT", 12 + x, -12 - y)
				tex:SetTexture(list[i])
			end
		end
	end
	-- 1 Jan 2027: mouse on the picture = what you get (ns.ForeverCQRewardTip). Dragging and right-click go to the card.
	f.iconHover = CreateFrame("Frame", nil, f)
	f.iconHover:SetPoint("TOPLEFT", 12, -12)
	f.iconHover:SetSize(CQW_ICON, CQW_ICON)
	f.iconHover:SetScript("OnEnter", function(self)
		ns.ForeverCQRewardTip(self, f.rw)
	end)
	f.iconHover:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.iconHover:RegisterForDrag("LeftButton")
	f.iconHover:SetScript("OnDragStart", function()
		f:StartMoving()
	end)
	f.iconHover:SetScript("OnDragStop", function()
		f:GetScript("OnDragStop")(f)
	end)
	f.iconHover:SetScript("OnMouseUp", function(_, button)
		local up = f:GetScript("OnMouseUp")
		if up then
			up(f, button)
		end
	end)
	-- Only the cross keeps it away for this step. Escape (which closes every MH window at once, also when you only
	-- wanted to close the map) hides it until the next quest update brings it back.
	f:Hide()
	cqw = f
	return f
end

local function CQWHide(why)
	cqwWhy = why
	if cqw and cqw:IsShown() then
		cqw:Hide()
	end
end

--- The picture(s) on the card; returns what it shows, for /mh classquest.
function ns.ForeverCQRewardDraw(f)
	local icons, why = ns.ForeverCQRewardIcons(f.rw)
	if not icons then
		icons = { f.extraIcon or f.classIcon }
		why = "your class or the extra's own (" .. tostring(f.rwWhy or why) .. ")"
	end
	f:SetPictures(icons)
	f.iconHover:EnableMouse(f.rw ~= nil)
	return why
end

--- An item the client fetched: picture and open tooltip again.
function ns.ForeverCQRewardRedraw()
	if cqw and cqw:IsShown() and cqw.rw then
		ns.ForeverCQRewardDraw(cqw)
		if GameTooltip and GameTooltip.IsOwned and GameTooltip:IsOwned(cqw.iconHover) and GameTooltip:IsShown() then
			ns.ForeverCQRewardTip(cqw.iconHover, cqw.rw)
		end
	end
end

CQWUpdate = function()
	if not ns.IsForeverCQWindowOn() then
		ns._fcqParkNote = nil
		return CQWHide("switched off (Quiet helpers)")
	end
	if ns._fcqParkNote then
		return ns.ForeverCQParkNoteDraw()
	end
	-- 6 Dec 2026 (Samtat on Discord, Rob: "doe maar A"): a level-up in a fight or an instance does not bring the card UP;
	-- it comes once you are out of both (Calm.lua). A card that is up already stays.
	if ns._fcqLevelHold and not (cqw and cqw:IsShown()) then
		return CQWHide("a level-up came in a fight or an instance: the card comes once you are out of both (/mh calm)")
	end
	local ok, d = pcall(CardData)
	if not ok or not d then
		if ok and ns.ForeverCQAllOff() then
			return CQWHide("YOU switched all class quests off for this character (on again: overview, Class quests)")
		end
		return CQWHide(ok and "no class quest step right now" or ("error: " .. tostring(d)))
	end
	if cqwClosedFor == d.id then
		return CQWHide("you closed it on this step; it comes back with the next one")
	end
	if d.extra then
		local up = cqw and cqw:IsShown() and cqw.extraKey == d.extra
		if not up and not extraWake then
			return CQWHide("an extra (" .. d.extra .. "): its card only comes up after Help me with this, or when you"
				.. " take or hand in one of its quests yourself")
		end
	end
	-- 7 Dec 2026: only a NEW step brings the card up (see cardWake above)
	if not (cqw and cqw:IsShown()) and not extraWake and not cardWake then
		local now = GetTime and GetTime() or 0
		if now < cardQuietUntil then
			CardSeen(d.id)
			return CQWHide("just logged in or after a loading screen: this step noted quietly; the card comes with the next"
				.. " step, or press Show the way")
		end
		if CardSeen() == d.id then
			return CQWHide("its card came up for this step before (or it was noted at login); it comes with the next step,"
				.. " or press Show the way")
		end
		if ns.IsCalm and ns.WhenCalm and not ns.IsCalm() then
			ns.WhenCalm("classquest new step", CQWUpdate, "class quest card (new step)")
			return CQWHide("a new step, in a fight or an instance: the card comes once you are out of both (/mh calm)")
		end
	end
	extraWake = nil
	cardWake = nil
	cqwClosedFor = nil
	CardSeen(d.id)
	local f = CQWBuild()
	f.extraKey = d.extra
	-- The class name as the client says it; capitals only for plain ASCII (the small-caps font does the rest).
	-- 6 Dec 2026: an extra is for every class, so "Extra · from level 14" instead of "Shaman · level 14" (Sparring)
	local head = d.extra and ns:L("FCQ_CARD_EXTRA_HEAD_FMT"):format(d.level)
		or ("%s · %s"):format((UnitClass("player")) or "", ns:L("FOV_LEVEL_FMT"):format(d.level))
	-- 7 Dec 2026 (Rob: how many steps): a class quest card puts "Quest N of M" in front of its head, as an extra's card
	-- does (same key, same line); nothing when the chain cannot be counted honestly (StepLineOf)
	if not d.extra and d.stepLine then
		head = d.stepLine .. " · " .. head
	end
	-- 12 Dec 2026 (checkup F9): ns.UTF8Upper also does accents and Cyrillic, so the "ASCII only" guard is gone.
	head = ns.UTF8Upper(head)
	local title = d.title
	-- 7 Dec 2026: an extra leads with its reward and its icon; the quest name and "Quest N of M" sit small above it
	if d.extra and d.reward then
		head = (d.stepLine and (d.stepLine .. " · ") or "") .. (d.title or "")
		title = d.reward
	end
	f.rw, f.rwWhy, f.extraIcon = d.rw, d.rwWhy, d.extra and d.rewardIcon or nil
	local picture = ns.ForeverCQRewardDraw(f)
	f.head:SetText(head)
	f.title:SetText(title)
	f.who:SetText(d.who)
	f.item, f.need = d.item, d.need
	f.whoHover:EnableMouse(d.item ~= nil) -- only then: elsewhere the card stays draggable
	f.where:SetText(d.place or "")
	f.way:SetText(d.way or "")
	f.note:SetText(d.note)
	f.go:SetShown(d.place ~= nil)
	f.go:SetText(ns:L("FCQ_BTN"))
	f.chainKey = d.key
	f.parkBtn:SetText(ns:L("FCQ_PARK_BTN"))
	f.skipBtn:SetText(ns:L("FCQ_SKIP_BTN"))
	f.skipBtn:SetShown(not d.extra)
	if d.lostBtn then
		f.lostBtn.key = d.lostBtn.key
		f.lostBtn:SetText(ns:L(d.lostBtn.on and "FCQ_LOST_BACK_BTN" or "FCQ_LOST_BTN"))
		f.lostBtn:Show()
	else
		f.lostBtn.key = nil
		f.lostBtn:Hide()
	end
	f.stepId = d.id
	f:Fit()
	f:Show()
	cqwWhy = "shown: " .. d.title .. "; way: " .. tostring(d.way or "none") .. "; picture: " .. picture
end

do
	local pending = false
	local function Soon()
		if pending then
			return
		end
		pending = true
		C_Timer.After(0.5, function()
			pending = false
			CQWUpdate()
			pcall(FollowStep) -- 30 Nov 2026 (klus 11): the arrow follows the chain
		end)
	end
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN",
		"PLAYER_LEVEL_UP", "SPELLS_CHANGED", "BAG_UPDATE_DELAYED", "QUEST_DATA_LOAD_RESULT",
		"MINIMAP_UPDATE_TRACKING", -- 27 Dec 2026: low-level quests switched on = the no-! tip goes away
		-- 26 Nov 2026: the way-there line depends on where you stand, a new zone can change it.
		"ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED", "TAXIMAP_CLOSED",
		-- 30 Nov 2026 (klus 11): a step that changed during a fight is followed after it
		"PLAYER_REGEN_ENABLED" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function(_, event, questID, arg2)
		-- 7 Dec 2026: a login or loading screen notes the step quietly; while the quest log is still filling in, a few
		-- seconds more (never past 30 s), so a step that only settles late does not count as new
		if event == "PLAYER_ENTERING_WORLD" and GetTime then
			cardQuietUntil, cardQuietCap = GetTime() + CARD_QUIET_S, GetTime() + 30
		elseif event == "QUEST_LOG_UPDATE" and GetTime and GetTime() < cardQuietUntil then
			cardQuietUntil = math.min(math.max(cardQuietUntil, GetTime() + 3), cardQuietCap)
		end
		if event == "PLAYER_LEVEL_UP" and ns.IsCalm and ns.WhenCalm and not ns.IsCalm() then
			ns._fcqLevelHold = true
			ns.WhenCalm("classquest card", function()
				ns._fcqLevelHold = nil
				CQWUpdate()
			end, "class quest card")
		end
		-- 6 Dec 2026 (Sparring's plan for the Cozy Sleeping Bag, point 3): the last quest of a general chain handed in =
		-- fireworks, through the level-up door (its switch, its wait for the end of a fight).
		-- 6 Dec 2026: you took or handed in a quest of a switched-on extra yourself → its card may come up (after a fight
		-- or an instance, through Calm.lua). Login, zones and quest-log refreshes never wake it.
		-- QUEST_ACCEPTED: retail passes the questID first, older clients (logIndex, questID) — as ResetRoutine reads it
		local qid = event == "QUEST_ACCEPTED" and (type(arg2) == "number" and arg2 or questID) or questID
		if (event == "QUEST_ACCEPTED" or event == "QUEST_TURNED_IN") and type(qid) == "number" then
			for _, c in ipairs(MyChains()) do
				if c.optIn then
					for _, e in ipairs(c.quests) do
						if e.q == qid or e.alt == qid then
							local why = ("you %s quest %d of %s"):format(event == "QUEST_ACCEPTED" and "took" or "handed in",
								qid, tostring(c.key))
							if ns.IsCalm and ns.WhenCalm and not ns.IsCalm() then
								ns.WhenCalm("extra card", function()
									extraWake = why
									CQWUpdate()
								end, "extra card")
							else
								extraWake = why
							end
						end
					end
				end
			end
		end
		if event == "QUEST_TURNED_IN" and type(questID) == "number" then
			for _, c in ipairs(CHAINS.ALL or {}) do
				local lastQ = c.quests[#c.quests]
				if lastQ and lastQ.q == questID then
					ns._fcqGeneralFireworks = ("quest %d handed in: %s"):format(questID,
						ns.FireFireworks and "fireworks asked (see /mh fireworks)" or "no fireworks module")
					if ns.FireFireworks then
						pcall(ns.FireFireworks, ChainName(c))
					end
					break
				end
			end
		end
		Soon()
	end)
end

function ns.ForeverCQWindowLine()
	return ("small step window: %s (Quiet helpers); %s; last step it came up for: %s; follows extra: %s"):format(
		ns.IsForeverCQWindowOn() and "on" or "off", cqwWhy, tostring(CardSeen() or "none yet"),
		tostring(cardPrefer or "no (shows what Do this now points at)"))
end

--- 6 Dec 2026 (the Extras page, Rob: "optie A"): "Help me with this" switches the extra on, shows its card and follows
--- its steps with the arrow. Here at the end: it needs the card (CQWUpdate, cqwClosedFor) declared above.
function ns.ForeverExtraStart(key)
	for _, c in ipairs(MyChains()) do
		if c.optIn and c.key == key then
			local db = ExtraDB(true)
			if db then
				db[key] = true
			end
			local parked = ns.ForeverCQCharTable("fcqParkedChar", "fcqParked", false)
			if parked then
				parked[key] = nil
			end
			ns._fcqParkNote = nil
			cqwClosedFor = nil
			extraWake = "you pressed Help me with this"
			cardPrefer = key
			pcall(CQWUpdate)
			local s = Step(c)
			if not s then
				return false
			end
			local ok = GoPlace(s.place, StepText(c, s))
			follow = ok and { id = StepId(c, s), chain = c } or nil
			FollowWhy(ok and ("following extra " .. tostring(key) .. " from " .. follow.id) or "not following")
			return ok
		end
	end
	return false
end

--- 7 Dec 2026: "Show the way" (Do this now, the overview, /mh classquest go) also brings the card up on purpose: the
--- one way to get it back for a step it already came up for. Wrapped here: it needs cardWake/cqwClosedFor from above.
do
	local GoPlain = ns.ForeverClassQuestGo
	function ns.ForeverClassQuestGo(key)
		local ok, own = GoPlain(key)
		cqwClosedFor = nil
		cardPrefer = own -- the card shows what Do this now points at again
		cardWake = "you pressed Show the way"
		pcall(CQWUpdate)
		cardWake = nil
		return ok
	end
end

--------------------------------------------------------------------------------
-- 1 Jan 2027: "Not now" on the card (Sparring's advice after Rob skipped The Mage robe quest). Rob, 1 Jan: "Misschien
-- willen mensen dat soms helemaal niet doen." Hence also "Skip all" (ns.ForeverCQSetAllOff, further down).
-- The chain leaves the card, the arrow and Do this now, for this character, also with its quest in the log. The card then
-- says where to put it back (Rob: "niemand kijkt in de chat"), with Put back right there as the undo.
--------------------------------------------------------------------------------
do
	local function Find(key)
		for _, c in ipairs(MyChains()) do
			if c.key == key then
				return c
			end
		end
		return nil
	end

	--- @return where to put it back, and what you miss until then (nil when the chain teaches no spell, or you know it)
	function ns.ForeverCQParkWords(key)
		local c = Find(key)
		local where = ns:L("FCQ_PARK_WHERE_FMT"):format(ns:L(c and c.optIn and "FOV_TAB_EXTRAS" or "FOV_TAB_CQ"),
			ns:L(c and c.optIn and "FCQ_EXTRA_HELP" or "FCQ_PARK_BACK_BTN"))
		local names = c and c.spell and not Known(c.spell) and ns.ForeverCQSpellNames(c, true)
		return where, names and ns:L("FCQ_PARK_MISS_FMT"):format(names) or nil
	end

	--- Is the arrow following this chain?
	local function Follows(c)
		return follow ~= nil and (follow.chain == c or follow.id:find(c.key .. ":", 1, true) == 1)
	end

	--- Take our arrow away (only when /mh classquest set it).
	local function LetGo(why)
		follow = nil
		FollowWhy(why)
		local lt = ns.lastTarget
		if lt and lt.via == "/mh classquest" then
			ns.lastTarget = nil
			if ns._mhRouteOwner == "waypoint" then
				ns._mhRouteOwner = nil
			end
		end
	end

	--- The card, Do this now and the overview again after a choice here.
	local function Tell()
		pcall(CQWUpdate)
		cardWake = nil
		if ns.ForeverDoNowUpdate then
			pcall(ns.ForeverDoNowUpdate)
		end
		if ns.ForeverOverviewRefreshIfShown then
			ns.ForeverOverviewRefreshIfShown()
		end
	end

	--- away = true: put it away; false: put it back. @return ok
	function ns.ForeverCQPark(key, away)
		local c = Find(key)
		local db = c and ns.ForeverCQCharTable("fcqParkedChar", "fcqParked", true)
		if not db then
			return false
		end
		if away then
			db[key] = time and time() or true
			if cardPrefer == key then
				cardPrefer = nil
			end
			-- the arrow was on this chain: take it away, or it would jump to another class quest by itself
			if Follows(c) then
				LetGo("stopped: you put " .. key .. " away with Not now")
			end
			local where, miss = ns.ForeverCQParkWords(key)
			ns._fcqParkNote = { key = key, title = ChainName(c), where = where, miss = miss }
		else
			db[key] = nil
			ns._fcqParkNote = nil
			cqwClosedFor = nil
			cardWake = "you put a quest back"
			if c.optIn then
				extraWake = "you put an extra back"
			end
		end
		Tell()
		return true
	end

	--- The spells of your class quests that you do not know yet: "Bear Form (10), Growl (10), Cat Form (20)", or nil. From
	--- the chains themselves (ns.ForeverCQSpellList), not a hand-kept list. A quest line that is done is left out: it has nothing more to give.
	function ns.ForeverCQOnlyByQuest()
		local level = UnitLevel and UnitLevel("player") or 1
		local rows, seen = {}, {}
		for i, c in ipairs(MyChains()) do
			if c.spell and not seen[c.spell] and Listed(c, level) and not Known(c.spell) and Step(c) then
				seen[c.spell] = true
				for j, id in ipairs(ns.ForeverCQSpellList(c, true)) do
					rows[#rows + 1] = { l = c.level, i = i * 10 + j, t = ("%s (%d)"):format(SpellName(id), c.level) }
				end
			end
		end
		table.sort(rows, function(a, b)
			if a.l ~= b.l then
				return a.l < b.l
			end
			return a.i < b.i
		end)
		for i, r in ipairs(rows) do
			rows[i] = r.t
		end
		return #rows > 0 and ns:L("FCQ_SKIP_MISS_FMT"):format(table.concat(rows, ", ")) or nil
	end

	local function SkipWhere()
		return ns:L("FCQ_SKIP_WHERE_FMT"):format(ns:L("FOV_TAB_CQ"), ns:L("FCQ_SKIP_SW"))
	end

	--- "You switched them off" and where to switch them on again.
	function ns.ForeverCQSkipSay()
		return ns:L("FCQ_SKIP_SAY") .. " " .. SkipWhere()
	end

	--- Tooltip of "Skip all" on the card and of the switch on the Class quests page.
	function ns.ForeverCQSkipTip(owner)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
		GameTooltip:SetText(ns:L("FCQ_SKIP_SW"), 1, 0.82, 0)
		GameTooltip:AddLine(ns:L("FCQ_SKIP_TIP"), 1, 1, 1, true)
		local miss = ns.ForeverCQOnlyByQuest()
		if miss then
			GameTooltip:AddLine(miss, 1, 0.69, 0.38, true)
		end
		GameTooltip:AddLine(SkipWhere(), 0.8, 0.8, 0.8, true)
		GameTooltip:Show()
	end

	--- Every class quest off / on for this character. from = "card" (the card then says what you miss and where to switch
	--- it on again) or "page" (the page says it itself). The single "Not now" choices stay as they are.
	function ns.ForeverCQSetAllOff(off, from)
		local db = ns.ForeverCQCharTable("fcqAllOffChar", "fcqAllOff", true)
		if not db then
			return false
		end
		ns._fcqParkNote = nil
		if off then
			db.off = { at = time and time() or 0, from = from or "?" }
			local mine = follow == nil -- an arrow without a follow: a later quest's giver
			for _, c in ipairs(MyChains()) do
				if not c.general then
					if cardPrefer == c.key then
						cardPrefer = nil
					end
					mine = mine or Follows(c)
				end
			end
			if mine then
				LetGo("stopped: you switched all class quests off")
			end
			if from == "card" then
				ns._fcqParkNote = { all = true, key = "ALL class quests", head = ns:L("FOV_TAB_CQ"),
					title = ns:L("FCQ_SKIP_OFF"), where = SkipWhere(), miss = ns.ForeverCQOnlyByQuest() }
			end
		else
			db.off = nil
			cqwClosedFor = nil
			cardWake = "you switched class quests on again"
		end
		Tell()
		return true
	end

	--- For /mh classquest: on or off, by whom and where (silence rule).
	function ns.ForeverCQAllOffLine()
		local t = ns.ForeverCQCharTable("fcqAllOffChar", "fcqAllOff", false)
		local o = t and t.off
		if type(o) ~= "table" then
			return "all class quests: ON for this character (off: Skip all on the card, or the overview, Class quests)"
		end
		return ("all class quests: OFF for this character. YOU switched them off on %s, %s. On again: overview, Class quests"):format(
			o.from == "card" and "the card" or "the Class quests page",
			date and date("%Y-%m-%d %H:%M", o.at) or tostring(o.at))
	end

	--- The card as the note "put away": what, where to get it back, what you miss; OK and Put back.
	function ns.ForeverCQParkNoteDraw()
		local n = ns._fcqParkNote
		local f = CQWBuild()
		f.stepId, f.item, f.need, f.extraKey = nil, nil, nil, nil
		f.whoHover:EnableMouse(false)
		f.head:SetText(ns.UTF8Upper(n.head or ns:L("FCQ_PARK_HEAD")))
		f.title:SetText(n.title)
		f.who:SetText(n.where)
		f.where:SetText("")
		f.way:SetText("")
		f.note:SetText(n.miss or "")
		f.go:SetText(type(_G.OKAY) == "string" and _G.OKAY or "OK")
		f.go:Show()
		f.parkBtn:SetText(ns:L(n.all and "FCQ_SKIP_ON_BTN" or "FCQ_PARK_BACK_BTN"))
		f.skipBtn:Hide()
		f.lostBtn.key = nil
		f.lostBtn:Hide()
		f:Fit()
		f:Show()
		cqwWhy = "shown: the note that you put " .. tostring(n.key) .. " away"
	end

	--- OK on that note: on to the next class quest's card, or no card. @return true when there was a note
	function ns.ForeverCQParkNoteClose()
		if not ns._fcqParkNote then
			return false
		end
		ns._fcqParkNote = nil
		cqwClosedFor = nil
		pcall(CQWUpdate)
		return true
	end
end
