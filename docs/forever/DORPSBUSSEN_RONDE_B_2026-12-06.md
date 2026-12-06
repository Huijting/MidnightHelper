# Dorpsbussen WoW Forever - ronde B (onafhankelijke controle), 6 dec 2026

Client: WoW Forever 1.60.1, build 71309. Onderwerp: brievenbussen buiten de hoofdsteden.
Geschreven door een mh-research-helper (ronde B). Er is geen .lua aangeraakt.

## 0. Belangrijk vooraf: ronde A NIET gelezen

De regel van mijn helper is: "lees niets onder `MidnightHelper/docs/`". Daarom heb ik
`DORPSBUSSEN_RONDE_A_2026-12-06.md` niet geopend. Alles hieronder is opnieuw gemeten uit de bronnen.
De bouwchat moet zelf rij voor rij vergelijken. Daarvoor staan bij elke rij de drie bronwaarden (Z / F / W).
Waar ik weet wat ronde A volgens de opdracht schreef (26.41 Redridge, 1423, 198, het Zephras-id), geef ik een
direct oordeel.

## 1. Bronnen (allemaal GEMETEN op 6 dec 2026)

| Code | Bron | Datum / build |
|---|---|---|
| Z | Zygor Forever `ZGV._MailboxData`, `_forever_\Interface\AddOns\ZygorGuidesViewerForever\Data-Forever\NPCData.lua` r. 2878-2932 | bestand op schijf, gelezen 6 dec 2026 |
| F | wowfdb.com `/zones/<zone>/map/`, laag `mailbox` (pins met `/way`-tekst) | build 1.60.1.71309, data van 27 nov 2026 (Moonglade/Winterspring 29 nov), opgehaald 6 dec 2026 |
| W | Wowhead Forever object-tooltips (via `gamedata.py object <id> --game forever`) | cache max. 3 dagen oud, 6 dec 2026 |
| DB2 | `UiMap`, `UiMapAssignment`, `AreaTrigger` via gamedata (wago.tools) | Forever 1.60.1.71309 en Classic Era 1.15.9.71313 |

HandyNotes_MapNotes: niet gebruikt, ook niet om te vergelijken.

