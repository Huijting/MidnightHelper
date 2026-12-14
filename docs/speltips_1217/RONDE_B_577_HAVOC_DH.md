# Ronde B — speelkaart 577 Havoc Demon Hunter (12.1.7, interface 120107)

Gecontroleerd op 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
GEMETEN = zelf gezien in een genoemde bron met datum. AFGELEID = zelf beredeneerd.

## Kort

- 16 van de 17 regels: **eens met A, blijven zoals ze zijn.**
- **W5: eens met A.** "but slowly" klopt niet meer. Nieuwe tekst hieronder.
- **HERO1: oneens met A.** "Delves" heeft wel een bron (Wowhead en Icy Veins). HERO1 blijft zoals hij is.
- **Demon Blades zit bij iedereen.** Het is geen talent meer maar een vaste Havoc-spell. W5 geldt dus voor elke Havoc.
- Quiz: eens met A, klopt. quizAnswer blijft gelijk.

## 1. Twijfel van A: HERO1 "Delves"

A wilde "Delves and" weghalen, omdat A geen bron vond. Ik vond er twee:

- GEMETEN — Wowhead, talent builds van Havoc (Shadarek, "Updated 2026/10/13"): Fel-Scarred staat als "Delves (Best)".
  Letterlijk: "For Delves I recommend the regular Fel-Scarred Mythic+ talents and playstyle." En: "In Mythic+, Fel-Scarred is the base recommendation."
- GEMETEN — Icy Veins, Havoc talents (Last Updated Nov 30, 2026): "Fel-Scarred Delve Build ... The number of tools it has that specifically play into solo encounters found in Delves makes this the recommended choice." En: "Fel-Scarred AoE Build ... our recommended choice for general keys in Season 2."
- GEMETEN — Method, Havoc talents (Seqq, 10 Dec 2026, 12.1.7): "Fel-Scarred is currently slightly stronger than Aldrachi Reaver in almost all situations."
- GEMETEN — Icy Veins (30 Nov) en Wowhead (13 Oct): voor raid en single target kiezen ze Aldrachi Reaver, en voor hoge keys noemt Icy Veins ook Aldrachi Reaver. "most keys" in HERO1 is dus goed gekozen (niet "all keys").
- GEMETEN — Icy Veins rotatie (30 Nov): Fel-Scarred gebruikt Abyssal Gaze en Consuming Fire in Metamorphosis (Demonsurge). Het tweede deel van HERO1 klopt dus ook.

Besluit: **HERO1 blijft ongewijzigd.**

## 2. Twijfel van A: W5 "but slowly"

- GEMETEN — Icy Veins rotatie (Last Updated Nov 30, 2026): "Due to Demon Blades being the primary generation method, there's often a small amount of waiting". En: "Season 2 increased the passive generation through Demon Blades".
- GEMETEN — Icy Veins gids, deel "Patch 12.1 Havoc Changes" (Nov 30, 2026): "Demon Blades now generates 10-16 Fury per hit (up from 8-15)."
- GEMETEN — Wowhead "Starting Midnight Pre-Patch as Havoc Demon Hunter" (Shadarek, Updated 2026/10/13): "Demon Blades fury generation was buffed about 20% pushing most fury generation to be passive."
- GEMETEN — Icy Veins rotatie (30 Nov): "Cast Felblade for active generation. Cast Immolation Aura as a backup generation tool if you fall behind on Fury." Het tweede deel van W5 klopt dus.
- AFGELEID — De gewone aanvallen zijn je grootste bron van Fury. "langzaam" geeft de speler een verkeerd beeld. Wel zit er soms een korte wachttijd in ("small amount of waiting"), maar dat maakt de aanvallen niet de zwakke bron.

Besluit: **eens met A.** Nieuwe W5 (enUS):

```
PLAYCARD_577_W5 = "Your auto attacks are your main source of Fury: they fill it by themselves. {SPELL:232893} and {SPELL:258920} give a quick extra scoop when you run dry, so your blades keep going.",
```

## 3. Neemt iedereen Demon Blades? (geldt W5 voor iedereen?)

Ja. Demon Blades is sinds Midnight geen keuze meer. Elke Havoc heeft het vanzelf.

