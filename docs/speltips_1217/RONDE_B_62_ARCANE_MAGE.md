# Ronde B - Arcane Mage (specID 62) - speltips-kaart 12.1.7

Gecontroleerd: 14 dec 2026 (ronde B, onafhankelijk; ronde A pas gelezen nadat dit oordeel klaar stond).
Kaart: `Locales/enUS.lua` PLAYCARD_62_* (regels 1940-1957), `Modules/PlayCards.lua` [62] (regels 85-93).
quizAnswer nu: `{ [1] = 365350, [3] = 1295924, AOE = 153626 }`; zonder override: S2 = 5143, S4 = 44425, S5 = 30451.

## Bronnen

| Afk. | Bron | Datum | URL |
|---|---|---|---|
| IV | Icy Veins, Arcane Mage rotation (Dutchmagoz) | "Last Updated: Nov 30, 2026", 12.1.7 | https://www.icy-veins.com/wow/arcane-mage-pve-dps-rotation-cooldowns-abilities |
| ME | Method, Arcane Mage playstyle and rotation (Khaelt) | "Last Updated: 5th Dec, 2026", 12.1.7 | https://www.method.gg/guides/arcane-mage/playstyle-and-rotation |
| WH | Wowhead, Arcane Mage Rotation Guide (Porom) | "Updated: 2026/12/06" (gelezen via Exa) | https://www.wowhead.com/guide/classes/mage/arcane/rotation-cooldowns-pve-dps |
| DB2 | wago.tools DB2 via `tools/gamedata.py` (voordeur) | build 12.1.7.71423 enUS, gemeten 14 dec 2026 | tabellen Spell, SpellName, SpellEffect, SpellPower, SpellAuraOptions, SpellActivationOverlay |

nether.wowhead.com-tooltips zijn niet gebruikt: dezelfde teksten en getallen kwamen rechtstreeks uit DB2.

## Mechaniek uit DB2 (alles GEMETEN, build 12.1.7.71423)

- 5143 Arcane Missiles: "Requires Clearcasting." Kost 15% mana (SpellPower).
- 263725 Clearcasting (buff): effect -100% power cost, classmask 2048. Stapelt tot 1 (SpellAuraOptions CumulativeAura 1).
  SpellActivationOverlay rij 3685: icon highlight met classmask 2048, geen schermplaatje. Dat de knop die oplicht Arcane Missiles is, is AFGELEID (5143 heeft zelf een effect met classmask 2048).
- 384452 Arcane Salvo: "Each wave of Arcane Missiles increases the damage of Arcane Barrage by $1242974s1%, up to ...".
  Buff 1242974 stapelt tot **20**. 1260616 Spellfire Salvo (Sunfury-talent): "Arcane Salvo can stack 5 additional times" = **25**.
- 1243557 Expanded Mind: Arcane Blast/Arcane Pulse 2 stacks, Arcane Orb 1, Prismatic Bolt 4.
- 44425 Arcane Barrage: "For each Arcane Charge, deals ...% additional damage ... Consumes all Arcane Charges." Geen manakosten.
- 451038 Arcane Soul: "Arcane Barrage grants Clearcasting and generates 4 Arcane Charges. Each cast of Arcane Barrage grants 5 stacks of Arcane Salvo and casting Arcane Barrage does not consume Arcane Salvo."
- 448658 Invocation: Arcane Phoenix: "When you cast Arcane Surge, summon an Arcane Phoenix ... aids you for the duration of your Arcane Surge."
  449619 Memory of Al'ar: "When your Arcane Phoenix expires it empowers you, granting Arcane Soul for ... sec."
- 1295923 Prismatic Bolt (Apex): "Arcane Barrage has a $s1% chance per stack of Arcane Salvo consumed to replace your next Arcane Blast with Prismatic Bolt."
  1295924 Prismatic Bolt: geeft 4 Arcane Charges (energize 4, misc 16); raakt ook vijanden rondom het doel.
  1295942 "Prismatic Bolt!" (proc-buff): CumulativeAura 0, ProcCharges 1. Hij stapelt dus niet.
- 321507 Touch of the Magi: 20% van de schade; geeft 4 charges.
- 153626 Arcane Orb: "Grants 1 Arcane Charge when cast and every time it deals damage."
- 1241462 Arcane Pulse: "erupts from underneath your target, dealing ... damage to all enemies within ... yds ... Generates ... Arcane Charges for each enemy struck."
- 30451 Arcane Blast: elke charge verhoogt schade en manakosten.

## Oordeel per sleutel

