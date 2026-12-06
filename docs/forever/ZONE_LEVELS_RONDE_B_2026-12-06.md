# Zone-levels in WoW Forever: Ronde B (onafhankelijke controle)

Datum: 6 dec 2026. Ronde B, Opus. Alleen onderzoek, geen code gewijzigd.

**Bronnen.** Alles via `tools/gamedata.py` (de voordeur):
- wago.tools DB2, Forever build **1.60.1.71309** (wowf). Dit is de hoofdbron.
- Ter vergelijking: Classic Era build **1.15.9.71313**.
- Wowhead Forever tooltip-JSON (nether.wowhead.com), opgehaald op 6 dec 2026.

Ik heb geen addon-sites gebruikt, geen xproute.com en niets van New Player Companion.

**Wat ik in `docs/` las.** Alleen het rapport van Ronde A, en pas na mijn eigen meting. Dat is een uitzondering die de opdracht zelf vroeg. Verder las ik niets onder `docs/`.

**Let op de ID's.** 2548, 2521, 2482 en 2652 zijn UiMap-ID's, geen AreaTable-ID's. Ter controle: AreaTable 2521 is "Verdantis River" in Feralas, met level -1.

## Kort antwoord

- Blizzard's Forever-data heeft geen tabel met een levelbereik per zone. Daarin heeft A gelijk.
- Wat wel bruikbaar is: `AreaTable.ExplorationLevel` per sub-gebied. Dat past goed bij de levels van de mobs.
- Uitzondering: de beginzones beginnen op level 1, niet op 5.
- Mount Hyjal en Shen'dralas hebben geen levels.
- De factie per zone staat in `AreaTable.FactionGroupMask`.

---

## Bewering 1: er is geen zonebereik in de Forever-DB2. BEVESTIGD.

Alles hieronder is GEMETEN in Forever 1.60.1.71309, tenzij anders vermeld.

- **LFGDungeons TypeID=4** heeft 38 rijen (ID 57 t/m 131). Alle 38 wijzen naar ContentTuningID **5146**.
  - De battlegrounds (TypeID 5, rij 51/53/55) gebruiken ook 5146.
  - Forever-LFGDungeons heeft geen kolom MinLevel of MaxLevel. Alleen ContentTuningID (gecontroleerd met `--header`).
- **ContentTuning 5146**: Flags 260. Alle level-velden zijn 0: MinLevelSquish, MaxLevelSquish, LfgMin/MaxLevel en de offsets. Dit is dus leeg.
- **UiMap**:
  - ContentTuningID!=0 geeft 0 rijen.
  - Positieve controle: ContentTuningID=0 geeft 60 rijen, dus de hele tabel.
- **AreaTable** ContentTuningID!=0 geeft 28 rijen. Het zijn allemaal instances, geen zones.
- **MapDifficulty** ContentTuningID!=0 geeft 28 rijen. Ook allemaal instances.
- **De zone-rijen zelf** hebben ExplorationLevel 0. Voorbeelden: 12 Elwynn, 14 Durotar, 17 Barrens, 44 Redridge, 33 STV.
  - Alleen de hoofdsteden hebben 10: 1519, 1537, 1657, 1497, 1637, 1638.
- **QuestV2** heeft alleen ID, UniqueBitFlag en UiQuestDetailsThemeID. Er staan geen quest-levels in.
- **QuestV2CliTask** en **ConditionalContentTuning** geven HTTP 400 voor deze build. Ze bestaan niet in Forever en zijn dus niet te controleren.

**Iets wat A miste: ContentTuning 6147 t/m 6156** (GEMETEN). Dit zijn levelbanden:

| CT | Levels |
|---|---|
| 6155 | 13-18 |
| 6156 | 17-24 |
| 6147 | 22-30 |
| 6148 | 24-32 |
| 6149 | 29-38 |
| 6150 | 34-45 |
| 6151 | 37-46 |
| 6152 | 41-51 |
| 6153 | 44-54 |
| 6154 | 46-55 |

