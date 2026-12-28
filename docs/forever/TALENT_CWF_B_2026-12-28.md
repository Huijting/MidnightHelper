# Round B: eight talent orders from classicwowforever.com, tied to client data

Date: 2026-12-28. Client data: wago DB2, WoW Forever build **1.60.1.71619**.
Round B is independent: no round A result, no other `TALENT_*` file and no existing order in the addon was read.
Labels: **MEASURED** = seen in the named page or table. **INFERRED** = reasoned, not seen.

## 1. Result

| Order | Points | Levels | Points per tab | Failures |
|---|---|---|---|---|
| Paladin Holy | 51 | 10-60 | Holy 32, Protection 11, Retribution 8 | none |
| Hunter Marksmanship | 51 | 10-60 | Marksmanship 44, Beast Mastery 7 | none |
| Hunter Survival | 51 | 10-60 | Survival 36, Marksmanship 10, Beast Mastery 5 | none |
| Rogue Assassination | 51 | 10-60 | Assassination 31, Combat 19, Subtlety 1 | none |
| Priest Discipline | 51 | 10-60 | Discipline 38, Holy 13 | none |
| Warrior Protection | 51 | 10-60 | Protection 40, Arms 6, Fury 5 | none |
| Druid Restoration | 51 | 10-60 | Restoration 46, Balance 5 | none |
| Shaman Elemental | 51 | 10-60 | Elemental 32, Enhancement 10, Restoration 9 | none |

MEASURED: every one of the 8 x 51 points passes three checks in sequence: rank not above max, row gate, prerequisite arrows.
"No failures" means legal in the talent data. It does not mean tested in game (see section 7).

## 2. Source pages (MEASURED)

- URL pattern: `https://classicwowforever.com/class-guides/<class>/<spec>/`, read from the downloaded raw HTML.
- On all 8 pages: author **Garazon** ("By Garazon, Levels 1-60"), **updated 23 Dec 2026** (`dateModified` 2026-12-23,
  `datePublished` 2026-09-13), "Spell build 1.60.1.71619", licence CC BY 4.0.
- The page says about its own path: "The talent path is ours and hasn't been tested in game. Point order checked against
  the saved client tree and Blizzard's current changes."
- Three readings of the path per page: the visible steps, the embedded JSON, and the calculator build string (one letter per
  point). **All three agree on all 8 pages.** Every level 10-60 occurs exactly once.
- The talent tree printed on each page (own tab only) equals the data tab: same names, same max ranks, same rows, no node missing.

Build strings as on the page:

```
Paladin Holy          /b/10p.oaCNCRBVNBSIAAAAAFD~AAAAACCCDDGHHHHLKKFFNHJJOOPPPPQPRRRRRjjjjjlllTUUVVW
Hunter Marksmanship   /b/10h.oQAAAAAAYrtTBqZp~SSSSSUUUUUWWXXXZVVVVdVaaaaaeeefeecccbbTTTQQQAAAAACC
Hunter Survival       /b/10h.oAAAAAAAAoFAAAAAoCoLIpSRp~gggggjjkkkonnnmrqqqqvqttsswwwwxwuukkSSSSSVVVVVAAAAA
Rogue Assassination   /b/10r.CrDBUIpDLQYYQQIYAAAI~CCCCCFFFDDIIBBHKJJJJNMMMMMDPPPQRRRSSUUUWWWaaYYceeem
Priest Discipline     /b/10i.apNDLYBNZDoo~BBAAAFFFFEJJJKKNKIFDOPPPPPQQQHRHHCCCCCUUUUUWWWWWTTT
Warrior Protection    /b/10w.FBAAAAAAAoAAAAAAACorZQbIRdI~kkkkkjjmmmsssnnnutttxpyyyzzzzz0mmoooqqwwBBBBBSSSSSD
Druid Restoration     /b/10d.FAAAAAAAAAAAAAAAAAtrDprJYp~kkkkkmmmmmnnnrqutttsvqqqqwwwyyzyyysssslllllpppBBBBB
Shaman Elemental      /b/10s.tAbIDCLpFoAAAAAAAFZ~AAAAAEEEFFGFBBBJJJBBMNNNLOOOOOPLRRRRRjjjjjSSSSSkkkl
```

