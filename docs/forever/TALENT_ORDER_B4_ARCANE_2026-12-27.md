# WoW Forever, Mage Arcane: levelling talent order 10-60 (round B, blind check)

Date: 27 Dec 2026. Independent of round A: `TALENT_ORDER_A3_*` and the MAGE part of `Modules/ForeverTalentNext.lua` were
not opened. No code was changed.

Labels: **MEASURED** = seen in a named source, with how it was read. **DERIVED** = reasoned.

## 1. Could Wowhead itself be read?

**Not directly. The live page was not loaded with the talent list in it.**

| Route | Result (27 Dec 2026) |
|---|---|
| WebFetch, EN page (also the TW and CN versions) | Only the page header: author, date, patch. The guide body is filled in by script and was missing. |
| Exa `web_fetch_exa` (one try) | HTTP 402, no credits. |
| web.archive.org | The tool cannot fetch from it. |
| WebSearch, mode extended, limited to wowhead.com | **Returned the text of the "Talent Order" list**, quoted or summarised by the search tool. |

So every "MEASURED" on the Wowhead order below means: **indirect, through the search tool's text of this guide**. About
eight separate searches were done; those that gave levels did not contradict each other on any level (one summary had
an internal slip, see section 6). Nothing was filled in from another site.

## 2. The page

URL: https://www.wowhead.com/forever/guide/classes/mage/arcane/dps-leveling-tips

- Author: **Foolipe**. MEASURED (WebFetch, page header).
- Updated: **2026/12/05**. MEASURED (WebFetch, EN page). A search summary gave 2026/11/27 for the CN version.
- Patch shown: 1.60.1. MEASURED (WebFetch).
- Build header: "Mage 36/12/3 Required level: 60". MEASURED (search text). The transcribed list adds up to exactly that.
- Comments: a search summary mentioned 2 comments. **They could not be read**, so whether they say anything about the
  order is unknown.

## 3. Order on Wowhead (Foolipe)

Compact:

10-11 Wand Specialization 2; 12 Precision 1; 13-15 Improved Channeling 3; 16-17 Missile Barrage 2; 18-19 Arcane Subtlety 2;
20 Improved Channeling 4; 21 Arcane Blast 1; 22 Improved Channeling 5; 23-25 Arcane Concentration 3; 26 Arcane Wrath 1;
27-28 Arcane Concentration 5; 29-31 Arcane Meditation 3; 32 Precision 2; 33-37 Arcane Mind 5; 38 Presence of Mind 1;
39-41 Arcane Impact 3; 42-44 Arcane Instability 3; 45-49 Accelerant 5; 50-54 Incineration 5; 55 Arcane Power 1;
56 Precision 3; 57-58 Arcane Geometry 2; 59-60 Improved Fire Blast 2.

- Level, Talent, Rank: MEASURED (search text of the guide, 27 Dec 2026).
- Node, Spell, max rank, Row gate, Prerequisite: MEASURED (DB2 build 1.60.1.71619, tree 1112, via `tools/gamedata.py`).
- Spell = `TraitDefinition.SpellID`: one id per talent, the same for every rank.
- Row gate = points already spent in the rows above, in that talent tree / points needed.
- "Searches" = in how many separate searches the line was seen.