Geen enkele client-tabel wijst naar deze banden. Ik zocht in LFGDungeons, MapDifficulty, UiMap, AreaTable en PlayerCondition.
- PlayerCondition met ContentTuningID=6147..6156 gaf 0 rijen.
- Positieve controle: ContentTuningID!=0 gaf 20 rijen.

Ze lijken op zonebanden. Maar welke zone bij welke band hoort, staat nergens. AFGELEID: waarschijnlijk gebruikt de server ze. Voor de addon zijn ze niet bruikbaar.

**Ter vergelijking, Classic Era 1.15.9.71313** (GEMETEN, maar een ander spel):
- Daar hebben dezelfde LFGDungeons-rijen 57 t/m 131 wél MinLevel en MaxLevel.
  - Voorbeelden: Elwynn 1-14, Barrens 8-30, Redridge 13-30, STV 28-50.
  - De data heeft ook fouten. Felwood staat er als 46-6.
- In Forever zijn die levels vervangen door de lege CT 5146. Gebruik de Classic Era-cijfers niet als Forever-waarheid.

## Bewering 2: ExplorationLevel per sub-gebied geeft een bruikbaar bereik. BEVESTIGD, met kanttekeningen.

**De rijen** (GEMETEN):
- 707 rijen hebben ExplorationLevel != 0. Daarvan zijn er 706 positief. Eén rij is -1: 2521 Verdantis River, Feralas.
- Elke rij met een level heeft als ParentAreaID een van drie dingen:
  - een hoofdzone;
  - 0;
  - een instance-kopie.
- Er zijn geen sub-sub-gebieden met een level. Eén stap omhoog naar de ouder is dus genoeg.

**Waar je op moet letten** (GEMETEN):
- Sla rijen op instance-continenten over. Dat zijn ContinentID 2806, 2832, 2853, 2940, 2817, 451 en 33.
- Drie gebieden hebben zelf een level, maar ParentAreaID 0. Ze horen dus bij geen enkele zone:
  - 269 Dun Algaz (18)
  - 293 Thoradin's Wall (30)
  - 377 Southfury River (9)

  A noemt deze drie niet.

**De koppeling UiMap naar AreaTable** via UiMapAssignment (GEMETEN):

| UiMap | Rij | AreaID | Gebied |
|---|---|---|---|
| 1411 | 46721 | 14 | Durotar |
| 1413 | 46723 | 17 | The Barrens |
| 1429 | 46739 | 12 | Elwynn Forest |
| 1433 | 46743 | 44 | Redridge |
| 1434 | 46744 | 33 | STV |
| 2548 | 69323 | 16591 | Riverglades |
| 2521 | 69208 | 16593 | Zephras Isle, map 2991 |
| 2665 | 69852 | 0 | Zephras Isle, kopie: zelfde map en regio, maar zonder AreaID |
| 2482 | 69032 | 616 | Mount Hyjal |
| 2652 | 69778 | 16651 | Shen'dralas |

Al deze koppelingen kloppen met wat A schrijft.

**Steekproeven** (GEMETEN):

| Zone | Level-bereik | Opmerking |
|---|---|---|
| Elwynn (12) | 5-10 | Northshire Valley (9) is 0 |
| Durotar (14) | 5-10 | Valley of Trials (363) is 0 |
| The Barrens (17) | 10-25 | 25 rijen met een level, zie hieronder |
| STV (33) | 30-50 | 50 = Jaguero Isle (297) |
| Redridge (44) | 15-25 | |
| Riverglades (16591) | 36-44 | 19 sub-gebieden |
| Zephras Isle (16593) | 3-12 | 23 sub-gebieden |

Details van The Barrens:
- Het laagst zijn Camp Taurajo 378 en Far Watch Post 379, allebei 10.
- Het hoogst is Bael Modan 359, met 25.
- Twee instance-ingangen staan tussen de gewone sub-gebieden:
  - Razorfen Kraul 1717 = 24. Dat valt binnen het bereik.
  - Razorfen Downs 1316 = 33. A haalt die er terecht uit.

