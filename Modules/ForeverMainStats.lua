local _, ns = ...

--[[
	ForeverMainStats.lua — per class, the primary stats that matter most while LEVELING solo in WoW Forever, for the
	quest reward hint (ForeverQuestHint.lua).

	Source: mh-research, 7 Nov 2026 — docs/forever/FOREVER_MAIN_STATS_2026-11-07.md (every row with its sources).
	  - GEMETEN: the Forever client has no primary stat to ask (wago ChrSpecialization 1.60.1.70862: PrimaryStatPriority 0
	    on every class row), so MH needs this table.
	  - GEMETEN in client strings: Agility gives attack power to Hunter and Rogue, to Druid only in Cat Form, to Warrior only
	    ranged; Shaman and Paladin get none from Agility.
	  - The default is the solo leveling role the guides agree on (Retribution, Enhancement, Feral, Shadow).
	  - Disputed: Ret Paladin (guides split Strength vs Intellect). Chosen (Rob, 12 Dec 2026): Strength first, Strength and
	    Intellect the same once Champion of the Light (35) is known (`later`); the talent check is what the hint uses.
	    Enhancement Shaman had the same flip until 11 Nov 2026; Blizzard settled it on Strength (see the SHAMAN row).
	main    = in order; the hint weighs the first 1 and the second 0.5 (MH's own choice, AFGELEID).
	stamTie = Stamina breaks a tie (when it is not already a main stat).
]]

if not ns.IS_FOREVER then
	return
end

--- 12 Dec 2026 (Shaman releasepoort A2): is the `later` talent known? By English name (ns.ForeverKnownSpell, an English
--- client) and by its spell id `talentId` (every client: the name lookup fails on de/fr/es/ru, and these talents are not
--- in FOREVER_SPELL_IDS on purpose: that list feeds the "Not learned yet" line). Ids = ForeverTalentNext.lua's S() rows.
--- Returns known (true/false) and how it was decided, for /mh donow check.
function ns.ForeverLaterKnown(later)
	if type(later) ~= "table" or not later.talent then
		return false, "no later"
	end
	if ns.ForeverKnownSpell and ns.ForeverKnownSpell(later.talent) then
		return true, "known by name"
	end
	local id = later.talentId
	if id then
		for _, fn in ipairs({ C_SpellBook and C_SpellBook.IsSpellKnown or false, IsPlayerSpell or false,
			IsSpellKnown or false }) do
			if fn then
				local ok, v = pcall(fn, id)
				if ok and v == true then
					return true, "known by id " .. id
				end
			end
		end
	end
	return false, "not known (name and id " .. tostring(id) .. ")"
end

ns.FOREVER_MAIN_STATS = {
	-- 14 Dec 2026 (Sparring 14-12 (2), keuze a; AP_GEWICHT_STR_{A,B}_2026-12-14.md): green "+Attack Power" counts 0.45 per
	-- point (1 Strength = 2 AP, ChrClasses GEMETEN; 20+ sims/guides 0.41-0.5, AFGELEID 0.45 so Strength wins a tie). One
	-- row for Arms, Fury and no direction; Protection has its own tank row since 25 Dec 2026 (BY_TREE.WARRIOR[3]).
	WARRIOR = { main = { "STRENGTH", "AGILITY" }, stamTie = true, lead = "dps", minor = { ATTACK_POWER = 0.45 } },
	-- 6 Dec 2026 (Rob via Sparring 06-12: "alles ja"): the same `minor` rule as the Shaman (Agility gives a Paladin crit
	-- and armor, no attack power, like the Shaman); the Shaman's weights, not researched for the Paladin on their own.
	-- stamTie off since Stamina is in `minor` (controleronde A F5: the tie sentence undersold what the tooltip does).
	PALADIN = { main = { "STRENGTH", "INTELLECT" }, stamTie = false, lead = "dpsspell", spellW = 0.5, schools = { "HOLY" },
		-- 12 Dec 2026 (Rob via Sparring 12-12: "Wissel op 35 (Aanbevolen)"; Paladin controleronde A3 + B3): Strength first,
		-- from Champion of the Light (35, GEMETEN) Strength and Intellect the same. Same as the Ret row below.
		later = { talent = "Champion of the Light", talentId = 1311084, main = { "STRENGTH", "INTELLECT", equal = true } },
		-- AGILITY 14 Dec 2026 (Rob via Sparring 14-12 (2): "graag jouw advies" -> B; AGI_RET_ENH_{A,B}_2026-12-14.md): 0.7 at
		-- every level (sims 0.59-0.62 at 20, 0.70-0.85 at 30-60, AFGELEID from GEMETEN weights; was 0.2, the Shaman's).
		minor = { AGILITY = 0.7, STAMINA = 0.3, ARMOR = 0.02, ATTACK_POWER = 0.45 } }, -- AP 14 Dec 2026, as WARRIOR
	-- 25 Nov 2026: text lead = the RANGED weapon's damage per second (Sparring's research; the second check kept Agility,
	-- Spirit and the Careful Aim flip as they are).
	-- 6 Dec 2026 (Rob via Sparring 06-12: "alles ja"): stamTie on, like Survival (was false: Stamina never counted).
	-- 14 Dec 2026 (Sparring 14-12 (2), keuze a; AP_GEWICHT_AGI_{A,B}_2026-12-14.md, B followed where they differ):
	-- green "+Attack Power" also gives ranged attack power in Forever (the item-AP enchant spells, e.g. 9136, carry aura 99
	-- AND aura 124 with the same value: GEMETEN in DB2; 99 = melee, 124 = ranged AFGELEID; a player's test on the
	-- Blizzard forum 17 Nov + three guides say the same, not measured by us). Six sims of 13 Dec: ranged AP 0.31-0.36
	-- of Agility -> 0.35 for both lines.
	HUNTER = { main = { "AGILITY", "SPIRIT" }, stamTie = true, lead = "rdps",
		later = { talent = "Careful Aim", talentId = 1223984, main = { "AGILITY", "INTELLECT" } },
		minor = { ATTACK_POWER = 0.35, RANGED_ATTACK_POWER = 0.35 } },
	-- 14 Dec 2026: 1 Agility = 1 Strength = 1 attack power for a Rogue (ChrClasses, GEMETEN) -> AP = Strength = 0.5
	-- (A + B agree; Timesaver 1/1.9). Ranged AP: 0.
	ROGUE = { main = { "AGILITY", "STRENGTH" }, stamTie = true, lead = "mhdps", -- 25 Nov 2026: main-hand weapon DPS first
		minor = { ATTACK_POWER = 0.5 } },
	PRIEST = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1, schools = { "SHADOW", "HOLY" } },
	-- Enhancement: Strength first, ALWAYS (Rob, 11 Nov 2026: "Ja, repareer"). The flip to Intellect FIRST at Mental
	-- Dexterity is gone (12 Dec 2026: Intellect only counts as the second stat from Mental Dexterity, see the row): Blizzard's blue post of 6 Nov ("Strength is always their strongest stat ... collect Strength and Attack
	-- Power gear from now on") and the 10 Nov hotfix (Mental Dexterity back to 33/66/100% of Int) undid the reason for
	-- it. Found by the content watch's Forever catch-up, 11 Nov (read via search on several mirrors, not in the client).
	-- 6 Dec 2026 (Rob via Sparring 06-12, Fine Leather Belt: "optie a , trek aan"): Agility, Stamina and Armor count a
	-- little (`minor`, per point, Strength = 1). Weights from docs/forever/SHAMAN_STATWAARDE_RONDE_B_2026-12-06.md
	-- (mh-research, AFGELEID): Agility 0.2 (crit + 2 armor, no attack power), Stamina 0.3 (15 health per point since the
	-- 1 Dec hotfix), Armor 0.02. +3 Strength still beats +3 Stamina +10 Armor.
	-- 14 Dec 2026 (Rob via Sparring 14-12 (2): "graag jouw advies" -> B; AGI_RET_ENH_{A,B}_2026-12-14.md): Agility 0.3 below
	-- level 30 and 0.6 from 30 (SixtySim + Rabble 0.27-0.30 at 20, Rabble 0.56-0.71 at 30-60; Flurry ~25). The 0.6 row is
	-- SHAMAN_AGI_HIGH below, picked in ns.ForeverStatDef. So +2 Strength beats +4 Agility only below 30 now (1.2 < 2).
	-- 12 Dec 2026 (Shaman controleronde A3 + B3, derde check deel 2: 8 sources put Strength above Intellect and tie
	-- Intellect to Mental Dexterity 415140, tier 2 = level 15, GEMETEN; none counts Intellect before it): Strength alone
	-- until Mental Dexterity is known, then Strength > Intellect as before. Strength stays first (Rob, 11 Nov).
	SHAMAN = { main = { "STRENGTH" }, stamTie = false, lead = "dps",
		later = { talent = "Mental Dexterity", talentId = 415140, main = { "STRENGTH", "INTELLECT" } },
		minor = { AGILITY = 0.3, STAMINA = 0.3, ARMOR = 0.02, ATTACK_POWER = 0.45 } }, -- AP 14 Dec 2026, as WARRIOR
	-- 12 Dec 2026 (Mage controleronde A3 T1 + B3 T2): `equal` like every BY_TREE.MAGE row below (was Int 1 / Spi 0.5
	-- before you chose a direction, a mismatch).
	MAGE = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1 },
	-- Warlock, 25 Nov 2026: spell damage first, then Intellect and Spirit the same; Stamina is no main stat any more (see
	-- BY_TREE.WARLOCK for the sources and Rob's choice).
	WARLOCK = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1, schools = { "SHADOW" } },
	-- 25 Nov 2026 (Fable check): was Agility, then Strength - wrong below 20: a Druid gets 2 attack power per Strength
	-- and 0 per Agility (ChrClasses, GEMETEN); Agility gives attack power only in Cat Form (768, level 20). Now the same
	-- as the Feral row: Strength and Agility count the same (`equal`: both weigh 1 in the tooltip math, was 1 / 0.5).
	-- 14 Dec 2026: attack power 0.4 as the cat row (BY_TREE.DRUID[2], see there).
	DRUID = { main = { "STRENGTH", "AGILITY" }, stamTie = true, equal = true, lead = "dps", minor = { ATTACK_POWER = 0.4 } },
}
-- `lead` (25 Nov 2026, Rob via Sparring: "begin maar met de Druid" → "Ja"): what comes BEFORE the stats in the "Do this
-- now" sentence, for text only (the tooltip math reads `main`). dps = weapon damage per second (in a form your attacks
-- do your weapon's DPS: Blizzard, Forever Class Deep Dive Druid 30 Sep 2026); spell / heal = the spell damage and
-- healing line on items. `armor` = name Armor between the two stats (Bear Form: +180% armor from items, GEMETEN).
-- See ForeverWeapons.lua "Which weapon?" for the sources.
-- `spellW` (25 Nov 2026, Rob via Sparring after his /dump: C_Item.GetItemStats gives ITEM_MOD_SPELL_POWER_SHORT in
-- Forever, GEMETEN): how much 1 point of spell damage counts in the tooltip / quest-hint math. 1 = casters and healers
-- (like their first main stat), 0.5 = Retribution and Protection Paladin (spell damage after Strength / Stamina). The
-- weights are AFGELEID (cautious). Absent = 0 (spell damage does not count). ForeverQuestHint.lua reads it.
-- `schools` (25 Nov 2026, after Rob's dumps: ITEM_MOD_FIRE_DAMAGE_DONE_SHORT on Inferno Robe, GEMETEN; the other
-- schools' keys GEMETEN in GlobalStrings): the one-school damage lines that count for this spec. A school line that is
-- NOT in the list (or any school line for a healer) = no verdict. Which spec casts which school is AFGELEID (Frost Mage
-- = Frost, Destruction = Shadow + Fire, Elemental = Nature + Fire, Balance = Nature + Arcane, Paladin = Holy, ...).
-- A Mage without a direction has no list on purpose: it casts all three, so a one-school line gets no verdict.

--[[ 16 Nov 2026 — stats per ROLE (Rob via sparring: "b , maar hou ook dps en heling in je achterhoofd" → on the four
	choices "alle 4 ja"). Research: docs/forever/STATS_PER_ROL_2026-11-16.md (mh-research, sources per row).
	1. The role comes from the player's own "direction" (ForeverDirection.lua, tree 1-3). No direction = the table above.
	   Tree order per class = the classic talent-tree order (AFGELEID; /mh donow check prints the tree NAME, so it shows).
	2. A tank line for Warrior, Paladin and Druid only (the only classes with the tank bit in ChrClasses.RolesMask,
	   GEMETEN), always as a second line in "Do this now".
	3. Guides disagree: Blizzard wins where it spoke (Enhancement = Strength), else Icy Veins; when guides disagree and
	   Blizzard did not speak, the two count the SAME (`equal`: both weigh 1 in the tooltip math).
	4. The green tooltip line and the quest-reward hint (ForeverQuestHint.lua) read ns.ForeverStatDef too, so the three
	   never contradict each other. This also ends Strength advice for Elemental/Resto Shaman and Holy/Prot Paladin,
	   Agility advice for Balance/Resto Druid, and gives Affliction Warlocks Spirit.
]]
local BY_TREE = {
	-- Warrior: only Protection differs (25 Dec 2026; Rob via Sparring 25-12: "b en ja", B = tank first). Before, a Protection
	-- Warrior got the damage row in the tooltip, the quest hint and Do this now. Order = TANK.WARRIOR (Stamina, Armor,
	-- Agility). Weights per point (Stamina = 1), all AFGELEID, no Forever sim for this found
	-- (docs/forever/TANK_STATS_AB_2026-12-25.md, round B): Agility 0.5 (second main stat), Strength 0.5, Attack Power 0.23
	-- (1 Strength = 2 attack power), Armor 0.03. No row for Arms and Fury = the class row above.
	WARRIOR = {
		[3] = { role = "tank", main = { "STAMINA", "AGILITY" }, stamTie = false, armor = true,
			minor = { STRENGTH = 0.5, ATTACK_POWER = 0.23, ARMOR = 0.03 } },
	},
	-- Hunter: only Survival differs (25 Nov 2026, Sparring's research: melee build, Agility then Strength, melee weapon
	-- DPS first). Beast Mastery and Marksmanship = the class row above (no row here = the class default).
	HUNTER = {
		-- lead "survival" = ranged weapon DPS below 30, melee weapon DPS from 30 (Strider Kick 1317257 at 30, GEMETEN by
		-- Sparring; Fable check 25 Nov)
		-- 14 Dec 2026 (AP_GEWICHT_AGI_B): melee sims (MythicSim 29 Nov, swingtimer 13 Dec, distillnote 6 Nov) put attack
		-- power at 0.37-0.46 of Agility and ranged attack power at ~0.04 -> 0.4 and 0.05. (A counted Survival as ranged.)
		[3] = { role = "melee", main = { "AGILITY", "STRENGTH" }, stamTie = true, lead = "survival",
			minor = { ATTACK_POWER = 0.4, RANGED_ATTACK_POWER = 0.05 } },
	},
	PALADIN = {
		[1] = { role = "heal", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "heal", spellW = 1 },
		-- Prot: Stamina, then spell damage (25 Nov 2026, Blizzard hotfix thread 2403040 post 12; see TANK.PALADIN). The
		-- spell damage now also counts in the tooltip math (spellW 0.5), so a Stamina-only item no longer beats one with a
		-- lot of spell damage by a single Stamina point.
		-- 6 Dec 2026 (Rob via Sparring 06-12: "alles ja, paladin is best belangrijk en word het meest voor tanken
		-- gebruikt"): Armor, Intellect, Strength and Agility count a little (`minor`, per point, Stamina = 1). Weights from
		-- docs/forever/PROT_PALADIN_STATS_RONDE_B_2026-12-06.md (mh-research, AFGELEID): 1 armor ≈ 1/(armor+400+85·level)
		-- less physical damage against 15 health per Stamina → 0.025 from level 15 to 60; Intellect 0.15 (mana for threat
		-- and heals), Strength 0.1 (threat; block value too small), Agility 0.1 (2 armor + a little crit, dodge unknown).
		-- spellW stays 0.5. Defense/Block are not read by MH yet (key names not measured in Forever).
		[2] = { role = "tank", main = { "STAMINA" }, stamTie = false, spell = true, spellW = 0.5, schools = { "HOLY" },
			minor = { ARMOR = 0.025, INTELLECT = 0.15, STRENGTH = 0.1, AGILITY = 0.1 } },
		-- Ret: Icy Veins Int > Str, SixtySim Str first, Blizzard silent → equal.
		-- 25 Nov 2026: lead = weapon DPS and spell damage (Holy Strike, seals and Judgement grow with spell damage).
		-- 12 Dec 2026 (Rob via Sparring 12-12: "Wissel op 35 (Aanbevolen)"): was `equal` from level 1, but Intellect gives Ret
		-- no spell damage before Champion of the Light (35, GEMETEN, A3 + B3). Now Strength first, equal from 35.
		[3] = { role = "melee", main = { "STRENGTH", "INTELLECT" }, stamTie = false, lead = "dpsspell",
			later = { talent = "Champion of the Light", talentId = 1311084, main = { "STRENGTH", "INTELLECT", equal = true } },
			spellW = 0.5, schools = { "HOLY" }, minor = { AGILITY = 0.7, STAMINA = 0.3, ARMOR = 0.02, ATTACK_POWER = 0.45 } }, -- AP + AGILITY 14 Dec, as the class row
	},
	PRIEST = {
		-- Healing: Icy Veins Spi > Int, others Int > Spi → equal.
		-- 25 Nov 2026: Discipline lead = healing (bouwchat's choice: its row is a healing role already), Holy = healing,
		-- Shadow = spell damage.
		[1] = { role = "heal", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "heal", spellW = 1 },
		[2] = { role = "heal", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "heal", spellW = 1 },
		[3] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1,
			schools = { "SHADOW" } },
	},
	SHAMAN = {
		[1] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1,
			schools = { "NATURE", "FIRE" } },
		[2] = { role = "melee", main = { "STRENGTH" }, stamTie = false, lead = "dps", -- Blizzard: Strength
			later = { talent = "Mental Dexterity", talentId = 415140, main = { "STRENGTH", "INTELLECT" } }, -- 12 Dec 2026: as the class row
			minor = { AGILITY = 0.3, STAMINA = 0.3, ARMOR = 0.02, ATTACK_POWER = 0.45 } }, -- as the class row above (AGILITY 0.3/0.6 by level, 14 Dec)
		-- Resto, 25 Nov 2026 (Sparring's research: 6 guides): Intellect above Spirit; was `equal`.
		[3] = { role = "heal", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "heal", spellW = 1 },
	},
	MAGE = {
		-- Icy Veins Frost Spi > Int, Mobalytics Int > Spi → equal, every tree.
		[1] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "ARCANE" } },
		[2] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "FIRE" } },
		[3] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "FROST" } },
	},
	WARLOCK = {
		-- 25 Nov 2026, choice (a) (Sparring: "Voor alle drie de richtingen hetzelfde: spell damage eerst, dan Intellect en
		-- Spirit even belangrijk. Stamina noemen we niet meer als hoofd-stat." Rob: "Ik volg jouw advies."). Sources: the
		-- Forever dev notes of 3 Nov (the demon gets 2 health per Stamina, was 7.5); Life Tap scales with Spirit (DB2 spell
		-- 1454 + Blizzard posts 24 Sep / 7 Oct); every guide puts spell power first. Stamina stays only as the tie-break.
		[1] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "SHADOW" } },
		[2] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "SHADOW" } },
		[3] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1,
			schools = { "SHADOW", "FIRE" } },
	},
	DRUID = {
		[1] = { role = "caster", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1,
			schools = { "NATURE", "ARCANE" } },
		-- Cat: Icy Veins Agi, Mobalytics/ForeverDB Str ≥ Agi → equal.
		-- 14 Dec 2026 (AP_GEWICHT_AGI_B): attack power 0.4 (seven of eight sources 0.35-0.45; with Heart of the Wild and
		-- Kings 1 Strength is ~2.4 AP, conquestcapped 25 Nov). A said 0.5 from the bare 2 AP per Strength.
		[2] = { role = "melee", main = { "AGILITY", "STRENGTH" }, stamTie = true, equal = true, lead = "dps",
			minor = { ATTACK_POWER = 0.4 } },
		[3] = { role = "heal", main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "heal", spellW = 1 },
	},
}

