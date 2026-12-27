# Dungeon quests round B2: Shaper's Terrace, RFD, Uldaman, Maraudon, Krol'dok, Shaman 95753

Round B, blind, 27 Dec 2026, WoW Forever 1.60.1. The round A file was not read. No Zygor source was opened.
`docs/` was NOT read either (agent rule), so nothing here has been compared with our own earlier notes; only the data
file `Modules/ForeverDungeonQuestsData.lua` was read, for the "missing from our block" checks.

## How to read the marks

- **M** = MEASURED: I saw it in the named source. **I** = INFERRED: reasoned by me. **not proven** = no source found.
- Source codes:

| Code | Source | Date |
|---|---|---|
| TT | Wowhead Forever tooltip JSON `nether.wowhead.com/forever/tooltip/{quest,npc,item,object}/<id>` | read 27 Dec 2026 |
| TAV | Warcraft Tavern Forever quest guides (Val Hull: Shaper's, Krol'dok; Luxrah: Maraudon, RFD, Uldaman) | "2026", no day |
| MET | Method Forever guides (Jurdi) | Shaper's 29 Nov, RFD/Uldaman/Krol'dok 19 Nov, Maraudon 15 Dec 2026 |
| WGG | wow.gg The Shaper's Terrace guide (Fouren) | 26 Nov 2026 |
| FDB | foreverdb.net (client data + player addon sightings; some parts are Classic reference data) | undated |
| FQL | foreverquestlog.com (client build 1.60.1.70938) | 11 Nov 2026 |
| WIKI | warcraft.wiki.gg quest pages, Patch 1.60.1 | read 27 Dec 2026 |
| CLICK | The Click, OliverC (cites Blizzard hotfix notes 17-19 Nov) | 20 Nov 2026 |
| GF | Gfinity RFD guide (Alexandria Lopez) | 17 Nov 2026 |
| WFG | wowforever.gg | undated |
| WCM | warcraftmaps.com (build 1.60.1.71427) | 3 Dec 2026 |
| TF | talentsforever.com (says checked in game) | 23 Dec 2026 |
| IV | Icy Veins, search snippet only (site blocks reading) | not known |

- **Coordinates**: TT gives an AreaTable zone id, not a UiMap id. Conversion to UiMap: 1416 Alterac (FDB), 1412 Mulgore
  (WFG), 1446 Tanaris (WCM), 2652 Shen'dralas (FDB), 1413 Barrens (FDB) = M. 1455 Ironforge, 1458 Undercity,
  2548 Riverglades, 1418 Badlands, 1449 Un'Goro = taken from our own data file, so I.
- "Quest level" = TT. "Min level" = guides/databases; the tooltip does not show it.

---

## 1. The Shaper's Terrace (map 3001): 6 quests, 3 Alliance + 3 Horde

All six: quest level 60 (M, TT), min level 55 (M, TAV/MET/FDB), no class named anywhere, no previous or next quest
(M, MET says no chains; FDB and WIKI list none). All objectives are INSIDE the dungeon (M, TAV/MET/WGG).

| id | Title | Side | Giver | Place | Objective | Marks |
|---|---|---|---|---|---|---|
| 95925 | Mapping the Way Forward | Alliance | Curator Thorius, npc 8256 | Hall of Explorers, Ironforge 1455: 71.4, 16.0 to 16.6 (patrols) | Map 5 landmarks: Pillar of Assimilation, Achromatic Crystal, Western Gates, Regrowth Vestibule, Unearthed Stone Watcher. Uses item 271770 | giver + coords M (TT npc, TAV 71.4,16.0; FDB 71.9,16.4) |
| 95924 | Panic at the Digsite | Alliance | Curator Thorius, npc 8256 | same | Kill 6 Ravasaur Matriarch, 9 Ironhide Ravasaur | M (TT, TAV) |
| 95790 | Digestible Research | Alliance | **Torn Field Journal** (object or item; **id not proven**) | INSIDE the dungeon, near the start: jump from the first balcony into the pool, journal at the abandoned camp on the shore | 15 Partially Digested Journal Page (item 271972) from ravasaurs. Turn in: Curator Thorius 8256 | pickup M (TAV, MET, WGG, IV snippet); turn-in M (TAV, FDB, WIKI) |
| 95928 | Crystalline Elements | Horde | Mayena Earthseeker, npc 263445 | Skywatcher Plateau, Mulgore 1412: 34.8, 22.0 | Moist, Charged, Noxious and Fiery Crystal (items 271912, 271898, 271902, 271894) | M (TT npc; TAV 34.9,22.0; FDB 34.9,22.1) |
| 97049 | Essence of Seeping Slimes | Horde | Chemist Fuely, npc 10136 | Apothecarium, Undercity 1458: 47.6, 73.0 | 8 Seeping Slime Essence (item 276235) | M (TT npc; TAV/FDB 47.5,73.0) |
| 95926 | The Dark Crystal | Horde | Master Apothecary Faranell, npc 2055 | Apothecarium, Undercity 1458: 48.4 to 48.6, 69.4 to 69.6 | Drained Crystal Fragment (item 271771) by the Achromatic Crystal (object 644381) | M (TT npc; TAV 48.5,69.6; FDB 48.7,69.4) |

