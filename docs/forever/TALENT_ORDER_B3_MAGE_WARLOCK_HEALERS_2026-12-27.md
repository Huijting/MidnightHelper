# WoW Forever levelling talent orders, round B3 (27 Dec 2026)

Directions: Mage Arcane, Mage Fire, Warlock Demonology, Paladin Holy, Priest Discipline.
Independent round B. No round A file was opened. No code or other doc was changed.

MEASURED = seen today on the named page, or read from the DB2 tables. DERIVED = my reasoning.

## Summary

| Direction | Order to show | Meant for | Points | Split | Legal in DB2 |
|---|---|---|---|---|---|
| Mage Arcane | GuildOrder / Standards.gg (25 Nov / 29 Oct 2026) | Levelling 1 to 60, single target | 51 | 43/5/3 | yes |
| Mage Fire | Timesaver (23 Dec 2026) | Levelling, respec at 60 | 51 | 18/31/2 | yes |
| Warlock Demonology | Timesaver (5 Dec 2026, re-verified after 18 Dec hotfixes) | Levelling, respec at 60 | 51 | 15/36/0 | yes |
| Paladin Holy | Timesaver "dungeon healer" (16 Dec 2026, re-verified after 18 Dec hotfixes) | Healing dungeons WHILE levelling | 51 | 31/8/12 | yes |
| Priest Discipline | Timesaver 36/15/0 (5 Dec 2026, re-verified after 16 Dec hotfixes), WITH a caveat; fallback GuildOrder | Healing dungeons from 40, after a talent reset | 51 | 36/15/0 | yes |

The Discipline choice is the weakest of the five: see that section before using it.

## How the ids and rules were checked

- MEASURED: newest Forever build is wowf 1.60.1.71619 (2026-12-22 22:01:07), from `run gamedata builds`.
- MEASURED: route SpellName -> TraitDefinition -> TraitNodeEntry -> TraitNodeXTraitNodeEntry -> TraitNode, trees MAGE 1112, WARLOCK 1116, PALADIN 1100, PRIEST 1114. Every node in these trees has exactly one entry and no talent name occurs twice.
- MEASURED: row gates. A row N talent is linked through its node group to a TraitCond that needs 5 x (N-1) points in the rows above it in the same tab. RequiredLevel is 0 everywhere. So a row 7 talent needs 30 points: level 40 at the earliest.
- MEASURED: prerequisites from TraitEdge. DERIVED: my check demands the prerequisite at FULL rank, which is the strictest reading.
- DERIVED: 1 point per level from 10 to 60 = 51 points.
- NOT checked: conditions attached to a single node (TraitNodeXTraitCond). The download failed: HTTP 400 from wago.tools for this build. TraitNodeEntryXTraitCond was not tried. DERIVED: a missing gate is unlikely, because every row 2 to 7 node already has exactly one gate through its group and row 1 has none.

Control orders that MUST be flagged as illegal. All six were flagged (MEASURED):

| Control | Flagged because |
|---|---|
| C1 Arcane Blast at level 15 | row 3 needs 10 points, has 5 |
| C2 Combustion without Critical Mass | needs Critical Mass 3/3 |
| C3 Soul Link rank 2 | maximum is 1 |
| C4 Illumination with Reverence 1/2 | prerequisite not complete |
| C5 Power Infusion at level 39 | row 7 needs 30 points, has 29 |
| C6 Arcane order with level 20 removed | hole in the levels, gate and prerequisite errors, total 50 |

MEASURED after writing: all six step tables in THIS file were read back and compared with the DB2 tables (node, spell, name, maximum rank, levels, total). No errors; a control with a wrong node was flagged.

Reading reliability: the web pages were read through a fetch tool that summarises. All four Timesaver tables and the GuildOrder arcane, holy and discipline tables were read twice, with identical results. The GuildOrder fire and demonology tables (comparison only) have no recorded second read.

## Sources that refused automated reading

