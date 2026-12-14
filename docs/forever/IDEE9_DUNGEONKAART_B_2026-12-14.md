# Idee 9: dungeonkaart met bazen en pad. Ronde B (controle van ronde A)

Datum: 14 dec 2026. Gemaakt door: ronde B (mh-research, Opus), alleen lezen en meten.
Spel: WoW Forever, client 1.60.1. Ik heb gemeten op de nieuwste Forever-build volgens wago: **1.60.1.71346**
(builds.json, gemaakt 2026-12-09). Ter controle ook 1.60.1.70938, retail 12.1.7.71319 en Classic Era 1.15.9.71313.

Elke bewering heeft een label:
- **GEMETEN** = ik heb het zelf gezien, met de bron erbij.
- **AFGELEID** = ik heb het beredeneerd. Dat is geen bewijs.
- **NIET GEMETEN** = ik kon het niet meten. Rob moet het in het spel doen.

Over FDJ (ForeverDungeonJournal): die addon heeft geen licentie. Alleen het IDEE mag. Ik heb geen code of data van FDJ
gebruikt of gelezen.

---

## 1. Het korte antwoord

1. Blizzard geeft in Forever **geen dungeonkaart en geen baasposities**. Dat klopt (GEMETEN, zie deel 2).
2. Er is ook **geen oude tabel met coördinaten** (WorldMapArea, DungeonMap, DungeonMapChunk). Die bestaan niet in
   Forever, en ook niet in retail (GEMETEN).
3. De **plaatjes** van de dungeonkaart staan wel in de client-lijst (GEMETEN). Of ze echt laden, moet Rob testen.
4. MH heeft **al een genummerde bazenlijst** (GEMETEN). Twee dungeons wijken af van Blizzards eigen volgorde (deel 5).
5. **Nieuw:** voor The Deadmines staan **kamernamen** in de spel-data (GEMETEN). MH heeft al een stille kamermeter. Die
   heeft nog niets gevangen (GEMETEN). Kamers zijn een eerlijk alternatief voor stippen op een kaart.
6. Advies: **wel** een kleine versie (lijst + "volgende baas" + kamer). **Niet** de kaart met stippen en een pad, tot Rob
   meet dat dat kan. Zie deel 9.

---

## 2. Punt 1 van ronde A: welke tabellen bestaan er? (BEVESTIGD)

Bron: wago.tools DB2-CSV, `https://wago.tools/db2/<Tabel>/csv?build=<build>`, opgehaald op 14 dec 2026.
Een tabel die niet in de build zit, gaf **HTTP 400**. Positieve controle in dezelfde run: UiMap (60 rijen), Map (80
rijen) en SpellName (32545 rijen) kwamen wel. Dus "400" betekent hier echt "bestaat niet".

| Tabel | Forever 71346 | Retail 12.1.7.71319 | Label |
|---|---|---|---|
| JournalEncounter | bestaat niet (400) | 1161 rijen | GEMETEN |
| JournalInstance | bestaat niet (400) | niet opgevraagd | GEMETEN |
| JournalTier | bestaat niet (400) | niet opgevraagd | GEMETEN |
| JournalEncounterSection | bestaat niet (400) | niet opgevraagd | GEMETEN |
| JournalEncounterCreature | bestaat niet (400) | niet opgevraagd | GEMETEN |
| WorldMapArea (oude coördinaten) | bestaat niet (400) | bestaat ook niet (400) | GEMETEN |
| DungeonMap (oude coördinaten) | bestaat niet (400) | bestaat ook niet (400) | GEMETEN |
| DungeonMapChunk | bestaat niet (400) | niet opgevraagd | GEMETEN |
| UiMapLink | bestaat niet (400) | 62 rijen | GEMETEN |
| UiMapGroupMember (verdiepingen) | bestaat niet (400) | 842 rijen | GEMETEN |
| UiMap | 60 rijen | | GEMETEN |
| UiMapAssignment | 61 rijen | | GEMETEN |
| UiMapArt | 144 rijen | 1831 rijen | GEMETEN |
| UiMapArtTile | 1672 rijen | | GEMETEN |
| UiMapXMapArt | 60 rijen | 1979 rijen | GEMETEN |
| WorldMapOverlay | 1081 rijen | | GEMETEN |
| WMOMinimapTexture | 97172 rijen | | GEMETEN |
| WMOAreaTable | 52737 rijen | | GEMETEN |