| Level | Talent | Rank | Node | Spell | Tree | Row gate | Prerequisite | Searches |
|---|---|---|---|---|---|---|---|---|
| 10 | Wand Specialization | 1/2 | 105815 | 6057 | Arcane | - | - | 3 |
| 11 | Wand Specialization | 2/2 | 105815 | 6057 | Arcane | - | - | 3 |
| 12 | Precision | 1/3 | 105778 | 29438 | Frost | - | - | 3 |
| 13 | Improved Channeling | 1/5 | 105813 | 11237 | Arcane | - | - | 3 |
| 14 | Improved Channeling | 2/5 | 105813 | 11237 | Arcane | - | - | 3 |
| 15 | Improved Channeling | 3/5 | 105813 | 11237 | Arcane | - | - | 3 |
| 16 | Missile Barrage | 1/2 | 105809 | 400588 | Arcane | 5/5 | - | 3 |
| 17 | Missile Barrage | 2/2 | 105809 | 400588 | Arcane | 5/5 | - | 3 |
| 18 | Arcane Subtlety | 1/2 | 105812 | 11210 | Arcane | 5/5 | - | 3 |
| 19 | Arcane Subtlety | 2/2 | 105812 | 11210 | Arcane | 5/5 | - | 2 |
| 20 | Improved Channeling | 4/5 | 105813 | 11237 | Arcane | - | - | 1 (see section 6) |
| 21 | Arcane Blast | 1/1 | 105806 | 400574 | Arcane | 10/10 | - | 2 |
| 22 | Improved Channeling | 5/5 | 105813 | 11237 | Arcane | - | - | 2 |
| 23 | Arcane Concentration | 1/5 | 105810 | 11213 | Arcane | 7/5 | - | 2 |
| 24 | Arcane Concentration | 2/5 | 105810 | 11213 | Arcane | 7/5 | - | 2 |
| 25 | Arcane Concentration | 3/5 | 105810 | 11213 | Arcane | 7/5 | - | 2 |
| 26 | Arcane Wrath | 1/1 | 113627 | 1326079 | Arcane | 15/15 | Arcane Blast 1/1 | 2 |
| 27 | Arcane Concentration | 4/5 | 105810 | 11213 | Arcane | 7/5 | - | 2 |
| 28 | Arcane Concentration | 5/5 | 105810 | 11213 | Arcane | 7/5 | - | 2 |
| 29 | Arcane Meditation | 1/3 | 105803 | 18462 | Arcane | 17/15 | Arcane Concentration 5/5 | 2 |
| 30 | Arcane Meditation | 2/3 | 105803 | 18462 | Arcane | 17/15 | Arcane Concentration 5/5 | 2 |
| 31 | Arcane Meditation | 3/3 | 105803 | 18462 | Arcane | 17/15 | Arcane Concentration 5/5 | 2 |
| 32 | Precision | 2/3 | 105778 | 29438 | Frost | - | - | 2-3 |
| 33 | Arcane Mind | 1/5 | 105800 | 11232 | Arcane | 21/20 | - | 2-3 |
| 34 | Arcane Mind | 2/5 | 105800 | 11232 | Arcane | 21/20 | - | 2-3 |
| 35 | Arcane Mind | 3/5 | 105800 | 11232 | Arcane | 21/20 | - | 2-3 |
| 36 | Arcane Mind | 4/5 | 105800 | 11232 | Arcane | 21/20 | - | 2-3 |
| 37 | Arcane Mind | 5/5 | 105800 | 11232 | Arcane | 21/20 | - | 2-3 |
| 38 | Presence of Mind | 1/1 | 105801 | 12043 | Arcane | 21/20 | - | 2-3 |
| 39 | Arcane Impact | 1/3 | 105807 | 11242 | Arcane | 16/10 | - | 2-3 |
| 40 | Arcane Impact | 2/3 | 105807 | 11242 | Arcane | 16/10 | - | 2-3 |
| 41 | Arcane Impact | 3/3 | 105807 | 11242 | Arcane | 16/10 | - | 2-3 |
| 42 | Arcane Instability | 1/3 | 105799 | 15058 | Arcane | 30/25 | - | 2-3 |
| 43 | Arcane Instability | 2/3 | 105799 | 15058 | Arcane | 30/25 | - | 2-3 |
| 44 | Arcane Instability | 3/3 | 105799 | 15058 | Arcane | 30/25 | - | 2-3 |
| 45 | Accelerant | 1/5 | 105795 | 11069 | Fire | - | - | 2-3 |
| 46 | Accelerant | 2/5 | 105795 | 11069 | Fire | - | - | 2-3 |
| 47 | Accelerant | 3/5 | 105795 | 11069 | Fire | - | - | 2-3 |
| 48 | Accelerant | 4/5 | 105795 | 11069 | Fire | - | - | 2-3 |
| 49 | Accelerant | 5/5 | 105795 | 11069 | Fire | - | - | 2-3 |
| 50 | Incineration | 1/5 | 105796 | 18459 | Fire | - | - | 2-3 |
| 51 | Incineration | 2/5 | 105796 | 18459 | Fire | - | - | 2-3 |
| 52 | Incineration | 3/5 | 105796 | 18459 | Fire | - | - | 2-3 |
| 53 | Incineration | 4/5 | 105796 | 18459 | Fire | - | - | 2-3 |
| 54 | Incineration | 5/5 | 105796 | 18459 | Fire | - | - | 2-3 |
| 55 | Arcane Power | 1/1 | 105798 | 12042 | Arcane | 33/30 | Presence of Mind 1/1 | 2-3 |
| 56 | Precision | 3/3 | 105778 | 29438 | Frost | - | - | 2-3 |
| 57 | Arcane Geometry | 1/2 | 105808 | 11247 | Arcane | 16/10 | - | 2-3 |
| 58 | Arcane Geometry | 2/2 | 105808 | 11247 | Arcane | 16/10 | - | 2-3 |
| 59 | Improved Fire Blast | 1/2 | 105797 | 11078 | Fire | 10/10 | - | 2-3 |
| 60 | Improved Fire Blast | 2/2 | 105797 | 11078 | Fire | 10/10 | - | 2-3 |

