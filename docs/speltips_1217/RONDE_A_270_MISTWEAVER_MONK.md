# Ronde A - speelkaart 270 (Mistweaver Monk) tegen patch 12.1.7

Datum: 14 dec 2026. Ronde A (alleen lezen). Niets in code of locales veranderd.
Gecontroleerd: `Modules/PlayCards.lua` blok `[270]` (r.397-404) en `Locales/enUS.lua` sleutels `PLAYCARD_270_*` (r.2446-2463).

## Uitslag

- **18 sleutels: 16 OK, 0 FOUT, 2 TWIJFEL.**
- TWIJFEL: **MISTAKE** (Mana Tea "voor 20 stapels" moet "bij 20 stapels" zijn) en **S5** (Spinning Crane Kick bij 5+ vijanden in dungeons ontbreekt).
- Alle 19 spell-id's op de kaart bestaan in 12.1.7 (live build 12.1.7.71423) met de goede naam.
- Quiz: alle 6 vragen (S1-S5, AOE) vragen een spell die precies 1x in de stap staat. Alle 6 zijn zinvol.
- Voorstellen (enUS, details onderaan):
  1. MISTAKE herschrijven (sterk advies).
  2. S5 aanvullen met Spinning Crane Kick (keuze voor ronde B).
  3. Nieuwe bronregel: `source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026"`.
  4. Na bevestiging door ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` weg).

## Bronnen

| Bron | Datum op de pagina | Wat ik las |
|---|---|---|
| DB2 via `tools/gamedata.py` (wago.tools) | retail build 12.1.7.71423 (live) | SpellName, Spell, SpellEffect, SpellCooldowns, SpellCategories/SpellCategory, SpellAuraOptions, SpellPower, TraitDefinition, TraitNodeEntry, SpecializationSpells |
| Icy Veins Mistweaver-gids | "Last Updated: Nov 30, 2026", "Reviewed for Patch 12.1.7" | raid- en Mythic+-prioriteit, cooldowns, hero talents |
| Method Mistweaver-gids (Tincell) | "Patch 12.1.7, Last Updated: 7th Dec, 2026" | vaste regels, raid tegen Mythic+, cooldowns, hero talents |
| Wowhead Mistweaver Rotation (Swirl) | "Updated: 2026/10/13" (Season 2) | raid-, Mythic+- en DPS-prioriteit, procs, cooldowns |

Icy Veins en Method zijn nieuwer dan de huidige bronregel (12 en 14 okt). Wowhead heeft geen nieuwere datum dan 13 okt.

## Oordeel per sleutel

GEMETEN = gezien in een bron met naam en datum. AFGELEID = door mij beredeneerd. NIET GEMETEN = niet nagekeken.

| Sleutel | Oordeel | Onderbouwing |
|---|---|---|
| IDEA | OK | Renewing Mist overal: Method 7 dec ("always on cooldown"), Icy Veins 30 nov (GEMETEN). Vivify heelt iedereen met Renewing Mist: DB2-tekst Vivify, via het talent Invigorating Mists 274586 (GEMETEN). Dat elke build dat talent neemt: Wowhead 13 okt raid "heal through them via Invigorating Mists" (GEMETEN), voor alle builds AFGELEID. Kicks helen: Ancient Teachings 388023 is baseline voor spec 270 (GEMETEN, SpecializationSpells). |
| EASY | OK | Zelfde feiten als IDEA, S1, S4 en S5. Niet in de quiz (GEMETEN, code r.616-622). Let op: Wowhead 13 okt zegt dat je in Mythic+ je kicks steeds tussendoor doet, niet alleen als niemand heling nodig heeft (GEMETEN). Voor een beginnerskaart is "nobody needs healing" goed genoeg (AFGELEID). |
| S1 | OK | Renewing Mist heeft 2 charges, 9 s oplaadtijd (GEMETEN, SpellCategory 1517). Gidsen: "Renewing Mist at 3 charges" (Icy Veins 30 nov, Wowhead 13 okt), "always on cooldown" (Method 7 dec) (GEMETEN). Waar die 3e charge vandaan komt (talent): NIET GEMETEN. Tekst "charges niet vol laten staan" klopt bij 2 en bij 3 (AFGELEID). |
| S2 | OK | Rushing Wind Kick vooral in raid, Rising Sun Kick in Mythic+: Method 7 dec (GEMETEN). Rushing Wind Kick vervangt RSK: TraitDefinition 133028, OverridesSpellID=107428 (GEMETEN). Rising Mist maakt Renewing Mist en Enveloping Mist langer: DB2 (GEMETEN). Werkt ook met Rushing Wind Kick: Method 7 dec "Wherever a tooltip specifies Rising Sun Kick it will also work for Rushing Wind Kick" (GEMETEN). |
| S3 | OK | Thunder Focus Tea op Renewing Mist: Icy Veins 30 nov ("Most of your Thunder Focus Tea casts should be used on Renewing Mist") en Method 7 dec ("whenever possible on Renewing Mist") (GEMETEN). +10 s: DB2 $s3 = 10000 (GEMETEN). Let op voor ronde B: Wowhead 13 okt zet in Mythic+ Thunder Focus Tea op Rising Sun Kick (GEMETEN). Twee nieuwere gidsen zeggen Renewing Mist, dus OK (AFGELEID). |
| S4 | OK | Vivify als iemand bijna doodgaat: Icy Veins raid #1, Method regel 1 (GEMETEN). Sheilun's Gift in Mythic+: Method 7 dec, Wowhead 13 okt Mythic+ #1 (GEMETEN). Sheilun's Gift 129742 vervangt Vivify (GEMETEN, TraitDefinition). Life Cocoon voor noodgevallen: Icy Veins Mythic+ #1, Method (GEMETEN). |
| S5 | TWIJFEL | Tiger Palm en Blackout Kick als vulling: Method regel 6, Icy Veins raid #10 (GEMETEN). Hits helen: Ancient Teachings, tot 5 gewonde bondgenoten (GEMETEN, DB2). Maar: in Mythic+ zetten Icy Veins 30 nov ("Spinning Crane Kick bij 5+ vijanden", en "The bulk of your healing is going to be done through Spinning Crane Kick via Way of the Crane") en Wowhead 13 okt ("Spinning Crane Kick at 5+ targets") Spinning Crane Kick erbij (GEMETEN). Dat staat niet op de kaart. Geen fout, wel een gat voor dungeonspelers (AFGELEID). |
| AOE | OK | Revival of Restoral voor de hele groep; Yu'lon in raid, Chi-Ji in Mythic+; niet alles tegelijk: Method 7 dec (GEMETEN). Revival en Restoral zijn twee losse talenten (TraitDefinition 129757 en 129756, geen override) (GEMETEN). |
| MISTAKE | TWIJFEL | "drink it before you reach 20 stacks" klopt niet precies. Mana Tea kan maximaal 20 stapels hebben: SpellAuraOptions 115867 CumulativeAura=20 (GEMETEN). Gidsen: "Mana Tea if at 20 stacks" (Icy Veins 30 nov, Wowhead 13 okt) en "never overcap Mana Tea stacks" (Wowhead 13 okt) (GEMETEN). Dus drinken BIJ 20, niet ervoor. Stapels boven 20 gaan verloren (AFGELEID uit het maximum). |
| HERO1 | OK | Conduit of the Celestials "best choice" voor raid en Mythic+: Icy Veins 30 nov (GEMETEN). Method 7 dec: Master of Harmony vooral voor schade in Mythic+ (GEMETEN); "best this season" blijft redelijk (AFGELEID). Lopen tijdens Celestial Conduit: DB2 "You may move while channeling" (GEMETEN). Strength of the Black Ox: Enveloping Mist 50% sneller ($s1 = -50) en schild op 5 bondgenoten (443113 $s3 = 5) (GEMETEN); "twice as fast" volgt uit -50% casttijd (AFGELEID). "use it when damage comes": Wowhead 13 okt "Hold healing procs (like Spiritfont, Strength of the Black Ox) for heavier incoming damage" (GEMETEN). Icy Veins zet het gewoon in de prioriteit (#9 raid) (GEMETEN): geen tegenspraak, wel minder streng. |
| HERO2 | OK | Harmonic Surge 1270958: Thunder Focus Tea geeft charges, de volgende Tiger Palm of Vivify gebruikt ze (GEMETEN, DB2). Aspect of Harmony 450508: na Thunder Focus Tea put je uit opgeslagen vitality (GEMETEN, DB2). Method 7 dec: Thunder Focus Tea start de heal en schade van Aspect of Harmony (GEMETEN). |
| W1 | OK | Renewing Mist springt naar een ander gewond doelwit als het doel vol is (GEMETEN, DB2-tekst). Vivify heelt iedereen met Renewing Mist via Invigorating Mists (GEMETEN, DB2). "more mists means bigger group heals" (AFGELEID). |
| W2 | OK | Rising Mist: +4 s per keer, tot 100% van de oorspronkelijke duur erbij (GEMETEN, DB2 $s1/$s2). "up to twice their normal length" (AFGELEID uit 100%). Rapid Diffusion 388847: RSK en Enveloping Mist geven 6 s Renewing Mist op een bondgenoot (GEMETEN, DB2). |
| W3 | OK | Thunder Focus Tea: geen global cooldown (SpellCooldowns StartRecoveryTime=0) en +10 s op Renewing Mist (GEMETEN, DB2). Icy Veins 30 nov: niet op de GCD (GEMETEN). |
| W4 | OK | Vivify zie W1. Life Cocoon: absorbeert schade, +heal-over-time, geen global cooldown (StartRecoveryTime=0) (GEMETEN, DB2). Icy Veins 30 nov: 12 s, +50% heal-over-time (GEMETEN). |
| W5 | OK | Ancient Teachings: Tiger Palm, Blackout Kick en RSK helen tot 5 gewonde bondgenoten voor 25% van de schade (GEMETEN, DB2). Geen mana: SpellPower heeft voor Tiger Palm alleen een Energy-rij zonder spec-eis en voor Blackout Kick alleen een Chi-rij voor Windwalker (137025); RSK kost Mistweaver 2,5% mana (aura 137024 = "Mistweaver Monk") (GEMETEN). Dat Tiger Palm voor Mistweaver dus niets kost: AFGELEID (Mistweaver heeft geen Energy-balk). Tiger Palm laat de volgende Blackout Kick extra slaan (tot 4 stapels), Blackout Kick kan RSK klaarzetten (12%): Teachings of the Monastery (GEMETEN, DB2). |
| WAOE | OK | Revival: heelt de groep, wist 3 schadelijke Magic-effecten en alle Poison en Disease (GEMETEN, DB2 $s4 = 3). De afstand ("near you") heb ik NIET GEMETEN. Yu'lon heelt vanzelf (Soothing Breath), Chi-Ji heelt via Gust of Mists uit Blackout Kick, RSK en Spinning Crane Kick (GEMETEN, DB2 en Icy Veins 30 nov). "only while you keep kicking" klopt (AFGELEID). Spreiden: Method regel 4 (GEMETEN). |
| TERMS | OK | Zelfde feiten als W1 (GEMETEN, DB2). |

## Quiz-nazicht

Regel uit de code (GEMETEN, `PlayCards.lua` r.610-674): de vraag is de laatste `{SPELL}` van de stap, of `quizAnswer[stap]`. Staat die vaker dan 1x in de stap, dan kiest de code van achter naar voren een spell die 1x staat. Op max level slaat de code een antwoord over dat de speler niet kent.

| Stap | Gevraagde spell | 1x in de stap? | Zinvol? |
|---|---|---|---|
| S1 | 115151 Renewing Mist (laatste spell) | ja | ja |
| S2 | 107428 Rising Sun Kick (`quizAnswer[2]`) | ja (467307 en 274909 ook elk 1x) | ja |
| S3 | 116680 Thunder Focus Tea (`quizAnswer[3]`) | ja (115151 ook 1x) | ja |
| S4 | 116849 Life Cocoon (laatste spell) | ja | ja ("Really bad?") |
| S5 | 100784 Blackout Kick (laatste spell) | ja | redelijk |
| AOE | 115310 Revival (`quizAnswer.AOE`) | ja | ja |

Opmerkingen (AFGELEID uit de code, niet in het spel getest):
- AOE: een speler met Restoral (en dus zonder Revival) op max level krijgt deze vraag niet. Revival en Restoral zijn losse talenten zonder override (GEMETEN, TraitDefinition). De code zet het antwoord dan op nil en slaat de vraag over (r.653-655, r.677). Dat werkt zoals bedoeld.
- S2: met Rushing Wind Kick wordt 107428 vervangen (OverridesSpellID=107428, GEMETEN). De code vraagt ook `IsSpellKnownOrOverridesKnown`, dus 107428 telt waarschijnlijk als bekend. In het spel NIET GEMETEN.
- Als het S5-voorstel hieronder wordt overgenomen, vraagt de quiz in S5 voortaan 101546 Spinning Crane Kick (laatste spell). Wil je de vraag houden zoals hij is, zet dan `quizAnswer[5] = 100784`.

## Spell-id's (DB2 retail 12.1.7.71423, GEMETEN)

| Id | Naam | Opmerking |
|---|---|---|
| 115151 | Renewing Mist | baseline spec 270; 2 charges, 9 s; kost 1,8% mana |
| 116670 | Vivify | groepsheal via talent Invigorating Mists 274586; kost Mistweaver 3% mana |
| 107428 | Rising Sun Kick | kost Mistweaver 2,5% mana |
| 100780 | Tiger Palm | geen mana-rij |
| 100784 | Blackout Kick | geen mana-rij voor Mistweaver |
| 467307 | Rushing Wind Kick | talent 133028 vervangt 107428 |
| 274909 | Rising Mist | +4 s, tot +100% duur |
| 116680 | Thunder Focus Tea | geen GCD; Renewing Mist +10 s |
| 399491 | Sheilun's Gift | talent 129742 vervangt Vivify |
| 116849 | Life Cocoon | geen GCD |
| 115310 | Revival | talent 129757 |
| 388615 | Restoral | talent 129756 |
| 322118 | Invoke Yu'lon, the Jade Serpent | |
| 325197 | Invoke Chi-Ji, the Red Crane | |
| 115294 | Mana Tea | max 20 stapels (115867); talent is 115869 |
| 443028 | Celestial Conduit | lopen mag tijdens de channel |
| 443112 | Strength of the Black Ox | de buff; het talent is 443110 |
| 124682 | Enveloping Mist | |
| 388847 | Rapid Diffusion | 6 s Renewing Mist |
| 101546 | Spinning Crane Kick | alleen voor het S5-voorstel; heeft een Mistweaver-manarij (1%, aura 137024) |

## Wat NIET gemeten is

- Niets in het spel getest (geen client).
- Of alle genoemde talent-nodes in de huidige TraitTree zitten. Ik zag alleen dat TraitDefinition en TraitNodeEntry bestaan.
- Waar de 3e charge van Renewing Mist vandaan komt (de gidsen zeggen 3, DB2 basis 2).
- Dat Tiger Palm voor Mistweaver echt niets kost (alleen afgeleid: de Energy-rij heeft geen spec-eis en Mistweaver heeft geen Energy).
- De afstand van Revival ("near you").
- Het spell-id van Way of the Crane (Icy Veins noemt het voor Mythic+).
- Hoe de quiz zich in het spel gedraagt met Rushing Wind Kick of Restoral.

## Voorstellen (enUS)

1. **MISTAKE** (sterk advies, TWIJFEL)
   - Nu: `Forgetting {SPELL:115294}: drink it before you reach 20 stacks, or you run out of Mana later.`
   - Voorstel: `Forgetting {SPELL:115294}: drink it once it has 20 stacks. It cannot hold more, and you run out of Mana later.`

2. **S5** (keuze voor ronde B, TWIJFEL)
   - Nu: `Nobody needs healing? {SPELL:100780} and {SPELL:100784} on the enemy: your hits heal friends a bit.`
   - Voorstel: `Nobody needs healing? {SPELL:100780} and {SPELL:100784} on the enemy: your hits heal friends a bit. 5 or more enemies in a dungeon? {SPELL:101546}.`
   - Quiz: dan vraagt S5 naar 101546. Of zet `quizAnswer[5] = 100784` om de vraag gelijk te houden.
   - Als dit erin komt, kan EASY stap 3 hetzelfde stukje krijgen (niet verplicht, EASY zit niet in de quiz).

3. **Bronregel**
   - `source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",`

4. **why** (alleen als ronde B het bevestigt)
   - `why = { checked = "2026-12-14", interface = 120107 },` (zonder `stampOnly`).

Kleine punten voor ronde B (geen voorstel, wel even naar kijken):
- S3: Wowhead (13 okt) zet Thunder Focus Tea in Mythic+ op Rising Sun Kick. Icy Veins (30 nov) en Method (7 dec) zeggen Renewing Mist. Ik hield de nieuwste bronnen aan.
- HERO1: Celestial Conduit stopt als je andere heal- of schade-spells cast (DB2-tekst, GEMETEN). De kaart zegt alleen dat je mag lopen. Eventueel toevoegen: "Other spells stop it."
