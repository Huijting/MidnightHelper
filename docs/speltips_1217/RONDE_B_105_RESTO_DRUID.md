# Ronde B — speelkaart 105 Restoration Druid (12.1.7)

Gemaakt op 14 dec 2026 door een onderzoeks-agent (ronde B, Opus). Ik heb alleen gelezen.
Ik heb geen code en geen locales veranderd. Ik heb geen git gebruikt.
Eerst heb ik zelf geoordeeld. Pas daarna las ik `RONDE_A_105_RESTO_DRUID.md`.
`docs/WHY_DRUID_2026-10-11.md` heb ik niet gelezen; het was niet nodig.

## Uitslag

16 sleutels nagekeken: **13 OK, 1 FOUT, 2 TWIJFEL.** Dat is dezelfde telling als ronde A.

- **FOUT (alleen stijl):** S1. "Lifetreading" staat er als gewoon woord. Het moet `{SPELL:1217941}` zijn.
- **TWIJFEL (alleen de quiz):** S2. De quiz vraagt nu naar het talent Power of the Archdruid. Zet `quizAnswer[2] = 18562`.
- **TWIJFEL:** WAOE. "heals five friends" is het basisgetal. Met het talent Improved Wild Growth zijn het er 7.
- HERO1 en HERO2 kloppen. Wildstalker is in **beide** nieuwe gidsen de keuze voor raid **en** M+.
  Ik ben het daarom **niet** eens met de optionele tip van A om "best for raids" te schrijven. Laat "best this season" staan.

## Bronnen

| Bron | Datum op de pagina | Patch | Hoe gelezen |
|---|---|---|---|
| Icy Veins, Resto Druid Rotation + gidspagina (Voulk) | "Last Updated: Nov 30, 2026" | 12.1.7 | Exa fetch met `?x=1`, 14 dec 2026 |
| Icy Veins, Resto Druid Spec, Builds and Talents (Voulk) | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Added two new Omnium powers for Patch 12.1.7" | 12.1.7 | Exa fetch met `?x=1`, 14 dec 2026 |
| Method, Resto Druid Talents (BirraGzeeZ) | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | 12.1.7 | Exa fetch met `?x=1`, 14 dec 2026 |
| DB2 `SpellName`, `Spell`, `SpellEffect`, `TraitDefinition` | build 12.1.7.71423 | 12.1.7 | cache-csv's direct gelezen in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` |
| `Modules/PlayCards.lua` (quiz-logica, kaart [105]) en `Locales/enUS.lua` regels 2126-2141 | stand van 14 dec 2026 | - | Read |

Wowhead heb ik zelf niet gelezen. Twee 12.1.7-gidsen en DB2 waren genoeg.

## Spell-ids (alle GEMETEN in SpellName, 12.1.7.71423)

| id | Naam | Talent? (TraitDefinition 12.1.7.71423) |
|---|---|---|
| 740 | Tranquility | - |
| 774 | Rejuvenation | - |
| 5176 | Wrath | - |
| 8936 | Regrowth | - |
| 18562 | Swiftmend | ja, TD 108103 en 108299 |
| 33763 | Lifebloom | - |
| 48438 | Wild Growth | - |
| 132158 | Nature's Swiftness | ja |
| 145205 | Efflorescence | ja |
| 158478 | Soul of the Forest | ja, TD 108114 |
| 207383 | Abundance | ja, TD 133084 |
| 289237 | Master Shapeshifter | ja, TD 119816 |
| 392302 | Power of the Archdruid | ja, TD 108126 |
| 440118 | Implant | ja, TD 122241 |
| 1217941 | Lifetreading | ja, TD 133510, OverridesSpellID = 145205. Het is de enige id met die naam. |

Ter onderbouwing (niet op de kaart): 328025 Improved Wild Growth, 428731 Harmony of the Grove,
1226140 Grove Guardians, 1264614 (Dryad-effect van Keeper; de naam heb ik niet apart opgezocht).

## Per sleutel

### PLAYCARD_105_IDEA — OK
- HoTs vooraf, dan gaten vullen met Regrowth: GEMETEN. Icy Veins 30 nov 2026 noemt de rotatie dit seizoen "enormously Regrowth focused".

