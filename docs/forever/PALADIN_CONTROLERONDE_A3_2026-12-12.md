# Paladin-controleronde Forever, ronde A, stuk 3 (12 dec 2026)

Onderwerp: wapenadvies (FWADV_PAL_*), race-tips, richting, stats en volgend talent voor de Paladin in WoW Forever.
Alleen gelezen en gemeten. Er is niets aan de code veranderd.

## Bronnen

- **Forever DB2**, build 1.60.1.71346 (wago.tools CSV via `tools/gamedata.py --game forever`), gemeten 12 dec 2026.
  Tabellen: SpellName, Spell (Description), SpellEffect, SpellLevels, SpellEquippedItems, SkillRaceClassInfo,
  TraitDefinition, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, CharBaseInfo, ItemSparse.
- **Code** (gelezen 12 dec 2026): `Locales/enUS.lua`, `Modules/ForeverMainStats.lua`, `Modules/ForeverDirection.lua`,
  `Modules/ForeverTalentNext.lua`, `Modules/ForeverWeapons.lua`, `Modules/ForeverTrainerData.lua`,
  `Modules/ForeverHowToPlay.lua`.
- Geen webbronnen gebruikt. Niets onder `docs/` gelezen (ook het Mage-voorbeeld niet).

Telling: FOUT 0, TWIJFEL 2

---

## T1 (TWIJFEL) - Ret-stats: zonder richting iets anders dan met richting Ret

**Waar:** `Modules/ForeverMainStats.lua:29-31` (klasse-rij) tegen `Modules/ForeverMainStats.lua:108-111`
(BY_TREE.PALADIN[3], Ret). Ook het commentaar op regel 13-14.

**Oude code:**
- Regel 29-30: `PALADIN = { main = { "STRENGTH", "INTELLECT" }, ... later = { talent = "Champion of the Light", main = { "INTELLECT", "STRENGTH" } }, ...`
- Regel 108-111: `-- Ret: Icy Veins Int > Str, SixtySim Str first, Blizzard silent → equal.` en
  `[3] = { role = "melee", main = { "STRENGTH", "INTELLECT" }, stamTie = false, equal = true, ... }` (geen `later`).
- Regel 13-14: "Chosen: Strength first, flipping to Intellect once the talent that converts Intellect is known (`later`)".

**Waarom:**
- GEMETEN (code, 12 dec 2026): zonder gekozen richting geldt de klasse-rij: Strength telt 1, Intellect 0.5, en bij
  Champion of the Light draait het om. Met richting Ret geldt `equal = true`: beide tellen 1, zonder wissel.
- GEMETEN (code): de standaardboom voor de Paladin is Ret (`ForeverTalentNext.lua:39`, DEFAULT PALADIN = 3). Een Paladin
  zonder richting krijgt dus Ret-talenten, maar andere stat-weging dan een Paladin met richting Ret.
- GEMETEN (Forever DB2, TraitCond 43434): Champion of the Light (node 110882) vraagt 25 bestede punten, dus level 35.
  De `later`-wissel kan dus pas vanaf level 35 spelen.
- GEMETEN (code, regel 49-50): bij de Mage is precies dit soort verschil op 12 dec 2026 rechtgezet
  ("was Int 1 / Spi 0.5 before you chose a direction, a mismatch").
- AFGELEID: het commentaar op regel 13-14 beschrijft de klasse-rij, niet de Ret-rij. Wie alleen het commentaar leest,
  denkt dat Ret ook "Strength eerst, later Intellect" doet.

**Voorstel:** maak de twee rijen gelijk. Optie a: de klasse-rij krijgt `equal = true` en geen `later` (zoals de
Ret-rij, en zoals de Mage-oplossing). Optie b: de Ret-rij krijgt dezelfde `later` als de klasse-rij. Pas daarna het
commentaar op regel 13-14 aan. Rob kiest a of b.

---

## T2 (TWIJFEL) - Relic-tekst: "The first one we found needs level 20"

**Waar:** `Locales/enUS.lua:5624` (FWADV_PAL_8).

**Oude tekst:** "**Relic slot:** it holds a <S:27762>, a small Paladin-only book with a small bonus. The first one we
found needs level 20."

**Waarom:**
- GEMETEN (Forever DB2 ItemSparse, `Display_lang~Libram`, 12 dec 2026): de Libram-items met InventoryType 28 (relic)
  hebben deze RequiredLevel:
  - 1: 205420 Libram of Judgement, 208849 Libram of Blessings, 208851 Libram of Justice, 211472 Libram of Banishment
  - 5: 205218 Libram of Discovery
  - 18: 213513 Libram of Deliverance
  - 40: 249442 Libram of Invocation (er is ook "Formula: Libram of Invocation", 249494)
  - 55: 228175 Libram of Holy Alacrity (er is ook een Formula, 249530)
  - 60: 22402, 23006, 23203, 272434, 272435, 272436, 279247, 279248
