# Dungeon quests, round B (blind): Alcaz Prison and Blackmaw Hold

WoW Forever, client build 1.60.1.71619. Checked 27 Dec 2026. Independent of round A; nothing under `docs/` was read, nothing from Zygor.

## How to read this

Every field is MEASURED (seen in the source named in the row or in the tables below) unless it carries a mark:
**(I)** = inferred, **(NP)** = not proven, **(T only)** = one guide says it, no second source.

| code | source | date |
|---|---|---|
| WH | Wowhead Forever: tooltip JSON (quest title, quest level, objective; npc zone + coordinates) and quest pages (series, reputation, rewards) | fetched 27 Dec 2026 |
| W | warcraft.wiki.gg, one page per quest (start/end npc, level, requires level, side, previous/next) | Alcaz pages edited 22 Nov - 9 Dec 2026; Blackmaw pages 23 Nov - 24 Dec 2026 |
| M | method.gg Alcaz Prison quest guide (Celz) | 29 Nov 2026 |
| T | warcrafttavern.com Forever quest guides for both dungeons (Val Hull) | undated, (c) 2026 |
| G | gfinityesports.com Blackmaw Hold quests (Alexandria Lopez) | 17 Nov 2026 |
| L | leprestore.com Titan Relics weekly (Graham Smith) | 16 Dec, updated 27 Dec 2026 |
| S | search-result snippets only (Icy Veins, Destructoid); the pages gave 403 | seen 27 Dec 2026 |
| DB2 | wago.tools tables UiMap, UiMapAssignment, AreaTable, build 1.60.1.71619 | 27 Dec 2026 |

- **Coordinates: all from the Wowhead Forever npc tooltip**, not from old Classic data. Exception: 96337 (an object; from W, T and M).
- **UiMap ids: all from DB2** (AreaTable id of the tooltip -> UiMapAssignment -> UiMap).
- **Quest level, title and objective: WH tooltip.** "53 (W)" = the WH tooltip shows no level there, the wiki does. "Req" (level needed to accept): W, unless marked.
- "Prev" = what W or the WH series table lists. Whether the first breadcrumb of a chain can be skipped is (NP).
- No class restriction is listed anywhere, except the two Undead Paladin quests in Blackmaw Hold.

---

## A. Alcaz Prison (map 2994; AreaTable 16620)

### A1. Alliance

| id | title | lvl / req | giver (npc) | UiMap x, y | hand in | prev -> next | where / what |
|---|---|---|---|---|---|---|---|
| **Lead-up, outside** | | | | | | | |
| 95194 | Our Man in Theramore | 53 (W) / 48 | Master Mathias Shaw 332 | 1453 Stormwind 78.4, 70.6 | Sully McCleary 260146, 1445 at 66.2, 45.0 | none -> 95196 | travel only |
| 95196 | Watch Yer Back | 53 (W) / 48 | Sully McCleary **260146** (first spot) | 1445 Dustwallow 66.2, 45.0 | Sully McCleary **260271** (second spot), 1445 at 63.4, 42.4 | 95194 -> 95198 | talk / follow |
| 95198 | The Return of the King? | 53 (W) / 48 | Sully McCleary 260271 | 1445 at 63.4, 42.4 | same | 95196 -> 95262 and 96381 | eavesdrop with the SI:7 Disguise Kit, Theramore Mage Tower |
| **Inside the dungeon** | | | | | | | |
| 95262 | The Secret Prison | 53 / 48 | Sully McCleary 260271 | 1445 at 63.4, 42.4 | the note inside (T: Perfumed Note, object 630604; W: completes by itself) | 95198 -> 95263 | INSIDE: explore, learn Varian Wrynn's fate (end of dungeon) |
| 96381 | A Bit of Wet Work | 53 / 48 | Sully McCleary 260271 | 1445 at 63.4, 42.4 | same | 95198 -> see doubt 1 | INSIDE: 15 Strashaz Soldier, 8 Strashaz Enchantress, Ca'zass's Head |
| 96772 | The Dragon's Journal | 53 / **46** | Archmage Lan'dalock 20735 | 1416 Alterac Mts (Dalaran) 15.4, 73.8 | same | none listed | INSIDE: Zarla's Journal (item 276890) from the last boss |
| **After the dungeon** | | | | | | | |
| 95263 | Somber News | 53 / 48 | the note inside (T: object 630604; W: automatic) | inside the dungeon | Sully McCleary 260271 | 95262 -> 95264 | report back |
| 95264 | Shaw Needs To Know | 53 (W) / 48 | Sully McCleary 260271 | 1445 at 63.4, 42.4 | Master Mathias Shaw 332, Stormwind | 95263 -> none | report back; choose 279833 / 279831 / 279474 |

