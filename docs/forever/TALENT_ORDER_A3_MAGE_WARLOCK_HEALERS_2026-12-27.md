# A3: WoW Forever levelling talent orders (Mage Arcane and Fire, Warlock Demonology, Holy Paladin, Discipline Priest)

Round A, one fact-finding pass, 27 Dec 2026. Not yet checked by a round B. No code or existing doc was changed.

## How to read this

- MEASURED = seen in a named, dated source. DERIVED = reasoned or computed from measured data.
- "Fetched" = read with WebFetch (a small model reads the page and returns the text; not the raw HTML).
- "Search text" = page text captured by the search engine on 27 Dec. Used for Wowhead and the Mobalytics Kargoz page, because WebFetch shows no talent table on Wowhead and gets 403 on Mobalytics. For the three chosen Wowhead orders the script compared the captured text level by level with the order below: 51 of 51 levels, 0 differences.
- IDs, max ranks, row gates and prerequisites: DB2 tables of Forever build 1.60.1.71619 (wago.tools, via tools/gamedata.py). MEASURED. Trees: MAGE 1112, WARLOCK 1116, PALADIN 1100, PRIEST 1114.
- Legality check (every step: talent exists in that class tree, rank not over max, enough points already in that tree, prerequisite full): DERIVED by script. Control: a deliberately illegal order was flagged. As a second control, 144 existing S(node, spell, name) entries for these four classes in Modules/ForeverTalentNext.lua match the same tree dump, 0 mismatches.
- "Need" = points that must already be in that tree before the first point of that row.

## Summary

| Direction | Order found | Chosen source | Points | Second source |
|---|---|---|---|---|
| Mage Arcane | yes | Wowhead, Foolipe, 5 Dec | 51 (36 Arcane, 12 Fire, 3 Frost) | GrindClassic 13 Dec (from Mobalytics) |
| Mage Fire | yes | Wowhead, Foolipe, 5 Dec | 51 (31 Fire, 18 Arcane, 2 Frost) | simplifiedforever 20 Dec |
| Warlock Demonology | yes | Wowhead, Zephan, 22 Dec | 51 (31 Demo, 20 Affli) | timesaver 26 Dec; Kargoz 17 Dec |
| Paladin Holy | yes, one source | timesaver, Sam Okonkwo, 26 Dec | 51 (31 Holy, 8 Prot, 12 Ret) | none with a full order |
| Priest Discipline | yes, one source | timesaver, Sam Okonkwo, 26 Dec | 51 (36 Disc, 15 Holy) | none with a full order |

## 1. Mage Arcane

### Sources

| Source | Author, date | Verdict |
|---|---|---|
| https://www.wowhead.com/forever/guide/classes/mage/arcane/dps-leveling-tips | Foolipe, 5 Dec 2026 | USED, chosen. Point by point. Search text. |
| https://grindclassic.com/wow-forever/leveling/mage/arcane/ | updated 13 Dec, credits Mobalytics Arcane guide by "Avoid" (4 Dec) | Usable, second. Point by point. Fetched. |
| https://warcraftmaps.com/talents/mage/arcane | Miisuto, 16 Dec, build 71427, order taken from wowhandbook | Legal, not chosen: second-hand order, different end build (below). Search text. |
| https://timesaver.gg/guides/wow-forever/mage/arcane | Sam Okonkwo, 26 Dec | No order, only an end build 35/5/11. Fetched. |
| wow-forever.gg (12 Dec), kami-labs.fr (12 Nov) | | Level ranges only. Not used. |
| wowforeverbis.com | 5 Dec, says it is based on Icy Veins | Derivative, not fully read. Not used. |
| wowforeverguides.com | Harenil, 18 Dec | Bands only, not an order. |
| stillsixty.com (2 Nov), theforeverguides.com (31 Oct) | | Rejected: older than 25 Nov. |
| mobalytics.gg page itself, icy-veins.com | | Not readable (403). |