## Bewering 3: Mount Hyjal (2482) en Shen'dralas (2652) hebben geen level-data. BEVESTIGD.

GEMETEN:
- In dezelfde dump van 707 rijen heeft geen enkele rij ParentAreaID 616 of 16651.
- De zone-rijen 616 en 16651 zelf hebben ook 0.
- Positieve controle in dezelfde runs:
  - De Moonglade-rijen 656 Lake Elune'ara en 2361 Nighthaven komen wel boven, allebei 15.
  - Alle andere zones komen ook boven.

## Bewering 4: is ExplorationLevel een goede maat voor het quest-bereik? DEELS BEVESTIGD.

Een onafhankelijke controle via quest-levels kan niet. De DB2 heeft geen quest-levels (zie bewering 1). De Wowhead quest-tooltips voor quest 7, 33 en 783 noemen ook geen level.

Wel kon ik de levels van mobs vergelijken. Die komen uit de Wowhead Forever npc-tooltips van 6 dec 2026 (GEMETEN).

| Zone | ExplorationLevel (Forever) | Classic Era LFG (ander spel) | Mob-levels (Wowhead Forever, npc-id) |
|---|---|---|---|
| Elwynn | 5-10, vallei 0 | 1-14 | 6 Kobold Vermin 1-2; 38 Defias Thug 3-4; 476 Kobold Geomancer 7-8 |
| Durotar | 5-10, vallei 0 | 1-14 | 3098 Mottled Boar 1-2 |
| The Barrens | 10-25 | 8-30 | 3244 Greater Plainstrider 11-12; 3255 Sunscale Screecher 13-15; 3426 Zhevra Charger 17-18 |
| Redridge | 15-25 | 13-30 | 423 Redridge Mongrel 15-16; 426 Redridge Brute 17-18; 446 Redridge Basher 19-20 |
| STV | 30-50 (meestal 30-44) | 28-50 | 681 Young Stranglethorn Tiger 30-31; 682 Stranglethorn Tiger 32-33; 1108 Mistvale Gorilla 32-33 |

Wat ik hieruit afleid (AFGELEID):
- In gewone zones liggen de mob-levels binnen het ExplorationLevel-bereik. Daar is het een goede maat.
- In de beginzones mist ExplorationLevel de levels 1 tot ongeveer 4. De beginvallei heeft namelijk level 0.
- Het is een maat voor waar je komt, niet voor de quests zelf. Quest-levels heb ik niet kunnen meten.

## Bewering 5: factie per zone. BEVESTIGD.

**Kolom 1: `AreaTable.FactionGroupMask`** (GEMETEN, 1.60.1.71309, op de zone-rij):

| Factie | Mask | Zones |
|---|---|---|
| Alliance | 2 | Elwynn 12, Dun Morogh 1, Westfall 40, Loch Modan 38, Teldrassil 141, Darkshore 148 |
| Horde | 4 | Durotar 14, The Barrens 17, Tirisfal 85, Silverpine 130, Mulgore 215 |
| Beide / geen | 0 | Redridge 44, alle middenzones en hogere zones, Riverglades 16591, Shen'dralas 16651, Mount Hyjal 616 |

**Kolom 2: `LFGDungeons.Faction`** (GEMETEN). Die geeft dezelfde uitkomst:
- Elwynn 57 = 1, dus Alliance.
- Durotar 99 = 0, dus Horde.
- Redridge 75 = -1, dus beide.

De betekenis van de codes is AFGELEID uit de waarden:
- FactionGroupMask: 2 = Alliance, 4 = Horde.
- LFGDungeons.Faction: 1 = Alliance, 0 = Horde, -1 = beide.

De drie controles kloppen: Durotar is Horde, Elwynn is Alliance en Redridge is beide.

De factiekolom in A's tabel komt voor alle hoofdzones overeen met mijn mask-dump.

