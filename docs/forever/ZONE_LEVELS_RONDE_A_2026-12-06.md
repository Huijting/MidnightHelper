# Zone-levels in WoW Forever - Ronde A (feiten), 6 dec 2026

Alleen onderzoek. Geen code gewijzigd. Bron: `tools/gamedata.py` (wago.tools DB2 CSV, game "forever").
Build Forever: **1.60.1.71309** (alle Forever-metingen). Retail-controle: **12.1.7.71319**. Meetdatum: 6 dec 2026.
GEMETEN = gezien in de genoemde tabel/build. AFGELEID = redenering.

## Kort antwoord

1. **Er is GEEN kant-en-klaar zone-level-bereik (min-max per zone) in de Forever DB2.** GEMETEN, drie plekken:
   - `LFGDungeons` TypeID 4 (38 zone-rijen, ID 57..131): alle 38 hebben ContentTuningID 5146. `ContentTuning` 5146 heeft overal 0
     (MinLevelSquish 0, MaxLevelSquish 0, LfgMin/Max 0). De rij bestaat, dus de 0 is echt (positieve controle OK).
   - `UiMap` (60 rijen): ContentTuningID = 0 bij ALLE 60 (count 0 = 60, count != 0 = 0).
   - `AreaTable` zone-rijen: geen ContentTuningID (alleen 28 instance-achtige rijen hebben er een), pet-levels (WildBattlePetLevelMin/Max) = 0 op alle 1404 rijen.
2. **Wel meetbaar: `AreaTable.ExplorationLevel` per sub-gebied** (707 rijen met waarde != 0). Het zone-bereik is dan min-max van de sub-gebieden.
   Dat afleiden is AFGELEID (ExplorationLevel is een level per sub-gebied, niet per zone).
3. **Mount Hyjal (2482) en Shen'dralas (2652): GEEN level-data** in de DB2 (alle sub-gebieden ExplorationLevel 0). GEMETEN leeg.
4. De regel in `ForeverSkillup.lua:1564` ("no zone level in the DB2") klopt in strikte zin (geen zone-veld), maar is te kort:
   de sub-gebied-levels bestaan wel voor 40 van de 42 zones + Zephras Isle + Riverglades.

## Tabel per zone

Kolommen: naam (enUS) | uiMapID | AreaTable-ID | factie | min-max van sub-gebied-ExplorationLevel | bron | label.

Bron voor ALLE regels hieronder: `AreaTable` build 1.60.1.71309 (rij = AreaTable-ID in kolom 3; sub-gebieden via ParentAreaID),
`UiMap` 1.60.1.71309 + `UiMapAssignment` (UiMapID -> AreaID), `LFGDungeons` 1.60.1.71309 (Faction) en `AreaTable.FactionGroupMask`.
Het bereik zelf = AFGELEID (min-max van sub-gebieden). De losse sub-gebied-waarden = GEMETEN.
Factie: LFG-Faction (1 = Alliance, 0 = Horde, -1 = beide) en AreaTable.FactionGroupMask (2 = Alliance, 4 = Horde, 0 = geen) geven dezelfde uitkomst
voor alle startgebieden. De mapping van de codes is AFGELEID (consistent, niet in een bron uitgelegd).

### Startgebieden en lage zones

| Zone | uiMapID | AreaID | Factie | Min-Max | Opmerking |
|---|---|---|---|---|---|
| Elwynn Forest | 1429 | 12 | Alliance | 5-10 | 15 sub-gebieden |
| Dun Morogh | 1426 | 1 | Alliance | 4-12 | uitschieter 56 = Ironforge Submarine Facility (16741) |
| Teldrassil | 1438 | 141 | Alliance | 5-11 | |
| Durotar | 1411 | 14 | Horde | 5-10 | |
| Mulgore | 1412 | 215 | Horde | 5-10 | |
| Tirisfal Glades | 1420 | 85 | Horde | 5-12 | |
| Westfall | 1436 | 40 | Alliance | 9-18 | |
| Loch Modan | 1432 | 38 | Alliance | 10-18 | |
| Silverpine Forest | 1421 | 130 | Horde | 10-20 | |
| The Barrens | 1413 | 17 | Horde | 10-25 | uitschieter 33 = Razorfen Downs (1316) |
| Darkshore | 1439 | 148 | Alliance | 11-19 | |

### Middenzones (beide facties, mask 0, LFG -1)

