# Ronde B — speelkaart 102 Balance Druid (12.1.7)

Nagekeken op 14 dec 2026. Alleen gelezen: geen code, geen locales veranderd, geen git.
`tools/_probe.py` niet gebruikt (opdracht). DB2 komt rechtstreeks uit de cache-CSV's.
Eerst mijn eigen oordeel gemaakt. Pas daarna `RONDE_A_102_BALANCE_DRUID.md` gelezen.
`docs/WHY_DRUID_2026-10-11.md` niet gelezen (mocht, was niet nodig).

## Uitslag

17 sleutels: **9 OK, 2 TWIJFEL, 6 FOUT.**

- **OK (9):** S1, S4, S5, AOE, MISTAKE, HERO1, W4, W5, WAOE.
- **TWIJFEL (2):** S2, HERO2.
- **FOUT (6):** IDEA, S3, W1, W2, W3, TERMS.

**Hoofdpunt (GEMETEN).** `{SPELL:1233346}` heet in DB2 **"Solar Eclipse"**. De kaart gebruikt het als het
gewone woord "Eclipse". De speler ziet dus overal "Solar Eclipse".
- Elune's Chosen komt alleen in Lunar Eclipse. Voor die spelers is "Solar Eclipse" dus fout.
- Keeper of the Grove zit vanaf 4 doelen ook in Lunar Eclipse (Method, GEMETEN).
- Daarom noem ik het FOUT, en geen TWIJFEL. A noemt IDEA, S3, W2 en W3 TWIJFEL. De oplossing is wel dezelfde.

**Oplossing:** gebruik `{SPELL:1239669}`. Die heet "Eclipse" (GEMETEN). Gebruik 1233346 en 1233272 alleen
waar je echt Solar of Lunar bedoelt.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Balance Druid rotatie | "Updated: Nov 30, 2026" (12.1.7) | DoTs opnieuw zetten vóór CA/Inc; Force of Nature vóór Eclipse of CA; AP niet laten vollopen |
| Method, Balance Druid playstyle-and-rotation | 2 dec 2026 (12.1.7) | DoTs verversen bij minder dan 30% duur; Solar tot en met 3 doelen, Lunar vanaf 4 |
| Wowhead, Balance rotation guide | 13 okt 2026 (Season 2, nog niet bijgewerkt voor 12.1.7) | in Eclipse DoT alleen als hij er niet op staat; Eclipse direct na Force of Nature |
| DB2 cache wago.tools | build 12.1.7.71423 (SkillLineAbility: 71087) | Spell, SpellName, SpellMisc, SpellEffect, TraitDefinition, SpecializationSpells |
| nether.wowhead.com tooltips | opgehaald 14 dec 2026 | 1233346, 1239669 |

## Wat ik zelf gemeten heb (DB2 12.1.7.71423)

| Id | Naam | Gemeten |
|---|---|---|
| 1239669 | Eclipse | Passief talent (SpellMisc Attributes_0 = 64). TraitDefinition 114863. Icoon 236152. |
| 1233346 | Solar Eclipse | Knop, niet passief (Attributes_0 = 0). Icoon 236152. Tekst: "Casting Starfire changes this to Lunar Eclipse." |
| 1233272 | Lunar Eclipse | Icoon 236151. Tekst: "$?a429523[][Casting Wrath changes this to Solar Eclipse.]" Met Lunar Calling 429523 valt de terugwissel weg. |
| 48517 | (Solar-aura) | "Nature spells deal $w1% additional damage ... Wrath's damage is increased" |
| 48518 | (Lunar-aura) | "Arcane spells deal $w1% additional damage ... Starfire's damage is increased" |
| 194223 | Celestial Alignment | "maintaining both Eclipses and granting $s1% haste" |
| 202342 | Shooting Stars | DoT-ticks kunnen een vallende ster geven die Astral Power geeft |
| 1240906 | Improved Eclipse | "Lunar Eclipse and Solar Eclipse have one additional charge." |

SchoolMask (SpellMisc, GEMETEN): Moonfire 8921 = 64 (Arcane). Sunfire 93402 = 8 (Nature).
Wrath 190984 = 8. Starfire 194153 = 64. Starsurge 78674 en Starfall 191034 = 72 (Arcane + Nature).

