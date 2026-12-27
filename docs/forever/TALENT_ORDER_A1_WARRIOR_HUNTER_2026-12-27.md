# Forever levelling talent orders, round A: Warrior Fury, Hunter Marksmanship, Hunter Survival

Date: 2026-12-27. Read-only fact finding. GEMETEN = MEASURED (seen in the named source). AFGELEID = DERIVED (reasoned).

## Verdict

| Direction | Order found? | Chosen source | Split | Points |
|---|---|---|---|---|
| Warrior Fury | yes | Wowhead (Babyhoof, 19 Dec), identical on timesaver.gg (23 Dec) | 11/40/0 | 51 |
| Hunter Marksmanship | yes, but sources disagree | timesaver.gg (Sam Okonkwo, 5 Dec) | 15/36/0 | 51 |
| Hunter Survival | yes | timesaver.gg (Sam Okonkwo, 5 Dec) | 0/17/34 | 51 |

## How the ids and the check were done

- MEASURED: wago.tools DB2 for Forever build 1.60.1.71619 (newest wowf build on 2026-12-27), tables SpellName, TraitDefinition,
  TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, TraitEdge, TraitCond, TraitNodeGroupXTraitNode/Cond.
  Trees: warrior 1117, hunter 1091. TraitNodeXTraitCond was not available (HTTP 400); gates come from the group table.
- DERIVED: a row gate counts points already spent in the SAME tab. TraitCond values match the row positions (0/5/10/.../30).
- DERIVED: an edge in TraitEdge means the left talent must be at max rank first.
- MEASURED (script run): all tables below pass; a deliberately illegal control order was flagged (6 errors).
- Level = 1 point per level from 10, 51 points at 60 (DERIVED from the sources and the existing orders).

---

## 1. Warrior Fury

### Sources

| Source | Author, date | Result |
|---|---|---|
| https://www.wowhead.com/forever/guide/classes/warrior/fury/dps-leveling-tips | Babyhoof, updated 19 Dec | USED. Full point by point order. |
| https://timesaver.gg/guides/wow-forever/warrior/fury/talents | Sam Okonkwo, reviewed by Strain, 23 Dec, verified after 16 Dec hotfixes | USED. Main build identical to Wowhead; also a 19/32/0 alternative. |
| https://mobalytics.gg/wow-forever/classes/1-60-fury-warrior-leveling-guide | Kargoz, 17 Dec | REJECTED. Names "Raging Blows" (not in the tree) and puts 5/5 in Flurry and Improved Tactical Mastery (max 3). |
| https://azerothguide.com/classes/warrior/fury/ | Calder, 15 Dec, build 71037, "Not tested in game yet" | Not chosen: different order, untested. |
| https://topbuilds.gg/wow-forever/warrior/fury/ | no author, 23 Dec (33 Fury / 18 Arms) | Not chosen: anonymous. |
| https://wowforeverguides.com/leveling/warrior/fury | Harenil, 18 Dec | Not chosen: own order, smaller source. |
| wow4evernews.com | Max Calder, 9 Dec, follows Icy Veins of 16 Nov (38/11/2) | Not chosen: derived from an older guide. |
| neverff.com | 22 Dec | Rejected: partial. |
| https://nossuary.com/guides/wow-forever/warrior/fury/ | 13 Nov, copies Icy Veins of 4 Nov | Rejected: older than the class changes, a copy. |
| https://wowforevertalentcalc.com/warrior/fury/leveling/ | no date, only to 40 | Rejected. |
| https://talentsforever.com/warrior/leveling | community planner | Not an order source (counts to 29). |
| https://www.icy-veins.com/wow-forever/fury-warrior-leveling | - | NOT READ (403). |

### Main order, 11/40/0 (MEASURED in Wowhead and timesaver.gg; ids MEASURED in DB2)

