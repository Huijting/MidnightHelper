# Ronde A - speelkaart 251 Frost Death Knight - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Ik heb alleen gelezen en gemeten. Ik heb geen code en geen locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2158-2172 (`PLAYCARD_251_*`). Instellingen: `Modules/PlayCards.lua` regels 221-227.
DB2: de CSV's in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`, direct gelezen met Read/Grep.
Ik heb `_probe.py` niet gebruikt.

## Legenda

- **GEMETEN** = ik zag het zelf in een bron met naam en datum, of in de DB2 van build 12.1.7.71423.
- **AFGELEID** = ik heb het beredeneerd uit gemeten dingen.
- **NIET GEMETEN** = ik heb het niet kunnen controleren.
- **OK** = de regel klopt. **TWIJFEL** = de regel klopt grotendeels, maar mist iets of kan beter. **FOUT** = de regel klopt niet.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Runes naar Obliterate, Runic Power naar Frost Strike, en de gratis klappen pakken. Alle drie de gidsen zeggen dit. |
| S1 | TWIJFEL (licht) | Pillar, daarna Frostwyrm's Fury en Breath klopt. Maar Breath kost 60 Runic Power, en dat staat er niet. Wie leeg is, start Breath niet. |
| S2 | OK | Obliterate met Killing Machine. Howling Blast alleen met Rime. |
| S3 | OK | Frost Strike voor Runic Power. Leeg: Empower Rune Weapon. |
| S4 | OK | Gewone Obliterate als er niets anders is. |
| AOE | OK | Vanaf 3 vijanden Frostscythe in plaats van Obliterate, en Glacial Advance in plaats van Frost Strike. |
| MISTAKE | OK | Howling Blast zonder Rime is te zwak. Method en Wowhead zeggen dit letterlijk. |
| HERO1 | OK | Deathbringer: Reaper's Mark samen met Pillar, in één macro. Je krijgt extra Killing Machines. |
| HERO2 | TWIJFEL | "Geen knop, speel gewoon" klopt. Maar Frostwyrm's Fury roept alle 4 de ruiters op (Apocalypse Now). Daarom moet hij direct na Pillar. Dat mist. |
| W1 | OK | Pillar +20% Strength. Frostwyrm's Fury is een kegel voor je. Breath duurt langer per Killing Machine of Rime. |
| W2 | OK | Killing Machine: zekere crit, je kunt er maar 2 hebben, komt vooral van gewone aanvallen. Rime: gratis en sterker, komt van Frost Strike. |
| W3 | OK | Frost Strike kan Rime geven en soms een Rune terug. Empower Rune Weapon geeft Killing Machine plus Runic Power. |
| W4 | OK | Gewone Obliterate is zwak, maar vult Runic Power. Er laden maar 3 Runes tegelijk op. |
| WAOE | OK | Frostscythe-crit met Killing Machine is 4 keer zo hard. Glacial Advance gaat in een lijn. Ga aan de rand staan. |
| TERMS | OK | 6 Runes, er laden er maar 3 tegelijk op. Runes uitgeven vult Runic Power. |

Totaal: **13 OK, 2 TWIJFEL (S1, HERO2), 0 FOUT.**

### Quiz

Regel: de quiz neemt de LAATSTE {SPELL} van een stap, behalve als `quizAnswer` die stap noemt.
Instelling nu: `quizAnswer = { [1] = 51271, [3] = 49143, AOE = 207230 }`. Ik heb het gecontroleerd met de kaarttekst. **GEMETEN.**

| Stap | Antwoord | Waarom OK |
|---|---|---|
| S1 | 51271 Pillar of Frost (via quizAnswer) | Staat 1 keer in de stap. Het woord "Pillar of Frost" staat er niet los in. |
| S2 | 49184 Howling Blast (de laatste) | Staat 1 keer in de stap. Er staat geen losse naam in. |
| S3 | 49143 Frost Strike (via quizAnswer) | Staat 1 keer in de stap. Er staat geen losse naam in. |
| S4 | 49020 Obliterate (de laatste, en de enige) | Staat 1 keer in de stap. |
| AOE | 207230 Frostscythe (via quizAnswer) | Staat 1 keer in de stap. Er staat geen losse naam in. |

