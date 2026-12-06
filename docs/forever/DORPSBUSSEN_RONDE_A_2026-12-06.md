# Dorpsbussen (mailboxes buiten de steden), ronde A, 6 dec 2026

Ronde A (mh-research-a, Sonnet). Alleen feiten. Client WoW Forever 1.60.1, builds 71139 en 71309.
Geen .lua aangeraakt. Ronde B moet dit nog onafhankelijk nameten.

## Bronnen en regels

- Bron 1 = Zygor Forever `ZGV._MailboxData`, bestand `E:\World of Warcraft\_forever_\Interface\AddOns\ZygorGuidesViewerForever\Data-Forever\NPCData.lua` regels 2878-2932 (GEMETEN 6 dec 2026). Rij = `side|uiMap|x|y`. De zijde (A/H/B) komt uit de Zygor-vlag.
- Bron 2 = Wowhead Forever objecttooltips `nether.wowhead.com/forever/tooltip/object/<id>`, gescand met `tools/gamedata.py`-cache (GEMETEN 6 dec 2026). Geeft Wowhead-zone-id en spelerposities (clusters). De uiMap uit de Wowhead-zone is AFGELEID uit het dorp.
- Bron 3 = wowfdb.com zonekaartpagina's, tabel "Services", rijen `Mailbox | Mailbox | x, y` (GEMETEN 6 dec 2026, build staat in elke rij: 71139 of 71309). wowfdb geeft GEEN zijde voor een mailbox.
- HandyNotes_MapNotes is niet gebruikt als waarde.
- Live = minstens 2 bronnen binnen 0,7 (pins) of 2,0 (Wowhead-cluster). Eén bron staat apart als ONE SOURCE.
- Alle coordinaten zijn uiMap-zonecoordinaten 0-100.
- Zijde: waar een Zygor-rij bestaat is de zijde GEMETEN (Zygor-vlag). Overal anders is de zijde AFGELEID uit het dorp (dorpsfractie).
- uiMap-id: voor de Zygor-rijen GEMETEN (staat in de rij). Voor boxen zonder Zygor-rij (Light's Hope, Hyjal, Dalaran, Zephras Isle) AFGELEID uit de standaard retail-kaart-id's, niet gemeten in Forever.
- Overgeslagen (al in MH): Stormwind, Ironforge, Darnassus, Orgrimmar, Thunder Bluff, Undercity, Gadgetzan, Everlook. wowfdb Tanaris (71309) en Winterspring (71309) tonen elk maar 1 mailbox, precies Gadgetzan 52.3,27.8 en Everlook 61.3,38.6. Dus geen buitenposten daar. (GEMETEN)

## Tabel 1: dorpsbussen met 2+ bronnen (LIVE), 38 boxen

Kolommen: dorp | zone | uiMap | x | y | zijde | bronnen met waarden | eens | GEMETEN/AFGELEID.
x,y is de wowfdb-waarde (op 1 decimaal), tenzij anders gezegd.

| # | Dorp | Zone | uiMap | x | y | Zijde | Bronnen (waarden) | Eens | Status |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Sentinel Hill | Westfall | 1436 | 53.1 | 53.3 | A | Zygor A 53.1,53.33; wowfdb 53.1,53.3 (71139) | ja | GEMETEN (zijde uit Zygor) |
| 2 | Dolanaar | Teldrassil | 1438 | 56.1 | 58.4 | A | Zygor A 56.11,58.42; Wowhead 142109 56.0-56.1,58.2-58.6; wowfdb 56.1,58.4 (71309) | ja | GEMETEN |
| 3 | Razor Hill | Durotar | 1411 | 51.9 | 42.1 | H | Zygor H 51.9,42.15; Wowhead 143981 51.8-52.0,42.0-42.5; wowfdb 51.9,42.1 (71309) | ja | GEMETEN |
| 4 | Bloodhoof Village | Mulgore | 1412 | 46.2 | 63.5 | H | Zygor H 46.24,63.50; Wowhead 143984 46.2-46.5,63.4-63.6; wowfdb 46.2,63.5 (71139) | ja | GEMETEN |
| 5 | Goldshire | Elwynn | 1429 | 42.9 | 65.5 | A | Zygor A 42.91,65.51; Wowhead 142075 42.9-43.1,65.3-65.7; wowfdb 42.9,65.5 (71309) | ja | GEMETEN |
| 6 | Kharanos | Dun Morogh | 1426 | 47.0 | 52.6 | A | Zygor A 47.02,52.58; Wowhead 142102 46.9-47.0,52.4-52.5; wowfdb 47.0,52.6 (71139) | ja | GEMETEN |
| 7 | Brill | Tirisfal | 1420 | 61.5 | 53.1 | H | Zygor H 61.49,53.07; Wowhead 143990 61.4-61.6,52.9-53.5; wowfdb 61.5,53.1 (71139) | ja | GEMETEN |
| 8 | The Sepulcher | Silverpine | 1421 | 43.4 | 41.5 | H | Zygor H 43.4,41.52; Wowhead 143989 43.3-43.5,41.3-41.5; wowfdb 43.4,41.5 (71139) | ja | GEMETEN |
| 9 | Southshore | Hillsbrad | 1424 | 50.4 | 58.7 | A | Zygor A 50.41,58.69; Wowhead 143987 50.3-50.6,58.4-58.6; wowfdb 50.4,58.7 (71309) | ja | GEMETEN |
| 10 | Tarren Mill | Hillsbrad | 1424 | 62.3 | 19.8 | H | Zygor H 62.37,19.7; Wowhead 143988 62.4-62.6,19.4-19.8; wowfdb 62.3,19.8 (71309) | ja | GEMETEN |
| 11 | Thelsamar | Loch Modan | 1432 | 34.8 | 47.7 | A | Zygor A 34.81,47.73; Wowhead 142103 34.4-35.0,47.4-47.8; wowfdb 34.8,47.7 (71309) | ja | GEMETEN |
| 12 | Hammerfall | Arathi Highlands | 1417 | 73.9 | 33.1 | H | Zygor H 73.85,33.1; wowfdb 73.9,33.1 (71309); geen Wowhead-object | ja | GEMETEN |
| 13 | Menethil Harbor | Wetlands | 1437 | 10.9 | 59.7 | A | Zygor A 10.85,59.72; Wowhead 142094 10.8,59.4-59.9; wowfdb 10.9,59.7 (71309) | ja | GEMETEN |
| 14 | Lakeshire | Redridge | 1433 | 21.3 | 46.5 | A | wowfdb 21.3,46.5 (71309); Wowhead 142093 21.4-21.6,46.0-46.8; Zygor A 26.41,46.5 wijkt af | wowfdb en Wowhead ja; Zygor NEE (x 5,1 te ver) | GEMETEN; zie "Afwijking" |
| 15 | Darkshire | Duskwood | 1431 | 73.7 | 46.1 | A | Zygor A 73.72,46.1; Wowhead 142089 73.4-74.0,45.4-46.7; wowfdb 73.7,46.1 (71309) | ja | GEMETEN |
| 16 | Booty Bay | Stranglethorn Vale | 1434 | 26.7 | 76.4 | both | Zygor B 26.7,76.36; wowfdb 26.7,76.4 (71309); geen Wowhead-coords | ja | GEMETEN (tweede bron gevonden) |
| 17 | Grom'gol Base Camp | Stranglethorn Vale | 1434 | 32.5 | 28.6 | H | Zygor H 32.51,28.65; wowfdb 32.5,28.6 (71309); geen Wowhead-coords | ja | GEMETEN |
| 18 | Stonard | Swamp of Sorrows | 1435 | 45.4 | 55.1 | H | Zygor H 45.44,55.13; Wowhead 157637 45.2-46.1,54.3-55.5; wowfdb 45.4,55.1 (71309) | ja | GEMETEN |
| 19 | Nethergarde Keep | Blasted Lands | 1419 | 64.1 | 19.2 | A | Zygor A 64.05,19.21; wowfdb 64.1,19.2 (71309); geen Wowhead-coords | ja | GEMETEN |
| 20 | Kargath | Badlands | 1418 | 3.8 | 47.3 | H | Zygor H 3.82,47.29; wowfdb 3.8,47.3 (71309); geen Wowhead-coords | ja | GEMETEN |
| 21 | Aerie Peak | The Hinterlands | 1425 | 14.0 | 45.7 | A | Zygor A 14.04,45.7; Wowhead 144011 14.1-14.3,45.3-45.9; wowfdb 14.0,45.7 (71139) | ja | GEMETEN |
| 22 | Revantusk Village | The Hinterlands | 1425 | 78.8 | 80.5 | H | Zygor H 78.84,80.5; Wowhead 179895 78.7-78.8,80.2-80.5; wowfdb 78.8,80.5 (71139) | ja | GEMETEN |
| 23 | Camp Taurajo | The Barrens | 1413 | 45.1 | 58.7 | H | Zygor H 45.07,58.67; wowfdb 45.1,58.7 (71309); geen Wowhead-object | ja | GEMETEN |
| 24 | Crossroads | The Barrens | 1413 | 52.0 | 30.4 | H | Zygor H 52.02,30.43; Wowhead 143982 52.0,30.4-30.5; wowfdb 52.0,30.4 (71309) | ja | GEMETEN |
| 25 | Ratchet | The Barrens | 1413 | 62.2 | 39.2 | both | Zygor B 62.16,39.18; Wowhead 144125 62.1,39.1; wowfdb 62.2,39.2 (71309) | ja | GEMETEN |
| 26 | Stonetalon Peak | Stonetalon Mountains | 1442 | 36.0 | 7.2 | A | Zygor A 36.01,7.2; Wowhead 181639 36.0-36.1,7.3-7.5; wowfdb 36.0,7.2 (71309) | ja | GEMETEN |
| 27 | Sun Rock Retreat | Stonetalon Mountains | 1442 | 48.0 | 61.1 | H | Zygor H 48.0,61.13; Wowhead 143983 47.8-48.0,60.9-61.5; wowfdb 48.0,61.1 (71309) | ja | GEMETEN |
| 28 | Astranaar | Ashenvale | 1440 | 36.3 | 50.2 | A | Zygor A 36.33,50.22; Wowhead 142117 36.2-36.5,50.1-50.5; wowfdb 36.3,50.2 (71309) | ja | GEMETEN |
| 29 | Splintertree Post | Ashenvale | 1440 | 73.6 | 60.9 | H | Zygor H 73.62,60.88; Wowhead 178864 73.4-73.6,60.9-61.0; wowfdb 73.6,60.9 (71309) | ja | GEMETEN |
| 30 | Auberdine | Darkshore | 1439 | 37.3 | 43.7 | A | Zygor A 37.32,43.73; Wowhead 142111 37.2-37.5,43.4-43.9; wowfdb 37.3,43.7 (71139) | ja | GEMETEN |
| 31 | Nijel's Point | Desolace | 1443 | 65.4 | 6.8 | A | Zygor A 65.43,6.8; Wowhead 176319 65.4-65.6,7.0-7.2; wowfdb 65.4,6.8 (71139) | ja | GEMETEN |
| 32 | Shadowprey Village | Desolace | 1443 | 24.8 | 68.8 | H | Zygor H 24.78,68.75; Wowhead 179896 24.9,68.9; wowfdb 24.8,68.8 (71139) | ja | GEMETEN |
| 33 | Feathermoon Stronghold | Feralas | 1444 | 31.3 | 43.8 | A | Zygor A 31.26,43.8; Wowhead 142119 31.2,43.7; wowfdb 31.3,43.8 (71309) | ja | GEMETEN |
| 34 | Camp Mojache | Feralas | 1444 | 74.9 | 44.0 | H | Zygor H 74.87,44.0; Wowhead 143986 74.9,43.9; wowfdb 74.9,44.0 (71309) | ja | GEMETEN |
| 35 | Theramore Isle | Dustwallow Marsh | 1445 | 66.0 | 45.3 | A | Zygor A 65.96,45.28; Wowhead 142095 65.9-66.0,45.4-45.6; wowfdb 66.0,45.3 (71309) | ja | GEMETEN |
| 36 | Freewind Post | Thousand Needles | 1441 | 45.9 | 51.1 | H | Zygor H 45.85,51.05; Wowhead 176324 46.0-46.1,51.2-51.5; wowfdb 45.9,51.1 (71139) | ja | GEMETEN |
| 37 | Cenarion Hold | Silithus | 1451 | 51.8 | 38.0 | both | Zygor B 51.74,37.96; Wowhead 180451 51.4-51.7,37.4-38.5; wowfdb 51.8,38.0 (71309) | ja | GEMETEN |
| 38 | Light's Hope Chapel | Eastern Plaguelands | 1423 (AFGELEID) | 71.2 | 48.9 | both (AFGELEID: Alliance- en Horde-vluchtmeester aanwezig) | wowfdb 71.2,48.9 (71139, Mailboxes (1)); Wowhead 181236 71.2,49.2; geen Zygor-rij | ja (0,3 uit elkaar) | coordinaten GEMETEN; uiMap en zijde AFGELEID |

Opmerking bij 1-37: uiMap staat in de Zygor-rij (GEMETEN). Rij 14 (Lakeshire) is de enige met een Zygor-rij die niet klopt.

## Tabel 2: ONE SOURCE (maar 1 bron, niet live), 21 punten

| # | Dorp | Zone | uiMap | x | y | Zijde | Bron | Eens | Status |
|---|---|---|---|---|---|---|---|---|---|
| A1 | Valanaar | Zephras Isle | 2521 | 58.2 | 76.5 | both (AFGELEID uit de stad) | wowfdb alleen (71139) | n.v.t. | ONE SOURCE; coordinaten GEMETEN, zijde AFGELEID. Staat al in MH als ONE SOURCE |
| A2 | Valanaar | Zephras Isle | 2521 | 62.3 | 73.8 | both (AFGELEID) | wowfdb alleen (71139) | n.v.t. | ONE SOURCE |
| B1 | Dalaran | Alterac Mountains | 1416 | 12.4 | 68.3 | A (AFGELEID: omliggende NPC's Alliance, bv. Teller Gee, Archmage Alvareaux) | wowfdb alleen (71139, Mailboxes (13)) | n.v.t. | ONE SOURCE |
| B2 | Dalaran | Alterac Mountains | 1416 | 12.7 | 52.7 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B3 | Dalaran | Alterac Mountains | 1416 | 13.2 | 64.1 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B4 | Dalaran | Alterac Mountains | 1416 | 14.3 | 66.9 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B5 | Dalaran | Alterac Mountains | 1416 | 15.1 | 69.5 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B6 | Dalaran | Alterac Mountains | 1416 | 15.3 | 63.2 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B7 | Dalaran | Alterac Mountains | 1416 | 17.9 | 71.4 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B8 | Dalaran | Alterac Mountains | 1416 | 18.1 | 64.5 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B9 | Dalaran | Alterac Mountains | 1416 | 18.5 | 61.5 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B10 | Dalaran | Alterac Mountains | 1416 | 19.0 | 66.5 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B11 | Dalaran | Alterac Mountains | 1416 | 19.2 | 73.7 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B12 | Dalaran | Alterac Mountains | 1416 | 20.7 | 64.5 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| B13 | Dalaran | Alterac Mountains | 1416 | 20.7 | 65.7 | A (AFGELEID) | wowfdb alleen | n.v.t. | ONE SOURCE |
| C1 | Bloodvenom Post | Felwood | 1448 | 34.82 | 52.95 | both (Zygor-vlag B, GEMETEN) | Zygor alleen; wowfdb Felwood (71309) heeft GEEN mailbox; geen Wowhead-object met coords | n.v.t. | ONE SOURCE |
| D1 | Zonder naam (noordwest-startdorp) | Zephras Isle | 2521 (AFGELEID, zelfde kaartpagina als Valanaar) | 43.3 | 44.2 | onbekend | wowfdb alleen (71139) | n.v.t. | ONE SOURCE; dorpsnaam NIET vastgesteld, niet verzonnen |
| E1 | Hana Lighthoof-plek | Mulgore | 1412 | 33.8 | 21.9 | H (AFGELEID, Horde-gebied) | wowfdb alleen (71139) | n.v.t. | ONE SOURCE; extra naast Bloodhoof; geen Zygor-rij |
| F1 | Booty Bay (tweede box) | Stranglethorn Vale | 1434 | 27.3 | 77.4 | both (AFGELEID uit het dorp) | wowfdb alleen (71309) | n.v.t. | ONE SOURCE; naast box 16 (26.7,76.4), 1,1 uit elkaar |
| G1 | Mount Hyjal, bij de Summit | Mount Hyjal | 198 (AFGELEID) | 69.0 | 47.6 | onbekend, waarschijnlijk A (AFGELEID: alle 7 dienstregels op de pagina zijn Alliance) | wowfdb alleen (71309, Mailboxes (2)) | n.v.t. | ONE SOURCE |
| G2 | Mount Hyjal, bij de Summit | Mount Hyjal | 198 (AFGELEID) | 70.8 | 49.8 | idem | wowfdb alleen (71309) | n.v.t. | ONE SOURCE |

Totaal tabel 2: 2 (Valanaar) + 13 (Dalaran) + 1 (Bloodvenom) + 1 (Zephras) + 1 (Mulgore) + 1 (Booty Bay extra) + 2 (Hyjal) = 21.

## Telling

- LIVE (2+ bronnen): 38 boxen (37 uit de Zygor-lijst plus Light's Hope uit wowfdb + Wowhead). Waarvan 1 met afwijkende Zygor-waarde (Redridge).
- ONE SOURCE: 21 punten (zie tabel 2). Per bron: 20 wowfdb-alleen, 1 Zygor-alleen (Bloodvenom Post).
- Totaal punten: 59.
- Zygor-rijen in totaal: 38 dorpsrijen. 37 daarvan bevestigd door wowfdb (en vaak Wowhead). 1 (Felwood Bloodvenom Post) niet bevestigd.
- Valanaar, Dalaran en Booty Bay hadden in de stadsdoc elk maar 1 bron. Booty Bay heeft nu een tweede bron (Zygor 26.7,76.36 en wowfdb 26.7,76.4). Valanaar en Dalaran blijven ONE SOURCE: Zygor heeft er geen rij en Wowhead heeft er geen coordinaten.

## Afwijkingen en openstaande punten

1. Redridge Lakeshire: Zygor 26.41,46.5 tegen wowfdb 21.3,46.5 en Wowhead 142093 21.4-21.6,46.0-46.8. x verschilt ongeveer 5,1, ver buiten 0,7. De box blijft live op wowfdb + Wowhead. Zygor wijkt af. Een kijkje in het spel (naar de bus in Lakeshire) is gewenst. (GEMETEN voor de waarden; "welke klopt" is AFGELEID: twee bronnen tegen een.)
2. Wowhead-object 143985 (zone 1638) is het Thunder Bluff-cluster. Het is NIET gebruikt voor Camp Taurajo. Camp Taurajo heeft geen Wowhead-object; zijn tweede bron is wowfdb.
3. Wowhead heeft geen mailbox-objecten met coordinaten bij Hammerfall, Sentinel Hill, Kargath, Nethergarde, Booty Bay, Grom'gol of Bloodvenom Post. Dat betekent alleen dat deze bron daar leeg is (stilte is geen afwezigheid). Hun tweede bron is wowfdb.
4. Wowhead-objecten zonder zone of coordinaten (ids 144126-144131, 144179, 171556, 171699, 171752, 173047, 173221, 177044): niet bruikbaar, niet getest in de wereld.
5. Dorp zonder mailbox op wowfdb (GEMETEN: de pagina toont geen mailbox; geen bewijs dat er in het spel echt geen staat): Zoram'gar (Ashenvale), Brackenwall Village (Dustwallow), Refuge Pointe (Arathi), Talonbranch Glade (Felwood), Talrendis Point en Valormok (Azshara), Marshal's Refuge (Un'Goro), Chillwind Camp (Western Plaguelands), Flame Crest en Morgan's Vigil (Burning Steppes), Thorium Point (Searing Gorge), Moonglade. Deadwind Pass (71139): geen mailbox en geen enkele dienst op de pagina. Ook geen Zygor-rij voor een van deze.
6. Mount Hyjal is nieuw op de wowfdb-pagina (build 71309, "twee raids openen 9 december 2026"). De twee mailboxen staan naast de Alliance-dienstregels rond 70,50. De uiMap 198 is AFGELEID (standaard retail-id), niet gemeten. Of de Hyjal-boxen voor Horde ook bruikbaar zijn is niet vastgesteld (de wowfdb-rij heeft geen zijde).
7. Valanaar: AreaTable 16638 onder Zephras Isle, uiMap 2521 volgens de stadsdoc van 17 nov 2026. De zijde "both" is AFGELEID uit de stad.
8. Dalaran: de stadsdoc noemde "13". Dit is nu bevestigd met de waarden hierboven (wowfdb Alterac Mountains, 71139, 6 dec 2026). Slaughter Hollow (47.9,34.2) is op wowfdb alleen een Place, geen mailbox.
9. Alle zones met wowfdb-pagina's zijn doorgenomen (ongeveer 47). Wat niet nagelopen is: zones die niet in de Zygor- of Wowhead-lijst voorkomen en geen wowfdb-pagina hebben.

## API: HasNewMail en UPDATE_PENDING_MAIL

| Claim | Status | Bron |
|---|---|---|
| Event `UPDATE_PENDING_MAIL` bestaat in de Forever-tak | GEMETEN | `MidnightHelper/tools/blizzard_events_snapshot.json`, tak "forever" (build 1.60.1 (71139), commit d9c22e32cb240afb82bb2ecefbb78ef935333f59, commit-datum 2026-11-25), regel 5337; snapshot opgehaald 2026-12-01 van Gethe/wow-ui-source. Ook in MailInfoDocumentation.lua (Forever-tak): `C_Mail`, event UpdatePendingMail = UPDATE_PENDING_MAIL |
| Event bestaat ook in live en ptr | GEMETEN | zelfde snapshot, regels 1688 (live, 12.1.5 (70961)) en 3512 (ptr) |
| Functie `HasNewMail()` bestaat in de Forever-client | AFGELEID (niet gemeten) | De snapshot heeft alleen events, geen functies. Directe fetches van Minimap.lua, MiniMapMailFrame.lua en MailDocumentation.lua uit de Forever-tak gaven CRAWL_NOT_FOUND. Een lege fetch bewijst niets. |
| `HasNewMail` is een oude globale functie die de retail Minimap.lua (10.0.0, Gethe/wow-ui-source) samen met `UPDATE_PENDING_MAIL` aanroept | GEMETEN (alleen de retail 10.0.0-bron) | Gethe/wow-ui-source, Minimap.lua, retail 10.0.0 |
| MH roept `HasNewMail` al aan met pcall en secret-check | GEMETEN | `MidnightHelper/Modules/ForeverVendors.lua`, regels ongeveer 800-822. Het commentaar zegt dat het minimap-envelopje dezelfde combinatie gebruikt. Dat is een bewering van MH, geen meting in de Forever-client. |
| `Details/luaserver.lua:5871` heeft `HasNewMail = function() return true end` | GEMETEN, maar GEEN bewijs | een stub in een addon, zegt niets over de client |

Controle voor Rob of ronde B: in de Forever-client `/run print(HasNewMail)` (een functie = bestaat; nil = bestaat niet) en `/run print(C_Mail and C_Mail.HasNewMail)`. De tweede is een gok op de naam en NIET gemeten.

## Wat niet gemeten is

- De uiMap-id's van Light's Hope (1423), Hyjal (198) en Zephras Isle zonder Zygor-rij: AFGELEID uit de standaard retail-kaart-id's. Op Forever te controleren met `C_Map.GetBestMapForUnit("player")` ter plekke.
- Alle zijden zonder Zygor-vlag: AFGELEID.
- Of elke wowfdb-box echt een bruikbare brievenbus is (een speler kan hem openen): niet in het spel gecontroleerd.
- Wowhead-posities zijn spelerposities rond de box, geen exacte objectcoordinaten (AFGELEID).