- GEMETEN — Blizzard, "Midnight Pre-Expansion Content Update Notes" (news.blizzard.com, 21 Jan 2026): "Demon Blades now automatically overrides Demon's Bite."
- GEMETEN — Icy Veins gids, deel "Havoc Demon Hunter Changes in Midnight" (Nov 30, 2026): "Demon's Bite (with Demon Blades now becoming baseline, and buffed by 20%)".
- GEMETEN — Icy Veins PvP-gids Havoc (Nov 30, 2026): "Demon Blades is now baseline, which completely removes Demon's Bite from the ability list."
- GEMETEN — DB2 build 12.1.7.71423 (wago, via gamedata, 14 Dec 2026):
  - SpecializationSpells: spec 577 heeft een rij met SpellID 203555 (Demon Blades). Controle: 188499 en 162794 staan er ook in.
  - TraitDefinition 117945 (SpellID 203555) → TraitNodeEntry 112940. Die entry hangt in TraitNodeXTraitNodeEntry aan **geen enkele** talentknoop.
    Positieve controle: Demonic, A Fire Inside en Eternal Hunt vond ik met dezelfde zoekvraag wél aan een knoop (90922, 95143, 110427).
- AFGELEID — Uit die vier samen: Demon Blades is in 12.1.7 een vaste spell van de spec, geen talent. W5 geldt voor elke Havoc.
- Klein randje (GEMETEN, warcraft.wiki.gg, pagina Demon Blades, geen datum): sinds 12.1.0 werkt Demon Blades alleen met Warglaives, bijlen, zwaarden of vuistwapens. AFGELEID: een Havoc draagt altijd zoiets, dus dit raakt de tekst niet.

## 4. Elke regel

Alle ID's: GEMETEN in DB2 SpellName, build 12.1.7.71423 (14 Dec 2026). 18 van 18 gevonden, namen kloppen met de kaart
(191427, 198013, 188499, 370965, 1270898, 198793, 258860, 210152, 162794, 201427, 232893, 258920, 427775, 442294, 388112, 388108, 213410, en 203555 als extra).

| Regel | A | Ik | Bron (GEMETEN tenzij anders) |
|---|---|---|---|
| IDEA | OK | eens | AFGELEID: samenvatting van S1-S5, niets nieuws. |
| S1 | OK | eens | Icy Veins rotatie 30 Nov: "Cast Metamorphosis if Eye Beam and Death Sweep are both on cooldown". DB2 Eternal Hunt: "The Hunt empowers your next Eye Beam". "The Hunt als Eye Beam bijna klaar is" = AFGELEID uit die tekst. Bij Fel-Scarred zegt Icy Veins: houd The Hunt vast als Metamorphosis klaar is (voor Abyssal Gaze). Dat is een detail; de regel blijft goed. |
| S2 | OK | eens | Icy Veins 30 Nov: Vengeful Retreat voor Initiative, samen met Eye Beam. DB2 Demonic: "Eye Beam causes you to enter demon form for X sec after it finishes". |
| S3 | OK | eens | Icy Veins 30 Nov: Essence Break, dan Death Sweep in het venster. DB2 Essence Break: Chaos Strike en Blade Dance doen extra schade. |
| S4 | OK | eens | Icy Veins 30 Nov: "Cast Chaos Strike / Annihilation as frequently as possible". |
| S5 | OK | eens | Icy Veins 30 Nov: Felblade actief, Immolation Aura als reserve. |
| AOE | OK | eens | Icy Veins 30 Nov AoE-lijst: Immolation Aura vóór Annihilation/Chaos Strike, Blade Dance/Death Sweep vóór Chaos Strike. "With A Fire Inside, you should avoid sitting at 2 charges." |
| MISTAKE | OK | eens | Icy Veins 30 Nov: "make absolutely sure that both Blade Dance and Eye Beam are on cooldown before pressing it". DB2 Chaotic Transformation: cooldowns van Blade Dance en Eye Beam worden gereset. |
| HERO1 | TWIJFEL | **oneens met A: blijft** | Zie deel 1. |
| HERO2 | OK | eens | DB2 Reaver's Glaive: versterkt je volgende Chaos Strike en Blade Dance. Icy Veins 30 Nov: daarna Chaos Strike/Annihilation. |
| W1 | OK | eens | DB2 Chaotic Transformation (reset), DB2 The Hunt ("Charge to your target"), DB2 Eternal Hunt (sterkere Eye Beam). |
| W2 | OK | eens | DB2 Initiative: meer crit; Vengeful Retreat zet het opnieuw klaar. "a few seconds" en "start Eye Beam right after" = Icy Veins 30 Nov. DB2 Demonic. |
| W3 | OK | eens | DB2 Essence Break (zie S3). "ready again sooner": DB2 SpellCooldowns 12.1.7.71423: Blade Dance 15000 ms, Death Sweep 9000 ms. GEMETEN. "hits harder": NIET GEMETEN (de tekst gebruikt een aparte schadewaarde, het getal zag ik niet). AFGELEID: gangbaar, geen reden tot twijfel. |
| W4 | OK | eens | Icy Veins 30 Nov: "Always have enough Fury available to cast Blade Dance / Death Sweep and Eye Beam". DB2 Chaos Strike: kans om Fury terug te geven. "Fury bar stops when full" = AFGELEID (gewone werking van een balk). |
| W5 | TWIJFEL | **eens met A: nieuwe tekst** | Zie deel 2 en 3. |
| WAOE | OK | eens | DB2 A Fire Inside: extra lading(en), kortere cooldown. Icy Veins 30 Nov over 2 ladingen. "while both are full no new one is charging" = AFGELEID (gewone werking van ladingen). |
| TERMS | OK | eens | DB2 Demonic. Chaos Strike → Annihilation en Blade Dance → Death Sweep in demon form: GEMETEN als namen in DB2, de omzetting zelf AFGELEID uit Icy Veins 30 Nov (die gebruikt "Chaos Strike / Annihilation" en "Blade Dance / Death Sweep" als paar). |

