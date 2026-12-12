# Warrior-controleronde Forever, ronde B, stuk 3 (advies, richting, stats, volgend talent)

Datum: 12 dec 2026. Onafhankelijke ronde B (Opus). Geen andere WARRIOR_CONTROLERONDE-rapporten gelezen.

**Bronnen**
- Forever DB2 via `tools/gamedata.py` (voordeur), **build 1.60.1.71346**, enUS (en deDE voor één naam). Tabellen:
  SpellName, Spell, SpellEffect, SpellEquippedItems, SpellMisc, SpellRange, ChrClasses, GlobalStrings, Item,
  TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
- `Modules/ForeverTrainerData.lua` r.1309-1398 (trainer-levels Warrior).
- Blizzard Warrior deep dive van 30 sep 2026, geciteerd op het Blizzard-forum (us.forums.blizzard.com, 30 sep 2026,
  draad "Warriors rejoice! No extra Rage on crit has been reverted"): "Rage gained is now based on the speed of the weapon
  that dealt the damage".
- Wowhead News, Warrior deep dive door Babyhoof, 7 okt 2026 (rage-formule, 2H x1,3, off-hand de helft).
- wowforeverplaybook.com "WoW Forever Warrior Changes", bijgewerkt 26 nov 2026 (rage bij geraakt worden; geen
  Warrior-rage-hotfix na de launch tot 26 nov).
- theforeverera.com Warrior-gids, bijgewerkt 24 okt 2026, build 1.60.1.70170 (wapenskill tot 5 per level).

Let op: één Grep met glob `!docs/**` liet per ongeluk een paar regels uit `docs/forever/FOREVER_MAIN_STATS_2026-11-07.md`
zien. Die regels heb ik NIET als bron gebruikt; de GlobalStrings heb ik zelf opnieuw in DB2 opgevraagd.

**Telling: FOUT 1, TWIJFEL 1**

## FOUT

### F1. FWADV_WAR_7 gebruikt het oude spell-id 12281 voor Weaponmaster

- **Waar:** `Locales/enUS.lua:5631` (FWADV_WAR_7), twee keer `<S:12281>`.
- **Oude tekst:** "the <T:1> talent <S:12281>: axes and polearms give crit, maces and staves ignore armor, swords give
  extra attacks. ... <S:12281> needs 20 points in <T:1>."
- **Waarom:**
  - GEMETEN (DB2 71346, SpellName): 12281 en 1290261 heten allebei "Weaponmaster" (deDE allebei "Waffenmeister").
  - GEMETEN (DB2 71346, Spell): 12281 heeft de oude tekst "Gives you a $m1% chance to get an extra attack on the same
    target after dealing damage with your Sword." Alleen zwaarden. 1290261 heeft de nieuwe tekst met bijl/stangwapen
    crit, knots/staf armor negeren, zwaard extra aanval. Dat is precies wat FWADV_WAR_7 beschrijft.
  - GEMETEN (DB2 71346): 12281 → TraitDefinition 135474 → TraitNodeEntry 130673. 1290261 → 135475 → 130674.
    TraitNodeXTraitNodeEntry: 130674 zit in node **105944** (de Weaponmaster-node in de Arms-boom, ook in
    ForeverTalentNext). 130673 zit in **geen enkele** node (15 entries gevraagd, 13 gevonden; positieve controle: de
    andere 13 kwamen wel terug). Dus 12281 is niet het talent dat de speler kan kiezen.
  - AFGELEID: omdat `<S:id>` alleen de naam toont (`ForeverWeapons.lua:391`, `SpellName(id)`), ziet de speler in enUS en
    deDE nu geen verschil. Andere talen heb ik niet nagekeken; daar kan het oude id een andere naam hebben.
- **Voorstel:** `<S:12281>` → `<S:1290261>`, overal. GEMETEN (Grep op `Locales/`, 12 dec 2026): 8 regels, elk met de
  tag twee keer: `enUS.lua:5631`, `nlNL.lua:4638`, `ruRU.lua:6759`, `Translations2026.lua:26788`, `26969`, `27150`,
  `27331`, `27512`. Elders in de code niet gezocht. Klein werk, geen zichtbaar risico.

## TWIJFEL

### T1. Tank-regel Warrior zet Agility tweede, terwijl MH's eigen tanktekst op Strength leunt