## 3. The orders

Form: `B|CLASS|spec|node|spell|Talent Name|rank reached|from level|till level`.
A talent that is split over two lines keeps counting: "rank reached" is the rank after that line.
All names, max ranks and ids: MEASURED. In every order each talent name occurs on exactly one node of the class tree.

### Paladin Holy (tree 1100)

```
B|PALADIN|holy|105335|20205|Spiritual Focus|5|10|14
B|PALADIN|holy|105333|20237|Healing Light|3|15|17
B|PALADIN|holy|110871|1310899|Reverence|2|18|19
B|PALADIN|holy|105325|20216|Divine Favor|1|20|20
B|PALADIN|holy|105329|20210|Illumination|4|21|24
B|PALADIN|holy|105330|1328548|Oath of Light|1|25|25
B|PALADIN|holy|110873|426065|Infusion of Light|2|26|27
B|PALADIN|holy|105327|429144|Purifying Power|2|28|29
B|PALADIN|holy|105323|1311606|Holy Shock|1|30|30
B|PALADIN|holy|105329|20210|Illumination|5|31|31
B|PALADIN|holy|105324|1310904|Divine Precision|2|32|33
B|PALADIN|holy|113631|1328550|Boundless Light|2|34|35
B|PALADIN|holy|105321|5923|Holy Power|4|36|39
B|PALADIN|holy|105320|1310911|Light's Vigil|1|40|40
B|PALADIN|holy|105321|5923|Holy Power|5|41|41
B|PALADIN|holy|105332|20257|Divine Intellect|5|42|46
B|PALADIN|holy|105706|20101|Benediction|5|47|51
B|PALADIN|holy|105703|20117|Conviction|3|52|54
B|PALADIN|holy|105638|20189|Precision|1|55|55
B|PALADIN|holy|105637|20174|Guardian's Favor|2|56|57
B|PALADIN|holy|105632|1224697|Sacred Duty|2|58|59
B|PALADIN|holy|105625|1311015|Templar's Bulwark|1|60|60
```

- Failures: none. Not taken to max: Precision 1 of 3.
- Points with no slack: 15 Healing Light (5 of 5), 20 Divine Favor (10 of 10), 25 Oath of Light (15 of 15), 30 Holy Shock (20 of 20),
  40 Light's Vigil (30 of 30), 52 Conviction (5 of 5), 55 Precision (5 of 5), 60 Templar's Bulwark (10 of 10).
- Arrows used, all satisfied: Illumination needs Reverence 2/2; Boundless Light needs Holy Shock (type 3); Light's Vigil needs Holy Shock.

### Hunter Marksmanship (tree 1091)

```
B|HUNTER|marksmanship|105011|19426|Lethal Attacks|5|10|14
B|HUNTER|marksmanship|105009|19416|Efficiency|5|15|19
B|HUNTER|marksmanship|105005|415405|Rapid Killing|2|20|21
B|HUNTER|marksmanship|105006|19454|Improved Arcane Shot|3|22|24
B|HUNTER|marksmanship|105004|1299346|Trueshot Aura|1|25|25
B|HUNTER|marksmanship|105008|1223984|Careful Aim|4|26|29
B|HUNTER|marksmanship|105000|19503|Scatter Shot|1|30|30
B|HUNTER|marksmanship|105008|1223984|Careful Aim|5|31|31
B|HUNTER|marksmanship|105002|19485|Mortal Shots|5|32|36
B|HUNTER|marksmanship|104998|19507|Ranged Weapon Specialization|3|37|39
B|HUNTER|marksmanship|104997|1310687|Sniper Shot|1|40|40
B|HUNTER|marksmanship|104998|19507|Ranged Weapon Specialization|5|41|42
B|HUNTER|marksmanship|105001|19461|Barrage|3|43|45
B|HUNTER|marksmanship|104999|1223987|Rapid Recuperation|2|46|47
B|HUNTER|marksmanship|110870|1310661|Improved Stings|3|48|50
B|HUNTER|marksmanship|105013|19498|Hawk Eye|3|51|53
B|HUNTER|marksmanship|104960|19552|Deadly Aspects|5|54|58
B|HUNTER|marksmanship|104975|1223755|Focused Fire|2|59|60
```