### Chosen order (Wowhead, Foolipe)

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-11 | Wand Specialization | 2/2 | Arcane | 0 | 105815 | 6057 |
| 12 | Precision | 1/3 | Frost | 0 | 105778 | 29438 |
| 13-15 | Improved Channeling | 3/5 | Arcane | 0 | 105813 | 11237 |
| 16-17 | Missile Barrage | 2/2 | Arcane | 5 | 105809 | 400588 |
| 18-19 | Arcane Subtlety | 2/2 | Arcane | 5 | 105812 | 11210 |
| 20 | Improved Channeling | 4/5 | Arcane | 0 | 105813 | 11237 |
| 21 | Arcane Blast | 1/1 | Arcane | 10 | 105806 | 400574 |
| 22 | Improved Channeling | 5/5 | Arcane | 0 | 105813 | 11237 |
| 23-25 | Arcane Concentration | 3/5 | Arcane | 5 | 105810 | 11213 |
| 26 | Arcane Wrath | 1/1 | Arcane | 15 | 113627 | 1326079 |
| 27-28 | Arcane Concentration | 5/5 | Arcane | 5 | 105810 | 11213 |
| 29-31 | Arcane Meditation | 3/3 | Arcane | 15 | 105803 | 18462 |
| 32 | Precision | 2/3 | Frost | 0 | 105778 | 29438 |
| 33-37 | Arcane Mind | 5/5 | Arcane | 20 | 105800 | 11232 |
| 38 | Presence of Mind | 1/1 | Arcane | 20 | 105801 | 12043 |
| 39-41 | Arcane Impact | 3/3 | Arcane | 10 | 105807 | 11242 |
| 42-44 | Arcane Instability | 3/3 | Arcane | 25 | 105799 | 15058 |
| 45-49 | Accelerant | 5/5 | Fire | 0 | 105795 | 11069 |
| 50-54 | Incineration | 5/5 | Fire | 0 | 105796 | 18459 |
| 55 | Arcane Power | 1/1 | Arcane | 30 | 105798 | 12042 |
| 56 | Precision | 3/3 | Frost | 0 | 105778 | 29438 |
| 57-58 | Arcane Geometry | 2/2 | Arcane | 10 | 105808 | 11247 |
| 59-60 | Improved Fire Blast | 2/2 | Fire | 10 | 105797 | 11078 |

Total 51 points (Arcane 36, Frost 3, Fire 12). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### Second source (GrindClassic / Mobalytics)

10-11 Wand Specialization 2; 12-14 Improved Channeling 3; 15-16 Missile Barrage 2; 17 Precision 1; 18-19 Arcane Subtlety 2; 20 Improved Channeling 4; 21 Arcane Blast 1; 22 Improved Channeling 5; 23-25 Arcane Concentration 3; 26 Arcane Wrath 1; 27 Precision 2; 28-29 Arcane Concentration 5; 30-31 Arcane Meditation 2; 32 Presence of Mind 1; 33 Arcane Meditation 3; 34-36 Arcane Impact 3; 37-41 Arcane Mind 5; 42 Arcane Power 1; 43-45 Arcane Instability 3; 46-50 Accelerant 5; 51-55 Incineration 5; 56 Precision 3; 57-58 Arcane Geometry 2; 59-60 Improved Fire Blast 2. Total 51 (Arcane 36, Frost 3, Fire 12), 0 errors.

Final ranks, Wowhead vs GrindClassic: none (DERIVED). "none" means the two differ only in the order of the steps.

warcraftmaps: 10-11 Wand Specialization 2; 12-16 Improved Channeling 5; 17-18 Missile Barrage 2; 19-20 Arcane Subtlety 2; 21 Arcane Blast 1; 22-24 Arcane Concentration 3; 25 Arcane Wrath 1; 26-27 Arcane Concentration 5; 28-30 Arcane Meditation 3; 31-32 Precision 2; 33-36 Arcane Mind 4; 37-39 Arcane Instability 3; 40 Arcane Mind 5; 41 Presence of Mind 1; 42-44 Arcane Impact 3; 45 Arcane Power 1; 46-50 Accelerant 5; 51-55 Incineration 5; 56-57 Flame Throwing 2; 58-60 Improved Flamestrike 3. Total 51 (Arcane 34, Frost 2, Fire 15), 0 errors. Final ranks, Wowhead vs warcraftmaps: Arcane Geometry 2 vs 0, Flame Throwing 0 vs 2, Improved Fire Blast 2 vs 0, Improved Flamestrike 0 vs 3, Precision 3 vs 2.

