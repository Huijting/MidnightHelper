# Talent order research, round A2: Rogue Assassination and Subtlety, Shaman Elemental (WoW Forever)

Date: 2026-12-27. Game: WoW Forever 1.60.x. Read-only research; no code changed.
MEASURED = seen in a named, dated source or in DB2. DERIVED = reasoned.

## Method and checks

- Ids: wago DB2, Forever build 1.60.1.71619 (SpellName, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry,
  TraitNode, TraitEdge, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond). ROGUE tree 1111, SHAMAN 1082. MEASURED.
- Row gate = TraitCond SpentAmountRequired (MEASURED). That it counts points in the same tab is DERIVED (the stricter
  reading; all orders below pass it).
- TraitNodeXTraitCond returns HTTP 400 for this build, so only group conditions were read. MEASURED.
- Every order below was checked point by point: talent exists in the class tree, max rank, row gate, prerequisite,
  51 points. 0 violations. The checker was tested with deliberately illegal orders and did complain. MEASURED.
- The chosen orders were compared level by level with the fetched page text: Assassination and Elemental (wfg) 51/51,
  Subtlety 51/51. Elemental Wowhead 49/51 (the extract omits the labels for levels 10-11). MEASURED.
- Spell id = the SpellID on the talent's trait definition. MEASURED.
- Dec 15 hotfixes (Warcraft Tavern, 15 Dec, read through a summarising fetch tool): Shaman changes listed are Riptide,
  Purification, Tidal Focus (healing spells 2-10%, was 1-5%) and Mana Tide Totem; no Rogue changes listed. MEASURED for
  what the summary returned; the article itself was not read line by line.
  https://www.warcrafttavern.com/forever/news/class-adjustments-raid-nerfs-wow-forever-hotfixes-for-december-15/

## 1. Rogue ASSASSINATION

### Verdict

FOUND. Chosen: timesaver.gg. Caveat: this levelling build STARTS in Combat (levels 12-22) and is 31/16/4.
It is not an "Assassination first" order. MEASURED.

### Sources

| Source | Author, date | Used? | Why |
|---|---|---|---|
| https://timesaver.gg/guides/wow-forever/rogue/assassination/talents | Sam Okonkwo, reviewed by Naz; updated 8 Dec, "verified after hotfixes 24 Dec" | CHOSEN | named author and reviewer, level by level |
| https://foreverstacks.com/rotations/rogue/assassination/leveling/ | checked 21 Dec, client 1.60.1.71346 | supports | list identical to timesaver, so probably not independent (DERIVED) |
| https://wowforeverguides.com/classes/rogue/assassination | Harenil; 27 Sep, updated 24 Dec | alternative | has a point order 10-60, 31/20/0; calls itself an example, "not a measured damage ranking" |
| https://topbuilds.gg/wow-forever/rogue/assassination/ | "TopBuilder"; 23 Dec | alternative | 36/15/0, ordered; no real author |
| https://grindclassic.com/wow-forever/leveling/rogue/assassination/ | copy of Mobalytics (Djexde); 9 Nov | not chosen | older than the 25 Nov changes; 34/12/5 |
| https://www.wowhead.com/forever/guide/classes/rogue/assassination/dps-leveling-tips | warstry; 2 Dec | not used | full order could not be retrieved |
| https://thewowdb.com/wow-forever/classes/rogue/assassination/leveling/ | 25 Nov | REJECTED | uses Improved Eviscerate and Murder, not in the Forever tree |
| https://www.warcrafttavern.com/forever/guides/rogue-leveling/ | Nevermore, no date | REJECTED | no point order; names talents not in the tree |
| https://www.icy-veins.com/wow-forever/assassination-rogue-leveling | - | not read | HTTP 403 |
| Maxroll assassination levelling | - | REJECTED | retail 12.1.7 page |
| https://www.method.gg/wow-forever/wow-forever-rogue-leveling-guide-and-talents | Reholy; 14 Nov | advice only | no Assassination order per level |

### What guides recommend (MEASURED as read)

Method: "I recommend Combat for solo players, and Subtlety if grouped." Wowhead (via a search summary): Assassination
is by far the least viable levelling option. Warcraft Tavern: not recommended as a starter build.

### Chosen order (timesaver)