De nieuwe zones hebben mask 0 en staan niet in LFGDungeons. Dat ze voor beide facties zijn, is AFGELEID.

**Let op:** de valleien hebben zelf mask 0. Voorbeeld: Northshire 9 heeft mask 0, maar Elwynn 12 heeft mask 2. Lees de factie dus van de **zone-rij**, niet van het sub-gebied.

---

## Correcties op de zonetabel van A

A's waarden per sub-gebied en A's bereiken komen overeen met mijn dump, voor alle zones die ik controleerde. Wel deze punten:

1. **De beginzones beginnen op level 1, niet op 4 of 5.**
   - GEMETEN: de zes beginvalleien hebben allemaal ExplorationLevel 0:
     - Northshire Valley 9 (in 12)
     - Coldridge Valley 132 (in 1)
     - Deathknell 154 (in 85)
     - Shadowglen 188 (in 141)
     - Red Cloud Mesa 220 (in 215)
     - Valley of Trials 363 (in 14)
   - GEMETEN: in Elwynn en Durotar lopen mobs van level 1-2 rond.
   - AFGELEID: zet Elwynn, Durotar, Dun Morogh, Teldrassil, Mulgore en Tirisfal op 1-x in plaats van 4/5-x.
2. **A gaat niet overal hetzelfde om met uitschieters.**
   - Bij Duskwood staat 10-30. Daarin zit de uitschieter Darkened Bank 799 (10) nog. Zonder die uitschieter is het 19-30.
   - Bij STV staat 30-50, door Jaguero Isle 297 (50). De meeste sub-gebieden zitten op 30-44.
   - Bij Thousand Needles, Feralas, Dun Morogh, Hinterlands, Searing Gorge, Blasted Lands en Dustwallow haalt A de uitschieters er wél uit.
   - Kies één regel. Mijn voorstel (AFGELEID): laat instance-ingangen en losse eilandjes weg.
   - Of Jaguero Isle echt een uitschieter is, heb ik niet gemeten.
3. **The Barrens 10-25 klopt.** Het maximum 25 komt van Bael Modan 359, een gewoon sub-gebied. Hier is geen correctie nodig.
4. **Drie gebieden met een eigen level, zonder zone,** ontbreken in A's tabel: Dun Algaz 269 (18), Thoradin's Wall 293 (30) en Southfury River 377 (9). Voor de tip hebben ze weinig invloed.
5. **ContentTuning 6147 t/m 6156** ontbreken bij A. Ze zijn niet bruikbaar, maar wel het noemen waard (zie bewering 1).
6. **Overige zone-rijen** op continent 0 en 1: Gilneas 17065, Ruins of Gilneas 16756, Whelgar's Excavation Site 16876 en "Elwynn Forest (Blue Whelpling Inn Prototype)" 16144. Geen van deze heeft sub-gebieden met een level (GEMETEN). A mist hier dus niets.

## Wat ik niet kon meten

- Wat `C_Map.GetMapLevels` in de Forever-client teruggeeft. Dat kan alleen in het spel. A schrijft "0", maar dat is AFGELEID en niet getest.
- De levels van de mobs in Riverglades en Zephras Isle. Ik ken hun npc-id's niet.
- Echte quest-levels per zone en per factie. Die staan niet in de DB2, en de Wowhead quest-tooltips noemen geen level.
- Wie ContentTuning 6147 t/m 6156 gebruikt.
- Een bereik voor Mount Hyjal en Shen'dralas. Er is geen data. Alleen meten in het spel of een gids kan dat geven.
- A's overige oude UiMap-ID's. Ik controleerde er zeven: 1411, 1413, 1429, 1433, 1434, 2482 en 2548. Daarnaast 2521, 2652 en 2665.
- A's punten over retail (UiMap 2395, CT 3085) en A's verwijzingen naar MH-code. Die heb ik niet gecontroleerd, want ze vallen buiten deze opdracht.
