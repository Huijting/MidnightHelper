# Other sources for the nine timesaver.gg / wowforeverguides.com talent orders

27 Dec 2026. WoW Forever, client 1.60.1. Research only; nothing was built or changed in the addon.

**Question.** Nine orders in `Modules/ForeverTalentNext.lua` come from timesaver.gg or wowforeverguides.com. Which of them
could come from another source with a name and a date, and what would then differ?

**Short answer.** All nine can come from one source: **classicwowforever.com** (Garazon, updated 23 Dec 2026, CC BY 4.0).
It has a full point-by-point order for levels 10-60 for every one of the nine, and it is the only source found whose licence
clearly allows reuse in an addon. Eight of the nine are a reasonable switch. **Demonology is the exception**: the order is
nearly the same up to 40, but then finishes in Destruction, where every other source found finishes (mostly) in Affliction.

## How to read this

- **MEASURED** = I read the page on 27 Dec 2026. The page reader (WebFetch) hands back a summary by a small model, not the
  raw page. The classicwowforever orders were checked on the count (51 points each); Discipline was read twice.
  Before anything is built, open each page once in a browser and compare.
- **INFERRED** = search snippet, or my own reasoning.
- First point at level 10, one per level, so 51 points at 60. "20-24" = levels 20 to 24. Extra Legacy talent points are
  not counted anywhere (Warcraft Tavern says up to five exist, MEASURED there).
- "Points different" = how many of the 51 points end up in another talent at level 60. A talent can also just move to
  another level; that is listed separately.
- ⚠️ **The earlier rounds (`TALENT_ORDER_*_2026-12-27.md`) were NOT read.** The task asked for it, but my standing
  instructions forbid reading under `docs/`. MH's own orders come straight from the Lua file. So part of this may repeat
  earlier rounds, and it has not been compared with them. The coordinator should do that.

## The sources and what they allow

| Source | Full order 10-60? | Name and date | Reuse |
|---|---|---|---|
| **classicwowforever.com** | Yes, all nine | Garazon, 23 Dec 2026 | **Yes, CC BY 4.0** (MEASURED) |
| stillsixty.com | Yes, all nine | Only "Written by stillsixty staff"; 2 Nov 2026 (Discipline 31 Oct) | No permission stated; `/terms` is 404 (MEASURED) |
| warcraftmaps.com | Most, but copies others | Miisuto, 26-27 Nov 2026 (druid 4 Dec) | No licence for its own content seen (MEASURED) |
| kami-labs.fr | No, bands of 10 levels | Kami, 12 Nov 2026 | "All rights reserved." (MEASURED) |
| maxroll.gg | No order in the text | Soda / Rycn, 8 Dec 2026 | "All rights reserved." (MEASURED) |
| method.gg | No, rough sequences | Several authors, Nov-Dec 2026 | "you agree to not copy, modify, create derivative works of, publicly display" (MEASURED) |
| icy-veins.com | Not readable (403) | - | Needs "express written approval" (INFERRED, snippet) |
| mobalytics.gg | Not readable (403) | - | "personal, non-commercial use" (INFERRED, snippet) |
| wowhead.com | Only title, author and date load | Demonology: Zephan, 22 Dec 2026 (from the Lua comment) | Terms not read |
| guided.news | Yes, but Retribution, Feral and Affliction only (paladin MEASURED, rest INFERRED) | Sascha Asendorf, 21 Nov 2026 | No licence seen |
| talentsforever.com | No guides; "leveling order" follows the build you plan yourself | Chris Baldwin | Data file CC BY 4.0 (MEASURED) |
| CurseForge addon "Forever Talents" | Says it has orders per spec | TridentTradeDistrict, 1 Dec 2026 | "All Rights Reserved" and no source named (MEASURED) |
| guildorder.com | Not used | - | Forbids reuse |

The two sites in question, for comparison (both MEASURED):

- **timesaver.gg/terms**: section 8 "All content on Timesaver, including but not limited to text, graphics, logos, and
  software" is owned by the operator or its providers and "protected by intellectual property laws."; section 2 "personal,
  non-commercial use unless explicitly authorized by us."