- 1239669 en 1233346 hebben **hetzelfde icoon** (236152, GEMETEN). Het stap-icoon van S3 blijft dus gelijk.
- Hoe de knop 1233346 aan de speler gegeven wordt, zie ik niet in DB2. Hij staat niet in SpecializationSpells,
  SkillLineAbility of TraitDefinition. Een lege zoekactie bewijst niets.
- 1233346 staat in 7 enUS-sleutels, 7 nlNL, 7 ruRU en 35 in Translations2026.lua (5 talen × 7).
  esMX heeft 1 regel (GEMETEN met grep). De wissel moet dus in **elke taal** gebeuren.

## Per sleutel (mijn eigen oordeel, vóór ronde A)

### IDEA — FOUT
Nu: "... spend it on star spells while {SPELL:1233346} is up."
- De speler ziet "while Solar Eclipse is up". Fout voor Elune's Chosen (alleen Lunar). Ook fout voor
  Keeper of the Grove vanaf 4 doelen (Method, GEMETEN).
- De inhoud klopt: eerst AP opbouwen, dan in Eclipse uitgeven. Wowhead: Eclipse gebruiken "with enough
  Astral Power for at least two casts of Starsurge" (GEMETEN).
- **Voorstel:** "Build Astral Power with your spells, then spend it on star spells while {SPELL:1239669} is up."
- Geen quiz-stap. quizAnswer: niets veranderen.

### S1 — OK
- Alle drie gidsen: cooldowns en trinkets samen met CA/Incarnation (GEMETEN).
- `quizAnswer[1] = 194223` is goed. Zonder die regel zou 102560 het antwoord zijn.

### S2 — TWIJFEL
Nu: "Keep {SPELL:8921} and {SPELL:93402} on the target. Renew them before Eclipse, not during it."
- Icy (30 nov): "recast before entering Celestial Alignment/ Incarnation" (GEMETEN).
- Method (2 dec): "Only refresh them during movement or when they have less than 30% duration left" (GEMETEN).
- Wowhead (13 okt): in Eclipse "Refresh Moonfire if it's not currently active on the target" (GEMETEN).
- "not during it" is te streng. Valt een DoT weg in Eclipse, dan zet je hem wél terug (AFGELEID uit de
  gidsen). Een beginner laat hem nu liggen.
- **Voorstel:** "Keep {SPELL:8921} and {SPELL:93402} on the target. Renew them just before Eclipse; inside it, only if one fell off."
- Quiz: het antwoord blijft 93402 (laatste {SPELL}). Het woord "Sunfire" staat niet als losse tekst in de zin.
  quizAnswer: niets veranderen.

### S3 — FOUT
Nu: "Press {SPELL:1233346} when you have Astral Power saved up. Don't let its charges sit full."
- De speler ziet "Press Solar Eclipse". Een Elune's Chosen-speler heeft dan "Lunar Eclipse" op zijn knop.
- De inhoud klopt: Eclipse met opgespaarde AP, en de charges niet vol laten staan (Wowhead, Method, GEMETEN).
- **Voorstel:** "Press {SPELL:1239669} when you have Astral Power saved up. Don't let its charges sit full."
- Quiz: het antwoord wordt vanzelf 1239669, want het is de enige {SPELL} in S3. quizAnswer: niets veranderen.
  Het woord "Eclipse" staat daarna nergens anders als losse tekst in S3, dus het antwoord lekt niet (AFGELEID).
- De opmerking in `Modules/PlayCards.lua` regel 170 zegt al dat S3 1239669 gebruikt. De tekst doet dat nog
  niet. Na deze wissel klopt de opmerking weer (GEMETEN).

### S4 — OK
- Icy: nooit AP laten vollopen. Method: Starsurge is de spender op 1 doel (GEMETEN).

### S5 — OK
- Method en Wowhead: Wrath is de filler (GEMETEN). Voor Elune's Chosen zegt HERO1 Starfire.