De pool is ruim groter dan 3 (12 verschillende spells op de kaart). **GEMETEN.**
Beide voorstellen hieronder houden de quiz goed. In S1 staat 51271 daarna nog steeds 1 keer. HERO2 wordt niet gevraagd. Er komt geen nieuw spell-ID bij. **AFGELEID.**

Spell-ID's: alle 12 bestaan en hebben de goede naam in DB2 SpellName 12.1.7.71423. **GEMETEN.**
Het zijn: 49020 Obliterate, 49143 Frost Strike, 51271 Pillar of Frost, 279302 Frostwyrm's Fury, 1249658 Breath of Sindragosa,
49184 Howling Blast, 47568 Empower Rune Weapon, 207230 Frostscythe, 194913 Glacial Advance, 439843 Reaper's Mark,
51128 Killing Machine en 59057 Rime.

## Per TWIJFEL

### S1 (licht)

- **Kaart zegt:** "{SPELL:51271} when ready, then {SPELL:279302} if you took it: your big moment. {SPELL:1249658} goes with it if you have it."
- **Wat klopt:**
  - Pillar, daarna Frostwyrm's Fury, daarna Breath klopt.
    - Method (2 dec 2026): "always use Breath of Sindragosa in conjunction with Pillar of Frost". **GEMETEN.**
    - De ST-volgorde van Method: Pillar, Frostwyrm's Fury, ERW, Breath. **GEMETEN.**
  - Breath kost 60 Runic Power. **GEMETEN:**
    - DB2 SpellPower voor 1249658: ManaCost 600, PowerType 6 (Runic Power, opgeslagen x10).
    - Icy Veins (30 nov 2026) zegt ook dat Breath 60 Runic Power kost, en dat je daarvoor Runic Power spaart.
  - Method zet ERW vóór Breath "als Breath klaar is en je <60 RP hebt". **GEMETEN.**
  - Wie dat niet weet, drukt Breath met te weinig Runic Power. Of hij verspilt zijn Runic Power vlak ervoor aan Frost Strike. **AFGELEID.**
- **Voorstel enUS:**
  "{SPELL:51271} when ready, then {SPELL:279302} if you took it: your big moment. {SPELL:1249658} goes with it if you have it; keep 60 Runic Power ready for it."
- **quizAnswer:** blijft `[1] = 51271`. 51271 staat na de wijziging nog steeds 1 keer in de stap. Er staat geen losse naam in. **AFGELEID uit de kaarttekst.**

### HERO2

- **Kaart zegt:** "Rider of the Apocalypse: no extra button. The horsemen come by themselves; just play the steps above."
- **Wat klopt:**
  - "Geen extra knop" klopt. **GEMETEN:**
    - Wowhead overzicht (13 okt 2026): Rider "adds no buttons but requires taking Frostwyrm's Fury to activate Apocalypse Now ... little impact on the rotation".
    - DB2 444005 Rider: "Spending Runes has a chance to call forth the aid of a Horsemen".
  - Frostwyrm's Fury roept alle 4 de ruiters tegelijk op. **GEMETEN:**
    - DB2 444040 Apocalypse Now: "Army of the Dead and Frostwyrm's Fury call upon all 4 Horsemen to aid you for ${$s2/1000} sec."
    - Wowhead rotatie (13 okt 2026): "Rider of the Apocalypse wants to use Frostwyrm's Fury as soon as possible after Pillar of Frost. Frostwyrm's Fury summons all the Horsemen through Apocalypse Now".
    - Method (2 dec 2026): bij Rider gaat Frostwyrm's Fury NA Pillar.
    - Icy Veins (30 nov 2026): Frostwyrm's Fury "in a macro with Rider of the Apocalypse".
  - "Just play the steps above" is dus net te kort. Voor Rider is het moment van Frostwyrm's Fury het belangrijkste. **AFGELEID.**
- **Voorstel enUS:**
  "Rider of the Apocalypse: no extra button. The horsemen come by themselves, and {SPELL:279302} calls all 4 at once, so use it right after {SPELL:51271}."
- **quizAnswer:** niet nodig. HERO-regels worden niet gevraagd. Er komt geen nieuw spell-ID bij. **AFGELEID uit `GetPlayCardQuiz`.**

## Wat per OK-regel gemeten is