Mobalytics, all five Icy Veins Forever levelling pages, standards.gg and wowhead gave HTTP 403. I did not try to get around that. Standards.gg was read through GuildOrder, which republishes it with credit. Mobalytics and Icy Veins were only seen second-hand, through Kami-labs, which credits them.

## Are the sources independent?

- MEASURED: GuildOrder credits "Standards.gg Field Guides" (29 to 31 Oct 2026). Kami-labs credits Mobalytics (mage, warlock) and Icy Veins (holy paladin, discipline priest).
- MEASURED: Timesaver calls its builds its own, "checked point by point in our calculator". Older search snippets of the same pages credited Wowhead (fire, 34/5/12 holy) and Maxroll (arcane, 31/8/12 holy, both discipline builds). A changelog says "Rewritten as our own recommendations". So the origin is not fully proven.
- DERIVED: Timesaver and GuildOrder are independent of each other: their orders differ in fire, demonology, holy and discipline.
- DERIVED: for Discipline, Kami-labs (Icy Veins) and GuildOrder (Standards.gg) are the SAME lineage: contents per ten levels are identical. Do not count them as two votes.

## Rights (decision for Rob)

- MEASURED: GuildOrder: "This guide is the work of its author, published on Guild Order." and "Republishing it is not permitted (Terms §10.3)."
- MEASURED: Timesaver: "© Timesaver.gg - Boosting services 2026". I saw no reuse licence or ban on the guide pages. The Terms of Service were not read. It is a company that sells boosts: weigh whether MH wants to name it.
- DERIVED: if used, show only the bare order with the source name, no guide text. I cannot say whether that satisfies the GuildOrder terms.

## Mage ARCANE

**Show: GuildOrder / Standards.gg.** It is the only real point-by-point Arcane order I found. An empty search does not prove there is no other.

Sources (all MEASURED):
- https://guildorder.com/games/wow_forever/guides/arcane-mage-field-guide - Elenestra, updated 25 Nov 2026, credits Standards.gg (29 Oct 2026). "A practical progression from 1 to 60." Single-target PvE. It notes that "the beta stopped at level 30".
- https://timesaver.gg/guides/wow-forever/mage/arcane/talents - Sam Okonkwo, 5 Dec 2026, re-checked after 22 Dec hotfixes. End state 35/5/11 only: "This build has no level order yet, so only the finished build is shown."
- https://kami-labs.fr/en/wow-forever/build-mage-arcane-leveling-wow-forever/ - Kami, 12 Nov 2026, from Mobalytics, 36/12/3. Blocks of ten levels, not per point.
- https://www.method.gg/wow-forever/class-guides/arcane-mage/talents - Celz, 2 Dec 2026. Maximum level, "will likely underperform while leveling". No order.
- Warcraft Tavern: level 60 only. Maxroll: no readable Forever page found. GrindClassic: no Arcane order found.

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-14 | Improved Channeling | 5/5 | 105813 | 11237 | 1.1 |
| 15-19 | Arcane Concentration | 5/5 | 105810 | 11213 | 1.2 |
| 20 | Arcane Blast | 1/1 | 105806 | 400574 | 1.3 |
| 21-23 | Arcane Impact | 3/3 | 105807 | 11242 | 1.3 |
| 24 | Missile Barrage | 1/2 | 105809 | 400588 | 1.2 |
| 25 | Arcane Wrath | 1/1 | 113627 | 1326079 | 1.4 |
| 26 | Missile Barrage | 2/2 | 105809 | 400588 | 1.2 |
| 27-29 | Arcane Meditation | 3/3 | 105803 | 18462 | 1.4 |
| 30 | Presence of Mind | 1/1 | 105801 | 12043 | 1.5 |
| 31-35 | Arcane Mind | 5/5 | 105800 | 11232 | 1.5 |
| 36-38 | Arcane Instability | 3/3 | 105799 | 15058 | 1.6 |
| 39 | Arcane Subtlety | 1/2 | 105812 | 11210 | 1.2 |
| 40 | Arcane Power | 1/1 | 105798 | 12042 | 1.7 |
| 41 | Arcane Subtlety | 2/2 | 105812 | 11210 | 1.2 |
| 42-43 | Arcane Geometry | 2/2 | 105808 | 11247 | 1.3 |
| 44-46 | Precision | 3/3 | 105778 | 29438 | 3.1 |
| 47-51 | Accelerant | 5/5 | 105795 | 11069 | 2.1 |
| 52-54 | Arcane Resilience | 3/3 | 105802 | 28574 | 1.1 |
| 55-56 | Magic Absorption | 2/2 | 105811 | 29441 | 1.2 |
| 57-58 | Arcane Shielding | 2/2 | 105805 | 11252 | 1.4 |
| 59-60 | Improved Counterspell | 2/2 | 105804 | 11255 | 1.4 |

