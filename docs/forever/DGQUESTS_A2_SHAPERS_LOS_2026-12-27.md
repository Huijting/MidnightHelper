# Dungeonquests Forever, ronde A2: Shaper's Terrace, RFD, Uldaman, Maraudon, Krol'dok (27 dec 2026)

Client 1.60.1. Alle webpagina's opgehaald op 27 dec 2026. Niets uit Zygor gebruikt.
De gevers en coördinaten in `ForeverDungeonQuestsData.lua` komen uit Zygor-gidsen; die zijn hier niet als bewijs gebruikt, alleen om te zien welke quest-id's er al in staan.

**Merken.** M = GEMETEN (gezien in de genoemde bron), A = AFGELEID, ? = niet bewezen.
Bronnen: WH = wowhead.com/forever; TT = nether.wowhead.com tooltip; WM = warcraftmaps.com (bijgewerkt 3/4 dec, data 27 dec);
WT = warcrafttavern.com (geen datum); MT = method.gg; WW = warcraft.wiki.gg; FDB = foreverdb.net; WF = wowforever.gg;
TF = talentsforever.com (23 dec); DB = client-DB2 1.60.1.71542.
Let op: WM zegt op zijn dungeonpagina's dat de gegevens Classic-data (CMaNGOS) zijn en in Forever anders kunnen zijn. WF noemt Classic-referentiedata.

UiMaps (DB, M): 1412 Mulgore, 1416 Alterac Mountains, 1443 Desolace, 1449 Un'Goro, 1454 Orgrimmar, 1455 Ironforge, 1458 Undercity, 2482 Mount Hyjal, 2548 Riverglades, 2652 Shen'dralas.

## 1. The Shaper's Terrace (instance 3001, ingang UiMap 1449)

Alle zes: level 60, vereist level 55 (WW, M), geen klassebeperking (A), doel binnen de dungeon (M, WT/MT).
Volgens MT geen voorvereisten en WT/MT noemen geen vervolg (M "niet genoemd", geen bewijs dat er niets is).

| id | titel | kant | gever | plek (UiMap x,y) | doen (binnen) | beloning (item) |
|---|---|---|---|---|---|---|
| 95924 | Panic at the Digsite | A | Curator Thorius 8256 | 1455 71.4,16.4 (TT, M) | 6 Ravasaur Matriarch, 9 Ironhide Ravasaur, Venomridge (TT, M) | 279903, 279905 |
| 95925 | Mapping the Way Forward | A | Curator Thorius 8256 | idem | Cartographer's Kit (271770) op 5 plekken; niet deelbaar (WT) | ? |
| 95790 | Digestible Research | A | gescheurd veldjournaal aan het begin van de dungeon (WT); id van object/item ?. Inleveren: Thorius | in de dungeon; x,y ? | 15x item 271972; niet deelbaar (WT) | 279931, 279901 |
| 95928 | Crystalline Elements | H | Mayena Earthseeker, npc-id **?** | 1412 34.9,22.0 (WT); ander: 35.0,21.2 (Icy Veins via zoekresultaat) | items 271894, 271898, 271902, 271912 | 279904, 279906 |
| 97049 | Essence of Seeping Slimes | H | Chemist Fuely 10136 | 1458 47.5,73.0 (TT zone 1497 + WT, M) | 8x item 276235 | 279932, 279902 |
| 95926 | The Dark Crystal | H | Master Apothecary Faranell 2055 | 1458 48.5,69.6 (TT + WT, M) | item 271771 | 279908, 279910, 279912 |

