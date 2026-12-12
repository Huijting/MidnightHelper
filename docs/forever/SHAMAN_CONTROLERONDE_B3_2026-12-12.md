# Shaman-controleronde Forever, ronde B, stuk 3 (12 dec 2026)

**Wat:** wapens (ForeverWeapons SHAMAN + FWADV_SHA_1..8), ras-regels voor Shaman, stats (ForeverMainStats),
richting (ForeverDirection), talentvolgorde (ForeverTalentNext). Onafhankelijk: geen ronde-A-rapport gelezen.

**Bronnen:** Blizzard DB2 via `tools/gamedata.py` (wago.tools), game `forever`, build **1.60.1.71346**, gemeten
12 dec 2026. Tabellen: SpellName, Spell, SpellEffect, SkillRaceClassInfo, TraitNode, TraitNodeXTraitNodeEntry,
TraitNodeEntry, TraitDefinition, TraitEdge, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
Daarnaast MH's eigen `Modules/ForeverTrainerData.lua` r.993-1082 (trainerlijst).

**Telling: FOUT 0, TWIJFEL 2** (plus 1 opmerking die niet meetelt)

---

## Punt 1 (TWIJFEL) - "Een Shaman kan geen twee wapens dragen"

- **Waar:** `Locales/enUS.lua` r.5609 (FWADV_SHA_1).
- **Oude tekst:** "A Shaman can't hold a weapon in each hand."
- **Waarom:**
  - GEMETEN (SkillRaceClassInfo, 71346): er is een rij voor skill 118 (Dual Wield) met ClassMask 64 = Shaman.
    Rij-ID 2455, Flags 146, Availability 0, MinLevel 0. Warrior/Hunter (rij 132, level 20) en Rogue (rij 131,
    level 10) hebben zo'n rij ook. De skill is dus voor Shaman niet dicht gezet.
  - GEMETEN (SpellName, 71346): spell 408496 "Dual Wield Specialization" bestaat.
  - GEMETEN (TraitDefinition, 71346): 408496 is GEEN van de 50 talenten in boom 1082. Er is dus geen talent dat
    het geeft.
  - GEMETEN (ForeverTrainerData r.993-1082, levels 1-38): de trainer leert geen Dual Wield. Levels 40-60 van die
    lijst heb ik NIET gelezen.
  - AFGELEID: de rij is waarschijnlijk een restje uit Season of Discovery (daar kreeg Shaman Dual Wield via een
    rune). Dan klopt de tekst. Maar bewezen is dat niet.
- **Voorstel:** tekst laten staan. Eén keer nameten: leert iets een Forever-Shaman spell 674 (Dual Wield)?
  Bijvoorbeeld `run gamedata db2 SkillLineAbility SkillLine=118 --game forever` en de trainerlijst 40-60.
  Of Rob kijkt in game: staat "Dual Wield" in het spellboek of de skills van een Shaman op 60?

## Punt 2 (TWIJFEL) - Elemental heeft geen talentvolgorde

- **Waar:** `Modules/ForeverTalentNext.lua` r.107-159 (ORDERS.SHAMAN heeft alleen [2] en [3]).
- **Oude code:** `SHAMAN = { [2] = {...Enhancement...}, [3] = {...Restoration...} }`
- **Waarom:**
  - GEMETEN (code r.676-677): kiest een speler de richting Elemental (band 1), dan geeft `ORDERS[cls][band]`
    nil. MH heeft dan geen volgende talent voor hem.
  - GEMETEN (code-note r.109): "6 of 7 guides level as Enhancement (timesaver.gg alone: Elemental)". Er is dus
    wel een gids die Elemental levelt.
  - GEMETEN (grep op `[n] = { source =` in ForeverTalentNext.lua, 12 dec): 16 treffers, waaronder Shaman [2] en
    [3] (positieve controle). Bij 9 classes x 3 bomen zou dat 27 zijn. AFGELEID: ook andere classes missen bomen.
    Dit is dus een gat, geen fout.
  - GEMETEN (code-note r.111-113): de note zegt dat "the game's own data still says 40 for Stormstrike". Dat raakt
    Elemental niet, maar zie "Niet gecontroleerd".
