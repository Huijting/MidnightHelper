# Ronde B — speelkaart 253 Beast Mastery Hunter (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde B, tweede controle). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Werkwijze: eerst heb ik zelf elke sleutel beoordeeld. Pas daarna heb ik `RONDE_A_253_BM_HUNTER.md` gelezen. Onderaan staat de tabel "A vs B".
Onder `docs/` heb ik alleen de twee bestanden gelezen die mijn opdracht noemt: ronde A en `RONDE_B_103_FERAL_DRUID.md` (voor de vorm).
De coördinator liet me stoppen met meten (beurtengrens). Wat niet af is, staat hieronder als NIET GEMETEN.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **15 sleutels. Definitief: 11 OK, 1 FOUT, 3 TWIJFEL.** Ronde A had 14 OK, 0 FOUT, 1 TWIJFEL.
- **FOUT:** WAOE (de eerste zin zegt "near you"; het is rond je pet).
- **TWIJFEL:** HERO2, W1, W4.
- **OK:** IDEA, S1, S2, S3, S4, AOE, MISTAKE, HERO1, W2, W3, TERMS.
- **Mijn eigen oordeel vóór ronde A** was: 10 OK, 1 FOUT (WAOE), 4 TWIJFEL (HERO1, HERO2, W1, W4).
  - Na het lezen van A heb ik HERO1 naar OK gezet. A had de lijn van Stampede in twee gidsen gezien. De reden staat bij HERO1.
- **quizAnswer:** niet veranderen. `{ [1] = 19574, [4] = 193455, AOE = 1264359 }` blijft goed. De nieuwe zinnen raken S1-S4 en AOE niet.
- **Bronregel van de kaart:** die is oud ("Icy Veins 12 Oct · Method 13 Oct · Wowhead 13 Oct 2026"). Ik ben het eens met A:
  `"Icy Veins 30 Nov · Method 3 Dec · Wowhead 13 Oct 2026"`, en `why = { checked = "2026-12-14", interface = 120107 }` (zonder `stampOnly`), zoals bij kaart 252.
  - Let op: Icy Veins gaf mij een 403. De datum 30 nov komt van ronde A (GEMETEN door A, niet door mij).

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| DB2 build 12.1.7.70892 (wago-cache: SpellName, SpellMisc, SpellDuration, SpellCooldowns, SpellCategories, SpellCategory, SpellEffect, SpellAuraOptions, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode) | build 12.1.7.70892, gelezen 14 dec 2026 | Cooldowns, charges, duur, stacks, welke spell een talent is en op welke knoop. |
| DB2 SpellRadius (classic-cache 1.60.1.x) | gelezen 14 dec 2026 | Index 13 = 10 yd. SpellRadius zit niet in de 12.1.7-cache. De tooltip zegt ook "10 yds". |
| Method, Playstyle and Rotation (method.gg/guides/beast-mastery-hunter/playstyle-and-rotation) | 3 dec 2026 (12.1.7) | "Since it is on a set 30 second timer…". "Use Bestial Wrath when you have Less than 1 charge of Barbed Shot". Cobra Shot met max Cobra Fang vóór Barbed Shot. Dark Ranger-lijst (zie HERO2). AoE: Wild Thrash direct na Bestial Wrath. |
| Method, Talents (method.gg/guides/beast-mastery-hunter/talents) | 3 dec 2026 | Pack Leader "Recommended". Dark Ranger niet. "Barbed Shot and Kill Command, both of which have 2 charges." |
| murlok.io, BM Hunter Mythic+ (top 50) | opgehaald 14 dec 2026 | The Beast Within 50/50, Scent of Blood 50/50, Alpha Predator 50/50, Beast Cleave 50/50, Nature's Ally 50/50, Stampede! 50/50, Dark Ranger 0/50, Killer Cobra 0/50. |
| Tooltips nether.wowhead.com | opgehaald 14 dec 2026 | Tekst van 19574, 1264359, 193532, 199532, 1264290, 466930, 472741, 471876, 1299389, 1296631. |
| Icy Veins | gaf mij 403 | Niet zelf gelezen. Citaten (30 nov) via ronde A. |
| Wowhead-gids | "Updated 2026/10/13" volgens A | Ik kon de inhoud niet lezen (alleen het menu). |
| `Locales/enUS.lua` regels 2190-2205, `Modules/PlayCards.lua` regels 235-243 | huidige werkmap | De kaartteksten en de kaartinstellingen. |