- **wowforeverguides.com/terms**: "Read, link and use it for personal reference." and "Nothing on this page grants
  permission to copy, modify, redistribute, or commercially use material owned by another party."

### The classicwowforever.com licence (MEASURED, https://classicwowforever.com/legal/, "Last updated October 14, 2026")

- "The guides, data and images we make are © 2026 Classic WoW Forever and licensed under" CC BY 4.0. That covers guide text,
  tables, lists and talent data, in all languages, unless a page says otherwise.
- "You can copy, share, translate and adapt it anywhere, including in paid or commercial work, as long as you credit us."
- "Addons, WeakAuras, spreadsheets, videos and AI tools need the credit too." The credit goes "where your users will see it,
  such as the addon's description or the video description."
- Their example: "Talent data from Classic WoW Forever (classicwowforever.com/talents/warrior/), CC BY 4.0." If something was
  changed, say so ("adapted from").
- **Not covered:** names, artwork, icons and tooltip text ("belong to Blizzard Entertainment"), other people's screenshots
  and quotes, builds posted by players, and the site's logo, code and design.
- Some of its talent *text* is adapted from Talents Forever (Chris Baldwin, CC BY 4.0) and then needs that credit too. MH
  needs only the order, not the talent text (INFERRED: that extra credit is then probably not needed).

So MH would owe three things: the credit in a place players see (CurseForge description and the source line in the window), a
link to the page and the licence, and "adapted" if MH changes the order.

**Two weak points to know:**

1. Every page says: "The talent path is ours and hasn't been tested in game."
2. The about page says AI "helps with data processing, source comparisons and drafts", and that a person (Thomas) decides on
   publication. Talent ranks and prerequisites are checked against client records, according to the site.

## Can the Maxroll order be read directly at Maxroll?

**No, not from the page text (MEASURED).**

- https://maxroll.gg/wow-forever/class-guides/warrior-leveling-guide (Soda, updated 8 Dec 2026): three talent blocks, all
  just headed "Warrior Leveling Guide Talents". The third looks like a shield build but is not called Protection. No levels,
  no points, no sequence.
- https://maxroll.gg/wow-forever/class-guides/druid-leveling-guide (Rycn, updated 8 Dec 2026): three unnamed blocks, one with
  healing talents. No sequence.
- The order is probably in an embedded talent planner that only shows in a real browser (INFERRED). Footer: "© 2026 Maxroll a
  registered trademark of IGN Entertainment, Inc. All rights reserved." The linked terms (ziffdavis.com) could not be opened.

**The "/ Maxroll" part of MH's source line may be out of date.** The current timesaver Protection and Restoration guide pages
(updated 26 Dec 2026) no longer name Maxroll or any other outside source (MEASURED). Older snippets did (INFERRED), and
warcraftmaps still writes "Timesaver (Maxroll Protection leveling)" (MEASURED).

**Where two other MH orders seem to come from**, according to warcraftmaps (MEASURED there, not checked at the origin):
Holy Paladin = Maxroll's order through timesaver; Survival = "follows the Icy Veins order as listed on Timesaver". kami-labs'
bands for Icy Veins' Survival match MH's order as well. warcraftmaps' own Holy, Survival and Protection tables are
point-for-point the same as MH's, so that site is a copy, **not** an independent alternative for those three.

---

## Per order

"CWF" = classicwowforever.com, by Garazon, updated 23 Dec 2026, CC BY 4.0, full order 10-60. All CWF orders are MEASURED.
The second opinions are only there to judge the CWF order; they are not proposed as the source.

### 1. Holy Paladin (now: timesaver.gg, 16 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/paladin/holy/

Order: Spiritual Focus 5 (10-14), Healing Light 3 (15-17), Reverence 2 (18-19), Divine Favor (20), Illumination 4 (21-24),
Oath of Light (25), Infusion of Light 2 (26-27), Purifying Power 2 (28-29), Holy Shock (30), Illumination 5 (31), Divine
Precision 2 (32-33), Boundless Light 2 (34-35), Holy Power 4 (36-39), Light's Vigil (40), Holy Power 5 (41), Divine Intellect 5
(42-46), Benediction 5 (47-51), Conviction 3 (52-54), Precision 1 (55), Guardian's Favor 2 (56-57), Sacred Duty 2 (58-59),
Templar's Bulwark (60).