- **IDEA:** de prioriteit van Icy Veins (30 nov), Method (2 dec) en Wowhead (13 okt) draait om Obliterate (Runes) en Frost Strike (Runic Power), plus Killing Machine en Rime. **GEMETEN.**
- **S2:**
  - Obliterate met Killing Machine staat hoog bij alle drie. **GEMETEN.**
  - Howling Blast alleen met Rime: Icy Veins zegt "Rime is the only time to use Howling Blast". **GEMETEN.**
  - Of de knop echt "oplicht" (proc glow / overlay) is **NIET GEMETEN.**
- **S3:**
  - Frost Strike is de Runic Power-spender. **GEMETEN.**
  - Method zet ERW pas bij <35 RP. Dat past bij "Out of Runic Power?". **GEMETEN.**
- **S4:** Obliterate zonder Killing Machine staat bij alle drie laag in de rij, maar zit er wel in. **GEMETEN.**
- **AOE:**
  - Vanaf 3 doelen Frostscythe en Glacial Advance. Dit staat bij Icy Veins (changelog 31 aug), Method en Wowhead. **GEMETEN.**
  - Frostscythe is een talent: het staat niet in SpecializationSpells, en Icy Veins noemt het een talent. **AFGELEID.**
  - Glacial Advance is baseline: het staat in SpecializationSpells. **GEMETEN.**
- **MISTAKE:**
  - Method: "Howling Blast itself is not worth using as it doesn't do enough to justify the 1 rune cost". **GEMETEN.**
  - Wowhead basics (8 dec 2026): "Only use Howling Blast with Rime: Howling Blast is incredibly weak by itself." **GEMETEN.**
- **HERO1:**
  - Icy Veins: Reaper's Mark in een macro met Pillar. Je krijgt twee Exterminates en twee Killing Machines. **GEMETEN.**
  - Wowhead: Reaper's Mark "on the same GCD as Pillar of Frost". **GEMETEN.**
  - DB2 441378 Exterminate geeft Killing Machine. **GEMETEN**, maar de 100% leunt op mijn lezing van de kolom (zie ronde B).
- **W1:**
  - Pillar: +20% Strength, 12 s, cooldown 45 s. Bron: DB2, en Icy Veins (30 nov). **GEMETEN.**
  - Frostwyrm's Fury is een kegel voor je, cooldown 90 s. Bron: DB2. **GEMETEN.**
  - Breath duurt 0,8 s langer per verbruikte Killing Machine of Rime. Bron: DB2 1249658. **GEMETEN.**
- **W2:**
  - Killing Machine stapelt tot 2: DB2 51124 CumulativeAura = 2. **GEMETEN.**
  - Killing Machine komt van crits van gewone aanvallen (auto-attack): Icy Veins. **GEMETEN.**
  - Rime: 45% kans van Frost Strike en Glacial Advance. 59052 maakt Howling Blast gratis en +275%. Bron: DB2. **GEMETEN.**
- **W3:**
  - Runic Empowerment 81229: 1,8% kans op een Rune per RP. Frost Strike kost 35 RP, dus ongeveer 63% per Frost Strike (Method). **GEMETEN.**
  - Empower Rune Weapon geeft Killing Machine en Runic Power. Bron: DB2, en Icy Veins (KM + 40 RP). **GEMETEN.**
- **W4:**
  - Er laden maar 3 Runes tegelijk op: Icy Veins. **GEMETEN.**
  - Een gewone Obliterate vult Runic Power. **AFGELEID** (Runes uitgeven geeft RP).
- **WAOE:**
  - Frostscythe-crit met Killing Machine is 4 keer zo hard: DB2 51128 effect-index 1 = 4, en Icy Veins. **GEMETEN.**
  - Ga aan de rand staan en kijk naar de groep: Icy Veins. **GEMETEN.**
- **TERMS:**
  - Er laden 3 Runes tegelijk op: Icy Veins. **GEMETEN.**
  - "6 Runes" heb ik deze ronde niet apart in DB2 nagekeken. **NIET GEMETEN** (wel een bekend basisgegeven).