Total 51 at level 60, split 43/5/3. Legal (MEASURED).

Differences with Kami-labs (Mobalytics):
- Missile Barrage before 20 (GuildOrder: 24 and 26).
- Precision 3 in the 20s (GuildOrder: 44-46).
- Presence of Mind at 33 (GuildOrder: 30). Arcane Power at 43 (GuildOrder: 40).
- At the end Kami takes Incineration 5 and Improved Fire Blast 2, where GuildOrder takes Arcane Resilience, Arcane Shielding and Improved Counterspell.

Doubts:
- Oldest base text of the five (29 Oct), from when the beta stopped at 30. DERIVED: everything after 30 was planned, not played.
- One other levelling source, and that one is less precise. No second point-by-point order to confirm it.
- Method says Arcane is weak while levelling. The 21 Dec buffs came after that text.
- The guide gives no reason per talent.

## Mage FIRE

**Show: Timesaver.** Freshest, complete, and written as a levelling build.

Sources (all MEASURED):
- https://timesaver.gg/guides/wow-forever/mage/fire/talents - Sam Okonkwo, "Reviewed by Sheepcaster", "Updated 23 Dec 2026", "Verified after hotfixes 22 Dec 2026 · 1.60.1". "the 18/31/2 leveling build, which reaches Pyroblast at 21, Heating Up at 26 and Combustion at 50." At 60 it says to respec into 16/32/3 for raids and dungeons.
- https://guildorder.com/games/wow_forever/guides/fire-mage-field-guide - Elenestra, 25 Nov 2026 (Standards.gg, 29 Oct 2026). Point by point, 16/32/3, 51 points, legal.
- https://kami-labs.fr/en/wow-forever/build-mage-feu-leveling-wow-forever/ - Kami, 12 Nov 2026, from Mobalytics, 17/31/3. Blocks of ten levels.
- Method fire talents - Celz, 2 Dec 2026. Maximum level, no order.

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-14 | Accelerant | 5/5 | 105795 | 11069 | 2.1 |
| 15 | Precision | 1/3 | 105778 | 29438 | 3.1 |
| 16-20 | Incineration | 5/5 | 105796 | 18459 | 2.1 |
| 21 | Pyroblast | 1/1 | 105790 | 11366 | 2.3 |
| 22-23 | Improved Fire Blast | 2/2 | 105797 | 11078 | 2.3 |
| 24-25 | Ignite | 2/5 | 105794 | 11119 | 2.2 |
| 26 | Heating Up | 1/1 | 105786 | 400624 | 2.4 |
| 27-29 | Ignite | 5/5 | 105794 | 11119 | 2.2 |
| 30-34 | Improved Channeling | 5/5 | 105813 | 11237 | 1.1 |
| 35-36 | Missile Barrage | 2/2 | 105809 | 400588 | 1.2 |
| 37-38 | Arcane Subtlety | 2/2 | 105812 | 11210 | 1.2 |
| 39-40 | Flame Throwing | 2/2 | 105793 | 11100 | 2.2 |
| 41-43 | Critical Mass | 3/3 | 105784 | 11115 | 2.5 |
| 44 | Burning Soul | 1/3 | 105789 | 11083 | 2.3 |
| 45-47 | Fire Power | 3/3 | 105782 | 11124 | 2.6 |
| 48-49 | Burning Soul | 3/3 | 105789 | 11083 | 2.3 |
| 50 | Combustion | 1/1 | 105781 | 11129 | 2.7 |
| 51 | Precision | 2/3 | 105778 | 29438 | 3.1 |
| 52-56 | Arcane Concentration | 5/5 | 105810 | 11213 | 1.2 |
| 57 | Arcane Blast | 1/1 | 105806 | 400574 | 1.3 |
| 58-60 | Arcane Meditation | 3/3 | 105803 | 18462 | 1.4 |