- **Voorstel:** Rob laten kiezen: een Elemental-volgorde toevoegen (bron zoeken, bijv. timesaver.gg, en dan
  nameten zoals hieronder), of zo laten.

## Opmerking (telt niet mee) - Enhancement: Intellect telt al vanaf level 1

Alleen redenering, niet tegen gidsen gelegd. Daarom geen TWIJFEL. Niet bouwen zonder gidsen.

- **Waar:** `Modules/ForeverMainStats.lua` r.49 en r.127 ([2] = melee, `main = { "STRENGTH", "INTELLECT" }`).
- **Oude code:** `[2] = { role = "melee", main = { "STRENGTH", "INTELLECT" }, ... }`
- **Waarom:**
  - GEMETEN (Locales/enUS.lua FWADV_SHA_5): MH zegt zelf "Intellect helps once you have the talent
    <S:415140>" (Mental Dexterity).
  - GEMETEN (TraitCond 42800, 71346): Mental Dexterity (node 104755) zit in rij 2 en vraagt 5 punten in rij 1.
    Dus vroegst level 15. In MH's eigen volgorde komt het op level 15-17 (AFGELEID uit de volgorde, zie
    "Nagemeten").
  - GEMETEN (ForeverMainStats r.16): de tweede hoofd-stat weegt 0.5. GEMETEN (r.49-50 en r.130-131): de Shaman-
    rijen hebben geen `later = { talent = ... }`. Intellect telt dus vanaf level 1.
  - AFGELEID: onder level 15 geeft Intellect een melee-Shaman alleen mana, geen aanvalskracht.
  - AFGELEID, tegenargument: op lage levels casten veel Shamans nog veel Lightning Bolt. Dan is mana wel nuttig.
    Het effect is hoe dan ook klein: 14 levels.
- **Voorstel:** eerst gidsen tellen. Als die het steunen, kan het met de mechaniek die er al is: GEMETEN, Paladin
  r.32 en Hunter r.38 gebruiken `later = { talent = "...", main = {...} }`. Voor Shaman dan `main = { "STRENGTH" }`
  met `later = { talent = "Mental Dexterity", main = { "STRENGTH", "INTELLECT" } }`. Anders laten.

---

## Nagemeten en goed

**Talentvolgorde Enhancement (22 stappen) en Restoration (18 stappen)**
- GEMETEN (71346): alle 50 nodes van boom 1082 opgehaald, met entry, definitie, spell en MaxRanks. Elke node-ID en
  spell-ID in de code klopt. Elke `to` past binnen MaxRanks. Voorbeelden: Ancestral Knowledge 104756 = 17485,
  max 5; Mental Dexterity 104755 = 415140, max 3; Totemic Focus 104735 max 5 (code neemt 2); Concussion 104772 =
  16035, max 5 (code neemt 4).
- GEMETEN (TraitNode PosX): Tidal Focus, Mindfulness, Totemic Focus, Water Shield zitten in de Resto-boom;
  Concussion in de Elemental-boom. Dat mag: de rij-poorten tellen per boom.
- GEMETEN (TraitEdge, 71346), vereisten: Stormstrike → Improved Stormstrike; Mental Quickness → Rage of the
  Farseer; Healing Way → Riptide; Mental Dexterity → Flurry. In beide volgordes komt de vereiste eerst en vol.
- GEMETEN (TraitCond 42795-42812, 71346): rij-poorten 5/10/15/20/25 punten in de rijen erboven, rij 7 = 30
  punten in de hele boom. RequiredLevel = 0 in alle 18 rijen.
- AFGELEID (doorgerekend, 1 punt per level vanaf 10): elke stap mag op zijn moment. Enhancement: Stormstrike op
  level 25 (= poort 15 + 10), Improved Stormstrike 30-31, Water Shield 42, Maelstrom Weapon 46-50, Rage of the
  Farseer 51. Eind 4/36/11 = 51 punten = level 60. Restoration: Mana Tide 25, Riptide 40, eind 0/10/41 = 51.