- Lead-up quests outside: none found. Follow-ups: none found.
- WGG prints Curator Thorius as giver of 95790 but in the same entry says it is picked up from a journal at the start of
  the dungeon. WIKI prints start "Automatic". Neither gives an id. FDB: pickup not recorded.
- Entrance: Un'Goro Crater, 53, 7 (M, WGG only), north edge, east of Marshal's Refuge; MET describes the same path in words.
- **Open doubt, possible 7th quest:** item 285951 "Direhorn Matriarch's Heart" is a Quest Item dropped by the Direhorn
  Matriarch, 0.31% (M, TT). No source names a quest for it. Not proven either way.

**Completeness: high for normal pick-up quests.** Four separate lists agree on the same six (TAV, MET, WGG, FDB dungeon page), and the IV
snippet says 3 + 3. Tooltip scans 95780-95800, 95915-95935, 97040-97060 gave no other Shaper's quest (known ids did
answer in the same runs). FQL shows only 95928, so FQL is not complete here.

---

## 2. Razorfen Downs

### Inside the dungeon

| id | Title | Side | Quest / min level | Giver = turn-in | Place | Objective | Marks |
|---|---|---|---|---|---|---|---|
| 96773 | The Coldbringer's Eye | Alliance | 41 / 34 | Archmage Lan'dalock, npc 20735 | Dalaran, Alterac Mountains 1416: 15.4, 73.8 | Item 276916 inside RFD: the blue orb behind where Amnennar the Coldbringer stands. Not a boss drop | level M (TT; min MET, GF, FDB); npc + coords M (TT; FDB 15.4,73.9); objective M (GF, WFG) |
| 97196 | The Coldbringer's Eye | Horde | 41 / 34 | Sutara Plainstalker, npc 264078 | Skywatcher Plateau, Mulgore 1412: 34.4 to 34.6, 22.8 | same item 276916 | level M (TT; min MET, FQL, WFG, FDB); npc + coords M (TT; FQL 34.6,23.0; WFG 34.56,23.00; FDB 34.5,22.9) |

No class named; no previous or next quest listed for either (M, FDB/FQL list none).

### Other new Forever quest that names this dungeon, but is done OUTSIDE

| id | Title | Side | Quest / min level | Giver = turn-in | Place | Prev / next | Objective |
|---|---|---|---|---|---|---|---|
| 93604 | Agamaggan's Blood | both | 45 / 35 | Kog'thug the Brave, npc 253527 | Bristleback Retreat, Shen'dralas 2652: 72.4 to 72.6, 31.4 to 31.6 | 93601 / 93606 | Virulent Blood of Agamaggan from a cauldron at The Barrens 1413: 49.1, 93.3 |

- Marks: levels M (TT; WIKI, FDB, CLICK); npc + giver coords M (TT; FDB 72.6,31.4; FQL/CLICK 72.7,31.2); cauldron coords
  M (CLICK 49.1,93.3; FDB 49.2,93.3).
- CLICK reports the hotfix of 17 Nov 2026: objective moved outside the instance and the "dungeon quest" label removed. The
  spot is in the elite area above the portal, up a ramp on the right when you look away from the entrance. I did not read the Blizzard
  post itself.

**Missing from our RFD block: 96773, 97196.** 93604 only if we also want outdoor quests.
**Completeness: high.** FQL (9) and FDB (10) agree with our 7 plus these; TAV (6) misses all three new ones.

---

## 3. Uldaman

### 1360

| Field | Value | Mark |
|---|---|---|
| id, title, side | 1360 Reclaimed Treasures, Alliance | M (TT, TAV, MET, FQL, FDB) |
| Quest / min level | 43 / 33 | M (TT / TAV, MET, FQL, FDB) |
| Giver = turn-in | Krom Stoutarm, npc 6294 | M (TT npc, FDB) |
| Place | Hall of Explorers, Ironforge 1455: 74.4 to 74.6, 9.4 to 11.0 | M (TT npc) |
| Objective | Krom Stoutarm's Treasure (item 8027), chest at the end of the North Common Hall | M (TAV) |
| Where | Uldaman cave, but just OUTSIDE the instance portal | M (TAV); chest at Badlands 1418 about 35.7, 23.5 (FDB, partly Classic data, so weak) |
| Previous / next | none | M that TAV, MET and FDB list none |
| Class | none named | M |

