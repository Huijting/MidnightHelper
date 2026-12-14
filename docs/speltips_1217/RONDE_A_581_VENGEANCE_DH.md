# Ronde A: speelkaart 581 Vengeance Demon Hunter (tank), patch 12.1.7

Gecontroleerd op 14 dec 2026, voor interface 120107.
Kaarttekst: `Locales/enUS.lua` regels 2482-2498. Instellingen: `Modules/PlayCards.lua` regels 418-425.
Ik heb alleen gelezen en gemeten. Ik heb geen code en geen locales veranderd.

## De woorden

- **GEMETEN**: ik heb het zelf gezien, in een bron met naam en datum. Bijvoorbeeld een DB2-tabel van build 12.1.7.71423, of een gids met datum.
- **AFGELEID**: ik heb het beredeneerd uit dingen die wel gemeten zijn. Er staat geen bron bij die het letterlijk zegt.
- **NIET GEMETEN**: ik heb het niet kunnen nakijken. Een lege zoekactie bewijst niets.

## Uitslag

17 sleutels bekeken. **OK: 13. FOUT: 0. TWIJFEL: 4.**

| Sleutel | Oordeel | Kort waarom |
|---|---|---|
| IDEA | OK | Zielen geven heling (DB2 203783). Spirit Bomb en Soul Cleave eten zielen (DB2). |
| S1 | OK | Wowhead 24 nov: "Whenever you do not have any other defensives active". |
| S2 | TWIJFEL | "about a third" klopt alleen zonder talenten. Quiz vraagt hier opnieuw Demon Spikes, net als S1. |
| S3 | OK | Fracture 2 ladingen (DB2). Icy Veins en Method: Fracture als hij bijna 2 ladingen heeft. Zielen uit Sigil of Flame: talent Soul Sigils (DB2 395446). |
| S4 | OK | Icy Veins 30 nov: "at least 5". Wowhead 24 nov: "5+". (Method zegt "ideally 6": zie notities.) |
| S5 | OK | Fel Devastation heelt via 320639, dat is een basis-spell van spec 581 (DB2). Zie notitie over Wowhead "below 70%". |
| AOE | OK | Wowhead: Fel Devastation "a bit higher priority" in AoE. "Spirit Bomb matters more" is AFGELEID. |
| MISTAKE | OK | Volgt uit 2 ladingen (DB2) en 2 zielen per Fracture (DB2). AFGELEID. |
| HERO1 | OK | Annihilator "(Best)" in alle vijf Wowhead-builds en "best choice" bij Icy Veins. Voidfall-regels kloppen met Method 2 dec en Icy Veins 30 nov. |
| HERO2 | OK | Icy Veins en Wowhead: eerst Fracture, dan Soul Cleave na Reaver's Glaive. |
| W1 | OK | DB2: armor plus parry (321028 is basis). 12 s buff, 20 s cooldown. |
| W2 | TWIJFEL | Zelfde "about a third" als S2. De rest klopt (DB2). |
| W3 | OK | DB2: Fracture 2 ladingen, 2 zielen, 25 Fury. Zielen uit Immolation Aura (Fallout) en Sigil (Soul Sigils). |
| W4 | TWIJFEL | "up to 5 / up to 2" klopt voor de basis. Met het aanbevolen talent Untethered Rage wordt het 6 en 3. |
| W5 | OK | DB2: "directly in front of you", 2 s, heelt via 320639 (basis). |
| WAOE | OK | DB2: Spirit Bomb raakt "nearby enemies", Sigil of Flame "activates after" een korte tijd. |
| TERMS | TWIJFEL | Zelfde "up to 2 / up to 5" als W4. De rest klopt: heling hangt af van recente schade (DB2 203783). |

## FOUTen en TWIJFELs

### 1. S2: "about a third of the fight" (TWIJFEL)

**Wat er staat:** "{SPELL:204021} and {SPELL:187827} close to on cooldown, taking turns. Together they cover about a third of the fight; {SPELL:203720} fills the gaps."

**Wat juist is:**
- Zonder talenten klopt het. Fiery Brand duurt 12 s, cooldown 60 s: 20%. Metamorphosis duurt 15 s, cooldown 120 s: 12,5%. Samen 32,5%. (GEMETEN in DB2 build 12.1.7.71423; de som is AFGELEID.)
- Met de aanbevolen talenten wordt het meer. Wowhead (24 nov 2026) zet Down in Flames en Vengeful Beast in de build.
  - Down in Flames (DB2 389732): 12 s minder cooldown en 1 extra lading. Fiery Brand dan 12/48 = 25%.
  - Vengeful Beast (DB2 1265818): Metamorphosis 5 s langer, dus 20 s. Dan 20/120 = ongeveer 17%.
  - Samen ongeveer 42%. (AFGELEID.)