Total 51 at level 60, split 18/31/2. Legal (MEASURED).

GuildOrder for comparison: 10-14 Accelerant 5; 15-19 Ignite 5; 20 Pyroblast; 21-24 Incineration 4; 25 Heating Up; 26-28 Improved Scorch 3; 29-31 Master of Elements 3; 32-33 Improved Fire Blast 2; 34-36 Critical Mass 3; 37-39 Fire Power 3; 40 Combustion; 41-43 Precision 3; 44 Incineration 5; 45-49 Improved Channeling 5; 50-51 Arcane Subtlety 2; 52-56 Arcane Concentration 5; 57-58 Missile Barrage 2; 59 Arcane Blast; 60 Arcane Meditation 1.

Differences:
- **The big one, from level 30.** Timesaver leaves Fire for Arcane at 30-38 and gets Combustion at 50. GuildOrder stays in Fire and gets it at 40. Kami-labs also stays in Fire and gets it between 40 and 49.
- Pyroblast 21 against 20, Heating Up 26 against 25.
- GuildOrder takes Improved Scorch and Master of Elements; Timesaver takes neither, and takes Burning Soul and Flame Throwing.

Doubts:
- Two other sources stay in Fire to about 40. Timesaver is alone in the Arcane detour at 30.
- The Timesaver page does not literally say "solo questing", only levelling.
- Its calculator page says this preset has "no level order yet", while the guide page does give one.

## Warlock DEMONOLOGY

**Show: Timesaver.** Freshest, complete, and its second tree (Affliction) matches most other sources.

Sources (all MEASURED):
- https://timesaver.gg/guides/wow-forever/warlock/demonology/talents - Sam Okonkwo, "Reviewed by Strain", updated 5 Dec 2026, "Verified after hotfixes 18 Dec 2026 · 1.60.1". Build "Demonology leveling (Shadow)". "At 60, respec into the 2/31/18 raid build for raids and dungeons."
- https://guildorder.com/games/wow_forever/guides/demonology-warlock-field-guide - Elenestra, 25 Nov 2026 (Standards.gg, 30 Oct 2026). Point by point, 2/31/18, 51 points, legal.
- https://kami-labs.fr/en/wow-forever/build-demoniste-demonologie-leveling-wow-forever/ - Kami, 12 Nov 2026, from Mobalytics, 20/31/0. Blocks of ten levels.
- https://www.warcrafttavern.com/forever/guides/warlock-leveling/ - Zephan, 23 Dec 2026, 20/31/0. Affliction 10-26, respec to Demonology at 27. Not per point.
- https://www.method.gg/wow-forever/wow-forever-warlock-leveling-guide-and-talents - Roguery, 10 Dec 2026. Text only, advises Affliction early.

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-14 | Unholy Power | 5/5 | 105906 | 18769 | 2.1 |
| 15-16 | Demonic Energies | 2/2 | 105899 | 1225214 | 2.2 |
| 17-19 | Fel Vitality | 3/3 | 105903 | 18731 | 2.2 |
| 20-22 | Improved Sayaad | 3/3 | 105901 | 18754 | 2.3 |
| 23-24 | Master Summoner | 2/2 | 105898 | 18709 | 2.3 |
| 25-27 | Demonic Brand | 3/3 | 105896 | 1293695 | 2.4 |
| 28 | Fel Domination | 1/1 | 105895 | 18708 | 2.4 |
| 29 | Demonic Sacrifice | 1/1 | 105900 | 18788 | 2.3 |
| 30 | Soul Link | 1/1 | 105892 | 19028 | 2.5 |
| 31-33 | Demonic Knowledge | 3/3 | 105893 | 412732 | 2.5 |
| 34 | Improved Health Funnel | 1/2 | 105905 | 18703 | 2.1 |
| 35-39 | Master Demonologist | 5/5 | 105891 | 23785 | 2.6 |
| 40 | Demonic Pact | 1/1 | 105890 | 425464 | 2.7 |
| 41-45 | Improved Corruption | 5/5 | 105924 | 17810 | 1.1 |
| 46-49 | Suppression | 4/5 | 105925 | 18174 | 1.1 |
| 50-54 | Demonic Embrace | 5/5 | 105907 | 18697 | 2.1 |
| 55-56 | Improved Life Tap | 2/2 | 105921 | 18182 | 1.1 |
| 57-59 | Pandemic | 3/3 | 105917 | 427712 | 1.3 |
| 60 | Suppression | 5/5 | 105925 | 18174 | 1.1 |

