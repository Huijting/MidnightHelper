# Talent order, round B (blind): Shaman Elemental, levels 10-60, WoW Forever

Date: 27 Dec 2026. Independent round B. Round A's files, `Modules/ForeverTalentNext.lua` and git were not opened or searched.

MEASURED = seen in the named source on the named date. DERIVED = reasoned from it.

## 1. Result

- The page was read itself, as raw HTML (HTTP 200, 27 Dec 2026, about 20:12 local time). MEASURED
- It holds exactly one point order: one `hpo-list` block, heading "Point order, level 10 to 60". MEASURED
- 51 points: 41 Elemental, 5 Enhancement, 5 Restoration. MEASURED (counted by script)
- The order is legal against DB2 build 1.60.1.71619, tree 1082. MEASURED (simulated; limits in section 5)

Compact:

10-14 Convection 5; 15-17 Elemental Alacrity 3; 18-19 Concussion 2; 20 Elemental Focus 1; 21-23 Concussion to 5;
24 Reverberation 1; 25 Earthbound 1; 26-28 Eye of the Storm 3; 29 Reverberation to 2; 30 Call of Thunder 1;
31-33 Lightning Overload 3; 34 Elemental Reach 1; 35-39 Elemental Fury 5; 40 Lightning Mastery 1;
41-45 Thundering Strikes 5; 46-48 Reverberation to 5; 49 Elemental Reach to 2; 50-52 Call of Flame 3;
53-55 Elemental Warding 3; 56-60 Tidal Focus 5.

## 2. Source

https://wowforeverguides.com/leveling/shaman/elemental

- Title: "WoW Forever Elemental Shaman Leveling Guide: Talents [1-60]". MEASURED
- "By Harenil", published Nov 8, 2026, updated Dec 24, 2026, 6:23 AM EST. MEASURED
- Build named for the order: 1.60.1.71139. Other data on the page cites 1.60.1.70862. MEASURED
- 71619 is not named on the page. It is the newest Forever build on wago.tools (created 2026-12-22). MEASURED

## 3. The order, level by level

- Level, talent, rank: MEASURED (raw page, parsed by script from the saved HTML, not retyped from a summary).
- Node, spell: MEASURED (DB2 1.60.1.71619 via `tools/gamedata.py`: TraitNode, TraitNodeEntry, TraitDefinition, SpellName).
- The page gives ranges ("10-14 Convection 5/5"). One row per level is the range written out at one point per level,
  which is the page's own rule: "One point per level from 10."

| Level | Talent | Rank | Node | Spell |
|---|---|---|---|---|
| 10 | Convection | 1/5 | 104773 | 16039 |
| 11 | Convection | 2/5 | 104773 | 16039 |
| 12 | Convection | 3/5 | 104773 | 16039 |
| 13 | Convection | 4/5 | 104773 | 16039 |
| 14 | Convection | 5/5 | 104773 | 16039 |
| 15 | Elemental Alacrity | 1/3 | 104771 | 16578 |
| 16 | Elemental Alacrity | 2/3 | 104771 | 16578 |
| 17 | Elemental Alacrity | 3/3 | 104771 | 16578 |
| 18 | Concussion | 1/5 | 104772 | 16035 |
| 19 | Concussion | 2/5 | 104772 | 16035 |
| 20 | Elemental Focus | 1/1 | 104768 | 16164 |
| 21 | Concussion | 3/5 | 104772 | 16035 |
| 22 | Concussion | 4/5 | 104772 | 16035 |
| 23 | Concussion | 5/5 | 104772 | 16035 |
| 24 | Reverberation | 1/5 | 104767 | 16040 |
| 25 | Earthbound | 1/1 | 104762 | 1222988 |
| 26 | Eye of the Storm | 1/3 | 104763 | 29062 |
| 27 | Eye of the Storm | 2/3 | 104763 | 29062 |
| 28 | Eye of the Storm | 3/3 | 104763 | 29062 |
| 29 | Reverberation | 2/5 | 104767 | 16040 |
| 30 | Call of Thunder | 1/1 | 104760 | 16120 |
| 31 | Lightning Overload | 1/3 | 104759 | 408438 |
| 32 | Lightning Overload | 2/3 | 104759 | 408438 |
| 33 | Lightning Overload | 3/3 | 104759 | 408438 |
| 34 | Elemental Reach | 1/2 | 104761 | 28999 |
| 35 | Elemental Fury | 1/5 | 104766 | 16089 |
| 36 | Elemental Fury | 2/5 | 104766 | 16089 |
| 37 | Elemental Fury | 3/5 | 104766 | 16089 |
| 38 | Elemental Fury | 4/5 | 104766 | 16089 |
| 39 | Elemental Fury | 5/5 | 104766 | 16089 |
| 40 | Lightning Mastery | 1/1 | 104758 | 16166 |
| 41 | Thundering Strikes (Enhancement) | 1/5 | 104753 | 16255 |
| 42 | Thundering Strikes (Enhancement) | 2/5 | 104753 | 16255 |
| 43 | Thundering Strikes (Enhancement) | 3/5 | 104753 | 16255 |
| 44 | Thundering Strikes (Enhancement) | 4/5 | 104753 | 16255 |
| 45 | Thundering Strikes (Enhancement) | 5/5 | 104753 | 16255 |
| 46 | Reverberation | 3/5 | 104767 | 16040 |
| 47 | Reverberation | 4/5 | 104767 | 16040 |
| 48 | Reverberation | 5/5 | 104767 | 16040 |
| 49 | Elemental Reach | 2/2 | 104761 | 28999 |
| 50 | Call of Flame | 1/3 | 104770 | 16038 |
| 51 | Call of Flame | 2/3 | 104770 | 16038 |
| 52 | Call of Flame | 3/3 | 104770 | 16038 |
| 53 | Elemental Warding | 1/3 | 104765 | 28996 |
| 54 | Elemental Warding | 2/3 | 104765 | 28996 |
| 55 | Elemental Warding | 3/3 | 104765 | 28996 |
| 56 | Tidal Focus (Restoration) | 1/5 | 104729 | 16179 |
| 57 | Tidal Focus (Restoration) | 2/5 | 104729 | 16179 |
| 58 | Tidal Focus (Restoration) | 3/5 | 104729 | 16179 |
| 59 | Tidal Focus (Restoration) | 4/5 | 104729 | 16179 |
| 60 | Tidal Focus (Restoration) | 5/5 | 104729 | 16179 |