### A2. Horde

| id | title | lvl / req | giver (npc) | UiMap x, y | hand in | prev -> next | where / what |
|---|---|---|---|---|---|---|---|
| **Lead-up, outside** | | | | | | | |
| 95283 | The Missing Kor'kron | 53 (W) / 48 | Eitrigg 3144 | 1454 Orgrimmar 34.2, 39.0 | Nazeer Bloodpike 4791, 1445 at 35.2, 30.6 | none -> 95284 | travel only |
| 95284 | The Elite of the Elite | 53 / 48 | Nazeer Bloodpike 4791 | 1445 Dustwallow 35.2, 30.6 (Brackenwall) | Sergeant Ulka 260383 | 95283 -> 95285 | travel only |
| 95285 | Right Place, Wrong Time | 53 (W) / 48 | Sergeant Ulka 260383 | 1445 at 70.2, 19.0 (Alcaz Island, outside) | same | 95284 -> 95309, 96332, 96334 | talk only |
| **Inside the dungeon** | | | | | | | |
| 95309 | No Orc Left Behind | 53 / 48 | Sergeant Ulka 260383 | 1445 at 70.2, 19.0 | Commander Folkar 260386, INSIDE | 95285 -> 95454 | INSIDE: find Folkar (T: kill Katerina the Cleaner to free him) |
| 96332 | A Little Payback | 53 / 48 | Sergeant Ulka 260383 | 1445 at 70.2, 19.0 | same | 95285 -> none | INSIDE: 15 Strashaz Soldier (255995), 8 Strashaz Enchantress (255373), Ca'zass's Head (273883) |
| 96334 | Blood Red Bandanas | 53 / 48 | Sergeant Ulka 260383 | 1445 at 70.2, 19.0 | **Eitrigg 3144, Orgrimmar** | 95285 -> none | INSIDE: 8 x item 274028 from human guards |
| 95454 | The Honor of the Kor'kron | 53 / 48 | Commander Folkar 260386 | inside the dungeon | the note inside (T) / Folkar (W): doubt 2 | 95309 -> 96369 | INSIDE: find Varian Wrynn, read the note |
| 96369 | Bad News for Folkar | 53 / 48 | the note inside (T) / Folkar (W): doubt 2 | inside the dungeon | Commander Folkar 260386, inside | 95454 -> 95483 | INSIDE: walk back to Folkar |
| **After the dungeon** | | | | | | | |
| 95483 | Thrall Needs to Know | 53 / 48 | Commander Folkar 260386 | inside the dungeon | Thrall 4949, 1454 Orgrimmar 32.0, 37.8 | 96369 -> none | report back; same three choices as 95264 |

### A3. Both factions (hidden chain, starts inside)