Total 51 at level 60, split 15/36/0. Legal (MEASURED).

GuildOrder for comparison: 10-14 Unholy Power 5; 15-17 Fel Vitality 3; 18-19 Demonic Energies 2; 20 Demonic Sacrifice; 21-22 Master Summoner 2; 23-24 Improved Sayaad 2; 25-26 Decimation 2; 27-29 Demonic Brand 3; 30 Soul Link; 31-33 Demonic Knowledge 3; 34 Improved Sayaad 3; 35-39 Master Demonologist 5; 40 Demonic Pact; 41-45 Bane 5; 46-50 Improved Shadow Bolt 5; 51-55 Ruin 5; 56-58 Agonizing Flames 3; 59-60 Suppression 2.

Differences:
- Same at 10-14, 30-33 and 35-40. Demonic Pact at 40 in Timesaver and GuildOrder, 41 in Kami-labs.
- Demonic Sacrifice at 29 against 20. Timesaver takes Fel Domination, GuildOrder takes Decimation.
- From 41 Timesaver goes to Affliction (so do Kami-labs and Tavern). GuildOrder goes to Destruction.

Doubts:
- Tavern and Method both advise starting as Affliction and changing later (Tavern: at 27). Timesaver starts in Demonology at 10. That is a choice of direction, not an error in the order.
- The page does not literally mention solo questing.

## Paladin HOLY

**Show: Timesaver 31/8/12 "Holy leveling (dungeon healer)".** This is exactly MH's purpose: healing dungeons WHILE levelling. Not solo questing, not level 60.