### What guides say

- timesaver (fetched): Arcane is a "low-effort questing spec"; it recommends Frost for new mages. MEASURED.
- Most guides level Mage as Frost: this is the existing note in ForeverTalentNext.lua ("Nearly every guide levels as Frost; one Mobalytics guide levels as Arcane"). I did not recount it. Note that Wowhead now has Arcane and Fire levelling pages with full orders too, so "one Mobalytics guide" is out of date as wording (DERIVED).

### Doubts

- Chosen page is dated 5 Dec. Another source mentions "December 15 class changes" (neverff, a warlock page); I did not check what changed for Mage. All steps are still legal in build 1.60.1.71619 (DERIVED). Legal does not prove the advice is current.

## 2. Mage Fire

### Sources

| Source | Author, date | Verdict |
|---|---|---|
| https://www.wowhead.com/forever/guide/classes/mage/fire/dps-leveling-tips | Foolipe, 5 Dec | USED, chosen. Point by point. Search text. |
| https://timesaver.gg/guides/wow-forever/mage/fire | Sam Okonkwo, 26 Dec | Identical to Wowhead level for level. Fetched. Probably not independent (DERIVED). |
| https://simplifiedforever.gg/guides/mage/fire/leveling/ | no author, 20 Dec (version 1.60.1.71542) | Usable, a different order. Fetched. |
| kami-labs.fr | 12 Nov | Ranges, older. |
| foreverwow.com | Garazon, 7 Nov | Own untested suggestion, ends at 47. Rejected. |
| warcraftmaps.com (16 Dec), foreversixty.gg (undated) | | Only partly seen. Not used. |
| wowforeverguides.com | | Bands only. |

### Chosen order (Wowhead, Foolipe)

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-14 | Accelerant | 5/5 | Fire | 0 | 105795 | 11069 |
| 15 | Precision | 1/3 | Frost | 0 | 105778 | 29438 |
| 16-20 | Incineration | 5/5 | Fire | 0 | 105796 | 18459 |
| 21 | Pyroblast | 1/1 | Fire | 10 | 105790 | 11366 |
| 22-23 | Improved Fire Blast | 2/2 | Fire | 10 | 105797 | 11078 |
| 24-25 | Ignite | 2/5 | Fire | 5 | 105794 | 11119 |
| 26 | Heating Up | 1/1 | Fire | 15 | 105786 | 400624 |
| 27-29 | Ignite | 5/5 | Fire | 5 | 105794 | 11119 |
| 30-34 | Improved Channeling | 5/5 | Arcane | 0 | 105813 | 11237 |
| 35-36 | Missile Barrage | 2/2 | Arcane | 5 | 105809 | 400588 |
| 37-38 | Arcane Subtlety | 2/2 | Arcane | 5 | 105812 | 11210 |
| 39-40 | Flame Throwing | 2/2 | Fire | 5 | 105793 | 11100 |
| 41-43 | Critical Mass | 3/3 | Fire | 20 | 105784 | 11115 |
| 44 | Burning Soul | 1/3 | Fire | 10 | 105789 | 11083 |
| 45-47 | Fire Power | 3/3 | Fire | 25 | 105782 | 11124 |
| 48-49 | Burning Soul | 3/3 | Fire | 10 | 105789 | 11083 |
| 50 | Combustion | 1/1 | Fire | 30 | 105781 | 11129 |
| 51 | Precision | 2/3 | Frost | 0 | 105778 | 29438 |
| 52-56 | Arcane Concentration | 5/5 | Arcane | 5 | 105810 | 11213 |
| 57 | Arcane Blast | 1/1 | Arcane | 10 | 105806 | 400574 |
| 58-60 | Arcane Meditation | 3/3 | Arcane | 15 | 105803 | 18462 |

Total 51 points (Fire 31, Frost 2, Arcane 18). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### Second source (simplifiedforever)

