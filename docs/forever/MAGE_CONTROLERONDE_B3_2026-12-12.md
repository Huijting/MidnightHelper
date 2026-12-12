# Mage-controleronde Forever, ronde B, stuk 3 (12 dec 2026)

Onderwerp: wapen-advies, richting, stats en het volgende talent voor de Mage.
Onafhankelijk gedaan: geen andere MAGE_CONTROLERONDE-rapporten gelezen. Niets in de code veranderd.

## Bronnen

- Forever DB2 (wago.tools), build **1.60.1.71346**, via de voordeur `tools/gamedata.py` (`--game forever`).
  Tabellen: TraitNode, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitDefinition, TraitDefinitionEffectPoints,
  CurvePoint, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitEdge, SpellName, Spell
  (Description), SpellPower, SpellEffect, SkillLineAbility, ItemSparse, ItemXItemEffect, ItemEffect.
- Blizzard (Kaivax), beta-notes WoW Forever:
  - 23 sep 2026: auto-shoot bug met wands, 0.5 seconde cast time.
  - 24 sep 2026 (mirror foreverdb.net): "Wands: Wands no longer gain any additional damage from the user's spell damage."
  - 16 okt 2026 (EU-forum thread 631316 post #6; US-forum thread 2360696; ook wowfdb): "Wands now require you to
    stand still for 0.5 seconds before shooting, matching early versions of World of Warcraft."
  - Let op: dit zijn beta-notes. Dat ze na de launch nog gelden, is AFGELEID (geen latere tegenpost gevonden; een lege
    zoektocht bewijst niets).

**Telling: FOUT 0, TWIJFEL 2**

## FOUT

Geen.

## TWIJFEL

### 1. Mage-scrolls: er is ook een scroll voor een zwaard

- **Waar:** `Locales/enUS.lua:5587` (FWADV_MAG_7), getoond via `Modules/ForeverWeapons.lua:363` (MAGE-regels).
- **Oude tekst:** "Most need a staff, a few a dagger. So for a Mage a staff has one extra plus."
- **Waarom:**
  - GEMETEN (ItemSparse, AllowableClass 128 = Mage): er zijn 16 Mage-imbuescrolls. Levels: 5 (274947, 275067),
    16 (277485-277489), 25 (277494-277498), 46 (277500-277503).
  - GEMETEN (ItemXItemEffect -> ItemEffect -> Spell-tekst), wapen per scroll-spell:
    - staf: 12 scrolls (o.a. 1295720 Lesser Flame, 1302217, 1302219, 1302283, 1302304-1302307, 1302310-1302312);
    - dolk: 3 scrolls (1296225 Chillknife, 1302284 Iceknife, 1302308 Manablade);
    - **zwaard: 1 scroll**, 277489 Scroll of Imbue Spark (level 16) -> spell 1302227.
  - GEMETEN: alle 16 duren "1 hour".
  - AFGELEID: "most a staff" en "staff has one extra plus" kloppen. Alleen "a few a dagger" laat het zwaard weg. Een
    Mage met een zwaard denkt nu dat hij geen scroll kan gebruiken. Dat is klein, maar niet volledig.
- **Voorstel:** "Most need a staff, a few a dagger or a sword." (nl/de/fr/es/pt/it mee laten gaan). Of de zin zo laten
  als Rob het zwaard te zeldzaam vindt (1 van 16).

### 2. Stat-volgorde: een Mage zonder richting krijgt Int vóór Spirit, met richting zijn ze gelijk

- **Waar:** `Modules/ForeverMainStats.lua:49` tegenover `Modules/ForeverMainStats.lua:128-136` (BY_TREE.MAGE).
- **Oude code:** r.49 `MAGE = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1 },`
  (geen `equal`). BY_TREE.MAGE [1], [2] en [3] hebben alle drie `equal = true`, met de comment "Icy Veins Frost
  Spi > Int, Mobalytics Int > Spi -> equal, every tree".
- **Waarom:**
  - GEMETEN (code, r.16): zonder `equal` weegt de eerste stat 1 en de tweede 0.5. Dus zonder richting: Int telt
    dubbel zo zwaar als Spirit.
  - GEMETEN (code, r.181-191): zonder gekozen richting valt de Mage terug op de class-rij van r.49.
  - GEMETEN (code, r.52): de Warlock-class-rij heeft wél `equal = true`, met dezelfde soort reden.
  - GEMETEN (code, `ForeverTalentNext.lua:39`): DEFAULT MAGE = 3 (Frost); Frost is in BY_TREE juist `equal`.
  - AFGELEID: de comment zegt zelf dat de gidsen het oneens zijn, "every tree". Dan past `equal` ook op de
    class-rij. Nu geeft MH een andere stat-volgorde vóór en ná het kiezen van een richting, voor hetzelfde personage.
  - Niet gemeten: of dit een bewuste keuze van Rob was. Ik vond geen comment die het uitlegt.
- **Voorstel:** `equal = true` toevoegen aan r.49, net als bij de Warlock. Of, als het bewust is, een comment op r.49
  die zegt waarom een Mage zonder richting Int vóór Spirit krijgt.

## Nagekeken en OK

Alles GEMETEN in Forever DB2 1.60.1.71346, tenzij anders gezegd.

- **FWADV_MAG_5 (`enUS.lua:5586`):**
  - <S:6057> = Wand Specialization. Spell-tekst: "Increases your damage with Wands by $s1%."
  - TraitDefinition 135345 -> Curve 83116: rang 1 = 13, rang 2 = 25. "2 points adds 25 percent" klopt.
  - De node zit in tabgroep 11582 = Arcane. <T:1> klopt.
  - "Your spell damage does not make it stronger": Blizzard 24 sep 2026 (beta-notes).
- **FWADV_CAST_4 (`enUS.lua:5584`):**
  - <S:5019> = Shoot, "Attack with an equipped wand."
  - "Costs no mana": SpellPower heeft geen rij voor 5019. Positieve controle: Fireball 133 heeft wel een rij (ManaCost 30).
  - "Half a second after you move": Blizzard 16 okt 2026 ("stand still for 0.5 seconds before shooting").
- **FWADV_CAST_6 (`enUS.lua:5585`):**
  - 247789 Novice's Practice Wand: RequiredLevel 1, InventoryType 26 (ranged/wand). 11287 Lesser Magic Wand: RequiredLevel 5.
  - Wie maakt ze: SpellEffect create-item 1245321 -> 247789 en 14293 -> 11287. Beide in SkillLineAbility,
    SkillLine 333, MinSkillLineRank 1 (rij 54214 en 7999). Dat 333 = Enchanting is: AFGELEID (vaste id, niet
    apart nagemeten).
- **FWADV_MAG_7 (`enUS.lua:5587`), behalve punt 1:**
  - 274947 Scroll of Imbue Lesser Flame: RequiredLevel 5, AllowableClass 128. Spell 1295720: "Imbue a staff with
    magic for 1 hour, ...". "Level 5" en "1 hour" kloppen.
- **ForeverWeapons.lua r.352-364:** MAGE gebruikt CAST_1, _2, _3, _NEWTYPE, _4, MAG_5, CAST_6 (maxLvl 20), MAG_7.
  Alle tags in deze regels wijzen naar bestaande Forever-spells/items (zie boven). r.434 WAND_CLASSES bevat de Mage.
- **ForeverDirection.lua:** r.226 Mage = cloth. r.275-276 GUIDE.MAGE: drie keer `FDIRB_W_CASTER`, game = true.
- **ForeverTalentNext.lua, Frost-volgorde (r.421-452, ORDERS.MAGE[3], 24 stappen, 18/0/33):**
  - TREE MAGE = 1112 (r.30), DEFAULT MAGE = 3 (r.39).
  - Alle 20 node/spell-paren bestaan en horen bij elkaar (TraitNode -> TraitNodeEntry -> TraitDefinition -> spell).
    De MaxRanks kloppen met de punten in de volgorde. Totaal 51 = 18 + 0 + 33.
  - Punten-drempels (TraitCond, currency 3820), elk gehaald op of boven de drempel (de som per stap is AFGELEID uit
    de gemeten tabellen):

    | TraitCond | Telgroep | Nodig | Talenten achter de drempel | In de volgorde |
    |---|---|---|---|---|
    | 43476 | 12744 | 5 | Ice Shards, Frostbite | Frostbite bij 7 |
    | 43475 | 12743 | 10 | Frost Channeling, Ice Lance | Ice Lance bij 10 |
    | 43474 | 12742 | 15 | Arctic Reach, Ice Block, Shatter | Shatter bij 15 |
    | 43473 | 12741 | 20 | Cold Snap, Imp. Cone of Cold, Fingers of Frost | Fingers of Frost bij 20 |
    | 43471 | 11601 (hele Frost-tab) | 30 | Ice Barrier | bij 30 |
    | 43464 | 12734 | 5 | Arcane Subtlety, Arcane Concentration, Missile Barrage | Missile Barrage bij 5 |
    | 43462 | 12733 | 10 | Arcane Blast | bij 10 |
    | 43461 | 12732 | 15 | Arcane Meditation | bij 15 |

  - Voorwaarden (TraitEdge), alle drie gehaald:
    - Ice Lance 105767 -> Fingers of Frost 105764: stap 4 komt vóór stap 9.
    - Cold Snap 105766 -> Ice Barrier 105762: stap 11 komt vóór stap 15.
    - Arcane Concentration 105810 -> Arcane Meditation 105803: Arcane Concentration is vol bij stap 22, vóór stap 23.
  - Geen level-eis: RequiredLevel is 0 in de TraitCond-rijen (comment r.47, klopt met wat ik zag).
- **Arcane en Fire zonder volgorde:** r.689-690 toont dan eerlijk "no talent order for this class and tree yet".
  Een ontwerpkeuze, geen fout.

## Niet nagekeken

- **"Mana only comes back after 5 seconds without spending it"** (`enUS.lua:5584`): niet in DB2 te meten. Ik heb geen
  Blizzard-bron voor Forever gevonden. MH zegt hetzelfde in `ForeverHowToPlay.lua:31` ("about 5 seconds").
  AFGELEID: de klassieke vijf-secondenregel; in FWADV_CAST_4 staat het zonder "about".
- **"From about level 10 many caster weapons have it"** (`enUS.lua:5582`, FWADV_CAST_2): niet geteld.
- **"Some quests give one too"** en "often cheap at the Auction House" (`enUS.lua:5585`): niet nagekeken.
- **SkillLine 333 = Enchanting:** niet apart nagemeten (zie boven).
- **Data-gekte, geen MH-fout:** scroll 277503 (Spellbreak) wijst in de DB2 naar dezelfde spell 1295720 als Lesser
  Flame. Niet verder uitgezocht.
- **Of de beta-notes (23 sep, 24 sep, 16 okt) na de launch nog gelden:** geen latere post gezocht die het terugdraait.
- **ForeverTrainerData.lua** (Mage-deel vanaf r.348): niet gelezen; niet nodig voor deze claims.
- FWADV_CAST_1, _3 en _NEWTYPE: alleen gelezen, geen getallen of id's om te meten.
