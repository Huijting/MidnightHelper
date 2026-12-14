# Ronde B — speelkaart 256 Discipline Priest (12.1.7, interface 120107)

Datum: 14 dec 2026. Onafhankelijke controle van `RONDE_A_256_DISC_PRIEST.md`.
Alleen gelezen. Geen code, locales of git aangeraakt. `_probe.py` niet gebruikt.

## Kort

- Geen tekst hoeft te veranderen. A's "OK" klopt bij alle steekproeven.
- De quiz moet wel anders: `quizAnswer = { [2] = 17, [3] = 47540, [4] = 585, AOE = 194509 },`
- A spreekt zichzelf niet tegen. 17 is nu een goed antwoord in S3. Maar zodra S2 naar 17 vraagt, vraagt S3 het
  nog een keer. Daarom schuift S3 door naar Penance (47540).
- Bronregel: `source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",`
  en `why = { checked = "2026-12-14", interface = 120107 },` (stampOnly eruit).

## Bronnen (alle drie zelf geopend op 14 dec 2026)

- Icy Veins (Clandon), rotatie- en talentpagina: "Last Updated: Nov 30, 2026". GEMETEN.
- Method (Grafe), playstyle- en talentpagina: "Patch 12.1.7 Last Updated: 10th Dec, 2026". GEMETEN.
- Wowhead (AutomaticJak), talentpagina: "Updated: 2026/10/13". GEMETEN.
- Blizzard DB2, build 12.1.7.71423 (cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`).

## 1. De quiz: welke id staat waar, en hoe vaak

Zo werkt de quiz (gelezen in `Modules/PlayCards.lua`, `ns.GetPlayCardQuiz`):
- Het antwoord is `quizAnswer[stap]`. Staat er niets, dan is het de LAATSTE `{SPELL:id}` in de stap.
- Op max level, met je eigen spec, wordt een stap stil overgeslagen als `ns.PlayCardKnowsSpell(antwoord)` nee zegt.
  Er is geen reserve-antwoord.
- Foute keuzes = spells uit de rest van de kaart, min het antwoord, min elke id uit dezelfde stap.

Tellingen in `Locales/enUS.lua` (GEMETEN):

| Stap | id's (aantal) | laatste id = standaard-antwoord |
|---|---|---|
| S2 | 17 (1x), 81749 (1x), 1253593 (1x) | 1253593 Void Shield |
| S3 | 8092 (1x), 47540 (1x), 17 (1x), 32379 (1x) | 32379, maar nu staat `[3] = 17` |
| S4 | 585, 186263, 2061 (elk 1x) | 2061, nu staat `[4] = 585` |
| AOE | 194509, 81749, 472433 (elk 1x) | 472433, nu staat `AOE = 194509` |

Waarom S2 nu stil wegvalt:
- Void Shield (1253593) is een tijdelijke knopwissel. Het is geen talent dat je leert. GEMETEN in DB2:
  - SpellEffect-rij 1259449 op spell 1253591 heeft aura 332 (knop vervangen): 17 wordt 1253593.
  - 1253591 = de buff "Next Power Word: Shield is upgraded to Void Shield." Hij duurt 30 seconden
    (SpellMisc DurationIndex 9 = 30000 ms) en stapelt tot 2 (SpellAuraOptions CumulativeAura = 2).
  - 1253593 staat niet in TraitDefinition. Positieve controle in dezelfde zoekactie: 1253590 en 1253827 wel.
  - 1253593 staat ook niet in SpecializationSpells. Positieve controle: spec 256 heeft daar 13 rijen, met 47540.
- Dus "weet de speler 1253593?" zegt buiten de proc vrijwel zeker nee. Dan wordt S2 overgeslagen. AFGELEID.
  NIET GEMETEN in de client.

De nieuwe regel en waarom:
- `[2] = 17`: Power Word: Shield is een vaste spell en staat 1x in S2. AFGELEID dat de speler hem kent.
- `[3] = 47540`: als S3 op 17 bleef, vroeg de quiz twee keer naar Power Word: Shield. Penance staat 1x in S3,
  hoort bij spec 256 (GEMETEN in SpecializationSpells), en is de spell die W3 uitlegt.
- `[4] = 585` en `AOE = 194509` blijven zoals ze zijn.
- Foute keuzes met de nieuwe antwoorden (AFGELEID uit de code):
  - S2 (antwoord 17): 589, 8092, 47540, 32379, 585, 186263, 2061, 194509, 472433. Geen daarvan is "een schild dat
    Void Shield wordt".
  - S3 (antwoord 47540): 589, 81749, 1253593, 585, 186263, 2061, 194509, 472433. Geen daarvan "slaat hard als hij
    klaar is" zoals Penance.

## 2. Steekproef van de teksten

| Sleutel | Oordeel | Bewijs |
|---|---|---|
| S1 (SW:P altijd op de vijand) | OK | Method 10 dec: "Keep your Shadow Word: Pain applied at all times". GEMETEN. |
| S2 (schild geeft Atonement; Void Shield; snel gebruiken) | OK | DB2 81749: Power Word: Shield geeft Atonement. DB2 1253590: Penance 25% kans op Void Shield. Buff duurt 30 s (zie boven). Icy 30 nov: "Whenever you get a proc, use it before you cast your next Penance". Alles GEMETEN. Kanttekening: Method zegt voor M+ Oracle ook "keep a charge ready for important damage events". "use it soon" blijft goed voor een beginner. AFGELEID. |
| S3 (Mind Blast en Penance als ze klaar zijn; maken je volgende schild sterker; SW:D onder 20%) | OK | Method prioriteit: Mind Blast, Penance, "Shadow Word: Death in execute"; M+: "snipe low-health (<20%) enemies". DB2 1253827: Mind Blast maakt het volgende schild een Void Shield. DB2 390786 en Method: Weal and Woe maakt het schild na Penance groter. GEMETEN. |
| S4 (Smite als niets klaar is; Shadow Mend of Flash Heal) | OK | Method: Smite staat onderaan elke prioriteit. Method: "make use of Shadow Mend"; "Flash Heal is upgraded into Shadow Mend". GEMETEN. |
| AOE (Radiance geeft tot vijf vrienden Atonement; eerst Evangelism) | OK | DB2 194509: "heals the target and $s3 injured allies", effect 2 = 4. Dus doelwit + 4 = 5. DB2 472433: Evangelism doet meteen een Radiance en maakt de volgende 2 instant. Method ramp: Evangelism, dan 2x Radiance, dan Mind Blast en Penance. GEMETEN. |
| MISTAKE (slaan terwijl niemand Atonement heeft) | OK | DB2 81749: "Your spell damage heals all targets affected by Atonement". Geen Atonement = je schade heelt niemand. AFGELEID uit GEMETEN tekst. |
| HERO1 (Voidweaver, best in raids) | OK | Icy 30 nov: "Voidweaver in Raid and Delve content". Method 10 dec: "Raid Voidweaver Recommended". Wowhead 13 okt: Voidweaver "Raid (Best)". Rift volgt de vijand: DB2 447444. Smite wordt Void Blast: DB2 override 585 naar 450215 (rij 1150284). Stilstaan: Method "very important to stand still and chain Void Blast". Dark Energy: DB2 451018 "While Entropic Rift is active, you move $s1% faster"; Method noemt het een Voidweaver-keuze. Alles GEMETEN. |
| HERO2 (Oracle, best in dungeons) | OK, 2 tegen 1 | Icy 30 nov: "Oracle in Mythic+ content". Method 10 dec: "Mythic+ Oracle Recommended". Wowhead 13 okt: "Voidweaver is a stronger overall hero talent for both raiding and mythic+". Alles GEMETEN. De twee nieuwste bronnen winnen. AFGELEID. |
| HERO2 (Penance krijgt een tweede lading) | OK | DB2 1248423: "Penance gains an additional charge". Via TraitDefinition 122298, TraitNodeEntry 117286, TraitNode 94683 zit hij in TraitSubTree 20 = Oracle. Method: "giving it an extra charge with Guiding Light". GEMETEN. |
| HERO2 (schild direct na elke Penance) | OK | Method: "weave a Power Word: Shield (or Void Shield) in right after your Penance casts". GEMETEN. Method waarschuwt dat dit veel mana kan kosten. |

## 3. Wat ik NIET heb gemeten

- Of de client voor 1253593 echt "niet gekend" zegt. Dat moet in het spel blijken.
- De andere sleutels buiten de steekproef (W1-W4, behalve W3 kort gelezen). A's oordeel daar niet herhaald.
- De Wowhead-rotatiepagina. Alleen de talentpagina geopend.
- Of Purge the Wicked Shadow Word: Pain vervangt, en wat de quiz dan in S1 doet. Method en Icy noemen in hun
  rotatie alleen Shadow Word: Pain.