| id | title | side | lvl / req | giver (npc) | UiMap x, y | hand in | prev -> next | what |
|---|---|---|---|---|---|---|---|---|
| 96335 | The Man in the Iron Chains | both | 53 / 48 | Mason Connery 264770, in a cell in the last boss's room (T) | inside (no map data on WH) | same; since the 18 Dec 2026 hotfix also at the dungeon entrance (WH blue tracker, snippet) | doubt 3 -> 96337 | INSIDE: Ornate Shackle Key (274029) from The Questioner (256236). Accept it BEFORE killing him (T) |
| 96337 | More Valuable Than Gold | both | 53 / 48 | Mason Connery 264770 | inside / entrance | Connery's treasure (object 653847 WH; 611086 T), 1436 Westfall 43.4, 67.8 (M: 43.7, 67.8), Moonbrook inn, upper floor | 96335 -> State Secrets | outside: gives the Document Box (274041) |
| 96377 | State Secrets | Alliance | 53 (W) / 48 | Renzik "The Shiv" 6946 | 1453 Stormwind 78.4, 71.0 (W says 75.8, 60.2) | same | 96337 -> none | outside: hand over the Document Box |
| 96376 | State Secrets | Horde | 53 (W) / 48 | Nazgrel 3230 | 1454 Orgrimmar 32.4, 36.0 | same | 96337 -> none | same |
| 96379 | State Secrets | both | 53 (W) / 48 | Rix Xizzix 214954 | 1434 Stranglethorn (Booty Bay) 28.4, 75.8 | same | 96337 -> none | same; Steamwheedle reputation instead |

One Document Box, so one of the State Secrets versions (I). All three give the Fractured Insignia (279450).

### A4. What to fetch before you walk in

| side | must be in the log | first do | also inside |
|---|---|---|---|
| Alliance | 95262, 96381 (Sully, Dustwallow), 96772 (Dalaran) | 95194 -> 95196 -> 95198 | 96335 |
| Horde | 95309, 96332, 96334 (Ulka, Alcaz Island) | 95283 -> 95284 -> 95285 | 95454, 96369, 96335 |

---

## B. Blackmaw Hold (map 2974; AreaTable 16554)

### B1. Done inside the dungeon