- **Patch en hotfixes:**
  - Blizzard hotfixes 2-11 dec 2026: het enige DK-punt is "Fixed an issue that prevented Death Knights from being able to Runeforge" (2 dec). Er zijn geen Frost-spellwijzigingen. **GEMETEN.**
  - In de 12.1.7-patchnotes (Wowhead) zag ik in de inhoudsopgave geen hoofdstuk Classes. **GEMETEN**, maar alleen via de zoek-highlights.
  - In de 12.1-notes (6 aug 2026) ging Pillar van 30% naar 20%. De kaart zegt geen getal, dus dat is OK. **GEMETEN.**

## Nieuwe bronregel en why-stempel

```lua
source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct/8 Dec 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

## Notities voor ronde B

1. Icy Veins en Method hebben dezelfde schrijver (Taeznak). Ze zijn dus niet onafhankelijk. Wowhead (khazakdk) is de enige andere stem.
2. De Wowhead-rotatie is van 13 okt 2026. Dat valt binnen Season 2, maar is van vóór 12.1.7.
3. Dat knoppen "oplichten" (S2, W3 "light up") is **NIET GEMETEN** met de SpellOverlay-data.
4. Exterminate 441378: s6 = 100 (100% kans op Killing Machine) hangt af van mijn kolomlezing. Graag nameten.
5. 434765 index 0 = 40 is waarschijnlijk het aantal stacks van Reaper's Mark. Dat is niet bevestigd en staat niet op de kaart.
6. Breath heeft 90 s cooldown en Pillar 45 s. Breath past dus bij elke tweede Pillar. De kaart zegt "goes with it". Bekijk of dat misleidt. **AFGELEID.**
7. Icy Veins noemt de tweede Frostwyrm's Fury (de recall bij 50%, ongeveer 12 s later). Die staat niet op de kaart. Waarschijnlijk is dat te diep voor een beginnerskaart.
8. De volgorde van Frost Strike en ERW verschilt per gids. Het is goed dat de kaart dat niet precies vastlegt.
9. Frostbane (bij 5 Razorice) staat in de Icy Veins- en Wowhead-rij, maar niet op de kaart. Waarschijnlijk is dat bewust, want het is te diep.
10. De 12.1.7-patchnotes zag ik alleen via de inhoudsopgave in zoekresultaten. Ik heb de volledige tekst niet gelezen.
11. "6 Runes" (TERMS) is niet in DB2 nagekeken.

## Brontabel

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| DB2 SpellName / Spell / SpellEffect / SpellPower / SpellAuraOptions / SpecializationSpells | build 12.1.7.71423 | Alle 12 ID's en namen. KM max 2, KM-Frostscythe x4, Rime 45%/+275%, Pillar 20%/45 s, FWF 90 s, Breath 60 RP/90 s/+0,8 s, Apocalypse Now 444040, Rider 444005, Exterminate 441378, Glacial Advance baseline | GEMETEN |
| Icy Veins Frost DK (Taeznak) | Last Updated 30 nov 2026, "Reviewed for Patch 12.1.7" | ST-prioriteit, Rime-only Howling Blast, AoE vanaf 3, aan de rand staan, 3 Runes tegelijk, Breath 60 RP, Reaper's Mark-macro, FWF bij Pillar | GEMETEN |
| Method Frost DK (Taeznak) | 2 dec 2026, 12.1.7 | ST-prioriteit, Howling Blast zonder Rime niet waard, Runic Empowerment 1,8%/RP, Breath met Pillar, FWF na Pillar (Rider), Reaper's Mark met Pillar | GEMETEN |
| Wowhead Frost DK rotatie (khazakdk) | 13 okt 2026, Midnight Season 2 | Deathbringer-prioriteit, AoE vanaf 3, FWF nooit zonder Pillar, FWF roept alle ruiters op (Rider) | GEMETEN |
| Wowhead Frost DK overzicht | 13 okt 2026 | Rider voegt geen knoppen toe, Apocalypse Now via FWF | GEMETEN |
| Wowhead Frost DK basics | 8 dec 2026 | "Only use Howling Blast with Rime" | GEMETEN |
| Blizzard hotfixes | 2-11 dec 2026 | Alleen de Runeforge-fix voor DK, geen Frost-wijziging | GEMETEN |
| Wowhead patchnotes 12.1.7 | dec 2026 | Geen hoofdstuk Classes in de inhoudsopgave | GEMETEN (alleen zoek-highlights) |
| Patchnotes 12.1 | 6 aug 2026 | Pillar 30% naar 20% | GEMETEN |