10-14 Accelerant 5; 15-16 Flame Throwing 2; 17-19 Impact 3; 20 Pyroblast 1; 21-23 Burning Soul 3; 24 Ignite 1; 25 Heating Up 1; 26-28 Master of Elements 3; 29 Ignite 2; 30 Blast Wave 1; 31-33 Critical Mass 3; 34-36 Ignite 5; 37-39 Fire Power 3; 40 Combustion 1; 41-42 Wand Specialization 2; 43-45 Improved Channeling 3; 46-47 Missile Barrage 2; 48-52 Arcane Concentration 5; 53 Arcane Geometry 1; 54-55 Improved Channeling 5; 56-57 Arcane Meditation 2; 58-60 Precision 3. Total 51 (Fire 31, Arcane 17, Frost 3), 0 errors.

### What guides say

- timesaver (fetched): Fire is "Good but not amazing" for levelling, with a "Slow start before level 26". MEASURED.
- Most guides recommend Frost for levelling (see Mage Arcane, existing module note).

### Doubts

- The two real orders disagree a lot early: Wowhead takes Pyroblast at 21 after Incineration; simplifiedforever takes Flame Throwing and Impact and Pyroblast at 20. Do not mix them.

## 3. Warlock Demonology

### Sources

| Source | Author, date | Verdict |
|---|---|---|
| https://www.wowhead.com/forever/guide/classes/warlock/demonology/dps-leveling-tips | Zephan, 22 Dec | USED, chosen. Point by point. Search text; date re-checked by fetch. |
| https://timesaver.gg/guides/wow-forever/warlock/demonology | Sam Okonkwo, 26 Dec | Usable alternative 15/36/0. Fetched. |
| https://mobalytics.gg/wow-forever/profile/kargoz/classes/1-60-demonology-warlock-leveling-guide-talents-rotation-wands-tips-and-tricks | Kargoz, updated 17 Dec | Usable, but stops at 50 points (level 60 = "flexible"). Search text. |
| elitistgaming.com (26 Nov) | boost-selling site | Rejected: weak source. |
| shokadezz.com (7 Dec, build 71309) | | Older build, not used. |
| neverff.com (22 Dec) | no author | Rejected. |
| theforeverguides.com (31 Oct), wowforeverguides.com (24 Dec) | | No point order. |

### Chosen order (Wowhead, Zephan)

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-14 | Unholy Power | 5/5 | Demonology | 0 | 105906 | 18769 |
| 15-16 | Demonic Energies | 2/2 | Demonology | 5 | 105899 | 1225214 |
| 17-19 | Fel Vitality | 3/3 | Demonology | 5 | 105903 | 18731 |
| 20-21 | Master Summoner | 2/2 | Demonology | 10 | 105898 | 18709 |
| 22-24 | Demonic Embrace | 3/5 | Demonology | 0 | 105907 | 18697 |
| 25-27 | Demonic Brand | 3/3 | Demonology | 15 | 105896 | 1293695 |
| 28 | Demonic Sacrifice | 1/1 | Demonology | 10 | 105900 | 18788 |
| 29 | Fel Domination | 1/1 | Demonology | 15 | 105895 | 18708 |
| 30 | Soul Link | 1/1 | Demonology | 20 | 105892 | 19028 |
| 31-33 | Demonic Knowledge | 3/3 | Demonology | 20 | 105893 | 412732 |
| 34 | Demonic Embrace | 4/5 | Demonology | 0 | 105907 | 18697 |
| 35-39 | Master Demonologist | 5/5 | Demonology | 25 | 105891 | 23785 |
| 40 | Demonic Pact | 1/1 | Demonology | 30 | 105890 | 425464 |
| 41-45 | Improved Corruption | 5/5 | Affliction | 0 | 105924 | 17810 |
| 46-47 | Improved Life Tap | 2/2 | Affliction | 0 | 105921 | 18182 |
| 48-52 | Suppression | 5/5 | Affliction | 0 | 105925 | 18174 |
| 53-55 | Improved Drains | 3/3 | Affliction | 5 | 105920 | 403511 |
| 56-58 | Pandemic | 3/3 | Affliction | 10 | 105917 | 427712 |
| 59 | Amplify Curse | 1/1 | Affliction | 10 | 105916 | 18288 |
| 60 | Malevolence | 1/5 | Affliction | 15 | 110876 | 1310949 |

