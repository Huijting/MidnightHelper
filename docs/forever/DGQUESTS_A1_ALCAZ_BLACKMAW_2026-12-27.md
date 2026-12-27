# Dungeon quests: Alcaz Prison and Blackmaw Hold (round A1, 27 Dec 2026)

Nothing here was checked in game. No Zygor source was used.

## How to read this

- Every field is **GEMETEN** (read on a page on 27 Dec 2026), unless it says `inf` (AFGELEID) or `np` (not proven).
- `T` = Wowhead Forever tooltip JSON (nether, quest or npc). `P` = Wowhead Forever quest page.
  `O` = outof.games Forever quest page (undated database). `W` = warcraft.wiki.gg.
  `G` = guides: Warcraft Tavern (undated), method.gg (29 Nov), wowforevertalent (11 Dec), zockify (23 Dec), wowf.io (undated).
- Pages were read through a summarising fetch tool. Exact wording is not guaranteed; ids and numbers agreed across sources.
- Coordinates are `UiMap x,y`. UiMap ids come from DB2 UiMap 1.60.1.71542; which npc "zone" maps to which UiMap is `inf`.
- Source column: title and quest level from T, chain from O (+P), npc coords from npc tooltips (T) unless marked (O).
- **Side** A / H / B (both). Side comes from O, P and G.
- **Class:** none shown on any quest (`inf`: absence), except 93030 and 99187.
- **Level** = quest level / required level (O, W, G).

## NPCs and objects

| id | name | place |
|---|---|---|
| 332 | Master Mathias Shaw | 1453 78.4,70.6 |
| 260146 | Sully McCleary (inn) | 1445 66.2,45.0 |
| 260271 | Sully McCleary (graveyard) | 1445 63.4,42.4 |
| 20735 | Archmage Lan'dalock | 1416 15.4,73.8 |
| 3144 | Eitrigg | 1454 34.2,39.0 |
| 4791 | Nazeer Bloodpike (quest text says "Bloodspike") | 1445 35.2,30.6 |
| 260383 | Sergeant Ulka | 1445 70.2,19.0 (outside) |
| 260386 | Commander Folkar | inside (no coords) |
| 264770 | Mason Connery | inside (no coords) |
| 630604 | object Perfumed Note | inside (no coords) |
| 4949 | Thrall | 1454 32.0,37.8 |
| 3230 | Nazgrel | 1454 32.4,36.0 |
| 6946 | Renzik "The Shiv" | 1453 78.4,71.0 |
| 214954 | Rix Xizzix | 1434 28.5,75.8 (O; W 28.4,75.8) |
| 611086 / 653847 | Connery's Trunk / Loose Floorboard | 1436 43.4,67.9 / 43.4,67.8 (O) |
| 235903 | Ekkal | 1447 42.0,38.8 |
| 236573 | Gatekeeper Rageroar | 1447 42.2,20.2 |
| 236770 | Korsa | 1447 63.0,21.4 |
| 237007 | Graal | 1447 66.6,14.6 (O) |
| 11555 | Gorn One Eye | 1448 65.2,2.6 |
| 249853 | Lorekeeper Nok | 1447 41.4,20.0 |
| 8405 | Ogtinc | 1447 42.4,42.6 |
| 249855 | Unele | 1447 43.0,18.2 |
| 249717 | Flesh-Eating Lasher | inside (no coords) |
| 31439 | Archmage Timear | 1416 15.4,73.8 |
| 259118 | Muln Earthfury | 1412 33.4,22.4 |
| 239822 | Commander Truesong | 1447 11.8,78.4 (O) |
| 8587 | Jediga | 1447 22.4,51.4 |
| 4217 | Mathrengyl Bearwalker | 1457 35.2,8.0 |
| 5770 | Nara Wildmane | 1456 75.6,31.2 |
| 276110 | Knight of Mourning | 1420 17.4,67.4 |

---

## Alcaz Prison (map 2994, entrance 1445)

### Done inside the dungeon (9)

| id | title | side | lvl/req | giver -> turn-in | prev -> next | objective |
|---|---|---|---|---|---|---|
| 96381 | A Bit of Wet Work | A | 53/48 | Sully 260271 -> same | 95198 -> none | Strashaz Soldiers, Enchantresses, head of Ca'zass (item 273883) |
| 96772 | The Dragon's Journal | A | 53/46 | Lan'dalock -> same | none -> none | Zarla's Journal (item 276890) |
| 95262 | The Secret Prison | A | 53/48 | Sully 260271 -> Perfumed Note (inside) | 95198 -> 95263 | find and read the note |
| 96332 | A Little Payback | H | 53/48 | Ulka -> Ulka | 95285 -> none | 15 Soldiers, 8 Enchantresses, Ca'zass's head (T) |
| 96334 | Blood Red Bandanas | H | 53/48 | Ulka -> Eitrigg | 95285 -> none | 8 bandanas (item 274028) |
| 95309 | No Orc Left Behind | H | 53/48 | Ulka -> Folkar (inside) | 95285 -> 95454 | find Folkar |
| 95454 | The Honor of the Kor'kron | H | 53/48 | Folkar -> Perfumed Note | 95309 -> 96369 | inside |
| 96369 | Bad News for Folkar | H | 53/48 | Perfumed Note -> Folkar | 95454 -> 95483 | inside |
| 96335 | The Man in the Iron Chains | B | 53/48 | Mason Connery -> same | none -> 96337 | Ornate Shackle Key (item 274029, from The Questioner) |

