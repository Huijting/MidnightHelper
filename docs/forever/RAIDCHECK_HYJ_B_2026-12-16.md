# Controleronde raidgids Hyjal Summit (WoW Forever) - RONDE B - 16 dec 2026

Instance map 2981, 13 bazen. Onze tekst is van 11 dec 2026. Ronde A is NIET gelezen.
Gelezen in de repo: ForeverRaidGuideData.lua (r. 33-35 en 191-298) en de grep `^\s*FDG_HY_` in Locales/enUS.lua.
Achtergrond: C:\Users\RobHu\Tools\verhuizing\raids\hyjal_B1/B2/B3.md.

## Bronnen (codes)

Data, zelf gemeten:
- **DB2**: wago.tools DB2 via `tools/gamedata.py`, Forever build 1.60.1.71427 (14 dec), gemeten 16 dec.
- **TT**: Wowhead Forever tooltip-JSON (nether.wowhead.com/forever/tooltip/...), gelezen 16 dec.

Gidsen van na de opening van de raid (9 dec):
- **MOB**: mobalytics.gg/wow-forever bazengidsen, "Updated on Dec 13, 2026".
- **METH**: method.gg/wow-forever. Sylvestris 13 dec, Minderel 15 dec. Bandalar 7 dec, dus van voor de opening.
- **EVF**: theeverflame.com Hyjal-gids, "Checked 15 December 2026". Bouwt op Method; niet onafhankelijk van METH.
- **WFB**: wowforever.be Hyjal-gids, 15 dec. Met hotfix-overzicht.
- **WBF**: wowbuildsforever.com, 16 dec.
- **WCM**: warcraftmaps.com, 14 dec.
- **WHB**: wowhandbook.com, 16 dec.
- **WT**: warcrafttavern.com Sylvestris-gids, zonder datum.
- **JAM**: YouTube Jampanos, 12 dec.

Oudere gidsen (CC, MN, UM) tellen alleen als achtergrond.

Regel: GEMETEN = gezien in een genoemde, gedateerde bron. AFGELEID = door mij beredeneerd.

---

## Per sleutel

### Algemeen

- **FDG_HY_INFO_ROUTE** - **FOUT** (verouderd).
  - De zin "Only the north wing's order is known" klopt niet meer. De volgorde binnen elke vleugel is nu bekend; zie "Route".
  - GEMETEN: WFB 15 dec, MOB 13 dec, METH 15 dec.
  - Voorstel: "Bandalar comes first. Then three wings, in any order you like. In each wing the bosses come in a set order. Then the last three bosses."
- **FDG_HY_INFO_NOATT** - **KLOPT**.
  - GEMETEN: WFB 15 dec (geen attunement nodig) en MOB / EVF ("20-player").

### 1 Bandalar, Summit Guardian (npc 249790)

- **1_D1** - **KLOPT**. GEMETEN: MOB 13 dec (Wild Slash is a tank frontal) en METH 7 dec.
- **1_D2** - **KLOPT**. GEMETEN: MOB 13 dec.
  - Heaven's Wrath marks 3 players. After 6 s it hits everything within 10 yd. Run out.
- **1_D3** - **KLOPT**. GEMETEN: MOB 13 dec.
  - The off-tank picks up the Treants and puts them under the boss.
  - METH 7 dec: 7 Treants.
- **1_T** - **KLOPT**. GEMETEN: MOB 13 dec.
  - Entangling Roots hits 5 players for 9 s. It is Magic: dispel quickly.

### 2 Old Gloomlurker (npc 250070)

- **2_D1, 2_D2, 2_D3, 2_T** - **KLOPT**. GEMETEN: WFB 15 dec, which describes the same water, mist, Foglurker and Horrors.
- Note: the Horrors have 25% less health since 10 dec (hotfix). The text has no numbers, so nothing to change.

### 3 Gharalis the Abyssal (npc 250075)

- **3_D1** - **KLOPT** for what the spell does. GEMETEN: TT 1263733 Rotting Spit, "1562 Shadow damage to all players within 50 of where the acid lands".
  - Note: the guides describe it differently, so it may look different in game.
    - WFB says it "hits everyone in front".
    - WBF says "three slow globs that leave pools. Dodge them".
  - Not changed because of this; TT is the hard source.