Total 51 points (Demonology 31, Affliction 20). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### Alternatives

timesaver: 10-14 Unholy Power 5; 15-16 Demonic Energies 2; 17-19 Fel Vitality 3; 20-22 Improved Sayaad 3; 23-24 Master Summoner 2; 25-27 Demonic Brand 3; 28 Fel Domination 1; 29 Demonic Sacrifice 1; 30 Soul Link 1; 31-33 Demonic Knowledge 3; 34 Improved Health Funnel 1; 35-39 Master Demonologist 5; 40 Demonic Pact 1; 41-45 Improved Corruption 5; 46-49 Suppression 4; 50-54 Demonic Embrace 5; 55-56 Improved Life Tap 2; 57-59 Pandemic 3; 60 Suppression 5. Total 51 (Demonology 36, Affliction 15), 0 errors.

Kargoz: 10 Improved Corruption 1; 11-15 Unholy Power 5; 16-17 Demonic Energies 2; 18-20 Improved Voidwalker 3; 21-22 Master Summoner 2; 23-25 Improved Sayaad 3; 26-28 Demonic Brand 3; 29 Fel Domination 1; 30 Demonic Sacrifice 1; 31 Soul Link 1; 32-34 Demonic Knowledge 3; 35 Fel Vitality 1; 36-40 Master Demonologist 5; 41 Demonic Pact 1; 42-45 Improved Corruption 5; 46-47 Grim Reach 2; 48-50 Suppression 3; 51-53 Fel Concentration 3; 54 Amplify Curse 1; 55 Improved Bane of Agony 1; 56 Curse of Exhaustion 1; 57-58 Nightfall 2; 59 Improved Bane of Agony 2. Total 50 (Affliction 19, Demonology 31), 0 errors.

### What guides say

- Wowhead (search text): the spec "comes online at 25 to 27 with Demonic Brand"; Demonic Pact at 40. MEASURED.
- timesaver (fetched): "tankiest Warlock spec for leveling", "comes online later than Affliction", "Weaker defensively until level 30". MEASURED.
- Kargoz (search text): Demonology "might actually be the most efficient" on an optimised route, and calls that a beta hypothesis; also finds levelling Affliction early and respeccing around 35 "extremely compelling". MEASURED.
- Most guides level Warlock as Affliction: existing module note, not recounted by me. A search summary today also says Affliction first, Demonology second.
- NOT CONFIRMED: "Crix names Affliction and Demonology as the best two". I could not open Crix's page (403). The wording stays an earlier claim.

### Doubts

- The three orders end differently (20/31, 15/36, 19/31). Early levels agree: Unholy Power 5 then Demonic Energies 2, except Kargoz's one point in Improved Corruption at 10 (DERIVED).

## 4. Paladin Holy

### Sources

| Source | Author, date | Verdict |
|---|---|---|
| https://timesaver.gg/guides/wow-forever/paladin/holy | Sam Okonkwo (reviewed by Feeldrummer), 26 Dec | USED. Point by point, "Holy leveling (dungeon healer)" 31/8/12. Fetched. |
| https://www.wowhead.com/forever/guide/classes/paladin/holy/healer-leveling-tips | Harreks, 6 Dec | Page exists; talent order not readable with our tools. Not judged. Worth a look in a browser. |
| https://maxroll.gg/wow-forever/class-guides/paladin-leveling-guide | Spen, 8 Dec | No Holy order. |
| https://maxroll.gg/wow/class-guides/holy-paladin-leveling-guide | | Rejected: retail 12.1. |
| https://www.method.gg/wow-forever/wow-forever-paladin-leveling-guide-and-talents | Jurdi, 14 Nov | No full order, older than 25 Nov. |
| noobtoboss.com, warcrafttavern.com/forever | undated | No Holy order. |
| kami-labs.fr | 12 Nov, from Icy Veins | Ranges only, older. |
| icy-veins.com, mobalytics.gg | | Not readable (403). |

