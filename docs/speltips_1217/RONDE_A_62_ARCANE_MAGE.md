# Ronde A — speelkaart 62 Arcane Mage (12.1.7)

Gemaakt: 14 dec 2026 door een helper in ronde A, met alleen lezen. Er is geen code en geen locale veranderd.
Gelezen: `Locales/enUS.lua` regels 1940-1957 (alle PLAYCARD_62_*) en `Modules/PlayCards.lua` regels 85-93.
Er bestaat geen key `PLAYCARD_62_EASY`. Wowhead heeft wel een "Easy Mode"-lijst (zie bron D).

## Uitslag

**16 OK, 0 FOUT, 1 TWIJFEL (S2).**

- S2 — TWIJFEL. S2 zegt: Clearcasting = altijd Missiles. Alle drie de gidsen zeggen nu: Missiles alleen onder 12 Arcane Salvo.
  S4 zegt hetzelfde pas twee stappen later. Wie de kaart van boven naar beneden volgt, drukt bij Sunfury dus soms
  eerst Missiles in plaats van Barrage.
  Voorstel: `"Clearcasting lit up and fewer than 12 Arcane Salvo stacks? {SPELL:5143}: it is free."`
  quizAnswer hoeft niet te veranderen. Stap 2 heeft geen override, en de laatste {SPELL} blijft 5143.

## Bronnen (allemaal GEMETEN: opgehaald op 14 dec 2026)

| | Bron | URL | Datum op de pagina |
|---|---|---|---|
| A | Icy Veins, rotatie | https://www.icy-veins.com/wow/arcane-mage-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7." |
| B | Icy Veins, talents/hero | https://www.icy-veins.com/wow/arcane-mage-pve-dps-spec-builds-talents | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Added the new Omnium Folio runes coming with Patch 12.1.7." |
| C | Method (Khaelt) | https://www.method.gg/guides/arcane-mage/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 5th Dec, 2026" |
| D | Wowhead (Porom) | https://www.wowhead.com/guide/classes/mage/arcane/rotation-cooldowns-pve-dps | "Updated: 2026/12/06", Midnight Season 2 |
| E | Wowhead-tooltips | https://nether.wowhead.com/tooltip/spell/&lt;id&gt; | live retail-tooltip; er staat geen build-nummer bij |
| F | wago.tools DB2 | https://wago.tools/db2/&lt;tabel&gt;/csv | standaard-build van wago (retail). De CSV-kop noemt een 12.0-veld. Het precieze build-nummer heb ik niet apart gemeten. |

Alle bronnen zijn van na 18 aug 2026 (Season 2).

## Spell-ids (GEMETEN via bron E, 14 dec 2026)

Alle ids bestaan nog en hebben de naam die de kaart bedoelt.

| id | naam | wat de tooltip zegt (kort) |
|---|---|---|
| 44425 | Arcane Barrage | "For each Arcane Charge, deals 90% additional damage ... Consumes all Arcane Charges." |
| 365350 | Arcane Surge | 1.5 min cooldown; "For the next 15 sec ... spell damage is increased by 35%" |
| 321507 | Touch of the Magi | 45 sec cooldown; "accumulating 20% of the damage you deal to the target for 12 sec, and then exploding"; "Generates 4 Arcane Charges." |
| 5143 | Arcane Missiles | "15% of base mana"; "Requires Clearcasting"; 5 waves |
| 1295924 | Prismatic Bolt | 3200% SP op het doelwit, 2500% SP op vijanden ernaast; "Generates 4 Arcane Charges." |
| 30451 | Arcane Blast | "Each Arcane Charge increases damage by 60% and mana cost by 100%"; "Generates 1 Arcane Charge." |
| 153626 | Arcane Orb | 20 sec cd; "Grants 1 Arcane Charge when cast and every time it deals damage." |
| 1241462 | Arcane Pulse | 15 sec cd; "erupts from underneath your target ... all enemies within 8 yds"; "Generates 1 Arcane Charge for each enemy struck." |
| 79684 | Clearcasting (talent) | "12% chance to grant access to Arcane Missiles or make your next Arcane Explosion free." |
| 384452 | Arcane Salvo | "Each wave of Arcane Missiles increases the damage of Arcane Barrage by 3%, up to 60%." |

Extra metingen voor "lights up" en "free" (bron E + F, 14 dec 2026):
- Buff 263725 "Clearcasting": "You can now cast Arcane Missiles." (GEMETEN)
- `SpellEffect` rij 706664 (SpellID 263725): EffectAura 108, EffectBasePointsF -100, EffectMiscValue_0 14, EffectSpellClassMask_0 2048. (GEMETEN)
  `SpellClassOptions` rij 257: Arcane Missiles 5143 heeft SpellClassMask_0 2048. (GEMETEN)
  Betekenis: Clearcasting maakt de kosten van Arcane Missiles 100% lager, dus gratis. (AFGELEID: aura 108 = procent-modifier, misc 14 = kosten.)