Sources (all MEASURED):
- https://timesaver.gg/guides/wow-forever/paladin/holy/talents - Sam Okonkwo, reviewer Feeldrummer, updated 16 Dec 2026, "Verified after hotfixes 18 Dec 2026 · 1.60.1". "The 31/8/12 dungeon healer is for leveling." "Take the dungeon healer build if you mostly heal groups." "Take the questing hybrid if you also quest alone." (that is another build, 34/5/12) "Respec at 60 for raids."
- https://guildorder.com/games/wow_forever/guides/holy-paladin-field-guide - Elenestra, 25 Nov 2026 (Standards.gg, 31 Oct 2026). Point by point, 31/12/8, "Dungeon healing". "Holy is a group healing build: solo questing is slower than Retribution". 51 points, legal.
- https://kami-labs.fr/en/wow-forever/build-paladin-sacre-leveling-wow-forever/ - Kami, 12 Nov 2026, from Icy Veins, 34/5/12. Starts in Retribution (solo damage first). Blocks of ten levels.
- noobtoboss.com (no date): end state only. Method (Jurdi, 14 Nov): Retribution only. Warcraft Tavern: image only.

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-14 | Spiritual Focus | 5/5 | 105335 | 20205 | 1.1 |
| 15-16 | Reverence | 2/2 | 110871 | 1310899 | 1.2 |
| 17-19 | Healing Light | 3/3 | 105333 | 20237 | 1.2 |
| 20 | Divine Favor | 1/1 | 105325 | 20216 | 1.3 |
| 21-24 | Illumination | 4/5 | 105329 | 20210 | 1.3 |
| 25 | Oath of Light | 1/1 | 105330 | 1328548 | 1.4 |
| 26 | Illumination | 5/5 | 105329 | 20210 | 1.3 |
| 27-28 | Infusion of Light | 2/2 | 110873 | 426065 | 1.4 |
| 29 | Purifying Power | 1/2 | 105327 | 429144 | 1.2 |
| 30 | Holy Shock | 1/1 | 105323 | 1311606 | 1.5 |
| 31-32 | Boundless Light | 2/2 | 113631 | 1328550 | 1.5 |
| 33 | Purifying Power | 2/2 | 105327 | 429144 | 1.2 |
| 34 | Holy Conduit | 1/2 | 105704 | 1237268 | 1.3 |
| 35-39 | Holy Power | 5/5 | 105321 | 5923 | 1.6 |
| 40 | Light's Vigil | 1/1 | 105320 | 1310911 | 1.7 |
| 41-45 | Benediction | 5/5 | 105706 | 20101 | 3.1 |
| 46-48 | Conviction | 3/3 | 105703 | 20117 | 3.2 |
| 49-50 | Sanctified Judgement | 2/3 | 105701 | 1311074 | 3.2 |
| 51-52 | Pursuit of Justice | 2/2 | 105699 | 26022 | 3.3 |
| 53-57 | Divine Intellect | 5/5 | 105332 | 20257 | 2.1 |
| 58-59 | Guardian's Favor | 2/2 | 105637 | 20174 | 2.2 |
| 60 | Sacred Duty | 1/2 | 105632 | 1224697 | 2.2 |

Total 51 at level 60, split 31/8/12. Legal (MEASURED).

GuildOrder for comparison: 10-14 Spiritual Focus 5; 15-17 Healing Light 3; 18-19 Reverence 2; 20-24 Illumination 5; 25 Divine Favor; 26-27 Infusion of Light 2; 28 Oath of Light; 29 Divine Precision 1; 30 Holy Shock; 31-32 Boundless Light 2; 33-34 Purifying Power 2; 35-39 Holy Power 5; 40 Light's Vigil; 41-45 Divine Intellect 5; 46-47 Guardian's Favor 2; 48 Sacred Duty 1; 49-53 Benediction 5; 54-56 Conviction 3; 57-59 Precision 3; 60 Templar's Bulwark.

Differences:
- Same at 10-14, 30-32 and 35-40. This is the best supported order of the five.
- 15-19: Reverence first (Timesaver) or Healing Light first (GuildOrder).
- Divine Favor 20 against 25. Oath of Light 25 against 28.
- From 41: Retribution first (Timesaver) or Protection first (GuildOrder).

Doubts:
- The Timesaver calculator page shows this order under the 34/5/12 title. The guide page attaches it to 31/8/12, and the points add up to 31/8/12, so the guide page is right (DERIVED).
- The Timesaver page gives two different sets of values for Oath of Light (before and after 15 Dec). No effect on the order.

## Priest DISCIPLINE

**Show: Timesaver 36/15/0, with a caveat. Fallback: GuildOrder 33/13/5.** Rob or the caller should decide.