- **Waar:** `Modules/ForeverMainStats.lua:165` (TANK-tabel): `WARRIOR = { main = { "STAMINA", "AGILITY" }, armor = true }`.
- **Oude code:** Stamina eerst, Agility tweede; Strength staat niet in de tankregel.
- **Waarom:**
  - GEMETEN (DB2 71346, GlobalStrings 14267 WARRIOR_STRENGTH_TOOLTIP): bij een Warrior geeft Strength
    "Attack Power" **en** "Block Value".
  - GEMETEN (DB2 71346, Spell 23922): Shield Slam "causing $s2 damage, increased by your Block Value".
  - GEMETEN (DB2 71346, Spell 6572): Revenge-tekst rekent met `$<APRatio>*$apm`, dus met Attack Power.
  - GEMETEN (GlobalStrings 59038 WARRIOR_AGILITY_TOOLTIP): Agility geeft crit, Ranged Attack Power, armor en dodge.
  - AFGELEID: de tank-aanvallen die FWADV_WAR_4 noemt (Shield Slam, Revenge) worden sterker van Strength, niet van
    Agility. Agility geeft wel armor en dodge (minder schade). Beide keuzes zijn te verdedigen. Het commentaar noemt Icy
    Veins Protection (4 nov) en wowhandbook als bron voor Agility vóór Strength; die gidsen heb ik niet zelf gelezen.
- **Voorstel:** laten staan als de gidsen het zo zeggen, maar één keer nalezen of Icy Veins (na 18 aug 2026) voor
  Forever-Protection echt Agility boven Strength zet. Zo niet: `{ "STAMINA", "STRENGTH" }`.

## Nagekeken en OK

- **FWADV_WAR_2** (`enUS.lua:5626`): GEMETEN (SpellEffect 71346): Mortal Strike 12294 en Overpower 7384 gebruiken
  effect 121 (genormaliseerde wapenschade), Slam 1464 effect 17 (gewone wapenschade). Alle drie "weapon damage plus".
  AFGELEID: ook bij genormaliseerde schade telt de eigen wapenschade per klap, dus een trager wapen met dezelfde DPS slaat
  harder per klap. Tekst klopt. Opmerking: 1464 is "Slam" Rank 2 (trainer level 30); Rank 1 is 1240193 (level 20).
  Zelfde naam, dus geen zichtbaar verschil.
- **FWADV_WAR_3 / FDIRB_W_DUAL** (`enUS.lua:5627`, `5405`; `ForeverDirection.lua` band 2 `wSpell = 674`): GEMETEN
  (ForeverTrainerData): Dual Wield 674 op level 20.
- **FWADV_WAR_4** (`enUS.lua:5628`): GEMETEN (SpellEquippedItems 71346): Shield Bash 72, Shield Block 2565 en Shield
  Slam 23922 vragen ItemClass 4 met subklasse-masker 64 (schild). Revenge 6572 vraagt alleen een wapen (klasse 2), dus
  niet in het schild-rijtje: klopt. Shield Slam en block value, Revenge en Attack Power: zie T1, GEMETEN.
  `ForeverDirection.lua` band 3 `needs` (23922, 2565, 72 = "shield") klopt daarmee ook.
- **FWADV_WAR_5** (`enUS.lua:5629`): GEMETEN (Blizzard deep dive 30 sep, via het forum): rage bij slaan hangt af van de
  wapensnelheid. GEMETEN (Wowhead 7 okt): rage per klap = 3,46 x snelheid, x1,3 voor een tweehander, off-hand de helft;
  dus per seconde gelijk bij hetzelfde soort wapen (AFGELEID uit die formule). GEMETEN (beta-notes 1 okt, via
  theforeverera en talentsforever): crit geeft 100% meer rage. GEMETEN (deep dive): geraakt worden geeft rage. Tekst klopt.
- **FWADV_WAR_6** (`enUS.lua:5630`): GEMETEN (ChrClasses ID 1, 71346): AttackPowerPerStrength 2,
  AttackPowerPerAgility 0, RangedAttackPowerPerAgility 2. GlobalStrings 59038: Agility = crit, ranged AP, armor, dodge.
  Tekst klopt. ("Hit chance is very good too" niet apart gemeten; AFGELEID logisch, want missen kost rage.)
- **FWADV_WAR_7, rest** (`enUS.lua:5631`):
  - "needs 20 points in <T:1>": GEMETEN. Node 105944 zit in groep 11646 → TraitCond 43517: SpentAmountRequired 20 in
    groep 12821 (Arms-nodes, o.a. 105957, 105956, 105955, 105952, 105950, 105947, 105949, 105948).
  - "Your race no longer gives a weapon bonus": GEMETEN (DB2 71346). Spell 20574 heet nu "Savage", 20597 "Ruthless",
    beide "Increases your critical strike chance with all spells and attacks/abilities by $s1%", aura 290, 1%, en
    **geen** rij in SpellEquippedItems (dus niet aan een wapen gebonden). Klopt dus. (Een gids van 24 okt zei nog
    "crit met dat wapen"; DB2 71346 is nieuwer.)