## 5. Quiz

GEMETEN uit PlayCards.lua en enUS.lua (14 Dec 2026):
- S1 antwoord 191427, één keer in de tekst. S2 heeft geen override: laatste spell = 198013 Eye Beam, één keer; "beam" staat er alleen klein, dus geen extra gat.
- S3 258860, S4 162794, S5 232893, AOE 258920: elk één keer.
- Pool: 13 spells, ruim genoeg (minimaal 3).
- De nieuwe W5 verandert de quiz niet (quiz kijkt naar S1-S5 en AOE).

Besluit: **eens met A.** `quizAnswer = { [1] = 191427, [3] = 258860, [4] = 162794, [5] = 232893, AOE = 258920 }` blijft.

## 6. Wat er gebouwd moet worden

1. `Locales/enUS.lua` regel 2479, `PLAYCARD_577_W5`:
   `"Your auto attacks are your main source of Fury: they fill it by themselves. {SPELL:232893} and {SPELL:258920} give a quick extra scoop when you run dry, so your blades keep going."`
2. Vertalingen van W5 bijwerken. De sleutel staat in `nlNL.lua` (regel 2361, nu nog "maar langzaam"), `ruRU.lua` en 5x in `Translations2026.lua`. Daarna check_drift.
3. HERO1 en alle andere regels: **niet aanraken.**
4. `Modules/PlayCards.lua`, CARDS[577]:
   - `source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`
   - `why = { checked = "2026-12-14", interface = 120107 }` (stampOnly eruit)
   - commentaar, bijvoorbeeld: `-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): W5 auto attacks (Demon Blades, baseline since 12.0) are the main Fury source; HERO1 kept, Delves sourced (Wowhead 13 Oct, Icy Veins 30 Nov).`
   - quiz en quizAnswer blijven gelijk.

## 7. Niet gedaan / open

- Method rotatiepagina en Wowhead rotatiepagina heb ik niet gelezen. Voor de rotatie leunde ik op Icy Veins (30 Nov) en DB2.
- Welke hero-tak in raid het best is, en hoeveel punten in Eternal Hunt: de gidsen verschillen een beetje. De kaart noemt geen raidkeuze en geen aantal punten, dus dat raakt de tekst niet.
- Death Sweep "hits harder": het getal niet gezien (zie W3).

## Bronnen

- Wago DB2 via `tools/gamedata.py`, build 12.1.7.71423, gelezen 14 Dec 2026: SpellName, Spell, SpellCooldowns, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, SpecializationSpells.
- Icy Veins, Havoc Demon Hunter DPS Guide 12.1.7 (rotatie, talents, overzicht), Last Updated Nov 30, 2026.
- Icy Veins, Havoc Demon Hunter PvP Guide 12.1.7, Last Updated Nov 30, 2026.
- Method, Havoc Demon Hunter talents (Seqq), 10 Dec 2026, 12.1.7.
- Wowhead, Havoc talent builds en "Starting Midnight Pre-Patch as Havoc Demon Hunter" (Shadarek), Updated 2026/10/13.
- Blizzard, Midnight Pre-Expansion Content Update Notes, news.blizzard.com, 21 Jan 2026.
- warcraft.wiki.gg, Demon Blades (geen datum, alleen als extra).
