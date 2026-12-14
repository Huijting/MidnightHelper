# Ronde A — speelkaart 102 Balance Druid (12.1.7)

Nagekeken op 14 dec 2026. Alleen gelezen: geen code, geen locales veranderd.
`tools/_probe.py` niet gebruikt (opdracht). DB2 komt uit de cache-CSV's.
`docs/WHY_DRUID_2026-10-11.md` niet gelezen: mijn regels verbieden lezen onder `docs/`.

## Uitslag

17 sleutels: **10 OK, 5 TWIJFEL, 2 FOUT.**

- **OK (10):** S1, S4, S5, AOE, MISTAKE, HERO1, HERO2, W4, W5, WAOE.
- **TWIJFEL (5):** IDEA, S2, S3, W2, W3.
- **FOUT (2):** W1, TERMS.

**Hoofdpunt (GEMETEN).** `{SPELL:1233346}` heet in DB2 **"Solar Eclipse"**. De kaart gebruikt het als het
algemene woord "Eclipse". Dat staat in IDEA, S3, HERO2, W1, W2 (2x), W3 en TERMS.
- Elune's Chosen-spelers komen alleen in Lunar Eclipse (Lunar Calling 429523, DB2). Wowhead raadt Elune's
  Chosen aan voor raid én M+. Voor hen klopt "Solar Eclipse" niet.
- W1 wordt dan: "turns on both kinds of Solar Eclipse". TERMS wordt: "Solar Eclipse is a button ... after
  Wrath it becomes Solar Eclipse". Dat is gewoon fout.
- **Voorstel:** gebruik `{SPELL:1239669}` = "Eclipse" (DB2, alle 8 talen aanwezig: Finsternis, Éclipse,
  Eclipse, Eclissi, Затмение). De tooltip legt beide standen uit. Gebruik `{SPELL:1233346}` / `{SPELL:1233272}`
  alleen waar je echt Solar of Lunar bedoelt.
- De opmerking in `Modules/PlayCards.lua` (regel 170) zegt al: *"S3 now names Eclipse as {SPELL:1239669}"*.
  Maar de enUS-tekst van S3 gebruikt 1233346. Code-opmerking en tekst lopen dus uit elkaar (GEMETEN).
- **Let op:** 1239669 is de talent-spell, niet de knop op de balk. Hoe `C_Spell.GetSpellName(1239669)` en
  `ns.PlayCardKnowsSpell(1239669)` zich in de client gedragen: **NIET GEMETEN**. Laat ronde B of de
  bouwchat dit in-game nameten.
- Dezelfde 1233346 staat in **alle** talen (de, fr, es, pt, it, nl, ru; GEMETEN met grep). De wissel moet
  dus in elke taal gebeuren.