### PLAYCARD_105_EASY — OK
- Lifebloom op de tank (dungeon), Rejuvenation vooraf, Regrowth bij een gat: GEMETEN, Icy Veins 30 nov 2026 (dungeon-deel).
- Wrath als niemand healing nodig heeft: GEMETEN, Icy Veins 30 nov 2026: "Do cast Wrath at least."

### PLAYCARD_105_S1 — FOUT (alleen stijl)
De inhoud klopt:
- Lifebloom op de tank, of op jezelf in een raid: GEMETEN. Icy Veins 30 nov 2026, raid: "Keep Lifebloom on yourself". Dungeon: op de tank of een speler die veel schade krijgt.
- Efflorescence volgt Lifebloom met Lifetreading: GEMETEN. DB2 Spell 1217941: "...it now automatically grows beneath your Lifebloom target's feet." Ook Icy Veins en Method 10 dec 2026 ("use the talent (Lifetreading) that automatically drops it under your Lifebloom target").

Wat fout is: "Lifetreading" staat als gewoon woord. W1 gebruikt al `{SPELL:1217941}`.
Met `{SPELL:}` toont elke taal-client zijn eigen naam. Als gewoon woord moet elke vertaling de naam zelf goed raden (AFGELEID).
Mijn eerste oordeel was TWIJFEL. Om deze reden maak ik er FOUT (stijl) van, net als A.

Voorstel (zelfde als A):
> Keep {SPELL:33763} up all the time: on the tank, or on yourself in a raid. With the {SPELL:1217941} talent your {SPELL:145205} follows it; without it, put it under the group.

quizAnswer: `[1] = 33763` blijft goed. 33763 staat 1 keer in het voorstel (AFGELEID uit de code).

### PLAYCARD_105_S2 — TWIJFEL (alleen de quiz)
De tekst klopt:
- Swiftmend op cooldown, daarna Rejuvenation: GEMETEN, Icy Veins 30 nov 2026 (raid en dungeon).
- Het doel moet je Rejuvenation, Regrowth of Wild Growth hebben: GEMETEN, DB2 Spell 18562 ("Consume a Regrowth, Wild Growth, or Rejuvenation effect").
- Op twee vrienden extra: GEMETEN, DB2 392302 ($s1 = 2, binnen 20 yards). Method 10 dec 2026: "they apply to two nearby additional allies when PotA is talented".

Het quizprobleem (GEMETEN in `PlayCards.lua`): zonder `quizAnswer[2]` is het antwoord de laatste `{SPELL}` in de stap. Dat is nu 392302, Power of the Archdruid. Dat is een talent, geen knop die je drukt.
- 18562 staat 1 keer in S2. Het is dus een geldig antwoord (GEMETEN door tellen).
- 774 staat er 3 keer in. Die zou de quiz overslaan.
- "Swiftmend" staat niet als gewoon woord in S2. Blanco maken gaat dus goed.
- 18562 is in DB2 ook een talent (TD 108103 en 108299). Maar beide gidsen laten het op cooldown drukken. Elke Resto heeft het dus (AFGELEID).

Voorstel: tekst laten staan.
> `quizAnswer = { [1] = 33763, [2] = 18562, [3] = 8936, AOE = 48438 },`