**Difference: 5 points.**
- Added: Divine Precision 2, Precision 1, Sacred Duty +1, Templar's Bulwark 1.
- Dropped: Holy Conduit 1, Sanctified Judgement 2, Pursuit of Justice 2.
- Same level: Divine Favor 20, Oath of Light 25, Holy Shock 30, Light's Vigil 40.
- Moved: Divine Intellect 53-57 to 42-46; Benediction 41-45 to 47-51.

**Second opinion:** stillsixty's end build differs from CWF by only one point (Improved Hammer of Justice instead of Templar's
Bulwark). MEASURED. Note: CWF itself says "Holy is slow to quest with" and "keep Holy for dungeons".

### 2. Marksmanship Hunter (now: timesaver.gg, 5 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/hunter/marksmanship/

Order: Lethal Attacks 5 (10-14), Efficiency 5 (15-19), Rapid Killing 2 (20-21), Improved Arcane Shot 3 (22-24), Trueshot Aura
(25), Careful Aim 4 (26-29), Scatter Shot (30), Careful Aim 5 (31), Mortal Shots 5 (32-36), Ranged Weapon Specialization 3
(37-39), Sniper Shot (40), Ranged Weapon Specialization 5 (41-42), Barrage 3 (43-45), Rapid Recuperation 2 (46-47), Improved
Stings 3 (48-50), Hawk Eye 3 (51-53), Deadly Aspects 5 (54-58), Focused Fire 2 (59-60).

**Difference: 10 points.**
- Added: Sniper Shot 1, Barrage 3, Improved Stings 3, Hawk Eye 3.
- Dropped: Endurance Training 3, Bestial Swiftness 1, Unleashed Fury 4, Improved Arcane Shot -2.
- Same level: Lethal Attacks 10-14, Rapid Killing 20-21, Trueshot Aura 25.
- Moved: Careful Aim 15-19 to 26-31; Mortal Shots 26-32 to 32-36; Scatter Shot 51 to 30; Deadly Aspects 40-44 to 54-58.
- **MH's note that this build skips Sniper Shot would have to go:** CWF takes it at 40.

**Second opinion:** Sniper Shot is taken by stillsixty (47) and by the LePrestore order on warcraftmaps (40), both MEASURED.
Three of the four orders with levels take it; MH's is the one that does not.

### 3. Survival Hunter (now: timesaver.gg, 5 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/hunter/survival/

Order: Improved Tracking 5 (10-14), Savage Strikes 2 (15-16), Survivalist 3 (17-19), Deterrence (20), Surefooted 3 (21-23),
Clever Traps 1 (24), Counterattack (25), Predator's Edge 4 (26-29), Strider Kick (30), Predator's Edge 5 (31), Expose Prey 2
(32-33), Resourcefulness 2 (34-35), Lightning Reflexes 4 (36-39), Lacerating Strikes (40), Lightning Reflexes 5 (41),
Survivalist's Discipline 2 (42-43), Survivalist 5 (44-45), Lethal Attacks 5 (46-50), Careful Aim 5 (51-55), Deadly Aspects 5
(56-60).

**Difference: 10 points.**
- Added: Deterrence 1, Counterattack 1, Resourcefulness +1, Survivalist +2, Deadly Aspects 5.
- Dropped: Clever Traps -1, Survival Tactics 2, Lone Wolf 1, Improved Stings 3, Efficiency 1, Mortal Shots 2.
- Moved: Strider Kick 35 to 30; Expose Prey 36-37 to 32-33; Lightning Reflexes 40-44 to 36-41; **Lacerating Strikes 45 to
  40**; Lethal Attacks 10-14 to 46-50.
- It opens with Improved Tracking, which MH's own note already says most guides do.

**Second opinion:** stillsixty ends only 3 points away from CWF and also has Lacerating Strikes at 40. MEASURED.
**Check in the client first:** Counterattack (19306) lists spell level 30 in the data, while CWF takes the talent at 25. Other
talents with that pattern turned out fine according to MH's Lua comments, but this one has not been checked.