| Level | Talent | Rank reached / max | Node id | Spell id | Tab | Row gate | Points in tab before |
|---|---|---|---|---|---|---|---|
| 10-14 | Cruelty | 5/5 | 105939 | 12320 | Fury | 0 | 0 |
| 15-19 | Unbridled Wrath | 5/5 | 105937 | 12322 | Fury | 5 | 5 |
| 20-21 | Enrage | 2/5 | 105931 | 12317 | Fury | 10 | 10 |
| 22-24 | Blood Craze | 3/3 | 105934 | 16487 | Fury | 10 | 12 |
| 25 | Reckless Swings | 1/1 | 113636 | 1329555 | Fury | 15 | 15 |
| 26-29 | Dual Wield Specialization | 4/5 | 105933 | 23584 | Fury | 15 | 16 |
| 30 | Death Wish | 1/1 | 105927 | 12328 | Fury | 20 | 20 |
| 31-32 | Gore Drinker | 2/2 | 113569 | 1323967 | Fury | 20 | 21 |
| 33 | Dual Wield Specialization | 5/5 | 105933 | 23584 | Fury | 15 | 23 |
| 34 | Enrage | 3/5 | 105931 | 12317 | Fury | 10 | 24 |
| 35-37 | Flurry | 3/3 | 105928 | 12319 | Fury | 25 | 25 |
| 38-39 | Improved Whirlwind | 2/2 | 105977 | 1310315 | Fury | 25 | 28 |
| 40 | Bloodthirst | 1/1 | 105930 | 23881 | Fury | 30 | 30 |
| 41-42 | Enrage | 5/5 | 105931 | 12317 | Fury | 10 | 31 |
| 43-45 | Furious Precision | 3/3 | 105953 | 1323963 | Fury | 10 | 33 |
| 46-50 | Deflection | 5/5 | 105957 | 16462 | Arms | 0 | 0 |
| 51-52 | Improved Execute | 2/2 | 105932 | 20502 | Fury | 15 | 36 |
| 53-54 | Improved Berserker Rage | 2/2 | 105978 | 20500 | Fury | 20 | 38 |
| 55-56 | Improved Overpower | 2/2 | 105952 | 12290 | Arms | 5 | 5 |
| 57-59 | Improved Tactical Mastery | 3/3 | 105954 | 12295 | Arms | 5 | 7 |
| 60 | Anger Management | 1/1 | 105951 | 12296 | Arms | 10 | 10 |

Total 51 points. Split (tree order) 11/40/0. Check: 0 errors (ranks, row gates, prerequisites, levels 10-60).
Prerequisites met: Anger Management after Improved Tactical Mastery 3/3; Bloodthirst after Death Wish 1/1; Gore Drinker after Blood Craze 3/3.

### Alternative from timesaver.gg, 19/32/0 (MEASURED)

| Level | Talent | Rank reached / max | Node id | Spell id | Tab | Row gate | Points in tab before |
|---|---|---|---|---|---|---|---|
| 10-14 | Cruelty | 5/5 | 105939 | 12320 | Fury | 0 | 0 |
| 15-19 | Unbridled Wrath | 5/5 | 105937 | 12322 | Fury | 5 | 5 |
| 20-22 | Blood Craze | 3/3 | 105934 | 16487 | Fury | 10 | 10 |
| 23-24 | Enrage | 2/5 | 105931 | 12317 | Fury | 10 | 13 |
| 25-29 | Dual Wield Specialization | 5/5 | 105933 | 23584 | Fury | 15 | 15 |
| 30-31 | Gore Drinker | 2/2 | 113569 | 1323967 | Fury | 20 | 20 |
| 32 | Death Wish | 1/1 | 105927 | 12328 | Fury | 20 | 22 |
| 33-34 | Enrage | 4/5 | 105931 | 12317 | Fury | 10 | 23 |
| 35-37 | Flurry | 3/3 | 105928 | 12319 | Fury | 25 | 25 |
| 38-39 | Improved Whirlwind | 2/2 | 105977 | 1310315 | Fury | 25 | 28 |
| 40 | Bloodthirst | 1/1 | 105930 | 23881 | Fury | 30 | 30 |
| 41-43 | Improved Rend | 3/3 | 105956 | 12286 | Arms | 0 | 0 |
| 44-45 | Deflection | 2/5 | 105957 | 16462 | Arms | 0 | 3 |
| 46-48 | Improved Tactical Mastery | 3/3 | 105954 | 12295 | Arms | 5 | 5 |
| 49-50 | Improved Overpower | 2/2 | 105952 | 12290 | Arms | 5 | 8 |
| 51 | Anger Management | 1/1 | 105951 | 12296 | Arms | 10 | 10 |
| 52-54 | Deep Wounds | 3/3 | 105950 | 12834 | Arms | 10 | 11 |
| 55 | Enrage | 5/5 | 105931 | 12317 | Fury | 10 | 31 |
| 56 | Deflection | 3/5 | 105957 | 16462 | Arms | 0 | 14 |
| 57-58 | Impale | 2/2 | 105947 | 16493 | Arms | 15 | 15 |
| 59-60 | Deflection | 5/5 | 105957 | 16462 | Arms | 0 | 17 |