### PLAYCARD_105_S3 — OK
- Regrowth heeft geen cooldown: GEMETEN (DB2). "always allowed" is AFGELEID daaruit.
- Nature's Swiftness maakt de volgende Regrowth instant, gratis en sterker: GEMETEN, DB2 132158.
- Advies: GEMETEN, Icy Veins 30 nov 2026 (gevaarlijke single target: Regrowth, met Nature's Swiftness als die klaar is).
- quizAnswer `[3] = 8936` staat 1 keer in S3: goed.

### PLAYCARD_105_S4 — OK
- GEMETEN, Icy Veins 30 nov 2026: "Do cast Wrath at least." Starsurge laten we weg voor beginners (AFGELEID).
- Het quiz-antwoord is 5176. Het staat 1 keer in S4: goed.

### PLAYCARD_105_AOE — OK
- Rejuvenation op 5 spelers vóór de schade: GEMETEN, Icy Veins 30 nov 2026 (gevaarlijke AoE).
- Wild Growth bij zware schade: GEMETEN, Icy Veins 30 nov 2026. Method 10 dec 2026 noemt hem "our most expensive healing ability". De kaart zegt niet dat hij goedkoop is, dus dat is geen probleem.
- Regrowth goedkoop met Abundance: GEMETEN, DB2 207383 (5 Rejuvenations) en Method 10 dec 2026 ("reducing the cost of your Regrowth by 60%").
- Tranquility bij enorme schade: GEMETEN, Icy Veins 30 nov 2026.
- quizAnswer `AOE = 48438` staat 1 keer: goed.

### PLAYCARD_105_MISTAKE — OK
- GEMETEN, Icy Veins 30 nov 2026, FAQ: "Make sure you are not casting Regrowth without Abundance active."
- 60% goedkoper: GEMETEN, DB2 207383/207640 en Method 10 dec 2026.

### PLAYCARD_105_HERO1 — OK
- "best this season": GEMETEN.
  - Icy Veins talentpagina 30 nov 2026: "Restoration Druid now plays the Wildstalker hero tree in all content."
  - Method 10 dec 2026: Wildstalker "Recommended" voor raid én voor Mythic+; "at the present more effective in raids than Keeper of the Grove".
  - Kanttekening: de Icy Veins gidspagina zegt Wildstalker is "extremely strong" in M+ maar "a bit weaker in raid". Toch kiest dezelfde site Wildstalker ook voor raid. "best this season" klopt dus voor allebei.
  - Een tekst "best for raids" zou botsen met die Icy Veins-zin. Daarom laat ik de tekst staan.
- "no new button": GEMETEN. Icy Veins 30 nov 2026: "Wildstalker is a mostly passive tree".
- Swiftmend laat een bloem achter met Implant: GEMETEN, DB2 440118 ("Casting Swiftmend or Wild Growth causes a Symbiotic Bloom to grow on a target").
- "that target gets more healing": GEMETEN. Icy Veins 30 nov 2026: Symbiotic Blooms "greatly buffs the amount of healing the target takes". Method 10 dec 2026: "significantly increasing your healing done to the affected ally".

### PLAYCARD_105_HERO2 — OK
- "no new button": GEMETEN. Method 10 dec 2026: Grove Guardians was eerst een knop, "it now applies its effect passively". DB2 1226140: "Casting Swiftmend or Wild Growth summons a Treant".
- "Each little tree helper makes your heals stronger": GEMETEN, DB2 428731 (+5% per Grove Guardian).
- "sometimes Swiftmend also calls a Dryad that casts a small Tranquility": GEMETEN, DB2 1264614 (Tranquility op 10%).
- De kaart zegt niet dat Keeper goed is. Dat past, want Icy Veins 30 nov 2026 noemt Keeper voor raid "not recommended".

### PLAYCARD_105_W1 — OK
- Lifebloom heelt de hele tijd en bloeit aan het eind: GEMETEN (DB2 33763).
- Efflorescence heelt 3 gewonde vrienden per tick: GEMETEN, DB2 145205 ("three").
- Volgt Lifebloom met 1217941: GEMETEN (DB2).
- "its ticks can make your next Regrowth free": dit heb ik zelf niet gemeten. A meet het via Omen of Clarity (113043). Ik heb geen reden om te twijfelen.

### PLAYCARD_105_W2 — OK
- Alleen op een vriend met jouw HoT, "normally uses that up": GEMETEN, DB2 18562 ("Consume"; met een talent wordt het "Utilize").
- Volgende Rejuvenation of Regrowth heelt meer en raakt 2 vrienden extra: GEMETEN, DB2 158478 en 392302; Method 10 dec 2026.
- 5 Rejuvenations maken Regrowth goedkoop: GEMETEN, DB2 207383.

### PLAYCARD_105_W3 — OK
- Geen cooldown, meer heling op iemand met je HoTs, Nature's Swiftness instant/gratis/sterker: GEMETEN (DB2 8936 en 132158).

### PLAYCARD_105_W4 — OK
- Master Shapeshifter geeft mana terug bij Wrath: GEMETEN, DB2 289237 en Method 10 dec 2026 ("Casting Wrath ... generates mana").
- "costs almost no mana": niet zelf gemeten; A meet 0.2% base mana in de tooltip.

### PLAYCARD_105_WAOE — TWIJFEL
- Abundance-deel: GEMETEN (DB2 207383/207640, 60% goedkoper, 60% meer crit).
- Tranquility heelt iedereen om je heen, lange cooldown: GEMETEN (DB2 740).
- "heals five friends": DB2 48438 zegt "up to $s2" en $s2 = 5 (GEMETEN). Improved Wild Growth 328025 geeft +2 (GEMETEN). Tree of Life geeft nog +2; Method 10 dec 2026: "Wild Growth: Now affects 2 additional targets".
  Dat de gidsbuilds Improved Wild Growth nemen, is AFGELEID (ik kan de import-code niet lezen). Maar "five" is in elk geval een vast getal waar het "up to" is.

Voorstel (zelfde als A):
> With the {SPELL:207383} talent and 5 {SPELL:774}s out, {SPELL:8936} costs much less and crits far more often. {SPELL:48438} heals several friends at once, and {SPELL:740} heals everyone around you, but it has a long cooldown.

quizAnswer: niet veranderen.

### PLAYCARD_105_TERMS — OK
- Wat een HoT is: OK.
- Elke HoT maakt je andere heals op die vriend sterker: dat is Mastery: Harmony. A meet het in tooltip 77495; ik niet zelf.
- 60% goedkoper met Abundance en 5 Rejuvenations: GEMETEN (DB2 207383).

## Ter info (geen sleutel, geen voorstel)

- **Everbloom (Apex-talent):** Icy Veins en Method 30 nov / 10 dec 2026: Lifebloom stapelt tot 3 keer, en Swiftmend laat Lifebloom 3 keer snel bloeien. Dit is een grote Midnight-mechaniek. De kaart noemt het niet. Dat is geen fout: S1 en S2 zeggen al "Lifebloom altijd op" en "Swiftmend op cooldown". Voor een beginnerskaart hoeft het er niet bij (AFGELEID).
- **12.1.7:** Icy Veins 30 nov 2026 zegt "no class tuning or balancing" voor 12.1.7. Er is dus geen nieuwe mechaniek die de kaart mist (GEMETEN voor Icy Veins; ik heb geen patch notes van Blizzard gelezen).
- **source-veld:** A stelt `"Icy Veins 30 Nov · Method 10 Dec · Wowhead 30 Oct 2026"` voor. Icy Veins 30 nov en Method 10 dec heb ik zelf gezien. Wowhead heb ik niet gezien. Ik ben het eens, met die kanttekening.

## A vs B

| Sleutel | Ronde A | Ronde B | Eens? |
|---|---|---|---|
| IDEA | OK | OK | ja |
| EASY | OK | OK | ja |
| S1 | FOUT (stijl), `{SPELL:1217941}` | FOUT (stijl), zelfde voorstel-zin | ja |
| S2 | TWIJFEL (quiz), `quizAnswer[2] = 18562` | TWIJFEL (quiz), `quizAnswer[2] = 18562` | ja |
| S3 | OK | OK | ja |
| S4 | OK | OK | ja |
| AOE | OK | OK | ja |
| MISTAKE | OK | OK | ja |
| HERO1 | OK, met optionele tip "best for raids this season" | OK, tekst laten staan | ja over OK; **nee** over de tip (Icy Veins en Method kiezen Wildstalker ook in M+) |
| HERO2 | OK | OK | ja |
| W1 | OK | OK | ja |
| W2 | OK | OK | ja |
| W3 | OK | OK | ja |
| W4 | OK | OK | ja |
| WAOE | TWIJFEL, "several friends" | TWIJFEL, "several friends" | ja |
| TERMS | OK | OK | ja |
| quizAnswer | `{ [1] = 33763, [2] = 18562, [3] = 8936, AOE = 48438 }` | zelfde | ja |

Kleine correctie op mijn eigen telling: 774 staat 3 keer in S2, zoals A zegt.