### 4. Assassination Rogue (now: timesaver.gg, 3 Nov 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/rogue/assassination/

Order: Malice 5 (10-14), Improved Slice and Dice 3 (15-17), Ruthlessness 2 (18-19), Lethality 2 (20-21), Remorseless Attacks 2
(22-23), Blood Splatter 1 (24), Cold Blood (25), Vile Poisons 4 (26-29), Venom (30), Relentless Strikes 5 (31-35), Ruthlessness
3 (36), Seal Fate 3 (37-39), Mutilate (40), Coup de Grace 3 (41-43), Efficient Strikes 2 (44-45), Puncturing Wounds 3 (46-48),
Precision 3 (49-51), Composure 2 (52-53), Endurance 2 (54-55), Flawless Execution (56), Aggression 3 (57-59), Opportunity 1 (60).

**Difference: 10 points, and most key talents move.**
- Added: Blood Splatter 1, Vile Poisons 4, Composure 2, Aggression 3.
- Dropped: Deflection 2, Improved Poisons 5, Opportunity -3.
- Moved: **Mutilate 56 to 40**; Cold Blood 36 to 25; Venom 46 to 30; Relentless Strikes 47-51 to 31-35; Seal Fate 52-54 to
  37-39; Malice 23-32 to 10-14.

**Second opinion:** the strongest of the nine. stillsixty and LePrestore (on warcraftmaps) also have Mutilate at 40 (MEASURED);
Mobalytics has it in the 40s according to kami-labs (MEASURED there). MH's 56 stands alone.
**Check first:** Vile Poisons and Improved Poisons are two different talents (three other lists have both). Take the right node.

### 5. Discipline Priest (now: timesaver.gg, 5 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/priest/discipline/

Order: Wand Specialization 2 (10-11), Power in Light 3 (12-14), Mental Strength 4 (15-18), Holy Precision 1 (19), Improved Power
Word: Shield 3 (20-22), Meditation 2 (23-24), Soul Warding (25), Meditation 3 (26), Inner Focus (27), Mental Strength 5 (28),
Silent Resolve 1 (29), Penance (30), Renewed Hope 5 (31-35), Divine Aegis 3 (36-38), Mental Agility 1 (39), Power Infusion (40),
Mental Agility 3 (41-42), Twin Disciplines 5 (43-47), Holy Specialization 5 (48-52), Divine Fury 5 (53-57), Improved Renew 3
(58-60).

**Difference: 5 points.**
- Added: Mental Strength +3, Silent Resolve 1, Improved Renew +1.
- Dropped: Twilight Focus 3, Power in Light -2.
- Same level: Wand Specialization 10-11, Penance 30, Renewed Hope 31-35, Divine Aegis 36-38, Power Infusion 40.
- Moved: Twin Disciplines 12-17 to 43-47; Power in Light 54-58 to 12-14; Inner Focus 20 to 27.

**Also better on one point:** MH's current order is timesaver's "40 to 60" healer build, meant from 40 after a reset. CWF's is
written for 10-60. **Second opinion:** stillsixty also has Penance 30 and Power Infusion 40, but ends 11 points from MH's build.

### 6. Demonology Warlock (now: timesaver.gg, 5 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/warlock/demonology/

Order: Unholy Power 5 (10-14), Demonic Energies 2 (15-16), Fel Vitality 3 (17-19), Demonic Sacrifice (20), Master Summoner 2
(21-22), Demonic Aegis 2 (23-24), Demonic Brand 3 (25-27), Fel Domination (28), Demonic Embrace 1 (29), Soul Link (30), Demonic
Knowledge 3 (31-33), Decimation 1 (34), Master Demonologist 5 (35-39), Demonic Pact (40), Decimation 2 (41), Bane 5 (42-46),
Aftermath 5 (47-51), Ruin 5 (52-56), Agonizing Flames 3 (57-59), Improved Corruption 1 (60).