| id | title | side | lvl / req | giver (npc) | UiMap x, y | hand in | prev | what |
|---|---|---|---|---|---|---|---|---|
| 92065 | Blackmaw Reclamation | both | 60 / 47 | Gatekeeper Rageroar 236573 | 1447 Azshara 42.2, 20.2 (Ursolan) | same | **86814** (chain B2) | Head of Varrox Bleakhoof (249692) |
| 92066 | The Twin Bears | both (T, G) | 55 / 47 (T, G; no W page) | Lorekeeper Nok 249853 | 1447 at 41.4, 20.0 | same (WH) | none listed; Timbermaw Hold Neutral (T, G) | Totem of Ursoc (249694), Totem of Ursol (249693) |
| 92069 | Claws That Rend, Tusks that Gore | both | 58 / 45 | Ogtinc 8405 | 1447 at 42.4, 42.6 | same | none listed | Claws of the Great Bear (249697; T: from Withermaw), Tusks of the Unbroken (249696; T: from Bonesnout the Unbroken) |
| 97327 | Blackmaw Pouches | both | 60 / 55 | Ekkal 235903 | 1447 at 42.0, 38.8 | same | none listed -> 96246 | 5 x Blackmaw Pouch (273050) |
| 96246 | Blackmaw Pouches (repeatable) | both | 60 / 55 | Ekkal 235903 | 1447 at 42.0, 38.8 | same | 97327 | the same 5 pouches, +100 Timbermaw |
| 92070 | A Lost Memento | both | 55 / 47 | **item 249698** Feathered Charm Necklace, drops inside | inside the dungeon | Unele 249855, 1447 at 43.0, 18.2 | none on W; Timbermaw Neutral (T only) | bring the necklace to its owner |
| 92067 | Feeding Time! | both (T, G) | 55 / 45 (T only) | Flesh-Eating Lasher 249717 (T; G is unsure) | inside (no map data on WH) | same (T) | none listed | Fel-Tainted Flesh (249695); repeatable (T, G) |
| 92344 | Get to the Roots of It | Alliance | 55 / 45 | Mathrengyl Bearwalker 4217 | 1457 Darnassus 35.2, 8.0 | same | 92345 | 10 x Nordrassil Root Cap (250773) |
| 92343 | Get to the Roots of It | Horde | 55 / 45 | Nara Wildmane 5770 | 1456 Thunder Bluff 75.6, 31.2 | same | 92346 | 10 x Nordrassil Root Cap (250773) |
| 97173 | Blackmaw Magic | Alliance | 59 / 52 | Archmage Timear 31439 | 1416 Alterac Mts (Dalaran) 15.4, 73.8 | same | none listed | Blackmaw Ritual Totem (276893); T: from Elder Shaman Bloodmane |
| 97198 | Blackmaw Magic | Horde | 59 / 52 | Muln Earthfury 259118 | 1412 Mulgore 33.4, 22.4 | same | none listed | same totem |
| 99187 | The Reliquary of Tyr | Horde, **Undead Paladin only (S)** | 58 / (NP) | Knight of Mourning 276110 | 1420 Tirisfal Glades 17.4, 67.4 | same (I) | 93030 | Reliquary of Tyr (286415), Elder Shaman Bloodmane (S) |
| 96088 | In Demand - Titan Relics | both | 60 / 60 | Pix Xizzix **227853** | 1434 Stranglethorn (Booty Bay) 28.4, 75.8 | same | none | weekly rotation. Mark of Xavius (272027) from Varrox Bleakhoof, **plus** Ysera's Tear (Sunken Temple) and Freya's Sigil (Shaper's Terrace) |

### B2. Lead-up, outside

| id | title | side | lvl / req | giver (npc) | UiMap x, y | hand in | next |
|---|---|---|---|---|---|---|---|
| 92345 | Beneath Nordrassil | Alliance | 55 / 45 | Commander Truesong 239822 | 1447 Azshara 11.8, 78.2 | Mathrengyl Bearwalker 4217, Darnassus | 92344 |
| 92346 | Beneath Nordrassil | Horde | 55 / 45 | Jediga 8587 | 1447 Azshara 22.4, 51.4 | Nara Wildmane 5770, Thunder Bluff | 92343 |
| 93030 | The Knight of Mourning | Horde, Undead Paladin only (S) | 58 / (NP) | Knight of Mourning 276110 | 1420 Tirisfal Glades 17.4, 67.4 | same (talk only) | 99187 |
| **Timbermaw chain to 92065** (both factions, all req 47) | | | | | | | |
| 86746 | The Legashi Threat | both | 53 / 47 | Ekkal 235903 | 1447 at 42.0, 38.8 | same | 86752 |
| 86752 | Report to Rageroar | both | 53 / 47 | Ekkal 235903 | 1447 at 42.0, 38.8 | Gatekeeper Rageroar 236573, 42.2, 20.2 | 86791 |
| 86791 | Missing Blackmaw Scouts | both | 53 / 47 | Gatekeeper Rageroar 236573 | 1447 at 42.2, 20.2 | Korsa 236770, 63.0, 21.4 | the three below |
| 86777 | Master Feardred | both | 53 / 47 | Korsa 236770 | 1447 at 63.0, 21.4 | same | 86797 |
| 86792 | Thinning Their Forces | both | 54 / 47 | Korsa 236770 | 1447 at 63.0, 21.4 | same | 86797 |
| 86796 | Later, Satyr | both | 54 / 47 | Graal 237007 (8 listed spots) | 1447 at 66.4, 14.4 (also 62.6, 17.8 to 65.0, 15.6) | Korsa 236770 | 86797 |
| 86797 | Return to Rageroar | both | 53 / 47 | Korsa 236770 | 1447 at 63.0, 21.4 | Gatekeeper Rageroar 236573 | 86798 |
| 86798 | Timbermaw Reinforcements | both | 55 / 47 | Gatekeeper Rageroar 236573 | 1447 at 42.2, 20.2 | Gorn One Eye 11555, Timbermaw Hold | 87346 |
| 87346 | Chieftain Bloodmaw | both | 55 / 47 | Gorn One Eye 11555 | 1448 Felwood 65.3, 2.1 (inside Timbermaw Hold) | same | 86814 |
| 86814 | Blackmaw Counter-Offensive (elite) | both | 55 / 47 | Gorn One Eye 11555 | 1448 Felwood 65.3, 2.1 | Gatekeeper Rageroar 236573 | **92065** |

Wowhead's own series table has 6 steps and starts with 86777, 86792 and 86796 together as step 1; W adds 86746, 86752 and 86791 in front. Whether those three are truly required is (NP).

### B3. After the dungeon

No outdoor follow-up quest was found for Blackmaw Hold. Only 96246 follows 97327, and it needs the dungeon again.

### B4. What to fetch before you walk in

| side | quick pick-ups, no chain | after a short errand | after the long chain |
|---|---|---|---|
| Alliance | 92066, 92069, 97327 (Azshara), 97173 (Dalaran) | 92344 (after 92345) | 92065 |
| Horde | 92066, 92069, 97327 (Azshara), 97198 (Mulgore) | 92343 (after 92346); Undead Paladin 99187 (after 93030) | 92065 |

Inside: 92070 (looted item), 92067 (the lasher). At level 60 also 96088 when it is that week's version.

---

## C. Doubts

1. **96381**: W lists "next: Somber News" (and Somber News lists 96381 as a previous quest). The WH series for Somber News (95262 -> 95263) does not hold 96381. I would not show it as a chain step.
2. **95454 / 96369**: T lets 95454 end and 96369 start at the Perfumed Note; W names Folkar for both. The WH objectives "Read the note on the ground" (95454) and "Report back to Commander Folkar" (96369) fit T (I).
3. **96335 prerequisite**: W lists The Secret Prison (95262, an Alliance quest) as previous, yet marks 96335 neutral. WH shows no series. Horde prerequisite: not proven.
4. **Sergeant Ulka**: WH tooltip 70.2, 19.0; W 71.3, 18.9. **Renzik**: WH 78.4, 71.0; W 75.8, 60.2. I used WH.
5. **Nazeer**: the npc is "Bloodpike" (4791); the quest text spells it "Bloodspike".
6. **Pix and Rix Xizzix** are two different npcs (227853 and 214954) on the same coordinates.
7. **99187 / 93030 class limit**: only search snippets say Undead Paladin; G (17 Nov 2026) says no Blackmaw quest is class-locked but does not list 99187. WH and W do not state it. The level 58 of 93030 comes from the WH quest page (experience link), not from its tooltip. Needs a check in the client.
8. **WH page of 96377** (Alliance) shows Orgrimmar reputation, which looks like a data error.

## D. Completeness

| check | result |
|---|---|
| Wiki category "Alcaz Prison quests" | 16 pages (one is a disambiguation page); no quest that is not in part A |
| Wiki category "Blackmaw Hold quests" | 13 pages; no quest that is not in part B. It misses 92066, 92067 and 99187, so the category alone is not complete |
| Neighbouring quest ids (WH tooltips, about 140 ids around every known id; known ids answered in the same runs) | no extra quest that names either dungeon |
| The other three "In Demand" weeklies (96075, 96076, 96087) | Blackrock, Dire Maul, Scholomance/Stratholme; none uses Alcaz Prison or Blackmaw Hold |
| Horde twin of The Dragon's Journal (96772) | not found next to the other Kirin Tor / Earthen Ring dungeon quests; that it does not exist is (I) |
| DB2 `QuestPOIBlob` for map 2994 and 2974 | 0 rows, but it has only 24 rows for all of map 1, so this proves nothing |

**Estimate (I):** Alcaz Prison close to complete (four sources and the category agree). Blackmaw Hold: the general quests look complete; a class or race quest could still be missing, because 99187 was missing from W, G and T.

**Could not check:** Icy Veins and Destructoid pages (403); the Wowhead guide texts (stripped; guides 35349 / 35355 Alcaz, 35373 Blackmaw); Wowhead zone pages (empty); "Starts / Ends" and side fields on Wowhead quest pages (stripped); reputation gates in the client; old quest 8970 "I See Alcaz Island In Your Future..." turns up on Wowhead, its link with the dungeon is unknown. Nothing was tested in the game.

Counts: Alcaz Prison 22 quest ids (Alliance 9 incl. 96377, Horde 10 incl. 96376, both 3). Blackmaw Hold 26 quest ids (13 inside, 13 lead-up).