**Wapens en harnas (SkillRaceClassInfo, 71346, Shaman = ClassMask-bit 64)**
- GEMETEN: Staves rij 138 (ClassMask 1216, Availability 1), Maces rij 135 (82, Availability 1), Shield rij 246
  (67, Availability 1). Twee-hand Axes rij 701 en twee-hand Maces rij 702 (ClassMask 64, Availability 0):
  leerbaar, niet vanaf start. Eén-hand Axes rij 335 (66), Daggers rij 323 (208), Fist rij 330 (1101): leerbaar.
- GEMETEN: geen Shaman-bit bij Swords (43, 55), Polearms (229), Wands (228).
- Dus klopt: ForeverDirection r.262-266 (eenhand mace/axe/dagger/fist + schild; twee-hand mace/axe/staff) en
  ForeverWeapons `learn = { "staff", "mace2", "axe2" }`.
- GEMETEN: Mail rij 145, ClassMask 68, MinLevel 40. Klopt met FWADV_SHA_8 en ForeverDirection ARMOR r.224.
- GEMETEN (TraitDefinition): spell 16269 "Two-Handed Axes and Maces" bestaat, maar is geen talent in boom 1082.
  Dus "need no talent in Forever" (FWADV_SHA_2) klopt. Positieve controle: dezelfde lijst gaf alle 50 talenten.

**Weapon buffs (FWADV_SHA_3 en _4)**
- GEMETEN (ForeverTrainerData r.994, 1004, 1023, 1061): Rockbiter 1, Flametongue 10, Frostbrand 20, Windfury 30.
  SpellLevels zelf niet nagemeten.
- GEMETEN (Spell.Description_lang, 71346): alle vier "Lasts for 60 minutes". Flametongue: "Slower weapons cause
  more fire damage per swing".
- GEMETEN (SpellEffect, 71346): de vier imbues gebruiken Effect 360; de sharpening stone (16138) Effect 54. Andere
  soort. AFGELEID: dat past bij "a sharpening stone works on top", maar in game niet bewezen.

**Namen van alle `<S:id>` (SpellName, 71346)**
- 227 Staves, 197 Two-Handed Axes, 199 Two-Handed Maces, 17364 Stormstrike, 8232 Windfury Weapon, 8024
  Flametongue Weapon, 8017 Rockbiter Weapon, 8033 Frostbrand Weapon, 415140 Mental Dexterity, 9116 Shield,
  27763 Totem, 2645 Ghost Wolf, 1259918 Plainsrunning, 1259686 Skysight, 1299026 Shatter Curse.

**Ghost Wolf**
- GEMETEN (SpellEffect 2645): aura 31 met waarde 40 = +40%. Klopt met FRACE_SKY_C_SHA en RACE_INFO-commentaar.

---

## Niet gecontroleerd (tijd op)

- Welke rassen Shaman kunnen zijn (CharBaseInfo). Dus ook niet: krijgt de Alliance-Skyborne (ras 95) of een
  Dwarf/Draenei een Shaman-regel die hij mist.
- Plainsrunning (1259918) en Skysight (1259686): de echte snelheids-buff zit in een getriggerde spell
  (Skysight → 1259688; Plainsrunning heeft alleen dummy-auras 226/4). Of die met Ghost Wolf stapelt
  ("the faster one counts" / "adds nothing") heb ik niet gemeten.
- FRACE_ORC_C_CURSE "geen spell die curses weghaalt": geen curse-talent in boom 1082 (GEMETEN), trainerlijst
  1-38 ook niet; levels 40-60 niet gelezen.
- Items 263412, 5175-5178, 13462 en of totem-spells de totem-items nog nodig hebben (SpellTotems).
- "Learn them at a weapon master" (welke weapon master leert twee-hand axes/maces aan een Shaman).
- Stat-volgorde Elemental en Restoration tegen gidsen; de racial-getallen van Orc, Tauren, Troll.
- SpellLevels van Stormstrike (17364). Mijn poort-som zegt: kan op level 25. De code-note (ForeverTalentNext
  r.111-113) zegt dat de speldata 40 zegt. De code vangt dat al op: weigert het spel, dan noemt MH het volgende
  talent. Nameten: `run gamedata db2 SpellLevels SpellID=17364 --game forever`, of Rob test op level 25.
- SkillLineAbility voor skill 118 (Dual Wield) is NIET gemeten (zie punt 1).