- Failures: none. Not taken to max: Improved Arcane Shot 3 of 5.
- Points with no slack: 15 Efficiency (5 of 5), 20 Rapid Killing (10 of 10), 25 Trueshot Aura (15 of 15), 30 Scatter Shot (20 of 20),
  40 Sniper Shot (30 of 30), 59 Focused Fire (5 of 5).
- Arrows used, all satisfied: Mortal Shots needs Careful Aim 5/5; Sniper Shot needs Trueshot Aura; Rapid Recuperation needs Rapid Killing 2/2.

### Hunter Survival (tree 1091)

```
B|HUNTER|survival|104996|24293|Improved Tracking|5|10|14
B|HUNTER|survival|104993|19159|Savage Strikes|2|15|16
B|HUNTER|survival|104992|19255|Survivalist|3|17|19
B|HUNTER|survival|104986|19263|Deterrence|1|20|20
B|HUNTER|survival|104987|19290|Surefooted|3|21|23
B|HUNTER|survival|104991|19239|Clever Traps|1|24|24
B|HUNTER|survival|104989|19306|Counterattack|1|25|25
B|HUNTER|survival|110861|1310627|Predator's Edge|4|26|29
B|HUNTER|survival|104981|1317257|Strider Kick|1|30|30
B|HUNTER|survival|110861|1310627|Predator's Edge|5|31|31
B|HUNTER|survival|104985|1310532|Expose Prey|2|32|33
B|HUNTER|survival|104983|440529|Resourcefulness|2|34|35
B|HUNTER|survival|110859|19168|Lightning Reflexes|4|36|39
B|HUNTER|survival|104984|1310533|Lacerating Strikes|1|40|40
B|HUNTER|survival|110859|19168|Lightning Reflexes|5|41|41
B|HUNTER|survival|110860|1310496|Survivalist's Discipline|2|42|43
B|HUNTER|survival|104992|19255|Survivalist|5|44|45
B|HUNTER|survival|105011|19426|Lethal Attacks|5|46|50
B|HUNTER|survival|105008|1223984|Careful Aim|5|51|55
B|HUNTER|survival|104960|19552|Deadly Aspects|5|56|60
```

- Failures: none. Not taken to max: Clever Traps 1 of 2.
- Points with no slack: 15 Savage Strikes (5 of 5), 20 Deterrence (10 of 10), 25 Counterattack (15 of 15), 30 Strider Kick (20 of 20),
  40 Lacerating Strikes (30 of 30), 51 Careful Aim (5 of 5).
- Arrows used, all satisfied: Counterattack needs Deterrence; Lacerating Strikes needs Expose Prey 2/2.

### Rogue Assassination (tree 1111)

```
B|ROGUE|assassination|105722|14138|Malice|5|10|14
B|ROGUE|assassination|105739|14165|Improved Slice and Dice|3|15|17
B|ROGUE|assassination|105721|14156|Ruthlessness|2|18|19
B|ROGUE|assassination|105716|14128|Lethality|2|20|21
B|ROGUE|assassination|105723|14144|Remorseless Attacks|2|22|23
B|ROGUE|assassination|105718|1329256|Blood Splatter|1|24|24
B|ROGUE|assassination|105715|14177|Cold Blood|1|25|25
B|ROGUE|assassination|105714|16513|Vile Poisons|4|26|29
B|ROGUE|assassination|105712|1329328|Venom|1|30|30
B|ROGUE|assassination|113633|14179|Relentless Strikes|5|31|35
B|ROGUE|assassination|105721|14156|Ruthlessness|3|36|36
B|ROGUE|assassination|105710|14186|Seal Fate|3|37|39
B|ROGUE|assassination|105709|399956|Mutilate|1|40|40
B|ROGUE|assassination|105708|14162|Coup de Grace|3|41|43
B|ROGUE|assassination|105741|13732|Efficient Strikes|2|44|45
B|ROGUE|assassination|105719|1224716|Puncturing Wounds|3|46|48
B|ROGUE|assassination|105737|13705|Precision|3|49|51
B|ROGUE|assassination|105759|1329265|Composure|2|52|53
B|ROGUE|assassination|105736|13742|Endurance|2|54|55
B|ROGUE|assassination|108100|1310711|Flawless Execution|1|56|56
B|ROGUE|assassination|105730|18427|Aggression|3|57|59
B|ROGUE|assassination|105760|14057|Opportunity|1|60|60
```