Horde twin with the same title: 2342, already in our block.

### Also missing from our ULDA block

| id | Title | Side | Level / min | Giver | Place | Objective | Prev / next | Note |
|---|---|---|---|---|---|---|---|---|
| 1956 | Power in Uldaman | both, **Mage only** | 40 / 35 | Tabetha, npc 6546 | Dustwallow Marsh (area 15; UiMap id not checked): 46, 57 (TT) | Obsidian Power Source from the Obsidian Sentinel, INSIDE | 1955 The Exorcism / 1957 Mana Surges | level + npc coords M (TT); class, chain and objective M (FDB, but partly Classic data) |
| 2361 | Restoring the Necklace | Alliance | 44 / 37 | Talvash del Kissel | Ironforge 1455: 36.1, 4.0 (FDB) | hand-in step only, no dungeon work | after 2204 | reward step (Talvash's Enhancing Necklace) |
| 3375 | Replacement Phial | Alliance | 42 / 37 | Talvash del Kissel | Ironforge 1455: 36.0, 4.0 (FDB) | three bought items, OUTSIDE | after 2201 | only for players who lost the Phial of Scrying |

Only 1360 and 1956 are real gaps for a player; 2361 and 3375 are side steps.
**Completeness: high.** FQL (31) and FDB (30) were compared id by id; every other id is already in our block. All TAV (13)
and MET quests are in our block except 1360.

---

## 4. Maraudon

### Inside the dungeon

| id | Title | Side | Quest / min level | Giver = turn-in | Place | Objective | Marks |
|---|---|---|---|---|---|---|---|
| 93404 | Rot and Regret | both | 49 / 35 | Woodwyrd, npc 254674 | Forlorn Gardens, **Shen'dralas 2652**: 69.2 to 69.6, 71.4 to 71.8 | Vial of Earth Song Water (item 258296) filled at the geyser near Rotgrip, INSIDE Maraudon; then use it on Woodwyrd, outside | level M (TT; WIKI, FDB); npc + coords M (TT; FDB 69.5,71.9; FQL 69.7,71.8) |
| 96776 | An'she's Radiance | Horde | 51 / 43 | Olana Brighthoof, npc 268557 | Skywatcher Plateau, Mulgore 1412: 32.6, 24.0 | Item 277140 from the Shard of Pure Light (object 660652) behind Landslide, INSIDE | level + npc M (TT; min TAV, MET, FQL, FDB; FDB 32.7,24.1); no previous quest listed |

### Lead-up to 93404 (all OUTSIDE, all both factions, min level 35)

The quest text says "Shen'dralas in the Desolace", but Shen'dralas is its own Forever zone (map 2652) next to Desolace.
These quests are not on the Desolace map (1443).

| Step | id | Title | Quest level | Giver -> turn-in | Coordinates on 2652 | Must it be done first? |
|---|---|---|---|---|---|---|
| 1 | 93394 | Meeting the Magister | 43 | Mordent Evenshade -> Magister Kirandis | 35.0,46.4 -> 47.4,76.2 | For step 2: listed as required by WIKI and FDB, but FDB took it from QuestieDB, no player confirmation. **Not proven** |
| 2 | 93341 | Forlorn Gardens | 43 | Mithera, npc 254578 (both) | 53.2, 75.8 (TT); object to examine 70.4, 79.8 | For step 3: same sources, same weakness; NOT in the Wowhead series box. **Not proven** |
| 3 | 93594 | Word of the Woods | 43 | Mithera 254578 -> Woodwyrd 254674 | 53.2,75.9 -> 69.5,71.9 | For 93404: **best proven link**: Wowhead series box, TAV names it as prerequisite, FDB seen in Forever by 11 players |
| 4 | **93404** | **Rot and Regret** | 49 | Woodwyrd 254674 | see above | |

- Step 1 has its own line before it (Strange Pylons, Fragments of the Pylons, Powering the Pylons, A Brief History Lesson; M WIKI/FDB). Not
  shown to be needed for 93404.
- 93362 "What They've Done to My Peonies" (Mithera, after 93341) is a side quest, not needed.
- Safe wording for players: "First do Word of the Woods (Mithera)". A hard server lock was not tested for any step.

### Follow-ups after 93404 (OUTSIDE)

93601 Passing the Blame (L45, Woodwyrd -> Kog'thug the Brave; link seen by 6 players in FDB) -> 93604 Agamaggan's Blood
(L45, see part 2) -> 93606 Not on Squealing Terms (L45) -> 93609 Forlorn Necklace (L45, ends at Mithera).

**Missing from our MARA block: exactly 93404 and 96776.**
**Completeness: high.** FDB (14) and FQL (16) compared id by id; what is left over is unrelated (771 Rite of Vision; AQ
war-effort 8505, 8506, 8582, 8583). FQL itself lacks 93404.

---

## 5a. Krol'dok Stronghold: 94982 Eye of Mugg

| Field | Value | Mark |
|---|---|---|
| Side, quest / min level | Alliance, 45 / 40 | M (TT / TAV, MET, FDB) |
| Giver = turn-in | **Demar Brant, npc 257558** (Knight Commander) | M (TAV, FDB) |
| Place | Farholde Keep, Riverglades 2548: 66.4 to 66.6, 80.8 to 81.0 | M (TT npc; FDB 66.6,81.0; TAV 66.7,81.0) |
| Previous | 94891 News to Farholde, before that 94890 Bring Me His Head | M (TAV only); hard lock not proven |
| Next | none listed | M |
| Objective | Eye of Mugg (item 267086), dropped by Overlord Mugg (npc 258968), INSIDE | M (TT item, FDB) |

Our data file has `inside = true` and no giver for 94982. The giver stands OUTSIDE; only the objective is inside.

Side finds, same dungeon (not asked, not fully worked out): 94980 Krol'dok Moulding (Alliance) = item 267138 dropped by Tunk
(npc 259256) inside, turn in Alphonse Dumas (npc 259250, 64.4, 82), next 94981 Key Ingredients (L41). Horde twin 94973 = item 267137, turn in
Kreza Darkthorn (npc 256657, 59.9, 45.9), next 94974 Key Ingredients. Not in our block: 94891, 94974, 94981, and the escort pair 94969 / 95056 "Krol'dok No More!"
(L42; giver not known, 95056 still holds placeholder text, in no guide).

## 5b. Shaman: 95753 Challenge of the Desert Wolf

| Field | Value | Mark |
|---|---|---|
| Class | Shaman only | M (WIKI, WCM, TF); FDB and FQL show no class |
| Quest / min level | 45 / 37 | M (TT / WIKI, WCM, TF, FDB) |
| Giver | **Odd Totem, npc 222856**, Tanaris 1446: 43.0, 41.2 | M (TT npc; FDB 43.0,41.3) |
| Turn-in | second **Odd Totem, npc 222857**, Tanaris 1446: 45.6 to 45.8, 37.4 to 37.6 | M (TT npc; FDB 45.7,37.7) |
| To do | Reach the other totem, at the far end of the huge skeleton, before the timer runs out | M (TT) |
| Fails when | you go too far from the skeleton | M (WCM, TF). "Getting hit fails it" is one player report: not proven |
| Timer length | not found | not proven |
| Reward | 1,950 XP and 30 silver. **No spell, no item** | M (WIKI, WCM, TF, FDB) |
| Next | none | M |
| Previous | Wowhead series box puts 95751 "Odd Totems" before it | link M, **prerequisite not proven**: 95751 is higher (L50 / min 45, WIKI) than 95753, WCM and TF list no earlier quest, FDB has no sighting of 95751 |
| Side | **sources disagree**: WIKI, foreverchanges, forevercampfire, FQL say both; WCM, TF say Alliance only | not settled |

The "Rune of Rolling Thunder" reward found on older pages belongs to Season of Discovery, not Forever.

---

## Summary: ids missing from `ForeverDungeonQuestsData.lua`

| Dungeon | Real gaps | Optional |
|---|---|---|
| Shaper's Terrace | 95925, 95924, 95790, 95928, 97049, 95926 (no block yet) | |
| RFD | 96773, 97196 | 93604 (outside since 17 Nov) |
| Uldaman | 1360, 1956 (Mage) | 2361, 3375 |
| Maraudon | 93404, 96776 | lead-up 93594 (and 93341, 93394) |
| Krol'dok | giver for 94982 | 94891, 94974, 94981, 94969, 95056 |

## Not checked or not proven

1. Id of the Torn Field Journal (95790). Item scan 271960-271985 and object scan 644375-644395 did not show it (271972 and
   644381 did answer in the same runs). The client can settle it: target or loot it in the dungeon.
2. Whether Direhorn Matriarch's Heart (285951) belongs to a quest.
3. Hard server lock on any chain step; only "listed as" or "seen as" links exist. Needs a character without Word of the Woods.
4. Side, timer length and real prerequisite of 95753.
5. Wowhead quest pages came through WebFetch only as a summary: the series box (title order) was visible there, the
   start/end npc and "requires" fields were not. All other Wowhead facts come from its tooltip JSON. Icy Veins, Mobalytics,
   Metaforge and Destructoid block reading; at most a search snippet was used.
6. Min levels come from guides and databases that may share one source, so their agreement is not fully independent.
7. Nothing was tested in game.