- Met Annihilator (World Killer) is de cooldown van Metamorphosis gemiddeld 60-80 s (Icy Veins, 30 nov 2026). Dan kom je rond de helft. (AFGELEID.)
- Let op: HERO1 zegt "Press {SPELL:187827} ... with {SPELL:204021} if you can spare it". Als je ze samen drukt, overlappen ze en dekken ze minder. Daarom is "a big part" veiliger dan een getal.

**Bron:** DB2 wago.tools build 12.1.7.71423 (gemaakt 12 dec 2026); Wowhead talentbuilds, Itamae, 24 nov 2026; Icy Veins, Meyra, 30 nov 2026.

**Voorgestelde enUS-regel (optie a, zonder getal):**
`"{SPELL:204021} and {SPELL:187827} close to on cooldown, taking turns. Together they cover a big part of the fight; {SPELL:203720} fills the gaps."`

**Optie b (met getal):**
`"{SPELL:204021} and {SPELL:187827} close to on cooldown, taking turns. Together they cover a third to half of the fight; {SPELL:203720} fills the gaps."`

Optie c: laten staan. Het klopt voor een speler zonder die talenten. Mijn advies is optie a.

### 2. S2: de quiz vraagt opnieuw Demon Spikes (TWIJFEL)

**Wat er staat:** S2 heeft geen quizAnswer. De quiz neemt dus de laatste spell: {SPELL:203720} Demon Spikes. Dat is ook het antwoord van S1. De stap gaat over Fiery Brand en Metamorphosis.

**Wat juist is:** Er is geen regel gebroken. Elke spell staat één keer in S2, en geen naam staat er als gewoon woord. Maar twee vragen met hetzelfde antwoord op één kaart is zwak. (AFGELEID.)

**Voorstel quizAnswer:** `quizAnswer = { [2] = 204021, [3] = 263642 }`
Dan wordt het gat "{___} and {SPELL:187827} close to on cooldown". Fiery Brand staat één keer in S2. De naam "Fiery Brand" staat niet als gewoon woord in S2. Dit is geen keuzeknoop, dus geen lijst {a,b}.

### 3. W2: "about a third of the time" (TWIJFEL)

**Wat er staat:** "... Each lasts only a short time, so use them one after the other: together they cover about a third of the time, and {SPELL:203720} covers the rest."

**Wat juist is:** Zelfde reden als punt 1. De andere zinnen kloppen:
- Fiery Brand: "reducing the damage you take" en vuur op de vijand via 320962. Dat is een basis-spell van spec 581. (GEMETEN, DB2 Spell en SpecializationSpells.)
- Metamorphosis: extra leven en meer armor. (GEMETEN, DB2 187827.)

**Bron:** als punt 1.

**Voorgestelde enUS-regel:**
`"{SPELL:204021} makes you take far less damage and sets the enemy on fire. {SPELL:187827} gives you extra health and much more armor. Each lasts only a short time, so use them one after the other: together they cover a big part of the time, and {SPELL:203720} covers the rest."`

**quizAnswer:** niet van toepassing (W-regels hebben geen quiz).

### 4. W4: "up to 5" en "up to 2" (TWIJFEL)

**Wat er staat:** "{SPELL:247454} eats up to 5 at once but has a cooldown; {SPELL:228477} eats up to 2, ..."

**Wat juist is:**
- Basis klopt. Spirit Bomb $s2 = 5 zielen, Soul Cleave $s3 = 2 zielen. (GEMETEN, DB2 SpellEffect, build 12.1.7.71423.)
- Untethered Rage (DB2 1270448): "Soul Cleave and Spirit Bomb can consume an additional soul fragment". (GEMETEN.)
- Icy Veins (30 nov 2026): met Untethered Rage worden het 3 en 6. (GEMETEN.)
- Wowhead (24 nov 2026): de getoonde build heeft Untethered Rage 4/4. (GEMETEN.)
- De meeste spelers met een gids-build eten dus 6 en 3. (AFGELEID.)

**Voorgestelde enUS-regel:**
`"Every soul you eat heals you, and {SPELL:247454} and {SPELL:228477} hit harder for each soul they eat. {SPELL:247454} eats up to 5 at once (6 with the right talent) but has a cooldown; {SPELL:228477} eats up to 2 (3 with the right talent), hits what is in front of you and heals you on top."`