- Failures: none. Not taken to max: Vile Poisons 4 of 5, Opportunity 1 of 5.
- Points with no slack: 15 Improved Slice and Dice (5 of 5), 20 Lethality (10 of 10), 25 Cold Blood (15 of 15), 30 Venom (20 of 20),
  40 Mutilate (30 of 30), 46 Puncturing Wounds (5 of 5), 56 Flawless Execution (15 of 15).
- Arrows used, all satisfied: Lethality needs Malice 5/5; Mutilate needs Venom.

### Priest Discipline (tree 1114)

```
B|PRIEST|discipline|105850|14524|Wand Specialization|2|10|11
B|PRIEST|discipline|110853|1309969|Power in Light|3|12|14
B|PRIEST|discipline|105837|18551|Mental Strength|4|15|18
B|PRIEST|discipline|110852|1309957|Holy Precision|1|19|19
B|PRIEST|discipline|105846|14748|Improved Power Word: Shield|3|20|22
B|PRIEST|discipline|105843|14521|Meditation|2|23|24
B|PRIEST|discipline|105839|402000|Soul Warding|1|25|25
B|PRIEST|discipline|105843|14521|Meditation|3|26|26
B|PRIEST|discipline|105844|14751|Inner Focus|1|27|27
B|PRIEST|discipline|105837|18551|Mental Strength|5|28|28
B|PRIEST|discipline|105848|14523|Silent Resolve|1|29|29
B|PRIEST|discipline|105834|402174|Penance|1|30|30
B|PRIEST|discipline|105835|425280|Renewed Hope|5|31|35
B|PRIEST|discipline|105840|431622|Divine Aegis|3|36|38
B|PRIEST|discipline|105842|14520|Mental Agility|1|39|39
B|PRIEST|discipline|105836|10060|Power Infusion|1|40|40
B|PRIEST|discipline|105842|14520|Mental Agility|3|41|42
B|PRIEST|discipline|105849|1225132|Twin Disciplines|5|43|47
B|PRIEST|discipline|110855|14889|Holy Specialization|5|48|52
B|PRIEST|discipline|105863|18530|Divine Fury|5|53|57
B|PRIEST|discipline|105866|14908|Improved Renew|3|58|60
```

- Failures: none. Not taken to max: Power in Light 3 of 5, Holy Precision 1 of 3, Silent Resolve 1 of 3.
- Points with no slack: 15 Mental Strength (5 of 5), 20 Improved Power Word: Shield (10 of 10), 25 Soul Warding (15 of 15),
  30 Penance (20 of 20), 40 Power Infusion (30 of 30), 53 Divine Fury (5 of 5).
- Arrows used, all satisfied: Soul Warding needs Improved Power Word: Shield 3/3; Renewed Hope needs Soul Warding; Power Infusion needs Penance.

### Warrior Protection (tree 1117)