-- Second line in "Do this now": when you tank.
local TANK = {
	-- 25 Nov 2026 (Sparring's research + second check): Stamina, then Armor, then Agility. Icy Veins Protection (4 Nov
	-- 2026) and wowhandbook put Agility before Strength for a tank. The old note here ("Icy Veins leveling: Str first")
	-- was about levelling, not tanking. Text only gets the weapon DPS lead and Armor (`lead`, `armor`).
	-- 25 Nov 2026 (Fable check): no weapon-DPS lead for tanks any more: "weapon DPS first, then Stamina" clashed with the
	-- "Tanking: Stamina first" in the weapon text. For a tank Stamina is first, in both places.
	WARRIOR = { main = { "STAMINA", "AGILITY" }, armor = true },
	-- 21 Nov 2026 (Rob via sparring: "welke talentpunten" / tanking a Paladin; GO "Ja, voeg dat maar toe"): was Stamina,
	-- then Strength (16 Nov research, no guide named for that row). Read today: wowforeverbuilder.com Protection page
	-- (talent snapshot 3 Nov, client 1.60.1.70753) "Defense to 440, Stamina, Spell power, Intellect, Block value, Armor",
	-- no Strength, and "Spell power raises Consecration and Holy Shield threat; it is a tank stat for you". Mobalytics Prot
	-- (8 Nov, per sparring's mh-research report; 403 for our fetch): from 20 Spell Power, Stamina, Intellect, Strength.
	-- Icy Veins: 403, not read. So: Stamina, then Intellect (MH has no Spell Power / Defense stat in this table).
	-- 25 Nov 2026: Stamina, then spell damage (`spell` = text only). Blizzard hotfix thread 2403040, post 12, 17 Nov 2026:
	-- "We are leaning more into Paladin tanks favoring Spell Power as their primary stat for dealing damage". Intellect as
	-- the second stat is gone (it was the open point "Prot Intellect").
	PALADIN = { main = { "STAMINA" }, spell = true },
	-- Bear: Stamina, then Armor, then Agility (text: armor; no weapon-DPS lead for tanks any more, see above).
	-- 13 Dec 2026 (Druid check A3 + B3): the 25 Nov comment still said "weapon DPS first"; the data already followed above.
	DRUID = { main = { "STAMINA", "AGILITY" }, armor = true },
}

-- 14 Dec 2026 (Rob via Sparring 14-12: "A en C"): a Feral who chose the bear (ns.ForeverFeralBear) is judged as a tank in
-- the tooltip, the quest hint and "Do this now". Order = the TANK.DRUID row above (Stamina, Armor, Agility).
-- Weights per point (Stamina = 1), docs/forever/DRUID_BEER_STATS_{A,B}_2026-12-14.md (A Sonnet, B Opus, both agree):
--   GEMETEN: Strength = 2 attack power, Agility = 0 attack power in Bear/Dire Bear (ChrClasses); Stamina = 15 health
--   (hotfix 1 Dec); Bear Form +180% armor from items, Dire Bear Form +360% from level 40.
--   AFGELEID (sims of Wowhead/Method, scaled): Strength 0.45, Agility 0.4-0.64 (here 0.5 = the second main stat, so the
--   text keeps "Stamina, then Armor, then Agility"), Armor 0.10 below 40 and 0.17 from 40 (Dire Bear doubles it; B).
--   Intellect and Spirit 0. Open (only a test in game settles it): is green "+armor" multiplied too?
--   14 Dec 2026 (Sparring 14-12, after Forever Coop's changelog — an idea, not a source): green "+Attack Power" on an
--   item counted for nothing, so a clear bear upgrade could say "not better". 285 items carry it (ItemSparse stat 38,
--   GEMETEN). Weight 0.225 = half of Strength (1 Strength = 2 attack power, GEMETEN; Method Feral Tank 11 Dec 2026:
--   AP 0.22 vs Str 0.49, one source). Spirit stays 0 (Method: "not important for Bears"). Ranged AP: 0 for a bear.
--   docs/forever/BEER_ATTACK_POWER_A_2026-12-14.md.
local function BearRow(armorW)
	return { role = "tank", main = { "STAMINA", "AGILITY" }, stamTie = false, armor = true,
		minor = { STRENGTH = 0.45, ATTACK_POWER = 0.225, ARMOR = armorW } }
end
local BEAR_LOW, BEAR_HIGH = BearRow(0.10), BearRow(0.17)
local DIRE_BEAR_LEVEL = 40 -- Dire Bear Form (B: GEMETEN)

-- 14 Dec 2026 (Rob via Sparring 14-12 (2), advice B; AGI_RET_ENH_B_2026-12-14.md): Enhancement Agility 0.3 below level 30,
-- 0.6 from 30 (the step lies between 21 and 29, NOT GEMETEN; 30 is the first measured point). Copies of the class row and
-- BY_TREE.SHAMAN[2] with only `minor` changed; `main`/`later` are shared on purpose (same stats, same Mental Dexterity).
local SHAMAN_AGI_LEVEL = 30
local function WithAgility(row, agi)
	local copy, minor = {}, {}
	for k, v in pairs(row) do
		copy[k] = v
	end
	for k, v in pairs(row.minor) do
		minor[k] = v
	end
	minor.AGILITY = agi
	copy.minor = minor
	return copy
end
local SHAMAN_AGI_HIGH = {
	[ns.FOREVER_MAIN_STATS.SHAMAN] = WithAgility(ns.FOREVER_MAIN_STATS.SHAMAN, 0.6),
	[BY_TREE.SHAMAN[2]] = WithAgility(BY_TREE.SHAMAN[2], 0.6),
}
--- The Enhancement row for this level (the same row below 30), and a note for the diagnosis text.
local function ShamanAgilityStep(row)
	local high = row and SHAMAN_AGI_HIGH[row]
	if not high then
		return row, ""
	end
	local lvl = (UnitLevel and UnitLevel("player")) or 1
	if lvl >= SHAMAN_AGI_LEVEL then
		return high, (", Agility x%g (level %d)"):format(high.minor.AGILITY, lvl)
	end
	return row, (", Agility x%g (level %d)"):format(row.minor.AGILITY, lvl)
end

--- The stat def for this class and this character's direction: def, role, source ("direction N" or "class default").
--- `as` (14 Dec 2026, the Feral bear): "bear" or "cat" asks for that Feral row whatever the choice is (the tooltip's
--- second line for a Feral, ForeverQuestHint.lua); nil = this character's own choice.
function ns.ForeverStatDef(token, as)
	local base = ns.FOREVER_MAIN_STATS[token]
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	if token == "DRUID" and (as == "bear" or as == "cat") then
		band = 2
	end
	if token == "DRUID" and band == 2 then
		local bear
		if as then
			bear = (as == "bear")
		else
			bear = ns.ForeverFeralBear and ns.ForeverFeralBear() or false
		end
		if bear then
			local lvl = (UnitLevel and UnitLevel("player")) or 1
			local row = (lvl >= DIRE_BEAR_LEVEL) and BEAR_HIGH or BEAR_LOW
			return row, row.role, ("direction 2, Feral as a bear (tank), armor x%g (level %d)"):format(row.minor.ARMOR, lvl)
		end
	end
	local row = band and BY_TREE[token] and BY_TREE[token][band]
	if row then
		local stepped, note = ShamanAgilityStep(row)
		return stepped, row.role, "direction " .. tostring(band) .. note
	end
	local role = (token == "HUNTER" and "ranged") or ((token == "MAGE" or token == "WARLOCK" or token == "PRIEST") and "caster")
		or "melee"
	local stepped, note = ShamanAgilityStep(base)
	return stepped, role, (band and ("direction " .. band .. " (same as the class default)") or "class default (no direction chosen)") .. note
end

--- 23 Dec 2026 (Rob via Sparring 21-12: "ik realiseer me dat ik later meer gear moet meenemen als ik bv ga tanken en of
--- healen"): the row of a ROLE, whatever this character's direction is, for the stats line in "What to press". Only that
--- line asks this; "Do this now", the tooltip and the quest hint keep following the direction (ns.ForeverStatDef).
--- @param band the role's talent tree (1-3); `form` = "bear" / "cat" for the two Feral roles
--- @return def, which row and why (for /mh order why)
function ns.ForeverRoleStatDef(token, band, form)
	if token == "DRUID" and (form == "bear" or form == "cat") then
		local def, _, from = ns.ForeverStatDef(token, form)
		return def, "the " .. form .. " row (" .. from .. ")"
	end
	local row = band and BY_TREE[token] and BY_TREE[token][band]
	local def, note = ShamanAgilityStep(row or ns.FOREVER_MAIN_STATS[token])
	return def, (row and ("the row of tree " .. band .. ", " .. tostring(row.role))
		or ("the class row (tree " .. tostring(band) .. " has no row of its own)")) .. note
end

--- The tank def for Warrior/Paladin/Druid, else nil.
function ns.ForeverTankStatDef(token)
	return TANK[token]
end