### Lead-ups outside (6)

| id | title | side | lvl/req | giver -> turn-in | prev -> next | objective |
|---|---|---|---|---|---|---|
| 95194 | Our Man in Theramore | A | 53/48 | Shaw -> Sully 260146 | none -> 95196 | talk |
| 95196 | Watch Yer Back | A | 53/48 | Sully 260146 -> Sully 260271 | 95194 -> 95198 | Theramore |
| 95198 | The Return of the King? | A | 53/48 | Sully 260271 -> same | 95196 -> 95262, 96381 | SI:7 Disguise Kit, Theramore mage tower |
| 95283 | The Missing Kor'kron | H | 53/48 | Eitrigg -> Nazeer | none -> 95284 (P, G; O lists no link) | talk, Brackenwall |
| 95284 | The Elite of the Elite | H | 53/48 | Nazeer -> Ulka | 95283 (P, G; O says no prev) -> 95285 | find the Kor'kron elites |
| 95285 | Right Place, Wrong Time | H | 53/48 | Ulka -> Ulka | 95284 -> 96332, 96334, 95309 | speak with Ulka |

### Follow-ups after the dungeon (7)

| id | title | side | lvl/req | giver -> turn-in | prev -> next | objective |
|---|---|---|---|---|---|---|
| 95263 | Somber News | A | 53/48 | Perfumed Note -> Sully 260271 | 95262 -> 95264 | carry news out |
| 95264 | Shaw Needs To Know | A | 53/48 | Sully 260271 -> Shaw | 95263 -> none | Stormwind |
| 95483 | Thrall Needs to Know | H | 53/48 | Folkar, or "Dead Orc" 264663 at 1445 70.4,19.1 (O) -> Thrall | 96369 -> none | Orgrimmar |
| 96337 | More Valuable Than Gold | B | 53/48 | Mason Connery -> trunk/floorboard | 96335 -> State Secrets | Moonbrook inn; Mason's Note 274077, reward Document Box 274041 |
| 96377 | State Secrets | A | np/48 | Renzik -> same (O) | 96337 -> none | Stormwind |
| 96376 | State Secrets | H | np/48 | Nazgrel -> same (O) | 96337 -> none | Orgrimmar |
| 96379 | State Secrets | B | np/48 | Rix Xizzix -> same (O) | 96337 -> none | Booty Bay area |

---

## Blackmaw Hold (map 2974, entrance 1447)

### Done inside the dungeon (12)

| id | title | side | lvl/req | giver -> turn-in | prev -> next | objective / note |
|---|---|---|---|---|---|---|
| 92066 | The Twin Bears | B | 55/47 | Nok -> same | none -> none | Totem of Ursoc + Totem of Ursol (T); Timbermaw Neutral (G) |
| 92069 | Claws That Rend, Tusks that Gore | B | 58/45 | Ogtinc -> same | none -> none | claws 249697, tusks 249696 |
| 92070 | A Lost Memento | B | 55/47 | item Feathered Charm Necklace 249698 (drops inside, G) -> Unele | none -> none | find the owner |
| 92067 | Feeding Time! | B | 55/45 | Lasher (inside) -> same | none -> none | Fel-Tainted Flesh 249695 |
| 92065 | Blackmaw Reclamation | B | 60/47 | Rageroar -> same | 86814 -> none | Head of Varrox Bleakhoof 249692 |
| 97327 | Blackmaw Pouches | B | 60/55 | Ekkal -> same | none -> 96246 | 5 Blackmaw Pouches (273050), in the Hold (T) |
| 96246 | Blackmaw Pouches (repeatable) | B | 60/55 | Ekkal -> same; G: also inside | 97327 -> none | pouches |
| 97173 | Blackmaw Magic | A | 59/52 | Timear -> same | none -> none | Blackmaw Ritual Totem 276893 |
| 97198 | Blackmaw Magic | H | 59/52 | Muln -> same | none -> none | same kind of totem (inf) |
| 92344 | Get to the Roots of It | A | 55/45 | Mathrengyl -> same | 92345 -> none | 10 Nordrassil Root Caps (250773) |
| 92343 | Get to the Roots of It | H | 55/45 | Nara -> same | 92346 -> none | 10 Nordrassil Root Caps |
| 99187 | The Reliquary of Tyr | H, Paladin | 58/50 | Knight of Mourning -> same | 93030 -> none | Reliquary of Tyr |

### Lead-ups outside (13)

Long Timbermaw chain to 92065 (side B, inf from O/W/G):

