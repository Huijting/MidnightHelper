# Idee 9 - Dungeonkaart met bazen en pad (Forever) - ronde A, 14 dec 2026

Ronde A, alleen gelezen en gemeten. Er is geen code veranderd.
Client: WoW Forever 1.60.1. Op wago heet die build 1.60.1.71346. `_forever_\.flavor.info` zegt `wowf`.

Labels:
- **GEMETEN** = gezien in een genoemde bron, met datum.
- **AFGELEID** = beredeneerd.
- **NIET GEMETEN** = kon ik niet meten. Rob moet het in het spel meten.
- **KANDIDAAT** = gezien in een andere addon. Dat is een aanwijzing, geen bewijs.

ForeverDungeonJournal (FDJ) heeft geen licentie. Dus mogen alleen het IDEE en het SOORT aanpak mee.
Er staan in dit verslag dan ook geen coordinaten, plaatjes of tabellen van FDJ.

---

## Kort antwoord

1. **Blizzard geeft in Forever geen baasposities.** Er is geen dungeon-UiMap, geen JournalEncounter en geen
   JournalInstance. Wel is er DungeonEncounter, met naam, id en volgorde, maar zonder plek. (GEMETEN)
2. **Encounter Journal / GetEncountersOnMap:** in de client NIET GEMETEN. Ook als de functie bestaat, heeft hij geen
   data. De tabellen ontbreken namelijk. (AFGELEID)
3. **Eigen positie in een dungeon:** NIET GEMETEN. Waarschijnlijk werkt hij niet, want er is geen dungeon-UiMap.
   (AFGELEID) Rob moet dit meten.
4. **Een pad tussen de bazen:** daar is geen Blizzard-bron voor. (GEMETEN, voor zover de DB2 reikt)
   **Nieuw:** Blizzards eigen oude dungeonkaart-PLAATJES staan wel in de Forever-bestandslijst. Er zijn er 12 per
   verdieping, voor bijna alle Classic-dungeons en -raids. (GEMETEN in de lijst. Of ze laden: NIET GEMETEN)
5. **Tekenen:** MH tekent nu met een eigen overlay-frame en textures op `WorldMapFrame:GetCanvas()`. MH gebruikt geen
   data-provider-pins. (GEMETEN) Voor een dungeonkaart past een **eigen MH-paneel** beter. Dan toont dat paneel
   Blizzards tegels met genummerde stippen. (AFGELEID)

---

## Bronnen

- wago.tools DB2-CSV via `tools/gamedata.py`, opgevraagd op 14 dec 2026:
  - Forever-builds 1.60.1.70938, .70959, .71037, .71139, .71309 en .71346;
  - Classic Era 1.15.9.71313;
  - retail 12.1.5.70783 en 12.1.7.71423 (alleen om te vergelijken).
- Wowhead-tooltip-JSON voor Forever, via `gamedata npc 11517 --game forever`, op 14 dec 2026.
- MH-code, gelezen op 14 dec 2026: `Modules/ForeverTravel.lua`, `Modules/ForeverGatherSpots.lua`,
  `Modules/ForeverDungeons.lua` en `Modules/ForeverDungeonGuideData.lua`.
