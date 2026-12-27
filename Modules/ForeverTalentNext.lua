local _, ns = ...

--[[
	ForeverTalentNext.lua — WoW Forever: "Talent point: put it in <Talent> (n/max)" in Do this now.

	Rob, 21 Nov 2026 (via sparring): How you play is "weer heel veel tekst", and he did not see "waar ik mijn punten ... in
	zou moeten stoppen ... Wil ik snel levelen, maar ook wel tanken." On the proposal "'Do this now' zegt bij elk nieuw level
	welk talent je nu moet kiezen ... Dan hoef je die hele lijst nooit te lezen", literally: "Ja, doe dat maar".

	How it decides (no guessing per level):
	  1. Only when you have an unused class talent point: C_Traits.GetTreeCurrencyInfo(config, tree) — the same call MH
	     uses for Legacy Points (ForeverLegacy.lua). nil = not readable → silent, and /mh talent says so.
	  2. The order = your direction (ForeverDirection.lua, the tree you chose); no direction = the class's levelling tree
	     (DEFAULT below), and the line says that.
	  3. MH reads every node of that order in the real tree (C_Traits.GetNodeInfo → ranksPurchased) and names the FIRST
	     step that is not done yet. So a point you put elsewhere does not confuse it; it only skips what you already have.
	Orders: ORDERS below, one public source each (named per order). Node ids GEMETEN in DB2 (see the table comments).
	Reading C_Traits in the game for this = AFGELEID until Rob's /mh talent shows it (the trees were measured for the
	"Which way?" question through the same calls, ForeverMacros.lua SpecBand).
	Switch: Quiet helpers (on by default). Diagnosis: /mh talent.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "

-- Trait tree per class (same as ForeverMacros.lua TREE, GEMETEN in DB2 TraitTree).
local TREE = { WARRIOR = 1117, PALADIN = 1100, HUNTER = 1091, ROGUE = 1111, PRIEST = 1114, SHAMAN = 1082, MAGE = 1112,
	WARLOCK = 1116, DRUID = 1089 }
-- Class talent point currency (GEMETEN 17 Nov 2026, TraitCurrencySource → currency 3820, ForeverMacros.lua Talented note).
local TALENT_CURRENCY = 3820
local FIRST_POINT_LEVEL = 10

-- The tree a class levels with when no direction is chosen (band numbers as ForeverDirection / the role texts).
-- 21 Nov 2026: the same tree How you play names for levelling (ForeverHowToPlay.lua role texts, GEMETEN by grep):
-- Paladin Retribution 3, Shaman Enhancement 2, Druid Feral (cat) 2, Mage Frost 3, Priest Shadow 3, Rogue Combat 2,
-- Hunter Beast Mastery 1, Warlock Affliction 1, Warrior Protection 3 ("most say"; the guides disagree).
local DEFAULT = { PALADIN = 3, SHAMAN = 2, DRUID = 2, MAGE = 3, PRIEST = 3, ROGUE = 2, HUNTER = 1, WARLOCK = 1, WARRIOR = 3 }

--[[ ORDERS[class][band] = { source = "...", steps = { { node = id, spell = id, name = "English", to = ranks }, ... } }
	`to` = the rank this step brings the talent to (a talent of 5 ranks in one go = one step with to = 5). ]]
-- 21 Nov 2026, Fable check (one read-only round over all 15 orders, 314 steps, Rob: "om het 1 keer goed na te laten
-- kijken"): every id, rank, band, source sequence, row gate and prerequisite OK (GEMETEN, two checkers + negative
-- controls). Stormstrike 17364: SETTLED 12 Dec 2026 (Shaman derde check deel 2): tier 15 points = level 25 (TraitCond,
-- GEMETEN); SpellLevels 40 is an Era leftover like Mortal Strike/Bloodthirst/Holy Shock (GEMETEN 40 too); players use it
-- at 25 (Blizzard forum 10 Nov + 7 Dec, 8 guides). Still open, not settled by data:
-- Vampiric Embrace 15286: SETTLED 13 Dec 2026 at 25 (docs/forever/PRIEST_VAMPIRIC_EMBRACE_LEVEL_2026-12-13.md: tree 1114
-- has only point gates, 15 points = level 25; Icy Veins 17 Nov "25 | Earliest Vampiric Embrace" + 3 Forever guides;
-- SpellLevels 30 like Stormstrike; Sparring 13-12 option B on Rob's "goed online checken"). Hunter Counterattack 19306 has the same
-- pattern (30 on row 4) but is in no order. RequiredLevel is 0 in all 171 TraitCond rows.
-- Node and spell ids GEMETEN 21 Nov 2026 (mh-research, wago DB2 Forever 1.60.1.71037: SpellName → TraitDefinition →
-- TraitNodeEntry → TraitNodeXTraitNodeEntry → TraitNode in tree 1100; MaxRanks match every step; the bouwchat re-checked
-- 3 entries → nodes: 130436→105707, 137873→110875, 130352→105628). The order itself = the named guide (AFGELEID).
local function S(node, spell, name, to)
	return { node = node, spell = spell, name = name, to = to }
end
local ORDERS = {
	PALADIN = {
		-- Retribution (band 3): guided.news "WoW Forever: Dein Vergelter-Paladin Easy Leveln von 1 bis 60", Sascha
		-- Asendorf, 21 Nov 2026 (12 Holy / 8 Protection / 31 Retribution at 60).
		[3] = { source = "guided.news, Retribution levelling guide (21 Nov 2026)", steps = {
			S(105707, 20060, "Deflection", 5),
			S(105703, 20117, "Conviction", 3),
			S(105705, 25956, "Improved Judgement", 2),
			S(105699, 26022, "Pursuit of Justice", 2),
			S(105696, 20375, "Seal of Command", 1),
			S(105701, 1311074, "Sanctified Judgement", 2),
			S(105697, 20111, "Two-Handed Weapon Specialization", 3),
			S(105700, 1311087, "Sacred Arbiter", 1),
			S(105701, 1311074, "Sanctified Judgement", 3),
			S(105693, 20049, "Vengeance", 3),
			S(105694, 20066, "Repentance", 1),
			S(105706, 20101, "Benediction", 1),
			S(110882, 1311084, "Champion of the Light", 5),
			S(105692, 1310735, "Unsealed Wrath", 1),
			S(113630, 20262, "Divine Strength", 5),
			S(110871, 1310899, "Reverence", 2),
			S(105334, 20224, "Improved Seals", 5),
			S(105332, 20257, "Divine Intellect", 5),
			S(105638, 20189, "Precision", 3),
		} },
		-- Protection (band 2): stillsixty.com "Protection Paladin Guide", updated 17 Nov 2026 (0 / 42 / 9 at 60). Steps 1-14
		-- reach Shieldsworn at 40 (its gate: 30 points in the Protection tab, TraitCond 50987, GEMETEN); the rest is the
		-- guide's table after 40.
		[2] = { source = "stillsixty.com, Protection Paladin guide (17 Nov 2026)", steps = {
			S(105626, 20127, "Redoubt", 5),
			S(105638, 20189, "Precision", 3),
			S(105632, 1224697, "Sacred Duty", 2),
			S(105625, 1311015, "Templar's Bulwark", 1),
			S(110874, 20150, "Shield Specialization", 2),
			S(105630, 20143, "Toughness", 2),
			S(105634, 20468, "Improved Righteous Fury", 3),
			S(110878, 1310994, "Swift Judgement", 1),
			S(105630, 20143, "Toughness", 3),
			S(105628, 20925, "Holy Shield", 1),
			S(105627, 20177, "Reckoning", 5),
			S(110879, 1311034, "Iron Creed", 3),
			S(105630, 20143, "Toughness", 4),
			S(110875, 1328544, "Shieldsworn", 1),
			S(105630, 20143, "Toughness", 5),
			S(105636, 20096, "Anticipation", 5),
			S(105332, 20257, "Divine Intellect", 5),
			S(105706, 20101, "Benediction", 5),
			S(105705, 25956, "Improved Judgement", 2),
			S(105703, 20117, "Conviction", 2),
		} },
		-- Holy (band 1), healer set: 31/8/12. Under 40 MH follows Retribution (HEAL_LEVEL below), as the guide says for solo play.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[1] = { source = "timesaver.gg, Holy dungeon healer build (16 Dec 2026)",
			note = "Written for healing dungeons while levelling, not for playing alone.", steps = {
			S(105335, 20205, "Spiritual Focus", 5),
			S(110871, 1310899, "Reverence", 2),
			S(105333, 20237, "Healing Light", 3),
			S(105325, 20216, "Divine Favor", 1),
			S(105329, 20210, "Illumination", 4),
			S(105330, 1328548, "Oath of Light", 1),
			S(105329, 20210, "Illumination", 5),
			S(110873, 426065, "Infusion of Light", 2),
			S(105327, 429144, "Purifying Power", 1),
			S(105323, 1311606, "Holy Shock", 1),
			S(113631, 1328550, "Boundless Light", 2),
			S(105327, 429144, "Purifying Power", 2),
			S(105704, 1237268, "Holy Conduit", 1),
			S(105321, 5923, "Holy Power", 5),
			S(105320, 1310911, "Light's Vigil", 1),
			S(105706, 20101, "Benediction", 5),
			S(105703, 20117, "Conviction", 3),
			S(105701, 1311074, "Sanctified Judgement", 2),
			S(105699, 26022, "Pursuit of Justice", 2),
			S(105332, 20257, "Divine Intellect", 5),
			S(105637, 20174, "Guardian's Favor", 2),
			S(105632, 1224697, "Sacred Duty", 1),
		} },
	},
	-- Shaman, tree 1082 (mh-research 21 Nov 2026, DB2 71037; nodes 104724-104773, tab 1 Elemental, 2 Enhancement,
	-- 3 Restoration; every edge and row gate checked; bouwchat re-checked 129403→104743, 129384→104724, 129413→104753).
	SHAMAN = {
		-- Enhancement (band 2): Mobalytics "WoW Forever Shaman Leveling Guide" by Tiqqle, "1-60 Enhance / Water Shield
		-- First", 13 Nov 2026 (4/36/11). Spec (21 Nov): 6 of 7 guides level as Enhancement.
		[2] = { source = "Mobalytics, Shaman levelling guide by Tiqqle (13 Nov 2026)",
			note = "6 of 7 guides level as Enhancement. Levels 10-24 agree everywhere; after that stillsixty takes Flurry "
				.. "first and Stormstrike only at 40 (the game's own data still says 40 for Stormstrike: if the game "
				.. "refuses it, MH names the next talent).", steps = {
			S(104753, 16255, "Thundering Strikes", 5),
			S(104755, 415140, "Mental Dexterity", 3),
			S(104756, 17485, "Ancestral Knowledge", 2),
			S(104749, 1223030, "Shamanistic Focus", 1),
			S(104750, 16266, "Elemental Weapons", 3),
			S(104756, 17485, "Ancestral Knowledge", 3),
			S(104743, 17364, "Stormstrike", 1),
			S(104752, 16262, "Improved Ghost Wolf", 2),
			S(104747, 16256, "Flurry", 2),
			S(104742, 1223031, "Improved Stormstrike", 2),
			S(104729, 16179, "Tidal Focus", 5),
			S(104734, 1223033, "Mindfulness", 3),
			S(104735, 16173, "Totemic Focus", 2),
			S(104732, 408510, "Water Shield", 1),
			S(104744, 30812, "Mental Quickness", 2),
			S(104747, 16256, "Flurry", 3),
			S(104741, 408498, "Maelstrom Weapon", 5),
			S(104740, 425336, "Rage of the Farseer", 1),
			S(104745, 16268, "Spirit Weapons", 1),
			S(104747, 16256, "Flurry", 5),
			S(104756, 17485, "Ancestral Knowledge", 5),
			S(104772, 16035, "Concussion", 4),
		} },
		-- Restoration (band 3), for a healer second set (Dual Spec, 40): stillsixty.com "Restoration Shaman Guide",
		-- tab "Leveling 1-60" (0/10/41), 2 Nov 2026 (sources checked 19 Nov). Riptide (the 31-point talent) = step 13.
		[3] = { source = "stillsixty.com, Restoration Shaman guide (2 Nov 2026)", steps = {
			S(104739, 16182, "Improved Healing Wave", 5),
			S(104734, 1223033, "Mindfulness", 3),
			S(104729, 16179, "Tidal Focus", 2),
			S(104732, 408510, "Water Shield", 1),
			S(104729, 16179, "Tidal Focus", 5),
			S(104733, 16181, "Healing Focus", 1),
			S(104728, 16190, "Mana Tide Totem", 1),
			S(104733, 16181, "Healing Focus", 3),
			S(104738, 16194, "Tidal Mastery", 5),
			S(104727, 29206, "Healing Way", 3),
			S(104726, 16188, "Nature's Swiftness", 1),
			S(104725, 16178, "Purification", 3),
			S(104724, 408521, "Riptide", 1),
			S(104725, 16178, "Purification", 5),
			S(104730, 16187, "Restorative Totems", 5),
			S(104731, 16176, "Ancestral Healing", 3),
			S(104753, 16255, "Thundering Strikes", 5),
			S(104756, 17485, "Ancestral Knowledge", 5),
		} },
		-- Elemental (band 1): 41/5/5, Elemental talents first. 27 Dec 2026 via Sparring 27-12 (its advice, no sentence of
		-- Rob's own). Rounds A2 and B5 (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[1] = { source = "wowforeverguides.com, Elemental levelling order by Harenil (24 Dec 2026)",
			note = "Elemental talents first. Wowhead and timesaver.gg start in Restoration for mana. Which one levels faster is not measured. Most guides level as Enhancement.", steps = {
			S(104773, 16039, "Convection", 5),
			S(104771, 16578, "Elemental Alacrity", 3),
			S(104772, 16035, "Concussion", 2),
			S(104768, 16164, "Elemental Focus", 1),
			S(104772, 16035, "Concussion", 5),
			S(104767, 16040, "Reverberation", 1),
			S(104762, 1222988, "Earthbound", 1),
			S(104763, 29062, "Eye of the Storm", 3),
			S(104767, 16040, "Reverberation", 2),
			S(104760, 16120, "Call of Thunder", 1),
			S(104759, 408438, "Lightning Overload", 3),
			S(104761, 28999, "Elemental Reach", 1),
			S(104766, 16089, "Elemental Fury", 5),
			S(104758, 16166, "Lightning Mastery", 1),
			S(104753, 16255, "Thundering Strikes", 5),
			S(104767, 16040, "Reverberation", 5),
			S(104761, 28999, "Elemental Reach", 2),
			S(104770, 16038, "Call of Flame", 3),
			S(104765, 28996, "Elemental Warding", 3),
			S(104729, 16179, "Tidal Focus", 5),
		} },
	},
	-- Warrior, tree 1117 (mh-research 21 Nov 2026, DB2 71037; tab 1 Arms, 2 Fury, 3 Protection; edges and row gates
	-- checked; no talent before its SpellLevels; bouwchat re-checked 130706→105976, 130671→105941).
	WARRIOR = {
		-- Protection (band 3): timesaver.gg Protection calculator, order from Maxroll (4 Nov 2026), checked on the live
		-- trees 13 Nov (10/10/31).
		[3] = { source = "timesaver.gg / Maxroll, Protection levelling (4 Nov 2026)",
			note = "Most guides say Protection levels fastest (Icy Veins, Mobalytics, Wowhead, Conquest Capped); "
				.. "SixtySim says Arms is faster, so Arms has its own order (choose the direction Arms).", steps = {
			S(105976, 12298, "Shield Specialization", 5),
			S(105969, 12797, "Improved Revenge", 3),
			S(105972, 12287, "Improved Thunder Clap", 2),
			S(105971, 1310316, "Master of Defense", 2),
			S(105972, 12287, "Improved Thunder Clap", 3),
			S(105970, 12975, "Last Stand", 1),
			S(105974, 12301, "Improved Bloodrage", 1),
			S(105966, 1310317, "Vanguard", 1),
			S(105974, 12301, "Improved Bloodrage", 2),
			S(105975, 12297, "Anticipation", 3),
			S(105965, 12809, "Concussion Blow", 1),
			S(105961, 29787, "Focused Rage", 3),
			S(105975, 12297, "Anticipation", 4),
			S(105962, 16538, "Bastion", 5),
			S(105959, 23922, "Shield Slam", 1),
			S(105956, 12286, "Improved Rend", 3),
			S(105957, 16462, "Deflection", 5),
			S(105939, 12320, "Cruelty", 5),
			S(105955, 12285, "Improved Charge", 2),
			S(105937, 12322, "Unbridled Wrath", 5),
		} },
		-- Arms (band 1): Mobalytics "Warrior Leveling Guide", Arms 1-60 by Ahlaundoh (19 Nov 2026), 32/19/0.
		[1] = { source = "Mobalytics, Arms levelling guide by Ahlaundoh (19 Nov 2026)",
			note = "Every list takes Mortal Strike at 40; Wowhead and Method also take Improved Tactical Mastery and "
				.. "Anger Management, this order skips them.", steps = {
			S(105956, 12286, "Improved Rend", 3),
			S(105957, 16462, "Deflection", 2),
			S(105952, 12290, "Improved Overpower", 2),
			S(105955, 12285, "Improved Charge", 2),
			S(105957, 16462, "Deflection", 3),
			S(105950, 12834, "Deep Wounds", 3),
			S(105957, 16462, "Deflection", 5),
			S(105949, 1310222, "Spearing Strike", 1),
			S(105948, 12163, "Two-Handed Weapon Specialization", 3),
			S(105947, 16493, "Impale", 1),
			S(105945, 12292, "Sweeping Strikes", 1),
			S(110524, 1289682, "Bloodthrill", 2),
			S(105947, 16493, "Impale", 2),
			S(105944, 1290261, "Weaponmaster", 1),
			S(110858, 12862, "Improved Slam", 1),
			S(105944, 1290261, "Weaponmaster", 5),
			S(105941, 12294, "Mortal Strike", 1),
			S(110858, 12862, "Improved Slam", 2),
			S(105939, 12320, "Cruelty", 5),
			S(105937, 12322, "Unbridled Wrath", 5),
			S(105931, 12317, "Enrage", 5),
			S(105935, 12323, "Piercing Howl", 1),
			S(113636, 1329555, "Reckless Swings", 1),
			S(110857, 1323964, "Lingering Rage", 2),
		} },
		-- Fury (band 2): 11/40/0; timesaver.gg (23 Dec 2026) gives the same list.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[2] = { source = "Wowhead, Fury levelling guide by Babyhoof (19 Dec 2026)",
			note = "Bloodthirst comes at 40, as in nearly every Fury order. Other guides take Piercing Howl in the 20s or Arms after 40.", steps = {
			S(105939, 12320, "Cruelty", 5),
			S(105937, 12322, "Unbridled Wrath", 5),
			S(105931, 12317, "Enrage", 2),
			S(105934, 16487, "Blood Craze", 3),
			S(113636, 1329555, "Reckless Swings", 1),
			S(105933, 23584, "Dual Wield Specialization", 4),
			S(105927, 12328, "Death Wish", 1),
			S(113569, 1323967, "Gore Drinker", 2),
			S(105933, 23584, "Dual Wield Specialization", 5),
			S(105931, 12317, "Enrage", 3),
			S(105928, 12319, "Flurry", 3),
			S(105977, 1310315, "Improved Whirlwind", 2),
			S(105930, 23881, "Bloodthirst", 1),
			S(105931, 12317, "Enrage", 5),
			S(105953, 1323963, "Furious Precision", 3),
			S(105957, 16462, "Deflection", 5),
			S(105932, 20502, "Improved Execute", 2),
			S(105978, 20500, "Improved Berserker Rage", 2),
			S(105952, 12290, "Improved Overpower", 2),
			S(105954, 12295, "Improved Tactical Mastery", 3),
			S(105951, 12296, "Anger Management", 1),
		} },
	},
	-- Druid, tree 1089 (mh-research 21 Nov 2026, DB2 71037; tab 1 Balance, 2 Feral, 3 Restoration; edges and row
	-- gates checked; bouwchat re-checked 129598→104938, 129570→104910).
	DRUID = {
		-- Feral, cat (band 2): Mobalytics "Druid Leveling Guide" (Feral) by yumytv (14 Nov 2026), 9/31/11.
		[2] = { source = "Mobalytics, Feral levelling guide by yumytv (14 Nov 2026)",
			note = "Cat Feral is the levelling pick of most guides. Some guides take Feral Instinct instead of Furor "
				.. "and add Lacerate and Primal Bite (better for a bear tank).", steps = {
			S(104938, 16934, "Ferocity", 3),
			S(104939, 17056, "Furor", 5),
			S(104943, 17002, "Feral Swiftness", 2),
			S(104946, 16942, "Sharpened Claws", 2),
			S(104948, 16998, "Savage Fury", 2),
			S(104944, 1238122, "Feral Charge", 1),
			S(104951, 1328613, "Predatory Discipline", 1),
			S(104947, 16958, "Blood Frenzy", 2),
			S(104952, 16972, "Predatory Strikes", 2),
			S(104955, 17007, "Leader of the Pack", 1),
			S(104950, 1223242, "Natural Instinct", 2),
			S(104952, 16972, "Predatory Strikes", 3),
			S(104938, 16934, "Ferocity", 4),
			S(104953, 1223246, "Rend and Tear", 5),
			S(113563, 1322605, "Shifting Power", 1),
			S(104924, 1223081, "Genesis", 5),
			S(104927, 1223082, "Nature's Majesty", 2),
			S(104929, 16819, "Nature's Reach", 2),
			S(104958, 17003, "Heart of the Wild", 5),
			S(104922, 17069, "Naturalist", 5),
			S(104919, 16833, "Natural Shapeshifter", 1),
		} },
		-- Feral as a BEAR (tank), 14 Dec 2026 (Rob via Sparring 14-12: "A en C"; used only when the player picked the bear
		-- button, ns.ForeverFeralBear, see Order() below). Research docs/forever/DRUID_BEER_TALENTEN_{A,B}_2026-12-14.md:
		-- every node/spell GEMETEN in DB2 1.60.1.71346 (tree 1089; Lacerate and Primal Bite by A and B, Reflection and
		-- Swiftmend by B), every step buyable (row gates and arrows, AFGELEID by B). Source = B's advice: the only guide for a
		-- tank WHILE levelling with an author, a date and all 51 points per level (build 1, 0/34/17). It is a hybrid: it also
		-- takes cat talents (Furor, Predatory Discipline, Shifting Power) and skips Thick Hide / Natural Reaction, which the
		-- pure bear lists take (undated sources).
		bear = { source = "Wowhead, Feral Druid Tank Leveling Guide by L0uki (updated 7 Dec 2026), bear",
			note = "Bear tank while levelling. Pure bear lists (no author or date) take Thick Hide and Natural Reaction "
				.. "instead of Furor, Predatory Discipline and Shifting Power.", steps = {
			S(104938, 16934, "Ferocity", 5),
			S(104939, 17056, "Furor", 3),
			S(104943, 17002, "Feral Swiftness", 2),
			S(104944, 1238122, "Feral Charge", 1),
			S(104948, 16998, "Savage Fury", 2),
			S(104946, 16942, "Sharpened Claws", 2),
			S(104949, 1328617, "Lacerate", 1),
			S(104951, 1328613, "Predatory Discipline", 1),
			S(104952, 16972, "Predatory Strikes", 3),
			S(104955, 17007, "Leader of the Pack", 1),
			S(104950, 1223242, "Natural Instinct", 2),
			S(104947, 16958, "Blood Frenzy", 1),
			S(104939, 17056, "Furor", 4),
			S(104953, 1223246, "Rend and Tear", 4),
			S(104939, 17056, "Furor", 5),
			S(104956, 407995, "Primal Bite", 1),
			S(113563, 1322605, "Shifting Power", 1),
			S(104958, 17003, "Heart of the Wild", 5),
			S(104922, 17069, "Naturalist", 5),
			S(104919, 16833, "Natural Shapeshifter", 3),
			S(104920, 17106, "Reflection", 3),
			S(104912, 18562, "Swiftmend", 1),
			S(104953, 1223246, "Rend and Tear", 5),
			S(104947, 16958, "Blood Frenzy", 2),
		} },
		-- Balance (band 1), 1 Dec 2026 (Rob via Sparring 01-12: "advies"): the levelling order of a Restoration Druid
		-- UNDER 40 (HEAL_LEVEL below; MH's Resto panel plays Moonfire/Wrath alone). wowfdb.com "Balance Druid: Leveling"
		-- (no author/date; written for build 71139 and Blizzard's 25 Nov Balance rework, read 1 Dec). Two independent
		-- mh-research rounds, 1 Dec: every node/spell pair GEMETEN in DB2 1.60.1.71139 (tree 1089, not the 1083 copies),
		-- row gates and edges walked OK. DB2 still has the pre-hotfix names (Improved Wrath 16814 = Starlight Wrath,
		-- Improved Moonfire 16821 = Moon and Stars, same ids: Wowhead tooltips) and Improved Starfire MaxRanks 5; Blizzard's
		-- hotfix of 25 Nov (news article 24315281) made it 2 points, so to = 2 (a client with 5 still moves on at 2).
		-- 13 Dec 2026 (Druid check A3 + B3): DB2 1.60.1.71346 now has Improved Starfire MaxRanks 2 too; the names are
		-- still Starlight Wrath / Moon and Stars. to = 2 stays right.
		[1] = { source = "wowfdb.com, Balance Druid levelling (read 1 Dec 2026)",
			note = "Written for Blizzard's 25 Nov Balance rework. Wowhead (26 Nov) takes Moon and Stars earlier and skips "
				.. "Improved Starfire; older lists (Maxroll, stillsixty, Zygor) still name Moonfury, which Blizzard removed.",
			steps = {
			S(104923, 16814, "Starlight Wrath", 5),
			S(104925, 16845, "Moonglow", 3),
			S(104924, 1223081, "Genesis", 2),
			S(104927, 1223082, "Nature's Majesty", 2),
			S(104928, 1223083, "Nature's Splendor", 1),
			S(104929, 16819, "Nature's Reach", 2),
			S(104931, 16821, "Moon and Stars", 2),
			S(104930, 5570, "Insect Swarm", 1),
			S(104933, 16850, "Improved Starfire", 2),
			S(104934, 16880, "Nature's Grace", 1),
			S(104935, 408248, "Eclipse", 3),
			S(104932, 16909, "Vengeance", 5),
			S(104924, 1223081, "Genesis", 3),
			S(104937, 24858, "Moonkin Form", 1),
		} },
		-- Restoration (band 3), healer second set (Dual Spec, 40): timesaver.gg Restoration, order from Maxroll
		-- (3 Nov 2026), checked on the live trees 13 Nov. Wild Growth (the 31-point talent) = step 12.
		[3] = { source = "timesaver.gg / Maxroll, Restoration (3 Nov 2026)", steps = {
			S(104958, 17003, "Heart of the Wild", 5),
			S(104922, 17069, "Naturalist", 5),
			S(104918, 1328621, "Bloom", 1),
			S(104916, 17104, "Gift of Nature", 4),
			S(104912, 18562, "Swiftmend", 1),
			S(104914, 17111, "Improved Rejuvenation", 3),
			S(104916, 17104, "Gift of Nature", 5),
			S(104911, 1309631, "Living Spirit", 3),
			S(104921, 17116, "Nature's Swiftness", 1),
			S(104920, 17106, "Reflection", 3),
			S(104913, 17074, "Improved Regrowth", 3),
			S(104910, 408120, "Wild Growth", 1),
			S(104924, 1223081, "Genesis", 5),
			S(104927, 1223082, "Nature's Majesty", 2),
			S(104925, 16845, "Moonglow", 3),
			S(104928, 1223083, "Nature's Splendor", 1),
			S(104913, 17074, "Improved Regrowth", 5),
			S(104909, 17123, "Improved Tranquility", 2),
			S(104915, 24968, "Tranquil Spirit", 5),
		} },
	},
	-- Hunter, tree 1091 (mh-research 21 Nov 2026, DB2 71037; tab 1 Beast Mastery, 2 Marksmanship, 3 Survival; edges
	-- and row gates checked; bouwchat re-checked 129621→104960, 129622→104961). No second order: no clear advice for
	-- another spec in groups.
	HUNTER = {
		-- Beast Mastery (band 1): Mobalytics "Hunter Leveling Guide" by Feor (18 Nov 2026), 31/20/0.
		[1] = { source = "Mobalytics, Hunter levelling guide by Feor (18 Nov 2026)",
			note = "The guides level as Beast Mastery (Icy Veins, Wowhead, Mobalytics, Maxroll); Wowhead adds that all "
				.. "three trees work.", steps = {
			S(104960, 19552, "Deadly Aspects", 5),
			S(104975, 1223755, "Focused Fire", 2),
			S(104972, 24443, "Improved Revive Pet", 2),
			S(104976, 19583, "Endurance Training", 1),
			S(104973, 19559, "Pathfinding", 2),
			S(104970, 19596, "Bestial Swiftness", 1),
			S(104969, 19616, "Unleashed Fury", 2),
			S(104966, 1293241, "Summon Hawk", 1),
			S(104969, 19616, "Unleashed Fury", 4),
			S(104967, 19598, "Ferocity", 2),
			S(104964, 19577, "Intimidation", 1),
			S(104963, 19590, "Bestial Discipline", 2),
			S(104967, 19598, "Ferocity", 5),
			S(104962, 19621, "Frenzy", 4),
			S(104961, 19574, "Bestial Wrath", 1),
			S(105011, 19426, "Lethal Attacks", 5),
			S(105008, 1223984, "Careful Aim", 5),
			S(105005, 415405, "Rapid Killing", 2),
			S(105013, 19498, "Hawk Eye", 3),
			S(105004, 1299346, "Trueshot Aura", 1),
			S(105002, 19485, "Mortal Shots", 4),
		} },
		-- Marksmanship (band 2): 15/36/0. `skips` = a talent this order leaves out while most other sites take it: one line on
		-- the Talents page (Sparring 27-12: "in /mh talent kijkt bijna niemand"). Id and levels: rounds A and B.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[2] = { source = "timesaver.gg, Marksmanship levelling build (5 Dec 2026)",
			note = "This order never takes Sniper Shot: its author puts those points in damage that always works while levelling. Most other guides take Sniper Shot at 40 to 47.",
			skips = { spell = 1310687, name = "Sniper Shot", from = 40, to = 47 }, steps = {
			S(105011, 19426, "Lethal Attacks", 5),
			S(105008, 1223984, "Careful Aim", 5),
			S(105005, 415405, "Rapid Killing", 2),
			S(105009, 19416, "Efficiency", 3),
			S(105004, 1299346, "Trueshot Aura", 1),
			S(105002, 19485, "Mortal Shots", 4),
			S(104999, 1223987, "Rapid Recuperation", 2),
			S(105002, 19485, "Mortal Shots", 5),
			S(105009, 19416, "Efficiency", 5),
			S(104998, 19507, "Ranged Weapon Specialization", 5),
			S(104960, 19552, "Deadly Aspects", 5),
			S(104975, 1223755, "Focused Fire", 2),
			S(104976, 19583, "Endurance Training", 3),
			S(104970, 19596, "Bestial Swiftness", 1),
			S(105000, 19503, "Scatter Shot", 1),
			S(104969, 19616, "Unleashed Fury", 4),
			S(105006, 19454, "Improved Arcane Shot", 5),
		} },
		-- Survival (band 3): 0/17/34.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[3] = { source = "timesaver.gg, Survival levelling build (5 Dec 2026)",
			note = "The guides disagree about the first 20 points: this one opens with Lethal Attacks, most others with Improved Tracking.", steps = {
			S(105011, 19426, "Lethal Attacks", 5),
			S(104996, 24293, "Improved Tracking", 5),
			S(104993, 19159, "Savage Strikes", 2),
			S(104992, 19255, "Survivalist", 3),
			S(104987, 19290, "Surefooted", 3),
			S(104991, 19239, "Clever Traps", 2),
			S(110861, 1310627, "Predator's Edge", 5),
			S(104981, 1317257, "Strider Kick", 1),
			S(104985, 1310532, "Expose Prey", 2),
			S(110860, 1310496, "Survivalist's Discipline", 2),
			S(110859, 19168, "Lightning Reflexes", 5),
			S(104984, 1310533, "Lacerating Strikes", 1),
			S(104983, 440529, "Resourcefulness", 1),
			S(104988, 19376, "Survival Tactics", 2),
			S(105008, 1223984, "Careful Aim", 5),
			S(105007, 415370, "Lone Wolf", 1),
			S(110870, 1310661, "Improved Stings", 3),
			S(105009, 19416, "Efficiency", 1),
			S(105002, 19485, "Mortal Shots", 2),
		} },
	},
	-- Rogue, tree 1111 (mh-research 21 Nov 2026, DB2 71037; tab 1 Assassination, 2 Combat, 3 Subtlety; edges and row
	-- gates checked; bouwchat re-checked 130470→105741, 130453→105724). The other two directions: 27 Dec 2026.
	ROGUE = {
		-- Combat (band 2): Mobalytics "Rogue Leveling Guide" by Djexde (12 Nov 2026), 16/35/0; his Combat guide of
		-- 5 Nov gives the same order.
		[2] = { source = "Mobalytics, Rogue levelling guide by Djexde (12 Nov 2026)",
			note = "The guides level as Combat (Icy Veins, Mobalytics, Method, Fextralife). Method takes Flawless "
				.. "Execution earlier and Flash of Steel later.", steps = {
			S(105723, 14144, "Remorseless Attacks", 2),
			S(105741, 13732, "Efficient Strikes", 2),
			S(105708, 14162, "Coup de Grace", 3),
			S(105738, 13713, "Deflection", 3),
			S(105737, 13705, "Precision", 2),
			S(105735, 14251, "Riposte", 1),
			S(105737, 13705, "Precision", 3),
			S(105736, 13742, "Endurance", 2),
			S(113398, 13712, "Lightning Reflexes", 1),
			S(105726, 30919, "Weapon Expertise", 2),
			S(105730, 18427, "Aggression", 3),
			S(105728, 13877, "Blade Flurry", 1),
			S(113635, 13715, "Dual Wield Specialization", 2),
			S(105727, 13960, "Hack and Slash", 2),
			S(105740, 1329284, "Flash of Steel", 5),
			S(105724, 13750, "Adrenaline Rush", 1),
			S(105727, 13960, "Hack and Slash", 5),
			S(105722, 14138, "Malice", 3),
			S(105739, 14165, "Improved Slice and Dice", 3),
			S(105722, 14138, "Malice", 5),
			S(105720, 14983, "Vigor", 2),
			S(105718, 1329256, "Blood Splatter", 1),
			S(105716, 14128, "Lethality", 2),
			S(105715, 14177, "Cold Blood", 1),
			S(108100, 1310711, "Flawless Execution", 1),
		} },
		-- Assassination (band 1): 31/16/4.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[1] = { source = "timesaver.gg, Assassination levelling build (3 Nov 2026, checked again in December)",
			note = "Starts partly in Combat, Mutilate at 56; other guides take Mutilate at 40. Most guides level as Combat.", steps = {
			S(105723, 14144, "Remorseless Attacks", 2),
			S(105741, 13732, "Efficient Strikes", 2),
			S(105708, 14162, "Coup de Grace", 3),
			S(105719, 1224716, "Puncturing Wounds", 3),
			S(105737, 13705, "Precision", 3),
			S(105722, 14138, "Malice", 3),
			S(105739, 14165, "Improved Slice and Dice", 3),
			S(105721, 14156, "Ruthlessness", 2),
			S(105722, 14138, "Malice", 5),
			S(105716, 14128, "Lethality", 2),
			S(105721, 14156, "Ruthlessness", 3),
			S(105715, 14177, "Cold Blood", 1),
			S(105736, 13742, "Endurance", 2),
			S(105738, 13713, "Deflection", 2),
			S(108100, 1310711, "Flawless Execution", 1),
			S(105713, 14113, "Improved Poisons", 4),
			S(105712, 1329328, "Venom", 1),
			S(113633, 14179, "Relentless Strikes", 5),
			S(105710, 14186, "Seal Fate", 3),
			S(105713, 14113, "Improved Poisons", 5),
			S(105709, 399956, "Mutilate", 1),
			S(105760, 14057, "Opportunity", 4),
		} },
		-- Subtlety (band 3): 7/13/31. 27 Dec 2026: round A2 and Rob's own screenshot of the page's Talent Order agree on every
		-- level (via Sparring 27-12); ids, gates, prerequisites GEMETEN in DB2 71619.
		[3] = { source = "Wowhead, Subtlety levelling guide by warstry (24 Dec 2026)",
			note = "The guides differ a lot for Subtlety; timesaver.gg mixes in much more Combat and has no Death Mark. Most guides level as Combat.", steps = {
			S(105741, 13732, "Efficient Strikes", 2),
			S(105723, 14144, "Remorseless Attacks", 2),
			S(105760, 14057, "Opportunity", 5),
			S(105745, 14082, "Dirty Deeds", 2),
			S(105756, 13975, "Camouflage", 3),
			S(105752, 14171, "Serrated Blades", 3),
			S(105743, 14183, "Premeditation", 1),
			S(105755, 13976, "Initiative", 1),
			S(105754, 14278, "Ghostly Strike", 1),
			S(105755, 13976, "Initiative", 3),
			S(105753, 13981, "Elusiveness", 2),
			S(105748, 16511, "Hemorrhage", 1),
			S(105746, 14185, "Preparation", 1),
			S(105757, 1224782, "Dirty Tricks", 2),
			S(110867, 1310728, "Quick Getaway", 1),
			S(105750, 1329286, "Boot Knife", 5),
			S(110866, 1316709, "Death Mark", 1),
			S(105708, 14162, "Coup de Grace", 3),
			S(105722, 14138, "Malice", 5),
			S(105738, 13713, "Deflection", 3),
			S(113398, 13712, "Lightning Reflexes", 2),
			S(105735, 14251, "Riposte", 1),
			S(105736, 13742, "Endurance", 2),
		} },
	},
	-- Priest, tree 1114 (mh-research 21 Nov 2026, DB2 71037; tab 1 Discipline, 2 Holy, 3 Shadow; edges and row gates
	-- checked; bouwchat re-checked 130546→105817, 137847→110855). Holy Specialization = node 110855 (105865 is a stray).
	PRIEST = {
		-- Shadow (band 3): MMOJUGG "WoW Forever Priest Leveling Guide 1-60" (13 Nov 2026), 20/0/31.
		-- 13 Dec 2026 (Rob via Sparring 13-12: "A en ja"): Wand Specialization moved from first to right after Shadowform,
		-- so this order meets the levels How you play names: Mind Flay 20 (10 Shadow points), Vampiric Embrace 25 (15),
		-- Shadowform 40 (30). One point per level from 10 (AFGELEID); the 2 wand points then land at 41-42.
		[3] = { source = "MMOJUGG, Priest levelling guide (13 Nov 2026), Wand Specialization moved after Shadowform",
			note = "Every guide levels as Shadow; Icy Veins and Mobalytics stay Discipline-heavy until 40, then respec. "
				.. "This order takes Mind Flay at 20, Vampiric Embrace at 25 and Shadowform at 40, Wand Specialization "
				.. "after that: if the game refuses Vampiric Embrace at 25, MH names the next talent.", steps = {
			S(105833, 15270, "Spirit Tap", 5),
			S(105830, 15275, "Improved Shadow Word: Pain", 2),
			S(110851, 15260, "Shadow Focus", 3),
			S(105826, 15407, "Mind Flay", 1),
			S(105825, 1225139, "Improved Mind Flay", 2),
			S(105831, 15273, "Improved Mind Blast", 2),
			S(105820, 15286, "Vampiric Embrace", 1),
			S(105821, 15257, "Shadow Weaving", 3),
			S(110851, 15260, "Shadow Focus", 4),
			S(105819, 1309950, "Devouring Contagion", 2),
			S(110851, 15260, "Shadow Focus", 5),
			S(105831, 15273, "Improved Mind Blast", 4),
			S(105818, 15259, "Darkness", 5),
			S(105817, 15473, "Shadowform", 1),
			S(105850, 14524, "Wand Specialization", 2),
			S(105849, 1225132, "Twin Disciplines", 5),
			S(105837, 18551, "Mental Strength", 3),
			S(105843, 14521, "Meditation", 3),
			S(105844, 14751, "Inner Focus", 1),
			S(105842, 14520, "Mental Agility", 3),
			S(105846, 14748, "Improved Power Word: Shield", 3),
		} },
		-- Holy (band 2), healer second set (Dual Spec, 40): warcraftmaps.com "Holy Priest Guide" by Miisuto (checked
		-- 17 Nov 2026), 18/33/0. Prayer of Mending (the 31-point talent) = step 14.
		[2] = { source = "warcraftmaps.com, Holy Priest guide (17 Nov 2026)",
			note = "For dungeons 4 sources pick Holy, 2 pick Discipline.", steps = {
			S(110855, 14889, "Holy Specialization", 5),
			S(105863, 18530, "Divine Fury", 5),
			S(105866, 14908, "Improved Renew", 3),
			S(105862, 15237, "Holy Nova", 1),
			S(105861, 27811, "Blessed Recovery", 1),
			S(105858, 14912, "Improved Healing", 3),
			S(105856, 1328569, "Holy Binding", 1),
			S(105860, 14892, "Inspiration", 1),
			S(105854, 20711, "Spirit of Redemption", 1),
			S(105853, 14901, "Spiritual Guidance", 4),
			S(105852, 14898, "Spiritual Healing", 3),
			S(105853, 14901, "Spiritual Guidance", 5),
			S(105855, 1317006, "Litany of Light", 1),
			S(105851, 401859, "Prayer of Mending", 1),
			S(105860, 14892, "Inspiration", 3),
			S(105849, 1225132, "Twin Disciplines", 5),
			S(105837, 18551, "Mental Strength", 5),
			S(105844, 14751, "Inner Focus", 1),
			S(105843, 14521, "Meditation", 3),
			S(105842, 14520, "Mental Agility", 3),
			S(105846, 14748, "Improved Power Word: Shield", 1),
		} },
		-- Discipline (band 1), healer set: 36/15/0. The guide means it from 40, after a talent reset; under 40 MH follows Shadow (HEAL_LEVEL).
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[1] = { source = "timesaver.gg, Discipline healer build for 40 to 60 (5 Dec 2026)",
			note = "Written for healing dungeons from 40, after a talent reset.", steps = {
			S(105850, 14524, "Wand Specialization", 2),
			S(105849, 1225132, "Twin Disciplines", 3),
			S(110852, 1309957, "Holy Precision", 1),
			S(105849, 1225132, "Twin Disciplines", 5),
			S(105837, 18551, "Mental Strength", 2),
			S(105844, 14751, "Inner Focus", 1),
			S(105843, 14521, "Meditation", 3),
			S(105846, 14748, "Improved Power Word: Shield", 3),
			S(105839, 402000, "Soul Warding", 1),
			S(105842, 14520, "Mental Agility", 2),
			S(105834, 402174, "Penance", 1),
			S(105835, 425280, "Renewed Hope", 5),
			S(105840, 431622, "Divine Aegis", 3),
			S(105842, 14520, "Mental Agility", 3),
			S(105836, 10060, "Power Infusion", 1),
			S(110855, 14889, "Holy Specialization", 5),
			S(105863, 18530, "Divine Fury", 5),
			S(105867, 14913, "Twilight Focus", 3),
			S(110853, 1309969, "Power in Light", 5),
			S(105866, 14908, "Improved Renew", 2),
		} },
	},
	-- Mage, tree 1112 (mh-research 21 Nov 2026, DB2 71037; tab 1 Arcane, 2 Fire, 3 Frost; edges and row gates checked;
	-- bouwchat re-checked 130491→105762). No second order: the guides do not agree on a group tree.
	MAGE = {
		-- Frost (band 3): GrindClassic "Frost Mage leveling build" (20 Nov 2026), 18/0/33.
		[3] = { source = "GrindClassic, Frost Mage levelling build (20 Nov 2026)",
			note = "Nearly every guide levels as Frost; Arcane and Fire have their own guides too.", steps = {
			S(105779, 11070, "Improved Frostbolt", 5),
			S(105778, 29438, "Precision", 2),
			S(105774, 11071, "Frostbite", 3),
			S(105767, 1312002, "Ice Lance", 1),
			S(105777, 11207, "Ice Shards", 4),
			S(105768, 11170, "Shatter", 3),
			S(105777, 11207, "Ice Shards", 5),
			S(105769, 11958, "Ice Block", 1),
			S(105764, 400647, "Fingers of Frost", 2),
			S(105770, 16757, "Arctic Reach", 2),
			S(105766, 12472, "Cold Snap", 1),
			S(105772, 11160, "Frost Channeling", 3),
			S(105778, 29438, "Precision", 3),
			S(105765, 11190, "Improved Cone of Cold", 1),
			S(105762, 11426, "Ice Barrier", 1),
			S(105815, 6057, "Wand Specialization", 2),
			S(105802, 28574, "Arcane Resilience", 3),
			S(105809, 400588, "Missile Barrage", 2),
			S(105812, 11210, "Arcane Subtlety", 2),
			S(105810, 11213, "Arcane Concentration", 1),
			S(105806, 400574, "Arcane Blast", 1),
			S(105810, 11213, "Arcane Concentration", 5),
			S(105803, 18462, "Arcane Meditation", 3),
			S(105765, 11190, "Improved Cone of Cold", 3),
		} },
		-- Arcane (band 1): 36/12/3. Rounds A and B4 (blind) read the same list, both through search text.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[1] = { source = "Wowhead, Arcane levelling guide by Foolipe (5 Dec 2026)",
			note = "Most guides level as Frost.", steps = {
			S(105815, 6057, "Wand Specialization", 2),
			S(105778, 29438, "Precision", 1),
			S(105813, 11237, "Improved Channeling", 3),
			S(105809, 400588, "Missile Barrage", 2),
			S(105812, 11210, "Arcane Subtlety", 2),
			S(105813, 11237, "Improved Channeling", 4),
			S(105806, 400574, "Arcane Blast", 1),
			S(105813, 11237, "Improved Channeling", 5),
			S(105810, 11213, "Arcane Concentration", 3),
			S(113627, 1326079, "Arcane Wrath", 1),
			S(105810, 11213, "Arcane Concentration", 5),
			S(105803, 18462, "Arcane Meditation", 3),
			S(105778, 29438, "Precision", 2),
			S(105800, 11232, "Arcane Mind", 5),
			S(105801, 12043, "Presence of Mind", 1),
			S(105807, 11242, "Arcane Impact", 3),
			S(105799, 15058, "Arcane Instability", 3),
			S(105795, 11069, "Accelerant", 5),
			S(105796, 18459, "Incineration", 5),
			S(105798, 12042, "Arcane Power", 1),
			S(105778, 29438, "Precision", 3),
			S(105808, 11247, "Arcane Geometry", 2),
			S(105797, 11078, "Improved Fire Blast", 2),
		} },
		-- Fire (band 2): 18/31/2; timesaver.gg (23 Dec 2026) gives the same list.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[2] = { source = "Wowhead, Fire levelling guide by Foolipe (5 Dec 2026)",
			note = "Goes into Arcane at 30 to 38 and takes Combustion at 50; other guides stay in Fire and take it at about 40. Most guides level as Frost.", steps = {
			S(105795, 11069, "Accelerant", 5),
			S(105778, 29438, "Precision", 1),
			S(105796, 18459, "Incineration", 5),
			S(105790, 11366, "Pyroblast", 1),
			S(105797, 11078, "Improved Fire Blast", 2),
			S(105794, 11119, "Ignite", 2),
			S(105786, 400624, "Heating Up", 1),
			S(105794, 11119, "Ignite", 5),
			S(105813, 11237, "Improved Channeling", 5),
			S(105809, 400588, "Missile Barrage", 2),
			S(105812, 11210, "Arcane Subtlety", 2),
			S(105793, 11100, "Flame Throwing", 2),
			S(105784, 11115, "Critical Mass", 3),
			S(105789, 11083, "Burning Soul", 1),
			S(105782, 11124, "Fire Power", 3),
			S(105789, 11083, "Burning Soul", 3),
			S(105781, 11129, "Combustion", 1),
			S(105778, 29438, "Precision", 2),
			S(105810, 11213, "Arcane Concentration", 5),
			S(105806, 400574, "Arcane Blast", 1),
			S(105803, 18462, "Arcane Meditation", 3),
		} },
	},
	-- Warlock, tree 1116 (mh-research 21 Nov 2026, DB2 71037; tab 1 Affliction, 2 Demonology, 3 Destruction; edges and
	-- row gates checked; bouwchat re-checked 130639→105909, 130604→105874). Grim Reach = node 105923.
	WARLOCK = {
		-- Affliction (band 1): Mobalytics "Warlock Leveling Guide" by Crix (updated 20-21 Nov 2026), 40/11/0.
		[1] = { source = "Mobalytics, Warlock levelling guide by Crix (21 Nov 2026)",
			note = "The guides level as Affliction; Crix names Affliction and Demonology as the best two.", steps = {
			S(105924, 17810, "Improved Corruption", 5),
			S(105925, 18174, "Suppression", 4),
			S(105922, 437032, "Soul Harvest", 2),
			S(105919, 18827, "Improved Bane of Agony", 2),
			S(105920, 403511, "Improved Drains", 3),
			S(105918, 17783, "Fel Concentration", 3),
			S(105923, 18218, "Grim Reach", 1),
			S(105912, 18265, "Siphon Life", 1),
			S(105911, 17804, "Soul Siphon", 3),
			S(105923, 18218, "Grim Reach", 2),
			S(105910, 18271, "Shadow Mastery", 5),
			S(105909, 1316697, "Wrack", 1),
			S(105907, 18697, "Demonic Embrace", 5),
			S(105903, 18731, "Fel Vitality", 3),
			S(105902, 1235316, "Demonic Aegis", 2),
			S(105900, 18788, "Demonic Sacrifice", 1),
			S(105916, 18288, "Amplify Curse", 1),
			S(105913, 18223, "Curse of Exhaustion", 1),
			S(105917, 427712, "Pandemic", 3),
			S(110876, 1310949, "Malevolence", 4),
		} },
		-- Destruction (band 3), for players who choose it (3 guides: Destruction for dungeons from 40): wofwforever
		-- (Seren) "Destruction, level 10 to 60: point by point" (9 Nov 2026). Incinerate = step 13.
		[3] = { source = "wofwforever, Destruction point by point (9 Nov 2026)",
			note = "Three guides say Destruction for dungeons from 40; others name Demonology or keep Affliction.", steps = {
			S(105888, 17788, "Bane", 5),
			S(105887, 17778, "Cataclysm", 3),
			S(105885, 1225220, "Molten Skin", 2),
			S(105884, 17877, "Shadowburn", 1),
			S(105883, 17959, "Ruin", 4),
			S(105880, 1293817, "Conflagrate", 1),
			S(105883, 17959, "Ruin", 5),
			S(105879, 17927, "Agonizing Flames", 3),
			S(105876, 1225228, "Bane of Havoc", 1),
			S(105877, 412751, "Fire and Brimstone", 3),
			S(105885, 1225220, "Molten Skin", 3),
			S(105875, 426316, "Shadow and Flame", 5),
			S(105874, 412758, "Incinerate", 1),
			S(105885, 1225220, "Molten Skin", 5),
			S(105889, 17793, "Improved Shadow Bolt", 5),
			S(105882, 18135, "Intensity", 3),
			S(105881, 17917, "Destructive Reach", 2),
			S(105886, 18119, "Aftermath", 3),
			S(105907, 18697, "Demonic Embrace", 5),
		} },
		-- Demonology (band 2): 15/36/0. Wowhead (Zephan, 22 Dec 2026) is close: the same at 10-19 and 35-45.
		-- 27 Dec 2026, rounds A and B (docs/forever/TALENT_ORDER_*_2026-12-27.md); ids, gates, prerequisites GEMETEN in DB2 71619.
		[2] = { source = "timesaver.gg, Demonology levelling build (5 Dec 2026)",
			note = "Several guides start as Affliction and change to Demonology later.", steps = {
			S(105906, 18769, "Unholy Power", 5),
			S(105899, 1225214, "Demonic Energies", 2),
			S(105903, 18731, "Fel Vitality", 3),
			S(105901, 18754, "Improved Sayaad", 3),
			S(105898, 18709, "Master Summoner", 2),
			S(105896, 1293695, "Demonic Brand", 3),
			S(105895, 18708, "Fel Domination", 1),
			S(105900, 18788, "Demonic Sacrifice", 1),
			S(105892, 19028, "Soul Link", 1),
			S(105893, 412732, "Demonic Knowledge", 3),
			S(105905, 18703, "Improved Health Funnel", 1),
			S(105891, 23785, "Master Demonologist", 5),
			S(105890, 425464, "Demonic Pact", 1),
			S(105924, 17810, "Improved Corruption", 5),
			S(105925, 18174, "Suppression", 4),
			S(105907, 18697, "Demonic Embrace", 5),
			S(105921, 18182, "Improved Life Tap", 2),
			S(105917, 427712, "Pandemic", 3),
			S(105925, 18174, "Suppression", 5),
		} },
	},
}
ns.FOREVER_TALENT_ORDERS = ORDERS -- the offline check reads it

function ns.IsForeverTalentNextOn()
	return not (type(ns.db) == "table" and ns.db.foreverTalentNext == false)
end

function ns.SetForeverTalentNext(on)
	if type(ns.db) ~= "table" then
		return
	end
	-- plain branches (lint [29])
	if on then
		ns.db.foreverTalentNext = nil
	else
		ns.db.foreverTalentNext = false
	end
end

local function num(v)
	if type(v) == "number" and not (issecretvalue and issecretvalue(v)) then
		return v
	end
	return nil
end

--- The config for this class's tree, or nil + why.
local function Config(tree)
	if not (C_Traits and C_Traits.GetNodeInfo) then
		return nil, "no C_Traits"
	end
	local cfg
	if C_ClassTalents and C_ClassTalents.GetActiveConfigID then
		local ok, v = pcall(C_ClassTalents.GetActiveConfigID)
		if ok and num(v) then
			cfg = v
		end
	end
	if cfg and C_Traits.GetConfigInfo then
		local ok, info = pcall(C_Traits.GetConfigInfo, cfg)
		local has = false
		for _, t in ipairs(ok and type(info) == "table" and info.treeIDs or {}) do
			if t == tree then
				has = true
			end
		end
		if not has then
			cfg = nil
		end
	end
	if not cfg and C_Traits.GetConfigIDByTreeID then
		local ok, v = pcall(C_Traits.GetConfigIDByTreeID, tree)
		if ok and num(v) and v > 0 then
			cfg = v
		end
	end
	if not cfg then
		return nil, "no talent config"
	end
	return cfg
end

--- Unused class talent points, or nil + why.
local function FreePoints(cfg, tree)
	if not C_Traits.GetTreeCurrencyInfo then
		return nil, "no GetTreeCurrencyInfo"
	end
	local ok, list = pcall(C_Traits.GetTreeCurrencyInfo, cfg, tree, false)
	if not (ok and type(list) == "table") then
		return nil, ok and "no currency info" or ("error: " .. tostring(list))
	end
	local pick
	for _, c in ipairs(list) do
		if type(c) == "table" and c.traitCurrencyID == TALENT_CURRENCY then
			pick = c
		end
	end
	pick = pick or list[1]
	if type(pick) ~= "table" or num(pick.quantity) == nil then
		return nil, "currency quantity not readable"
	end
	return pick.quantity, nil, pick.traitCurrencyID
end

local function Ranks(cfg, node)
	local ok, info = pcall(C_Traits.GetNodeInfo, cfg, node)
	if not (ok and type(info) == "table") then
		return nil, nil
	end
	-- Third value: false only when the client SAYS it cannot be bought now (canPurchaseRank, a boolean in the node info;
	-- AFGELEID from Blizzard's talent UI, not measured in Forever). nil = the client did not say: treat as buyable.
	local can = info.canPurchaseRank
	if issecretvalue and issecretvalue(can) then
		can = nil
	end
	return num(info.ranksPurchased) or num(info.currentRank), num(info.maxRanks), can
end

local function SpellName(id, fallback)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return fallback
end

-- 1 Dec 2026 (Rob via Sparring 01-12, "a en b"; Rob: "als ik alle guides bekijk ... beginnen ze allemaal met [Wand]
-- Specialization. Waarom wijken wij af?"): a HEALER direction (ForeverHowToPlay.lua roles with healer = true) showed the
-- healer set from level 10, while that set is written as the second set for Dual Spec at 40 (FWIW_DUALSPEC_B).
-- A: under 40 a healer direction follows a levelling order (HEAL_LEVEL = the band of that order); from 40 the healer order.
-- B: a switch per character, "I heal dungeons from the start" (ns.db.foreverHealEarly[GUID]), off by default: then the
-- healer order shows before 40 too.
local HEALER_BAND = { PRIEST = { [1] = true, [2] = true }, SHAMAN = { [3] = true }, DRUID = { [3] = true },
	PALADIN = { [1] = true } }
-- DRUID 1 = Balance (1 Dec 2026, Rob "advies": the Resto panel plays as a caster alone, so the talents follow Balance)
local HEAL_LEVEL = { PRIEST = 3, SHAMAN = 2, DRUID = 1, PALADIN = 3 }
local DUAL_SPEC_LEVEL = 40 -- FWIW_DUALSPEC_B: "From level 40 your class trainer sells it"

local function CharGUID()
	return (UnitGUID and UnitGUID("player")) or (UnitName and UnitName("player")) or "?"
end

function ns.IsForeverHealEarlyOn()
	local t = type(ns.db) == "table" and ns.db.foreverHealEarly
	return type(t) == "table" and t[CharGUID()] == true
end

function ns.SetForeverHealEarly(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverHealEarly = ns.db.foreverHealEarly or {}
	if on then
		ns.db.foreverHealEarly[CharGUID()] = true
	else
		ns.db.foreverHealEarly[CharGUID()] = nil
	end
end

--- Is this class + band a healer direction?
function ns.IsForeverHealerBand(cls, band)
	return HEALER_BAND[cls] and band and HEALER_BAND[cls][band] or false
end

--- The order for this character: order, band, where the band came from.
local function Order()
	local _, cls = UnitClass("player")
	local band, src
	if ns.GetForeverDirection then
		band = ns.GetForeverDirection()
		src = band and "your direction"
	end
	if band and HEALER_BAND[cls] and HEALER_BAND[cls][band] and HEAL_LEVEL[cls] then
		local lvl = UnitLevel and UnitLevel("player") or 0
		local noHealOrder = not (ORDERS[cls] and ORDERS[cls][band])
		if lvl < DUAL_SPEC_LEVEL and not ns.IsForeverHealEarlyOn() and not noHealOrder then
			band, src = HEAL_LEVEL[cls], "healer, under 40: levelling tree"
		elseif noHealOrder then
			-- 2 Dec 2026 evening (mini round A T1 + B T2, both): also UNDER 40 these two get the honest line, not
			-- FTALENT_HEAL_LEVEL, which promised a healer order from 40 and the "heal from the start" switch.
			-- 2 Dec 2026 (Rob via Sparring 02-12: "We volgen even jouw advies", option b): Holy Paladin and Discipline
			-- Priest have no healer order yet (GEMETEN: no ORDERS band 1). Before, from 40 (or with "heal from the start")
			-- the talent line went silent; now the levelling order stays, and the line says so (FTALENT_HEAL_NOORDER).
			-- 27 Dec 2026: both have a healer order now, so no direction lands here today; kept for a direction without one.
			band, src = HEAL_LEVEL[cls], "healer, no healer order yet: levelling tree"
		end
	end
	if not band then
		band, src = DEFAULT[cls], "no direction chosen: the class's levelling tree"
	end
	local byClass = ORDERS[cls]
	-- 14 Dec 2026 (Rob via Sparring 14-12: "A en C"): a Feral who chose the bear gets the bear order (ns.ForeverFeralBear,
	-- ForeverDirection.lua). Same tree, same band; only the order differs. src stays "your direction" (the line needs no
	-- "choose a direction" hint); /mh talent prints the order's source, which names the bear.
	if cls == "DRUID" and band == 2 and byClass and byClass.bear and ns.ForeverFeralBear and ns.ForeverFeralBear() then
		return byClass.bear, band, src, cls
	end
	return byClass and band and byClass[band], band, src, cls
end

--- The decision: { free, step, cur, max, name, order, band, src, why }.
--- ignoreFree (14 Dec 2026, "/mh talent glow test"): name the next step even without an unused point.
--- ignoreSwitch (27 Dec 2026): the Talents page and the level card do not follow the switch of the Do this now line.
function ns.ForeverTalentNextState(ignoreFree, ignoreSwitch)
	local st = {}
	if not ignoreSwitch and not ns.IsForeverTalentNextOn() then
		st.why = "switched off (Quiet helpers)"
		return st
	end
	local order, band, src, cls = Order()
	st.band, st.src, st.class = band, src, cls
	if not order then
		-- 27 Dec 2026: say so instead of staying silent (ForeverTalentNextLine), but only with a free point
		st.noOrder = true
		st.why = "no talent order for this class and tree yet"
		local cfg = Config(TREE[cls])
		if cfg then
			st.config = cfg
			st.free = FreePoints(cfg, TREE[cls])
		end
		return st
	end
	st.order = order
	local tree = TREE[cls]
	local cfg, whyC = Config(tree)
	if not cfg then
		st.why = whyC
		return st
	end
	st.config = cfg
	local free, whyF, cur = FreePoints(cfg, tree)
	st.free, st.currency = free, cur
	if free == nil and not ignoreFree then
		st.why = "unused points not readable (" .. tostring(whyF) .. ") — silent on purpose"
		return st
	end
	if (free or 0) < 1 and not ignoreFree then
		st.why = "no unused talent point"
		return st
	end
	-- 21 Nov 2026 (Shaman: the guides take Stormstrike at 25, the client's SpellLevels still says 40 — GEMETEN by
	-- mh-research; which one the game follows is not measured): the FIRST step that is not done and that the client does
	-- not refuse. A refused step is skipped and named in the reason; if every open step is refused, the first one is named.
	local firstOpen, skipped
	for i, s in ipairs(order.steps) do
		local have, max, can = Ranks(cfg, s.node)
		if have == nil then
			st.why = ("node %d (%s) not readable"):format(s.node, s.name)
			return st
		end
		if have < s.to then
			firstOpen = firstOpen or { s = s, i = i, have = have, max = max }
			if can == false then
				skipped = skipped or s.name
			else
				st.step, st.index, st.cur, st.max = s, i, have, max or s.to
				st.name = SpellName(s.spell, s.name)
				st.why = ("step %d of %d: %s has %d, the order wants %d"):format(i, #order.steps, s.name, have, s.to)
					.. (skipped and (" (skipped " .. skipped .. ": the game says it cannot be bought yet)") or "")
				return st
			end
		end
	end
	if firstOpen then
		local s = firstOpen.s
		st.step, st.index, st.cur, st.max = s, firstOpen.i, firstOpen.have, firstOpen.max or s.to
		st.name = SpellName(s.spell, s.name)
		st.why = ("step %d: %s — the game says no open step can be bought now; named anyway"):format(firstOpen.i, s.name)
		return st
	end
	st.why = "every step of the order is done"
	return st
end

--- "Open Talents with N." = the player's own key for the game's TOGGLETALENTS binding, or that there is none.
local function KeySentence()
	local key
	if GetBindingKey then
		local ok, k = pcall(GetBindingKey, "TOGGLETALENTS")
		if ok and type(k) == "string" and k ~= "" then
			key = k
		end
	end
	if not key then
		return ns:L("FTALENT_KEY_NONE")
	end
	if GetBindingText then
		local ok, t = pcall(GetBindingText, key)
		if ok and type(t) == "string" and t ~= "" then
			key = t
		end
	end
	return ns:L("FTALENT_KEY_FMT"):format(key)
end

--- 27 Dec 2026 (Rob via Sparring 27-12: "Ja, dat is een goed idee. Laten we het doen."; a player in the Forever survey
--- looked for a talent build and never found this): the whole order for the Talents page (ForeverOverview.lua). Same
--- ORDERS, same Order() and same next step as the Do this now line; its switch and a free point do not matter here.
--- @return { title, chosen, order, src, free, readable, skips, done, total, index, first, firstHint,
---   rows = { { name, spell, have, to, from, till, state, part } }, others }
function ns.ForeverTalentPage()
	local order, band, src, cls = Order()
	local function TreeTitle(b, isBear)
		local n = ns.ForeverSpecName and ns.ForeverSpecName(cls, b) or ("#" .. tostring(b))
		return isBear and ns:L("FDIR_DRUID_BEAR_FMT"):format(n) or n
	end
	local byClass = ORDERS[cls] or {}
	local page = { order = order, src = src, band = band, rows = {}, others = {}, done = 0, total = 0,
		title = TreeTitle(band, order ~= nil and order == byClass.bear) }
	if not order then
		for b = 1, 3 do
			if byClass[b] then
				page.others[#page.others + 1] = TreeTitle(b)
			end
		end
	end
	local st = ns.ForeverTalentNextState(true, true)
	page.free, page.why = st.free, st.why
	if not order then
		return page
	end
	page.total = #order.steps
	if order.skips then
		local k = order.skips
		page.skips = ns:L("FTPAGE_SKIPS_FMT"):format(SpellName(k.spell, k.name), k.from, k.to)
	end
	page.readable = st.config ~= nil
	local level = UnitLevel and UnitLevel("player") or 0
	local point, reached, seen, spent = 0, {}, {}, false
	for _, s in ipairs(order.steps) do
		seen[s.node] = (seen[s.node] or 0) + 1
	end
	for i, s in ipairs(order.steps) do
		local have, max
		if st.config then
			have, max = Ranks(st.config, s.node)
			spent = spent or (have or 0) > 0
			if have == nil then
				page.readable = false
			end
		end
		local from = point + 1
		point = point + math.max(1, s.to - (reached[s.node] or 0))
		reached[s.node] = s.to
		local row = { name = SpellName(s.spell, s.name), spell = s.spell, have = have and math.min(have, s.to), to = s.to,
			from = from, till = point, state = "later" }
		-- "0/2" is how far THIS step goes, not the talent's own maximum: the page says so in words where the two differ
		-- (Improved Thunder Clap stood there as 0/2 and again as 0/3, Rob's screenshot of 27 Dec 2026).
		row.part = seen[s.node] > 1 or (max ~= nil and s.to < max)
		if have and have >= s.to then
			row.state = "done"
			page.done = page.done + 1
		end
		page.rows[i] = row
	end
	page.index = st.step and st.index or nil
	if not page.index and not st.config and level < 10 then
		page.index = 1 -- no points yet: the order starts at its first step
	end
	if page.index and page.rows[page.index] then
		-- 27 Dec 2026 (Rob's screenshots, level 3 and 31 without a point): "now" only when you can really do it now, like
		-- the Do this now line; without a free point (or when it is not readable) the same step is "next".
		page.rows[page.index].state = (st.free or 0) > 0 and "now" or "next"
	end
	-- The level of your first point: 10, or sooner with the Legacy perk Talented (GEMETEN 27 Dec 2026, DB2 1.60.1.71619,
	-- TraitCurrencySource of currency 3820: level 10 up to 60, and 9/8/7/6/5 for Talented rank 1-5).
	if (st.free or 0) < 1 and not spent then
		local rank = ns.ForeverTalentedRank and ns.ForeverTalentedRank()
		local first = FIRST_POINT_LEVEL - (rank or 0)
		if level < first then
			page.first, page.firstHint = first, rank == nil
		end
	end
	return page
end

--- The sentence that belongs to where the order came from (healer, no direction), or nil.
local function SourceHint(src)
	if src == "healer, under 40: levelling tree" then
		-- 1 Dec 2026 (B): the explanation where the talent advice is, with the switch's name
		return ns:L("FTALENT_HEAL_LEVEL")
	elseif src == "healer, no healer order yet: levelling tree" then
		return ns:L("FTALENT_HEAL_NOORDER")
	elseif src ~= "your direction" then
		return ns:L("FTALENT_NO_DIR")
	end
	return nil
end
ns.ForeverTalentSourceHint = SourceHint

--- The Do this now line, or nil. Second value: the spell id (for the tooltip).
function ns.ForeverTalentNextLine()
	if InCombatLockdown and InCombatLockdown() then
		return nil
	end
	local ok, st = pcall(ns.ForeverTalentNextState)
	if ok and type(st) == "table" and st.noOrder and (st.free or 0) > 0 then
		local tree = ns.ForeverSpecName and ns.ForeverSpecName(st.class, st.band) or "?"
		return ns:L("FTALENT_NOORDER_FMT"):format(tree) .. " " .. KeySentence()
	end
	if not (ok and type(st) == "table" and st.step) then
		return nil
	end
	local link = st.name
	if ns.ForeverSpellLinkText then
		local okL, l = pcall(ns.ForeverSpellLinkText, st.step.spell, st.name)
		if okL and type(l) == "string" then
			link = l
		end
	end
	local s
	if st.free > 1 then
		s = ns:L("FTALENT_NEXT_MANY_FMT"):format(st.free, link, st.cur + 1, st.max)
	else
		s = ns:L("FTALENT_NEXT_FMT"):format(link, st.cur + 1, st.max)
	end
	local hint = SourceHint(st.src)
	if hint then
		s = s .. " " .. hint
	end
	return s .. " " .. KeySentence(), st.step.spell
end

-- 🔴 NEVER open the talent window from this addon (PlayerSpellsUtil, ShowUIPanel on PlayerSpellsFrame): its OnShow
-- re-anchors every action bar, tainted, and the next re-anchor in a fight is blocked (Rob's error of 22 Nov 2026,
-- "MultiBarBottomRight:SetPointBase()"; docs/forever/TALENTKNOP_TAINT_2026-11-22.md). Rob: "knop weg".

--[[ 14 Dec 2026, idea 2 of the 9 Forever ideas (Rob via Sparring 14-12: "Ehm, alle 9"; idea only, nothing copied):
	when the PLAYER opens the talent window, a pulsing gold edge sits on the talent the Do this now line names.
	- Never opens or touches the window (see the taint note above): our own frame, parented to UIParent, only ANCHORED to
	  Blizzard's talent button, and only out of combat. A slow poll (0.4 s, only while the window is shown) instead of
	  hooks on PlayerSpellsFrame.
	- That Forever's window is PlayerSpellsFrame = GEMETEN (Rob's SV, docs/forever/FOREVER_MACROS_SPECS_2026-11-10.md).
	  That it has .TalentsFrame with GetTalentButtonByNodeID = AFGELEID (Blizzard's retail talent UI), NOT measured in
	  Forever: every call is type-checked, and /mh talent glow prints which path found the button (or why none).
	- Same switch as the line (Quiet helpers). No text, so nothing to translate.
	- Test without a free point: open the talent window, /mh talent glow test (60 s, through the same drawing code). ]]
--[[ 27 Dec 2026 (Rob via Sparring 27-12: "Nee, de glow-test werkt niet. Ik zie ervan niks glow"): the button WAS found
	(his SV), yet no edge was seen. Cause NOT proven. Blizzard's own source for Forever (1.60.1.71619) puts the talent
	buttons around level 1500 of the window's strata, other parts of the window up to 5510. So the edge now lies above the
	whole window (GLOW_LEVEL, strata HIGH), is thicker, sits outside Blizzard's own golden button art and has a dark rim.
	The line in /mh talent glow says "shown" only when the edge really is, and the test saves what it saw. ]]
--[[ 27 Dec 2026 (Rob via Sparring 27-12: "Kunnen we het ook niet zo bouwen dat het bij CharacterScape, die AddOn, ook
	werkt? Want ik heb in principe het altijd aanstaan."): the same edge on the talent page of CharacterScape (folder
	CharacterForever). We only READ its frames, nothing of it is changed or copied. Its page has no global name, so we look
	for it under CharacterFrame by what it carries (.key "talents" + .specTabs; each talent button has .node.ID). GEMETEN in
	its code, 0.17.1. Does it change or is it off: no edge, and /mh talent glow says why. ]]
local GLOW_POLL = 0.4
local GLOW_OUT, GLOW_RIM, GLOW_LINE, GLOW_LEVEL = 8, 8, 4, 9000 -- a frame level stops at 10000
local GLOW_TEST_S = 60
local glow, glowPoller, glowProbe
local glowWhy, glowPath = "not run yet", nil
local glowTestUntil = 0
local SCAPE = "CharacterForever"
local scapePage -- CharacterScape's talent page, once found

local function GlowFrame()
	if glow then
		return glow
	end
	glow = CreateFrame("Frame", nil, UIParent)
	glow:Hide()
	local function Ring(inset, thick, sub, r, g, b)
		for i, pts in ipairs({ { "TOPLEFT", "TOPRIGHT" }, { "BOTTOMLEFT", "BOTTOMRIGHT" }, { "TOPLEFT", "BOTTOMLEFT" },
			{ "TOPRIGHT", "BOTTOMRIGHT" } }) do
			local t = glow:CreateTexture(nil, "OVERLAY", nil, sub)
			t:SetColorTexture(r, g, b, 1)
			for _, p in ipairs(pts) do
				t:SetPoint(p, glow, p, p:find("LEFT") and inset or -inset, p:find("TOP") and -inset or inset)
			end
			if i <= 2 then
				t:SetHeight(thick)
			else
				t:SetWidth(thick)
			end
		end
	end
	Ring(0, GLOW_RIM, 0, 0, 0, 0)
	Ring((GLOW_RIM - GLOW_LINE) / 2, GLOW_LINE, 1, 1, 0.82, 0)
	local ag = glow:CreateAnimationGroup()
	ag:SetLooping("BOUNCE")
	local a = ag:CreateAnimation("Alpha")
	a:SetFromAlpha(1)
	a:SetToAlpha(0.5)
	a:SetDuration(0.7)
	glow.pulse = ag
	return glow
end

--- Where a frame is, in screen pixels: left, bottom, width, height (nil when it has no place).
local function ScreenRect(f)
	local ok, l, b, w, h = pcall(f.GetRect, f)
	local s = f:GetEffectiveScale()
	if ok and l and b and w and h and s then
		return l * s, b * s, w * s, h * s
	end
end

--- Is the middle of the button inside the part of the window that shows talents? Blizzard cuts off what is outside it;
--- our edge is not cut off. Not measurable = yes.
local function InView(btn, tf)
	local view = type(tf) == "table" and tf.ButtonsParent
	if type(view) ~= "table" or not view.GetRect then
		return true
	end
	local l, b, w, h = ScreenRect(btn)
	local vl, vb, vw, vh = ScreenRect(view)
	if not (l and vl) then
		return true
	end
	local x, y = l + w / 2, b + h / 2
	return x >= vl and x <= vl + vw and y >= vb and y <= vb + vh
end

--- What a frame is like right now, for the saved test (plain values only).
local function Snap(f)
	if type(f) ~= "table" or not f.IsShown then
		return "none"
	end
	local s = {}
	local function Read(key, method)
		local ok, v = pcall(function()
			local x = f[method](f)
			return type(x) == "number" and math.floor(x * 1000 + 0.5) / 1000 or x
		end)
		if ok then
			s[key] = v
		else
			s[key] = "error"
		end
	end
	Read("shown", "IsShown")
	Read("visible", "IsVisible")
	Read("alpha", "GetEffectiveAlpha")
	Read("strata", "GetFrameStrata")
	Read("level", "GetFrameLevel")
	Read("scale", "GetScale")
	Read("effScale", "GetEffectiveScale")
	local ok, l, b, w, h = pcall(ScreenRect, f)
	s.rect = ok and l and ("%.0f, %.0f, %.0f x %.0f"):format(l, b, w, h) or "no place"
	return s
end

--- One look during the test: counted per outcome; the first and the last one are kept whole.
local function RecordGlow(btn)
	local p = glowProbe
	if not (p and type(ns.db) == "table") then
		return
	end
	local f = _G.PlayerSpellsFrame
	local tf = f and f.TalentsFrame
	local s = { why = glowWhy, path = glowPath, at = time and time() or nil, button = Snap(btn), edge = Snap(glow),
		window = Snap(f), view = Snap(type(tf) == "table" and tf.ButtonsParent or nil), scape = Snap(scapePage) }
	p.why, p.path, p.at = s.why, s.path, s.at
	p.looks = p.looks + 1
	local key = tostring(glowWhy)
	p.outcomes[key] = (p.outcomes[key] or 0) + 1
	if btn and type(p.first) ~= "table" then
		p.first = s
	end
	if btn or type(p.last) ~= "table" then
		p.last = s
	end
	ns.db.foreverTalentGlowProbe = p
end

--- The talent button for a node in the open talent window, or nil + why. Read-only calls on Blizzard's frames.
local function TalentButton(node)
	local f = _G.PlayerSpellsFrame
	if not f then
		return nil, "no PlayerSpellsFrame"
	end
	if not (f.IsShown and f:IsShown()) then
		return nil, "talent window closed"
	end
	local tf = f.TalentsFrame
	if type(tf) ~= "table" then
		return nil, "no PlayerSpellsFrame.TalentsFrame"
	end
	if not (tf.IsVisible and tf:IsVisible()) then
		return nil, "talent window open, but not on the talents tab"
	end
	if type(tf.GetTalentButtonByNodeID) == "function" then
		local ok, b = pcall(tf.GetTalentButtonByNodeID, tf, node)
		if ok and type(b) == "table" and b.IsVisible then
			return b, nil, "GetTalentButtonByNodeID"
		end
	end
	if type(tf.EnumerateAllTalentButtons) == "function" then
		local ok, it = pcall(tf.EnumerateAllTalentButtons, tf)
		if ok and type(it) == "function" then
			for b in it do
				local id
				if type(b) == "table" and type(b.GetNodeID) == "function" then
					local okN, n = pcall(b.GetNodeID, b)
					id = okN and n or nil
				end
				if id == node then
					return b, nil, "EnumerateAllTalentButtons"
				end
			end
		end
	end
	return nil, ("no button found for node %d"):format(node)
end

--- The children of a frame that we may look at (never a forbidden one).
local function Children(f)
	local out = {}
	if type(f) == "table" and f.GetChildren then
		for _, c in ipairs({ f:GetChildren() }) do
			if not (c.IsForbidden and c:IsForbidden()) then
				out[#out + 1] = c
			end
		end
	end
	return out
end

--- CharacterScape's talent page when it is open, or nil + why. Read-only.
local function ScapePage()
	if not (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(SCAPE)) then
		return nil, "CharacterScape is not on"
	end
	if not scapePage then
		local cf = _G.CharacterFrame
		if not (cf and cf.IsShown and cf:IsShown()) then
			return nil, "CharacterScape's window is closed"
		end
		for _, body in ipairs(Children(cf)) do
			for _, p in ipairs(Children(body)) do
				if p.key == "talents" and type(p.specTabs) == "table" then
					scapePage = p
					break
				end
			end
			if scapePage then
				break
			end
		end
	end
	if not scapePage then
		return nil, "CharacterScape's talent page not found (not opened yet, or CharacterScape has changed)"
	end
	if not scapePage:IsVisible() then
		return nil, "CharacterScape's talent page is closed"
	end
	return scapePage
end

--- The button for a node on CharacterScape's open talent page, or nil + why. It keeps old buttons hidden: only visible.
local function ScapeButton(page, node)
	for _, tree in ipairs(Children(page)) do
		for _, b in ipairs(Children(tree)) do
			if type(b.node) == "table" and b.node.ID == node and b:IsVisible() then
				return b, nil, "CharacterScape's talent page"
			end
		end
	end
	return nil, ("no button found for node %d on CharacterScape's talent page"):format(node)
end

--- Is a talent window open: the game's own, or CharacterScape's page? Second value: that page.
local function TalentWindowOpen()
	local f = _G.PlayerSpellsFrame
	local own = f and f.IsShown and f:IsShown() or false
	local ok, page = pcall(ScapePage)
	page = ok and page or nil
	return own or page ~= nil, page
end

local function HideGlow(why)
	if glow and glow:IsShown() then
		glow.pulse:Stop()
		glow:Hide()
	end
	if why then
		glowWhy, glowPath = why, nil
	end
end

local function UpdateTalentGlow()
	local test = GetTime and GetTime() < glowTestUntil
	local f = _G.PlayerSpellsFrame
	local shown, page = TalentWindowOpen()
	local btn, why, path, name
	if not shown then
		why = "talent window closed"
	elseif InCombatLockdown and InCombatLockdown() then
		why = "in combat: hidden"
	else
		local ok, st = pcall(ns.ForeverTalentNextState, test)
		if not (ok and type(st) == "table") then
			why = "error: " .. tostring(st)
		elseif not st.step then
			why = "no talent to name (" .. tostring(st.why) .. ")"
		else
			btn, why, path = TalentButton(st.step.node)
			if page and not (btn and btn:IsVisible()) then
				btn, why, path = ScapeButton(page, st.step.node)
			else
				page = nil
			end
			if btn then
				name = ("%s (step %d, node %d)%s"):format(tostring(st.name), st.index or 0, st.step.node,
					test and " - TEST" or "")
			end
		end
	end
	local draw = false
	if btn and not btn:IsVisible() then
		why = "no edge: found " .. name .. ", but the game's button is not visible"
	elseif btn and not page and not InView(btn, f.TalentsFrame) then
		why = "no edge: found " .. name .. ", but it is outside the visible part of the window"
	elseif btn then
		draw = true
		local g = GlowFrame()
		local strata = btn:GetFrameStrata()
		if strata == "BACKGROUND" or strata == "LOW" or strata == "MEDIUM" then
			strata = "HIGH"
		end
		g:ClearAllPoints()
		g:SetPoint("TOPLEFT", btn, "TOPLEFT", -GLOW_OUT, GLOW_OUT)
		g:SetPoint("BOTTOMRIGHT", btn, "BOTTOMRIGHT", GLOW_OUT, -GLOW_OUT)
		g:SetFrameStrata(strata)
		g:SetFrameLevel(GLOW_LEVEL)
		if not g:IsShown() then
			g:Show()
			g.pulse:Play()
		end
		if not g:IsVisible() then
			why = "NOT seen: the edge for " .. name .. " is on, but something above it hides it"
		elseif not ScreenRect(g) then
			why = "NOT seen: the edge for " .. name .. " is on, but has no place on the screen"
		else
			why = "shown on " .. name
		end
	end
	if not draw then
		HideGlow()
	end
	glowWhy, glowPath = why, path
	if test then
		RecordGlow(btn)
	end
	return btn
end

local function StartGlowPoller()
	if glowPoller then
		return
	end
	glowPoller = CreateFrame("Frame")
	local acc = 0
	glowPoller:SetScript("OnUpdate", function(_, dt)
		acc = acc + (dt or 0)
		if acc < GLOW_POLL then
			return
		end
		acc = 0
		if TalentWindowOpen() then
			local ok, err = pcall(UpdateTalentGlow)
			if not ok then
				HideGlow("error: " .. tostring(err))
				if GetTime() < glowTestUntil then
					RecordGlow(nil)
				end
			end
		elseif glow and glow:IsShown() then
			HideGlow("talent window closed")
		end
	end)
end

do
	local ev = CreateFrame("Frame")
	ev:RegisterEvent("PLAYER_LOGIN")
	ev:SetScript("OnEvent", function()
		StartGlowPoller()
	end)
end

--- /mh talent glow [test]
local function GlowSlash(arg)
	glowProbe = { looks = 0, outcomes = {}, test = (arg == "glow test"), addons = {} }
	for _, a in ipairs({ "CharacterForever", "ZygorGuidesViewerForever", "BlizzMove", "Polestar" }) do
		glowProbe.addons[a] = C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(a) and true or false
	end
	if arg == "glow test" then
		glowTestUntil = (GetTime and GetTime() or 0) + GLOW_TEST_S
		print(PREFIX .. ("talent window edge: TEST for %d s, also without an unused point. Open your talent window. What it"
			.. " sees is saved; /reload afterwards."):format(GLOW_TEST_S))
	end
	local ok, btn = pcall(UpdateTalentGlow)
	if not ok then
		HideGlow("error: " .. tostring(btn))
	end
	if not ok or arg ~= "glow test" then
		RecordGlow(ok and btn or nil) -- in a test UpdateTalentGlow records by itself
	end
	local f = _G.PlayerSpellsFrame
	local tf = f and type(f.TalentsFrame) == "table" and f.TalentsFrame or nil
	print(PREFIX .. "talent window edge: " .. (ns.IsForeverTalentNextOn() and "on" or "off") .. " (Quiet helpers).")
	print(("  PlayerSpellsFrame: %s, shown: %s, TalentsFrame: %s, GetTalentButtonByNodeID: %s"):format(
		f and "yes" or "no", tostring(f and f.IsShown and f:IsShown() or false), tf and "yes" or "no",
		(tf and type(tf.GetTalentButtonByNodeID) == "function") and "yes" or "no"))
	if not (f and f.IsShown and f:IsShown()) then
		print("  the game's own talent window is not open.")
	end
	-- 27 Dec 2026: with CharacterScape on, its own talent page opens instead; the edge shows there too
	local okP, page, pageWhy = pcall(ScapePage)
	print("  CharacterScape: " .. ((okP and page) and "talent page open" or tostring(okP and pageWhy or page)))
	print("  edge: " .. tostring(glowWhy) .. (glowPath and (" (found via " .. glowPath .. ")") or ""))
	for _, x in ipairs({ { "button", ok and btn or nil }, { "edge", glow } }) do
		local s = Snap(x[2])
		if type(s) == "table" then
			print(("  %s: shown %s, visible %s, %s %s, scale %s, place %s"):format(x[1], tostring(s.shown), tostring(s.visible),
				tostring(s.strata), tostring(s.level), tostring(s.effScale), s.rect))
		end
	end
end

--------------------------------------------------------------------------------
-- 27 Dec 2026 (Rob via Sparring 27-12: "Ja, dat is een goed idee. Laten we het doen."): a small card at a NEW LEVEL with
-- the talent the new point goes in. Only when a point is really free and MH has an order; after a fight and outside
-- dungeons (ns.WhenCalm, Samtat's complaint of 6 and 12 Dec). It goes away by itself when the point is spent. Own switch
-- in Quiet helpers (FTCARD_SW), on by default: ns.db.foreverTalentCard ~= false. It never opens Blizzard's talent window.
-- /mh talent card = the decision and why; /mh talent card test = the same road without a free point.
--------------------------------------------------------------------------------
local CARD_W, CARD_ICON, CARD_LEFT = 340, 40, 62
local CARD_TRIES, CARD_RETRY_S = 4, 3 -- the new point can arrive a moment after the level (AFGELEID)
local card, cardFree
local cardWhy = "no new level yet this session"

function ns.IsForeverTalentCardOn()
	return not (type(ns.db) == "table" and ns.db.foreverTalentCard == false)
end

function ns.SetForeverTalentCard(on)
	if type(ns.db) ~= "table" then
		return
	end
	-- plain branches (lint [29])
	if on then
		ns.db.foreverTalentCard = nil
	else
		ns.db.foreverTalentCard = false
		if card then
			card:Hide()
		end
	end
end

--- The state to show, or nil + why not.
local function CardDecide(ignoreFree)
	if not ns.IsForeverTalentCardOn() then
		return nil, "switched off (Quiet helpers)"
	end
	local ok, st = pcall(ns.ForeverTalentNextState, ignoreFree, true)
	if not (ok and type(st) == "table") then
		return nil, "error: " .. tostring(st)
	end
	if not st.step then
		return nil, tostring(st.why), st.free == 0
	end
	return st, tostring(st.why)
end

local function CardBuild()
	if card then
		return card
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverTalentCard", UIParent, "BackdropTemplate")
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size (every MH window), Escape closes
	end
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FTCARD_SW" }) end -- right-click: switch this off
	f:SetSize(CARD_W, 130)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local pos = type(ns.db) == "table" and ns.db.foreverTalentCardPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("LEFT", UIParent, "LEFT", 40, -100) -- under the class quest card's first place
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
			ns.db.foreverTalentCardPos = { p, rp, x, y }
		end
	end)
	local Style = ns.ForeverStyle
	local t = Style.T()
	local r, g, b = Style.Accent()
	f.icon = Style.SpellButton(f, CARD_ICON)
	f.icon:SetPoint("TOPLEFT", 12, -12)
	local function line(role, size, color, w)
		local fs = Style.Text(f, role, size, color)
		fs._mhSkinned = true -- its own font and colour: the window skin leaves it alone
		fs:SetJustifyV("TOP")
		fs:SetWidth(w)
		return fs
	end
	f.head = line("head2", 13, { r, g, b }, CARD_W - CARD_LEFT - 32) -- free of the cross
	f.title = line("head2", 18, t.gold, CARD_W - CARD_LEFT - 12)
	f.body = line("text", 14, t.text, CARD_W - 24)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	f.go = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.go:SetSize(130, 22)
	f.go:SetPoint("BOTTOMRIGHT", -10, 10)
	f.go:SetText(ns:L("FTCARD_BTN"))
	f.go:SetScript("OnClick", function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("talents")
		end
	end)
	function f:Fit()
		self.head:ClearAllPoints()
		self.head:SetPoint("TOPLEFT", CARD_LEFT, -12)
		local y = 12 + (self.head:GetStringHeight() or 13) + 2
		self.title:ClearAllPoints()
		self.title:SetPoint("TOPLEFT", CARD_LEFT, -y)
		y = math.max(y + (self.title:GetStringHeight() or 18), 12 + CARD_ICON) + 10
		self.body:ClearAllPoints()
		self.body:SetPoint("TOPLEFT", 12, -y)
		y = y + (self.body:GetStringHeight() or 14) + 8
		local label = self.go:GetFontString()
		self.go:SetWidth(math.max(130, (label and label:GetStringWidth() or 0) + 24))
		self:SetHeight(y + 22 + 10)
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
	f:Hide()
	card = f
	return f
end

local function CardFill(st)
	local f = CardBuild()
	f.icon.tipSpell = st.step.spell
	local Style = ns.ForeverStyle
	f.icon.tex:SetTexture(Style.SpellIcon and Style.SpellIcon(st.step.spell) or 134400)
	local level = ns:L("FOV_LEVEL_FMT"):format(UnitLevel("player") or 0)
	f.head:SetText(ns.UTF8Upper and ns.UTF8Upper(level) or level)
	f.title:SetText(ns:L("FTCARD_PUT_FMT"):format(st.name))
	local parts = {}
	if (st.free or 0) > 1 then
		parts[1] = ns:L("FTALENT_NEXT_MANY_FMT"):format(st.free, st.name, st.cur + 1, st.max)
	else
		parts[1] = ("%d/%d."):format(st.cur + 1, st.max)
	end
	parts[#parts + 1] = SourceHint(st.src)
	parts[#parts + 1] = KeySentence()
	f.body:SetText(table.concat(parts, " "))
	f:Fit()
	return f
end

local CardAsk -- forward

local function CardRun(ignoreFree, tries)
	local st, why, noPoint = CardDecide(ignoreFree)
	if not st then
		cardWhy = "no card: " .. why
		if noPoint and tries > 1 and C_Timer and C_Timer.After then
			C_Timer.After(CARD_RETRY_S, function()
				CardAsk("a new level", ignoreFree, tries - 1)
			end)
		end
		return
	end
	cardFree = ignoreFree
	CardFill(st):Show()
	cardWhy = "shown: " .. tostring(st.name) .. " (" .. why .. ")"
end

CardAsk = function(reason, ignoreFree, tries)
	local function run()
		CardRun(ignoreFree, tries or 1)
	end
	if not ns.WhenCalm then
		run()
	elseif not ns.WhenCalm("talent card", run, "talent card: " .. reason) then
		cardWhy = reason .. ": waits until you are out of the fight or the dungeon (/mh calm)"
	end
end

do
	local pending = false
	local function Refresh()
		pending = false
		if InCombatLockdown and InCombatLockdown() then
			return -- PLAYER_REGEN_ENABLED comes back here
		end
		if ns.ForeverOverviewRefreshPage then
			pcall(ns.ForeverOverviewRefreshPage, "talents")
		end
		if card and card:IsShown() then
			local st, why = CardDecide(cardFree)
			if st then
				CardFill(st)
			else
				card:Hide()
				cardWhy = "gone: " .. why
			end
		end
	end
	local function Soon()
		if not pending and C_Timer and C_Timer.After then
			pending = true
			C_Timer.After(0.3, Refresh)
		end
	end
	ns.ForeverTalentCardRefresh = Soon -- a new direction (ForeverDirection.lua)
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_LEVEL_UP", "TRAIT_CONFIG_UPDATED", "TRAIT_TREE_CURRENCY_INFO_UPDATED",
		"PLAYER_TALENT_UPDATE", "PLAYER_REGEN_ENABLED" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function(_, event)
		if event == "PLAYER_LEVEL_UP" and C_Timer and C_Timer.After then
			C_Timer.After(2, function()
				CardAsk("a new level", false, CARD_TRIES)
			end)
		end
		Soon()
	end)
end

--- /mh talent card [test]
local function CardSlash(arg)
	if arg == "card test" then
		CardAsk("test", true, 1)
	end
	print(PREFIX .. "talent card at a new level: " .. (ns.IsForeverTalentCardOn() and "on" or "off") .. " (Quiet helpers).")
	print("  last time: " .. cardWhy)
	local st, why = CardDecide(false)
	print("  a new level now would show: " .. (st and tostring(st.name) or "nothing") .. " - " .. tostring(why))
	if type(ns.db) == "table" then
		ns.db.foreverTalentCardProbe = { last = cardWhy, now = why, at = time and time() or nil }
	end
end

--- /mh talent [glow | glow test | card | card test]: what MH reads, which order, and why this talent (or why nothing).
function ns.ForeverTalentSlash(arg)
	if arg == "glow" or arg == "glow test" then
		GlowSlash(arg)
		return
	end
	if arg == "card" or arg == "card test" then
		CardSlash(arg)
		return
	end
	local st = ns.ForeverTalentNextState()
	print(PREFIX .. "next talent: " .. (ns.IsForeverTalentNextOn() and "on" or "off") .. " (Quiet helpers)"
		.. "; heal dungeons from the start: " .. (ns.IsForeverHealEarlyOn() and "on" or "off") .. ".")
	print(("  class %s, tree band %s (%s), order: %s"):format(tostring(st.class), tostring(st.band), tostring(st.src),
		st.order and (st.order.source .. ", " .. #st.order.steps .. " steps") or "none"))
	-- `note` (optional, per order): where the guides disagree and why this order was picked.
	if st.order and st.order.note then
		print("  about this order: " .. st.order.note)
	end
	print(("  talent config %s, unused points %s (currency %s)"):format(tostring(st.config), tostring(st.free),
		tostring(st.currency)))
	if st.order and st.config then
		for i, s in ipairs(st.order.steps) do
			local have, max, can = Ranks(st.config, s.node)
			if i <= 40 then
				-- 21 Nov 2026 (Fable check): "can buy" = what the client says (canPurchaseRank). Rob's test of
				-- Stormstrike (25 vs 40) and Vampiric Embrace (27 vs 30) reads it here.
				print(("    %2d. %s %s/%s (want %d), can buy: %s%s"):format(i, s.name, tostring(have), tostring(max),
					s.to, tostring(can), st.index == i and "  <- next" or ""))
			end
		end
	end
	print("  decision: " .. (st.step and ("put it in " .. tostring(st.name)) or "nothing to say") .. " — " .. tostring(st.why))
	local line = ns.ForeverTalentNextLine()
	print("  line in Do this now: " .. (line or "none"))
	print("  gold edge in the talent window: " .. tostring(glowWhy) .. " (/mh talent glow for details)")
	if type(ns.db) == "table" then
		ns.db.foreverTalentProbe = { free = st.free, config = st.config, band = st.band, why = st.why,
			index = st.index, at = time and time() or nil }
	end
end