### AOE — OK (met noot)
- Moonfire eerst verspreiden, Sunfire als ze bij elkaar staan: Icy, Wowhead (GEMETEN).
- Starfall vanaf 2 en Starfire vanaf 4: Method en Wowhead (GEMETEN). Method: "Enter Solar Eclipse and cast
  Wrath as your filler up to and including 3 targets, and enter Lunar Eclipse ... on 4 or more targets."
- Noot: Icy zegt 3 doelen. Twee van de drie gidsen zeggen 4. Ik laat 4 staan.
- `quizAnswer.AOE = 191034` is goed.

### MISTAKE — OK
- Icy: AP niet laten vollopen, ook buiten Eclipse (GEMETEN).

### HERO1 — OK
- Alleen Lunar: DB2-tekst van 1233272 met 429523 (GEMETEN). Starfire als filler: Icy, Method (GEMETEN).
- Fury of Elune in Eclipse zodra klaar: Icy (GEMETEN).

### HERO2 — TWIJFEL (klein)
Nu: "Keeper of the Grove: {SPELL:205636} right before {SPELL:1233346} or {SPELL:194223}. ..."
- Force of Nature vóór Eclipse of CA klopt. Icy: "Cast Force of Nature before entering Eclipse or casting
  Celestial Alignment" en "pair Force of Nature with your next Eclipse". Wowhead: "Use Eclipse with the next
  GCD after casting Force of Nature" (GEMETEN).
- Maar Icy zegt "Eclipse", niet "Solar Eclipse". En Keeper of the Grove gaat vanaf 4 doelen in Lunar (Method,
  GEMETEN). "Solar Eclipse" is dus alleen op 1 tot 3 doelen goed.
- Treants of the Moon-deel: klopt met DB2 428544 (GEMETEN).
- **Voorstel:** "Keeper of the Grove: {SPELL:205636} right before {SPELL:1239669} or {SPELL:194223}. With the Treants of the Moon talent, your treants also cast {SPELL:8921} on nearby enemies every few seconds."
- Geen quiz-stap.

### W1 — FOUT
- De speler ziet "turns on both kinds of Solar Eclipse". Er is maar één soort Solar Eclipse.
- CA geeft beide Eclipses en haste: DB2 194223 (GEMETEN).
- **Voorstel (gelijk aan A):** "{SPELL:194223} turns on {SPELL:1233346} and {SPELL:1233272} at once and makes you cast faster. Everything you press in that time hits harder, so save your other cooldowns and trinkets for it."

### W2 — FOUT
- De speler ziet twee keer "Solar Eclipse". Fout voor Elune's Chosen.
- "each Eclipse still boosts one of them" klopt: Moonfire is Arcane, Sunfire is Nature (SchoolMask GEMETEN).
  Solar geeft Nature meer schade, Lunar geeft Arcane meer schade (DB2 48517/48518, GEMETEN).
- Vallende ster: Shooting Stars 202342 (DB2, GEMETEN).
- **Voorstel (gelijk aan A):** "{SPELL:8921} and {SPELL:93402} keep burning on their own, and their ticks can drop a falling star that gives Astral Power. Put them on just before {SPELL:1239669}: each Eclipse still boosts one of them, and inside it every cast should be a big hit."

### W3 — FOUT
- De speler ziet "Solar Eclipse makes your spells hit harder". Solar doet dat alleen voor Nature-spells.
- Starsurge is Arcane + Nature (72), dus beide Eclipses versterken het (AFGELEID uit SchoolMask + DB2-tekst).
- "both charges": 2 charges met Improved Eclipse 1240906 (GEMETEN). De gidsen spreken van 2 charges (GEMETEN).
- **Voorstel:** "{SPELL:1239669} makes your spells hit harder for a short while, {SPELL:78674} too, so bring saved-up Astral Power and spend it inside. With both charges full, no new charge can grow, so that waiting is wasted."

### W4 — OK
- Instant en hoofd-spender: tooltip en gidsen (GEMETEN).

### W5 — OK
- "Inside Solar Eclipse it hits a lot harder" staat hier als gewone tekst en klopt (DB2 48517: Wrath doet meer
  schade, GEMETEN).

### WAOE — OK
- Sunfire als ze bij elkaar staan, Moonfire één voor één: Icy, Wowhead (GEMETEN).