- **3_D2** (guess) - **NU BEVESTIGD (guess eraf)**. GEMETEN from 3 sources:
  - TT 1287664 Unstable Possession: +5% damage dealt, +20% damage taken.
  - WFB 15 dec: he returns with Unstable Possession, +5% dealt / +20% taken.
  - WBF 16 dec: "Each time he gets back up, Gharalis deals 5% more damage and takes 20% more".
  - Clearer wording (optional, from WFB + WBF): "Each time Kathris brings him back, he deals 5% more damage but takes 20% more."
- **3_T** (guess) - **NU BEVESTIGD (guess eraf)**. GEMETEN from 3 sources:
  - WBF 16 dec: the globs leave pools.
  - WHB 16 dec: "Avoid green acid pools".
  - TT 1263738: a Nature damage pool on the ground.
- **Missing from the text** (see "Nieuw sinds 11 dec"): the start with Pearls of Elune, and Kathris who possesses Gharalis. The fight ends when Kathris is at 40%.

### 4 Kathris the Haunted (npc 250077)

- **4_D1** - **KLOPT**. GEMETEN from 2 sources:
  - WBF 16 dec: 5 ghosts at 30%, 8 at 20%, 10 at 10% (Soul Vigor).
  - WFB 15 dec / WHB 16 dec: she starts at about 40%.
- **4_D2, 4_D3, 4_T** - **KLOPT**. GEMETEN: WFB 15 dec, WBF 16 dec.
- Note: Fragmented Soul has 20% less health since 15 dec (hotfix).

### 5 Ancient of Decay (npc 250076)

- **5_D1** - **KLOPT**. GEMETEN: MOB 13 dec.
  - Rotting Breath is a frontal. It cuts healing by 25% per stack. Swap tanks at 2 stacks.
  - Optional addition: "Tanks: swap at 2 stacks."
- **5_D2** - **KLOPT** in meaning. GEMETEN: MOB 13 dec + EVF 15 dec.
  - MOB: run out of the raid, then get dispelled.
  - EVF: dispel on one agreed side of the room.
- **5_D3** - **NOG ONZEKER**. The "5 seconds" is in no current source. MOB 13 dec says they "take a while to blow up".
  - Voorstel: "Mushrooms grow under players and then explode. Keep moving a few steps at a time."
- **5_T** - **FOUT**.
  - "Cure the disease fast" is wrong advice. Curing Mycosis leaves red mushrooms that put it back on players.
  - MOB 13 dec: "be dispelled by an assigned player once they are out of the raid ... NEVER randomly dispel".
  - EVF/Method 15 dec: agree on one side of the room for dispels.
  - Voorstel: "Healers: do not cure the disease at once. Cure it only after the player has left the group. Curing it leaves mushrooms."

### 6 Time-Lost Battalion (no npc in data; encounter 3339)

- **6_D1** - **KLOPT**. GEMETEN from 2 sources:
  - MOB 13 dec: the order is Vaelorian, then Basaltus, then Astraea. On the second lap the next one comes in when the one before dies.
  - EVF 15 dec: the next one wakes at 50%, the current one goes quiet at 40%, and there is a second lap at 10%.
  - Nuance: for a short time two commanders are active at once.
- **6_D2** - **KLOPT**. GEMETEN: MOB 13 dec (small adds keep spawning).
- **6_D3** - **KLOPT**. GEMETEN: MOB 13 dec.
  - Boulder Toss can kill in one hit.
  - Avalanche Wave knocks all players into the air.
- **6_T** - **FOUT**.
  - The advice is the other way round: break her shield fast.
  - MOB 13 dec: "When she casts Prismatic Aegis, it's vital to quickly get rid of the shield as the damage she does is very high". DPS "very quickly burst it down as your #1 priority".
  - EVF 15 dec: "Burn through her Prismatic Aegis shield while healers cover the damage it pulses".
  - Voorstel: "When Astraea casts Prismatic Aegis, break her shield fast. She hurts the raid while it holds."

### 7 Sylvestris and Stormwraith (npc 257638)