## 4. Other orders on the same site

All read as raw HTML, HTTP 200, 27 Dec 2026. MEASURED unless marked.

- `/builds/shaman` (Harenil, updated Dec 18, 2026) repeats the 10-60 order. Identical by script comparison.
- `/classes/shaman/elemental` (updated Dec 18, 2026) repeats it too. Identical by script comparison.
- Both also have "Through level 39" (30 points): the first 13 steps of the same order, not a different route.
- They also have a dungeon/raid order (32/11/8) and a PvP order (33/17/1). The site calls these "not a leveling order".
- Main Elemental levelling order: the 10-60 order in section 3. DERIVED (only order on the levelling guide).

## 5. Check against DB2 1.60.1.71619 (tree 1082)

Elemental tab: 16 nodes, 46 points. MEASURED (TraitCond, TraitNodeGroupXTraitCond, TraitEdge, TraitNodeEntry).

| Points needed in the rows above | Talents (max rank) |
|---|---|
| 0 | Convection 5, Concussion 5 |
| 5 | Elemental Devastation 3, Reverberation 5, Elemental Alacrity 3, Call of Flame 3 |
| 10 | Elemental Focus 1, Elemental Warding 3 |
| 15 | Trial by Fire 2, Eye of the Storm 3, Earthbound 1 |
| 20 | Elemental Reach 2, Call of Thunder 1, Lightning Overload 3 |
| 25 | Elemental Fury 5 |
| 30 | Lightning Mastery 1 |

- Prerequisites: Lightning Overload needs Elemental Alacrity; Elemental Fury needs Lightning Overload; Lightning Mastery
  needs Call of Thunder. MEASURED (TraitEdge)
- Thundering Strikes and Tidal Focus sit in row 1 of their tabs: no points gate, no prerequisite. MEASURED
- Not taken in this order: Elemental Devastation, Trial by Fire. MEASURED
- Which tab is called Elemental, Enhancement or Restoration: DERIVED from node positions and the talents in them.

Simulation:

| Order | Result |
|---|---|
| Page order | LEGAL: 51 points, last at level 60, all max ranks equal to the page |
| Control 1: Elemental Fury at level 15 | ILLEGAL, as it should be (needs 25 points, has 5; prerequisite missing) |
| Control 2: Concussion above 5 | ILLEGAL, as it should be (rank 6, 7 and 8 of 5) |
| Control 3: Lightning Overload at 30 without Elemental Alacrity | ILLEGAL, as it should be (prerequisite only) |

Limits:

- wago.tools has no data for five tables in this build: TraitNodeXTraitCond, TraitNodeEntryXTraitCond,
  TraitNodeXTraitCost, TraitNodeGroupXTraitCost, TraitNodeEntryXTraitCost. A condition or cost set on one single node
  was therefore not checked.
- "A prerequisite must be at full rank" is an assumption (DERIVED). It does not change the result: in the page order
  every prerequisite is already full.
- "One point per level from 10" comes from the page, not from DB2.
- Nothing was tested in game.

## 6. Cross-check: wofwforever.com (transcribed separately)

https://wofwforever.com/en/guides/wow-forever-shaman-leveling-talents/ - by Seren, Revision 2, published 2026-11-09,
updated 2026-11-14. Raw HTML, HTTP 200, 27 Dec 2026. MEASURED

| Level | Talent (rank after the step) | Total |
|---|---|---|
| 10-14 | Convection 5/5 | 5 |
| 15-17 | Elemental Alacrity 3/3 | 8 |
| 18-19 | Concussion 2/5 | 10 |
| 20 | Elemental Focus 1/1 | 11 |
| 21-23 | Concussion 5/5 | 14 |
| 24 | Reverberation 1/5 | 15 |
| 25 | Earthbound 1/1 | 16 |
| 26-28 | Eye of the Storm 3/3 | 19 |
| 29 | Reverberation 2/5 | 20 |
| 30 | Call of Thunder 1/1 | 21 |
| 31-33 | Lightning Overload 3/3 | 24 |
| 34 | Elemental Reach 1/2 | 25 |
| 35-39 | Elemental Fury 5/5 | 30 |
| 40 | Lightning Mastery 1/1 | 31 |
| 41-45 | Thundering Strikes 5/5 | 36 |
| 46-48 | Reverberation 5/5 | 39 |
| 49 | Elemental Reach 2/2 | 40 |
| 50-52 | Call of Flame 3/3 | 43 |
| 53-55 | Elemental Warding 3/3 | 46 |
| 56-60 | Tidal Focus 5/5 | 51 |

- Differences from section 3: none. MEASURED
- Its text version says "29: Reverberation 1 (total 20)". That is points spent in the step, not the rank.
- It offers a dungeon variant: Reverberation at 26-28, then Eye of the Storm at 46-48. MEASURED
- It calls the build "our take" and says "We did not test this in game". MEASURED
- This is probably not a second, independent confirmation. Both sites share the same unusual splits (Reverberation 1 at
  24 and 2 at 29; Elemental Reach 1 at 34 and 2 at 49). DERIVED. Which site had it first is not known.

## 7. Caveats on the guide page (MEASURED, quoted)

- "They are verified allocations, not in-game leveling speed tests."
- "No source reviewed here has measured a best Elemental sequence."
- Early Elemental Alacrity is "not proof of a best order".
- The Talented Legacy perk "can move unlocks up to five levels earlier".

## 8. Terms on reuse (MEASURED, quoted)

- `/terms` (updated Nov 2, 2026): "Read, link and use it for personal reference." Also: "Use the site for lawful reading,
  linking, and personal reference".
- `/terms` on material of others: "Nothing on this page grants permission to copy, modify, redistribute, or commercially
  use material owned by another party."
- No licence to republish the site's own orders was seen, and no explicit ban either, on the pages read: guide, terms,
  about, editorial policy, builds, class page.
- `/builds/shaman` credits its rank text to the Talents Forever Shaman export under CC BY 4.0. That covers the rank
  text, not the order.
- Footer: "Independent fan site." No copyright line seen.
- `robots.txt`: "search=yes, ai-input=yes, ai-train=yes". That is about crawlers, not about republishing.
- The terms name personal reference, not republishing in an addon. DERIVED. Whether to use it, and with what credit or
  permission, is not decided here.

## 9. Doubts

1. `/builds/shaman` (updated Dec 18) still says: "Our Shaman leveling guide follows an Elemental route, and its talent
   order is withdrawn." The guide itself (updated Dec 24) does show the order. MEASURED. The sentence is probably old
   text. DERIVED
2. The guide page contradicts itself: "Third-party guides publish full point splits, and they do not agree. We have left
   them out because we could not check them against a current in-game tree." Yet it shows a full order. MEASURED
3. The author checked against build 71139, not 71619. The check in section 5 closes that gap for the order's legality.
4. Legal is not the same as best. Neither site tested the order in game.
5. `/about` says "AI tools help us build the site and draft content." MEASURED