**quizAnswer:** niet van toepassing.

### 5. TERMS: "up to 2" en "up to 5" (TWIJFEL)

**Wat er staat:** "{SPELL:228477} eats up to 2 and {SPELL:247454} up to 5, and both hit harder for every soul they eat."

**Wat juist is:** als punt 4. De andere zinnen kloppen:
- Zielen komen vooral uit Fracture. (GEMETEN: DB2, 2 zielen per Fracture.)
- Heling hangt af van recente schade. DB2 203783: "heals you for X% of all damage taken in the last N sec, minimum Y% of maximum health". 203783 is een basis-spell van spec 581. (GEMETEN.)

**Voorgestelde enUS-regel:**
`"Souls are little orbs that break out of enemies, mostly from {SPELL:263642}. Eating one heals you, more if you just took a lot of damage. {SPELL:228477} eats up to 2 and {SPELL:247454} up to 5 (one more each with the right talent), and both hit harder for every soul they eat."`

**quizAnswer:** niet van toepassing.

## Extra punten uit de opdracht

- **HERO1 "Annihilator (best this season)":** OK. Wowhead talentbuilds (24 nov 2026) zet "(Best)" bij Annihilator voor Single Target, Mythic+/AoE, Raid Cleave, Raid Council en Delves. Icy Veins (30 nov 2026) noemt Annihilator de "best choice" voor één doel en AoE. (GEMETEN.)
- **HERO1 Voidfall-regel:** OK.
  - Voidfall (DB2 1253304): maximaal 3 stapels.
  - Meteoric Fall (DB2 1253391): bij 3 stapels besteden Spirit Bomb en Soul Cleave alle 3.
  - Method (2 dec 2026): Metamorphosis bij 0-1 Voidfall. Spirit Bomb en Soul Cleave bij 3 Voidfall.
  - Icy Veins (30 nov 2026): "Metamorphosis unless you currently have 2 or more stacks of Voidfall."
  - (Alles GEMETEN.)
- **S2 "about a third":** zie punt 1.
- **S3 "before it reaches 2 charges":** OK.
  - DB2: Fracture heeft 2 ladingen en 5,5 s per lading.
  - Icy Veins: "if you have 2 charges, or about to reach 2". Method: Fracture als hij bijna 2 ladingen heeft.
  - (GEMETEN.)
- **S4 "5 or more souls":** OK. Icy Veins: "with at least 5 Soul Fragments". Wowhead: "5+". (GEMETEN.) Method zegt "ideally 6": zie de notities.

## Quizcontrole (per stap)

| Stap | Antwoord nu | Dubbel? | Naam als gewoon woord? | Oordeel |
|---|---|---|---|---|
| S1 | 203720 Demon Spikes (laatste) | nee | nee | OK |
| S2 | 203720 Demon Spikes (laatste) | nee | nee | TWIJFEL: zelfde antwoord als S1. Voorstel [2] = 204021. |
| S3 | 263642 Fracture (quizAnswer) | nee | nee | OK |
| S4 | 228477 Soul Cleave (laatste) | nee | nee ("souls" is geen "Soul Cleave") | OK |
| S5 | 212084 Fel Devastation | nee | nee | OK |
| AOE | 204596 Sigil of Flame (laatste) | nee | nee | OK |

## Nieuwe bronregel en why-stempel

Nieuwe bronregel:
`source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 24 Nov 2026",`

Voorstel why (pas zetten als de bouwchat de TWIJFELs heeft opgelost of bewust laat staan):
`why = { checked = "2026-12-14", interface = 120107 },`

Voorstel quizAnswer:
`quizAnswer = { [2] = 204021, [3] = 263642 },`

## Notities voor ronde B