- **FWADV_WAR_8** (`enUS.lua:5632`), afstand: GEMETEN (SpellMisc + SpellRange 71346): Shoot Bow 2480, Shoot Gun 7918,
  Shoot Crossbow 7919 en Throw 2764 hebben RangeIndex 74 "Ranged Weapon", 8 tot 30 meter. Klopt.
- **FWADV_WAR_9** (`enUS.lua:5633`): "de max is 5 keer je level": GEMETEN bij theforeverera (24 okt 2026). Klopt.
- **ForeverMainStats r.25** `WARRIOR = { main = { "STRENGTH", "AGILITY" } }`: past bij ChrClasses (Strength 2 AP,
  Agility geen melee-AP maar wel crit, en crit geeft nu extra rage). OK.
- **ForeverDirection.lua** Warrior (r.222-239): band 1 tweehanders, band 2 Dual Wield 674 op 20, band 3 schild met
  Shield Slam op 40. Plate 40: GEMETEN (ForeverTrainerData, Plate Mail 750 op level 40). Shield Slam 40: zie hieronder.
- **ForeverTalentNext.lua** Warrior (boom 1117, r.162-217), GEMETEN (TraitNodeXTraitNodeEntry 71346), deze 13
  node/spell-paren kloppen: 105941 = 12294 Mortal Strike, 105944 = 1290261 Weaponmaster, 105948 = 12163,
  105949 = 1310222 Spearing Strike, 105959 = 23922 Shield Slam, 105962 = 16538 Bastion (entry 130692), 105966 = 1310317
  Vanguard, 105971 = 1310316 Master of Defense, 105976 = 12298 Shield Specialization, 110524 = 1289682 Bloodthrill,
  110857 = 1323964 Lingering Rage (MaxRanks 5, lijst neemt er 2: mag), 110858 = 12862 Improved Slam, 113636 = 1329555
  Reckless Swings.
- **Volgorde haalbaar**, GEMETEN (TraitCond + groepen 71346), opgeteld met de lijst (AFGELEID):
  - Protection: Bastion (groep 11665 → cond 43534: 25 punten in groep 12831). Vóór Bastion staan precies 25 punten in
    nodes van 12831. Shield Slam (groep 11664 → cond 43533: 30 in groep 11670): vóór Shield Slam precies 30 punten in
    nodes van 11670. Shield Slam = 31e punt = level 40 (regel "eerste punt op 10, één per level", AFGELEID).
  - Arms: Spearing Strike/2HWS (groep 11647 → cond 43518: 15 in groep 12823): precies 15 ervoor. Sweeping Strikes,
    Bloodthrill en Weaponmaster (groep 11646 → cond 43517: 20 in groep 12821): precies 20 ervoor bij Sweeping Strikes.
    Mortal Strike (groep 11644 → cond 43515: 30 in groep 11650): precies 30 Arms-punten ervoor (Bloodthrill 110524 en
    Improved Slam 110858 tellen mee, ze staan in 11650). MS = 31e punt = level 40.

## Niet nagekeken

- ForeverTalentNext: de andere node/spell-paren (105969/12797, 105972/12287, 105970/12975, 105974/12301, 105975/12297,
  105965/12809, 105961/29787, 105956/12286, 105957/16462, 105939/12320, 105955/12285, 105937/12322, 105952/12290,
  105950/12834, 105947/16493, 105945/12292, 105931/12317, 105935/12323) en hun MaxRanks. Wel gezien dat deze nodes in
  de juiste boom-groepen zitten, niet welk spell erin zit.
- FWADV_WAR_8: of pijlen en kogels in Forever echt nodig zijn. Wel GEMETEN dat ze bestaan in DB2 71346 (Item 2512,
  3030 = klasse 6 sub 2; 2516, 2519 = klasse 6 sub 3; InventoryType 24) en ook pijlkokers (2101, 2102, klasse 11).
  Bestaan is geen bewijs dat het nodig is. Ook "thrown weapons need nothing" niet nagekeken.
- FWADV_WAR_9: "skill begint op 1" niet nagekeken.
- FWADV_WAR_3: "de tragere in je main hand" niet apart nagekeken.
- FWADV_WAR_7: wat Two-Handed Weapon Specialization (12163) precies doet; alleen de naam en de node.
- De tank-gidsen uit het commentaar van ForeverMainStats r.165 (zie T1).
- Andere talen dan enUS en deDE voor de naam van 12281 (bijv. ruRU, die de tag ook gebruikt).