| id | title | lvl/req | giver -> turn-in | prev -> next | objective |
|---|---|---|---|---|---|
| 86746 | The Legashi Threat | 53/47 (W) | Ekkal -> Ekkal | none -> 86752 | 5 Satyrs, 5 Rogues, 5 Hellcallers (T) |
| 86752 | Report to Rageroar | 53/47 | Ekkal -> Rageroar | 86746 -> 86791 | talk |
| 86791 | Missing Blackmaw Scouts | 53/47 | Rageroar -> Korsa | 86752 -> 86792, 86777 | find scouts |
| 86777 | Master Feardred | 53/47 | Korsa -> Korsa | 86791 -> 86797 | outside |
| 86792 | Thinning Their Forces | 54/47 | Korsa -> Korsa | 86791 -> 86797 | 6 Hellraisers, 4 Soulstealers, 2 Blackguards |
| 86796 | Later, Satyr | 54/47 | Graal -> Korsa | chain place from G (O/P list none) | escort out of Legashi Stronghold |
| 86797 | Return to Rageroar | 53/47 | Korsa -> Rageroar | 86777 + 86792 -> 86798 | talk |
| 86798 | Timbermaw Reinforcements | 55/47 | Rageroar -> Gorn | 86797 -> 87346 | Felwood |
| 87346 | Chieftain Bloodmaw | 55/47 | Gorn -> Gorn | 86798 -> 86814 | Felwood |
| 86814 | Blackmaw Counter-Offensive | 55/47 | Gorn -> Rageroar | 87346 -> 92065 | plant banner, kill Prince Halanox (1447 66.8,18.8) |

Short lead-ups:

| id | title | side | lvl/req | giver -> turn-in | prev -> next |
|---|---|---|---|---|---|
| 92345 | Beneath Nordrassil | A | 55/45 | Truesong -> Mathrengyl | none -> 92344 |
| 92346 | Beneath Nordrassil | H | 55/45 | Jediga -> Nara | none -> 92343 |
| 93030 | The Knight of Mourning | H, Paladin | 58/50 | Knight -> Knight (hear the tale, T) | none -> 99187 |

No follow-up quest after a Blackmaw dungeon quest was found (`np`: not the same as none).

---

## Pick-up order (inf, for the addon)

- Alcaz, A: Lan'dalock (Dalaran area); Shaw -> Sully chain (95194, 95196, 95198), then Sully gives 96381 and 95262.
  Inside: Mason Connery (96335).
- Alcaz, H: Eitrigg -> Nazeer -> Ulka (95283, 95284, 95285), then Ulka gives 96332, 96334, 95309.
  Inside: Folkar chain and Mason Connery.
- Blackmaw: Ursolan (Nok, Rageroar, Unele), Ekkal, Ogtinc; side's Blackmaw Magic and Roots givers.
  The Timbermaw chain (10 quests) is only needed for 92065.

## Doubts and conflicts

1. State Secrets level: O shows "about 40", W and wowsod say 53 (seen for 96379 and in general). Left `np`.
2. 96377 (Alliance) lists +150 Orgrimmar reputation on O. Odd; not checked further.
3. State Secrets giver: O gives the turn-in npc also as giver. Whether the Document Box starts it is `np`.
   G (method.gg) says Rix can take the turn-in for either side.
4. 95283 -> 95284: Wowhead series and guides link them, the O page for 95284 does not.
5. Paladin only for 93030 / 99187: O and zockify (wowforever.be for 99187). The Wowhead page shows no class line.
   gfinityesports says Blackmaw has no class lock.
6. 97327 pouches: T says inside Blackmaw Hold; O's drop text only says Azshara.
7. wow.gg (25 Nov) calls Ulka a giver inside the prison; npc tooltip 260383 puts him outside at 70.2,19.0.
8. npc 257016 is **Katerina the Cleaner** (boss), not Commander Folkar, although the 95309 Wowhead page summary
   labelled it Folkar. Folkar is 260386.
9. No Horde version of The Dragon's Journal was found (W says none). A search snippet mentions Mazu'kon (Mulgore)
   giving Horde dungeon quests, but no quest for this dungeon: `np`.

## Not checked, and how complete

- Not checked: anything in game; coordinates of npcs inside the dungeons; whether quests are shareable (only partly in G);
  drop chances; whether 95483's "Dead Orc" start works as listed.
- Not reachable: Wowhead news and dungeon quest-list pages (no body), metaforge, icy-veins, conquestcapped Blackmaw,
  wowhandbook (403). "I See Alcaz Island In Your Future..." appeared only in a search snippet (level 60, Horde);
  it looks like an older Dustwallow quest (`inf`), not checked, not included.
- **Alcaz: 22 ids, high confidence.** The W dungeon page lists the same titles; guides add none.
- **Blackmaw: 25 ids, fairly high for dungeon quests, lower for pre-chains.** Guides agree on the dungeon set;
  no quest list from Blizzard data exists, and server-side quests added after a build would not show.
- Positive control: the searches and pages did return known quests (for example 96381, 97173), so the sources
  were working. An empty result still proves nothing.