**Conclusie:** er is in Forever geen enkele tabel met baasposities of dungeon-coördinaten. De oude tabellen
(WorldMapArea, DungeonMap) bestaan in geen enkele moderne build meer. (GEMETEN voor Forever 71346 en retail 71319.)

### UiMap: geen dungeonkaart

- Forever 71346 en 70938: elk **60 UiMaps**. Per type: 1 wereld, 4 continent, 51 zone, 4 type 6 (orphan; welke
  dat zijn heb ik niet bekeken). **Type 4 (dungeon): 0 rijen.** (GEMETEN)
- Ter vergelijking, retail 12.1.7: UiMap **213 Ragefire Chasm** (type 4, parent 85), **291 en 292 The Deadmines**
  (type 4, parent 52). (GEMETEN)
- Classic Era 1.15.9.71313: 54 UiMaps (type 1, 2 en 3), ook geen type 4. (GEMETEN)

### UiMapAssignment: geen rij voor de dungeons

- Forever 71346: 61 rijen. Per MapID: 0 (29x), 1 (26x), 30, 489, 529, 2991 (2x), 2997. **Voor MapID 389 (RFC) en 36
  (DM): 0 rijen.** Positieve controle: MapID 0 en 1 hebben wel rijen. (GEMETEN)
- Retail heeft 36 rijen voor 389 en 36, met grenzen per WMO-groep. Voorbeeld: UiMap 213, Region -452.95/-285.99 tot
  39.62/452.87. (GEMETEN, retail 71319)
- Waarom dit telt: met UiMapAssignment rekent het spel uit waar jij op de kaart staat. Forever mist die rijen voor
  dungeons. (AFGELEID: zo werkt `C_Map.GetPlayerMapPosition` op retail.)
- De retail-getallen mag MH **niet** zomaar voor Forever gebruiken. Dat is data van een ander spel. (AFGELEID)

### Map, AreaTable, MapDifficulty (Forever 71346, GEMETEN)

- Map 36: map `DeadminesInstance`, InstanceType 1, AreaTableID 0, WdtFileDataID 780605.
- Map 389: map `OrgrimmarInstance`, naam "Ragefire Chasm", InstanceType 1, AreaTableID 2437, WdtFileDataID 789981.
- Map heeft **geen kolom met baasposities**. Alleen de plek van je lijk buiten (Corpse).
- AreaTable met ContinentID 36: 206 Westfall, 207 The Great Sea, 208 Unused Ironcladcove, 210 "\*\*\*On Map
  Dungeon\*\*\*", 1581 The Deadmines, 1582 Ironclad Cove (onder 1581). ContinentID 389: alleen 2437 Ragefire Chasm.
- MapDifficulty: ID 10 (map 36, DifficultyID 1, "You must be at least level 10 to enter."), ID 33 (map 389,
  DifficultyID 1), ID 5239 (map 36, DifficultyID 201), ID 5250 (map 389, DifficultyID 201), ID 5434 (map 36,
  DifficultyID 213).

### DungeonEncounter: alleen naam en volgorde

- Kolommen: Name_lang, ID, MapID, DifficultyID, OrderIndex, CompleteWorldStateID, Bit, Flags, SpellIconFileID, Faction,
  ItemSequenceLevel. **Geen coördinaten.** (GEMETEN, Forever 71346)

### Andere tabellen

- LFGDungeons en AreaPOI met MapID/ContinentID 389 of 36: 0 rijen. **Zwak bewijs:** ik had in die run geen positieve
  controle voor deze twee tabellen. (GEMETEN dat het filter niets gaf; NIET GEMETEN dat het filter goed werkt)

---

## 3. Punt 4 van ronde A: de kaartplaatjes (BEVESTIGD, laden NIET GEMETEN)

Bron: ManifestInterfaceData, Forever 71346, 134284 rijen. (GEMETEN)

- `Interface\WorldMap\Ragefire\Ragefire1_1.blp` = FileDataID **449736**. De map Ragefire telt **12** bestanden.
- `Interface\WorldMap\TheDeadmines\TheDeadmines1_1.blp` = FileDataID **449591**. De map TheDeadmines telt **24**
  bestanden (TheDeadmines1_* en TheDeadmines2_*).
- Ook aanwezig: WailingCaverns (12), ShadowfangKeep (84), TheStockade (12), BlackFathomDeeps (36).
- In totaal 758 mappen onder Interface\WorldMap. Daar zitten ook retail-mappen bij (bijvoorbeeld Torghast). Dus: "in de
  lijst" betekent niet "in Forever gebruikt". (GEMETEN dat ze in de lijst staan; AFGELEID dat de lijst ruimer is dan
  wat Forever toont)
