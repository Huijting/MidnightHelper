# Ronde B: speelkaart 1467 Devastation Evoker (12.1.7)

Datum: 14 dec 2026. Ronde B (Opus), los van ronde A nagemeten. Alleen gelezen en gemeten; niets aan code of locales veranderd.
DB2 = Blizzard-tabellen van build 12.1.7.71423 (wago-CSV in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`).

## Kort

- A had gelijk: de kaart klopt bijna helemaal. 13 sleutels BEVESTIGD.
- AOE: ANDERS, maar alleen klein. De grens voor Pyre hangt af van de hero tree. A's voorstel klopt in de kern. Ik zet er bij Flameshaper ook "about" voor, omdat Method 4 zegt en Icy Veins 3.
- WAOE: klein gat dat A miste. Azure Strike raakt 2 vijanden, maar 3 met het talent Protracted Talons.
- HERO1 (optioneel): als Scalecommander gaat Mass Disintegrate vóór Pyre, ook bij een grote groep. Dat staat nergens op de kaart.
- Unbound Flame is NIET Apex 1. Het is de laatste rang (4 van 4). De kaart zegt alleen "(a talent)": dat klopt, geen wijziging nodig.
- In 12.1.7 is niets aan Devastation veranderd.

## Bronnen (allemaal gelezen op 14 dec 2026)

| Bron | Datum op de pagina | Patch |
|---|---|---|
| Icy Veins rotatie + talents (`icy-veins.com/wow/devastation-evoker-pve-dps-...`) | 30 nov 2026 | 12.1.7 ("Reviewed for Patch 12.1.7") |
| Method overzicht (`method.gg/guides/devastation-evoker`) | 7 dec 2026 | 12.1.7 |
| Method playstyle-and-rotation | 16 okt 2026 | 12.1.5 (niet bijgewerkt) |
| Wowhead rotatie (`wowhead.com/guide/classes/evoker/devastation/rotation-cooldowns-pve-dps`) | 18 okt 2026 | geen nieuwere versie |
| Blizzard "Hotfixes: December 11, 2026" (2 t/m 11 dec) | 12 dec 2026 | 12.1.7 |
| DB2 build 12.1.7.71423 | - | 12.1.7 |

## Per punt

### 1. AOE-grens per hero tree: ANDERS (klein)

Nu: "Big packs (about 5 or more): {SPELL:357211} instead of {SPELL:356995}."

- GEMETEN, Icy Veins 30 nov 2026, Scalecommander M+: "Cast Pyre when you are fighting 5 or more targets, on 4 or less switch to Disintegrate".
- GEMETEN, Icy Veins 30 nov 2026, Flameshaper M+: "Pyre on everything 3 targets or above, switch to Disintegrate at 2 targets".
- GEMETEN, Method playstyle 16 okt 2026 (12.1.5): "When fighting 4 or more (stacked) enemies, spend essence on Pyre*" en bij Scalecommander multi-target: "Pyre when in 4+ targets, Disintegrate with 3 or less".
- GEMETEN, Wowhead 18 okt 2026: "For Devastation, AoE is defined as 3 or more targets. Devastation plays mostly the same in AoE, aside from sometimes casting Pyre." Het precieze getal staat bij Wowhead in een zweef-tekst die ik niet kon lezen (NIET GEMETEN).
- AFGELEID: "about 5" past bij Scalecommander (Icy Veins 5, Method 4). Voor Flameshaper is het 3 (Icy Veins) of 4 (Method). Dus de kaart mist de lagere grens van Flameshaper. A's voorstel klopt. Ik zet ook bij Flameshaper "about", omdat de twee gidsen 3 en 4 zeggen.
- Rest van de AOE-zin BEVESTIGD:
  - "{SPELL:362969} becomes your filler": GEMETEN, Wowhead 18 okt: "Azure Strike as filler" in de AoE-lijst van beide hero trees. Method 16 okt: "Fill with Azure Strike on 3+ targets".
  - "Hold {SPELL:359073} longer: each level hits more enemies": GEMETEN, Icy Veins 30 nov: "Cast Eternity Surge at rank 1 or matching the target count, 2/4/6 targets for each Empower level". DB2 Eternity Surge 359073: rang I/II/III raakt 2/4/6 vijanden met Eternity's Span (375757), anders 1/2/3.

### 2. W2 "no more damage in total": BEVESTIGD

- GEMETEN, DB2 Fire Breath 357208: "Empowering causes more of the damage to be dealt immediately instead of over time." Elke rang: "Deals $<dmI> damage instantly and $<doI> over $<duI> sec."
- GEMETEN, Wowhead 18 okt: "Empowering Fire Breath moves damage from the debuff it applies into the initial hit of upfront damage."
- NIET GEMETEN: de echte getallen achter $<dm>/$<do> per rang. Dat het totaal precies gelijk blijft, is dus AFGELEID uit de tekst ("instead of"), niet uit getallen.
- GEMETEN, Wowhead 18 okt en Method 16 okt: Fire Breath en Eternity Surge op rang 1 (S2 en MISTAKE kloppen).

### 3. W4 "for a while" bij Azure Sweep: BEVESTIGD

- GEMETEN, DB2: de buff 1265871 duurt 30 sec (DurationIndex 9 = 30000 ms) en stapelt tot 2 (CumulativeAura 2). Hij geeft 75% extra schade.
- "for a while" mag blijven. Wie het precies wil: "for 30 seconds". Geen wijziging nodig.
- GEMETEN, Method 16 okt: "Cast Azure Sweep as filler if you have a stack". Dus "use that first" klopt.

### 4. TERMS "6 with a talent": BEVESTIGD

- GEMETEN, DB2 PowerType ESSENCE: MaxBasePower 5.
- GEMETEN, DB2 Power Nexus 369908: "Increases your maximum Essence to $<max>." Effect geeft +1 Essence. Dus 5, en 6 met dat talent.
- GEMETEN, DB2 SpellPower: Disintegrate 356995 en Pyre 357211 kosten allebei 3 (PowerType 19 = Essence). Ook W3 en WAOE ("costs 3", "the same 3 Essence") kloppen.

### 5. Hoort Unbound Flame bij Apex 1? NEE, het is rang 4 van 4

- GEMETEN, DB2: de Apex-knoop 110414 (TraitTree 872) heeft drie delen. Index 100 = 1271687 (1 rang), index 200 = 1271796 (2 rangen), index 300 = 1271788 "Dragonrage becomes Unbound Flame" (1 rang). Samen 4 rangen; Unbound Flame zit in de laatste.
- AFGELEID: dat de delen in de volgorde van de index gekocht worden.
- GEMETEN, Method 7 dec (12.1 changes): "Apex Talent: Rising Fury (Rank 3) has been redesigned - ... Dragonrage becomes Unbound Flame."
- GEMETEN, Icy Veins talents 30 nov: "The difference between running 1/4 Apex and 4/4 Apex is essentially non-existent for all Scalecommander builds. The recommendations below are nearly all picking Apex 1, as it is easier to play".
- GEMETEN, Wowhead 18 okt: "After the buff expires, it turns into Unbound Flame (if running the talent). ... It can only be used 4 times."
- Conclusie: S1 zegt "the button can turn into {SPELL:1292321} (a talent)". Dat klopt. Geen wijziging nodig. (Optioneel kan "(a talent)" worden: "(the last Apex talent rank)". Ik raad dat niet aan: "Apex" is een extra spelwoord.)
- S1 verder BEVESTIGD. GEMETEN DB2: 4 keer (teller 1292323 CumulativeAura 4), geeft 1 Essence Burst. GEMETEN Icy Veins 30 nov: "spend all 4 of your charges inside the damage and haste amp window ... when you are below 4 essence and have no Essence Burst stacks".

### 6. Veranderd in 12.1.7? NEE

- GEMETEN, Icy Veins 30 nov: "there is no class tuning or balancing happening alongside 12.1.7 ... The only player power gain in Patch 12.1.7 are two new Omnium Folio powers."
- GEMETEN, Method 7 dec: "In Patch 12.1.7 there were no significant changes to Devastation Evoker outside of the Omnium Folio upgrades".
- GEMETEN, Blizzard "Hotfixes: December 11, 2026" (2 t/m 11 dec): in de stukken die ik zag geen regel voor Evoker. Ik zag niet de hele pagina (alleen zoek-uittreksels), dus "geen Evoker-hotfix in december" is NIET volledig GEMETEN.
- GEMETEN, warcraft.wiki.gg Hotfixes: de laatste Devastation-afstelling was 22 sep 2026 (Pyre +10%, Unbound Flame +25%, Fire Breath +5%, Azure Strike +50%, Azure Sweep +50%, Shattering Star +10%). Dat is vóór de gidsen van okt/nov, dus die zit er al in.

### 7. Nieuwere Method- of Wowhead-versie?

- Method: het overzicht is 7 dec 2026 (12.1.7). De rotatiepagina is nog 16 okt 2026 (12.1.5). GEMETEN.
- Wowhead: nog 18 okt 2026 ("Updated: 2026/10/18"). GEMETEN.

## Andere sleutels (snelle controle)

| Sleutel | Oordeel | Bewijs |
|---|---|---|
| IDEA | BEVESTIGD | AFGELEID uit de rest. |
| S1 | BEVESTIGD | Zie punt 5. DB2: Dragonrage 375087 en Tip the Scales 370553 hebben 120000 ms cooldown (2 min). |
| S2 | BEVESTIGD | Wowhead 18 okt: "Eternity Surge Rank 1. Fire Breath Rank 1." |
| S3 | BEVESTIGD | Wowhead 18 okt: "Spend Essence Burst / Essence to channel Disintegrate." |
| S4 | BEVESTIGD | Wowhead 18 okt: "Living Flame as filler." / "Azure Strike if needed for movement." DB2 Azure Sweep 1265867: "Eternity Surge upgrades your next Azure Strike to Azure Sweep". |
| MISTAKE | BEVESTIGD | Zie W2. |
| HERO1 | BEVESTIGD, optioneel aanvullen | Icy Veins talents 30 nov: "Scalecommander is the best Hero Talent for Devastation in every form of content for Season 2". Wowhead 18 okt: Deep Breath bovenaan, vóór Dragonrage; "you don't want to stay in the animation longer than needed". Zie "Nieuw" hieronder. |
| HERO2 | BEVESTIGD | Wowhead 18 okt: "Do not use Tip the Scales on Fire Breath. This is a massive damage loss. Disintegrate and Pyre convert Fire Breath damage over time into explosions via Consume Flame." |
| W1 | BEVESTIGD | Wowhead 18 okt: "This buff guarantees Essence Burst procs from Living Flame and Azure Strike"; "extended by both Eternity Surge and Fire Breath with Animosity"; Tip the Scales "to instantly cast Eternity Surge or Fire Breath at max rank". |
| W3 | BEVESTIGD | DB2: Disintegrate kost 3 Essence. DB2 Essence Burst 359618: CumulativeAura 1 (zonder talent maar 1 tegelijk). Of een talent dit naar 2 brengt: NIET GEMETEN. |
| W4 | BEVESTIGD | Zie punt 3. |
| WAOE | ANDERS (klein) | Zie "Nieuw" hieronder. |
| TERMS | BEVESTIGD | Zie punt 4. |

## Nieuw (A miste dit)

1. **WAOE, Azure Strike-doelen.** GEMETEN DB2: Azure Strike 362969 raakt "$s1 enemies", basis 2. GEMETEN DB2: Protracted Talons 369909 = "Azure Strike damages $s1 additional enemy", effect +1; het zit als talent in TraitTree 872 (knoop 110064, entry 136559, def 141332). GEMETEN Icy Veins 30 nov (Azure Sweep): "hitting all nearby enemies instead of the regular maximum of three". AFGELEID: met de gewone build raakt Azure Strike 3 vijanden. "hits 2 enemies at once" is dus te krap.
2. **Scalecommander: Mass Disintegrate vóór Pyre.** GEMETEN Method 16 okt: "When playing Scalecommander, Mass Disintegrate has higher priority than Pyre on any amount of targets". GEMETEN Icy Veins 30 nov: "Cast Disintegrate after casting your empowers to trigger Mass Disintegrate". GEMETEN Wowhead 18 okt, Scalecommander AoE-lijst: "Channel Disintegrate with Mass Disintegrate." GEMETEN DB2 436335: "Empower spells cause your next Disintegrate to strike up to $s1 targets". Het getal $s1 is NIET GEMETEN. Dit hoort niet in de AOE-stap (daar staat {SPELL:356995} al één keer; twee keer mag niet). Het kan wel in HERO1. Optioneel.

## Eindadvies per sleutel

Quizregel nagekeken: AOE heeft quizAnswer 357211. In de nieuwe AOE-zin staat {SPELL:357211} één keer, {SPELL:356995} één keer, en het woord "Pyre" staat niet los. HERO1 en WAOE zijn geen quizstappen.

**AOE (moet):**
```
{SPELL:362969} becomes your filler. Hold {SPELL:359073} longer: each level hits more enemies. Big packs (about 5 or more; as Flameshaper about 3 or more): {SPELL:357211} instead of {SPELL:356995}.
```

**WAOE (aanrader, klein):**
```
{SPELL:362969} hits 2 enemies at once (3 with a talent), and {SPELL:359073} hits two more enemies per level (with the usual Eternity's Span talent), so hold it longer on a pack. {SPELL:357211} costs the same 3 Essence as {SPELL:356995} but hits everything around your target, so on a big pack it does more.
```

**HERO1 (optioneel):**
```
Scalecommander (best this season): {SPELL:357210} on cooldown, before {SPELL:375087}. Stop the flight as soon as you reach the enemies. After each empower spell, your next {SPELL:356995} hits several enemies: use it first, even on a big pack.
```

**Niet veranderen:** IDEA, S1, S2, S3, S4, MISTAKE, HERO2, W1, W2, W3, W4, TERMS.

Na een wijziging aan enUS: nlNL zelf bijwerken en `check_drift.py` draaien (andere talen volgen).

## Stempel (PlayCards.lua, [1467])

```
source = "Icy Veins 30 Nov · Method 16 Oct · Wowhead 18 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

- Method blijft 16 okt: daar staat de rotatie. Het overzicht van 7 dec zegt alleen dat er in 12.1.7 niets veranderde.
- `stampOnly` mag weg, want dit was een echte inhoudscontrole (AFGELEID uit hoe A het voorstelde; de precieze betekenis van `stampOnly` heb ik niet in de code nagekeken).

## Niet gemeten

- De echte schadegetallen per rang van Fire Breath ($<dm>/$<do>).
- Het aantal doelen van Mass Disintegrate ($s1 van 436335).
- Of Essence Burst met een talent 2 stapels kan hebben.
- Het precieze Pyre-getal in Wowhead's zweef-teksten.
- De hele Blizzard-hotfixpagina van december (alleen uittreksels gezien).
- Of Protracted Talons in de door Icy Veins aanbevolen builds zit (alleen hun zin "regular maximum of three").
