# Ronde A — speelkaart 72 Fury Warrior (12.1.7)

Nagekeken op 14 dec 2026. Alleen gelezen, niets aan code of locales veranderd.
Kaart: `Locales/enUS.lua` regels 2046-2060 (PLAYCARD_72_*), `Modules/PlayCards.lua` regels 143-149.

## Uitslag

15 sleutels. **14 OK** (bij 3 daarvan een noot), **1 TWIJFEL**, **0 FOUT**.

quizAnswer `{ [1] = 1719, [3] = 23881, [4] = 5308, AOE = 190411 }` hoeft **niet** te veranderen.

### TWIJFEL — HERO1

Nu: "Slayer: {SPELL:227847} right after a {SPELL:184367}, during {SPELL:1719}. Press {SPELL:5308} every time it lights up."

Het probleem zit in "during {SPELL:1719}". Een beginner leest dat als "wacht met Bladestorm tot Recklessness".
- Method (10 dec 2026) zegt over Bladestorm: "Use on cooldown". GEMETEN.
- Icy Veins (30 nov 2026) zegt: "almost always be used either on cooldown, or timed with groups of adds". Ook staat er: "better to use early in Recklessness". GEMETEN.
- Wowhead (13 okt 2026) zegt: "It has a unique form of cooldown reduction, so it will not always align with other cooldowns". GEMETEN.
- Wie wacht op Recklessness, verliest dus soms een Bladestorm. AFGELEID.

Voorstel (Engels, zelfde stijl en lengte):

> "Slayer: {SPELL:227847} when ready, right after a {SPELL:184367}; early in {SPELL:1719} is best. Press {SPELL:5308} every time it lights up."

Alle id's in deze zin zijn gemeten (DB2 SpellName 12.1.7.71423). HERO1 heeft geen quizAnswer, dus daar verandert niets.

### Noten bij OK (geen verplichte wijziging)

- **AOE** en **WAOE**: dat Whirlwind je volgende slagen laat doorslaan, werkt alleen met het talent Improved Whirlwind (12950). GEMETEN in de tooltip. Icy Veins en Wowhead nemen dat talent in hun AoE-build. GEMETEN. De kaart klopt dus voor de aanbevolen build.
- **AOE**: "{SPELL:385059} on cooldown" staat bij Icy Veins en Wowhead (Slayer). GEMETEN. Method noemt Odyn's Fury in geen van beide lijsten. GEMETEN. Odyn's Fury is een talent, en Icy Veins heeft er een talent-schakelaar voor. GEMETEN. Of Mountain Thane-builds het nemen: NIET GEMETEN. Wie het wil afdekken: "{SPELL:385059} on cooldown, if you have it." (optioneel).
- **HERO2**: Icy Veins zegt dat Avatar nodig is voor Mountain Thane ("necessary for the proper function of Mountain Thane"). GEMETEN. HERO2 noemt Avatar niet. S1 zegt al "with {SPELL:107574} if you have it", dus het is geen fout. AFGELEID. Optioneel extra: "Mountain Thane: take {SPELL:107574}." (alleen als er ruimte is).

## Bronnen

| Bron | Datum op de bron | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Fury Warrior rotatie | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Prioriteit, Rampage-regel, Whirlwind als opvuller, AoE-volgorde, Thane- en Slayer-tips, keuze Avatar/Bladestorm |
| Icy Veins, Fury Warrior talents | "Last Updated: Nov 30, 2026" | Slayer beste voor single target, Thane voor multi-target; Improved Whirlwind in AoE |
| Method, Fury Warrior rotatie | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | Prioriteitslijsten Slayer en Thane; Bladestorm "Use on cooldown" |
| Method, Fury Warrior talents | "Patch 12.1.7, Last Updated: 10th Dec, 2026" | Avatar versterkt Thunder Clap en Thunder Blast |
| Wowhead, Fury Warrior rotatie (Archimtiros) | "Updated: 2026/10/13", Midnight Season 2 | Prioriteit per hero-talent, Reckless Abandon-vormen, Thunder Blast bij 2 stapels, Bladestorm loopt uit de pas |
| nether.wowhead.com tooltips | Geen datum op de tooltip; opgehaald 14 dec 2026 | Tooltipteksten van alle spells op de kaart |
| DB2-cache 12.1.7.71423 (`%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`) | Build 12.1.7.71423 | SpellName, TraitDefinition/TraitNode*, SpellActivationOverlay, SpellEffect, SpellAuraOptions, SpellMisc, SpellDuration |

## Spell-ids

Alle id's hieronder: naam GEMETEN in DB2 SpellName 12.1.7.71423.