- `SpellActivationOverlay` rij 3685: SpellID 263725, IconHighlightSpellClassMask_0 2048 = de knop van Arcane Missiles. (GEMETEN)
  Betekenis: met Clearcasting gaat de Missiles-knop oplichten. (AFGELEID)
- Buff 1295942 "Prismatic Bolt!": "Your Arcane Blast is upgraded to Prismatic Bolt!", "1 minute remaining". (GEMETEN)
  `SpellActivationOverlay` rij 5054: SpellID 1295942, IconHighlightSpellClassMask_3 -2147483648.
  `SpellClassOptions` rij 83591: Prismatic Bolt 1295924 heeft SpellClassMask_3 -2147483648. (GEMETEN)
  Betekenis: de Prismatic Bolt-knop licht op. (AFGELEID)

## Per key

### IDEA — OK
Kaart: "You build 4 Arcane Charges and Arcane Salvo stacks, then unload them in one big {SPELL:44425}."
- A (30 nov): "This creates the core rotation of building up to 4 Arcane Charges -> getting max Arcane Salvo stacks -> casting a hard-hitting, stack resetting Arcane Barrage." — GEMETEN.
- Gat (geen fout): C (5 dec) zegt "Arcane Mage is all about building a massive Arcane Barrage, casting as many Prismatic Bolts as possible". Prismatic Bolt staat nu centraal. Dat staat in S3, maar niet in IDEA.

### S1 — OK
Kaart: "Your big moment: {SPELL:365350} and {SPELL:321507} together. In between, one more {SPELL:321507} every 45 seconds; never late."
- A (30 nov), opener: "Cast Touch of the Magi before Arcane Barrage lands"; "45 seconds later, cast Touch of the Magi when it is ready. You can do this once in-between Arcane Surge uses ... try not to delay it much". GEMETEN.
- C (5 dec): "use Arcane Surge and Touch Of The Magi on cooldown and always together ... never delay the Miniburn Touch of the Magi". GEMETEN.
- 45 sec: tooltip 321507. GEMETEN.
- quizAnswer [1] = 365350 blijft goed.

### S2 — TWIJFEL
Kaart: "Clearcasting lit up? {SPELL:5143}: it is free."
- "lit up": DB2-glow voor de Missiles-knop (zie boven). GEMETEN data, AFGELEID betekenis.
- "it is free": SpellEffect -100% kosten voor Missiles. GEMETEN data, AFGELEID betekenis. Let op: de Missiles-tooltip toont zelf wel "15% of base mana".
- Waarom TWIJFEL: er staat geen Salvo-grens in. In 12.1.7 zeggen alle bronnen dat Missiles met Clearcasting alleen onder een Salvo-grens komt:
  - D (6 dec), Easy Mode stap 1: "Arcane Missiles if you have Clearcasting and less than 12 Arcane Salvo". GEMETEN.
  - C (5 dec), Sunfury stap 1: "Arcane Missiles if you have less than 12 Arcane Salvo". GEMETEN.
  - A (30 nov): "Cast Arcane Missiles when you have Clearcasting and fewer than 15 Arcane Salvo stacks." en "... fewer than 12 Arcane Salvo stacks." De hero-labels per regel zag ik niet in de tekst. Dat 15 voor Spellslinger is en 12 voor Sunfury is AFGELEID.
- S4 noemt de uitzondering wel ("Sunfury with Clearcasting lit up? Then 12 stacks are enough: press it first"). Maar S4 komt na S2. Wie van boven naar beneden leest, kan bij 12 of meer stacks eerst Missiles drukken. Dat is geen grote fout, wel verwarrend. Daarom TWIJFEL en geen FOUT.
- Voorstel: `"Clearcasting lit up and fewer than 12 Arcane Salvo stacks? {SPELL:5143}: it is free."`
  - Dat is letterlijk D Easy Mode en C Sunfury. Sunfury is in alle drie de gidsen de beste keus.
  - Voor Spellslinger noemt A 15. Bij 12-14 stacks drukt een Spellslinger dan iets te vroeg Barrage. Dat is klein, en Spellslinger is niet de aanbevolen boom.
- quizAnswer: stap 2 heeft geen override. De laatste {SPELL} blijft 5143, dus geen wijziging.