## Spell-ids (namen GEMETEN in DB2 SpellName 12.1.7.70892)

| id | Naam | Wat ik verder mat |
|---|---|---|
| 19574 | Bestial Wrath | RecoveryTime 90000 (90 sec). Met The Beast Within (231548, -60 sec) wordt het 30 sec (GEMETEN). |
| 231548 | The Beast Within | Talent, knoop 102373. murlok 50/50. |
| 34026 | Kill Command | Categorie 2067: MaxCharges 1, 7,5 sec. Met Alpha Predator (269737, knoop 102368) 2 charges. |
| 217200 | Barbed Shot | Categorie 1675: MaxCharges 2, 18 sec. Focus-buff 246152 duurt 8 sec. |
| 193455 | Cobra Shot | Haalt 1 sec van Kill Command af (tooltip). |
| 1264359 | Wild Thrash | "Command your pet to thrash all enemies within 10 yds". 35 Focus, 50 yd, 8 sec cd. |
| 115939 | Beast Cleave | Talent, knoop 102341. |
| 193532 | Scent of Blood | Talent, knoop 102342. Bestial Wrath geeft 1 charge Barbed Shot. Zonder: "grants 0 charges". |
| 199532 | Killer Cobra | Talent, knoop 102375. "While Bestial Wrath is active, Cobra Shot resets the cooldown on Kill Command". |
| 1273043 / 1273065 / 1273126 | Nature's Ally | Apex-knoop 110428 (getrapt). Buff 1276720 heeft geen rij in SpellAuraOptions. |
| 472741 | Stampede! | Pack Leader (subtree 43). "Casting Bestial Wrath grants Howl of the Pack Leader and causes your next Kill Command to rouse the nearby wildlife into a Stampede". |
| 471876 | Howl of the Pack Leader | "your next Kill Command summons the aid of a Beast". |
| 1264290 | Wailing Dead | Dark Ranger (subtree 44). Bestial Wrath wordt 15 sec (459808) Wailing Arrow. |
| 466991 | Withering Fire | Duurt 10 sec. |
| 466930 | Black Arrow | Alleen boven 80% of onder 20% leven. |
| 392060 | Wailing Arrow | — |
| 1299389 | Cobra Fang | Van de 4-set (1296632). CumulativeAura 4. |

## Per sleutel

### IDEA — OK
"Your pets do the hard work: you send them in and keep them angry."
- Kill Command, Wild Thrash en Beast Cleave laten je pet het werk doen (GEMETEN, tooltips).

### S1 — OK
"{SPELL:19574} every time it is ready, about every 30 seconds. Fire a {SPELL:217200} just before it."
- 30 sec: 90 sec min 60 sec van The Beast Within (GEMETEN, DB2). murlok 50/50 neemt dat talent (GEMETEN). Method: "set 30 second timer" (GEMETEN).
  Dit beantwoordt de vraag die A open liet.
- Barbed Shot vlak ervoor: Method "Less than 1 charge of Barbed Shot" (GEMETEN). Reden: Scent of Blood geeft een charge (GEMETEN).
- Quiz: 19574 staat 1 keer (GEMETEN, regel 2191).