Extra controle op scan W: een nieuwe Wowhead-scan van object-id 142060-142130, 143975-144000 en
144100-144185 (183 id's, 0 fouten) vond GEEN nieuwe brievenbussen (GEMETEN). Er bleven 13 brievenbus-objecten
zonder coördinaten over (144126-144131, 144179, 171556, 171699, 171752, 173047, 173221, 177044).

## 2. Hoofdvondst: vier kaarten hebben in Forever een ander kaartkader

Ik heb de kaartkaders (`UiMapAssignment`, de wereldrechthoek achter elke kaart) van Classic Era en Forever
naast elkaar gelegd (GEMETEN, DB2 beide builds).

- Alle kaarten 1411-1458 zijn GELIJK, behalve deze vier:

| uiMap | Zone | Wat er veranderd is (GEMETEN) | Omrekening classic -> Forever (AFGELEID uit de kaders) |
|---|---|---|---|
| 1412 | Mulgore | kader groter en verschoven | xF = 0.83480 * xC + 7.007 ; yF = 0.83494 * yC + 13.154 |
| 1423 | Eastern Plaguelands | kader groter en verschoven | xF = 0.89976 * xC - 1.646 ; yF = 0.90044 * yC - 3.779 |
| 1433 | Redridge Mountains | alleen verschoven, 110 yards | xF = xC - 5.086 ; y gelijk |
| 1453 | Stormwind City | kader = precies het retail-kader van uiMap 84 | xF = 0.77368 * xC + 19.680 ; yF = 0.77383 * yC + 24.433 |

- De wereld zelf is NIET verschoven (GEMETEN): van de 331 `AreaTrigger`-id's die in beide builds bestaan,
  staan er 328 op exact dezelfde wereldplek.
- wowfdb gebruikt het Forever-kader (GEMETEN): de herberg-trigger 722 in Bloodhoof Village ligt in het
  Forever-kader op 45.9,64.2. Dat is precies de wowfdb-pin van Innkeeper Kauth (45.9,64.2). In het
  classic-kader zou het 46.6,61.1 zijn.
- Andere herberg-triggers (GEMETEN, Forever-kader vs classic-kader):
  - Lakeshire (682): 21.6,44.5 vs 26.7,44.5
  - Light's Hope (4058): 71.7,48.6 vs 81.5,58.2
  - Stormwind (2746): 62.7,71.3 vs 55.6,60.5

Gevolg voor Zygor (AFGELEID uit de vergelijking met F en W):
- Redridge staat in Zygor nog in het CLASSIC-kader. Fout in Forever.
- Mulgore en Stormwind staan in Zygor al in het Forever-kader. Goed.
- EPL heeft geen Zygor-rij.
- Alle andere zones: kader gelijk, dus Zygor-waarden blijven goed.
- Regel: reken Zygor-rijen NOOIT blind om. Elke coördinaat uit een Classic-Era-bron voor 1412, 1423, 1433 of
  1453 is fout in Forever (bijv. classic-Wowhead EPL 81.x,58.x).

## 3. Antwoord op punt 4: Redridge / Lakeshire

- Juist in Forever: **21.3,46.5** (F, GEMETEN). W zegt 21.4-21.6 / 46.0-46.8 (GEMETEN). Die twee kloppen.
- Zygor 26.41,46.5 is **FOUT** in Forever: hij staat in het classic-kader. Het verschil is 5.086 procent
  breedte = 110 yards naar het oosten (GEMETEN uit DB2).
- Zygor omgerekend: 26.41 - 5.086 = 21.32 (AFGELEID). Dat klopt met F.
- Bevestiging: de Lakeshire-herbergtrigger ligt in Forever op 21.6, in classic op 26.7 (GEMETEN).

## 4. Antwoord op punt 2: uiMap-id's (GEMETEN, Forever DB2 `UiMap`, build 71309)

| Plek | Juiste uiMap | Oordeel |
|---|---|---|
| Light's Hope (Eastern Plaguelands) | 1423 | **OK** |
| Mount Hyjal | **2482** (parent 1414 Kalimdor, Type 3) | 198 is **FOUT**: uiMap 198 bestaat NIET in Forever |
| Zephras Isle | **2521** (System 0, Type 3, parent 947 Azeroth) | elk retail-id is FOUT; 2665 is een System-1-kopie, niet gebruiken |
| Riverglades | **2548** (parent 1415 Eastern Kingdoms) | nieuw, alleen in Forever |
| Alterac Mountains | **1416** (parent 1415) | nu GEMETEN |

- Geen van 1416, 2482, 2521, 2548 en 1412 heeft een kind-kaart (GEMETEN; de filter is getest met een
  positieve controle). De bussen horen dus op deze kaarten zelf.
- Er is geen uiMap met "Dalaran" in de naam in Forever (GEMETEN, volledige tabel).

## 5. Antwoord op punt 3: kant (A / H / beide)

Hoe gemeten:
- Z geeft per bus een kant-label (GEMETEN als Zygor-label).
- F en W geven bij een brievenbus GEEN factie.
- Maar F zet wel een factie bij elke NPC-pin. Daarom heb ik per bus geteld welke facties binnen 3.0 kaarteenheid
  staan (herberg, stal, verkopers, vluchtmeester). Die tags zijn GEMETEN. De kant van de bus die ik eruit afleid
  is AFGELEID.
- Uitkomst: bij alle 39 bussen waar zowel Z als F iets over zegt, klopt het Zygor-label met de NPC-tags van F.
  De kant is daar dus twee bronnen.

Let op: een bus is (voor zover ik weet, AFGELEID, niet gemeten) door elke factie te gebruiken. "Kant" betekent
hier: in wiens dorp staat de bus, dus wie stuur je erheen.

**Vlaggen: zones met een dorp van elke factie** (pijl nooit naar "de dichtstbijzijnde bus" zonder factiefilter):
- Hillsbrad 1424: Southshore A 50.4,58.7 en Tarren Mill H 62.3,19.8
- Ashenvale 1440: A 36.3,50.2 en H 73.6,60.9 (vluchtpunt "Splintertree Post")
- Desolace 1443: A 65.4,6.8 en H 24.8,68.8
- Feralas 1444: A 31.3,43.8 en H 74.9,44.0 (vluchtpunt "Camp Mojache")
- Stonetalon 1442: A 36.0,7.2 (vluchtpunt "Stonetalon Peak") en H 48.0,61.1
- Hinterlands 1425: A 14.0,45.7 en H 78.8,80.5
- Stranglethorn 1434: neutraal Booty Bay 26.7,76.4 en H 32.5,28.6 (vluchtpunt "Grom'gol")
- Barrens 1413: H 52.0,30.4 ("Crossroads"), neutraal 62.2,39.2, H 45.1,58.7
- Riverglades 2548: H 58.8,45.4, A 64.6,83.6, neutraal(?) 78.6,53.8

**Neutrale bussen (B)**, met alleen neutraal getagde NPC's eromheen (GEMETEN tags):
- Light's Hope (1423): 4 neutraal, plus 1 A-vluchtpunt en 1 H-NPC
- Booty Bay
- Cenarion Hold (1451)
- Gadgetzan (1446)
- Ratchet (1413 62.2,39.2)
- Everlook (1452)
- Zephras Isle, alle 3

**Gevaar-rij: Felwood (Bloodvenom Post).** Zygor zegt B, maar F toont rond 34.8,53.2 alleen Horde-NPC's
(GEMETEN):
- vluchtpunt "Bloodvenom Post" 34.4,53.9 (Horde)
- Altsoba Ragetotem, Weapon Merchant (Horde)
- Bale, General Goods (Horde)

Advies (AFGELEID): als deze bus ooit gebouwd wordt, dan alleen voor H. Anders stuur je Alliance-spelers een
Horde-dorp in.

Plaatsnamen in de tabellen zijn een geheugensteun (AFGELEID uit vluchtpunt- en NPC-namen of spelkennis). Ze zijn
geen bouwwaarde.

## 6. Per rij: oordeel

Kolommen: Z = Zygor, F = wowfdb, W = Wowhead (object-id, bereik over de spawns).
- Alle coördinaten in de rijen zijn GEMETEN uit de genoemde bron.
- "OK" = binnen de grens (0.7 bij pins, 2.0 bij Wowhead-clusters).
- De kant is steeds Z-label plus F-NPC-tags.

### 6a. Live: 40 rijen (twee of meer bronnen eens)

| # | uiMap | Zone / plaats | Z | F | W | Oordeel | Kant |
|---|---|---|---|---|---|---|---|
| 1 | 1417 | Arathi / Hammerfall | 73.85,33.1 | 73.9,33.1 | 164840: 73.7,33.1 | OK | H (Z=H, F 9x Horde) |
| 2 | 1418 | Badlands / Kargath | 3.82,47.29 | 3.8,47.3 | 163313: 4,47.1-47.6 | OK | H |
| 3 | 1419 | Blasted Lands / Nethergarde | 64.05,19.21 | 64.1,19.2 | 164618: 63.9-64,19.4-19.9 | OK | A (F: 3x Alliance op 2.3-3.0) |
| 4 | 1426 | Dun Morogh / Kharanos | 47.02,52.58 | 47.0,52.6 | 142102: 46.9-47,52.4-52.5 | OK | A |
| 5 | 1431 | Duskwood / Darkshire | 73.72,46.1 | 73.7,46.1 | 142089: 73.4-74,45.4-46.7 | OK | A |
| 6 | 1429 | Elwynn / Goldshire | 42.91,65.51 | 42.9,65.5 | 142075: 42.9-43.1,65.3-65.7 | OK | A |
| 7 | 1423 | Eastern Plaguelands / Light's Hope | - | 71.2,48.9 | 181236: 71.2,49.2 | OK (F+W) | B (geen Z-label; F neutraal) |
| 8 | 1424 | Hillsbrad / Southshore | 50.41,58.69 | 50.4,58.7 | 143987: 50.3-50.6,58.4-58.6 | OK | A, VLAG |
| 9 | 1424 | Hillsbrad / Tarren Mill | 62.37,19.7 | 62.3,19.8 | 143988: 62.4-62.6,19.4-19.8 | OK | H, VLAG |
| 10 | 1432 | Loch Modan / Thelsamar | 34.81,47.73 | 34.8,47.7 | 142103: 34.4-35,47.4-47.8 | OK | A |
| 11 | 1433 | Redridge / Lakeshire | 26.41,46.5 | 21.3,46.5 | 142093: 21.4-21.6,46.0-46.8 | Z **FOUT**, fix 21.3,46.5 | A |
| 12 | 1421 | Silverpine / Sepulcher | 43.4,41.52 | 43.4,41.5 | 143989: 43.3-43.5,41.3-41.5 | OK | H |
| 13 | 1434 | Stranglethorn / Booty Bay | 26.7,76.36 | 26.7,76.4 | - | OK (Z+F) | B (F 38x neutraal) |
| 14 | 1434 | Stranglethorn / Grom'gol | 32.51,28.65 | 32.5,28.6 | 163645: 32.4-32.5,28.4-28.9 | OK | H, VLAG |
| 15 | 1435 | Swamp of Sorrows / Stonard | 45.44,55.13 | 45.4,55.1 | 157637: 45.2-46.1,54.3-55.5 | OK | H |
| 16 | 1425 | Hinterlands / Aerie Peak | 14.04,45.7 | 14.0,45.7 | 144011: 14.1-14.3,45.3-45.9 | OK | A, VLAG |
| 17 | 1425 | Hinterlands / Revantusk | 78.84,80.5 | 78.8,80.5 | 179895: 78.7-78.8,80.2-80.5 | OK | H, VLAG |
| 18 | 1420 | Tirisfal / Brill | 61.49,53.07 | 61.5,53.1 | 143990: 61.4-61.6,52.9-53.5 | OK | H |
| 19 | 1436 | Westfall / Sentinel Hill | 53.1,53.33 | 53.1,53.3 | 153716: 52.9-53.2,53.1-53.5 | OK | A |
| 20 | 1437 | Wetlands / Menethil | 10.85,59.72 | 10.9,59.7 | 142094: 10.8,59.4-59.9 | OK | A |
| 21 | 1440 | Ashenvale / Astranaar | 36.33,50.22 | 36.3,50.2 | 142117: 36.2-36.5,50.1-50.5 | OK | A, VLAG |
| 22 | 1440 | Ashenvale / Splintertree | 73.62,60.88 | 73.6,60.9 | 178864: 73.4-73.6,60.9-61 | OK | H, VLAG |
| 23 | 1439 | Darkshore / Auberdine | 37.32,43.73 | 37.3,43.7 | 142111: 37.2-37.5,43.4-43.9 | OK | A |
| 24 | 1443 | Desolace / Shadowprey | 24.78,68.75 | 24.8,68.8 | 179896: 24.9,68.9 | OK | H, VLAG |
| 25 | 1443 | Desolace / Nijel's Point | 65.43,6.8 | 65.4,6.8 | 176319: 65.4-65.6,7-7.2 | OK | A, VLAG |
| 26 | 1411 | Durotar / Razor Hill | 51.9,42.15 | 51.9,42.1 | 143981: 51.8-52,42-42.5 | OK | H |
| 27 | 1445 | Dustwallow / Theramore | 65.96,45.28 | 66.0,45.3 | 142095: 65.9-66,45.4-45.6 | OK | A |
| 28 | 1444 | Feralas / Feathermoon | 31.26,43.8 | 31.3,43.8 | 142119: 31.2,43.7 | OK | A, VLAG |
| 29 | 1444 | Feralas / Camp Mojache | 74.87,44.0 | 74.9,44.0 | 143986: 74.9,43.9 | OK | H, VLAG |
| 30 | 1412 | Mulgore / Bloodhoof Village | 46.24,63.50 | 46.2,63.5 | 143984: 46.2-46.5,63.4-63.6 | OK | H |
| 31 | 1451 | Silithus / Cenarion Hold | 51.74,37.96 | 51.8,38.0 | 180451: 51.4-51.7,37.4-38.5 | OK | B |
| 32 | 1442 | Stonetalon / Stonetalon Peak | 36.01,7.2 | 36.0,7.2 | 181639: 36-36.1,7.3-7.5 | OK | A, VLAG |
| 33 | 1442 | Stonetalon / Sun Rock | 48.0,61.13 | 48.0,61.1 | 143983: 47.8-48,60.9-61.5 | OK | H, VLAG |
| 34 | 1446 | Tanaris / Gadgetzan | 52.33,27.81 | 52.3,27.8 | 144112: 52.4-52.5,27.9 | OK | B |
| 35 | 1438 | Teldrassil / Dolanaar | 56.11,58.42 | 56.1,58.4 | 142109: 56-56.1,58.2-58.6 | OK | A |
| 36 | 1413 | Barrens / Crossroads | 52.02,30.43 | 52.0,30.4 | 143982: 52,30.4-30.5 | OK | H, VLAG |
| 37 | 1413 | Barrens / Ratchet | 62.16,39.18 | 62.2,39.2 | 144125: 62.1,39.1 | OK | B |
| 38 | 1413 | Barrens / Camp Taurajo | 45.07,58.67 | 45.1,58.7 | 153578: 45.1,58.6 | OK | H, VLAG |
| 39 | 1441 | Thousand Needles / Freewind | 45.85,51.05 | 45.9,51.1 | 176324: 46-46.1,51.2-51.5 | OK | H |
| 40 | 1452 | Winterspring / Everlook | 61.27,38.62 | 61.3,38.6 | 176404: 61.3,38.4-38.5 | OK | B |

Telling:
- NIET GECONTROLEERD: 0 rijen. Elke rij hierboven en in 6b is tegen alle drie de bronnen gelegd.
- 38 rijen hebben drie bronnen. Twee rijen hebben er twee: #7 EPL (F+W) en #13 Booty Bay (Z+F).
- Kanten: A 17, H 17, B 6.

Notities per rij:
- **#11 Redridge**: zie hoofdstuk 3. Had ronde A 26.41? Dan FOUT. Had ronde A 21.3? Dan OK.
- **#30 Mulgore**: in het classic-kader zou de bus op ongeveer 46.95,60.30 liggen (AFGELEID met de formule).
  Zygor heeft 46.24,63.50 = Forever-kader. OK.
- **#7 EPL**: elke EPL-waarde rond 81,58 (classic-kader) is FOUT.
  De Light's-Hope-trigger ligt in Forever op 71.7,48.6 (GEMETEN). Dat klopt met F 71.2,48.9.

### 6b. Eén bron: 24 rijen (NIET live; geen tweede bron gevonden)

| # | uiMap | Zone / plaats | Bron + waarde | Kant (F-NPC-tags, AFGELEID) | Oordeel |
|---|---|---|---|---|---|
| 41 | 1448 | Felwood / Bloodvenom Post | Z 34.82,52.95 (label B) | **H** (alleen Horde-NPC's) | TWIJFEL: 1 bron, en Zygor-kant waarschijnlijk fout |
| 42 | 1434 | Stranglethorn / Booty Bay, 2e bus | F 27.3,77.4 | B (36x neutraal) | 1 bron; zelfde stad als #13, dus niet nodig |
| 43 | 1412 | Mulgore / nieuw Horde-kamp | F 33.8,21.9 | H (Hana Lighthoof, Druid Trainer; Palah Thunderhoof, Shaman Trainer; Sutara Plainstalker; Oura Stormspinner) | 1 bron |
| 44 | 2482 | Mount Hyjal | F 69.0,47.6 | A (1 NPC dichtbij: Toron Rockhoof) | 1 bron |
| 45 | 2482 | Mount Hyjal | F 70.8,49.8 | A (Sebelia, Innkeeper 70.8,51.5) | 1 bron |
| 46 | 2548 | Riverglades | F 58.8,45.4 | H (vluchtpunt Rog'mar, Horde) | 1 bron |
| 47 | 2548 | Riverglades | F 64.6,83.6 | A (7x Alliance) | 1 bron |
| 48 | 2548 | Riverglades | F 78.6,53.8 | B? (8 neutrale goblin-NPC's + 5 Alliance) | 1 bron, kant TWIJFEL |
| 49 | 2521 | Zephras Isle | F 43.3,44.2 | B (19 neutraal, 1 Horde) | 1 bron |
| 50 | 2521 | Zephras Isle | F 58.2,76.5 | B (14 neutraal, 1 Horde) | 1 bron |
| 51 | 2521 | Zephras Isle | F 62.3,73.8 | B (11 neutraal) | 1 bron |
| 52-64 | 1416 | Alterac Mountains (stad, 13 bussen) | F 12.4,68.3; 12.7,52.7; 13.2,64.1; 14.3,66.9; 15.1,69.5; 15.3,63.2; 17.9,71.4; 18.1,64.5; 18.5,61.5; 19.0,66.5; 19.2,73.7; 20.7,64.5; 20.7,65.7 | A, TWIJFEL (zie hieronder) | 1 bron |

Waarom niet op te tillen:
- Wowhead Forever heeft (nog) geen object met coördinaten in Felwood, Booty Bay, de nieuwe Mulgore-plek, Hyjal,
  Zephras Isle, Riverglades of Alterac (GEMETEN, scan hierboven).
- Zygor heeft daar geen rijen, behalve Felwood (GEMETEN).
- wowfdb heeft geen brievenbuslaag op de Felwood-kaart (GEMETEN). Een lege zoekactie bewijst niet dat er geen
  bus is.

Alterac-stad, wat ik zag (GEMETEN, F):
- In het gebied x 5-30, y 45-80 staan 46 service-pins. Alle 46 hebben de tag Alliance. Er zijn 0 Horde-pins en
  0 neutrale service-pins.
- De herbergiers heten Isirami Fairwind (12.2,66.3) en Amisi Azuregaze (18.2,66.5).
- De bus op 12.7,52.7 staat apart, ongeveer 11 eenheden ten noorden van de rest. Binnen 5 eenheden staan 3
  Alliance-NPC's.

Kanttekening (AFGELEID, spelkennis, niet gemeten): die NPC-namen horen in retail bij Dalaran, en die stad is daar
neutraal. Klopt de Alliance-tag van wowfdb niet? Dan verbergt "alleen A" deze bussen voor Horde.
Controleer dit in de game voordat je bouwt.

## 7. Hoofdsteden (buiten scope, korte notitie)

- Zygor-rijen voor Stormwind (4), Ironforge (4), Orgrimmar (2), Undercity (1), Darnassus (1) en Thunder Bluff (1)
  liggen allemaal binnen 0.2 van een wowfdb-pin (GEMETEN).
- Stormwind heeft in Forever een ander kader (hoofdstuk 2). Toch klopt Zygor daar al met wowfdb. Zygors
  Stormwind-rijen staan dus al in het Forever-kader (AFGELEID).
- Niet omrekenen.

## 8. Eindlijst om te bouwen (live, 40 rijen)

Waarde = Zygor (2 decimalen) waar Z, F en W het eens zijn. Bij Redridge en EPL is het de wowfdb-waarde.

| uiMap | x | y | kant | bron |
|---|---|---|---|---|
| 1417 | 73.85 | 33.10 | H | Z+F+W |
| 1418 | 3.82 | 47.29 | H | Z+F+W |
| 1419 | 64.05 | 19.21 | A | Z+F+W |
| 1426 | 47.02 | 52.58 | A | Z+F+W |
| 1431 | 73.72 | 46.10 | A | Z+F+W |
| 1429 | 42.91 | 65.51 | A | Z+F+W |
| 1423 | 71.2 | 48.9 | B | F+W (Light's Hope; geen Z-rij) |
| 1424 | 50.41 | 58.69 | A | Z+F+W (Southshore; vlag) |
| 1424 | 62.37 | 19.70 | H | Z+F+W (Tarren Mill; vlag) |
| 1432 | 34.81 | 47.73 | A | Z+F+W |
| 1433 | 21.3 | 46.5 | A | F+W; Zygor 26.41 is classic-kader = FOUT |
| 1421 | 43.40 | 41.52 | H | Z+F+W |
| 1434 | 26.70 | 76.36 | B | Z+F (Booty Bay) |
| 1434 | 32.51 | 28.65 | H | Z+F+W (Grom'gol) |
| 1435 | 45.44 | 55.13 | H | Z+F+W |
| 1425 | 14.04 | 45.70 | A | Z+F+W (vlag) |
| 1425 | 78.84 | 80.50 | H | Z+F+W (vlag) |
| 1420 | 61.49 | 53.07 | H | Z+F+W |
| 1436 | 53.10 | 53.33 | A | Z+F+W |
| 1437 | 10.85 | 59.72 | A | Z+F+W |
| 1440 | 36.33 | 50.22 | A | Z+F+W (vlag) |
| 1440 | 73.62 | 60.88 | H | Z+F+W (vlag) |
| 1439 | 37.32 | 43.73 | A | Z+F+W |
| 1443 | 24.78 | 68.75 | H | Z+F+W (vlag) |
| 1443 | 65.43 | 6.80 | A | Z+F+W (vlag) |
| 1411 | 51.90 | 42.15 | H | Z+F+W |
| 1445 | 65.96 | 45.28 | A | Z+F+W |
| 1444 | 31.26 | 43.80 | A | Z+F+W (vlag) |
| 1444 | 74.87 | 44.00 | H | Z+F+W (vlag) |
| 1412 | 46.24 | 63.50 | H | Z+F+W (Z al in Forever-kader) |
| 1451 | 51.74 | 37.96 | B | Z+F+W |
| 1442 | 36.01 | 7.20 | A | Z+F+W (vlag) |
| 1442 | 48.00 | 61.13 | H | Z+F+W (vlag) |
| 1446 | 52.33 | 27.81 | B | Z+F+W |
| 1438 | 56.11 | 58.42 | A | Z+F+W |
| 1413 | 52.02 | 30.43 | H | Z+F+W (vlag) |
| 1413 | 62.16 | 39.18 | B | Z+F+W (Ratchet) |
| 1413 | 45.07 | 58.67 | H | Z+F+W (vlag) |
| 1441 | 45.85 | 51.05 | H | Z+F+W |
| 1452 | 61.27 | 38.62 | B | Z+F+W |

Niet bouwen volgens de live-regel: de 24 rijen uit 6b.
- Wil Rob ze toch? Dan horen de juiste kaart-id's erbij: Hyjal 2482, Zephras Isle 2521, Riverglades 2548,
  Alterac 1416.
- Felwood dan alleen als H.

## 9. Kort voor de bouwchat

- Ronde B telt 40 live en 24 met één bron (ronde A: 38 en 21). Het verschil moet de bouwchat zelf opzoeken,
  want ik heb ronde A niet gelezen.
- Waarschijnlijke plekken van het verschil: Redridge, EPL, Booty Bay (#13 / #42) en Felwood.
- FOUT als ronde A dit heeft:
  - Redridge 26.41
  - Hyjal 198
  - een Zephras-id anders dan 2521
  - een EPL-waarde in het classic-kader
- OK: 1423 voor Light's Hope.