- 12 bestanden = waarschijnlijk 4 x 3 tegels van 256 pixels, zoals de oude wereldkaart. (AFGELEID)
- DM heeft 24 bestanden = waarschijnlijk 2 verdiepingen van 12. (AFGELEID)
- **Of de plaatjes echt laden en tekenen: NIET GEMETEN.** Een bestand in de lijst kan leeg of weggelaten zijn.

Kleine fout in mijn eigen meting: een zoeksleutel met "/" vond niets, omdat de lijst "\" gebruikt. Dat raakt de
conclusie niet: de telling per map liep via een omzetting van "\" naar "/". (GEMETEN, eigen script)

---

## 4. Punt 2, 3 en 5 van ronde A

- **Punt 2, `C_EncounterJournal` / `GetEncountersOnMap`:** NIET GEMETEN. Dat kan alleen in het spel. Zonder
  Journal-tabellen verwacht ik dat het niet bestaat of niets geeft. (AFGELEID)
- **Punt 3, je eigen plek in een dungeon:** NIET GEMETEN. Zonder type-4-UiMap en zonder UiMapAssignment-rij geeft
  `C_Map.GetBestMapForUnit` in de dungeon waarschijnlijk nil of de zone buiten. Dan geeft `GetPlayerMapPosition` ook
  niets bruikbaars. (AFGELEID) Op retail geeft `UnitPosition("player")` in een instance meestal niets; of Forever dat
  ook doet, is NIET GEMETEN.
- **Punt 5, MH tekent op de wereldkaart:** klopt. `Modules/ForeverTravel.lua` r.2041-2042 en
  `Modules/ForeverGatherSpots.lua` r.439-440 roepen `wm.GetCanvas` aan (via pcall). (GEMETEN, code 14 dec 2026)
  Maar: in een dungeon zonder UiMap heeft de wereldkaart geen dungeonkaart om op te tekenen. Een kaart voor
  dungeons moet dus een **eigen paneel** worden, niet de wereldkaart. (AFGELEID)

---

## 5. Heeft MH al een genummerde bazenlijst in kill-volgorde? JA

- `Modules/ForeverDungeonGuide.lua` maakt de lijst met `("%d. %s"):format(i, BossName(b))`. De nummers volgen de
  volgorde in `ns.FOREVER_DGUIDE`. Er zijn kopjes per vleugel, een label voor zeldzame bazen, en je doelwit wordt
  groen. Openen met de knop "Bosses" of `/mh bosses`. (GEMETEN, code)
- De volgorde in MH komt uit gidsen, niet uit de DB2. (GEMETEN: de kop van `ForeverDungeonGuideData.lua` noemt de
  bronnen per regel)

### Vergelijking met Blizzards OrderIndex (DungeonEncounter, Forever 71346, GEMETEN)

| Dungeon | DB2 OrderIndex | MH-volgorde | Zelfde? |
|---|---|---|---|
| RFC (389) | Oggleflint 0, Taragaman 1000, Jergosh 2000, Bazzalan 3000 | zelfde | ja |
| DM (36) | Rhahk'Zor 0, Sneed 1000, Miner Johnson 1500, Gilnid 2000, **Captain Greenskin 3000, Mr. Smite 4000**, Cookie 5000, VanCleef 6000 | ... Gilnid, **Mr. Smite, Captain Greenskin**, Cookie, VanCleef | **nee** |
| THANES (3065) | Faldrim 0, 3495 2000, Plunder 2500, Durgen 3000 | zelfde | ja |
| LORD (2999) | Witherfang 0, The Abandoned 250, 3355 500, Lordaeron Captain 2000, Viktor 3000, Bjork 4000, Rath'mael 5000 | Witherfang, 3355, Viktor, The Abandoned, Bjork, Rath'mael, Lordaeron Captain | **nee** |
| WC, SFK, STOCKS | 0, 1000, 2000 ... in id-volgorde | niet per baas vergeleken | NIET GEMETEN |

- **Wat dit betekent:** de OrderIndex is de volgorde in Blizzards eigen lijst. Dat hoeft niet de looproute te zijn.
  (AFGELEID) In DM kan de MH-volgorde (Smite vóór Greenskin) dus juist de echte route zijn. Ik weet het niet zeker. Rob
  kan het zien bij een run: de kamermeter schrijft per baas de kamer en de volgorde van de kills op.