### Chosen order (timesaver)

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-14 | Spiritual Focus | 5/5 | Holy | 0 | 105335 | 20205 |
| 15-16 | Reverence | 2/2 | Holy | 5 | 110871 | 1310899 |
| 17-19 | Healing Light | 3/3 | Holy | 5 | 105333 | 20237 |
| 20 | Divine Favor | 1/1 | Holy | 10 | 105325 | 20216 |
| 21-24 | Illumination | 4/5 | Holy | 10 | 105329 | 20210 |
| 25 | Oath of Light | 1/1 | Holy | 15 | 105330 | 1328548 |
| 26 | Illumination | 5/5 | Holy | 10 | 105329 | 20210 |
| 27-28 | Infusion of Light | 2/2 | Holy | 15 | 110873 | 426065 |
| 29 | Purifying Power | 1/2 | Holy | 5 | 105327 | 429144 |
| 30 | Holy Shock | 1/1 | Holy | 20 | 105323 | 1311606 |
| 31-32 | Boundless Light | 2/2 | Holy | 20 | 113631 | 1328550 |
| 33 | Purifying Power | 2/2 | Holy | 5 | 105327 | 429144 |
| 34 | Holy Conduit | 1/2 | Holy | 10 | 105704 | 1237268 |
| 35-39 | Holy Power | 5/5 | Holy | 25 | 105321 | 5923 |
| 40 | Light's Vigil | 1/1 | Holy | 30 | 105320 | 1310911 |
| 41-45 | Benediction | 5/5 | Retribution | 0 | 105706 | 20101 |
| 46-48 | Conviction | 3/3 | Retribution | 5 | 105703 | 20117 |
| 49-50 | Sanctified Judgement | 2/3 | Retribution | 5 | 105701 | 1311074 |
| 51-52 | Pursuit of Justice | 2/2 | Retribution | 10 | 105699 | 26022 |
| 53-57 | Divine Intellect | 5/5 | Protection | 0 | 105332 | 20257 |
| 58-59 | Guardian's Favor | 2/2 | Protection | 5 | 105637 | 20174 |
| 60 | Sacred Duty | 1/2 | Protection | 5 | 105632 | 1224697 |

Total 51 points (Holy 31, Retribution 12, Protection 8). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### What guides say

- timesaver (fetched): "Holy is slow alone." and "If you level mostly solo, play Retribution and switch to Holy for dungeons." MEASURED.
- method.gg, maxroll, noobtoboss: Retribution for solo levelling. warcrafttavern: Retribution tree for the first 20-30 levels. MEASURED.

### Doubts

- Only one full order was read, and it is that site's own build ("Our builds, checked in the talent calculator"). A search summary today said the split comes from Maxroll; the fetched pages do not show that.
- timesaver's talent calculator page shows another Holy build (34/5/12). Not used.
- A UI text should say this is a dungeon-healer order, not a solo order.

## 5. Priest Discipline

### Sources

| Source | Author, date | Verdict |
|---|---|---|
| https://timesaver.gg/guides/wow-forever/priest/discipline | Sam Okonkwo (reviewed by Zhizen), 26 Dec; leveling talent data checked 4 Dec | USED. Two point-by-point orders. Fetched. |
| https://www.wowhead.com/forever/guide/classes/priest/discipline/healer-leveling-tips | Voulk, 18 Nov | Order not readable with our tools; older than 25 Nov. |
| https://www.method.gg/wow-forever/wow-forever-priest-leveling-guide-and-talents | Amaxagon, 5 Dec | No Discipline order; recommends Shadow. |
| warcrafttavern.com/forever/guides/priest-leveling/ | Cyradys, undated | No full order; treats Discipline as the default early path. |
| maxroll.gg/wow/class-guides/discipline-priest-leveling-guide | | Rejected: retail. |
| kami-labs.fr (12 Nov, from Icy Veins), Mobalytics Discipline (28 Oct) | | Ranges or older. |

### Order A: dungeon healer (36/15/0)