**Difference: 22 points, almost all after 40.**
- Added: Demonic Aegis 2, Decimation 2, Bane 5, Aftermath 5, Ruin 5, Agonizing Flames 3.
- Dropped: Improved Sayaad 3, Improved Health Funnel 1, Improved Corruption -4, Suppression 5, Demonic Embrace -4, Improved Life
  Tap 2, Pandemic 3.
- Same level: Unholy Power, Demonic Energies, Fel Vitality (10-19), Demonic Brand 25-27, Fel Domination 28, Soul Link 30,
  Demonic Knowledge 31-33, Master Demonologist 35-39, Demonic Pact 40.
- Moved: Demonic Sacrifice 29 to 20.

**Second opinion: CWF is the odd one out after 40.** These finish in Affliction, like MH:
- stillsixty: Improved Corruption at 42-46 (MEASURED).
- Method, by Roguery, 10 Dec 2026: "Improved Corruption" 5, last Suppression point, Malevolence 5 (MEASURED; only a sequence with
  one level marker, and its terms forbid reuse).
- Mobalytics, only 7 points from MH (MEASURED at kami-labs, 12 Nov).
- Wowhead, by Zephan, 22 Dec 2026: close to MH according to MH's own Lua comment; I could not read the page.
- The WoW Handbook order on warcraftmaps is mixed: mostly Affliction, last five points in Bane (MEASURED).

That does not prove the Destruction finish is worse; no source here compares the two.

### 7. Protection Warrior (now: "timesaver.gg / Maxroll", 4 Nov 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/warrior/protection/ (Maxroll itself: not readable, see above)

Order: Shield Specialization 5 (10-14), Improved Bloodrage 2 (15-16), Anticipation 3 (17-19), Defiance 3 (20-22), Improved Revenge
3 (23-25), Vanguard (26), Improved Sunder Armor 3 (27-29), Concussion Blow (30), Last Stand (31), Focused Rage 3 (32-34), Bastion
5 (35-39), Shield Slam (40), Anticipation 5 (41-42), Improved Thunder Clap 3 (43-45), Master of Defense 2 (46-47), Improved Shield
Wall 2 (48-49), Deflection 5 (50-54), Cruelty 5 (55-59), Improved Charge 1 (60).

**Difference: 9 points.**
- Added: Defiance 3, Improved Sunder Armor 3, Improved Shield Wall 2, Anticipation +1.
- Dropped: Improved Rend 3, Unbridled Wrath 5, Improved Charge -1.
- Same level: Shield Specialization 10-14, Concussion Blow 30, Bastion 35-39, Shield Slam 40.
- Moved: Last Stand 23 to 31; Improved Revenge 15-17 to 23-25; Improved Thunder Clap 18-22 to 43-45.

**Second opinion:** stillsixty is the same as MH at 10-22 and close up to 40, then also takes Defiance, Improved Sunder Armor and
Improved Shield Wall, and also drops Unbridled Wrath (MEASURED). So the end build of CWF has support; its early order (Thunder
Clap late) does not. **For the current order too:** timesaver marks it "Changed by Blizzard after this build was last updated"
(a Bastion change of 23 Dec, MEASURED).

### 8. Restoration Druid (now: "timesaver.gg / Maxroll", 3 Nov 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/druid/restoration/ (Maxroll itself: not readable, see above)

Order: Nature's Focus 5 (10-14), Naturalist 5 (15-19), Reflection 3 (20-22), Bloom (23), Gift of Nature 1 (24), Swiftmend (25),
Improved Rejuvenation 3 (26-28), Tranquil Spirit 1 (29), Nature's Swiftness (30), Gift of Nature 5 (31-34), Living Spirit 3
(35-37), Improved Regrowth 2 (38-39), Wild Growth (40), Improved Regrowth 5 (41-43), Tranquil Spirit 5 (44-47), Heart of the Wild 5
(48-52), Subtlety 3 (53-55), Genesis 5 (56-60).

**Difference: 8 points.**
- Added: Nature's Focus 5, Subtlety 3.
- Dropped: Nature's Majesty 2, Moonglow 3, Nature's Splendor 1, Improved Tranquility 2.
- Same level: Naturalist 15-19, Swiftmend 25, Improved Rejuvenation 26-28, Wild Growth 40.
- Moved: Bloom 20 to 23; Nature's Swiftness 33 to 30; Reflection 34-36 to 20-22; **Heart of the Wild 10-14 to 48-52**.