| Zone | uiMapID | AreaID | Factie | Min-Max | Opmerking |
|---|---|---|---|---|---|
| Redridge Mountains | 1433 | 44 | beide | 15-25 | |
| Stonetalon Mountains | 1442 | 406 | beide | 15-25 | |
| Duskwood | 1431 | 10 | beide | 10-30 | uitschieter 10 = The Darkened Bank (799); de rest 19-30 |
| Ashenvale | 1440 | 331 | beide | 19-30 | |
| Wetlands | 1437 | 11 | beide | 20-30 | |
| Hillsbrad Foothills | 1424 | 267 | beide | 20-31 | |
| Thousand Needles | 1441 | 400 | beide | 24-35 | uitschieter 6 = Scalding Ridge (17052) |
| Alterac Mountains | 1416 | 36 | beide | 27-39 | |
| Arathi Highlands | 1417 | 45 | beide | 30-40 | |
| Desolace | 1443 | 405 | beide | 30-39 | |
| Stranglethorn Vale | 1434 | 33 | beide | 30-50 | de meeste sub-gebieden 30-44 |
| Dustwallow Marsh | 1445 | 15 | beide | 36-43 | uitschieter 61 = Alcaz Island (2079) |
| Swamp of Sorrows | 1435 | 8 | beide | 36-43 | |
| Badlands | 1418 | 3 | beide | 36-45 | |

### Hogere zones (beide facties)

| Zone | uiMapID | AreaID | Factie | Min-Max | Opmerking |
|---|---|---|---|---|---|
| The Hinterlands | 1425 | 47 | beide | 41-49 | uitschieter 56 = Martsirt (16740) |
| Feralas | 1444 | 357 | beide | 41-49 | uitschieters -1 = Verdantis River (2521), 60 = Dream Bough (1111) en Oneiros (1113) |
| Azshara | 1447 | 16 | beide | 42-55 | |
| Searing Gorge | 1427 | 51 | beide | 43-48 | uitschieter 56 = Sea of Cinders (1444) |
| Tanaris | 1446 | 440 | beide | 40-50 | |
| Blasted Lands | 1419 | 4 | beide | 46-55 | uitschieter 63 = The Dark Portal (72) |
| Western Plaguelands | 1422 | 28 | beide | 46-57 | |
| Felwood | 1448 | 361 | beide | 47-54 | |
| Un'Goro Crater | 1449 | 490 | beide | 48-55 | |
| Burning Steppes | 1428 | 46 | beide | 50-59 | |
| Deadwind Pass | 1430 | 41 | beide | 50-60 | geen LFG-zone-rij (niet in TypeID 4) |
| Eastern Plaguelands | 1423 | 139 | beide | 54-59 | |
| Winterspring | 1452 | 618 | beide | 55-60 | |
| Silithus | 1451 | 1377 | beide | 55-59 | |
| Moonglade | 1450 | 493 | beide | 15 | maar 2 sub-gebieden met een waarde; geen LFG-zone-rij |

### Steden (geen questzone-bereik)

Stormwind City 1453, Ironforge 1455, Darnassus 1457 (Alliance, mask 2); Orgrimmar 1454, Thunder Bluff 1456, Undercity 1458 (Horde, mask 4).
De zone-rij heeft ExplorationLevel 10 (AreaTable 1519, 1537, 1657, 1637, 1638, 1497). GEMETEN. Dat is geen questbereik.

### Door Forever toegevoegde gebieden

| Zone | uiMapID | AreaID | Factie | Min-Max | Bron en opmerking | Label |
|---|---|---|---|---|---|---|
| Zephras Isle | 2521 | 16593 | beide (mask 0) | 3-12 | AreaTable 23 sub-gebieden met level (5 hebben 0). Thendal Standing Stones 17678 = 3; Thendal Cave 16673 = 4; Shen'dar Highlands 16623 en Shen'dar Village 16624 = 5; Windsong Lake 16625 en Falaath Village 16636 = 6; Gustberry Lowlands 16626 = 8; Valanaar Skydocks 16628, Shrine of Akir 16629, Rohashi Spires 16630, Valanaar 16638, Sanctum of Storms 16679, Nightclaw Cavern 16720 = 10; Shadowgale Forest 16631 en Ruins of Ban'aethal 16833 = 12. UiMapAssignment rij 69208 (AreaID 16593, MapID 2991). Parent-UiMap = 947 (Azeroth). | sub-waarden GEMETEN, bereik AFGELEID |
| Riverglades | 2548 | 16591 | beide (mask 0) | 36-44 | Wheeler's Grange 16725, Meadowsbrook 16735, Southern Watch 16744 = 36; Krol'dok Stronghold 17780 = 42; Twilight's Shroud 16685 en Forlorn Pit 17809 = 44. UiMapAssignment rij 69323 (AreaID 16591, MapID 0). Parent-UiMap 1415 (Eastern Kingdoms). | sub-waarden GEMETEN, bereik AFGELEID |
| Mount Hyjal | 2482 | 616 | beide (mask 0) | GEEN DATA | AreaTable 616 en 10 sub-gebieden (o.a. Elderwild 16848, Summit of Eternity 16849, Tainted Foothills 16853, Dae'gun 16866, Shrine of Aviana 16867, Mourning's Rest 16868, Felblood Scar 17050, Malorne's Retreat 17144, Cradle of Tranquility 17145): ExplorationLevel 0, ContentTuningID 0, pet-levels 0. UiMapAssignment rij 69032 (AreaID 616, MapID 1). Parent-UiMap 1414. | leeg GEMETEN; positieve controle: dezelfde tabel heeft in dezelfde run 707 rijen met level != 0 |
| Shen'dralas | 2652 | 16651 | beide (mask 0) | GEEN DATA | AreaTable 16651 en 7 sub-gebieden (o.a. Valley of Bones 2657, Magram Front 16675, Outcast Hideaway 16676, Bristleback Retreat 16677, Evenshade's Overlook 16678, Forlorn Gardens 16742): alles 0. UiMapAssignment rij 69778 (AreaID 16651, MapID 1). Parent-UiMap 1414. | leeg GEMETEN, positieve controle als hierboven |