### S3 — OK
Kaart: "{SPELL:1295924} lit up in place of {SPELL:30451}? Cast it soon: it hits very hard."
- B (30 nov): "replace your next Arcane Blast with a Prismatic Bolt". GEMETEN. Buff 1295942: "Your Arcane Blast is upgraded to Prismatic Bolt!" GEMETEN.
- "lit up": DB2-glow (zie boven). AFGELEID.
- "Cast it soon": D (6 dec) "it does not stack so you really want to spend it quickly". GEMETEN. A/B: "You can hold the proc for up to a minute" (geen tegenspraak).
- "hits very hard": A (30 nov) "Prismatic Bolt itself hits incredibly hard". GEMETEN.
- Gat: met de 4-set telt nu Cumulative Power mee. A: Spellslinger eerst bij 6+ stacks. C: Sunfury "Prismatic Bolt! if you have 8 stacks of Cumulative Power and Arcane Soul is not up". Tijdens Arcane Soul gaat Barrage voor (C, D). Voor een beginner is "soon" goed genoeg.
- quizAnswer [3] = 1295924 blijft goed.

### S4 — OK
Kaart: "4 Arcane Charges and a full Arcane Salvo (20 stacks, 25 with Sunfury): {SPELL:44425}. Sunfury with Clearcasting lit up? Then 12 stacks are enough: press it first and spend Clearcasting after."
- A (30 nov): "Cast Arcane Barrage when you have 4 Arcane Charges and 20 Arcane Salvo." / "... 4 Arcane Charges and 25 Arcane Salvo." / "Cast Arcane Barrage if you have 4 Arcane Charges and 12 or more Arcane Salvo, and a Clearcasting proc". En: "(20 as Spellslinger, 25 as Sunfury)". GEMETEN.
- C (5 dec), Sunfury: "Arcane Barrage at 25 stacks of Arcane Salvo or if you have Clearcasting and 12 or more stacks of Arcane Salvo". GEMETEN.
- "press it first and spend Clearcasting after": D (6 dec) "you'll typically Barrage, then Missiles". GEMETEN.
- quizAnswer: geen override. De laatste {SPELL} is 44425; dat klopt.

### S5 — OK
Kaart: "At 0 Arcane Charges: {SPELL:153626}. Otherwise fill with {SPELL:30451}."
- A (30 nov): "Cast Arcane Orb when you have no Arcane Charges" en "Cast Arcane Blast as your filler". GEMETEN.
- D (6 dec), Easy Mode: "Arcane Orb if you have no Arcane Charges." en "Arcane Blast." GEMETEN.
- Kleine nuance: de Sunfury-lijst van D zegt "Cast Arcane Orb if you have less than 3 Arcane Charges." Dat is geen fout voor een beginner.

### AOE — OK
Kaart: "{SPELL:153626} whenever it is ready. Below 4 Arcane Charges: {SPELL:1241462} (if you took it) when it is ready; otherwise {SPELL:30451}."
- A (30 nov), AoE: "Cast Arcane Orb whenever it is available." en "Cast Arcane Pulse over Arcane Blast when it is ready and you have no 4 Arcane Charges." GEMETEN.
- D (6 dec): "Arcane Pulse is only mentioned for info, it is not part of any default talent builds this season". Daarom is "(if you took it)" juist goed. GEMETEN.
- Gat: in AoE mag Barrage al bij 12+ Salvo als Orb klaar is. A: "Cast Arcane Barrage if you have 12 or more Arcane Salvo, and either Arcane Orb ready or Clearcasting". D: "... Arcane Pulse or Arcane Orb is ready, 12 or more Arcane Salvo, and 5 or more targets". GEMETEN. Dit is weglaten, geen fout.
- quizAnswer AOE = 153626 blijft goed.

### MISTAKE — OK
Kaart: "Pressing {SPELL:365350} and {SPELL:321507} apart. Together they hit much harder."
- C (5 dec): "always together". GEMETEN. A (30 nov): de opener zet ze samen. GEMETEN.
- "much harder": AFGELEID uit de tooltips. Surge geeft +35% spell damage. ToM verzamelt 20% van je schade.

### HERO1 — OK
Kaart: "Sunfury (best this season): when {SPELL:365350} ends, you get Arcane Soul. Press {SPELL:44425} again and again while it lasts."
- B (30 nov): "For Season 2, Sunfury is looking to be the strongest Hero Talent tree, in both AoE and single-target." en "after Arcane Surge ends, you get the very powerful Arcane Soul buff ... during Arcane Soul, you can simply spam very hard hitting Arcane Barrages." GEMETEN.
- D (6 dec): "currently, Sunfury is the recommended hero talent tree for everything!" GEMETEN.
- C (5 dec): "Arcane Barrage if Arcane Soul is up". GEMETEN.