```
B|WARRIOR|protection|105976|12298|Shield Specialization|5|10|14
B|WARRIOR|protection|105974|12301|Improved Bloodrage|2|15|16
B|WARRIOR|protection|105975|12297|Anticipation|3|17|19
B|WARRIOR|protection|110856|12792|Defiance|3|20|22
B|WARRIOR|protection|105969|12797|Improved Revenge|3|23|25
B|WARRIOR|protection|105966|1310317|Vanguard|1|26|26
B|WARRIOR|protection|105968|12308|Improved Sunder Armor|3|27|29
B|WARRIOR|protection|105965|12809|Concussion Blow|1|30|30
B|WARRIOR|protection|105970|12975|Last Stand|1|31|31
B|WARRIOR|protection|105961|29787|Focused Rage|3|32|34
B|WARRIOR|protection|105962|16538|Bastion|5|35|39
B|WARRIOR|protection|105959|23922|Shield Slam|1|40|40
B|WARRIOR|protection|105975|12297|Anticipation|5|41|42
B|WARRIOR|protection|105972|12287|Improved Thunder Clap|3|43|45
B|WARRIOR|protection|105971|1310316|Master of Defense|2|46|47
B|WARRIOR|protection|105964|12312|Improved Shield Wall|2|48|49
B|WARRIOR|protection|105957|16462|Deflection|5|50|54
B|WARRIOR|protection|105939|12320|Cruelty|5|55|59
B|WARRIOR|protection|105955|12285|Improved Charge|1|60|60
```

- Failures: none. Not taken to max: Improved Charge 1 of 2.
- Points with no slack: 20 Defiance (10 of 10), 30 Concussion Blow (20 of 20), 35 Bastion (25 of 25),
  40 Shield Slam (30 of 30), 60 Improved Charge (5 of 5).
- Arrows used, all satisfied: Shield Slam needs Concussion Blow; Master of Defense needs Shield Specialization 5/5.

### Druid Restoration (tree 1089)

```
B|DRUID|restoration|104957|17063|Nature's Focus|5|10|14
B|DRUID|restoration|104922|17069|Naturalist|5|15|19
B|DRUID|restoration|104920|17106|Reflection|3|20|22
B|DRUID|restoration|104918|1328621|Bloom|1|23|23
B|DRUID|restoration|104916|17104|Gift of Nature|1|24|24
B|DRUID|restoration|104912|18562|Swiftmend|1|25|25
B|DRUID|restoration|104914|17111|Improved Rejuvenation|3|26|28
B|DRUID|restoration|104915|24968|Tranquil Spirit|1|29|29
B|DRUID|restoration|104921|17116|Nature's Swiftness|1|30|30
B|DRUID|restoration|104916|17104|Gift of Nature|5|31|34
B|DRUID|restoration|104911|1309631|Living Spirit|3|35|37
B|DRUID|restoration|104913|17074|Improved Regrowth|2|38|39
B|DRUID|restoration|104910|408120|Wild Growth|1|40|40
B|DRUID|restoration|104913|17074|Improved Regrowth|5|41|43
B|DRUID|restoration|104915|24968|Tranquil Spirit|5|44|47
B|DRUID|restoration|104958|17003|Heart of the Wild|5|48|52
B|DRUID|restoration|104917|17118|Subtlety|3|53|55
B|DRUID|restoration|104924|1223081|Genesis|5|56|60
```

- Failures: none. Every talent taken ends at its max rank.
- Points with no slack: 15 Naturalist (5 of 5), 25 Swiftmend (15 of 15), 30 Nature's Swiftness (20 of 20),
  40 Wild Growth (30 of 30).
- Arrows used, all satisfied: Nature's Swiftness needs Naturalist 5/5; Improved Regrowth needs Improved Rejuvenation 3/3; Wild Growth needs Living Spirit 3/3.

### Shaman Elemental (tree 1082)