Total 51 points. Split (tree order) 19/32/0. Check: 0 errors (ranks, row gates, prerequisites, levels 10-60).
Prerequisites met: Anger Management after Improved Tactical Mastery 3/3; Bloodthirst after Death Wish 1/1; Deep Wounds after Improved Rend 3/3; Gore Drinker after Blood Craze 3/3; Impale after Deep Wounds 3/3.

### What guides say

- MEASURED (Wowhead): goes into Fury quickly for Gore Drinker and Bloodthirst, then finishes Flurry, then takes Deflection in Arms.
- MEASURED (timesaver.gg): main build if rage is the problem; the alternative for crit and bleeds with good weapons.
- MEASURED (talentsforever.com, counted 5 Nov, builds 18 Sep to 4 Nov, so OLD): of Warrior levelling orders 57.6% lead
  Protection, 23.9% Fury, 18.5% Arms.
- WEAK (search summary only, page not read): Icy Veins recommends Protection for levelling and calls Fury a good alternative.

### Doubts

- timesaver.gg is not fully independent proof: its main order equals Wowhead's exactly. Which copied which is unknown.

---

## 2. Hunter Marksmanship

### Sources

| Source | Author, date | Result |
|---|---|---|
| https://timesaver.gg/guides/wow-forever/hunter/marksmanship/talents | Sam Okonkwo, reviewed by Greentroll, 5 Dec, re-checked after 8 Dec hotfixes | USED. Full order read. No Sniper Shot. |
| https://mobalytics.gg/wow-forever/profile/whiter/classes/marksmanship-hunter-leveling-guide-level-1-60-talents-rotation-and-gear | Whiter (community profile), "Updated on Dec 27, 2026"; order from Impakt's Icy Veins guide | ALTERNATIVE, full order below. Read only as a search-index copy (direct fetch 403). |
| https://grindclassic.com/wow-forever/leveling/hunter/marksmanship/ | no author, 17 Nov | Not independent: same order as timesaver; attributes it to "Wowhead, Beast Mastery Hunter leveling, Docoda (4 Nov)" (attribution not checked). Says no Sniper Shot (mana cost, long cast), respec into it at 60. |
| https://mobalytics.gg/wow-forever/classes/marksmanship-hunter-guide | Feor, 17 Dec | NOT fully read (fragments only; includes Sniper Shot). |
| https://www.wowhead.com/forever/guide/classes/hunter/marksmanship/dps-leveling-tips | Docoda, reviewed by Neteyes, 17 Dec | NOT READ: fetch returns no talent table. Worth a browser read. |
| https://azerothguide.com/classes/hunter/marksmanship/ | Calder, 25 Dec, 7/44/0, build 71037, untested | Not chosen: untested. Sniper Shot at 40. |
| https://wowhandbook.com/classes/hunter/talents/ | no author, 26 Dec, build 71619, 5/41/5 | Not chosen: anonymous. Sniper Shot at 40. |
| https://warcraftmaps.com/talents/hunter/marksmanship | Miisuto, 16 Dec, build 71427, 0/38/13 | Not chosen. Sniper Shot at 40. |
| https://wowforeverguides.com/leveling/hunter/marksmanship | Harenil, 18 Dec | Not chosen: smaller source. Sniper Shot at 40. |
| https://topbuilds.gg/wow-forever/hunter/marksmanship/ | no author, 23 Dec, 14/37 | Not chosen: anonymous. |
| https://wowforeverclasses.com/classes/hunter/marksmanship/talents | 23 Nov | Not chosen: older. |
| https://nossuary.com/guides/wow-forever/hunter/marksmanship/ | copies Icy Veins of 4 Nov | Rejected: older copy. |
| https://talentsforever.com/hunter/builds/marksmanship | - | Rejected: only the first 21 points. |
| Icy Veins MM (Impakt) | - | NOT READ (403). |

