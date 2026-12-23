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
	-- 21 Dec 2026 (mh-research; Rob via Sparring 21-12: "we doen ze allemaal voor deze release"): the SECOND way in, on
	-- Winterspring (uiMap 1452): 49.8,47.2 (wowforeverraid.com from Icy Veins), ~51,47 (warcrafttavern, wowforever.be).
	-- Forever hotfix 17 Dec: a ghostly Fallen Warden near the Winterspring entrance sends a ghost's spirit to the Mount
	-- Hyjal entrance; Wowhead Forever npc 281400 "Fallen Warden", zone 618 Winterspring, spawns 49.4,47.2 / 49.6,47.2
	-- (GEMETEN 21 Dec; that this npc IS the ghost = AFGELEID, a second "Fallen Warden" 265729 has no place). A ghost
	-- from the raid comes out in Winterspring (wowforever.gg 18 Dec). Only the death window reads `entrances`
	-- (ForeverTravel EntranceFor), so the raid is not listed twice in the guide.
	{ key = "BARROW", name = "The Barrow Deeps", map = 3052, min = 60, max = 60, zone = 2482, x = 70.0, y = 62.0,
		guess = true, raid = true, entrances = { { zone = 1452, x = 49.8, y = 47.2, warden = true } } },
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

-- 14 Dec 2026 (idea 4 of the 9 Forever ideas, Rob via Sparring 14-12: "Ehm, alle 9"; an idea, nothing taken over):
-- where a Tier 1 token goes. docs/forever/TIER1_TOKENS_{A,B}_2026-12-14.md (A Sonnet, B Opus, agree):
--   GEMETEN (Wowhead Forever tooltips + DB2, 14 Dec): the three Onyxia helm tokens are quest items for Loren Ravenlock
--   (npc 268044), Mount Hyjal (uiMap 2482, DB2) 68.6, 47.6 (one of his three spawns); quests 98970 (Warden), 98974
--   (Sentinel), 98969 (Harbinger) each ask the token + Eye of Blackhand 285808 + Eye of Drakkisath 285868 (Upper
--   Blackrock Spire, map 229). You pick your class's helm at the end (which helm per class: NOT GEMETEN).
--   NOT GEMETEN: faction (Wowhead says Horde on these three, None on other token quests; a guide says both) -> the
--   line names no faction. The NPC name per client: de/fr/ru GEMETEN (Wowhead Forever per locale, 14 Dec); es/pt have
--   no translation there (bracketed English) -> English. Item, zone and dungeon names come from the client itself.
local TOKEN_LOREN = { npc = 268044, name = "Loren Ravenlock",
	names = { deDE = "Loren Rabenlocke", frFR = "Loren Corverrou", ruRU = "Лорен Рейвенлок" },
	zone = 2482, zoneName = "Mount Hyjal", x = 68.6, y = 47.6 }