- **7_D1** - **KLOPT**. GEMETEN: METH 13 dec ("shared health pool") and EVF 15 dec.
- **7_D2** (guess) - **NU BEVESTIGD (guess eraf)**. GEMETEN:
  - TT 1272794 and TT 1272804, both Elune's Grace with 99% less damage taken: one for Sylvestris, one for Stormwraith.
  - METH 13 dec: "Elune blesses Sylvestris, reducing all incoming damage by 99%".
  - MOB 13 dec: in phase 2 "Sylvestris will become immune to damage".
- **7_D3** (guess) - **FOUT**.
  - The 50% is wrong. Only JAM 12 dec and the old CC say 50%.
  - The current guides say Stormwraith joins at 75-80% and both fight from 60%:
    - MOB 13 dec: P1 100-75%, P2 Stormwraith 75-60%, P3 both 60-0%.
    - METH 13 dec: P1 100-80%, P2 80-60%, P3 60-0%. "Elune's Grace will be removed when Stormwraith reaches 60%".
    - WT: lands "at around 75-80%", "at around 60% she'll mount Stormwraith".
  - Voorstel: "Stormwraith joins at about 75-80%. From 60% you fight both at once."
- **7_T** (guess) - **NU BEVESTIGD (guess eraf)**.
  - GEMETEN: MOB 13 dec + METH 13 dec. In phase 2 Sylvestris takes 99% less damage, so you hit Stormwraith.
  - Clearer wording (optional): "In phase 2, hit Stormwraith: Sylvestris takes 99% less damage then."

### 8 Anara Chillwind, Priestess of the Eclipse (npc 249787)

- **8_D1** - **KLOPT**. GEMETEN: MOB 13 dec.
  - Lunar Mark leaves a slowing Collapsing Star.
  - Umbral Mark leaves a Black Hole that "eventually kill[s] anybody who touches it".
- **8_D2** - **FOUT**.
  - "Spread out" is the wrong advice. MOB 13 dec: "Stars fall down on random players location after a small delay". Then "As soon as Starfall has finished casting, your entire raid will rotate Counter-clockwise".
  - Voorstel: "Starfall drops stars where players stand, after a short delay. When the cast ends, move on with the group."
- **8_D3** - **KLOPT**. GEMETEN: MOB 13 dec.
  - She teleports to the middle and pulls players in.
  - "instantly killing anybody who touches her"; "Do not be in the middle when the cast finishes".
- **8_T** - **KLOPT**. GEMETEN: MOB 13 dec (marks are moved aside and dispelled there).
- Note: the 11 and 15 dec hotfixes changed Anara a lot (see "Hotfixes"). The text has no numbers, so nothing to change.

### 9 Elder Minderel / The Restoration of Ala'ro (npc 253861)

- **9_D1** - **KLOPT**. GEMETEN from 2 sources:
  - METH 15 dec: Druid of the Talon drains Ala'ro. At 100% Ala'ro breaks Minderel's shield.
  - MOB 13 dec: says the same.
- **9_D2** - **NOG ONZEKER** (the water part). "Adds come" is right.
  - Neither METH 15 dec nor MOB 13 dec mentions water or a reset. An empty search proves nothing.
  - The most important thing about the adds is missing from the text. Both sources say Druid of the Claw kills the player it reaches, so it must be slowed, stunned and kited. The Huntresses must be kept apart (+15% damage near each other).
  - Voorstel: "Adds keep coming. A Druid of the Claw kills the player it reaches: slow it, stun it, kill it first."
- **9_D3** - **KLOPT**. GEMETEN from 2 sources: METH 15 dec and MOB 13 dec both say 10 s and +25% Fire damage taken.
- **9_T** - **KLOPT**. GEMETEN from 2 sources:
  - DB2 71427: Bloom is 1288559 with DispelType 4 = Poison.
  - METH 15 dec: "Dispel Bloom (poison), Wither (disease), and Enfeeble (curse)".
  - Optional addition:
    - DB2 Wither 1288560 has DispelType 3 = Disease.
    - DB2 Enfeeble 1288558 has DispelType 2 = Curse.
    - Voorstel: "Healers: Ala'ro is your main job. Later, cure Bloom (poison), Wither (disease) and Enfeeble (curse)."

### 10 Tracker Stillwind (npc 250074)