### Primary order, timesaver.gg, 15/36/0 (MEASURED; ids MEASURED in DB2)

| Level | Talent | Rank reached / max | Node id | Spell id | Tab | Row gate | Points in tab before |
|---|---|---|---|---|---|---|---|
| 10-14 | Lethal Attacks | 5/5 | 105011 | 19426 | Marksmanship | 0 | 0 |
| 15-19 | Careful Aim | 5/5 | 105008 | 1223984 | Marksmanship | 5 | 5 |
| 20-21 | Rapid Killing | 2/2 | 105005 | 415405 | Marksmanship | 10 | 10 |
| 22-24 | Efficiency | 3/5 | 105009 | 19416 | Marksmanship | 5 | 12 |
| 25 | Trueshot Aura | 1/1 | 105004 | 1299346 | Marksmanship | 15 | 15 |
| 26-29 | Mortal Shots | 4/5 | 105002 | 19485 | Marksmanship | 15 | 16 |
| 30-31 | Rapid Recuperation | 2/2 | 104999 | 1223987 | Marksmanship | 20 | 20 |
| 32 | Mortal Shots | 5/5 | 105002 | 19485 | Marksmanship | 15 | 22 |
| 33-34 | Efficiency | 5/5 | 105009 | 19416 | Marksmanship | 5 | 23 |
| 35-39 | Ranged Weapon Specialization | 5/5 | 104998 | 19507 | Marksmanship | 25 | 25 |
| 40-44 | Deadly Aspects | 5/5 | 104960 | 19552 | Beast Mastery | 0 | 0 |
| 45-46 | Focused Fire | 2/2 | 104975 | 1223755 | Beast Mastery | 5 | 5 |
| 47-49 | Endurance Training | 3/5 | 104976 | 19583 | Beast Mastery | 0 | 7 |
| 50 | Bestial Swiftness | 1/1 | 104970 | 19596 | Beast Mastery | 10 | 10 |
| 51 | Scatter Shot | 1/1 | 105000 | 19503 | Marksmanship | 20 | 30 |
| 52-55 | Unleashed Fury | 4/5 | 104969 | 19616 | Beast Mastery | 10 | 11 |
| 56-60 | Improved Arcane Shot | 5/5 | 105006 | 19454 | Marksmanship | 10 | 31 |

Total 51 points. Split (tree order) 15/36/0. Check: 0 errors (ranks, row gates, prerequisites, levels 10-60).
Prerequisites met: Mortal Shots after Careful Aim 5/5; Rapid Recuperation after Rapid Killing 2/2.

### Alternative, Whiter / Icy Veins (Impakt), 19/32/0 (MEASURED in a search-index copy only)

The source also offers Improved Tracking 5/5 at 41-45 as a swap (then no Summon Hawk and 1 point in Unleashed Fury);
that variant is not written out here.