| Levels | Talent | Rank after step | Max | Node id | Spell id |
|---|---|---|---|---|---|
| 10-11 | Remorseless Attacks | 2 | 2 | 105723 | 14144 |
| 12-13 | Efficient Strikes | 2 | 2 | 105741 | 13732 |
| 14-16 | Coup de Grace | 3 | 3 | 105708 | 14162 |
| 17-19 | Puncturing Wounds | 3 | 3 | 105719 | 1224716 |
| 20-22 | Precision | 3 | 3 | 105737 | 13705 |
| 23-25 | Malice | 3 | 5 | 105722 | 14138 |
| 26-28 | Improved Slice and Dice | 3 | 3 | 105739 | 14165 |
| 29-30 | Ruthlessness | 2 | 3 | 105721 | 14156 |
| 31-32 | Malice | 5 | 5 | 105722 | 14138 |
| 33-34 | Lethality | 2 | 2 | 105716 | 14128 |
| 35 | Ruthlessness | 3 | 3 | 105721 | 14156 |
| 36 | Cold Blood | 1 | 1 | 105715 | 14177 |
| 37-38 | Endurance | 2 | 2 | 105736 | 13742 |
| 39-40 | Deflection | 2 | 3 | 105738 | 13713 |
| 41 | Flawless Execution | 1 | 1 | 108100 | 1310711 |
| 42-45 | Improved Poisons | 4 | 5 | 105713 | 14113 |
| 46 | Venom | 1 | 1 | 105712 | 1329328 |
| 47-51 | Relentless Strikes | 5 | 5 | 113633 | 14179 |
| 52-54 | Seal Fate | 3 | 3 | 105710 | 14186 |
| 55 | Improved Poisons | 5 | 5 | 105713 | 14113 |
| 56 | Mutilate | 1 | 1 | 105709 | 399956 |
| 57-60 | Opportunity | 4 | 5 | 105760 | 14057 |

Total 51 points (level 60). Split tab1/tab2/tab3: 31/16/4. MEASURED (script count).

### Alternative: Assassination first (wowforeverguides, Harenil)

31/20/0: Malice 10-14, Ruthlessness 15-17, Improved Slice and Dice 18-19, Lethality 20-21, Vigor 22-23, Blood Splatter 24, Improved Poisons 25-29, Venom 30, Relentless Strikes 31-34, Seal Fate 35-37, Relentless Strikes 38, Cold Blood 39, Mutilate 40, Coup de Grace 41-43, Efficient Strikes 44-45, Precision 46-48, Lightning Reflexes 49-50, Puncturing Wounds 51-53, Composure 54-55, Weapon Expertise 56-57, Endurance 58-59, Flawless Execution 60

Gate and prerequisite check: both pass (MEASURED).

### Doubts

- The chosen order puts the player's first points mostly in Combat; an addon label "Assassination" may confuse (DERIVED).
- Guides disagree a lot on this direction; no source showed tested levelling speed.

## 2. Rogue SUBTLETY

### Verdict

FOUND. Chosen: Wowhead (warstry, updated 24 Dec), 7/13/31.

### Sources

| Source | Author, date | Used? | Why |
|---|---|---|---|
| https://www.wowhead.com/forever/guide/classes/rogue/subtlety/dps-leveling-tips | warstry, reviewed by Simonize; 24 Dec | CHOSEN | newest, named; full list read through Exa page extract |
| https://timesaver.gg/guides/wow-forever/rogue/subtlety/talents | Sam Okonkwo; 8 Dec | alternative | ordered, 9/21/21 |
| https://azerothguide.com/classes/rogue/subtlety/ | Calder; 26 Dec, build 71037 | not chosen | ordered, 13/5/33, says "Not tested in game yet" |
| https://neverff.com/wow-forever/specs/rogue/subtlety | no author; 22 Dec | not chosen | ordered, 16/4/31, no named author |
| https://wow-forever.gg/guides/rogue/leveling/subtlety/ | site team; 12 Dec | not chosen | ordered, 0/20/31 |
| https://wowforeverclasses.com/classes/rogue/subtlety/leveling | compilation; 23 Nov | not checked | not transcribed |
| https://grindclassic.com/wow-forever/leveling/rogue/subtlety/ | Mobalytics copy; 13 Nov | not checked | not transcribed, older |

### What guides recommend (MEASURED as read)

Method: Subtlety if you level in a group, Combat solo. Wowhead itself: the first 18 levels look very similar to Combat.

### Chosen order (Wowhead)