- **10_D1** - **KLOPT**. GEMETEN: EVF 15 dec (Multi-Shot cone, every 10 s, for 4 s).
- **10_D2** - **KLOPT**. GEMETEN: EVF 15 dec (Freezing Arrow leaves traps).
  - Extra: during Howling Wind the off-tank sets off a trap, and the raid stands in it so the wind does not push them.
- **10_D3** - **KLOPT**. GEMETEN: EVF 15 dec.
- **10_D4** - **KLOPT**. GEMETEN: EVF 15 dec (Pierce Armor, -75% armor for 15 s; swap).
- **10_T** - **FOUT**. Serrated Barb is no longer a poison.
  - GEMETEN, DB2 build 71427: 1287976 has DispelType 0 and Mechanic 0. The description says "$s1 Physical damage and $s2 Physical damage every $t2 sec".
  - Positive control in the same query: Dreadful Screech has DispelType 1, Wither has DispelType 3.
  - GEMETEN, TT 16 dec: "Fires a serrated arrow ... 2226 to 2460 Physical damage and 1066 to 1121 Physical damage every 3 sec for 15 sec".
  - GEMETEN, EVF 15 dec: "hits four players and makes them bleed for 15 seconds".
  - In the old B3 measurement (an earlier build) it was a Nature poison with DispelType 4. So it was changed. The 14 dec build is AFGELEID as the moment of change.
  - Voorstel: "Healers: Serrated Barb makes players bleed for 15 seconds. You cannot cure it with a spell: heal them through it."
  - The "cannot cure" part is AFGELEID from DispelType 0.

### 11 Council of Thorns (npc 250082; others 250083, 250084, 250085)

- **11_D1** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec.
- **11_D2** - **FOUT**. The caster's name is wrong.
  - MOB 13 dec and WFB 15 dec: Sendariel casts Hurricane.
  - Only WCM 14 dec names Ashleaf (Baelin).
  - Voorstel: "Sendariel casts Hurricane on a random player. Leave it at once: it slows you."
- **11_D3** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec.
- **11_D4** - **FOUT**. The wrong druid is named.
  - MOB 13 dec + WFB 15 dec: Tranquilizing Shot removes Tiger's Fury from Baelin.
  - Voorstel: "Hunters: Tranquilizing Shot removes Baelin's Tiger's Fury."
- **11_D5** (guess) - **NU BEVESTIGD (guess eraf)** for "one health pool". GEMETEN: MOB 13 dec, WFB 15 dec, WCM 14 dec ("share about 2.5 million health").
  - "So the kill order does not matter" is AFGELEID and misleading. MOB and WFB still say: focus Sendariel.
  - Voorstel: "They share one health pool, so they die together. Guides say: hit Sendariel most."
- **11_T** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec.

### 12 Nythus the Dreambound (npc 250078)

- **12_D1** - **KLOPT**. GEMETEN: TT 1270810 Unstable Dream (+1000% mana regen, +15% haste).
  - Known bug (MOB 13 dec, WFB 15 dec): the mana regen stops after the first Unstable Dream.
- **12_D2** - **KLOPT**. GEMETEN: TT 1270648 Dreamless Waking (stunned, +100% damage taken).
- **12_D3** (guess) - **NU BEVESTIGD (guess eraf)**. GEMETEN from 4 sources:
  - TT 1270262 Emerald Lightning: arcs to another nearby target, up to 20.
  - MOB 13 dec: chains to a nearby ally.
  - WFB 15 dec: ranged spread out.
  - WBF 16 dec: "jumps between players".
  - Clearer wording (optional): "Emerald Lightning hits a player and jumps to players close by. Ranged: spread out."
- **12_T** (guess) - **NU BEVESTIGD (guess eraf)**. GEMETEN: MOB 13 dec, WFB 15 dec, WBF 16 dec ("Dreamless Waking ... this is the time to use cooldowns").

### 13 The Wild King (npc 250079, Valdrus Blackthorne)

- **13_D1** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec. From 85% Dreamfall never stops.
- **13_D2** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec.
- **13_D3** - **KLOPT**. GEMETEN: MOB 13 dec, WFB 15 dec (Convoke at 65%).
  - Note: the Wild Spirits have 25% less health since 15 dec.