### S2 — OK
"{SPELL:34026} whenever it is ready, but put another shot between two of them."
- Er staat 1 {SPELL}-token (GEMETEN, regel 2192). De quiz vraagt 34026 (AFGELEID uit de code).
- Nature's Ally-buff stapelt niet (AFGELEID: geen SpellAuraOptions-rij; andere id's vond dezelfde zoektocht wel).

### S3 — OK
"{SPELL:217200} before it reaches 2 charges: the bleed grows and it gives Focus."
- 2 charges, Focus over 8 sec (GEMETEN, DB2).

### S4 — OK
"Nothing else ready? {SPELL:193455}. It also brings {SPELL:34026} back sooner. With the 4-piece tier set at 4 Cobra Fang stacks, it even goes before {SPELL:217200}."
- Cobra Fang stapelt tot 4 (GEMETEN, CumulativeAura 4). Method zet Cobra Shot met max stacks vóór Barbed Shot (GEMETEN, 3 dec).

### AOE — OK
"{SPELL:1264359} whenever it is ready, and right after {SPELL:19574}: with the {SPELL:115939} talent your pets then hit every enemy."
- Method: Wild Thrash als eerste na Bestial Wrath (GEMETEN). Beast Cleave is een talent (GEMETEN, knoop 102341).

### MISTAKE — OK
- Barbed Shot 2 charges, Kill Command 2 met Alpha Predator (GEMETEN). murlok 50/50 Alpha Predator (GEMETEN).

### HERO1 — OK (eerst TWIJFEL)
"Pack Leader (best this season): after {SPELL:19574}, {SPELL:34026} calls a beast and a Stampede. Aim that line through the pack."
- Beest en Stampede na Bestial Wrath: GEMETEN (tooltips 472741 en 471876).
- "Best this season": Method "Recommended", murlok 50/50 Pack Leader (GEMETEN).
- "Line": in DB2 zag ik geen lijn. Het schade-effect 201594 raakt één doel (ImplicitTarget 6). Het looppad is NIET GEMETEN in DB2.
  Ronde A zag de lijn van ongeveer 30 yd in Icy Veins (30 nov) en Wowhead (13 okt). Het looppad zit waarschijnlijk in het gedrag van het opgeroepen beest, niet in de spell (AFGELEID). Dus A heeft gelijk: OK.

### HERO2 — TWIJFEL
"Dark Ranger: {SPELL:466930} whenever you can in the first 10 seconds of {SPELL:19574}; end that window with {SPELL:392060}."
- 10 sec Withering Fire: GEMETEN (DB2 466991; Method "first 10 seconds").
- Wailing Arrow aan het eind: Method "Use Wailing Arrow when Withering Fire is about to expire" (GEMETEN).
- Waarom twijfel: Method zet er een grens bij: "Use Black Arrow during Withering Fire while not on overcapping Kill Command charges", en de Dark Hound maakt Kill Command "our highest priority, even above Black Arrow" (GEMETEN, 3 dec). "Whenever you can" laat dat weg.
- Of Black Arrow in Withering Fire ook tussen 20% en 80% leven werkt: NIET GEMETEN.
- Klein: murlok 0/50 speelt Dark Ranger (GEMETEN). Weinig spelers lezen deze zin.
- **Definitieve zin (Engels):**
  `Dark Ranger: {SPELL:466930} whenever you can in the first 10 seconds of {SPELL:19574}, but do not let {SPELL:34026} sit at 2 charges. End that window with {SPELL:392060}.`
- Niet in de quiz.

### W1 — TWIJFEL (licht)
"{SPELL:19574} makes you and your pets hit harder for a while, and it hands you an extra {SPELL:217200}. …"
- De extra Barbed Shot komt alleen met Scent of Blood. Zonder: "grants 0 charges" (GEMETEN, tooltip). murlok 50/50 neemt het (GEMETEN).
- Waar is het, maar de speler weet niet dat het een talent is.
- **Definitieve zin (Engels), gelijk aan het voorstel van A:**
  `{SPELL:19574} makes you and your pets hit harder for a while, and it hands you an extra {SPELL:217200} ({SPELL:193532} talent). Fire one just before, so the extra one has room and is not lost.`