### TERMS — FOUT
- De speler ziet "Solar Eclipse is a button ... after Wrath it becomes Solar Eclipse". Dat is onzin.
- De wissel klopt wel: na Wrath wordt de knop Solar, na Starfire Lunar (DB2-tekst 1233272 en 1233346, GEMETEN).
- **Voorstel (gelijk aan A):** "Astral Power is the bar your casts fill and {SPELL:78674} and {SPELL:191034} spend. {SPELL:1239669} is a button that powers you up for a while: after {SPELL:190984} it becomes {SPELL:1233346} (Nature spells and {SPELL:190984} hit harder), after {SPELL:194153} {SPELL:1233272} (Arcane spells and {SPELL:194153} hit harder), and {SPELL:78674} and {SPELL:191034} get the boost in both."
- Voordeel: elke taal krijgt de clientnaam van Solar en Lunar Eclipse vanzelf.

## Knopvolgorde (gevraagd)

S1 CA, S2 DoTs, S3 Eclipse, S4 Starsurge, S5 Wrath. Dat past bij de gidsen. Wowhead buiten Eclipse:
eerst DoTs, dan Eclipse met genoeg AP. Icy: AP nooit laten vollopen staat bovenaan (dat is MISTAKE).
Geen wijziging nodig (AFGELEID).

## Niet gemeten (in-game nameten)

- Of `C_Spell.GetSpellName(1239669)` "Eclipse" geeft en goud kleurt. Test: `/dump IsPlayerSpell(1239669)`.
  Is het onwaar, dan valt de S3-quizvraag op max level weg. Dat geeft geen fout antwoord (AFGELEID uit
  PlayCards.lua).
- Of 1233272 goud is voor een Keeper of the Grove-druid in Solar-stand, en 1233346 voor Elune's Chosen
  (W1, TERMS). Grijs is alleen een kleur, de naam klopt dan nog steeds.

## Bijzaak

- `source` van kaart 102 heeft oude datums. Voorstel (gelijk aan A): "Icy Veins 30 Nov · Method 2 Dec ·
  Wowhead 13 Oct 2026".

## A vs B

| Sleutel | A | B | Eens? | Eindvoorstel |
|---|---|---|---|---|
| IDEA | TWIJFEL | FOUT | Ja (zelfde zin) | `{SPELL:1239669}` in plaats van 1233346 |
| S1 | OK | OK | Ja | — |
| S2 | TWIJFEL | TWIJFEL | Ja (zelfde zin) | "Renew them just before Eclipse; inside it, only if one fell off." |
| S3 | TWIJFEL | FOUT | Ja (zelfde zin) | `{SPELL:1239669}`; quizAnswer niet nodig |
| S4 | OK | OK | Ja | — |
| S5 | OK | OK | Ja | — |
| AOE | OK + noot | OK + noot | Ja | 4 laten staan (Icy zegt 3) |
| MISTAKE | OK | OK | Ja | — |
| HERO1 | OK | OK | Ja | — |
| HERO2 | OK + noot | TWIJFEL | Deels | `{SPELL:1239669}`; A vond dit optioneel, ik raad het aan (Icy zegt "Eclipse", KotG op 4+ is Lunar) |
| W1 | FOUT | FOUT | Ja | A's zin met 1233346 + 1233272 |
| W2 | TWIJFEL | FOUT | Ja (A's zin) | `{SPELL:1239669}`, tweede keer "inside it" |
| W3 | TWIJFEL | FOUT | Ja (zelfde zin) | `{SPELL:1239669}` |
| W4 | OK | OK | Ja | — |
| W5 | OK | OK | Ja | — |
| WAOE | OK | OK | Ja | — |
| TERMS | FOUT | FOUT | Ja (A's zin) | 1239669 voor de knop, 1233346/1233272 voor de standen |

Wat B toevoegt aan A:
- Het icoon van 1239669 is hetzelfde als van de knop (236152). Het S3-icoon verandert dus niet (GEMETEN).
- HERO2 ook naar 1239669: Icy (30 nov) zegt letterlijk "before entering Eclipse".
- De telling per taalbestand (7 sleutels per taal, ook esMX 1 regel).
- Geen enkele quizAnswer hoeft te veranderen.