- **13_D4** - **FOUT** (second half).
  - The dispel part is right. DB2: Dreadful Screech 1269585 has DispelType 1 = Magic.
  - "Spread out for Chain Lightning" is wrong. MOB 13 dec + WFB 15 dec: Chain Lightning should hit only the tank.
  - Voorstel: "Healers: cure Malignancy (a poison) and dispel Dreadful Screech (Magic). Chain Lightning should hit only the tank: everyone else stays away from him."
- **13_T** - **KLOPT**. GEMETEN: DB2 Dire Laceration 1269603 (DispelType 0), MOB 13 dec.

### Loot role lines

- **L_MELEE** - **KLOPT**. GEMETEN: TT 278202 Dreampiercer, polearm with +22 Str and +19 Sta. It now has ilvl 70.
- **L_CASTER** - **FOUT**.
  - GEMETEN, TT 16 dec: both items now say "Increases damage and healing done by magical spells and effects by up to 98".
    - 278209 Bandalar's Grasp: fist weapon, +1.1% hit, 10.14% from Bandalar.
    - 278229 Soulrip Staff: +2.0% crit, Soulrip proc, 20.00% from Kathris.
  - It went up because of the 14 dec item level hotfix (WFB 15 dec).
  - Voorstel: "caster/healer (+98 spell power)".
  - Safer against later hotfixes: "caster/healer (weapon with spell power)".
- **L_TANK** - **KLOPT**. GEMETEN: TT 278208 Seed of Eternity (trinket, +10 Defense, 12.22% from Bandalar).
- **L_AGI** - **KLOPT**. GEMETEN: TT 278426 Gloomrunner's Ring (+13 Agi, +13 Sta, +1.5% hit, 12.75% from Gloomlurker).
- **L_HEALER** - **KLOPT**. GEMETEN: TT 278453 Whisperchain Amulet (+1.0% crit, healing +24, 13.02% from Kathris).
- **L_BOOTS** - **KLOPT**. GEMETEN: TT 279040 Corrupted Boots of the Warden (Classes: Hunter, Mage, Druid; 37.50% from Stillwind).
  - 279041 and 279042 are the other two tokens of the same set (in the data, not checked again).

### Loot: anything important missing? (GEMETEN from WFB 15 dec, unless noted)

- **Tier tokens:** you hand them in at Loren Ravenlock.
  - Kathris: Corrupted Pauldrons (tier tokens). Per WBF, Kathris is one of the three wing bosses that drop two tier tokens.
  - Wild King: Corrupted Chestguard (three versions).
- **Wild King:** Sorlandris, Darkened Apotheosis Signet, Crown of the Wild King.
- **Nythus:** Twisted Bough (legendary).
- **Stillwind:** Tome of Tranquilizing Shot (Hunter). Useful because of 11_D4.
- **Eskhandar's Left Claw** from Bandalar and **Eskhandar's Right Claw** from Sylvestris.
- **Ancient of Decay:** Seed of Unreason. MOB also names Wyr'raendor, the Rotcleaver.
- **Gharalis:** 278504 Gharalis' Nightmare, ilvl 75 neck, anti-Undead, 4.07% drop (TT 16 dec). This is a "very rare" type item; not needed in the list.
- AFGELEID advice: if a line is added, choose the tier tokens (Kathris, Wild King) and the Tome for Hunters. Those matter to the most players.

---

## Encounter ids and npc ids

### DungeonEncounter, map 2981

GEMETEN: DB2 build 1.60.1.71427, read 16 dec. Positive controls in the same table: Onyxia 1084 (map 249) and the map 3052 rows.

| Encounter | id | OrderIndex | bit |
| --- | --- | --- | --- |
| Bandalar, Summit Guardian | 3337 | 0 | 0 |
| Old Gloomlurker | 3338 | 1000 | 1 |
| Time-Lost Battalion | 3339 | 2000 | 2 |
| Sylvestris and Stormwraith | 3340 | 3000 | 3 |
| Priestess of the Eclipse (Anara) | 3341 | 4000 | 4 |
| The Restoration of Ala'ro (Minderel) | 3342 | 5000 | 5 |
| Tracker Stillwind | 3343 | 6000 | 6 |
| Ancient of Decay | 3344 | 7000 | 7 |
| Gharalis the Abyssal | 3345 | 8000 | 8 |
| Kathris the Haunted | 3346 | 9000 | 9 |
| Council of Thorns | 3347 | 10000 | 10 |
| Nythus the Dreambound | 3348 | 11000 | 11 |
| The Wild King | 3349 | 12000 | 12 |