- Namen: DB2 noemt 3355 "The Butcher" en 3495 "Infurnus". MH noemt ze "The Baron" en "Magmatus". MH weet dit al: er
  staat een MEASURE-notitie bij in de data. (GEMETEN, ook in builds 70938, 70959, 71139, 71309 en 71346 dezelfde
  DB2-namen) Niet nieuw, wel nog open.

---

## 6. Nieuw: kamernamen in plaats van stippen

Bron: WMOAreaTable, Forever 71346 (GEMETEN). Positieve controle in dezelfde zoekopdracht: Stormwind City (AreaTableID
1519) gaf rijen zoals "The Canals".

- **The Deadmines (AreaTableID 1581)** heeft kamernamen per WMO-groep: "The Deadmines", "Defias Hideout", "Goblin
  Foundry", "Ironclad Cove" (veel groepen), "Mast Room". (GEMETEN)
- **Ragefire Chasm (2437):** ik vond geen rijen met een kamernaam voor 2437. (GEMETEN dat het filter niets gaf; het
  filter werkte wel voor DM en Stormwind) Dus in RFC zegt het spel waarschijnlijk alleen "Ragefire Chasm". (AFGELEID)
- Er zijn meerdere WMO-versies van DM in de tabel (WMOID 499, 500, 501, 814). Welke Forever gebruikt: NIET GEMETEN.
- AFGELEID: als je in zo'n kamer staat, geeft `GetSubZoneText()` die naam. Dat is precies wat MH al meet.

### MH heeft al een stille kamermeter

- `Modules/ForeverDungeonGuide.lua` r.1310-1319 (5 dec 2026, Robs ja): in een dungeon schrijft MH elke kamernaam
  (GetSubZoneText / GetMinimapZoneText / GetRealZoneText + instance-id) naar `ns.db.foreverRoomLog`, en per
  baasgevecht de kamer waar je stond. Diagnose: `/mh bosses rooms`. (GEMETEN, code)
- **Stand van de meter:** in `_forever_\WTF\Account\...\SavedVariables\MidnightHelper.lua` (bestand van 14 dec 2026,
  21:37) staat `foreverRoomLog` met **nRooms = 0 en nBosses = 0**. (GEMETEN) Ook `foreverRuns` is nog leeg voor het
  ene character. Dus: Rob heeft sinds de meter nog geen dungeon gedaan, of de meter vangt niets. Welke van de twee
  weet ik niet. (AFGELEID)

---

## 7. Kan MH baasposities meten zonder je eigen positie?

- **Echte coördinaten: nee.** Zonder je eigen positie (punt 3) en zonder DB2-coördinaten kan MH geen eerlijke stip
  zetten. (AFGELEID)
- Wowhead Forever gaf 0 spawns voor Oggleflint (ronde A, GEMETEN door A; ik heb het niet opnieuw opgevraagd). Dus ook
  van buiten komen geen posities. Andere addons zijn geen bron (regel van MH en de licentie van FDJ).
- **Wel mogelijk zonder positie:** (AFGELEID, de meters bestaan al)
  1. **De kamer** van een baas: de kamermeter schrijft bij elk gevecht de kamernaam op.
  2. **De volgorde** waarin bazen echt sterven: ENCOUNTER_END of de baas dood op je doel.
     Of Forever ENCOUNTER_START/END stuurt is nog NIET GEMETEN (de code zegt dat zelf ook).
  3. **"Jij bent in: [kamer]"**: alleen voor dungeons die kamernamen hebben (DM wel, RFC waarschijnlijk niet).
- Als Rob meet dat `UnitPosition` of `GetPlayerMapPosition` in de dungeon wél werkt, verandert dit. Dan kan MH bij een
  kill je plek opslaan als baasplek (eigen meting, geen kopie). Tot dan: geen stippen. (AFGELEID)

---

## 8. Wat Rob moet meten (in Forever, in Ragefire Chasm en daarna in The Deadmines)

Zet elke regel los in de chat, in de dungeon. Maak een screenshot van het antwoord.

```
/dump GetInstanceInfo()
/dump GetSubZoneText(), GetMinimapZoneText(), GetRealZoneText()
/dump C_Map.GetBestMapForUnit("player")
/dump C_Map.GetPlayerMapPosition(C_Map.GetBestMapForUnit("player") or 0, "player")
/dump UnitPosition("player")
/dump C_EncounterJournal and C_EncounterJournal.GetEncountersOnMap
/dump EJ_GetInstanceInfo
/dump C_Map.GetMapInfo(213)
```