- GEMETEN: geen enkele Libram-relic in deze lijst vraagt level 20.
- NIET GEMETEN: of de items met level 1, 5 en 18 in Forever echt te krijgen zijn. Hun tekst ("Learn a new ability
  after...") lijkt op Season of Discovery (AFGELEID). Een relic zonder "Libram" in de naam valt buiten deze zoekopdracht,
  dus "geen level-20-relic" is niet bewezen.
- AFGELEID: "the first one we found" kan uit een in-game vondst komen. Dat kan ik niet controleren.

**Voorstel:** het getal "level 20" schrappen ("The first ones need a fairly high level" of helemaal weg), of eerst
nameten welke relic een Forever-speler het eerst kan krijgen (bron: Wowhead Forever-itempagina of een in-game vondst).

---

## Klopt

Alles hieronder GEMETEN in Forever DB2 build 1.60.1.71346 op 12 dec 2026, tenzij anders gezegd.

- **Alle `<S:id>`** in FWADV_PAL_1-8 bestaan in SpellName.
- **Talent of niet** (TraitDefinition): talent zijn 20925 Holy Shield, 20375 Seal of Command, 20111 Two-Handed Weapon
  Specialization, 20060, 1328544 en 1311084 Champion of the Light. Geen talent (trainer-spell) zijn 20163, 678, 20154,
  25780 en 20271. PAL_3 "<S:20375> is a talent" klopt.
- **PAL_4, Seal of Fury "from level 10":** SpellLevels 1311649 BaseLevel 10; `ForeverTrainerData.lua:538` heeft
  `l = 10, id = 1311649`. Hogere ranks 18, 26, 34, 42, 50, 58 kloppen met de trainerdata.
- **PAL_4, absorb "as big as that swing's Holy damage":** SpellEffect 20163 index 1 BasePoints 100 (100%).
- **PAL_4, "<S:20925> only works with a shield":** SpellEquippedItems 20925 = class 4, subclass-mask 64 (schild).
- **PAL_4, Judgement laat de vijand jou aanvallen:** bevestigd in de beschrijving (vorige meting, zelfde build).
- **PAL_5, wapens die een Paladin niet kan gebruiken:** SkillRaceClassInfo (`--limit 0`, 29 rijen) geeft geen
  Paladin-bit (bit 2) voor 118 dual wield, 136 staves, 173 daggers, 473 fist weapons, 45 bows, 46 guns, 226 crossbows,
  176 thrown, 228 wands. Positieve controle in dezelfde run: 229 polearms heeft mask 7 (met Paladin).
- **Wapens die wel kunnen:** 1H axe/mace/sword, 2H axe/mace/sword, polearm (MinLevel 20), schild. Polearm vanaf 20 klopt
  met `ForeverWeapons.lua:36` (`level = 20`).
- **Harnas:** mail MinLevel 0, plate MinLevel 40. Klopt met `ForeverDirection.lua:223`
  (`PALADIN = { { "mail" }, { "plate", 40 } }`).
- **PAL_7, 20111 met een tweehander:** SpellEquippedItems 20111 = class 2, mask 136546 (tweehanders); de beschrijving
  noemt het lagere threat (vorige meting).
- **Richting Prot heeft een schild nodig vanaf 30:** Holy Shield node 105628, TraitCond 43383, 20 punten = level 30.
  Klopt met `ForeverDirection.lua` `needs = { { 20925, "shield", 30 } }`.
- **Talent-levels in ForeverTalentNext:** SoC level 20 (cond 43437, 10 punten), 2H Spec level 25 (43436, 15),
  Champion of the Light level 35 (43434, 25), Holy Shield level 30 (43383, 20), Shieldsworn level 40 (50987, 30).
  AFGELEID (geteld in de orders): de punten vóór elk talent halen de drempel precies.
- **Races:** CharBaseInfo ClassID 2 = races 1, 3, 5 (Human, Dwarf, Undead). De race-tips in `ForeverHowToPlay.lua`
  (RACE_INFO) noemen voor de Undead geen caster-tip voor de Paladin (UND_C_CAST alleen bij Priest, Mage, Warlock).
- **Seal-tooltips:** Spell 20154 (Seal of Righteousness) zegt zelf "Slower weapons cause more Holy damage per swing".
  Dat past bij PAL_2 "With <S:20154> the speed matters less" als het om schade per seconde gaat (AFGELEID; zie
  "Niet nagekeken").

## Niet nagekeken

- **Seal of Righteousness per seconde:** de variabelen `$<1h>` en `$<2h>` in de tooltip van 20154 zijn niet uitgerekend.
  Of de schade per seconde echt bijna gelijk blijft bij elke wapensnelheid (PAL_2, PAL_3), is dus AFGELEID, niet gemeten.
- **Seal of Command:** de proc-regel (SpellAuraOptions, procs per minuut) en de coëfficiënt van 20424 zijn niet gemeten.
- **PAL_6:** "Agility geeft dodge maar geen attack power" voor de Paladin is niet nagemeten in ChrClasses.
- **Touch of the Grave 1260189** en andere ras-spells: alleen het id bestaat; de werking per ras niet nagekeken.
- **Relics:** of de Libram-items met level 1, 5 en 18 in Forever te krijgen zijn; relics zonder "Libram" in de naam.
- **Waarden per rank** (CurvePoint, schaal per level) van de seals.
- **Buiten Paladin-scope, alleen gezien:** `ForeverWeapons.lua:36` polearm heeft `classes = 1031` (1+2+4+1024, dus
  ook Druid). De SkillRaceClassInfo-rij voor 229 die ik zag heeft mask 7 (geen Druid). Of er een tweede 229-rij voor de
  Druid is, heb ik niet nagekeken.
- **Het Mage-voorbeeldrapport onder `docs/`:** niet gelezen (regel: niets onder docs/ lezen).