The guide presents this as the "40-60" healer build (after a respec), but lists it from level 10. For solo levels 1-39 the same guide uses order B.

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-11 | Wand Specialization | 2/2 | Discipline | 0 | 105850 | 14524 |
| 12-14 | Twin Disciplines | 3/5 | Discipline | 0 | 105849 | 1225132 |
| 15 | Holy Precision | 1/3 | Discipline | 5 | 110852 | 1309957 |
| 16-17 | Twin Disciplines | 5/5 | Discipline | 0 | 105849 | 1225132 |
| 18-19 | Mental Strength | 2/5 | Discipline | 5 | 105837 | 18551 |
| 20 | Inner Focus | 1/1 | Discipline | 10 | 105844 | 14751 |
| 21-23 | Meditation | 3/3 | Discipline | 10 | 105843 | 14521 |
| 24-26 | Improved Power Word: Shield | 3/3 | Discipline | 10 | 105846 | 14748 |
| 27 | Soul Warding | 1/1 | Discipline | 15 | 105839 | 402000 |
| 28-29 | Mental Agility | 2/3 | Discipline | 10 | 105842 | 14520 |
| 30 | Penance | 1/1 | Discipline | 20 | 105834 | 402174 |
| 31-35 | Renewed Hope | 5/5 | Discipline | 20 | 105835 | 425280 |
| 36-38 | Divine Aegis | 3/3 | Discipline | 25 | 105840 | 431622 |
| 39 | Mental Agility | 3/3 | Discipline | 10 | 105842 | 14520 |
| 40 | Power Infusion | 1/1 | Discipline | 30 | 105836 | 10060 |
| 41-45 | Holy Specialization | 5/5 | Holy | 0 | 110855 | 14889 |
| 46-50 | Divine Fury | 5/5 | Holy | 5 | 105863 | 18530 |
| 51-53 | Twilight Focus | 3/3 | Holy | 0 | 105867 | 14913 |
| 54-58 | Power in Light | 5/5 | Discipline | 0 | 110853 | 1309969 |
| 59-60 | Improved Renew | 2/3 | Holy | 0 | 105866 | 14908 |

Total 51 points (Discipline 36, Holy 15). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### Order B: levelling 10-39 (23 Disc, 7 Shadow; solo)

| Level | Talent | Rank reached | Tree | Need | Node | Spell |
|---|---|---|---|---|---|---|
| 10-11 | Wand Specialization | 2/2 | Discipline | 0 | 105850 | 14524 |
| 12-16 | Spirit Tap | 5/5 | Shadow | 0 | 105833 | 15270 |
| 17-19 | Twin Disciplines | 3/5 | Discipline | 0 | 105849 | 1225132 |
| 20 | Holy Precision | 1/3 | Discipline | 5 | 110852 | 1309957 |
| 21-22 | Twin Disciplines | 5/5 | Discipline | 0 | 105849 | 1225132 |
| 23-24 | Mental Strength | 2/5 | Discipline | 5 | 105837 | 18551 |
| 25 | Inner Focus | 1/1 | Discipline | 10 | 105844 | 14751 |
| 26-28 | Meditation | 3/3 | Discipline | 10 | 105843 | 14521 |
| 29-31 | Mental Agility | 3/3 | Discipline | 10 | 105842 | 14520 |
| 32-34 | Improved Power Word: Shield | 3/3 | Discipline | 10 | 105846 | 14748 |
| 35 | Penance | 1/1 | Discipline | 20 | 105834 | 402174 |
| 36-37 | Improved Shadow Word: Pain | 2/2 | Shadow | 5 | 105830 | 15275 |
| 38 | Soul Warding | 1/1 | Discipline | 15 | 105839 | 402000 |
| 39 | Renewed Hope | 1/5 | Discipline | 20 | 105835 | 425280 |

Total 30 points (Discipline 23, Shadow 7). Gate, prerequisite and max-rank errors: 0 (MEASURED data, DERIVED check).

### What guides say

- timesaver (fetched): up to 39 its talents "make it the best Priest spec for those levels"; "From 40 Shadow is faster solo; the Discipline healer build is for dungeons and party questing." MEASURED.
- method.gg: Shadow from 40. warcrafttavern: levelling mainly as a healer is not recommended. MEASURED.

### Doubts

- Which order MH should show is a choice for Rob: the Discipline band is a healer band in the module, so order A fits "healing dungeons"; order B fits "solo to 39" and ends at 39.
- Only one source with a full order.

## Open for round B

- Read the Wowhead Holy Paladin and Discipline pages in a real browser (second source for both).
- Exa search credits are used up (HTTP 402), so no further search-text captures were possible.