### HERO2 — OK
Kaart: "Spellslinger: Arcane Salvo is full at 20, so press {SPELL:44425} at 20."
- C (5 dec): "Polished Focus makes Arcane Barrage worth using only at 20 Arcane Salvo stacks ... use Arcane Barrage as soon as you reach 20 stacks." GEMETEN.
- D (6 dec): "Cast Arcane Barrage if you have 20 stacks of Arcane Salvo." GEMETEN.
- A (30 nov): "20 as Spellslinger". GEMETEN.

### W1 — OK
- Tooltips 321507 en 365350: 20% van de schade, 12 sec, dan ontploffen; +35% spell damage gedurende 15 sec; cooldowns 45 sec en 90 sec. GEMETEN.
- "ready exactly twice per Surge": A (30 nov) "exactly half the cooldown of Arcane Surge". GEMETEN.
- "a late one makes your next big moment late too": A (30 nov) "as it will force you to delay your next Arcane Surge as well". GEMETEN.

### W2 — OK
Kaart: "{SPELL:5143} only works when {SPELL:79684} lights up, and then it costs no mana. Every wave of missiles adds an {SPELL:384452} stack ..."
- "only works when": tooltip 5143 "Requires Clearcasting". GEMETEN.
- "costs no mana": SpellEffect 706664, -100% kosten voor Missiles. GEMETEN data, AFGELEID betekenis.
- "Every wave ... adds a stack": C (5 dec) "Each wave of Arcane Missiles grants 1 stack of Arcane Salvo." GEMETEN. Tooltip 384452 is hetzelfde.
- "make your next Barrage hit harder": tooltip 384452 "increases the damage of Arcane Barrage". GEMETEN.

### W3 — OK
- "comes from spending Salvo with Barrage": B (30 nov) "Arcane Barrage gains a 1% chance per Arcane Salvo stack consumed". GEMETEN.
- "one of your hardest hits": A (30 nov) "hits incredibly hard". GEMETEN.
- "also hurts enemies around the target": tooltip 1295924 "to other nearby enemies". GEMETEN.
- "4 Arcane Charges at once": tooltip 1295924. GEMETEN.
- "a second one cannot stack": D (6 dec) "it does not stack". GEMETEN.

### W4 — OK
- Tooltip 44425: "For each Arcane Charge, deals 90% additional damage ... Consumes all Arcane Charges." GEMETEN.
- Salvo maakt Barrage sterker en wordt verbruikt: D (6 dec) "causes Arcane Barrage to deal more damage, consuming the stacks". GEMETEN.
- Klein gat: tijdens Arcane Soul verbruikt Barrage geen Salvo. B (30 nov): "casting it does not consume any Arcane Salvo charges". HERO1 dekt dit al half af.

### W5 — OK
- Tooltip 153626: "Grants 1 Arcane Charge when cast and every time it deals damage." GEMETEN.
- Tooltip 30451: "Generates 1 Arcane Charge." en "Each Arcane Charge increases damage by 60%". GEMETEN.
- "refills you fast after Barrage": AFGELEID.

### WAOE — OK
- Orb: zie W5. GEMETEN. "flies through the whole pack": AFGELEID (hij vliegt in een rechte lijn, en raakt dus niet altijd alles).
- Pulse: tooltip 1241462 "erupts from underneath your target ... all enemies within 8 yds" en "Generates 1 Arcane Charge for each enemy struck." GEMETEN.
- "much faster than Arcane Blast": AFGELEID (Blast geeft 1 charge).
- Let op: D zegt dat Pulse niet in de standaard-builds zit. De zin is niet onwaar, maar AOE zegt al "(if you took it)".

### TERMS — OK
- A (30 nov): "stack up to 4 times, each stack greatly increasing the damage and mana cost of Arcane Blast and Arcane Pulse, while also greatly increasing the damage of Arcane Barrage (but not the mana cost)". GEMETEN.
- "Salvo stacks come mostly from each wave of Missiles": A (30 nov) "granted by using Arcane Missiles, by default ... can also be generated with Arcane Blast, Prismatic Bolt and Arcane Orb when specced into Expanded Mind". GEMETEN. Het woord "mostly" is AFGELEID.
- "Barrage spends both": tooltip 44425 en D. GEMETEN.

## Wat ik niet heb gedaan
- Geen `tools/_probe.py` gebruikt (dat was de opdracht).
- Hero-labels per regel in de Icy Veins-lijst zag ik niet in de opgehaalde tekst. Wat bij welke boom hoort, is daar AFGELEID.
- Het precieze build-nummer van de wago-CSV en van de Wowhead-tooltips heb ik niet gemeten.