**Bijzaak (GEMETEN).** De `source`-regel van kaart 102 heeft oude datums: "Icy Veins 12 Oct · Method 16 Oct ·
Wowhead 13 Oct 2026". Voorstel: "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026". `why.stampOnly =
"2026-12-14"` zegt dat de kaart opnieuw nagekeken moet worden. Dat is dit rapport.

## Bronnen

| Bron | Datum | Wat |
|---|---|---|
| Icy Veins, Balance Druid rotatie (Bora) | "Last Updated: Nov 30, 2026", "Reviewed for Patch 12.1.7" | prioriteit, AoE, Elune's Chosen, Keeper of the Grove |
| Method, Balance Druid playstyle-and-rotation (Gamz) | "Patch 12.1.7, Last Updated: 2nd Dec, 2026" | prioriteit per hero-boom, aantal doelen, cooldowns |
| Wowhead, Balance Druid rotation guide (chickenxd) | "Updated: 2026/10/13" (Season 2, **niet** bijgewerkt na 12.1.7) | Eclipse-gebruik, AoE, EC voor raid en M+ |
| DB2 cache (wago.tools) | build 12.1.7.71423 | SpellName (8 talen), Spell, SpellEffect, SpellMisc, TraitNode*, SpecializationSpells |
| nether.wowhead.com tooltips | opgehaald 14 dec 2026 | 1233346, 1239669, 190984, 78674 |

## Spell-ids

Alle namen GEMETEN in DB2 SpellName 12.1.7.71423 (enUS).

| Id | Naam | Extra (GEMETEN, bron) |
|---|---|---|
| 8921 | Moonfire | SchoolMask 64 = Arcane (SpellMisc) |
| 93402 | Sunfire | SchoolMask 8 = Nature (SpellMisc) |
| 78674 | Starsurge | SchoolMask 72 = Arcane+Nature (SpellMisc); tooltip: Talent, 40 Astral Power, Instant |
| 190984 | Wrath | SchoolMask 8 = Nature; tooltip 1.5 sec cast, geen cooldown-regel; SpellEffect 280099 = Effect 30 (Energize), MiscValue 8 |
| 191034 | Starfall | Astral damage (beschrijving) |
| 194153 | Starfire | SchoolMask 64 = Arcane; raakt ook vijanden naast het doel (beschrijving) |
| 194223 | Celestial Alignment | "maintaining both Eclipses and granting haste" (beschrijving) |
| 102560 | Incarnation: Chosen of Elune | geeft beide Eclipses (beschrijving) |
| 202770 | Fury of Elune | — |
| 205636 | Force of Nature | — |
| 1239669 | Eclipse | talent; tooltip legt Solar en Lunar uit, 15 sec, 32 sec cooldown (29 met 1240188) |
| 1233346 | Solar Eclipse | tooltip: Instant, 32 sec cooldown, 15 sec, Nature +15%, Wrath +40% |
| 1233272 | Lunar Eclipse | beschrijving: Arcane +15%, Starfire +40%; geen terugwissel met 429523 |
| 1240906 | Improved Eclipse | 2 charges (tooltip 1233346) |
| 1240188 | Sculpt the Stars | cooldown 29 sec (tooltip 1233346) |
| 429523 | Lunar Calling | "Wrath no longer changes your Eclipse ability's mode to Solar Eclipse." |
| 202342 | Shooting Stars | DoT-ticks kunnen een vallende ster geven met Astral Power; talent in boom 793 |
| 428544 | Treants of the Moon | treants casten Moonfire op vijanden in de buurt, om de zoveel sec |
| 1261564 | Ascendant Eclipses | volgende Wrath/Starfire instant; eerste 3 Starsurges/Starfalls per Eclipse doen meer schade |
| 231050 | Improved Sunfire | Sunfire-DoT raakt alle vijanden binnen X yards. Waar het vandaan komt (basis of talent): NIET GEMETEN |

Wrath vult Astral Power: Effect 30 met MiscValue 8 is GEMETEN. Dat 8 = LunarPower (Astral Power) in
`Enum.PowerType` is AFGELEID. De hoeveelheid staat op 0 in DB2: NIET GEMETEN.

## Per sleutel

### IDEA — TWIJFEL
Nu: "Build Astral Power with your spells, then spend it on star spells while {SPELL:1233346} is up."
- Wordt: "... while Solar Eclipse is up" (GEMETEN naam). Klopt voor Keeper of the Grove op 1 tot 3 doelen
  (Method). Klopt niet voor Elune's Chosen: die zit altijd in Lunar (Method, Icy, 429523 DB2).
- Inhoud (AP opbouwen, in Eclipse uitgeven): OK. Method stap 7 en Wowhead: ga Eclipse in met genoeg AP.
- **Voorstel:** "Build Astral Power with your spells, then spend it on star spells while {SPELL:1239669} is up."
- Geen quiz-stap.

### S1 — OK
"Your big moment: {SPELL:194223} (or {SPELL:102560}). Stack your other cooldowns and trinkets with it."
- Icy, Method en Wowhead: cooldowns en trinkets samen met CA/Incarnation (GEMETEN).
- Quiz: laatste {SPELL} is 102560, maar `quizAnswer[1] = 194223` zet het goed. OK.
- Of `PlayCardKnowsSpell(194223)` waar is als iemand Incarnation koos: NIET GEMETEN. Is het onwaar, dan
  valt de vraag weg. Dat geeft geen fout antwoord (AFGELEID uit PlayCards.lua).

### S2 — TWIJFEL (laat een beginner verkeerd wachten)
Nu: "Keep {SPELL:8921} and {SPELL:93402} on the target. Renew them before Eclipse, not during it."
- Voor: Icy (DoTs zetten vóór CA/Inc) en Wowhead ("avoid using globals on these inside of your biggest
  cooldown windows") (GEMETEN).
- Tegen: Wowhead zegt ook dat je ze in Eclipse wél zet "if it's not currently active on the target".
  Method zet Moonfire en Sunfire op plek 1 en 2 en ververst bij minder dan 30% duur (GEMETEN).
- "not during it" is te streng. Een beginner laat een gevallen DoT dan 15 sec liggen (AFGELEID).
- **Voorstel:** "Keep {SPELL:8921} and {SPELL:93402} on the target. Renew them just before Eclipse; inside it, only if one fell off."
- Quiz: antwoord blijft 93402 (laatste {SPELL}). Geen wijziging.

### S3 — TWIJFEL (naam)
Nu: "Press {SPELL:1233346} when you have Astral Power saved up. Don't let its charges sit full."
- Inhoud OK. Method: "Enter Solar Eclipse if you are at 2 charges, or ... enough resources". Wowhead:
  "Use Eclipse if you are currently sitting at two charges" en "enough Astral Power for at least two casts of
  Starsurge". Icy: "avoid capping Eclipse charges" (GEMETEN).
- 2 charges alleen met Improved Eclipse 1240906 (tooltip GEMETEN). Dat de gidsen dat talent nemen staat in
  Method en Wowhead ("2 charges", "two charges") (GEMETEN).
- Naam: rendert "Press Solar Eclipse". Voor Elune's Chosen fout.
- **Voorstel:** "Press {SPELL:1239669} when you have Astral Power saved up. Don't let its charges sit full."
- Quiz: het antwoord wordt dan vanzelf 1239669 (laatste {SPELL}). `quizAnswer` hoeft niet.
  Zet **geen** `quizAnswer[3] = 1233346`: dan wordt "Solar Eclipse" weggelaten maar staat "Eclipse" nog in
  de zin, en dan ziet de speler het antwoord (AFGELEID uit PlayCards.lua 566-679).
- Of `PlayCardKnowsSpell(1239669)` waar is: NIET GEMETEN. Nameten in-game.

### S4 — OK
"Spend Astral Power on {SPELL:78674} before the bar is full."
- Icy: nooit AP cappen. Method: Starsurge is de hoofd-spender op 1 doel (GEMETEN). Quiz 78674 OK.

### S5 — OK
"Nothing else to do? {SPELL:190984}."
- Method en Wowhead: Wrath is de filler (Keeper of the Grove, tot en met 3 doelen) (GEMETEN). Voor Elune's
  Chosen zegt HERO1 Starfire. Quiz 190984 OK.

### AOE — OK (met noot)
"Spread {SPELL:8921} first, {SPELL:93402} once they are grouped. From 2 enemies: {SPELL:191034} instead of {SPELL:78674}. From 4 enemies (always with Elune's Chosen): {SPELL:194153} instead of {SPELL:190984}."
- Moonfire verspreid, Sunfire als ze bij elkaar staan: Icy, Wowhead (GEMETEN).
- Starfall vanaf 2: Wowhead (EC: "Cast Starfall on 2 or more targets"), Method (EC en KotG in M+) (GEMETEN).
- Starfire/Lunar vanaf 4, altijd met EC: Method en Wowhead (GEMETEN).
- Noot: Icy wijkt af. Daar Lunar vanaf 3 doelen, en Starfall altijd op 3 (op 2 met Meteorites/Starweaver).
  Twee van de drie gidsen geven 2 en 4. Daarom OK.
- Quiz: `quizAnswer.AOE = 191034` OK.

### MISTAKE — OK
"Letting Astral Power fill up. Spend it before the bar is full, even outside Eclipse."
- Icy: niet cappen, ook buiten Eclipse (GEMETEN).

### HERO1 — OK (met noot)
"Elune's Chosen: you can only enter Lunar Eclipse. Fill with {SPELL:194153}. If you took {SPELL:202770}, press it inside Eclipse, as soon as it is ready."
- Alleen Lunar: Lunar Calling 429523 (DB2) en Method "enter Lunar Eclipse for every situation" (GEMETEN).
- Starfire als filler: Icy, Method (GEMETEN).
- Fury of Elune in Eclipse zodra klaar: Icy letterlijk (GEMETEN). Wowhead: "on cooldown or hold slightly to line
  up with Lunar Eclipse or Incarnation" (GEMETEN). Met 2 charges en 29 tot 32 sec cooldown is het wachten kort
  (AFGELEID). Geen schadelijk wachten.
- Dat 429523 in de Elune's Chosen-boom zit: niet zelf in TraitTree nagemeten; Icy en Method zeggen het.

### HERO2 — OK (met noot)
"Keeper of the Grove: {SPELL:205636} right before {SPELL:1233346} or {SPELL:194223}. With the Treants of the Moon talent, your treants also cast {SPELL:8921} on nearby enemies every few seconds."
- Force of Nature vóór Eclipse of CA: Icy, Method (stap 3), Wowhead (GEMETEN).
- Hier is "Solar Eclipse" juist goed: Keeper of the Grove zit tot en met 3 doelen in Solar (Method, GEMETEN).
  Bij 4+ doelen is het Lunar. Klein punt.
- Treants of the Moon 428544: beschrijving GEMETEN (DB2). In welke hero-boom het zit: NIET GEMETEN.
- Noot: wie de rest naar 1239669 zet, kan hier ook 1239669 nemen voor gelijkheid. Hoeft niet.

### W1 — FOUT
Nu: "{SPELL:194223} turns on both kinds of {SPELL:1233346} at once and makes you cast faster. ..."
- Rendert "turns on both kinds of Solar Eclipse". Dat klopt niet: er is maar één soort Solar Eclipse.
- CA geeft beide Eclipses en haste: DB2-beschrijving 194223 (GEMETEN).
- **Voorstel:** "{SPELL:194223} turns on {SPELL:1233346} and {SPELL:1233272} at once and makes you cast faster. Everything you press in that time hits harder, so save your other cooldowns and trinkets for it."
- Geen quiz-stap.

### W2 — TWIJFEL (naam + zelfde punt als S2)
Nu: "{SPELL:8921} and {SPELL:93402} keep burning on their own, and their ticks can drop a falling star that gives Astral Power. Put them on before {SPELL:1233346}: each Eclipse still boosts one of them, and inside {SPELL:1233346} every cast should be a big hit."
- Vallende ster: Shooting Stars 202342 (DB2 GEMETEN, talent in de boom). Of de gidsen het nemen: NIET GEMETEN.
- "each Eclipse still boosts one of them": Moonfire is Arcane (64), Sunfire is Nature (8) (SpellMisc GEMETEN).
  Solar geeft Nature +15%, Lunar Arcane +15% (tooltip 1239669 GEMETEN). Klopt.
- Naam: rendert twee keer "Solar Eclipse". Voor Elune's Chosen fout.
- **Voorstel:** "{SPELL:8921} and {SPELL:93402} keep burning on their own, and their ticks can drop a falling star that gives Astral Power. Put them on just before {SPELL:1239669}: each Eclipse still boosts one of them, and inside it every cast should be a big hit."

### W3 — TWIJFEL (naam)
Nu: "{SPELL:1233346} makes your spells hit harder for a short while, {SPELL:78674} too, so bring saved-up Astral Power and spend it inside. With both charges full, no new charge can grow, so that waiting is wasted."
- Starsurge is Arcane+Nature (72, GEMETEN), dus beide Eclipses versterken het (AFGELEID).
- Ascendant Eclipses 1261564: eerste 3 Starsurges per Eclipse sterker (GEMETEN). Dat is waarom je AP spaart.
- 2 charges met 1240906 (GEMETEN). "Volle charges = geen nieuwe" is hoe charges werken (AFGELEID).
- **Voorstel:** "{SPELL:1239669} makes your spells hit harder for a short while, {SPELL:78674} too, so bring saved-up Astral Power and spend it inside. With both charges full, no new charge can grow, so that waiting is wasted."

### W4 — OK
"{SPELL:78674} turns Astral Power into one of your biggest hits. The bar stops at full, ...; it is also instant, so it is your hit-while-moving button."
- Instant: tooltip GEMETEN. Starsurge/Starfall bij lopen: Method en Wowhead (GEMETEN).

### W5 — OK
"{SPELL:190984} has no cooldown, so it fills every gap and fills your Astral Power bar. Inside Solar Eclipse it hits a lot harder."
- Geen cooldown-regel, 1.5 sec cast: tooltip GEMETEN (positieve controle: 1233346 toont wél 32 sec).
- Vult AP: Energize-effect GEMETEN, power type 8 AFGELEID (zie Spell-ids).
- Solar: Wrath +40%, Nature +15% (tooltip GEMETEN). "Solar Eclipse" staat hier als gewone tekst en klopt.

### WAOE — OK
"{SPELL:93402} burns every enemy near your target at once, so wait until they stand together; {SPELL:8921} you put on them one by one. {SPELL:191034} rains stars on everything around you, and {SPELL:194153} also hits the enemies next to your target."
- Sunfire raakt alle vijanden in de buurt via Improved Sunfire 231050 (beschrijving GEMETEN; of het basis is:
  NIET GEMETEN). Icy, Method en Wowhead zeggen allemaal Sunfire als ze bij elkaar staan (GEMETEN).
- Starfire raakt ook vijanden naast het doel (beschrijving GEMETEN).
- "wait until they stand together" is voor Sunfire, en de gidsen zeggen hetzelfde. Geen slecht wachten.

### TERMS — FOUT
Nu: "Astral Power is the bar your casts fill and {SPELL:78674} and {SPELL:191034} spend. {SPELL:1233346} is a button that powers you up for a while: after {SPELL:190984} it becomes Solar Eclipse (...), after {SPELL:194153} Lunar Eclipse (...), and {SPELL:78674} and {SPELL:191034} get the boost in both."
- Rendert "Solar Eclipse is a button ... after Wrath it becomes Solar Eclipse". Dat is fout.
- Wissel na Wrath/Starfire: DB2-beschrijving 1233346/1233272 (GEMETEN). Nature/Wrath en Arcane/Starfire:
  tooltip 1239669 (GEMETEN). Starsurge/Starfall krijgen beide: Astral = Arcane+Nature (AFGELEID uit SchoolMask).
- **Voorstel:** "Astral Power is the bar your casts fill and {SPELL:78674} and {SPELL:191034} spend. {SPELL:1239669} is a button that powers you up for a while: after {SPELL:190984} it becomes {SPELL:1233346} (Nature spells and {SPELL:190984} hit harder), after {SPELL:194153} {SPELL:1233272} (Arcane spells and {SPELL:194153} hit harder), and {SPELL:78674} and {SPELL:191034} get the boost in both."
- Voordeel: elke taal krijgt dan de clientnaam van Solar/Lunar Eclipse vanzelf. Nu staan ze als losse
  woorden in de vertalingen.
- Geen quiz-stap.

## Niet gemeten (samen)

- Hoe 1239669 in de client rendert, en of `PlayCardKnowsSpell(1239669)` waar is (S3-quiz).
- Of `PlayCardKnowsSpell(194223)` waar is met Incarnation gekozen (S1-quiz).
- De hoeveelheid Astral Power van Wrath (DB2 basis 0).
- Waar Improved Sunfire 231050 vandaan komt (niet in SpecializationSpells of TraitDefinition; positieve
  controle 197911 wel gevonden).
- In welke hero-boom 428544 en 429523 zitten (alleen via gidsen).
- Of de gidsen Shooting Stars 202342 in hun build nemen.
- Rest van de Wowhead-pagina na de AoE-delen niet gelezen.