```
B|SHAMAN|elemental|104773|16039|Convection|5|10|14
B|SHAMAN|elemental|104771|16578|Elemental Alacrity|3|15|17
B|SHAMAN|elemental|104770|16038|Call of Flame|2|18|19
B|SHAMAN|elemental|104768|16164|Elemental Focus|1|20|20
B|SHAMAN|elemental|104770|16038|Call of Flame|3|21|21
B|SHAMAN|elemental|104772|16035|Concussion|3|22|24
B|SHAMAN|elemental|104763|29062|Eye of the Storm|3|25|27
B|SHAMAN|elemental|104772|16035|Concussion|5|28|29
B|SHAMAN|elemental|104760|16120|Call of Thunder|1|30|30
B|SHAMAN|elemental|104759|408438|Lightning Overload|3|31|33
B|SHAMAN|elemental|104761|28999|Elemental Reach|1|34|34
B|SHAMAN|elemental|104766|16089|Elemental Fury|5|35|39
B|SHAMAN|elemental|104758|16166|Lightning Mastery|1|40|40
B|SHAMAN|elemental|104761|28999|Elemental Reach|2|41|41
B|SHAMAN|elemental|104753|16255|Thundering Strikes|5|42|46
B|SHAMAN|elemental|104729|16179|Tidal Focus|5|47|51
B|SHAMAN|elemental|104756|17485|Ancestral Knowledge|5|52|56
B|SHAMAN|elemental|104734|1223033|Mindfulness|3|57|59
B|SHAMAN|elemental|104736|29187|Natural Grace|1|60|60
```

- Failures: none. Not taken to max: Natural Grace 1 of 3.
- Points with no slack: 15 Elemental Alacrity (5 of 5), 20 Elemental Focus (10 of 10), 25 Eye of the Storm (15 of 15),
  30 Call of Thunder (20 of 20), 35 Elemental Fury (25 of 25), 40 Lightning Mastery (30 of 30), 57 Mindfulness (5 of 5).
- Arrows used, all satisfied: Lightning Overload needs Elemental Alacrity 3/3; Elemental Fury needs Lightning Overload 3/3;
  Lightning Mastery needs Call of Thunder.

## 4. How the check works

- MEASURED: row gates come from `TraitCond.SpentAmountRequired`: 5, 10, 15, 20, 25, 30 points for rows 2 to 7. The points are counted
  in a group that holds all higher rows of the **same tab**; points in another tab do not count.
- MEASURED: arrows come from `TraitEdge`. The build has 99 edges: 84 type 2, 13 type 0, 2 type 3. Names of the types (from
  `Details/luaserver.lua`): 0 VisualOnly, 2 SufficientForAvailability, 3 RequiredForAvailability. No talent in these orders has an
  incoming edge of another type than 2 or 3.
- MEASURED: points. `TraitCurrencySource` gives 1 point at every level 10 to 60, `SourcedMax` is 51.
- Rule used for arrows: the talent the arrow starts from must be at max rank. That is INFERRED (usual behaviour, not a field in the
  tables); in all eight orders it is met, so a softer rule would also pass.

Controls (MEASURED, all behaved as they should):

| Control | Expected | Result |
|---|---|---|
| 6th rank of Improved Tracking | fail | failed, above max 5 |
| Savage Strikes (row 2) after 4 points | fail | failed, cond 42838, 4 of 5 |
| Savage Strikes after 5 points | pass | passed |
| Counterattack with 15 points, without Deterrence | fail | failed on the arrow |
| Focused Fire with 5 points only in another tab | fail | failed, cond 42818, 0 of 5 |

## 5. Hunter Counterattack: 25 or 30?

**In the talent data the gate is 15 Survival points plus Deterrence. That makes level 25 the earliest. No level 30 gate exists there.**

- MEASURED: node 104989, spell 19306, max rank 1. Its row group has TraitCond 42836: `SpentAmountRequired` 15, `RequiredLevel` 0.
  TraitEdge 132569 (type 2) comes from Deterrence, node 104986.
- MEASURED: `RequiredLevel` is 0 on all 171 TraitConds of the build. So no talent has a level condition.
- MEASURED: `SpellLevels` for 19306 says BaseLevel 30 and SpellLevel 30.
- MEASURED: the order has exactly 15 Survival points before level 25, with Deterrence at 20. It just fits, with no slack.
- MEASURED: of 135 talent spells with a `SpellLevels` row in the seven trees, only three have a spell level above the earliest level of
  their row: Counterattack (row 25, spell 30), Priest Vampiric Embrace 15286 (25, 30), Shaman Stormstrike 17364 (25, 40).