| id | Naam | Op de kaart | Extra meting |
|---|---|---|---|
| 1719 | Recklessness | ja | Duur 12 s (SpellMisc DurationIndex 29 = 12000 ms). Tooltip: cooldown 1,5 min, Rage +50%, crit +20% |
| 107574 | Avatar | ja | Talent. Keuze-knoop 90415 (tree 850, Type 2) met Bladestorm 227847. Tooltip: 1,5 min, 20 s, Fury +20% schade |
| 184367 | Rampage | ja | Tooltip: 80 Rage, 4 slagen, "enrages you" |
| 184361 | Enrage | ja | Tooltip: schade +11%; Rampage altijd, Bloodthirst 30% kans |
| 184362 | Enrage (de buff zelf) | nee | Duur 4 s (DurationIndex 35 = 4000 ms) |
| 23881 | Bloodthirst | ja | Tooltip: cooldown 4,5 s, heelt 3%, geeft Rage, 30% kans op Enrage |
| 85288 | Raging Blow | ja | Tooltip: cooldown 8 s, 12 Rage |
| 396749 | Reckless Abandon | ja | Talent (TraitDefinition 121895 en 124039; node 90388, tree 850). Tooltip: Bloodthirst wordt Bloodbath, Raging Blow wordt Crushing Blow tijdens Recklessness |
| 5308 | Execute | ja | Tooltip: alleen onder 20% health, cooldown 6 s |
| 29725 | Sudden Death | ja | Talent. Tooltip: Execute bruikbaar op elk doel |
| 280776 | Sudden Death (proc) | nee | SpellActivationOverlay rij 3853: knop-gloed (mask_0 536870912), geen schermplaatje. Effect wijst naar 5308/280735. Max 2 stapels (CumulativeAura 2) |
| 190411 | Whirlwind | ja | Tooltip: 3 Rage |
| 12950 | Improved Whirlwind | nee | Talent (node 90427, tree 850). Tooltip: volgende 4 slagen raken tot 4 extra doelen voor 65% |
| 85739 | Whirlwind (buff) | nee | 4 ladingen (CumulativeAura 4) |
| 385059 | Odyn's Fury | ja | Talent. Tooltip: cooldown 45 s, alle vijanden binnen 12 yd, bleed, Enrage, 20 Rage |
| 227847 | Bladestorm | ja | Talent, keuze-knoop met Avatar. Tooltip: cooldown 1,5 min, Fury 4 s |
| 445606 | Imminent Demise | nee | Overlay rij 4712: gloed op de Bladestorm-knop. Max 3 stapels |
| 6343 | Thunder Clap | ja | Talent. Tooltip: 20 Rage, cooldown 6 s |
| 435222 | Thunder Blast | ja | Tooltip: cooldown 6 s |
| 435615 | Thunder Blast (buff) | nee | Overlay rij 4471: knop-gloed (mask_0 128), geen schermplaatje. Vervangt Thunder Clap door 435222. Max 2 stapels |

Dat knoop 90415 de Fury-knoop is (en niet die van Arms): AFGELEID uit Icy Veins ("Now on a choice node with Bladestorm") en de DB2. Een tweede knoop 110176 op dezelfde plek heeft alleen Avatar. Waarschijnlijk is dat een andere spec. AFGELEID.

## Per sleutel

**IDEA — OK.** "Build Rage fast, spend it on Rampage to become Enraged, and stay Enraged as long as you can."
- Rampage maakt je Enraged. GEMETEN (tooltip 184367 en 184361).
- "Blijf Enraged" is de kern bij alle drie gidsen. GEMETEN.

**S1 — OK.** "Recklessness when ready, with Avatar if you have it."
- Icy Veins: Recklessness en Avatar "on cooldown", "the same cooldown". GEMETEN.
- Wowhead: "may be macroed together". GEMETEN.
- "If you have it" klopt: Avatar staat op een keuze-knoop met Bladestorm. GEMETEN (DB2) en Icy Veins.
- quizAnswer [1] = 1719 klopt.

**S2 — OK.** "Rampage when you are not Enraged, or when your Rage is almost full."
- Icy Veins: "with more than 100 Rage or if Enrage is not active". Method: "if not Enraged or 100+ Rage". GEMETEN.
- "Almost full" als woord voor "meer dan 100": AFGELEID. Het maximum van de Rage-balk: NIET GEMETEN.
- Geen quizAnswer voor stap 2. Dan telt de laatste spell in S2, Rampage 184367. Dat klopt. AFGELEID uit de regel in de opdracht.

**S3 — OK.** "Bloodthirst and Raging Blow build Rage. With Reckless Abandon, Recklessness turns them into stronger versions."
- Beide geven Rage. GEMETEN (tooltips).
- Reckless Abandon is een talent en doet dit. GEMETEN (DB2 TraitDefinition, tooltip). Wowhead en Icy Veins zeggen hetzelfde. GEMETEN.
- quizAnswer [3] = 23881 klopt.