Total: 51 points, Arcane 36 / Fire 12 / Frost 3.

### What the guide says about the order

MEASURED, all through the search text of the guide:

- The order "isn't set in stone": "you can flex both the order, or go for other talents such as Improved Counterspell".
- The second Precision point: "at either level 32 or at level 27 before the mana talents is recommended". The list itself
  puts it at 32.
- Start with 2 points in Wand Specialization, then 1 in Precision (miss chance on same-level mobs from 4% to 2%).
- After Missile Barrage it recommends "the Mana Support talents, such as Arcane Concentration and Arcane Meditation".
- Accelerant and Incineration are Fire talents, taken because they help Arcane Wrath and Arcane Blast.

Do not mix this up with Foolipe's separate Forever talent-builds page (PvE raid, updated 2026/12/13), which has another
order. MEASURED (search text).

## 4. Check against DB2 (build 1.60.1.71619, tree 1112)

Tree 1112 has 53 nodes and 7 prerequisite edges. MEASURED (`tools/gamedata.py`, wago.tools CSV).

- **Wowhead order: 51 points, 0 errors.** No rank above its maximum, no row opened too early, no missing prerequisite,
  no level skipped or doubled. MEASURED (own script that walks the list point by point).
- The alternative with Precision 2 at level 27 (then Arcane Concentration 28-29, Arcane Meditation 30-32): 0 errors.
- Positive control: three deliberately wrong lists (row too early, prerequisite missing, rank over maximum) were each
  reported as an error, so the check can fail.
- Row gates in the data: 5, 10, 15, 20, 25, 30 points. The condition counts the points in the **rows above** (a node
  group), not all points in that tree. The node groups are MEASURED; that the client counts it this way is DERIVED.
- Prerequisites used: Arcane Blast -> Arcane Wrath, Arcane Concentration -> Arcane Meditation, Presence of Mind ->
  Arcane Power. Edges are MEASURED. That the first talent must be at full rank is DERIVED; the list meets that strict
  reading anyway.
- Not checked: table `TraitNodeXTraitCond` gives HTTP 400 for this build. Conditions attached directly to one node
  (rather than to a node group) could therefore not be seen.

DB2 proves the order is **possible**, not that it is what the page says.

## 5. Cross-check: grindclassic.com (a different order, NOT Wowhead)

URL: https://grindclassic.com/wow-forever/leveling/mage/arcane/ . MEASURED (WebFetch, 27 Dec 2026): page dated 13 Dec 2026,
no author named. It credits a Mobalytics guide (4 Dec), Wowhead Foolipe (5 Dec) and Icy Veins Farmerfarms (19 Nov), so it
is not an independent source for the build.

Compact:

10-11 Wand Specialization 2; 12-14 Improved Channeling 3; 15-16 Missile Barrage 2; 17 Precision 1; 18-19 Arcane Subtlety 2;
20 Improved Channeling 4; 21 Arcane Blast 1; 22 Improved Channeling 5; 23-25 Arcane Concentration 3; 26 Arcane Wrath 1;
27 Precision 2; 28-29 Arcane Concentration 5; 30-31 Arcane Meditation 2; 32 Presence of Mind 1; 33 Arcane Meditation 3;
34-36 Arcane Impact 3; 37-41 Arcane Mind 5; 42 Arcane Power 1; 43-45 Arcane Instability 3; 46-50 Accelerant 5;
51-55 Incineration 5; 56 Precision 3; 57-58 Arcane Geometry 2; 59-60 Improved Fire Blast 2.

| Level | Talent | Rank | Node | Spell |
|---|---|---|---|---|
| 10-11 | Wand Specialization | 1-2/2 | 105815 | 6057 |
| 12-14 | Improved Channeling | 1-3/5 | 105813 | 11237 |
| 15-16 | Missile Barrage | 1-2/2 | 105809 | 400588 |
| 17 | Precision | 1/3 | 105778 | 29438 |
| 18-19 | Arcane Subtlety | 1-2/2 | 105812 | 11210 |
| 20 | Improved Channeling | 4/5 | 105813 | 11237 |
| 21 | Arcane Blast | 1/1 | 105806 | 400574 |
| 22 | Improved Channeling | 5/5 | 105813 | 11237 |
| 23-25 | Arcane Concentration | 1-3/5 | 105810 | 11213 |
| 26 | Arcane Wrath | 1/1 | 113627 | 1326079 |
| 27 | Precision | 2/3 | 105778 | 29438 |
| 28-29 | Arcane Concentration | 4-5/5 | 105810 | 11213 |
| 30-31 | Arcane Meditation | 1-2/3 | 105803 | 18462 |
| 32 | Presence of Mind | 1/1 | 105801 | 12043 |
| 33 | Arcane Meditation | 3/3 | 105803 | 18462 |
| 34-36 | Arcane Impact | 1-3/3 | 105807 | 11242 |
| 37-41 | Arcane Mind | 1-5/5 | 105800 | 11232 |
| 42 | Arcane Power | 1/1 | 105798 | 12042 |
| 43-45 | Arcane Instability | 1-3/3 | 105799 | 15058 |
| 46-50 | Accelerant | 1-5/5 | 105795 | 11069 |
| 51-55 | Incineration | 1-5/5 | 105796 | 18459 |
| 56 | Precision | 3/3 | 105778 | 29438 |
| 57-58 | Arcane Geometry | 1-2/2 | 105808 | 11247 |
| 59-60 | Improved Fire Blast | 1-2/2 | 105797 | 11078 |

- DB2 check: 51 points, 36/12/3, 0 errors. MEASURED (same script).
- Same end build as Wowhead, but 35 of the 51 levels differ. Equal are 10-11, 18-26 and 56-60. MEASURED (same script).
- Main differences: Precision at 17 and 27 (Wowhead 12 and 32), Presence of Mind at 32 (Wowhead 38), Arcane Impact before
  Arcane Mind (Wowhead the other way round), Arcane Power at 42 (Wowhead 55).
- The page contradicts itself: its text puts the third Precision point at 51-55, its table at 56. MEASURED (WebFetch).

## 6. Doubts

1. **Wowhead was read indirectly.** One look at the page in a real browser would settle it. Until then the list is
   "the search tool's text of the guide", not a page someone saw.
2. **Levels 39-57 are the least firm.** One of the searches said its text was cut off and could not confirm each single
   rank there. The others gave the ranges, without contradiction.
3. **Level 20 was seen in one search only.** It is also fixed by the rest (DERIVED): rank 3 of Improved Channeling is at
   15, rank 5 at 22, every other level in between is taken, and Arcane Blast at 21 needs exactly that tenth point.
4. One search summary wrote Arcane Subtlety "Ranks 2-3" for 18-19 and corrected itself to 1-2. DB2 gives a maximum of 2,
   so 1-2 is right.
5. The two comments on the page are unread.
6. A newer build or page update after 5 Dec 2026 could change the order. This check covers DB2 build 1.60.1.71619 only.