| Levels | Talent | Rank after step | Max | Node id | Spell id |
|---|---|---|---|---|---|
| 10-11 | Efficient Strikes | 2 | 2 | 105741 | 13732 |
| 12-13 | Remorseless Attacks | 2 | 2 | 105723 | 14144 |
| 14-18 | Opportunity | 5 | 5 | 105760 | 14057 |
| 19-20 | Dirty Deeds | 2 | 2 | 105745 | 14082 |
| 21-23 | Camouflage | 3 | 3 | 105756 | 13975 |
| 24-26 | Serrated Blades | 3 | 3 | 105752 | 14171 |
| 27 | Premeditation | 1 | 1 | 105743 | 14183 |
| 28 | Initiative | 1 | 3 | 105755 | 13976 |
| 29 | Ghostly Strike | 1 | 1 | 105754 | 14278 |
| 30-31 | Initiative | 3 | 3 | 105755 | 13976 |
| 32-33 | Elusiveness | 2 | 2 | 105753 | 13981 |
| 34 | Hemorrhage | 1 | 1 | 105748 | 16511 |
| 35 | Preparation | 1 | 1 | 105746 | 14185 |
| 36-37 | Dirty Tricks | 2 | 2 | 105757 | 1224782 |
| 38 | Quick Getaway | 1 | 2 | 110867 | 1310728 |
| 39-43 | Boot Knife | 5 | 5 | 105750 | 1329286 |
| 44 | Death Mark | 1 | 1 | 110866 | 1316709 |
| 45-47 | Coup de Grace | 3 | 3 | 105708 | 14162 |
| 48-52 | Malice | 5 | 5 | 105722 | 14138 |
| 53-55 | Deflection | 3 | 3 | 105738 | 13713 |
| 56-57 | Lightning Reflexes | 2 | 5 | 113398 | 13712 |
| 58 | Riposte | 1 | 1 | 105735 | 14251 |
| 59-60 | Endurance | 2 | 2 | 105736 | 13742 |

Total 51 points (level 60). Split tab1/tab2/tab3: 7/13/31. MEASURED (script count).

Gate and prerequisite check: pass (MEASURED). First Subtlety point at level 14 (opening is Efficient Strikes,
Remorseless Attacks).

### Alternative: timesaver (8 Dec)

9/21/21: Remorseless Attacks 10-11, Efficient Strikes 12-13, Opportunity 14-18, Improved Ambush 19-21, Camouflage 22-23, Initiative 24-26, Premeditation 27, Serrated Blades 28, Ghostly Strike 29, Serrated Blades 30-31, Elusiveness 32-33, Hemorrhage 34, Coup de Grace 35-37, Precision 38-40, Deflection 41-43, Riposte 44, Composure 45-46, Endurance 47, Flawless Execution 48, Weapon Expertise 49-50, Aggression 51-52, Blade Flurry 53, Malice 54-58, Ruthlessness 59-60

### Doubts

- A search summary mentioned a Wowhead comment saying the embedded build places Remorseless Attacks at 52-53 and
  Efficient Strikes at 55-56. NOT verified; the list read here has them at 10-13.
- Quick Getaway gets only 1 of 2 ranks (level 38) in the Wowhead list. That is as the source gives it.
- The five sources disagree clearly (splits from 0/20/31 to 16/4/31).

## 3. Shaman ELEMENTAL

### Verdict

FOUND, several orders. Proposed: wowforeverguides (Harenil), 41/5/5, because it is dated 24 Dec, has a named author and
puts points in Elemental from level 10 (DERIVED choice). Its honest limit: "verified allocations, not in-game leveling
speed tests". Its order equals the wofwforever.com list of 14 Nov, so it was probably not recalculated after the later
class changes (DERIVED).

The earlier note that timesaver.gg is the one guide levelling Shaman as Elemental no longer holds: at least wfg, wofw,
wow-forever.gg, neverff, topbuilds and Wowhead also give an Elemental order. MEASURED.

### Sources

| Source | Author, date | Used? | Why |
|---|---|---|---|
| https://wowforeverguides.com/leveling/shaman/elemental | Harenil; 8 Nov, updated 24 Dec, build 71139 | CHOSEN | see verdict |
| https://www.wowhead.com/forever/guide/classes/shaman/elemental/dps-leveling-tips | Lucenia; 5 Dec | strong alternative | known site, but 8 Restoration points first (first Elemental point at 18) |
| https://wofwforever.com/en/guides/wow-forever-shaman-leveling-talents/ | Seren, revision 2; 14 Nov | supports wfg | identical list, not independent (DERIVED) |
| https://wow-forever.gg/guides/shaman/leveling/elemental/ | site; 12 Dec | supports | 31/9/11; same first 14 points as wfg |
| https://timesaver.gg/guides/wow-forever/shaman/elemental/talents | Sam Okonkwo, reviewed by Sarcs; 8 Dec, verified 16 Dec | not chosen | 33/7/11, starts with 11 Restoration points; which of its two levelling builds the per-level list belongs to is DERIVED (the alternative) |
| https://neverff.com/wow-forever/specs/shaman/elemental | no author; 22 Dec | not chosen | 31/9/11, after Dec 15, no author |
| https://topbuilds.gg/wow-forever/shaman/elemental/ | "TopBuilder"; 23 Dec | not chosen | 35/0/16, no real author |
| https://grindclassic.com/wow-forever/leveling/shaman/elemental/ | Mobalytics (Babyhoof 6 Nov) copy; 22 Nov | not checked | not transcribed, older |
| https://mobalytics.gg/wow-forever/classes/elemental-shaman-leveling-guide | Tiqqle; updated 17 Dec | not read | HTTP 403 to script; worth a look in a browser |
| https://thewowdb.com/wow-forever/classes/shaman/elemental/leveling/ | 25 Nov | doubtful | mentions Lava Burst / Elemental Mastery; not checked in detail |