| Level | Talent | Rank reached / max | Node id | Spell id | Tab | Row gate | Points in tab before |
|---|---|---|---|---|---|---|---|
| 10-14 | Lethal Attacks | 5/5 | 105011 | 19426 | Marksmanship | 0 | 0 |
| 15-19 | Careful Aim | 5/5 | 105008 | 1223984 | Marksmanship | 5 | 5 |
| 20-21 | Rapid Killing | 2/2 | 105005 | 415405 | Marksmanship | 10 | 10 |
| 22-24 | Improved Stings | 3/3 | 110870 | 1310661 | Marksmanship | 5 | 12 |
| 25 | Trueshot Aura | 1/1 | 105004 | 1299346 | Marksmanship | 15 | 15 |
| 26-29 | Mortal Shots | 4/5 | 105002 | 19485 | Marksmanship | 15 | 16 |
| 30-31 | Rapid Recuperation | 2/2 | 104999 | 1223987 | Marksmanship | 20 | 20 |
| 32 | Mortal Shots | 5/5 | 105002 | 19485 | Marksmanship | 15 | 22 |
| 33-34 | Barrage | 2/3 | 105001 | 19461 | Marksmanship | 20 | 23 |
| 35-39 | Ranged Weapon Specialization | 5/5 | 104998 | 19507 | Marksmanship | 25 | 25 |
| 40 | Sniper Shot | 1/1 | 104997 | 1310687 | Marksmanship | 30 | 30 |
| 41-45 | Deadly Aspects | 5/5 | 104960 | 19552 | Beast Mastery | 0 | 0 |
| 46-47 | Focused Fire | 2/2 | 104975 | 1223755 | Beast Mastery | 5 | 5 |
| 48-49 | Improved Revive Pet | 2/2 | 104972 | 24443 | Beast Mastery | 5 | 7 |
| 50 | Endurance Training | 1/5 | 104976 | 19583 | Beast Mastery | 0 | 9 |
| 51-52 | Pathfinding | 2/2 | 104973 | 19559 | Beast Mastery | 10 | 10 |
| 53 | Bestial Swiftness | 1/1 | 104970 | 19596 | Beast Mastery | 10 | 12 |
| 54 | Barrage | 3/3 | 105001 | 19461 | Marksmanship | 20 | 31 |
| 55-56 | Unleashed Fury | 2/5 | 104969 | 19616 | Beast Mastery | 10 | 13 |
| 57 | Summon Hawk | 1/1 | 104966 | 1293241 | Beast Mastery | 15 | 15 |
| 58-60 | Unleashed Fury | 5/5 | 104969 | 19616 | Beast Mastery | 10 | 16 |

Total 51 points. Split (tree order) 19/32/0. Check: 0 errors (ranks, row gates, prerequisites, levels 10-60).
Prerequisites met: Mortal Shots after Careful Aim 5/5; Rapid Recuperation after Rapid Killing 2/2; Sniper Shot after Trueshot Aura 1/1.

### What guides say

- Most big guides level a Hunter as Beast Mastery; Wowhead adds all three work. Taken from the comment in
  Modules/ForeverTalentNext.lua, NOT re-read today.
- MEASURED: timesaver.gg recommends Marksmanship 15/36/0 for levelling this direction.

### Doubts

- Choice for the maintainer: most recent guides read take Sniper Shot at 40 (Whiter, azerothguide, wowhandbook,
  wowforeverguides, warcraftmaps); timesaver.gg and GrindClassic skip it. If MH should show the capstone, use the Whiter
  table, with its weaker provenance (community author, read through a search copy).
- timesaver.gg is dated 5 Dec; hotfixes of 16 and 24 Dec came later.

---

## 3. Hunter Survival

### Sources

| Source | Author, date | Result |
|---|---|---|
| https://timesaver.gg/guides/wow-forever/hunter/survival/talents | Sam Okonkwo, reviewed by Greentroll. Talent page says 5 Dec (verified after 9 Dec hotfixes); overview page .../hunter/survival says 26 Dec (verified after 24 Dec hotfixes), same order | USED. |
| https://www.stillsixty.com/classes/hunter/survival | staff, updated 2 Nov, trees build 70790 | Cross-check, older. Legal, 7/11/33. |
| https://shokadezz.com/wow-forever/builds/wf-leveling-hunter-survival | build 71309, checked 7 Dec | Cross-check. Legal, 5/11/35. |
| https://www.wowhead.com/forever/guide/classes/hunter/survival/dps-leveling-tips | Docoda, reviewed by Neteyes, 17 Dec | NOT READ: fetch returns no order. Worth a browser read. |
| https://topbuilds.gg/wow-forever/hunter/survival/ | no author, 23 Dec | Not chosen: anonymous. |
| https://theforeverguides.com/classes/hunter/survival/ | Ryan Pedone, 24 Nov, 7/9/35 | Not chosen: older. |
| https://wow-forever.gg/guides/hunter/leveling/survival/ | no author, 12 Dec, 0/10/41 | Not chosen: anonymous. |
| https://thewowdb.com/wow-forever/classes/hunter/survival/leveling/ | 25 Nov, 0/0/51 | Not chosen. |
| https://simplifiedforever.gg/guides/hunter/survival/leveling/ | 20 Dec, 7/10/34 | Rejected: partial. |
| https://chapter80.de/en/wow-forever/guides/jaeger?build=survival | no date | Rejected: undated. |
| https://wowf.io/en/leveling/hunter/survival | 19 Nov | Rejected: partial. |
| https://wowhandbook.com/classes/hunter/leveling/ | 26 Dec | Rejected: partial. |