Extra: UiMap 2665 heet ook "Zephras Isle" (parent 0, geen AreaID in UiMapAssignment, rij 69852 heeft AreaID 0). Dubbel, GEMETEN. Niet verder uitgezocht.
Hyjal staat ook als AreaTable 16004 (ContinentID 2832, instance-variant) en 17852 "Hyjal Crater" (ContinentID 2995). Niet gebruikt.

Factie van de vier nieuwe gebieden: AreaTable FactionGroupMask = 0 en ze staan niet in LFGDungeons. In de data is dus geen factiebeperking op zone-niveau te zien
(AFGELEID: beide). Of losse quests per factie verschillen is in de DB2 niet te zien.

## Welke client-API geeft dit waarschijnlijk (AFGELEID)

- `C_Map.GetMapLevels(uiMapID)` geeft playerMin, playerMax, petMin, petMax. Code in MH die het gebruikt: `Modules/ZoneLevelGate.lua:141-153` (retail, door MH gemeten 13 sep 2026: Eversong 80 90, Coiled Isle 90 90, Silvermoon City 0 0, "0 = geen band").
- Op retail wordt dat waarschijnlijk gevoed door `UiMap.ContentTuningID` -> `ContentTuning.MinLevelSquish/MaxLevelSquish`. Controle retail build 12.1.7.71319: UiMap 2395 (Eversong Woods) -> CT 3085 -> 80-83; UiMap 94 -> CT 77 -> 1-30.
  Let op: die 80-83 komt niet overeen met het 80 90 dat de client gaf op 13 sep. De max klopt dus niet. Onverklaard. De min klopt wel.
- Op Forever is die keten leeg (UiMap.ContentTuningID = 0 voor alle 60 rijen). Dus geeft `GetMapLevels` op Forever waarschijnlijk 0/nil (AFGELEID, NIET op een client gemeten).
- Pet-levels (petMin/petMax): `AreaTable.WildBattlePetLevelMin/Max` = 0 op alle rijen, dus ook leeg.
- Andere mogelijke bron voor de client: de Forever-client kan sub-gebied-levels uit `AreaTable.ExplorationLevel` gebruiken (tooltips, ontdekkings-XP). Dat is AFGELEID uit de kolomnaam, niet bevestigd.

## Wat NIET gemeten kon worden

- Geen meting van `C_Map.GetMapLevels` op een Forever-client. Zoekopdracht naar `mapLevels|questStepsProbe` in `E:\World of Warcraft\_forever_\WTF\Account` gaf 0 treffers (zwak bewijs: de probe in `ForeverQuestieDB.lua` is daar nooit uitgevoerd, of de data staat elders). Wel gevonden: `_forever_\WTF\Account\JOEYWHATEVER\SavedVariables\MidnightHelper.lua`, daar staat niets over.
- Zone-bereik voor Mount Hyjal en Shen'dralas: niet in de DB2.
- Of `ExplorationLevel` precies hetzelfde is als wat Blizzard als "zone-level" toont. Het is het level per sub-gebied (AFGELEID als zone-bereik). Een zone kan uitschieters hebben (zie opmerkingen) en het bereik van de quests in een zone kan anders zijn.
- Zones met maar weinig sub-gebied-waarden (Moonglade: 2) geven geen betrouwbaar bereik.
- Quest-level per factie: niet te zien in de DB2.
- Waarom retail CT 3085 max 83 geeft terwijl de client 90 meldt: niet uitgezocht.
- Niet onderzocht: Retail-DB2 (Midnight) tegen Forever vergelijken voor andere zones; niet nodig voor deze vraag.
