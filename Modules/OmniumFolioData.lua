--[[
	Omnium Folio — data-only (Rob-wens 17 jun, 1.8.2). De 12.0.7 borrowed-power
	rune-tree: 5 rijen, 1 per wekelijkse reset, geen gear-slot, vrij wisselbaar.

	Bron: ConquestCapped "Omnium Folio Guide" (10 jun 2026) — rune-namen +
	Wowhead spell-IDs — gekruist met MH's eigen PTR_12.0.7_DATA.md (de
	"Seeking Knowledge"-questketen 96410/96441-96444 was al in-huis bevestigd).
	Zie docs/PATCH_12_0_7_ADVICE.md voor de volledige verificatie + open punten.

	never-lie: spell-namen komen LIVE uit de spell-tooltip (GetSpellLinkMarkup);
	wij hardcoden alleen onze eigen korte effect-omschrijving + de aanbevelingen.
	Account-wide vs per-char is een OPEN discrepantie (CC zegt per-char, MH-note
	zei account) → de UI zegt dit eerlijk, geen harde claim.
]]

local _, ns = ...

-- 5 rijen. choice=false → geen keuze (iedereen krijgt 'm). De rune-key dient
-- als stabiele id voor de build-aanbevelingen hieronder.
ns.OMNIUM_FOLIO = {
	-- Unlock-keten: voltooien van quest[i] ontgrendelt rij i (rij 1 = intro).
	unlockQuests = { 96410, 96441, 96442, 96443, 96444 },
	unlockNpc = "Grand Magister Rommath", -- Magisters' Terrace (Isle of Quel'Danas)
	-- Folio-unlock-storyline "The Sunstrider Omnium" (Zygor-data, 19 jun):
	-- 96223 The Magister's Call -> 96225 -> 96226 -> 96227 -> 96228 -> 96229
	-- -> 96230 Unravelling the Wards -> 96231 The Grand Magister's Key-Cipher
	-- (Belo'vir's Arcane Vault; item 274261) -> 96232 -> 96233 -> 96410
	-- (Rommath overhandigt de Folio). Daarna ontgrendelen de weekly
	-- "Seeking Knowledge"-quests hieronder de rijen. Folio-item: spell 1302265.
	-- Eenmalige unlock-storyline (voltooien -> Folio-overhandiging bij 96410):
	-- ✅ 3 Oct 2026 (mh-research): both are right — "The Magister's Conundrum" is 96224 for the
	-- Alliance and 96225 for the Horde. Both are listed now.
	unlockStoryQuests = { 96223, 96224, 96225, 96226, 96227, 96228, 96229, 96230, 96231, 96232, 96233 },

	-- Per-week objective van de wekelijkse "Seeking Knowledge"-quest (Wowhead-gids
	-- 12 jun + in-game). Index = week (1..5). De checklist toont het objective van
	-- de eerstvolgende-te-ontgrendelen rij. Item-IDs: Ritualized Arcana 274576,
	-- Dark-Ley Coalescence 274577.
	weeklyObjectiveKeys = {
		"OMNIUM_WK_OBJ_1",
		"OMNIUM_WK_OBJ_2",
		"OMNIUM_WK_OBJ_3",
		"OMNIUM_WK_OBJ_4",
		"OMNIUM_WK_OBJ_5",
	},
	-- 12.1.7 (23 Nov 2026, Rob via sparring: "Ja, 1, 2 en 3" = patch 12.1.7 ready): the chain grows to 7 quests. GEMETEN:
	-- QuestLineXQuest 6307 on PTR 12.1.7.71087 = 96410, 96441-96444, 99509 (index 5), 99508 (index 6); live has 5.
	-- Added below only on a 12.1.7 client. The new runes and their rows are NOT built: which row, choice or not, and the
	-- recommendations are not measurable before patch day (docs/PATCH_12_1_7_DRAAIBOEK.md §4).
	unlockQuests1217 = { 99509, 99508 },
	-- 1 Dec 2026 (patch day, US): the two new runes, MEASURED in TraitTree 1186 of live build 12.1.7.71138
	-- (TraitNode -> TraitNodeXTraitNodeEntry -> TraitNodeEntry -> TraitDefinition -> SpellName):
	--   node 113632 (x 3600, y 3000, single, no choice) = Rune of Empowerment 1324888, NEXT TO the stat row (y 3000);
	--   node 113576 (x 2700, y 4800, single, no choice) = Rune of Critical Mass 1324904, a new row UNDER the capstone,
	--   which moved from y 3600 to y 3900 (node 113577). Spell 1324888 boosts the stat rune you picked; 1324904 gives
	--   the Core Rune a chance to blast/heal an area (Spell.Description_lang). 1325566 is also called "Rune of Critical
	--   Mass" but is not in the tree (AFGELEID: the proc), so the tree's 1324904 is the one we link.
	-- ⚠️ NOT MEASURED: which of the two steps (99509 / 99508) opens which rune. So both are shown as "step 6 or 7"
	-- (stepPair) and neither claims a week of its own. docs/TESTLIJST.md asks Rob which one opened after step 6.
	rows1217 = {
		{
			key = "emp",
			week = 6,
			stepPair = true,
			titleKey = "OMNIUM_ROW_EMP",
			choice = false,
			runes = {
				{ key = "emp", spell = 1324888, nameKey = "OMNIUM_RUNE_EMP", descKey = "OMNIUM_RUNE_EMP_DESC" },
			},
		},
		{
			key = "critmass",
			week = 7,
			stepPair = true,
			titleKey = "OMNIUM_ROW_CRITMASS",
			choice = false,
			runes = {
				{ key = "critmass", spell = 1324904, nameKey = "OMNIUM_RUNE_CRITMASS", descKey = "OMNIUM_RUNE_CRITMASS_DESC" },
			},
		},
	},

	rows = {
		{
			key = "core",
			week = 1,
			titleKey = "OMNIUM_ROW_CORE",
			choice = true,
			runes = {
				{ key = "orbs", spell = 1279596, nameKey = "OMNIUM_RUNE_ORBS", descKey = "OMNIUM_RUNE_ORBS_DESC" },
				{ key = "fire", spell = 1279599, nameKey = "OMNIUM_RUNE_FIRE", descKey = "OMNIUM_RUNE_FIRE_DESC" },
			},
		},
		{
			key = "def",
			week = 2,
			titleKey = "OMNIUM_ROW_DEF",
			choice = true,
			runes = {
				{ key = "selfmend", spell = 1279603, nameKey = "OMNIUM_RUNE_SELFMEND", descKey = "OMNIUM_RUNE_SELFMEND_DESC" },
				{ key = "shell", spell = 1279604, nameKey = "OMNIUM_RUNE_SHELL", descKey = "OMNIUM_RUNE_SHELL_DESC" },
				{ key = "lynx", spell = 1279605, nameKey = "OMNIUM_RUNE_LYNX", descKey = "OMNIUM_RUNE_LYNX_DESC" },
			},
		},
		{
			key = "ling",
			week = 3,
			titleKey = "OMNIUM_ROW_LING",
			choice = false,
			runes = {
				{ key = "lingering", spell = 1287555, nameKey = "OMNIUM_RUNE_LINGERING", descKey = "OMNIUM_RUNE_LINGERING_DESC" },
			},
		},
		{
			key = "stat",
			week = 4,
			titleKey = "OMNIUM_ROW_STAT",
			choice = true,
			runes = {
				{ key = "crit", spell = 1279609, nameKey = "OMNIUM_RUNE_CRIT", descKey = "OMNIUM_RUNE_CRIT_DESC" },
				{ key = "haste", spell = 1287774, nameKey = "OMNIUM_RUNE_HASTE", descKey = "OMNIUM_RUNE_HASTE_DESC" },
				{ key = "mastery", spell = 1287771, nameKey = "OMNIUM_RUNE_MASTERY", descKey = "OMNIUM_RUNE_MASTERY_DESC" },
				{ key = "vers", spell = 1279613, nameKey = "OMNIUM_RUNE_VERS", descKey = "OMNIUM_RUNE_VERS_DESC" },
			},
		},
		{
			key = "cap",
			week = 5,
			titleKey = "OMNIUM_ROW_CAP",
			choice = true,
			runes = {
				{ key = "overload", spell = 1279614, nameKey = "OMNIUM_RUNE_OVERLOAD", descKey = "OMNIUM_RUNE_OVERLOAD_DESC" },
				{ key = "residual", spell = 1279615, nameKey = "OMNIUM_RUNE_RESIDUAL", descKey = "OMNIUM_RUNE_RESIDUAL_DESC" },
				{ key = "echoes", spell = 1279616, nameKey = "OMNIUM_RUNE_ECHOES", descKey = "OMNIUM_RUNE_ECHOES_DESC" },
			},
		},
	},

	-- Aanbevolen pick per rij, per content-type (ConquestCapped-baselines).
	-- "spec" = volg je eigen spec-stat (geen vaste rune; UI toont een hint).
	modes = { "mplus", "raid", "pvp", "world" },
	builds = {
		mplus = { core = "orbs", def = "shell", ling = "lingering", stat = "spec", cap = "overload" },
		raid = { core = "orbs", def = "shell", ling = "lingering", stat = "spec", cap = "echoes" },
		pvp = { core = "orbs", def = "lynx", ling = "lingering", stat = "vers", cap = "overload" },
		world = { core = "orbs", def = "selfmend", ling = "lingering", stat = "vers", cap = "overload" },
	},
}

-- On a 12.1.7 client (same test as Locale.lua's _1217 keys): the two new quests, and the objective of step 6 (99509:
-- "Assist the Coreway expedition and recover a Coreway Rune Fragment", Wowhead PTR tooltip 23 Nov 2026). Step 7 (99508)
-- has no text anywhere yet (Wowhead 404): no objective line for it until patch day.
do
	local iface = GetBuildInfo and select(4, GetBuildInfo())
	if type(iface) == "number" and iface >= 120107 then
		local f = ns.OMNIUM_FOLIO
		for _, q in ipairs(f.unlockQuests1217) do
			f.unlockQuests[#f.unlockQuests + 1] = q
		end
		f.weeklyObjectiveKeys[6] = "OMNIUM_WK_OBJ_6"
		-- 1 Dec 2026: the two new runes (see rows1217 above). Both are no-choice nodes, so every mode marks them the
		-- way it marks Rune of Lingering.
		for _, row in ipairs(f.rows1217) do
			f.rows[#f.rows + 1] = row
		end
		for _, b in pairs(f.builds) do
			b.emp = "emp"
			b.critmass = "critmass"
		end
	end
end