### Order, timesaver.gg, 0/17/34 (MEASURED; ids MEASURED in DB2)

The split is Beast Mastery / Marksmanship / Survival. The page says 17 MM / 34 SV. It also has a 0/20/31 raid build
(end game, not a levelling order).

| Level | Talent | Rank reached / max | Node id | Spell id | Tab | Row gate | Points in tab before |
|---|---|---|---|---|---|---|---|
| 10-14 | Lethal Attacks | 5/5 | 105011 | 19426 | Marksmanship | 0 | 0 |
| 15-19 | Improved Tracking | 5/5 | 104996 | 24293 | Survival | 0 | 0 |
| 20-21 | Savage Strikes | 2/2 | 104993 | 19159 | Survival | 5 | 5 |
| 22-24 | Survivalist | 3/5 | 104992 | 19255 | Survival | 5 | 7 |
| 25-27 | Surefooted | 3/3 | 104987 | 19290 | Survival | 10 | 10 |
| 28-29 | Clever Traps | 2/2 | 104991 | 19239 | Survival | 10 | 13 |
| 30-34 | Predator's Edge | 5/5 | 110861 | 1310627 | Survival | 15 | 15 |
| 35 | Strider Kick | 1/1 | 104981 | 1317257 | Survival | 20 | 20 |
| 36-37 | Expose Prey | 2/2 | 104985 | 1310532 | Survival | 20 | 21 |
| 38-39 | Survivalist's Discipline | 2/2 | 110860 | 1310496 | Survival | 20 | 23 |
| 40-44 | Lightning Reflexes | 5/5 | 110859 | 19168 | Survival | 25 | 25 |
| 45 | Lacerating Strikes | 1/1 | 104984 | 1310533 | Survival | 30 | 30 |
| 46 | Resourcefulness | 1/2 | 104983 | 440529 | Survival | 20 | 31 |
| 47-48 | Survival Tactics | 2/2 | 104988 | 19376 | Survival | 15 | 32 |
| 49-53 | Careful Aim | 5/5 | 105008 | 1223984 | Marksmanship | 5 | 5 |
| 54 | Lone Wolf | 1/1 | 105007 | 415370 | Marksmanship | 10 | 10 |
| 55-57 | Improved Stings | 3/3 | 110870 | 1310661 | Marksmanship | 5 | 11 |
| 58 | Efficiency | 1/5 | 105009 | 19416 | Marksmanship | 5 | 14 |
| 59-60 | Mortal Shots | 2/5 | 105002 | 19485 | Marksmanship | 15 | 15 |

Total 51 points. Split (tree order) 0/17/34. Check: 0 errors (ranks, row gates, prerequisites, levels 10-60).
Prerequisites met: Lacerating Strikes after Expose Prey 2/2; Mortal Shots after Careful Aim 5/5.

### What guides say

- MEASURED (timesaver.gg overview): "It is the slowest Hunter spec early and plays like any Hunter until the 30s."
- WEAK (search summary only, page not read): Wowhead calls Survival by far the worst for the first 30 levels and advises
  Beast Mastery until level 32. If true, Wowhead's order differs from the table above.
- shokadezz says its route is the most common Hunter Survival levelling route on Talents Forever (their claim, not checked).

### Doubts

- The three readable orders differ a lot in the first 20 points (timesaver starts in Marksmanship with Lethal Attacks,
  the other two in Survival with Improved Tracking).

---

## General doubts

- The Blizzard hotfix post of 24 Dec was not found (one web search), so its Warrior/Hunter content is unknown. timesaver.gg
  shows "verified after 24 Dec" on the Survival overview. The tree data used here is build 71619 (22 Dec).
- Exa (search tool) ran out of credits during this job (error 402); the last checks used WebFetch/WebSearch.
- WebFetch reads pages through a small model; the chosen orders were checked for legality against DB2, which catches
  wrong ranks and gates but not two talents swapped in a legal way.