Sources (all MEASURED):
- https://timesaver.gg/guides/wow-forever/priest/discipline/talents - Sam Okonkwo, reviewer Zhizen, updated 5 Dec 2026, "Verified after hotfixes 16 Dec 2026 · 1.60.1". Build title "Discipline healer 40-60". "the 36/15/0 build is for healing dungeons from level 40, taken with a talent reset." "It reaches Penance at 30 and Power Infusion at 40 when you replay its order on a reset". "If you quest alone after 40, use the Shadow build instead". For 10-39 the same page gives another, more solo build (23/0/7, 30 points, Penance at 35). At 60 it says to respec again.
- https://guildorder.com/games/wow_forever/guides/discipline-priest-field-guide - Elenestra, 25 Nov 2026 (Standards.gg, 31 Oct 2026). "Dungeon healing and solo damage". One path 10-60 without a reset. "take Silent Resolve instead of Twilight Focus when you heal dungeons and pull threat". 51 points, legal.
- https://kami-labs.fr/en/wow-forever/build-pretre-discipline-leveling-wow-forever/ - Kami, 12 Nov 2026, from Icy Veins, 33/13/5. Same contents per ten levels as GuildOrder: same lineage, not a second vote (DERIVED).
- Method discipline priest: 33/18/0 for dungeons at maximum level, no levelling order. Method priest levelling (Amaxagon, 5 Dec): Shadow. Warcraft Tavern: images only.

### Order A: Timesaver 36/15/0

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-11 | Wand Specialization | 2/2 | 105850 | 14524 | 1.1 |
| 12-14 | Twin Disciplines | 3/5 | 105849 | 1225132 | 1.1 |
| 15 | Holy Precision | 1/3 | 110852 | 1309957 | 1.2 |
| 16-17 | Twin Disciplines | 5/5 | 105849 | 1225132 | 1.1 |
| 18-19 | Mental Strength | 2/5 | 105837 | 18551 | 1.2 |
| 20 | Inner Focus | 1/1 | 105844 | 14751 | 1.3 |
| 21-23 | Meditation | 3/3 | 105843 | 14521 | 1.3 |
| 24-26 | Improved Power Word: Shield | 3/3 | 105846 | 14748 | 1.3 |
| 27 | Soul Warding | 1/1 | 105839 | 402000 | 1.4 |
| 28-29 | Mental Agility | 2/3 | 105842 | 14520 | 1.3 |
| 30 | Penance | 1/1 | 105834 | 402174 | 1.5 |
| 31-35 | Renewed Hope | 5/5 | 105835 | 425280 | 1.5 |
| 36-38 | Divine Aegis | 3/3 | 105840 | 431622 | 1.6 |
| 39 | Mental Agility | 3/3 | 105842 | 14520 | 1.3 |
| 40 | Power Infusion | 1/1 | 105836 | 10060 | 1.7 |
| 41-45 | Holy Specialization | 5/5 | 110855 | 14889 | 2.1 |
| 46-50 | Divine Fury | 5/5 | 105863 | 18530 | 2.2 |
| 51-53 | Twilight Focus | 3/3 | 105867 | 14913 | 2.1 |
| 54-58 | Power in Light | 5/5 | 110853 | 1309969 | 1.1 |
| 59-60 | Improved Renew | 2/3 | 105866 | 14908 | 2.1 |

Total 51 at level 60, split 36/15/0. Legal from level 10 (MEASURED).

### Order B: GuildOrder 33/13/5

