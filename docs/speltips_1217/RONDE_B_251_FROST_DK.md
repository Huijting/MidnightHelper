# Ronde B: speelkaart 251 Frost Death Knight (patch 12.1.7)

Datum: 14 dec 2026. Ronde B is een eigen controle van ronde A. Ik heb alleen gelezen en gemeten.
Ik heb geen code en geen locales veranderd.

**Uitslag in het kort:** A heeft gelijk. S1 en HERO2 zijn allebei aan te raden, maar zijn geen fouten.
De andere 13 keys kloppen. Er is één kleine aanvulling op HERO2: zeg dat je Frostwyrm's Fury moet nemen.

## Legenda

- **GEMETEN** betekent dat ik het zelf heb gezien: in de DB2-tabellen van build 12.1.7.71423 of in een bron met datum.
- **AFGELEID** betekent dat ik het heb beredeneerd uit wat ik heb gemeten.
- **NIET GEMETEN** betekent dat ik het niet heb kunnen zien. Dat zeg ik dan ook.
- **BEVESTIGD** betekent dat A gelijk heeft. **ANDERS** betekent dat ik iets anders vind.
- De DB2 staat in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`. Die heb ik direct gelezen.

## Bronnen die ik zelf heb gelezen

| Bron | Datum | Schrijver | Hoe |
|---|---|---|---|
| Icy Veins Frost DK rotatie | "Last Updated: Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Taeznak | Exa, de hele pagina |
| Method Frost DK Playstyle and Rotation | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | Taeznak | Exa, de hele pagina |
| Wowhead Frost DK Rotation Guide | "Updated: 2026/10/13", Midnight Season 2 | khazakdk | Exa, de hele pagina |
| DB2 12.1.7.71423 | build van 12.1.7 | Blizzard | Read en Grep |

- Icy Veins en Method zijn van dezelfde schrijver, Taeznak. Dat is **GEMETEN**, want beide pagina's noemen hem.
  Ze tellen dus als één stem. Wowhead (khazakdk) is de tweede stem.
- De Wowhead-basics van 8 dec heb ik zelf **NIET GEMETEN**. Die heeft alleen A gelezen.
- De patchnotes en hotfixes van 12.1.7 heb ik zelf **NIET GEMETEN**. Icy Veins (30 nov) en Method (2 dec) zeggen
  allebei dat ze 12.1.7 hebben nagelopen. Daarom verwacht ik geen grote verandering. Dat is **AFGELEID**.

## Punt 1: S1, Breath of Sindragosa en 60 Runic Power. BEVESTIGD

De kaart zegt nu: "{SPELL:1249658} goes with it if you have it." Er staat niet bij dat Breath 60 Runic Power kost.

- Breath (1249658) kost 60 Runic Power. **GEMETEN** in DB2 SpellPower: ManaCost 600, PowerType 6. Runic Power
  staat daar keer 10. Icy Veins (30 nov) zegt het ook: "Breath of Sindragosa costs 60 Runic power".
- Je moet Runic Power sparen voor Breath. **GEMETEN** bij Icy Veins (30 nov): "Make sure to pool Runic Power for every
  Pillar of Frost that you are planning to use Breath for, to make sure you have the required 60 to initiate the window!"
- Method (2 dec) zegt het met andere woorden. **GEMETEN**: "Empower Rune Weapon - if you have 2 charges available or if
  Breath of Sindragosa is off cooldown and you do not have 60 runic power".
- De wachttijden zijn: Pillar 45 s, Breath 90 s, Frostwyrm's Fury 90 s. **GEMETEN** in DB2 SpellCooldowns.
  Breath past dus bij elke tweede Pillar. Dat is **AFGELEID**.
- Is "goes with it" dan fout? Nee. Beide knoppen staan op "when ready", dus ze vallen vanzelf samen. Dat is **AFGELEID**.
  Method (2 dec) zegt ook: "You always want to use Breath of Sindragosa in conjunction with Pillar of Frost." **GEMETEN**.
- Mijn oordeel is hetzelfde als dat van A. Er is geen fout, maar het is een goede aanvulling. Wie geen 60 Runic Power
  heeft, kan Breath niet indrukken. Dat is **AFGELEID**.

## Punt 2: HERO2, Rider of the Apocalypse en Frostwyrm's Fury. BEVESTIGD, met één aanvulling

De kaart zegt nu: "Rider of the Apocalypse: no extra button. The horsemen come by themselves; just play the steps above."

- Apocalypse Now (444040) is een talent in de Rider-boom. **GEMETEN** in DB2: TraitDefinition 122650 → entry 117638 →
  node 95041, TraitSubTree 32 = "Rider of the Apocalypse". Het is één knoop zonder keuze.
- De tekst van Apocalypse Now is: "Army of the Dead and Frostwyrm's Fury call upon all 4 Horsemen to aid you for
  ${$s2/1000} sec." Het tweede getal is 20000, dus 20 s. **GEMETEN** in DB2 Spell en SpellEffect.
- Wowhead (13 okt) zegt: "Rider of the Apocalypse wants to use Frostwyrm's Fury as soon as possible after Pillar of
  Frost. Frostwyrm's Fury summons all the Horsemen through Apocalypse Now". **GEMETEN**.
- Method (2 dec) zegt bij Riders: "You want to use Frostwyrm's Fury AFTER Pillar of Frost". **GEMETEN**.
- Icy Veins (30 nov) zegt: "Use Frostwyrm's Fury with each Pillar of Frost window (in a macro with Rider of the
  Apocalypse ...)". **GEMETEN**.
- "Just play the steps above" is niet fout. S1 zet Frostwyrm's Fury al direct na Pillar. Maar de speler leest niet
  waarom dat voor Rider zo belangrijk is. Dat is **AFGELEID**.
- **Wat A niet zag:** S1 zegt "{SPELL:279302} if you took it". Frostwyrm's Fury is een talent en geen basis-spell.
  **GEMETEN**: TraitDefinition 101238, node 76106. Het staat ook niet in SpecializationSpells. Een Rider-speler die het
  talent niet neemt, krijgt Apocalypse Now nooit. A citeert Wowhead met "requires taking Frostwyrm's Fury". Die zin
  heb ik zelf **NIET GEMETEN**, want hij staat op de overzichtspagina en die heb ik niet gelezen. Daarom zet ik "take it"
  in de nieuwe zin. Dat is **AFGELEID** uit de DB2.

## Punt 3: de open punten van A

| Open punt van A | Oordeel | Wat ik zag |
|---|---|---|
| Exterminate geeft Killing Machine | BEVESTIGD | DB2 SpellEffect 441378, index 5 = 100. Dus $s6 = 100% kans op Killing Machine. **GEMETEN**. De zin is "$?c2[and has a $s6% chance to grant Killing Machine,]". Dat c2 Frost is, is **AFGELEID**. |
| "6 Runes" in TERMS | BEVESTIGD | DB2 PowerType RUNES: MaxBasePower 6, DefaultPower 6. **GEMETEN**. Icy Veins zegt "You have a total of 6 Runes". **GEMETEN**. |
| "3 at a time" in TERMS en W4 | BEVESTIGD | Icy Veins (30 nov): "At most, 3 of your runes can be charging up at the same time". **GEMETEN**. |
| "light up" bij Killing Machine en Rime | BEVESTIGD voor het lichtje | DB2 SpellActivationOverlay heeft een rij voor Rime (59052, OverlayFileDataID 450930) en voor Killing Machine (51124, OverlayFileDataID 458740). **GEMETEN**. Welke knop precies oplicht, kan ik niet zien, want de tabel SpellClassOptions zit niet in de cache. Dat het Howling Blast en Obliterate zijn, is **AFGELEID**. |
| Icy Veins en Method zelfde schrijver | BEVESTIGD | Beide pagina's noemen Taeznak. **GEMETEN**. |
| Wowhead-rotatie is van vóór 12.1.7 | BEVESTIGD | "Updated: 2026/10/13". **GEMETEN**. De datum van 12.1.7 zelf heb ik **NIET GEMETEN**. |
| Patchnotes 12.1.7 | NIET GEMETEN | Niet zelf gelezen. Zie hierboven. |

## Wat ik extra vond (A noemde dit niet)

1. Breath geeft zelf een lading Empower Rune Weapon bij de start, en 2 Runes aan het eind. **GEMETEN** in DB2
   1249658: "Grants a charge of Empower Rune Weapon at the start and 2 Runes at the end." Icy Veins zegt erbij: "Make
   sure to never have two charges available before you press Breath." Dit is te diep voor de kaart. Geen wijziging.
2. W1 zegt dat Breath langer duurt bij elke Killing Machine of Rime. **GEMETEN** in DB2 1249658: "Consuming Killing
   Machine or Rime increases the duration by ${$s3/1000}.1 sec". Index 2 = 800, dus 0,8 s per keer. Klopt.
3. W3 zegt dat Frost Strike "sometimes gives you a Rune back". Dat komt van Runic Empowerment (81229). Die zit in de
   basis van spec 251. **GEMETEN** in DB2 SpecializationSpells (rij `,6785,251,81229,0,7`: spec 251, spell 81229). De tekst is: "Each
   Runic Power you spend has a ${$m1/10}.1% chance to instantly grant you a Rune." Method zegt dat Frost Strike daardoor
   63% kans heeft. **GEMETEN**. Klopt dus.
4. W3 zegt dat Empower Rune Weapon Killing Machine en Runic Power geeft. **GEMETEN** in DB2 47568: "...gaining
   ${$1230959s1/10} Runic Power, and grants you Killing Machine." Klopt.
5. MISTAKE: kleine kanttekening. Method zegt het letterlijk: "Howling Blast itself is not worth using as it doesn't do
   enough to justify the 1 rune cost". **GEMETEN**. Maar de Wowhead-rotatie (13 okt) zet een kale "Howling Blast" wel
   als allerlaatste vuller onderaan de lijst, na "Obliterate without Killing Machine". **GEMETEN**. Dat is dus alleen
   als er echt niets anders kan. Voor een eenvoudige kaart blijft MISTAKE goed. Geen wijziging. Dat is **AFGELEID**.
6. HERO1: Method zegt Reaper's Mark liever net vóór Pillar te doen, zodat je in Pillar geen beurt verliest. Icy Veins
   zegt "macro it with your Pillar of Frost", Wowhead "on the same GCD as Pillar of Frost". **GEMETEN**. De kaart
   ("one macro") volgt twee van de drie. Geen wijziging. Reaper's Mark heeft 45 s wachttijd, net als Pillar.
   **GEMETEN** in DB2 SpellCooldowns.
7. S2: Method zet Killing Machine-Obliterate boven Rime-Howling Blast. Wowhead doet het omgekeerd. **GEMETEN**. De kaart
   zet ze in dezelfde stap, dus beide kloppen. Geen wijziging.

## Wat ik niet zelf heb nagelopen

- W1 "sends a frost dragon through the enemies in front of you" en WAOE "ice spikes in a line": **NIET GEMETEN** door
  mij. A gaf ze OK.
- WAOE "4 times as hard": Wowhead (13 okt) zegt "Frostscythe deals four times its normal damage". **GEMETEN**. Het getal
  $s2 in DB2 heb ik **NIET GEMETEN**.

## Quizcontrole

`quizAnswer = { [1] = 51271, [3] = 49143, AOE = 207230 }` blijft **ongewijzigd**.

- Nieuwe S1: {SPELL:51271} staat er één keer in. "Pillar of Frost" staat er niet als los woord in. Goed. **GEMETEN** in
  de zin hieronder.
- HERO2 krijgt geen quiz, dus dubbele spells zijn daar geen probleem.
- Er komen geen nieuwe spell-ID's bij. Alle ID's (51271, 279302, 1249658) staan al op de kaart.

## Eindadvies: de nieuwe zinnen

**S1** (de zin van A, die vind ik goed):

> {SPELL:51271} when ready, then {SPELL:279302} if you took it: your big moment. {SPELL:1249658} goes with it if you have it; keep 60 Runic Power ready for it.

**HERO2** (A plus "take it"):

> Rider of the Apocalypse: no extra button, the horsemen come by themselves. Take {SPELL:279302}: it calls all 4 at once, so use it right after {SPELL:51271}.

De zin van A is ook goed: "Rider of the Apocalypse: no extra button. The horsemen come by themselves, and
{SPELL:279302} calls all 4 at once, so use it right after {SPELL:51271}." Daarin mist alleen "neem het talent".

Alle andere keys blijven zoals ze zijn.

## Stempel

Er zijn twee keuzes:

1. **Mijn advies**, alleen bronnen die ik zelf heb gelezen. Dit is dezelfde stijl als kaart 252:
   ```lua
   source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
   why = { checked = "2026-12-14", interface = 120107 },
   ```
2. **De stempel van A**, met ook de Wowhead-basics van 8 dec. Die heeft alleen A gelezen:
   ```lua
   source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct/8 Dec 2026",
   why = { checked = "2026-12-14", interface = 120107 },
   ```

In beide gevallen gaat `stampOnly` weg, want de tekst verandert.