Wat ik verwacht (AFGELEID, niet gemeten): de UiMap-regels geven nil of de zone buiten; `C_Map.GetMapInfo(213)` geeft
nil; de Journal-regels geven nil. `GetSubZoneText()` geeft in DM een kamernaam.

**Plaatjestest** (kan overal, ook buiten de dungeon):

```
/run local f=CreateFrame("Frame",nil,UIParent) f:SetSize(256,256) f:SetPoint("CENTER") local t=f:CreateTexture() t:SetAllPoints() t:SetTexture(449736) MHTILE=f
```

Weghalen: `/run MHTILE:Hide()`. 449736 = `Ragefire1_1.blp` (GEMETEN). Zie je een stukje grot: het plaatje laadt. Zie je
groen of niets: het laadt niet. Hetzelfde met 449591 (TheDeadmines1_1).

**Kamermeter:** doe één gewone run door RFC en één door DM. Daarna `/mh bosses rooms`. Dat zegt welke kamers en welke
bazen per kamer Forever geeft, en of ENCOUNTER_START/END komt.

---

## 9. Eindadvies

**Is het idee de moeite waard?** De volle versie (een kaart met stippen en een pad, zoals FDJ) **nu niet**. Daarvoor
mist Forever drie dingen tegelijk: geen dungeon-UiMap, geen baasposities in de data, en waarschijnlijk geen eigen
positie. Alles wat MH dan zou tekenen, is geraden. Dat past niet bij de regel "nooit verzinnen". (AFGELEID uit deel 2-7)

**Wel doen, klein:**
1. De bestaande genummerde bazenlijst houden. Daar een vinkje per verslagen baas bij en een regel "volgende baas: X".
   De meters ervoor bestaan al (run-log en kamermeter). Eerst meten dat Forever ENCOUNTER_END stuurt.
2. De DM-volgorde (Smite / Greenskin) en LORD-volgorde laten bevestigen met één echte run. Niet zelf kiezen tussen
   MH en de DB2.
3. Een kamerregel, "Jij bent in: [kamer] - hier staat: [baas]", **alleen** voor dungeons waar de kamermeter echt
   kamernamen vangt. Dat is de eerlijke versie van "waar staat de baas".

**Misschien, na Robs test:**
4. Het kaartplaatje als achtergrond in een eigen paneel (geen wereldkaart), **zonder** stippen. Alleen als de
   plaatjestest een grot toont. Het helpt een speler de vorm van de dungeon te zien. Een plaatje laten zien is geen
   verzonnen data.

**Niet doen:**
5. Stippen en een pad. Pas opnieuw bekijken als Rob meet dat je eigen positie in een dungeon werkt.
6. Retail-coördinaten (UiMapAssignment 213/291/292) overnemen. Dat is data van een ander spel.

---

## 10. Wat ik NIET gemeten heb

- Alles in het spel zelf: API-antwoorden, of plaatjes laden, of ENCOUNTER_START/END komt, wat GetSubZoneText geeft.
- Of UiMapXMapArt/UiMapArt in Forever iets voor dungeons bevat. (AFGELEID: 60 rijen bij 60 UiMaps, dus
  waarschijnlijk alleen de bestaande kaarten.)
- Of WMOMinimapTexture rijen heeft voor de WMO's van RFC of DM (een minimap-plaatje per kamer).
- Welke WMO-versie van DM Forever gebruikt.
- Een positieve controle voor de LFGDungeons- en AreaPOI-filters.
- De volgorde van WC, SFK, STOCKS en de andere dungeons, baas voor baas tegen de DB2.
- Wowhead-spawns: niet opnieuw opgevraagd; dat getal (0 voor Oggleflint) komt van ronde A.

## Bronnen

- wago.tools DB2-CSV, builds 1.60.1.71346, 1.60.1.70938, 12.1.7.71319, 1.15.9.71313, opgehaald 14 dec 2026.
  Cache: `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\` en de scratchpad van deze sessie (`idee9_cache`).
  Meetscript: `idee9_b.py` in die scratchpad (via de voordeur, `scratch idee9_b`).
- MH-code: `Modules/ForeverDungeonGuide.lua`, `Modules/ForeverDungeonGuideData.lua` (gegenereerd 18 nov 2026),
  `Modules/ForeverTravel.lua`, `Modules/ForeverGatherSpots.lua`, gelezen 14 dec 2026.
- SavedVariables Forever: `_forever_\WTF\Account\...\SavedVariables\MidnightHelper.lua`, bestand van 14 dec 2026 21:37.