- Minderel has Flags 1156. All the others have Flags 1028.
- Battalion has CompleteWorldStateID 31171.
- AFGELEID: OrderIndex is NOT the route. For example, Ancient (7000) comes before Battalion (2000) in the game.
- The JournalEncounter query gave HTTP 400. That proves nothing.

### NPC ids

GEMETEN: TT Forever npc tooltip, 16 dec, zone 16597. The coordinates are only weak support (AFGELEID).

- **253861** Elder Minderel: exists, spawns around 34,56. Right for Minderel.
- **250074** Tracker Stillwind: exists, spawns around 31.3,55. Right for Stillwind and for the boots loot rows.
- **250082** Elder Sendariel, "Druid of Thorns": the npc used in the data for the Council.
- **250083** Lady Starsong, "Augur of Thorns": Council member.
- **250084** Baelin Ashleaf, "Naturalist of Thorns": Council member.
- **250085** Mave Whisperwind, "Priestess of Thorns": Council member.
- All four Council npcs spawn around 35.5-36.7, 43-45.
- Other bosses, for reference:
  - 249790 Bandalar: around 37.6,43.
  - 250070 Gloomlurker: around 41,37.
  - 250075 Gharalis: no spawns in TT.
  - 250077 Kathris: around 53.7,50.
  - 250076 Ancient: around 43,44.
  - 257638 Sylvestris: around 51.7,44.
  - 249787 Anara: around 36.5,50.
  - 250078 Nythus: 35.1,44.
  - 250079 Wild King: 0 spawns in TT (a summoned or scripted npc is AFGELEID).
- All npc ids in the data exist and fit the boss they belong to.

---

## Route

- **Start:** Bandalar, Summit Guardian. GEMETEN: WFB 15 dec; MOB 13 dec ("available after defeating Bandalar").
- **Three wings, in any order.** GEMETEN: WBF 16 dec says the order of the wings "isn't fixed" (1 source; our text already says this).
- **North, The Undergrove:** Old Gloomlurker, then Gharalis, then Kathris.
  - GEMETEN: WFB 15 dec says Kathris is "the last boss of the northern path".
  - WFB/WBF: after Gharalis, Kathris flies off; "she is the next boss".
- **East, The Verdant Labyrinth:** Ancient of Decay, then Time-Lost Battalion, then Sylvestris.
  - GEMETEN: MOB 13 dec says Ancient is "the first boss of the Verdant Labyrinth".
  - WFB 15 dec: "After him the path goes on to the Time-Lost Battalion".
  - MOB hub lists Ancient, Battalion, Sylvestris in that order.
  - Sylvestris as the third boss: MOB hub order + AFGELEID (the other two come before her).
- **South, The Southern Peaks:** Anara Chillwind, then Elder Minderel, then Tracker Stillwind.
  - GEMETEN: MOB 13 dec says Anara is "the first boss in the Southern Peaks". WFB 15 dec says the same.
  - Minderel as second: WFB 15 dec + METH 15 dec ("the second boss of the Bear Wing").
  - Stillwind as third: MOB hub order + AFGELEID.
  - Note: Method calls this wing the "Bear Wing". MOB and WFB call it the Southern Peaks.
- **Centre, The Rootspire (end):** Council of Thorns, then Nythus, then The Wild King. GEMETEN: WFB 15 dec, MOB hub.
- **Summary:** our data order for wing 2 (Ancient, Battalion, Sylvestris) and wing 3 (Anara, Minderel, Stillwind) is right. Only INFO_ROUTE must lose the line "Only the north wing's order is known".

---

## Nieuw sinds 11 dec (not in our text yet)

