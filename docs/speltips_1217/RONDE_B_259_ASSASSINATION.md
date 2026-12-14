# Ronde B — speelkaart 259 Assassination Rogue (patch 12.1.7)

Gemeten op 14 dec 2026. Ik heb alleen gelezen en gemeten; ik heb geen code en geen locales veranderd.
DB2 = `gamedata_cache\db2\12.1.7.71423\` (Spell, SpellName, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode).
Gidsen gelezen via Exa op 14 dec 2026:
- Wowhead (Whispyr): "Updated: 2026/12/08".
- Icy Veins (Seliathan): "Last Updated: Nov 30, 2026".
- Method (Whispyr): "Patch 12.1.5 Last Updated: 18th Oct, 2026".

## Overzicht

| Punt | Ronde A zegt | Oordeel B | Bron (GEMETEN / AFGELEID) |
|---|---|---|---|
| P1 | S2-quiz is fout; nieuwe S2-zin | **EENS** — moet veranderen | Code + tekst (AFGELEID uit quizregel); drie gidsen (GEMETEN) |
| P2 | W4: Envenom-timing anders zeggen | **ONEENS** — W4 laten staan | Wowhead 8 dec + Icy Veins 30 nov (GEMETEN); DB2 talenten (GEMETEN) |
| P3 | "7 for most players" klopt | **EENS** | DB2 (GEMETEN); Icy Veins + Method "7 CP" (GEMETEN) |
| P4 | "poison" i.p.v. "Lethal Poison" is goed genoeg | **EENS** | DB2 Deathmark/Kingsbane (GEMETEN); vereenvoudiging (AFGELEID) |
| P5 | Mutilate "both daggers" klopt | **EENS, met voorbehoud** | warcraft.wiki.gg "Requires Daggers" (GEMETEN); DB2 kon het niet tonen |
| P6 | Geen Rogue-wijziging in 12.1.7 | **EENS** | Wowhead 12.1.7-compendium + Blizzard-hotfixes 2–11 dec (GEMETEN) |
| P7 | source-datums | **Deels oneens** — Wowhead-datum = 8 Dec | Wowhead-pagina "Updated 2026/12/08" (GEMETEN) |
| Extra | TERMS "5, or 7" | Optioneel preciezer | DB2 (GEMETEN) |
| Extra | MISTAKE / Deathstalker | Optionele nuance | Wowhead 8 dec (GEMETEN) |
| Extra | HERO1 "lights up" | Niet gemeten; optioneel "is active" | — |

**Wat MOET veranderen:** S2 (quizfout) en de `source`-regel.
**Wat KAN (optioneel):** TERMS en HERO1.
**Wat NIET moet veranderen:** W4, S1, S3, S4, AOE, W1, W2, W3, WAOE, HERO2, IDEA.

---

## P1 — S2-quiz (EENS)

- Huidige S2: "Keep {SPELL:703} and {SPELL:1943} on the target. Cast {SPELL:1943} with 5 or more Combo Points."
- De quizregel (PlayCards.lua): het antwoord is de laatste {SPELL} = 1943 (Rupture). Maar 1943 staat 2x in de stap. Dan kiest de code een spell die 1x staat = 703 (Garrote). De quiz vraagt dus Garrote bij de stap die over Rupture gaat. Dat is fout. (AFGELEID uit code + tekst.)
- Er staat geen vast `quizAnswer` voor stap 2 (`quizAnswer = { [1] = 360194, AOE = 1247227 }`). GEMETEN in PlayCards.lua r.318-326.
- De inhoud klopt met alle drie de gidsen: Garrote bijhouden; Rupture bijhouden met 5+ CP (GEMETEN: Wowhead 8 dec "Maintain Rupture by casting at 5 or more combo points"; Icy Veins 30 nov "Rupture 5+ CP"; Method "Maintain Garrote; Maintain Rupture").
- Met A's zin staan 703 en 1943 elk 1x. De laatste is 1943, dus de quiz vraagt Rupture. Goed.

**Nieuwe S2:** `Keep {SPELL:703} on the target. At 5 or more Combo Points, also keep {SPELL:1943} on it.`

## P2 — W4, Envenom-timing (ONEENS met A)

- Huidige W4 eindigt met: "Talents reward you for casting the next one while that buff is still on, so press it just before the buff runs out."
- Wowhead 8 dec (GEMETEN): "press Envenom during the last 1-2 seconds of the current buff your character has. During cooldowns, Finish the Job means you would ignore this rule".
- Icy Veins 30 nov (GEMETEN), "Envenom Chaining": "casting Envenoms while the previous one is still active ... take special care to not do so too early".
- De huidige zin "just before the buff runs out" zegt dus precies wat de gidsen zeggen. A's zin ("do not wait until it is gone") mist het deel "niet te vroeg". Dan gaan spelers te vroeg drukken. Advies: **W4 laten staan.**
- Talenten die hierbij horen (DB2 12.1.7, GEMETEN):
  - 1250036 Inspiring Strike: "Applying Envenom while Envenom is already active causes it to increase all damage you deal by $s1%".
  - 1250318 Poisoner's Drive (zelfde keuzenode 90767, Type 2, tree 852): geeft een combo point terug. Een speler kiest één van de twee.
  - 455072 Rapid Injection (node 90766): "Envenom's effect increases the damage of Envenom by $s1%".
  - De Envenom-tooltip noemt nog "Up to 2 Envenom applications can overlap" achter `$?a381669`. Maar 381669 (Twist the Knife) staat NIET in SpellName 12.1.7. Positieve controle: 381664 staat er wel in. Dus die regel geldt niet meer in 12.1.7 (AFGELEID).
- "Talents reward you" klopt dus: Rapid Injection en (voor wie hem kiest) Inspiring Strike. Wowhead 8 dec: "Rapid Injection is a core part of our rotation around clipping Envenoms."
- S4 ("Cast the next one before the last one runs out.") blijft ook goed.

## P3 — "7 for most players" (EENS)

- DB2 (GEMETEN): Rupture 5 CP = 24 s. 6 CP met 193531 Deeper Stratagem (klassenboom, node 90750) OF met 457512 Sanguine Stratagem (node 94554). 7 CP met allebei.
- Dat Sanguine Stratagem in de Assassination-boom zit: AFGELEID (node in spec-gebied van tree 852).
- Icy Veins 30 nov (GEMETEN): "Cast it with 7 CP when Darkest Night is active". Ook: "With Sanguine Stratagem and 7 maximum Combo Points ... 9.6 seconds".
- Method 18 okt (GEMETEN): "If Darkest Night is up, Envenom at 7 combo points instead".
- Wowhead 8 dec (GEMETEN): "Cast Envenom at maximum combo points when Darkest Night is active".
- Darkest Night 457058 (DB2, GEMETEN): de volgende Envenom "with 5 or more combo points" is een gegarandeerde crit en doet extra schade. "Full Combo Points" is dus advies van de gidsen, geen spelregel. De tekst zegt "at full Combo Points (7 for most players)". Dat klopt.

## P4 — "poison" als vereenvoudiging (EENS)

- DB2 (GEMETEN): Deathmark 360194 zegt dat Garrote, Rupture en **Lethal** Poisons meer schade doen en dat elke Lethal Poison 2x aanslaat. Kingsbane 385627 groeit met elke **Lethal** Poison.
- Icy Veins 30 nov (GEMETEN): de Lethal Poisons van Assassination zijn Deadly Poison en Amplifying Poison.
- De gifjes die schade doen zijn dus de Lethal Poisons. Voor een beginner is "poison" goed genoeg (AFGELEID).

## P5 — Mutilate "both daggers" (EENS, met voorbehoud)

- DB2 1329 (GEMETEN): "Attack with both weapons", geeft 2 CP. Over dolken staat niets in de beschrijving.
- De wapen-eis staat niet in de tooltip-tekst. Positieve controle: Shield Slam toont ook geen "Requires Shields". wago SpellEquippedItems gaf 403 en staat niet in de cache. **Niet gemeten in DB2.**
- warcraft.wiki.gg/wiki/Mutilate (GEMETEN, 14 dec): "Requires Daggers". De wijzigingslijst loopt tot 12.1.5 plus hotfixes, zonder wijziging van die eis.
- Advies: laten staan.

## P6 — 12.1.7 en Rogue (EENS)

- Wowhead "Patch 12.1.7 Guide Compendium" (GEMETEN): "Patch 12.1.7 includes no direct class changes".
- Officiële 12.1.7-patchnotes (GEMETEN): geen klassensectie.
- Blizzard-hotfixes 2, 4, 7, 8, 9 en 11 dec 2026 (GEMETEN, blizzard.com, gepubliceerd 12 dec): geen Rogue. Wel Parry/Dodge, Death Knight Runeforge, Hunter Animal Companion, Omnium Folio en Talebound.
- De Rogue-wijzigingen van 4/7 dec die je soms ziet, gelden voor WoW: Forever, niet voor retail.
- De kaart hoeft dus niet te veranderen door 12.1.7.

## P7 — source-regel (deels oneens)

- Icy Veins "Last Updated: Nov 30, 2026" (GEMETEN). Klopt.
- Method "Last Updated: 18th Oct, 2026", patch 12.1.5 (GEMETEN). Klopt.
- Wowhead toont nu "Updated: 2026/12/08" en "Reviewed for December 8th ... recommendations are still current" (GEMETEN). Niet 30 Oct. De changelog heb ik niet gelezen. A's "30 Oct" kan de laatste echte inhoudswijziging zijn. Maar de pagina zelf zegt 8 Dec, en de inhoud is op 8 Dec opnieuw gecontroleerd.

**Nieuwe source:** `Icy Veins 30 Nov · Method 18 Oct · Wowhead 8 Dec 2026`

---

## Andere sleutels (zelf nagelopen)

| Sleutel | Oordeel | Bron |
|---|---|---|
| IDEA | Klopt | Gidsen + DB2 (GEMETEN) |
| S1 | Klopt: Vanish → Garrote, dan Deathmark + Kingsbane samen; Kingsbane (1 min) ook los ertussen | Wowhead 8 dec: Vanish 2 min, Deathmark 2 min, Kingsbane 1 min, "Kingsbane direct na Deathmark" (GEMETEN) |
| S3 | Klopt | DB2 1329: 2 CP (GEMETEN) |
| S4 | Klopt | Gidsen "Envenom bij 5+ CP"; Wowhead "last 1-2 seconds" (GEMETEN) |
| AOE | Klopt: 1247227 = "Crimson Tempest" | SpellName 12.1.7 (GEMETEN); Icy Veins: "Use Crimson Tempest as your AoE builder to spread bleeds. If all targets have bleeds already, use Fan of Knives instead" (GEMETEN) |
| WAOE | Klopt | DB2 1247227: slaat alles in de buurt en kopieert de langste Garrote en Rupture (GEMETEN); 51723 = Fan of Knives (GEMETEN) |
| W1 | Klopt | DB2 Deathmark + Kingsbane (GEMETEN); "groeit twee keer zo snel" = AFGELEID (elke Lethal Poison slaat 2x aan, Kingsbane groeit per Lethal Poison); Improved Garrote na Vanish blijft tot je hem overschrijft (Icy Veins "Snapshotting", GEMETEN) |
| W2 | Klopt | 79134 Venomous Wounds (DB2, GEMETEN); Rupture duurt langer per CP (DB2, GEMETEN) |
| W3 | Klopt | 14190 Seal Fate (DB2, GEMETEN); dolken zie P5 |
| W4 | Laten staan | Zie P2 |
| MISTAKE | Klopt in het algemeen. Kleine nuance voor Deathstalker | Wowhead 8 dec: "Do not cast Rupture during Darkest Night outside of your opener ... Letting Rupture drop entirely to facilitate this is acceptable" (GEMETEN). Advies: laten staan; de kaart is voor beginners en Garrote/Rupture laten vallen is in het algemeen wel een fout (AFGELEID) |
| HERO1 | Klopt | Garrote zet de Mark (457052, GEMETEN). Shiv on cooldown op één doel (Wowhead: "never with any adds up", GEMETEN). Envenom bij max CP met Darkest Night (drie gidsen, GEMETEN). "lights up" heb ik niet gemeten (gloeit de knop echt?). Optioneel "is active" — dat is veilig |
| HERO2 | Klopt | 452536 Hand of Fate: "Flip a Fatebound Coin each time a finishing move consumes $s1 or more combo points" (DB2, GEMETEN). Wowhead Fatebound-lijst heeft geen extra knop (GEMETEN) |
| TERMS | Klopt grotendeels. "5, or 7 with talents" is net te kort: met één talent heb je 6 | DB2 Deeper/Sanguine Stratagem (GEMETEN) |

---

## Definitieve Engelse zinnen

**Moet veranderen:**

- `S2`: `Keep {SPELL:703} on the target. At 5 or more Combo Points, also keep {SPELL:1943} on it.`
- `source`: `Icy Veins 30 Nov · Method 18 Oct · Wowhead 8 Dec 2026`

**Optioneel:**

- `TERMS`, alleen het stukje: `You hold 5, or up to 7 with talents; more are lost.`
- `HERO1`, alleen het stukje: `When Darkest Night is active, {SPELL:32645} at full Combo Points (7 for most players).`

**Niet veranderen:** W4 (de huidige zin "press it just before the buff runs out" is precies het gidsadvies).

## Quizcontrole na de wijziging (AFGELEID uit code + tekst)

| Stap | Antwoord | Hoe vaak in de stap | OK? |
|---|---|---|---|
| S1 | 360194 Deathmark (vast quizAnswer) | 1x | OK |
| S2 nieuw | 1943 Rupture (laatste) | 1x (703 ook 1x) | OK (nu FOUT: vraagt 703) |
| S3 | 1329 Mutilate | 1x | OK |
| S4 | 32645 Envenom | 1x | OK |
| AOE | 1247227 Crimson Tempest (vast quizAnswer) | 1x | OK |