| Sleutel | Oordeel | Bewijs (citaat, bron, datum) | G/A |
|---|---|---|---|
| IDEA | OK | WH 6 dec: "Try to have 4 Charges as much as possible"; "Arcane Salvo ... stacks up and causes Arcane Barrage to deal more damage, consuming the stacks." | GEMETEN |
| S1 | OK | ME 5 dec: cooldowns "always together", ToM 45 s, "never delay the Miniburn". WH 6 dec: "this is a 45-second cooldown, don't sit on it more than a few seconds, especially the Touch that you're not pairing with Arcane Surge." | GEMETEN |
| S2 | **FOUT** | Zie de S2-paragraaf hieronder. IV 30 nov: "Cast Arcane Missiles when you have Clearcasting and fewer than 12 Arcane Salvo stacks" (Sunfury) en "fewer than 15" (Spellslinger). ME 5 dec: Sunfury #1 "Arcane Missiles if you have less than 12 Arcane Salvo", Spellslinger #3 "less than 15 stacks". WH 6 dec: Sunfury #1 "if you have Clearcasting and less than 12 Arcane Salvo", Spellslinger #4 "less than 15 Arcane Salvo". | GEMETEN |
| S3 | OK | WH 6 dec: Prismatic Bolt "does not stack so you really want to spend it quickly"; Sunfury #3 "Cast Prismatic Bolt". DB2: proc 1295942 CumulativeAura 0; overlay rij 5054 licht een knop op. Vervangt Arcane Blast: DB2 1295923. | GEMETEN |
| S4 | OK | DB2: 20 basis, +5 met Spellfire Salvo (Sunfury). IV 30 nov: "maximum Arcane Salvo stacks (20 as Spellslinger, 25 as Sunfury)"; "Cast Arcane Barrage if you have 4 Arcane Charges and 12 or more Arcane Salvo, and a Clearcasting proc". WH 6 dec Sunfury #4 "Arcane Barrage if you have Clearcasting and 12 or more Arcane Salvo". Mét de S2-fix sluit S4 er netjes op aan. | GEMETEN |
| S5 | OK | IV 30 nov: "Cast Arcane Orb when you have no Arcane Charges"; "Cast Arcane Blast as your filler". WH 6 dec: Sunfury Orb "if you have less than 3 Arcane Charges", Spellslinger "if you have no Arcane Charges". 0 charges past in alle drie. | GEMETEN |
| AOE | OK | IV 30 nov: "Cast Arcane Orb whenever it is available"; "Cast Arcane Pulse over Arcane Blast when it is ready and you have no 4 Arcane Charges". WH 6 dec: Pulse "is not part of any default talent builds this season" (Sunfury). De kaart zegt "(if you took it)", dus klopt. Gat: WH/IV/ME noemen in AoE ook Barrage bij 12+ Salvo met Orb/Pulse klaar. | GEMETEN |
| MISTAKE | OK | ME 5 dec: "always together". IV 30 nov: ToM is "exactly half the cooldown of Arcane Surge". | GEMETEN |
| HERO1 | OK | IV 30 nov: Sunfury "best choice" voor ST en AoE. WH 6 dec: "Sunfury is the recommended hero talent tree for everything!"; "when Surge ends, you gain Arcane Soul"; Sunfury #2 "Cast Arcane Barrage if Arcane Soul is active." DB2 448658 + 449619: de Phoenix leeft zolang Arcane Surge en geeft bij het verdwijnen Arcane Soul. | GEMETEN |
| HERO2 | OK | DB2: Salvo max 20 zonder Sunfury. ME 5 dec Spellslinger #2: "Arcane Barrage at 20 Salvo"; "Polished Focus makes Arcane Barrage worth using only at 20 Arcane Salvo stacks". WH 6 dec Spellslinger #3: "Cast Arcane Barrage if you have 20 stacks of Arcane Salvo." | GEMETEN |
| W1 | OK | DB2 321507: 20% van de schade, ontploft aan het eind. WH 6 dec: Surge "granting 35% additional spell damage" 15 s; ToM "does nearly all of its damage after the duration". ME 5 dec: Surge 1.5 min, ToM 45 s, dus precies 2 keer. | GEMETEN (de "2 keer" is rekenwerk: AFGELEID uit 90/45) |
| W2 | OK | DB2 5143: "Requires Clearcasting"; 263725: -100% kosten. DB2 384452: "Each wave of Arcane Missiles increases the damage of Arcane Barrage". | GEMETEN |
| W3 | OK | DB2 1295923 (komt van Salvo uitgeven met Barrage), 1295924 (4 charges, raakt omstanders), 1295942 CumulativeAura 0. WH 6 dec: "it does not stack so you really want to spend it quickly". "One of your hardest hits": WH "incredibly strong", IV hoog in de lijst. | GEMETEN |
| W4 | OK (nuance) | DB2 44425: extra schade per charge, "Consumes all Arcane Charges". WH 6 dec: Salvo "consuming the stacks". Nuance: onder Arcane Soul gaat Salvo NIET op (DB2 451038), en Polished Focus (Spellslinger) geeft 3 stacks terug. Een beginner doet hierdoor niets fout. | GEMETEN |
| W5 | OK | DB2 153626: "Grants 1 Arcane Charge when cast and every time it deals damage." DB2 30451: schade per charge. WH 6 dec: charges komen van Blast, Orb, Pulse, ToM, Prismatic Bolt. | GEMETEN |
| WAOE | OK | DB2 153626 (charge per geraakte vijand), DB2 1241462 ("all enemies within ... yds", "Arcane Charges for each enemy struck"). "Much faster than Arcane Blast" is AFGELEID (Blast geeft 1 charge per cast). | GEMETEN + AFGELEID |
| TERMS | OK (nuance) | Max 4 charges, Blast/Barrage harder, Blast duurder: DB2 + WH 6 dec ("Arcane Charges also increase the mana cost of Blast and its damage"). Salvo per golf Missiles: DB2 384452. "Mostly" is AFGELEID: Expanded Mind geeft ook 2 stacks per Blast/Pulse, 1 per Orb, 4 per Prismatic Bolt (DB2 1243557). WH noemt Missiles wel als de bron van Salvo. "Spends both": zelfde Arcane Soul-nuance als W4. | GEMETEN + AFGELEID |