### W2 — OK
- Nature's Ally 1273126: de volgende Kill Command sterker; buff stapelt niet (AFGELEID, zie S2).

### W3 — OK
- Focus 8 sec (GEMETEN, 246152 DurationIndex 31). 2 charges (GEMETEN).

### W4 — TWIJFEL
"{SPELL:193455} is your filler shot and makes {SPELL:34026} ready sooner. During {SPELL:19574} it can even make {SPELL:34026} ready right away ({SPELL:199532} talent)."
- Killer Cobra doet dit echt (GEMETEN, tooltip).
- Maar murlok M+: 0/50 neemt Killer Cobra (GEMETEN, 14 dec). Raid-builds: NIET GEMETEN. De import-strings van Method: NIET GEMETEN.
- Een beginner met de gidsbuild ziet dit dus niet gebeuren (AFGELEID).
- **Definitieve zin (Engels):**
  `{SPELL:193455} is your filler shot and makes {SPELL:34026} ready sooner.`
  Wil Rob de talentzin houden: die is niet onwaar, alleen voor bijna niemand.

### WAOE — FOUT
"{SPELL:1264359} hits every enemy near you once. …"
- Wild Thrash: "Command your pet to thrash all enemies within 10 yds" (GEMETEN, tooltip). Jij staat tot 50 yd weg (GEMETEN). Dus "near you" is fout.
- De rest klopt: Beast Cleave (GEMETEN), 1273043 roept een extra beest op (GEMETEN). Dat het beest Beast Cleave niet erft: Icy Veins via A, en Method (GEMETEN, 3 dec).
- **Definitieve zin (Engels), gelijk aan het voorstel van A:**
  `{SPELL:1264359} makes your pet hit every enemy near it once. With the {SPELL:115939} talent, your pets' bites then hit every enemy near them for a short while. With {SPELL:115939} and {SPELL:1273043}, a {SPELL:1264359} right after {SPELL:19574} also spreads the big hit of the extra beast to the whole group.`

### TERMS — OK
- Barbed Shot 2, Kill Command 2 met Alpha Predator (GEMETEN). murlok 50/50 (GEMETEN).

## Wat NIET GEMETEN is

- Welke talenten raid-spelers nemen (Killer Cobra, Scent of Blood). Alleen M+ (murlok) is gemeten.
- De import-strings van Method.
- Of Black Arrow in Withering Fire ook tussen 20% en 80% leven werkt.
- Het looppad van Stampede in DB2.
- Icy Veins zelf (403); ik gebruik de citaten van ronde A.

## A vs B

| Sleutel | A | B | Wie heeft gelijk |
|---|---|---|---|
| HERO1 | OK | eerst TWIJFEL, nu OK | A. De lijn staat in Icy Veins (30 nov) en Wowhead. DB2 spreekt dat niet tegen. |
| HERO2 | OK | TWIJFEL | B. Method (3 dec) zegt: Black Arrow alleen als Kill Command niet vol zit. De kaart laat dat weg. Klein: weinig spelers spelen Dark Ranger. |
| W1 | OK (met optionele zin) | TWIJFEL (licht) | Gelijk in de zaak. We kiezen dezelfde zin. |
| W4 | OK | TWIJFEL | B. Killer Cobra bestaat, maar 0 van de 50 beste M+-spelers neemt het (murlok, 14 dec). |
| WAOE | TWIJFEL | FOUT | Alleen het label verschilt. "Near you" is gewoon onwaar, dus FOUT. Zelfde nieuwe zin. |
| S1 | OK, 30 sec niet verklaard | OK, 30 sec verklaard | Beide. B vond het talent: The Beast Within (231548), -60 sec. |
| overige | OK | OK | Gelijk. |