local ONY_HELM_TURNIN = { at = TOKEN_LOREN, needs = { { 285808, "Eye of Blackhand" }, { 285868, "Eye of Drakkisath" } },
	from = 229, fromName = "Blackrock Spire", fromPart = "FDGP_UPPER" }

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
				"FDG_ONY_1_D4", -- Fear Ward / Tremor Totem on the tank in phase 3: WT + IV + WH + fextra; totem = own party, 30 yd (DB2 8143/8146, 23 Dec A + B)
				-- phase-2 guards: 11 Dec A only (guess). 16 Dec CONFIRMED by RAIDCHECK_ONY A + B (pullplan/NAG logs, Campfire,
				-- conquestcapped, 5+ sources); not on every pull (B: ~70%) -> text says "can come in". guess removed.
				"FDG_ONY_1_D5",
				{ "FDG_ONY_1_D6", guess = true }, -- Knock Away lowers the tank's threat: WT only (tooltip does not say it)
			},
			tip = "FDG_ONY_1_T", -- no taunt + sides + spread in phase 2: WT + IV + fextra (+ WH)
			roles = { healer = { "FDG_ONY_1_RH" } },
		},
	},
	-- "Dropped by: Onyxia" seen by A AND B on all six (onyxia_B 1.8; Wowhead Forever). Roles AFGELEID from the stats.
	loot = {
		{ item = 17966, boss = 10184, role = "FDG_ONY_L1" }, -- Onyxia Hide Backpack, 18-slot bag
		{ item = 18813, boss = 10184, role = "FDG_ONY_L2" }, -- Ring of Binding: +50 armor, +8 all res, +4 defense
		{ item = 18705, boss = 10184, role = "FDG_ONY_L3" }, -- Mature Black Dragon Sinew: Hunter only, ilvl 71
		{ item = 279031, boss = 10184, role = "FDG_ONY_L4", turnIn = ONY_HELM_TURNIN }, -- Corrupted Helm of the Warden: Hunter, Mage, Druid (quest 98970)
		{ item = 279032, boss = 10184, role = "FDG_ONY_L5", turnIn = ONY_HELM_TURNIN }, -- Corrupted Helm of the Sentinel: Paladin, Rogue, Priest (quest 98974)
		{ item = 279033, boss = 10184, role = "FDG_ONY_L6", turnIn = ONY_HELM_TURNIN }, -- Corrupted Helm of the Harbinger: Warrior, Shaman, Warlock (quest 98969)
		-- 16 Dec 2026 (Rob via Sparring 16-12: "Advies"): Head of Onyxia, GEMETEN RAIDCHECK_ONY_B (Wowhead Forever 16 Dec,
		-- ~41% each; wowforeverraid 56 kills; quests 7495/7496 Alliance, 7490/7491 Horde in gamedata). side = only that
		-- faction sees the row (ForeverDungeonGuide.lua loot loop).
		{ item = 18423, boss = 10184, role = "FDG_ONY_L_HEAD", side = "Alliance" },
		{ item = 18422, boss = 10184, role = "FDG_ONY_L_HEAD", side = "Horde" },
	},
}
-- Step 2 (11 Dec 2026): The Barrow Deeps. Bosses 1-4 = barrow_B1 section 10, boss 5 = barrow_B2 section 9 (2 sources per
-- line unless guess). Bosses 6-8 had not been beaten by anyone on 10 Dec (B2 section 1): EVERY line is guess.
-- Boss names: Wowhead Forever gives the English name in every language for these npcs and DB2 DungeonEncounter has no
-- rows for this raid (B1 section 2, positive control Onyxia 1084) -> English names everywhere, no `names`.
-- Encounter ids only where two sources have them (Chillhowl 3491, Well of Sorrow 3483: DBM + A); the big spider has
-- no known npc id. Sonya's spelling: Wowhead "Darkhallow", logs "Darkhollow" (B2) -> open, check in game.
G[3052] = {
	raid = true,
	recheck = true,
	info = {
		-- Two ways in (Winterspring first meets Chillhowl, Hyjal first meets Well of Sorrow): B1 section 4 + 11.1.
		"FDG_BAR_INFO_WAYS",
		-- Through the dungeon Blackmaw Hold, dungeon entrance Azshara 38.7, 33.4: WFR + UM + WS-IV (B2 section 7). Where
		-- inside the dungeon: contradicting sources -> not said. The Winterspring entrance: not shown (place unsure).
		"FDG_BAR_INFO_BLACKMAW",
		-- Last three bosses behind the brooch door (Vord'anaar Prison): brooch tooltip 277136 + TK + WS-IV. Reputation with
		-- The Watchers: Honored. GEMETEN 16 Dec 2026, Forever DB2 ItemSparse 277153 Intricate Filigree (needed for the
		-- brooch quest): MinFactionID 2819 (Faction 2819 = The Watchers) + MinReputation 5 (= Honored), build 71427.
		"FDG_BAR_INFO_DOOR",
		-- Hidden ninth boss, Umbrinoth: DB2 DungeonEncounter 3488 on map 3052, OrderIndex 9000 (Sonya 3490 = 7000),
		-- GEMETEN 16 Dec. Blizzard (Kaivax, forum post 2452302, 16 Dec, read): "The recently discovered Umbrinoth will not
		-- be adjusted. He's intended to be an optional challenge." Name per client GEMETEN (DungeonEncounter per locale):
		-- Umbrinoth in en/de/fr/es/esMX/pt, ru Мраконот. npc id: NOT known -> no boss card, an info line.
		"FDG_BAR_INFO_UMBRINOTH",
		-- How he appears: only Wowhead news + 3 mirrors (blue-post watcher 16 Dec), plus the DB2 order -> guess.
		-- 16 Dec review round (RAIDCHECK_BAR A + B agree): after Sonya, resurrect her corpse, talk, follow the passage
		-- (UM, HS, EC, WFB, TS; maybe one shared origin, B counts it as 2). npc 259913. guess removed.
		"FDG_BAR_INFO_UMBRINOTH_HOW",
		-- Five shards from the first five bosses -> Corrupted Gemstone 277154 -> quest 96265 to Thera Duskwhisper in
		-- Winterspring: MN + GC + TK, item and quest tooltips GEMETEN (B2 section 8).
		"FDG_BAR_INFO_BROOCH",
		-- Bosses 6-8 not beaten yet on 10 Dec: WFP + TS (B2 section 1). 16 Dec 2026: line HIDDEN (Rob via Sparring 16-12:
		-- "tot 10 december ... die moet wel standaard ook up to date zijn"). A dated snapshot goes stale by itself; the
		-- boss 6-8 lines still carry "Assumption:" (guess = true), so the warning stays where it matters. The key
		-- FDG_BAR_INFO_UNBEATEN stays in the packs, unused, until the raid review round rewrites these bosses.
	},
	bosses = {
		{ npc = 259867, encounter = 3491, name = "Chillhowl",
			does = { "FDG_BAR_1_D1", "FDG_BAR_1_D2", "FDG_BAR_1_D3" }, -- tooltips 1302609/1302882/1304936/1302770 + K
			tip = "FDG_BAR_1_T",
			roles = { tank = { "FDG_BAR_1_RT" }, healer = { "FDG_BAR_1_RH" } },
		},
		{ npc = 259904, name = "Elder Tangleclaw",
			does = { "FDG_BAR_2_D1", "FDG_BAR_2_D2", "FDG_BAR_2_D3" }, -- 30%, not the tooltip's "0%" (B1 section 6 + 11.3)
			tip = "FDG_BAR_2_T",
		},
		{ npc = 259902, name = "Khalith the Dreadspinner",
			does = {
				"FDG_BAR_3_D1", "FDG_BAR_3_D2", "FDG_BAR_3_D3",
				"FDG_BAR_3_D4", -- slow the small spider: K 9 Dec + WCF 16 Dec (RAIDCHECK_BAR B; was guess)
			},
			tip = "FDG_BAR_3_T",
		},
		{ npc = 259866, encounter = 3483, name = "Well of Sorrow",
			does = { "FDG_BAR_4_D1", "FDG_BAR_4_D2", "FDG_BAR_4_D3" },
			tip = "FDG_BAR_4_T",
			roles = { tank = { "FDG_BAR_4_RT", 1293604 } },
		},
		{ npc = 259907, name = "Amethrax",
			does = {
				"FDG_BAR_5_D1", "FDG_BAR_5_D2", "FDG_BAR_5_D3",
				"FDG_BAR_5_D4", -- back to a wall: MN 10 Dec + WCF 16 Dec (RAIDCHECK_BAR B; was guess)
			},
			tip = "FDG_BAR_5_T", -- MN + tooltip (cone GEMETEN)
			roles = { healer = { "FDG_BAR_5_RH" } },
		},
		-- 6-8: 11 Dec from the spell tooltips only -> all guess. 16 Dec review round (RAIDCHECK_BAR A + B): all three
		-- beaten on 15-16 Dec (WCL/AWF/UM); lines checked against a kill guide (UM) + WCF. Guess removed where B
		-- confirmed with 2 sources; 6_T and 7_T rewritten to the 2-source tip of B; 8_D2/8_D3 rewritten (B: the old
		-- Shadowstep/Shadow Wave line was "not cast in the kills so far") but stay guess: one kill guide only.
		{ npc = 259911, name = "Del'lynar Songwood",
			does = { "FDG_BAR_6_D1", "FDG_BAR_6_D2", "FDG_BAR_6_D3" }, -- UM + TS + tooltips (B1)
			tip = "FDG_BAR_6_T", -- UM + WCF
			roles = { dps = { "FDG_BAR_6_RD" } },
		},
		-- DB2 DungeonEncounter 3485 "Torment of the Sayaad" is AFGELEID to be this fight (B) -> not set as encounter.
		{ npc = 259905, extraNpc = 259906, name = "Ravus and Darlissa",
			does = {
				"FDG_BAR_7_D1", "FDG_BAR_7_D2", "FDG_BAR_7_D3", -- UM + WCF + tooltips
				"FDG_BAR_7_D4", -- Ravish one-shots non-tanks: UM + TS (B; Rob via Sparring 16-12 "Advies")
			},
			tip = "FDG_BAR_7_T", -- UM + WCF (own tank each, far apart, stop charmed players)
			roles = { tank = { "FDG_BAR_7_RT" } },
		},
		-- Spelling Darkhallow: DB2 DungeonEncounter 3490 + WH + WCL + many guides (B, 16 Dec).
		{ npc = 259912, encounter = 3490, name = "Sonya Darkhallow",
			does = {
				"FDG_BAR_8_D1", -- Shadow Strike on the tank: UM + tooltip 1292387
				{ "FDG_BAR_8_D2", guess = true }, -- shadows + blink + Fan of Knives: UM only (kill guide)
				{ "FDG_BAR_8_D3", guess = true }, -- Shadow Barrage + Avatar at ~20%: UM (+ datamine WM/RT)
				{ "FDG_BAR_8_D4", guess = true }, -- kill the Avatar, Sonya -99%: UM only (Rob "Advies": with Assumption)
			},
			tip = "FDG_BAR_8_T", -- UM + another guide 16 Dec
			roles = { healer = { "FDG_BAR_8_RH" } },
		},
	},
	-- All with "Dropped by" at this boss in the Wowhead Forever tooltip (B1 section 9, B2 section 3). Roles AFGELEID.
	loot = {
		{ item = 277172, boss = 259867, role = "FDG_BAR_L_SHARD" }, -- Corrupted Chillhowl Shard
		{ item = 277175, boss = 259904, role = "FDG_BAR_L_SHARD" }, -- Corrupted Tangleclaw Shard
		{ item = 277174, boss = 259902, role = "FDG_BAR_L_SHARD" }, -- Corrupted Dreadspinner Shard
		{ item = 277178, boss = 259866, role = "FDG_BAR_L_SHARD" }, -- Corrupted Sorrowful Shard
		{ item = 277179, boss = 259907, role = "FDG_BAR_L_SHARD" }, -- Corrupted Amethrax Shard
		{ item = 279493, boss = 259867, role = "FDG_BAR_L_TANK" }, -- Chillhowl's Dominion: plate hands, ilvl 75
		{ item = 278666, boss = 259867, role = "FDG_BAR_L_HUNTER" }, -- Crystalstring Hornbow
		{ item = 278668, boss = 259904, role = "FDG_BAR_L_CASTER" }, -- The Tangleclaw
		{ item = 278664, boss = 259902, role = "FDG_BAR_L_HEALER" }, -- Gallowsbough
		{ item = 278661, boss = 259866, role = "FDG_BAR_L_MELEE" }, -- Hexcalibur
	},
}
-- Step 3 (11 Dec 2026): Hyjal Summit, 13 bosses. Texts = hyjal_B1 section 7 (Bandalar, Kathris, Anara, Wild King),
-- hyjal_B2 "MH-tekst" (Sylvestris, Gloomlurker, Gharalis, Nythus), hyjal_B3 "Final MH text" (Ancient of Decay,
-- Battalion, Minderel, Stillwind, Council). B refuted 8 points of A; those are NOT here. Two sources per line unless guess.
-- Route (B1 section 2): Bandalar first, then three wings in any order, then Council -> Nythus -> Wild King. Only the
-- north wing's order is known; the other wing names/directions are WT only -> generic headers ("Another wing").
-- 16 Dec 2026 review round (Rob via Sparring 16-12: "inmiddels zal er wel meer info zijn dus uitzoeken"):
-- docs/forever/RAIDCHECK_HYJ_{A,B}_2026-12-16.md (A Sonnet, B Opus, B wins). Route: the order inside every wing is
-- now known (B "Route": MOB 13 Dec, WFB 15 Dec, METH 15 Dec) and matches the order below. Encounter ids GEMETEN by B
-- (DB2 DungeonEncounter map 2981, build 71427, 3337-3349). Guess flags removed where B confirmed with 2+ sources.
-- Boss names: English everywhere (no measured locale names: B1 section 8.1, B3 "Localized encounter names").
-- Name plate wins: npc 250077 is "Kathris" (WHT), not "Kathris the Haunted"; npc 250079 "Valdrus Blackthorne" with
-- the title "The Wild King". Encounter ids: not measured by B for most -> left out.
G[2981] = {
	raid = true,
	recheck = true,
	info = {
		"FDG_HY_INFO_ROUTE", -- B1 section 2: WT + ForG (dev) + UM + MOB
		"FDG_HY_INFO_NOATT", -- no attunement, 20 players: MOB + UM (+ TF, WH for 20)
	},
	bosses = {
		{ part = "FDGP_HY_FIRST", npc = 249790, encounter = 3337, name = "Bandalar, Summit Guardian",
			does = { "FDG_HY_1_D1", "FDG_HY_1_D2", "FDG_HY_1_D3" }, -- MMON + WT (+ CC); DB2 1281765 Force of Nature
			tip = "FDG_HY_1_T", -- Roots are Magic (DB2 1281781/1316480) + MMON + WT + CC
		},
		-- North wing, in this order (WT + MOB + CC).
		{ part = "FDGP_HY_NORTH", npc = 250070, encounter = 3338, name = "Old Gloomlurker",
			does = { "FDG_HY_2_D1", "FDG_HY_2_D2", "FDG_HY_2_D3" }, -- WT + CC; Horror WT + TT 1271853/1271866
			tip = "FDG_HY_2_T",
			roles = { tank = { "FDG_HY_2_RT", 1306438 }, healer = { "FDG_HY_2_RH", 1271848 } },
		},
		{ part = "FDGP_HY_NORTH", npc = 250075, encounter = 3345, name = "Gharalis the Abyssal",
			does = {
				"FDG_HY_3_D1", -- acid: TT 1263733/1263738 + CC
				"FDG_HY_3_D2", -- Unstable Possession 1287664: TT + WFB 15 Dec + WBF 16 Dec (RAIDCHECK B; was guess)
				"FDG_HY_3_D3", -- Kathris comes out, flies off at 40% = won: WFB 15 Dec + WBF 16 Dec + WHB (B; Rob "Advies")
			},
			tip = "FDG_HY_3_T", -- acid pools: WBF 16 Dec + WHB 16 Dec + TT 1263738 (RAIDCHECK B; was guess)
			roles = { tank = { "FDG_HY_3_RT" }, healer = { "FDG_HY_3_RH" } },
		},
		{ part = "FDGP_HY_NORTH", npc = 250077, encounter = 3346, name = "Kathris",
			does = { "FDG_HY_4_D1", "FDG_HY_4_D2", "FDG_HY_4_D3" }, -- B1 section 7 (waves 30/20/10: B1 section 4 conflict settled)
			tip = "FDG_HY_4_T",
		},
		-- Second wing (east, The Verdant Labyrinth). Order inside the wing: this order (RAIDCHECK B "Route", 16 Dec).
		{ part = "FDGP_HY_WING2", npc = 250076, encounter = 3344, name = "Ancient of Decay",
			does = {
				"FDG_HY_5_D1", "FDG_HY_5_D2", -- MN + UM (+ CC); NOT "the whole raid" (WEERLEGD)
				{ "FDG_HY_5_D3", guess = true }, -- mushrooms: MOB 13 Dec only, the old "5 seconds" in no current source
			},
			tip = "FDG_HY_5_T", -- 16 Dec: do NOT cure at once (MOB 13 Dec + EVF 15 Dec; RAIDCHECK B 5_T FOUT)
			roles = { tank = { "FDG_HY_5_RT", 1258572 }, healer = { "FDG_HY_5_RH", 1258753, 1258572 } },
		},
		{ part = "FDGP_HY_WING2", encounter = 3339, name = "Time-Lost Battalion", -- no boss npc (UM); encounter 3339 (DB2, B)
			does = { "FDG_HY_6_D1", "FDG_HY_6_D2", "FDG_HY_6_D3" }, -- one at a time (NOT together: WEERLEGD); HF 1291088/1291107
			tip = "FDG_HY_6_T", -- Prismatic Aegis is a damaging channel, not a shield (WEERLEGD in A)
			roles = { healer = { "FDG_HY_6_RH" } },
		},
		{ part = "FDGP_HY_WING2", npc = 257638, encounter = 3340, name = "Sylvestris Dusksong",
			does = {
				"FDG_HY_7_D1", -- one health bar: DV + CC
				"FDG_HY_7_D2", -- Elune's Grace 99%: TT 1272794/1272804 + METH 13 Dec + MOB 13 Dec (B; was guess)
				"FDG_HY_7_D3", -- 16 Dec: 75-80% / 60% (MOB + METH 13 Dec + WT; A and B agree), not 75/50 (was guess)
			},
			tip = "FDG_HY_7_T", -- MOB + METH 13 Dec (B; was guess)
			roles = { tank = { "FDG_HY_7_RT", 1272771 }, healer = { "FDG_HY_7_RH", 1272973 } },
		},
		-- Third wing (south, The Southern Peaks; Method: "Bear Wing"). Order: this order (RAIDCHECK B "Route", 16 Dec).
		{ part = "FDGP_HY_WING3", npc = 249787, encounter = 3341, name = "Anara Chillwind",
			does = { "FDG_HY_8_D1", "FDG_HY_8_D2", "FDG_HY_8_D3" }, -- DB2 1271351/1271352/1286114/1293989 + guides
			tip = "FDG_HY_8_T",
			roles = { tank = { "FDG_HY_8_RT", 1270650, 1270651 }, dps = { "FDG_HY_8_RD" }, healer = { "FDG_HY_8_RH" } },
		},
		{ part = "FDGP_HY_WING3", npc = 253861, encounter = 3342, name = "Elder Minderel", -- npc A + UM (not re-measured; only for target marking)
			does = { "FDG_HY_9_D1", "FDG_HY_9_D2", "FDG_HY_9_D3" }, -- CC + UM + DB2 1288447; Crystallize DB2 1293889 + MN + UM
			tip = "FDG_HY_9_T", -- Bloom = poison: DB2 DispelType 4 + MN + UM
			roles = { tank = { "FDG_HY_9_RT" } },
		},
		{ part = "FDGP_HY_WING3", npc = 250074, encounter = 3343, name = "Tracker Stillwind", -- npc A + UM; TT 16 Dec (B)
			does = {
				"FDG_HY_10_D1", "FDG_HY_10_D2", "FDG_HY_10_D3", -- DB2 1288961/1288850 + MN + UM; wind CC + UM
				"FDG_HY_10_D4", -- Pierce Armor 1288908 swap: DB2 + CC + UM
			},
			-- 16 Dec: Serrated Barb is now a Physical bleed, DispelType 0 (DB2 1287976 build 71427 + TT + EVF; B). It was a
			-- Nature poison (DispelType 4) in the older build of B3.
			tip = "FDG_HY_10_T",
		},
		-- The last three, in this order (WT + MOB + achievements; Wild King last: TF + WT + UM).
		-- npc = Elder Sendariel; the other three 250083 Lady Starsong, 250084 Baelin Ashleaf, 250085 Mave Whisperwind (TT, B)
		{ part = "FDGP_HY_LAST", npc = 250082, encounter = 3347, name = "Council of Thorns",
			does = {
				"FDG_HY_11_D1", "FDG_HY_11_D3", -- CC + MN + UM; Tranquility DB2 1280634
				"FDG_HY_11_D2", -- 16 Dec: Sendariel casts Hurricane (MOB 13 Dec + WFB 15 Dec; A and B agree), DB2 1289130
				"FDG_HY_11_D4", -- 16 Dec: Tranquilizing Shot removes Baelin's Tiger's Fury (MOB + WFB; A and B agree)
				"FDG_HY_11_D5", -- shared pool: MOB + WFB + WCM (B; was guess); guides: focus Sendariel
			},
			tip = "FDG_HY_11_T", -- Mass Insect Swarm 1289133 = poison (DB2) + MN + UM
		},
		{ part = "FDGP_HY_LAST", npc = 250078, encounter = 3348, name = "Nythus the Dreambound",
			does = {
				"FDG_HY_12_D1", -- Unstable Dream 1270810 raid buff: TT + CC; +15% damage taken (DB2, 23 Dec A + B); haste 15% (TT) or 20% (DB2) -> no number
				"FDG_HY_12_D2", -- Dreamless Waking 1270648: Nythus stunned, double damage (TT; phase also CC)
				"FDG_HY_12_D3", -- Emerald Lightning 1270262: TT + MOB + WFB + WBF (B; was guess)
			},
			tip = "FDG_HY_12_T", -- MOB 13 Dec + WFB 15 Dec + WBF 16 Dec (B; was guess)
			roles = { tank = { "FDG_HY_12_RT", 1315237 }, healer = { "FDG_HY_12_RH" } },
		},
		{ part = "FDGP_HY_LAST", npc = 250079, encounter = 3349, name = "Valdrus Blackthorne, The Wild King",
			does = {
				"FDG_HY_13_D1", "FDG_HY_13_D2", "FDG_HY_13_D3", -- DB2 1269045/1269532/1269047 + TF/UM/WT
				-- Malignancy poison, Dreadful Screech 1269585 Magic (DB2). 16 Dec: Chain Lightning only on the tank, NOT
				-- spread (MOB 13 Dec + WFB 15 Dec; RAIDCHECK B 13_D4 FOUT).
				"FDG_HY_13_D4",
			},
			tip = "FDG_HY_13_T", -- Dire Laceration 1269603: bleed + less healing (DB2) + guides
			roles = { dps = { "FDG_HY_13_RD", 1294510 }, healer = { "FDG_HY_13_RH" } },
		},
	},
	-- "Dropped by" in the Wowhead Forever tooltip (B1: Bandalar, Kathris; B2: Gloomlurker) or 2 sources (B3: the boot
	-- tokens at Stillwind, CC + UM; the class split per token is CC only, so the role line does not name classes).
	loot = {
		{ item = 278202, boss = 249790, role = "FDG_HY_L_MELEE" }, -- Dreampiercer: polearm, Str
		{ item = 278209, boss = 249790, role = "FDG_HY_L_CASTER" }, -- Bandalar's Grasp: fist, +94 spell damage/healing
		{ item = 278208, boss = 249790, role = "FDG_HY_L_TANK" }, -- Seed of Eternity: trinket, +10 Defense
		{ item = 278426, boss = 250070, role = "FDG_HY_L_AGI" }, -- Gloomrunner's Ring: Agi, Sta, hit
		{ item = 278229, boss = 250077, role = "FDG_HY_L_CASTER" }, -- Soulrip Staff: +94 spell, Int/Spi
		{ item = 278453, boss = 250077, role = "FDG_HY_L_HEALER" }, -- Whisperchain Amulet: crit, healing
		{ item = 279040, boss = 250074, role = "FDG_HY_L_BOOTS" }, -- Corrupted Boots of the Warden
		{ item = 279041, boss = 250074, role = "FDG_HY_L_BOOTS" }, -- Corrupted Boots of the Sentinel
		{ item = 279042, boss = 250074, role = "FDG_HY_L_BOOTS" }, -- Corrupted Boots of the Harbinger
	},
}