1. **"a third" bij S2 en W2.** Mijn sommen staan bij punt 1. Kijk of B het met optie a ("a big part") eens is. Let op de overlap: HERO1 zegt Metamorphosis samen met Fiery Brand.
2. **S2 "taking turns" tegen HERO1 "with Fiery Brand".** Method (2 dec) zet Fiery Brand in de Annihilator-volgorde "if Meta is ready". Voor schade druk je ze dus samen, voor overleven om de beurt. HERO1 zegt "if you can spare it", dus het botst niet hard. Wel even wegen. (AFGELEID.)
3. **S4 "5 or more" tegen Method "ideally 6".** Met Untethered Rage mag Spirit Bomb 6 zielen eten. Icy Veins en Wowhead zeggen nog steeds "5+". Ik vind S4 OK. B kan kijken of "5 or more" nog de beste drempel is.
4. **S5 "whenever it is ready".** In mijn notities van de Wowhead-rotatiegids (24 nov) staat bij Fel Devastation "on cooldown when below 70% health". Ik heb de zin eromheen niet opnieuw gelezen. Kijk of Wowhead Fel Devastation boven 70% leven wil bewaren. Zo ja, dan krijgt S5 misschien een kleine toevoeging.
5. **Demon Spikes ladingen.** DB2 (categorie 1586) gaf mij 1 lading. Icy Veins zegt "keep at least one of its charges rolling". Welk talent geeft een tweede lading? NIET GEMETEN. De kaart noemt geen ladingen, dus dit raakt de tekst niet.
6. **Feed the Demon** (DB2 218612) staat op 0/1 in de getoonde Wowhead-build. Volledige uptime van Demon Spikes geldt dus niet voor die build. De kaart belooft dat ook niet. Goed zo.
7. **Soul Sigils** (DB2 395446) is een keuzeknoop met Soul Barrier. Welke Wowhead kiest, kon ik in de tekst niet zien. "with the right talents" in S3 en W3 klopt hoe dan ook: Soul Sigils voor Sigil of Flame, Fallout (DB2 227174) voor Immolation Aura.
8. **Untethered Rage.** Welk punt van de 4 de extra ziel geeft, heb ik van Icy Veins ("punt 2"). Dat de apex-knoop 1270448 die tekst draagt is GEMETEN. Het precieze punt in de boom is NIET GEMETEN in DB2.
9. **AOE "Spirit Bomb matters more".** Method (2 dec): "Rotation priority stays relatively fixed regardless of target count." Spirit Bomb raakt wel alle vijanden dichtbij (DB2). Ik vind de zin OK, maar hij is AFGELEID.

## Bronnen

| Bron | Wie | Datum | Waarvoor |
|---|---|---|---|
| wago.tools DB2, build 12.1.7.71423 (live) | Blizzard-tabellen via `tools/gamedata.py` | build gemaakt 12 dec 2026, gelezen 14 dec 2026 | Namen, beschrijvingen, ladingen, cooldowns, duur, zielen, Fury, talenten, SpecializationSpells 581 |
| Method, Vengeance "Playstyle and Rotation" | Meyra | "Patch 12.1.7, Last Updated: 2nd Dec, 2026" | Annihilator-volgorde, Voidfall, Demon Spikes, "priority stays fixed" |
| Icy Veins, Vengeance rotatie | Meyra | "Last Updated: Nov 30, 2026", changelog "Reviewed for Patch 12.1.7" | "best choice", 5/2 en 6/3 zielen, Fracture-ladingen, Voidfall, Meta 60-80 s met World Killer |
| Wowhead, Vengeance rotatiegids | Itamae | "Updated: 2026/11/24" (Midnight Season 2) | Demon Spikes-regel, Spirit Bomb 5+, Fel Devastation hoger in AoE, Aldrachi Reaver-volgorde |
| Wowhead, Vengeance talentbuilds | Itamae | "Updated: 2026/11/24" (Midnight Season 2) | Annihilator "(Best)" in alle builds; Untethered Rage 4/4, Down in Flames, Vengeful Beast, Fallout, Feed the Demon 0/1 |

Gemeten DB2-spells (build 12.1.7.71423): 203720 Demon Spikes, 203819 buff (12 s), 321028 parry (basis), 204021 Fiery Brand (60 s), 207771 debuff (12 s), 320962 vuur (basis), 187827 Metamorphosis (15 s, 120 s), 263642 Fracture (2 ladingen, 5,5 s, 2 zielen, 25 Fury), 258920 Immolation Aura (30 s), 204596 Sigil of Flame (30 s), 247454 Spirit Bomb (25 s, 5 zielen), 228477 Soul Cleave (2 zielen, heelt), 212084 Fel Devastation (40 s, 2 s), 320639 heling (basis), 203783 zielheling (basis), 442294 Reaver's Glaive, 218612 Feed the Demon, 227174 Fallout, 395446 Soul Sigils, 389732 Down in Flames, 1265818 Vengeful Beast, 1270448 Untethered Rage, 1253304 Voidfall, 1253391 Meteoric Fall, 1256295 Mass Acceleration, 1256353 World Killer.