Verwant, geen oppak-quest van de dungeon: 99020 en 99025 "Heart of Flesh, Heart of Stone" (TT, M: verzamel iets in Shaper's Terrace voor Loren Ravenlock 268044, 2482 68.5,47.6). Waarschijnlijk klasse-setquests (A). Kant, level en hoe je ze krijgt: ?.
WM noemt op zijn dungeonpagina alleen de 3 Horde-quests; die lijst is dus onvolledig.

## 2. Razorfen Downs

| id | titel | kant | min/lvl | gever | plek | vorig/volgend | waar |
|---|---|---|---|---|---|---|---|
| 96773 | The Coldbringer's Eye | A | 34/41 (FDB, WM) | Archmage Lan'dalock, npc-id **?**; ook inleveren | 1416 15.3,73.9 (FDB, WF, WM, M) | geen genoemd (?) | binnen: oog achter Amnennar (WF); item 276916 (WH) |
| 97196 | The Coldbringer's Eye | H | 34/41 (WF, WM) | Sutara Plainstalker, npc-id **?** | 1412 34.5,22.9 (WF 34.56,23; WM 34.4,22.8) | geen genoemd (?) | binnen (A, zelfde als 96773) |
| 93604 | Agamaggan's Blood (**nieuw, ontbreekt in RFD-blok**) | beide (WM) | 35/45 (WM) | Kog'thug the Brave, npc-id ? | 2652 72.4,31.4 (WM) | vorig 93601 (WH reeks, M) | RFD (WM) |

- 96773 beloning (WH/FDB): 300 rep Kirin Tor, 150 Stormwind, 55s.
- Niet toewijzen: npc 31439 op dezelfde plek heet in TT "Archmage Timear", niet Lan'dalock.
- Overige RFD-quests in WM (6626, 6522, 3341, 3636, 3523, 3525) staan al in ons blok. WT noemt 96773/97196/93604 niet (loopt achter).

## 3. Uldaman

| id | titel | kant | min/lvl | gever = inleveren | plek | vorig/volgend | waar |
|---|---|---|---|---|---|---|---|
| 1360 | Reclaimed Treasures | A (WM, WT) | 33/43 (WM, TT) | Krom Stoutarm 6294 (WH, M) | 1455 74.5,9.4 (TT zone 1537 + WM 74.2,9.4, M) | geen op WH (reeks leeg, M) | binnen: kist aan het eind van North Common Hall, item 8027 (WH) |

- Geen voorketen gevonden (WH geen reeks, WT "None stated"). Beloning: 100 rep Ironforge.

Andere quests in WM's Uldaman-lijst die **niet** in ons ULDA-blok staan (WM = Classic-data, dus in Forever nog te bevestigen):

| id | titel | kant | gever / plek | soort |
|---|---|---|---|---|
| 3375 | Replacement Phial | A | Talvash del Kissel, 1455 36.4,3.6 | keten rond de ketting |
| 1192 | Indurium Ore | ? | Pozzik, Thousand Needles 80.2,75.9 (42/29) | voorwerp uit Uldaman |
| 1956 | Power in Uldaman | Mage (beide, A) | Tabetha, Dustwallow 46.1,57.1 (lvl 40) | klassequest |
| 1106, 1108, 1137, 1190, 1194 | Martek the Exiled / Indurium / News for Fizzle / Keeping Pace / Rizzle's Schematics | ? | niet opgehaald | aanloop/vervolg (A) |
| 1953, 1954, 1955 | Return to the Marsh / The Infernal Orb / The Exorcism | Mage (A) | niet opgehaald | mage-keten rond 1956 (A) |

WT (Forever-gids) noemt geen quest die duidelijk buiten ons blok valt, behalve 1360 zelf.

## 4. Maraudon

### Aanloop in Shen'dralas
Shen'dralas is een **eigen kaart, UiMap 2652** (DB: gebied 16651, M), niet 1443. De plekken hieronder liggen buiten de rand van de Desolace-kaart (A, omgerekend uit DB UiMapAssignment).

| stap | id | titel | kant | min/lvl | gever -> inleveren (2652) | moet het eerst? |
|---|---|---|---|---|---|---|
| 1 | 93594 | Word of the Woods | beide (WM) | 35/43 (WM, WW) | Mithera 254578 53.0,75.8 (TT 53.2,75.8, M) -> Woodwyrd 254674 69.4,71.8 | **ja** (WH reeks, WW, WT, WM, FDB) |
| 2 | 93404 | Rot and Regret | beide/neutraal | 35/49 (WM, WW, TT) | Woodwyrd -> Woodwyrd | dit is de dungeonquest |
| 3 (vervolg) | 93601 | Passing the Blame | beide (WM) | 35/45 | Woodwyrd -> Kog'thug the Brave 72.2,31.4 | vereist 93404 (WM, WH reeks) |
| 4 (vervolg) | 93604 | Agamaggan's Blood | beide (WM) | 35/45 | Kog'thug | zie RFD |

- 93404 doen: in Maraudon een Vial of Earth Song Water (258296) halen en de "Woodwyrd" doven (WM, WT, WH). Welke plek het water precies is, verschilt per gids: ?. Beloning: 272186 Overgrown Cuffs of 272187 Thornplated Cord.
- WW noemt na 93604 nog "Not on Squealing Terms" en "Forlorn Necklace" (utils.im: 93606).

**Niet bewezen als voorvereiste (alleen "in de buurt"):**

| id | titel | wat bronnen zeggen |
|---|---|---|
| 93341 | Forlorn Gardens (Mithera) | WW en TF zetten hem vóór 93594. WH's reeks begint bij 93594 en WM noemt geen eis. WM zegt: kant Horde. Als dat klopt, kan hij een Alliance-speler niet blokkeren (A) |
| 93362 | What They've Done to My Peonies (Mithera) | zijtak in WW; WM: geen eis, geen vervolg |
| 92914 t/m 96060, o.a. 93394 Meeting the Magister | Shen'dralas-verhaal | TF: Mithera gaat pas open na "Meeting the Magister". utils.im zet 17 stappen op een rij maar markeert geen enkele als verplicht. Eén bron, niet bevestigd |

Advies voor de addon (A): toon 93594 -> 93404 als keten. Zeg bij de rest hoogstens "Mithera verschijnt mogelijk pas later in het Shen'dralas-verhaal", en dat pas na een test in het spel.

### Ontbreekt nog in het MARA-blok
| id | titel | kant | min/lvl | gever | plek |
|---|---|---|---|---|---|
| 93404 | Rot and Regret | beide | 35/49 | Woodwyrd 254674 | 2652 69.4,71.8 |
| 96776 | An'she's Radiance | H | 43/51 (WM) | Olana Brighthoof, npc-id ? | 1412 32.6,24.2 (WM); WT: Skywatcher Plateau |

De andere 11 quests van WM's lijst (7028 t/m 7070) staan al in het blok. WT noemt dezelfde set.

## 5. Krol'dok en de shaman-quest

### 94982 Eye of Mugg
| veld | waarde | merk |
|---|---|---|
| kant / level | Alliance; lvl 45, vereist 40 | M (TT, WW) |
| gever en inleveren | Demar Brant, npc 257558 | naam bij npc-id: M (TT); quest bij Brant: M (WW, WT, MT 20 nov) |
| plek | 2548 66.6,81.0, Farholde Keep | M (TT 66.5,80.9; WW; WT) |
| doel | binnen Krol'dok Stronghold, item 267086 | M (TT, WH) |
| vorig | na "Bring Me His Head" (gidsen); quest-id ? | gids, niet WH |

De notitie in onze docs (Demar Brant) klopt. Horde-tegenhanger 94968: Krom'rosh, 2548 59.4,45.6 (WW, M).

### 95753 Challenge of the Desert Wolf
| veld | waarde | merk |
|---|---|---|
| klasse | Shaman | M (WW, WM, FDB-achtige sites) |
| kant | **bronnen oneens**: Alliance (WM, TF) tegen beide (stillsixty, forever-xp) | ? |
| level | lvl 45, vereist 37 | M (WH XP-link, WW, WM, TF, stillsixty) |
| gever | object/npc "Odd Totem" (WM: 222856), Tanaris 1446 43.0,41.2 | M (WM, TF, forever-xp) |
| inleveren | tweede Odd Totem (WM: 222857), 1446 45.6,37.8 | M (WM, TF) |
| doen | bij de eerste totem starten en vóór de tijd om is langs het grote skelet naar de tweede rennen; te ver afdwalen = mislukt | doel M (TT, WH); afdwalen M (WM, TF) |
| vorig | 95751 Odd Totems (WH reeks deel 1, WW) | M; WM en TF noemen geen vorige |
| volgend | geen | M (WH reeks eindigt hier, WW) |
| beloning | 1950 XP en 30 zilver; **geen spell en geen item** | M (WM, TF, WW, stillsixty) |

- Rune of Rolling Thunder en de kist bij de totems zijn Season of Discovery (WW). Niet voor Forever gebruiken.
- 95751: WW geeft lvl 50 / vereist 45, hoger dan het vervolg (lvl 45 / 37). Dat past slecht in een keten; in het spel nakijken of 95751 echt vooraf nodig is.

## Niet kunnen controleren
- npc-id's van Lan'dalock, Sutara Plainstalker, Mayena Earthseeker, Kog'thug, Olana Brighthoof; object/item-id van het veldjournaal (95790).
- De Wowhead-gidsen van RFD (21 nov) en Shaper's (1 dec): de tekst was niet leesbaar. Icy Veins, Mobalytics en wow-forever.gg gaven 403.
- Niets is in het spel gemeten.

## Hoe volledig
| lijst | schatting | waarom |
|---|---|---|
| Shaper's Terrace | redelijk tot goed (6 quests) | WT en MT geven dezelfde zes, 3 per kant; WM mist Alliance; klassequests (99020/99025) niet uitgezocht |
| Razorfen Downs | redelijk | WM + onze lijst; alleen 96773/97196/93604 nieuw gevonden; WT loopt achter, dus niet onafhankelijk voor nieuwe quests |
| Uldaman | redelijk voor 1360, **onzeker** voor de rest | extra's komen uit Classic-data (WM) |
| Maraudon | redelijk goed | WM en WT komen overeen; directe keten door meerdere bronnen; wat Mithera opent is niet bewezen |
| Krol'dok / 95753 | 94982 goed; 95753 goed op kant na | zie boven |