**Second opinion:** stillsixty opens the same way (Nature's Focus, Naturalist, Reflection), with Nature's Swiftness at 30 and Heart
of the Wild late (MEASURED; that is its raid build). Icy Veins is very different: it starts in Balance (MEASURED at kami-labs).
CWF says Restoration is for healing dungeons and that you quest in a damage spec.

### 9. Elemental Shaman (now: wowforeverguides.com, Harenil, 24 Dec 2026)

**Best alternative:** CWF, https://classicwowforever.com/class-guides/shaman/elemental/

Order: Convection 5 (10-14), Elemental Alacrity 3 (15-17), Call of Flame 2 (18-19), Elemental Focus (20), Call of Flame 3 (21),
Concussion 3 (22-24), Eye of the Storm 3 (25-27), Concussion 5 (28-29), Call of Thunder (30), Lightning Overload 3 (31-33),
Elemental Reach 1 (34), Elemental Fury 5 (35-39), Lightning Mastery (40), Elemental Reach 2 (41), Thundering Strikes 5 (42-46),
Tidal Focus 5 (47-51), Ancestral Knowledge 5 (52-56), Mindfulness 3 (57-59), Natural Grace 1 (60).

**Difference: 9 points, but the core is the same.**
- Added: Ancestral Knowledge 5, Mindfulness 3, Natural Grace 1.
- Dropped: Reverberation 5, Earthbound 1, Elemental Warding 3.
- Same level: Convection 10-14, Elemental Alacrity 15-17, Elemental Focus 20, and everything from 30 to 40.
- Moved: Call of Flame 50-52 to 18-21; Tidal Focus 56-60 to 47-51.
- It also starts in Elemental, so MH's note (Wowhead and timesaver start in Restoration for mana) stays true.

**Second opinion:** stillsixty takes the same Ancestral Knowledge, Mindfulness and Natural Grace points and also drops Reverberation
and Elemental Warding (MEASURED). Icy Veins drops those two as well (MEASURED at kami-labs).

---

## Not checked, or not possible

- Wowhead's own orders, Icy Veins and Mobalytics pages, and the Maxroll planner: need a real browser. No block was worked around.
- Node ids, spell ids and level gates of the talents that would be **new** in MH: not looked up. That must be measured in the
  client data before building.
- Whether any order plays better: no source tested that, and neither did I.
- I found no other source with a licence that allows reuse. That is what I found, not proof that none exists.
- LePrestore, ForeverSpec, WoW Handbook, WoW Forever Builds, BrokenMeta and RankedBoost were only seen as quoted by warcraftmaps.

## End table

| Order | Alternative? | Size of difference | Advice |
|---|---|---|---|
| Holy Paladin | Yes, CWF | Small (5 points) | Switch; stillsixty is one point away from it |
| Marksmanship Hunter | Yes, CWF | Medium (10) | Switch; remove the "skips Sniper Shot" note |
| Survival Hunter | Yes, CWF | Medium (10) | Switch; check Counterattack at 25 first |
| Assassination Rogue | Yes, CWF | Large (10, Mutilate 56 to 40) | Switch; best supported of all; check the Vile Poisons node |
| Discipline Priest | Yes, CWF | Small (5) | Switch; written for 10-60, the current one from 40 |
| Demonology Warlock | Yes, CWF | Large (22, nearly all after 40) | Wait; the others finish in Affliction. Read Wowhead (Zephan) in a browser first |
| Protection Warrior | Yes, CWF; not readable at Maxroll | Medium (9) | Switch; end build supported, early order less so |
| Restoration Druid | Yes, CWF; not readable at Maxroll | Medium (8) | Switch; opening supported by stillsixty |
| Elemental Shaman | Yes, CWF | Small to medium (9, core 30-40 the same) | Switch |

Price of switching: visible credit to Classic WoW Forever (CC BY 4.0) for players, and MH then leans on one source whose orders,
in its own words, have not been tested in game.