## De S2-vraag (expliciet)

**Geldt er nu een voorwaarde voor Arcane Missiles bij Clearcasting?** Ja. GEMETEN in alle drie de gidsen van na 18 aug 2026:

| Hero-boom | Voorwaarde | IV 30 nov | ME 5 dec | WH 6 dec |
|---|---|---|---|---|
| Sunfury (aanbevolen) | minder dan **12** Arcane Salvo stacks | "fewer than 12 Arcane Salvo stacks" | Sunfury #1 "less than 12 Arcane Salvo" | Sunfury #1 + Easy Mode #1 "less than 12 Arcane Salvo" |
| Spellslinger | minder dan **15** Arcane Salvo stacks | "fewer than 15 Arcane Salvo stacks" | Spellslinger #3 "less than 15 stacks" | Spellslinger #4 "less than 15 Arcane Salvo" |

Waarom (AFGELEID uit DB2): elke golf Missiles geeft een Salvo-stack (384452), en Salvo stopt bij 20/25 (1242974 + 1260616).
Boven de grens zou Missiles stacks verspillen of Barrage nodeloos uitstellen. Clearcasting stapelt maar tot 1 (263725), en Barrage verbruikt hem niet. Je bewaart hem dus tot na de Barrage.

**Is het een fout dat S4 de uitzondering pas later noemt?** Ja, om drie redenen:
1. De kaart is een lijst van boven naar beneden. Een Sunfury-speler met Clearcasting en 12-24 Salvo komt eerst bij S2 en drukt Missiles. Alle drie de gidsen zeggen daar: eerst Barrage. S4 zegt zelf "press it first and spend Clearcasting after". Daarmee spreekt de kaart zichzelf tegen.
2. Bij Spellslinger met Clearcasting en 15-19 Salvo noemt de kaart nergens een uitzondering. De speler drukt Missiles. De gidsen zeggen: bewaar Clearcasting, en speel Prismatic Bolt / Orb / Blast tot 20.
3. Bij een volle Salvo (20 of 25) mét Clearcasting wint S2 van S4. Missiles verspilt dan stacks. Barrage hoort eerst (IV #3/#10, WH Spellslinger #3, Sunfury #4/#5).

**Voorgestelde zin S2:**
`PLAYCARD_62_S2 = "Clearcasting lit up and fewer than 12 Arcane Salvo stacks (15 with Spellslinger)? {SPELL:5143}: it is free.",`

**quizAnswer:** hoeft niet mee. De laatste {SPELL} blijft 5143, en die is goed. S4 kan blijven zoals hij is: na de fix sluit hij er logisch op aan.

## Gaten (geen fout)

- Prismatic Bolt en het 4-set (Cumulative Power: Sunfury 8 stacks, Spellslinger 6) staat niet op de kaart. IV, ME en WH noemen het wel.
- Spellslinger: Barrage direct na Arcane Surge (ME #2 "or just cast Surge").
- AoE: Barrage bij 12+ Salvo met Orb of Pulse klaar (WH Sunfury #6 bij 5+ doelen; IV; ME).
- HERO1: bij het begin van Arcane Soul gaat Missiles (<12 Salvo) nog vóór Barrage (WH/ME Sunfury #1 boven #2). De gefixte S2 dekt dat al.

## A vs B

Ronde A (`RONDE_A_62_ARCANE_MAGE.md`) heb ik pas gelezen nadat alles hierboven af was.

| Sleutel | A | B | Verschil en reden |
|---|---|---|---|
| IDEA | OK | OK | Gelijk. A noemt een gat dat B niet noemt: volgens ME staat Prismatic Bolt nu centraal. Dat is geen fout. |
| S1 | OK | OK | Gelijk. |
| S2 | TWIJFEL | **FOUT** | **Oneens over het oordeel.** A schrijft zelf: "Wie de kaart van boven naar beneden volgt, drukt bij Sunfury dus soms eerst Missiles in plaats van Barrage." Dat is precies de definitie van FOUT in deze ronde. Er is ook een derde geval dat A niet noemt: bij volle Salvo (20/25) met Clearcasting wint S2 van S4. Zie hieronder voor de zin. |
| S3 | OK | OK | Gelijk. Beide noemen het 4-set-gat (Cumulative Power). |
| S4 | OK | OK | Gelijk. |
| S5 | OK | OK | Gelijk. Beide noemen de Sunfury-nuance "less than 3 Arcane Charges" (WH). |
| AOE | OK | OK | Gelijk. Beide noemen als gat: Barrage bij 12+ Salvo met Orb/Pulse klaar. |
| MISTAKE | OK | OK | Gelijk. |
| HERO1 | OK | OK | Gelijk. B heeft ook DB2 448658 + 449619 (Phoenix leeft zolang Surge duurt, daarna Arcane Soul). |
| HERO2 | OK | OK | Gelijk. |
| W1 | OK | OK | Gelijk. |
| W2 | OK | OK | Gelijk. Zelfde DB2-bewijs voor "free": -100% kosten, classmask 2048. |
| W3 | OK | OK | Gelijk. Voor "cannot stack" gebruikt A alleen WH. B heeft daarnaast DB2 1295942 met CumulativeAura 0. |
| W4 | OK (gat: Arcane Soul) | OK (nuance) | Gelijk. B noemt ook dat Polished Focus stacks teruggeeft. |
| W5 | OK | OK | Gelijk. |
| WAOE | OK | OK | Gelijk. Beide noemen "much faster" AFGELEID. |
| TERMS | OK | OK (nuance) | Gelijk. Beide noemen "mostly" AFGELEID. B geeft de Expanded Mind-getallen uit DB2 1243557. |
| quizAnswer | ongewijzigd | ongewijzigd | Gelijk. |

**Waar B het oneens is met A over de S2-zin:**
- A stelt voor: `"Clearcasting lit up and fewer than 12 Arcane Salvo stacks? {SPELL:5143}: it is free."`
  B stelt voor: dezelfde zin met "(15 with Spellslinger)" erbij.
- A noemt de 15 voor Spellslinger AFGELEID, omdat A in Icy Veins geen labels per hero-boom zag. Maar de koppeling staat letterlijk in twee andere gidsen. ME (5 dec) noemt "less than 15 stacks" in de Spellslinger-lijst (#3). WH (6 dec) noemt "less than 15 Arcane Salvo" in de Spellslinger-lijst (#4). Dus GEMETEN.
- A zegt dat een Spellslinger met A's zin bij 12-14 stacks "iets te vroeg Barrage" drukt. Volgens de kaart gebeurt dat niet (AFGELEID uit de volgorde). S2 geldt dan niet. S4 vraagt bij Spellslinger 20 stacks. Hij speelt dus Blast of Orb en houdt Clearcasting vast, terwijl de gidsen onder 15 juist Missiles willen. Dat is een klein verlies, en de toevoeging "(15 with Spellslinger)" voorkomt het.
- Beide zinnen lossen het Sunfury-probleem en het volle-Salvo-geval op. Over quizAnswer zijn A en B het eens: niets veranderen.

**Bronverschil:** A gebruikte nether-tooltips en de standaard-build van wago, zonder build-nummer. B gebruikte DB2 via de voordeur (build 12.1.7.71423). De teksten en getallen spreken elkaar nergens tegen.