| Level | Talent | Rank reached | Node | Spell | Tab.row |
|---|---|---|---|---|---|
| 10-11 | Wand Specialization | 2/2 | 105850 | 14524 | 1.1 |
| 12-16 | Spirit Tap | 5/5 | 105833 | 15270 | 3.1 |
| 17-19 | Twilight Focus | 3/3 | 105867 | 14913 | 2.1 |
| 20-24 | Power in Light | 5/5 | 110853 | 1309969 | 1.1 |
| 25-27 | Mental Strength | 3/5 | 105837 | 18551 | 1.2 |
| 28-30 | Meditation | 3/3 | 105843 | 14521 | 1.3 |
| 31-32 | Mental Strength | 5/5 | 105837 | 18551 | 1.2 |
| 33-35 | Improved Power Word: Shield | 3/3 | 105846 | 14748 | 1.3 |
| 36 | Soul Warding | 1/1 | 105839 | 402000 | 1.4 |
| 37 | Mental Agility | 1/3 | 105842 | 14520 | 1.3 |
| 38 | Penance | 1/1 | 105834 | 402174 | 1.5 |
| 39-42 | Renewed Hope | 4/5 | 105835 | 425280 | 1.5 |
| 43 | Divine Aegis | 1/3 | 105840 | 431622 | 1.6 |
| 44 | Renewed Hope | 5/5 | 105835 | 425280 | 1.5 |
| 45-46 | Divine Aegis | 3/3 | 105840 | 431622 | 1.6 |
| 47 | Mental Agility | 2/3 | 105842 | 14520 | 1.3 |
| 48 | Power Infusion | 1/1 | 105836 | 10060 | 1.7 |
| 49-53 | Holy Specialization | 5/5 | 110855 | 14889 | 2.1 |
| 54-58 | Divine Fury | 5/5 | 105863 | 18530 | 2.2 |
| 59 | Mental Agility | 3/3 | 105842 | 14520 | 1.3 |
| 60 | Inner Focus | 1/1 | 105844 | 14751 | 1.3 |

Total 51 at level 60, split 33/13/5. Legal (MEASURED).

### Which one, and why

- For A: fresher, made for healing, Penance at 30 and Power Infusion at 40 instead of 38 and 48. DERIVED: that suits a player who wants to heal while levelling.
- Against A: the source means it for level 40 and up, after a reset. Showing it from level 10 in one line is OUR use, not the source's advice. The page does not say that it is meant from 10. MH should say so in its note, or show it only from 40.
- For B: the source itself writes it as one path from 10 to 60, for healing and solo damage together.
- Against B: older (before the December hotfixes), and Penance comes 8 levels later.
- Do NOT join Timesaver's 23/0/7 (10-39) and 36/15/0 (40-60) as if they were one path. 23/0/7 has 7 points in Shadow that 36/15/0 does not have, so it needs the reset (DERIVED).

## Patch notes after the source dates

- MEASURED, 15 Dec 2026 (https://us.forums.blizzard.com/en/wow/t/2403040/26 and https://www.warcrafttavern.com/forever/news/class-adjustments-raid-nerfs-wow-forever-hotfixes-for-december-15/). Paladin: stronger Holy Shock, Oath of Light, Infusion of Light, Illumination and Light's Vigil. Priest: stronger Soul Warding and Penance; Power Infusion now also affects the priest. No talent moved and no maximum rank changed for our classes.
- MEASURED, 18 Dec (https://us.forums.blizzard.com/en/wow/t/2403040/29): no talent changes for our classes.
- MEASURED, 22/23 Dec (https://www.warcrafttavern.com/forever/news/arcane-fire-mage-buffs-coming-to-wow-forever/ and https://kami-labs.fr/en/wow-forever/patch-notes-23-decembre-mages/): more base damage for the Arcane and Fire spells. No talent changes.
- No December talent change for Demonology found. An empty search proves nothing.
- DERIVED: none of this breaks an order. All five are legal on the 22 Dec build. The 15 Dec healer buffs hit talents that the Holy order and both Discipline orders already take. They make early Penance more attractive, which speaks for order A.
- MEASURED: Blizzard expects "additional class changes in January". Check these orders again after that.

## Open doubts, short

1. Discipline: A means showing a "from 40, after a reset" order. Choose A with a note, A from 40 only, or B.
2. GuildOrder (Arcane, and Discipline B) says republishing is not permitted. Decision for Rob.
3. Timesaver sells boosts, and its older pages credited Wowhead and Maxroll. Decision for Rob.
4. Fire: Timesaver is alone with the Arcane detour at 30-38 and Combustion at 50.
5. Arcane: only one point-by-point source, from beta time.
6. TraitNodeXTraitCond could not be downloaded, so extra conditions on single nodes are not excluded.