- FDJ, in `_forever_\Interface\AddOns\ForeverDungeonJournal\`. Alleen als KANDIDAAT, en alleen om te zien welk
  SOORT data het gebruikt.
- Lokaal staat geen FrameXML en geen API-dump van Forever. Daarom is alles over de API in de client NIET GEMETEN.

---

## Vraag 1 - Heeft de Forever-DB2 baasposities?

**Nee.** Per tabel:

| Tabel | Forever 1.60.1.71346 | Label |
|---|---|---|
| `JournalEncounter` | ontbreekt. wago geeft HTTP 400. Een verzonnen tabelnaam geeft ook 400. `Difficulty` geeft wel 22 rijen (positieve controle) | GEMETEN |
| `JournalInstance` | ontbreekt (HTTP 400, met dezelfde controle). In Classic Era 1.15.9.71313 ontbreekt hij ook. In retail 12.1.7.71423 heeft `JournalEncounter` 1161 rijen | GEMETEN |
| `UiMap` | 60 rijen, geen enkele van type 4 (dungeon). Geen "Ragefire" en geen "Deadmines" in builds .70938 tot .71346, en ook niet in Classic Era .71313. Positieve controle: Orgrimmar 1454 staat er wel in | GEMETEN |
| `UiMapAssignment` | 61 rijen, alleen voor MapID 0, 1, 30, 489, 529, 2991 en 2997. Geen rij voor 389 (RFC) of 36 (Deadmines) | GEMETEN |
| `Map` | 33 Shadowfang Keep, 36 Deadmines, 43 Wailing Caverns, 389 Ragefire Chasm, 409 Molten Core | GEMETEN |
| `DungeonEncounter` | heeft geen positie. Kolommen: Name_lang, ID, MapID, DifficultyID, OrderIndex, CompleteWorldStateID, Bit, Flags, SpellIconFileID, Faction, ItemSequenceLevel | GEMETEN |

Ter vergelijking: retail 12.1.5.70783 heeft in `UiMap` wel "Ragefire Chasm" 213 (ouder 85, type 4), en "The Deadmines"
291 en 292 (ouder 52, type 4). (GEMETEN) Forever heeft die rijen dus niet.

**Concrete rijen uit DungeonEncounter, Forever 1.60.1.71346 (GEMETEN):**

Ragefire Chasm (MapID 389):

| Baas | Encounter-ID | OrderIndex |
|---|---|---|
| Oggleflint | 2732 | 0 |
| Taragaman the Hungerer | 2733 | 1000 |
| Jergosh the Invoker | 2734 | 2000 |
| Bazzalan | 2735 | 3000 |

The Deadmines (MapID 36):

| Baas | Encounter-ID | OrderIndex |
|---|---|---|
| Rhahk'Zor | 2741 | 0 |
| Sneed | 2742 | 1000 |
| Miner Johnson | 3676 | 1500 |
| Gilnid | 2743 | 2000 |
| Captain Greenskin | 2744 | 3000 |
| Mr. Smite | 2745 | 4000 |
| Cookie | 2746 | 5000 |
| Edwin VanCleef | 2747 | 6000 |

- Dat OrderIndex gelijk is aan de looproute in de dungeon, is **NIET GEMETEN**. Het is Blizzards volgorde voor de lijst.
- Miner Johnson staat in de DB2. Of hij in Forever echt verschijnt, is NIET GEMETEN.

**Wowhead (GEMETEN, 14 dec 2026):** de tooltip voor npc 11517 Oggleflint ("Ragefire Chieftain", Level 16 Elite)
geeft zone 2437 en **0 spawns**. Wowhead geeft hier dus ook geen baasplek.

---

## Vraag 2 - Bestaan C_EncounterJournal, GetEncountersOnMap en de Encounter Journal-UI in Forever?

- **NIET GEMETEN in de client.** Er is lokaal geen FrameXML of API-dump van Forever.
- AFGELEID: op retail haalt `C_EncounterJournal.GetEncountersOnMap` zijn data uit `JournalEncounter` (de kolommen
  Map_0/Map_1 en UiMapID). Die tabel ontbreekt in Forever (GEMETEN). Ook als de functie bestaat, geeft hij dus niets.
- AFGELEID: er is ook geen dungeon-UiMap om op te zoeken (GEMETEN, zie vraag 1).
- KANDIDAAT: andere Forever-addons roepen kaart-API's aan met `type(...)=="function"`- en `pcall`-controles. Een
  addon die "Forever Dungeon Journal" heet en een eigen journaal bouwt, is een aanwijzing dat Blizzards journaal
  ontbreekt of leeg is. Bewijs is dat niet.
- Rob kan het meten (zie "Wat Rob moet meten").

---

## Vraag 3 - Werkt de eigen positie op de instance-kaart?

- **NIET GEMETEN.**
- AFGELEID: `C_Map.GetPlayerMapPosition` heeft een uiMapID nodig. In een dungeon geeft `C_Map.GetBestMapForUnit` die
  via `UiMapAssignment`. Forever heeft geen toewijzing voor MapID 389 of 36, en geen uiMap van type 4 (GEMETEN).
  Waarschijnlijk geeft het dus `nil` in RFC en in de Deadmines. Of het spel dan terugvalt op Orgrimmar of Westfall,
  weet ik niet.
- KANDIDAAT: FDJ schat de positie met een eigen truc. Het rekent afstanden uit via `C_Navigation`, naar een gevolgde
  pin, en maakt daar een driehoeksmeting van (`Systems/DungeonPosition.lua`). Dat iemand zoveel moeite doet, wijst
  erop dat de gewone positie-API daar niets geeft. Bewijs is het niet.
- KANDIDAAT: `Systems/MapArtFinder.lua` van FDJ zoekt uiMap 1 tot 3000 af naar een kaart met de dungeonnaam en
  kaart-art. Dat wijst erop dat de maker niet zeker wist of zo'n uiMap bestaat.

---

## Vraag 4 - Is er een Blizzard-bron voor het pad tussen de bazen?

**Pad en baasplekken: nee.** Zie vraag 1. Geen enkele tabel die ik vond heeft een looproute of baascoordinaat.
(GEMETEN voor de genoemde tabellen. Andere tabellen heb ik niet allemaal doorzocht, dus "geen enkele" geldt alleen
voor wat ik bekeek.)

**Wel nieuw: Blizzards eigen dungeonkaart-plaatjes staan in de Forever-bestandslijst.**
Bron: DB2 `ManifestInterfaceData`, Forever 1.60.1.71346, GEMETEN op 14 dec 2026.

- Ragefire: `Interface\WorldMap\Ragefire\Ragefire1_1.blp` tot en met `Ragefire1_12.blp`. Dat zijn 12 rijen, met
  bestands-ID 449736 tot 449747. Eén verdieping.
- Deadmines: `Interface\WorldMap\TheDeadmines\TheDeadmines1_1..12.blp` (449591 tot 449602) en
  `TheDeadmines2_1..12.blp` (449603 tot 449614). Dat zijn **twee verdiepingen**. Voor "Deadmines" zijn er in totaal
  72 rijen, ook voor `MicroDungeon`/`DeadminesWestfall17_*`.
- Zoeken op `FileName~1_1.blp` gaf 240 rijen. Daar staan onder meer in:
  BlackFathomDeeps (447578), BlackrockDepths (447638), BlackrockSpire (447662), BlackwingLair (447770),
  MoltenCore (448058), OnyxiasLair (448070), RazorfenDowns (448094), RazorfenKraul (448106), Scholomance (448178),
  ShadowfangKeep (448226), Stratholme (448322), Uldaman (448430), WailingCaverns (448454), DireMaul (449508),
  Gnomeregan (449580), Maraudon (449676), ScarletMonastery (449760), AhnQiraj (450110),
  TheTempleofAtalhakkar (452514), TheStockade (455959) en Naxxramas (252466). Ook ScholomanceOLD (5332424) en veel
  kaarten van TBC tot en met BfA.
- Let op: dit is de LIJST van bestanden die de client kent. Of elk bestand echt in de Forever-installatie zit en
  laadt, is **NIET GEMETEN**. AFGELEID: waarschijnlijk wel, omdat de lijst bij deze build hoort.
- AFGELEID, niet gemeten: het oude formaat is 12 tegels van 256x256 in een raster van 4 breed en 3 hoog. Samen is dat
  1024x768, met tegel 1-4 als bovenste rij. Dit weet ik uit kennis van het oude kaartformaat. FDJ gebruikt hetzelfde
  raster (KANDIDAAT). Rob's tegeltest moet het bevestigen.

**Hoe FDJ het doet (alleen het soort data, KANDIDAAT):**
- Per dungeon staat een tabel met verdiepingen. Elke verdieping heeft een retail-uiMapID, een pad naar de tegels of
  een eigen plaatje, en losse bijstukken.
- Per baas staan een naam en een x/y op die kaart. Die zijn met de hand gezet.
- Het tekent de 12 tegels in een **eigen venster**, niet in de wereldkaart. Daar zet het knoppen voor de bazen
  op.
- In zijn `SOURCES.txt` staat dat de kaartindeling naar de "Classic Dungeon Walkthrough"-kaarten van eintr.net is
  gemaakt. De looppaden komen van "Polestar's walking maps", gebruikt met toestemming van de maker. Die toestemming
  geldt voor FDJ, niet voor MH. Volgens onze eigen bronnenlijst is Polestar GPL.

**Wat eerlijk mogelijk is voor MH (AFGELEID):**
- Blizzards eigen tegels tonen (Blizzard-art, net als de gewone kaart).
- Bazen als **genummerde lijst** in OrderIndex-volgorde (Blizzard-DB2).
- Baasstippen en een pad **alleen uit eigen metingen**. Volgens de coordinaatregel van Rob (16 okt 2026) wint "Rob
  gemeten" altijd. Een pad tekent MH dan alleen als lijn tussen opeenvolgende eigen meetpunten, nooit als rechte lijn
  dwars door muren.

---

## Vraag 5 - Hoe kan MH tekenen op de dungeonkaart?

**Hoe MH nu tekent (GEMETEN, code gelezen op 14 dec 2026):**
- `Modules/ForeverTravel.lua`, regel 2025 tot 2173 (de "map line"):
  - `Canvas()` doet `pcall(WorldMapFrame.GetCanvas, wm)`.
  - De overlay is `CreateFrame("Frame", nil, canvas)` met `SetAllPoints(canvas)`.
  - Het frame-level ligt 12 boven alle kinderen van de canvas, en 6 boven `OpenMapAPI.ArtTopLevel()`. Het maximum
    is 9000.
  - Stippen zijn `overlay:CreateTexture(nil, "OVERLAY")` met `TempPortraitAlphaMask`.
  - Plaatsing gaat met `SetPoint("CENTER", overlay, "TOPLEFT", x * w, -y * h)`, met `map = wm:GetMapID()`.
  - Omrekenen gaat met `C_Map.GetMapPosFromWorldPos(cont, CreateVector2D(wx, wy), map)`, met een
    `issecretvalue`-controle. Bij OpenMap gaat het via `api.WorldFromMap` en `api.MapFromWorld`.
  - De diagnose zit in `lineWhy`, bijvoorbeeld "no WorldMapFrame canvas on this client". Rob ziet die via `/mh travel`.
- `Modules/ForeverGatherSpots.lua`, regel 437 tot 534:
  - Hetzelfde `Canvas()`-patroon.
  - Een OnUpdate elke 0,25 s tekent opnieuw als `wm:GetMapID()` verandert.
  - Ronde stippen via `CreateMaskTexture` met `TempPortraitAlphaMask` over `WHITE8x8`, met een donkere rand.
  - Maximaal 1500 stippen (`DRAW_CAP`). De diagnose staat in `VIEW.mode/why`.
- Zoeken in `Modules/` naar `AddDataProvider`, `AcquirePin` en `MapCanvasDataProviderMixin` gaf **niets**. Positieve
  controle in dezelfde zoektocht: `WorldMapFrame` en `GetCanvas` werden wel gevonden. (GEMETEN)

**Wat dat betekent voor de dungeonkaart (AFGELEID):**
- De overlay hangt aan `wm:GetMapID()`. In een Forever-dungeon is er waarschijnlijk geen dungeon-uiMap (zie vraag 1
  en 3). De wereldkaart toont daar dus waarschijnlijk geen dungeonkaart. Wat hij wel toont, is NIET GEMETEN.
- Daarom past een **eigen MH-paneel** beter:
  - een frame met 12 textures in een raster van 4x3, met het tegelpad per verdieping;
  - een knop per verdieping, want de Deadmines heeft er twee;
  - genummerde stippen als textures, op x/y van 0 tot 1 over het paneel;
  - geen uiMap nodig, geen data-provider en geen pins.
  FDJ kiest ook een eigen venster. Dat is alleen het idee, geen code.
- Data-provider-pins (`MapCanvasDataProviderMixin`): of die in Forever-FrameXML bestaan, is NIET GEMETEN. Voor een
  eigen paneel zijn ze niet nodig.

---

## Advies - wat MH eerlijk kan bouwen

**Stap 0 - eerst meten (Rob, 5 minuten in RFC).** Zie de lijst hieronder. Zonder deze meting is stap 2 en 3 gokken.

**Stap 1 - kleinste nuttige versie. Dit kan nu, zonder meting.**
- Een genummerde bazenlijst per Forever-dungeon, in OrderIndex-volgorde uit `DungeonEncounter`.
- MH heeft al `ns.FOREVER_DGUIDE[389].bosses` (met npc, encounter en tekst, zonder coordinaten) en
  `ns.FOREVER_DUNGEONS` (met ingangen). (GEMETEN) Stap 1 is: de nummering laten aansluiten op OrderIndex en ook
  dungeons zonder gids een lijst geven.
- Zeg in de tekst niet dat dit de looproute is. Dat is niet gemeten.

**Stap 2 - kaartpaneel met Blizzards tegels. Alleen als Rob's tegeltest slaagt.**
- Een eigen MH-paneel met `Interface\WorldMap\<Naam>\<Naam><verdieping>_1..12`, plus een knop per verdieping.
- Eerst zonder stippen: alleen de kaart met de genummerde lijst ernaast.
- Geef het een diagnose, bijvoorbeeld `/mh dkaart`. Die print welk tegelpad hij gebruikt, of de tegel laadt
  (`GetTexture()` of `GetFileIDFromPath`, als die bestaat), en waarom hij niets toont. Dit volgt de regel "kan
  zwijgen" uit CLAUDE.md.

**Stap 3 - baasstippen, alleen uit eigen meting.** Er zijn twee wegen. Rob kiest:
- a) Als de positie in de dungeon werkt (stap 0): een meetknop zoals `/mh here`. Rob staat bij de baas en drukt.
  MH bewaart de x/y in SavedVariables. Daarna zet de bouwchat het in de data.
- b) Als de positie niet werkt: een plaats-stand in het paneel. Rob klikt op de tegelkaart waar de baas staat. Dat is
  ook "Rob gemeten", maar wel met het oog. Zet dat erbij.
- Geen coordinaten van FDJ, Polestar, eintr.net of andere gidsen overnemen.

**Stap 4 - het pad. Als laatste, en alleen als Rob het wil.**
- Een reeks eigen punten (weg a of b), met een lijn tussen opeenvolgende punten. Nooit één rechte lijn van baas naar
  baas.
- Dit kost per dungeon echt loopwerk. Met ongeveer 20 dungeons en raids is het een groot karwei.

**Wat MH niet moet doen:**
- Data uit FDJ overnemen (geen licentie = alle rechten voorbehouden). `ForeverDungeons.lua` regel 24 zegt dat al.
- De looppaden van Polestar of de kaarten van eintr.net overnemen. FDJ heeft daar toestemming voor, MH niet.
- Rekenen op `C_EncounterJournal` of `GetEncountersOnMap` in Forever. De DB2 heeft daar de data niet voor.
- Een driehoeksmeting via `C_Navigation` namaken als eerste stap. Dat is ingewikkeld en breekbaar, en het idee is van
  FDJ. Dit kan hooguit later, na meting en als Rob het wil.

**Een tussenweg die Rob kan kiezen (niet mijn advies voor stap 1):** onze regel voor ARR-addons zegt "tijdens het
spelen lezen mag, kopieren niet". MH zou FDJ-data kunnen lezen als FDJ geinstalleerd is. KANDIDAAT: FDJ zet zijn
tabellen op `_G.ForeverDungeonJournal_NS`, maar een deel staat in `local`-variabelen. De opdracht voor idee 9 zegt wel
"alleen het idee". Dit is dus een keuze voor Rob, geen bouwstap.

---

## Wat Rob moet meten (in Ragefire Chasm, daarna kort in de Deadmines)

Doe het binnen in de dungeon. Plak de uitkomst of maak een screenshot.

1. `/dump C_Map.GetBestMapForUnit("player")`
   - Geeft dit `nil`, een getal, of 1454 (Orgrimmar)?
2. `/dump C_Map.GetPlayerMapPosition(C_Map.GetBestMapForUnit("player") or 0, "player")`
   - Geeft dit een positie, of `nil`?
3. `/dump UnitPosition("player")`
   - Geeft dit wereldcoordinaten in de dungeon, of `nil`?
4. `/dump C_Map.GetMapInfo(213)` en `/dump C_Map.GetMapArtLayers(213)`
   - 213 is de retail-uiMap van RFC. Bestaat hij in de Forever-client toch?
5. `/dump C_EncounterJournal and C_EncounterJournal.GetEncountersOnMap` en `/dump EJ_GetInstanceByIndex`
   - Bestaan deze functies?
6. Druk op **M** in de dungeon.
   - Wat toont de wereldkaart? Een dungeonkaart, Orgrimmar, of iets anders? Graag een screenshot.
7. **Tegeltest.** Laat zien of Blizzards dungeontegel laadt:
   `/run local f=CreateFrame("Frame",nil,UIParent) f:SetSize(256,256) f:SetPoint("CENTER") local t=f:CreateTexture() t:SetAllPoints() t:SetTexture("Interface\\WorldMap\\Ragefire\\Ragefire1_1") MHT=f`
   - Zie je een stuk kaart midden in beeld, of een groen of zwart vlak?
   - Weghalen: `/run MHT:Hide()`
   - Dit mag overal, het hoeft niet in de dungeon. De bouwchat kan er ook een `/mh`-test van maken.

---

## Open punten voor ronde B

- Stap 0 is de belangrijkste. Alles over de API in de client (vraag 2, 3 en 5) is NIET GEMETEN.
- Ik heb niet elke DB2-tabel op positie-kolommen doorzocht. Ik bekeek: JournalEncounter, JournalInstance,
  DungeonEncounter, UiMap, UiMapAssignment, Map en ManifestInterfaceData. Een ronde B kan nog kijken naar
  `AreaPOI`, `AreaTrigger` (die staan in de cache) en `WorldMapOverlay` voor MapID 389 en 36.
- Of OrderIndex gelijk is aan de looproute, is niet gemeten.
- Of Miner Johnson (3676) in Forever verschijnt, is niet gemeten.
- De coordinaatregel ("Rob gemeten > HandyNotes > Zygor > gids", 16 okt 2026) heb ik uit het geheugen gelezen. De
  bouwchat moet hem toepassen als er baasplekken komen.