- INFERRED: those three look like leftovers from the old Classic row positions.
- INFERRED, **not proven**: that the talent can be bought and the strike used at level 25 to 29. The tables do not show what the server does
  with SpellLevel 30. One look in game with a level 25-29 hunter settles it.
- In the eight orders no other talent has a spell level above the level at which it is taken (MEASURED).

## 6. Same name, other node or definition (MEASURED)

The lines in section 3 use the right one. The others must not be used:

- **Priest Holy Specialization**: definition 135395 has no node; 142601 is on node 110855 (used). Same spell 14889.
- **Priest Wand Specialization**: definition 135377 has no node; 135380 is on node 105850 (used). Spell 6057 (nodes 103892 and 105815) is another talent.
- **Druid copies in tree 1083**, same spell ids: Nature's Focus 104776, Heart of the Wild 104794, Genesis 104809. Used: 104957, 104958, 104924.
- **Druid Nature's Swiftness** 17116 / 104921 is not the Shaman one, 16188 / 104726.
- **Rogue Vile Poisons and Improved Poisons are two talents**: Vile Poisons = node 105714, spell 16513, max 5. Improved Poisons = node 105713,
  spell 14113, max 5. Both are in the same row. The page takes Vile Poisons and not Improved Poisons.
- **Rogue Flawless Execution**: definition 142617 has no node; 138268 is on node 108100 (used).
- **Shaman copies in tree 1081**, same spell ids: Convection 104723, Elemental Alacrity 104715, Call of Flame 104720, Elemental Focus 104718,
  Concussion 104722, Eye of the Storm 104713, Call of Thunder 104712, Lightning Overload 104709, Elemental Reach 104711, Elemental Fury 104716.
- **Hunter Improved Stings**: definition 142613 has no node; 142622 is on node 110870 (used).
- **Hunter Lightning Reflexes**: definition 134447 has no node; 142605 is on node 110859 (used). Rogue has its own: 13712 / 113398.
- **Precision**: Paladin 20189 / 105638, Rogue 13705 / 105737, Mage 29438 / 105778, stray 103891 in tree 1058.
- **Warrior**: Shield Specialization 12298 / 105976 (Paladin 20150 / 110874); Anticipation 12297 / 105975 (Shaman 16254 / 104748, Paladin 20096 / 105636);
  Deflection 16462 / 105957 (Hunter 104995, Paladin 105707, Rogue 105738); Bastion definition 135491 has no node, 135493 is on 105962 (used).

## 7. Not measured, and open doubts

1. **Not tested in game.** The page says so itself, and this check only covers the data. It says nothing about how good an order is.
2. **Counterattack at 25-29**: see section 5.
3. **Levels shift with the account perk "Talented".** MEASURED: spell 1225474, node 110298 in tree 1188, text: "You gain talent points every
   level starting at level $s1 instead of starting at level 10, but you still may not have more than 51 total talent points."
   `TraitCurrencySource` has five extra rows for it, levels 9, 8, 7, 6 and 5. INFERRED: with this perk the order stays legal, but each point comes up
   to 5 levels earlier than the levels in section 3, and the 51 points are complete before level 60. A text that names levels should count points,
   or say that it assumes no perk.
4. **Cost per rank.** The tables `TraitNodeXTraitCost`, `TraitNodeGroupXTraitCost` and `TraitNodeEntryXTraitCost` could not be fetched (HTTP 400: empty or not in
   the build, that cannot be told apart). "One point per rank" is INFERRED from 51 sourced points and 51 page steps.
5. **Conditions bound straight to a node or entry.** `TraitNodeXTraitCond` and `TraitNodeEntryXTraitCond` gave the same HTTP 400. MEASURED: no TraitCond row
   names a node or entry itself. A hidden link through those two tables cannot be fully ruled out.
6. **Harmless extras.** Priest condition 43478 and Druid condition 50974 ask for 0 points, so they block nothing.