**S4 — OK.** "Execute when it lights up or the target is almost dead. Nothing else ready? Whirlwind."
- Execute gloeit door Sudden Death. GEMETEN (overlay rij 3853).
- Execute werkt onder 20%. GEMETEN (tooltip).
- Whirlwind als laatste opvuller: Icy Veins en Wowhead ("when nothing else is available"), Method Slayer-lijst laatste plek. GEMETEN.
- Bij Mountain Thane is Thunder Clap de opvuller. Dat staat al in HERO2. AFGELEID.
- quizAnswer [4] = 5308 klopt.

**AOE — OK, met noot.** "Whirlwind first, so your next hits also hit the enemies around you. Odyn's Fury on cooldown."
- Icy Veins multitarget: "1. Cast Whirlwind if Improved Whirlwind is not active 2. Cast Odyn's Fury". GEMETEN.
- Wowhead AoE: eerst "Whirlwind if the Whirlwind buff is not active". GEMETEN.
- Werkt alleen met Improved Whirlwind. Zie de noot in de Uitslag.
- quizAnswer AOE = 190411 klopt.

**MISTAKE — OK.** "Letting Enrage run out. Press Rampage before it ends, not only when your Rage is full."
- Icy Veins: Rampage als Enrage "about to expire". Wowhead: "Enrage about to expire". GEMETEN.

**HERO1 — TWIJFEL.** Zie de Uitslag.
- "Right after a Rampage": Icy Veins "preferably immediately after a fresh Rampage", Wowhead "Rampage immediately before Bladestorm". GEMETEN.
- "Execute every time it lights up": de gloed is GEMETEN. Sudden Death stapelt tot 2. GEMETEN (DB2). Icy Veins: niet direct nodig, maar ook niet onnodig wachten. GEMETEN. Voor een beginner is "elke keer" een veilige regel. AFGELEID.
- "During Recklessness" is de twijfel.

**HERO2 — OK, met noot.** "Mountain Thane: Thunder Clap instead of Whirlwind. Thunder Blast whenever it lights up; do not let 2 pile up."
- Icy Veins: "Mountain Thane effectively replaces Whirlwind with Thunder Clap". GEMETEN.
- Thunder Blast gloeit. GEMETEN (overlay rij 4471). Maximaal 2 stapels. GEMETEN (CumulativeAura 2).
- Method en Wowhead: Thunder Blast bij 2 stapels voorrang, "to prevent overcapping". GEMETEN.
- Avatar ontbreekt. Zie de noot.

**W1 — OK.**
- Recklessness: Rage +50%, crit +20%. GEMETEN (tooltip).
- Wowhead: "Rampage's cost is greatly reduced during Recklessness". GEMETEN. Dus "press Rampage far more often" klopt. De woorden "much faster" en "far more often" zijn niet als getal gemeten.
- Avatar: +20% schade, zelfde cooldown van 1,5 min. GEMETEN (tooltip).

**W2 — OK.**
- Rampage: 4 slagen, geeft Enrage. GEMETEN.
- Enrage: schade +11%, duurt 4 s. GEMETEN (tooltip en DB2 184362).
- "Opnieuw drukken houdt het vol": AFGELEID, past bij de gidsen.
- "Rage boven een volle balk gaat verloren": AFGELEID. NIET GEMETEN als regel in een bron van na 18 aug.

**W3 — OK.**
- Bloodthirst heelt 3% en geeft 30% kans op Enrage. GEMETEN.
- Raging Blow geeft Rage (12). GEMETEN.
- Reckless Abandon maakt er Bloodbath en Crushing Blow van, en die slaan harder. GEMETEN (tooltip, Icy Veins "more powerful").

**W4 — OK.**
- Execute alleen onder 20%. GEMETEN.
- Met Sudden Death (29725) werkt Execute op elk doel. GEMETEN (tooltip).
- Whirlwind als opvuller. GEMETEN (gidsen).

**WAOE — OK, met noot.**
- Improved Whirlwind: volgende 4 slagen, tot 4 extra doelen. GEMETEN. "Next few" en "several" kloppen.
- Odyn's Fury: raakt alle vijanden binnen 12 yd, bleed, Enrage. GEMETEN (tooltip).
- Talent-noot: zie AOE.

**TERMS — OK.**
- Enrage: schade +11%. GEMETEN.
- Rampage altijd, Odyn's Fury ook, Bloodthirst 30%. GEMETEN (tooltips; Icy Veins "both Odyn's Fury and Fresh Meat automatically trigger Enrage").
- "A few seconds": 4 s. GEMETEN.

### Niet gemeten

- Het maximum van de Rage-balk (en of een talent dat verhoogt).
- Of Mountain Thane-builds Odyn's Fury nemen.
- Dat knoop 90415 bij Fury hoort (AFGELEID, zie Spell-ids).
- De nether-tooltips hebben geen datum. Ze zijn op 14 dec 2026 live opgehaald.
- Niets in het spel zelf getest.