### What guides recommend (MEASURED as read)

Most level as Enhancement. wofwforever: Enhancement for a first Shaman or long solo play. neverff: "Elemental levels fine
now that Lightning Bolt hits harder, but it drinks a lot. Many players level as Enhancement and switch to Elemental for
groups." Wowhead level 20/30 guides (via search summary): most players recommend Enhancement until the late 30s-40s.
wowforeverguides: choose by play style, no logged comparison.

### Proposed order (wowforeverguides)

| Levels | Talent | Rank after step | Max | Node id | Spell id |
|---|---|---|---|---|---|
| 10-14 | Convection | 5 | 5 | 104773 | 16039 |
| 15-17 | Elemental Alacrity | 3 | 3 | 104771 | 16578 |
| 18-19 | Concussion | 2 | 5 | 104772 | 16035 |
| 20 | Elemental Focus | 1 | 1 | 104768 | 16164 |
| 21-23 | Concussion | 5 | 5 | 104772 | 16035 |
| 24 | Reverberation | 1 | 5 | 104767 | 16040 |
| 25 | Earthbound | 1 | 1 | 104762 | 1222988 |
| 26-28 | Eye of the Storm | 3 | 3 | 104763 | 29062 |
| 29 | Reverberation | 2 | 5 | 104767 | 16040 |
| 30 | Call of Thunder | 1 | 1 | 104760 | 16120 |
| 31-33 | Lightning Overload | 3 | 3 | 104759 | 408438 |
| 34 | Elemental Reach | 1 | 2 | 104761 | 28999 |
| 35-39 | Elemental Fury | 5 | 5 | 104766 | 16089 |
| 40 | Lightning Mastery | 1 | 1 | 104758 | 16166 |
| 41-45 | Thundering Strikes | 5 | 5 | 104753 | 16255 |
| 46-48 | Reverberation | 5 | 5 | 104767 | 16040 |
| 49 | Elemental Reach | 2 | 2 | 104761 | 28999 |
| 50-52 | Call of Flame | 3 | 3 | 104770 | 16038 |
| 53-55 | Elemental Warding | 3 | 3 | 104765 | 28996 |
| 56-60 | Tidal Focus | 5 | 5 | 104729 | 16179 |

Total 51 points (level 60). Split tab1/tab2/tab3: 41/5/5. MEASURED (script count).

Gate and prerequisite check: pass (MEASURED).

### Alternative: Wowhead (Lucenia, 5 Dec)

31/4/16: Tidal Focus 10-14, Mindfulness 15-17, Concussion 18-22, Elemental Alacrity 23-25, Call of Flame 26-28, Elemental Focus 29, Convection 30-32, Earthbound 33, Eye of the Storm 34-36, Trial by Fire 37, Call of Thunder 38, Lightning Overload 39-41, Trial by Fire 42, Elemental Fury 43-47, Lightning Mastery 48, Totemic Focus 49-50, Water Shield 51, Totemic Focus 52-54, Natural Grace 55, Mana Tide Totem 56, Thundering Strikes 57-60

### Doubts

- The sources disagree strongly on the first 8-11 points (Elemental damage versus Restoration mana first). This is a
  choice for the maintainer.
- The Wowhead page header gives 31/4/16; a search summary of its text mentioned 8 Restoration points (the opening only).

## Not checked

- Nothing was tested in game; no source showed measured levelling speed.
- Spell level requirements (SpellLevels) were not checked, only tree gates, prerequisites and max ranks.
- TraitNodeXTraitCond (HTTP 400): any per-node condition there is unknown.
- Wowhead Assassination full order, Mobalytics and Icy Veins pages: not read.
- Only Wowhead, timesaver (Assassination) and wowforeverguides (Elemental) lists were compared by script with the page
  text; the other orders were transcribed once by hand.
- Exa ran out of credits during this research (HTTP 402); later reads used a plain fetch and WebFetch/WebSearch.