1. **Gharalis start and Kathris** (GEMETEN: WFB 15 dec, WBF 16 dec, WHB 16 dec).
   - You start Gharalis by placing Pearls of Elune from deep water on pedestals.
   - WBF says four pearls. Another source says three pearls, on an altar, within one minute. The number is NOG ONZEKER.
   - Water breathing helps. Underdusk Frenzies guard the pearls (softer since 14 dec).
   - At 0% Kathris comes out. Tank her down to about 60%. Then she possesses Gharalis again, and he comes back with Unstable Possession.
   - The fight ends when Kathris is at about 40%. She stuns with Piercing Wail and flies off. She is the next boss.
   - Possible line (AFGELEID from WFB + WBF): "When Gharalis dies, Kathris comes out. Hit her: at 40% she flies off, and the fight is won."
   - Also from WFB: Vicious Bite (swap tanks), and Reeking/Foul Miasma, which you wash off in the blue water.
2. **Serrated Barb** (Stillwind) is now a Physical bleed that cannot be dispelled. See 10_T.
3. **Caster items** now give +98 instead of +94. Loot item levels went up (68/70/72 instead of 65; WFB, hotfix of 14 dec).
4. **Ancient of Decay** (MOB 13 dec): do not dispel Mycosis straight away; curing it leaves mushrooms. Spore-Scarred gives +20% Nature damage taken and stacks. See 5_T.
5. **Battalion:** Astraea's Prismatic Aegis is a shield you must break fast. See 6_T.
6. **Minderel:**
   - Druid of the Claw one-shots players. Huntresses: keep them apart.
   - Phase 2: Prismatic Affliction (curse + poison + disease). Moonfire on 7 players cannot be dispelled. Dodge Cyclone. Swap tanks on Faerie Fire.
   - Faerie Fire 1288561 has DispelType 0 in DB2, so it cannot be dispelled either.
   - GEMETEN: METH 15 dec, MOB 13 dec, DB2.
7. **Nythus bug** (MOB 13 dec, WFB 15 dec): the mana regen of Unstable Dream stops after the first one.
8. **Jereman no longer leaves** after a wing boss dies (15 dec fix, WFB/WBF).
9. **The quest "The Wild King Must Die"** first gave no reward (10 dec). Fixed since 15 dec (WBF 16 dec).

---

## Hotfixes 9-16 dec

Sources: the hotfix summaries in WFB 15 dec and WBF 16 dec. The 10 dec numbers for Ancient, Battalion and Minderel are also in EVF 15 dec. I did NOT check the official Blizzard hotfix page directly in this round.

### 10 dec
- All enemies deal 25% less melee damage.
- Bandalar, Ancient of Decay and Anara have 20% less health.
- Gloomlurker: the Horrors have 25% less health; Gruesome Wail is 10% weaker.
- Gharalis: Boiling Scream is 10/20% weaker.
- Wild King: Dreamfall is 10% weaker.
- Ancient: Mycosis is 20% weaker.
- Battalion: Chaotic Attack and Phasic Rend are 10% weaker.
- Ala'ro and Minderel have 10% less health; Moonfire is 10% weaker.
- The quest "The Wild King Must Die" gives no reward yet.

### 11 dec (Anara, round 2)
- Singularity, Starfall and Lunar Venting deal 35% less, and can now be resisted.
- Lunar Mark comes 7 s later, hits 5 targets, and is 4% weaker.
- Starfall comes 2 s later. Lunar Fire comes 2 s sooner.

### 14 dec
- Underdusk Frenzies hit softer. There are more guards at the Summit of Eternity flight path.
- Loot item levels are 68/70/72 instead of 65.
- New build 1.60.1.71427.
- AFGELEID: Serrated Barb went from Nature poison to Physical, not dispellable (comparison with the earlier B3 measurement).

### 15 dec (weekly reset)
- All non-boss enemies have 15% less health.
- Bandalar: Thorns Aura is another 15% weaker.
- Kathris: Fragmented Soul has 20% less health.
- Ancient: Mycosis deals 33% less.
- Gharalis: Boiling Scream deals 20% less.
- Anara: Lunar Mark hits 4 players instead of 5 and is 10% weaker; Lunar Bombardment is 15% weaker.
- Wild King: Dreamfall is 15% weaker; Wild Spirits have 25% less health.
- Jereman no longer leaves after a wing boss dies.
- The quest reward is fixed.

### Blue posts
- No separate blue post about Hyjal tactics was found. An empty search proves nothing.

### Impact on our text
- None of our lines has a number that a hotfix has changed. The exceptions are L_CASTER (+94 is now +98) and 10_T (the poison is now a bleed).
