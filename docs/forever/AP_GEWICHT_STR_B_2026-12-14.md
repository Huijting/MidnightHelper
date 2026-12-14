# Wat is 1 Attack Power waard? (ronde B, 14 dec 2026)

Dit is de onafhankelijke controle van ronde A (`AP_GEWICHT_STR_A_2026-12-14.md`).
Ik heb niets in code of git veranderd. `tools/_probe.py` heb ik niet gebruikt. De DB2-tabel heb ik direct uit de cache gelezen.
Van `docs/` heb ik alleen het A-verslag gelezen.

Labels per bewering:
- GEMETEN = zelf gezien in een bron of bestand, met datum.
- AFGELEID = door mij bedacht uit wat ik zag.
- NIET GEMETEN = niet gecontroleerd.

## 1. Kort antwoord

| Rol | Mijn advies `minor.ATTACK_POWER` (Strength = 1) | t.o.v. A |
|---|---|---|
| Warrior Arms/Fury | 0,45 in rij `WARRIOR` (regel 51) | OK |
| Warrior Protection | 0,45, via dezelfde rij `WARRIOR`. Die rij rekent nu al voor Prot. Niets in `TANK.WARRIOR` zetten. | FOUT (de plek, niet het getal) |
| Paladin Retribution | 0,45 in `PALADIN` (regel 55) en `BY_TREE.PALADIN[3]` (regel 144-146) | OK (0,45 past beter dan 0,42) |
| Shaman Enhancement | 0,45 in `SHAMAN` (regel 78) en `BY_TREE.SHAMAN[2]` (regel 160-162) | OK (de twijfel van A over "één bron" is weg: 8 bronnen) |

Alle vier de adviezen zijn AFGELEID uit de bronnen hieronder.
0,5 is niet fout, maar 0,45 past beter bij de andere gewichten in die rijen (zie 3.5).

## 2. Vraag 1: geeft 1 Strength 2 AP en 1 Agility 0 AP?

GEMETEN. Bestand `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\1.60.1.71346\ChrClasses.enUS.csv`, gelezen op 14 dec 2026:

| Klasse | AttackPowerPerStrength | AttackPowerPerAgility | RangedAttackPowerPerAgility |
|---|---|---|---|
| Warrior (ID 1) | 2 | 0 | 2 |
| Paladin (ID 2) | 2 | 0 | 0 |
| Shaman (ID 7) | 2 | 0 | 0 |
| Druid (ID 11, ter vergelijking) | 2 | 0 | 0 |
| Hunter (ID 3) en Rogue (ID 4), ter controle | 1 | 1 | 2 |

Dus ja: 1 Strength = 2 melee AP, 1 Agility = 0 melee AP, voor Warrior, Paladin en Shaman. A heeft dit goed.
De Hunter- en Rogue-rij laten zien dat de kolommen echt verschillen per klasse (positieve controle).

De gidsen zeggen hetzelfde (GEMETEN, gelezen 14 dec 2026):
- Icy Veins Arms Warrior (4 nov 2026): "Each point of Strength gives a Warrior 2 melee Attack Power". Agility geeft "no melee Attack Power". Met Kings: 20 Str wordt 22 Str, dat is 44 AP.
- Wowhead Fury Warrior (10 dec 2026): "2 melee Attack Power per point of Strength".
- Icy Veins Retribution (bijgewerkt 23 nov 2026, Meyra): "Each point of Strength is converted to two points of Attack Power".
- timesaver Retribution (5 dec 2026): Agility geeft "no Attack Power for a Paladin".
- Icy Veins Enhancement (7 dec 2026, Wordup): "Strength provides 2 Attack Power per point", met Kings "roughly 2.2 AP per point". Agility "does not provide Attack Power for Enhancement".
- SixtySim Enhancement (13 dec 2026): "Strength converts at 2 attack power, and Blessing of Kings lifts it 10 %, hence its 2.2". Agility geeft "no attack power".

Kleine noot (GEMETEN getal, AFGELEID gevolg): een Warrior krijgt wel 2 ranged AP per Agility. Dat telt alleen voor bogen en geweren, niet voor melee.

## 3. Vraag 2: kloppen de getallen van A, en 0,45 of 0,5?

Alle bronnen hieronder zijn gelezen op 14 dec 2026, via de zoekmachine Exa (stukjes tekst van de pagina).
"AP/Str" = 1 AP gedeeld door de waarde van 1 Strength. Die deling is AFGELEID, de getallen ervoor zijn GEMETEN.

### 3.1 Warrior Arms/Fury

| Bron | Datum | Strength | Agility | AP | AP/Str |
|---|---|---|---|---|---|
| wowhandbook Warrior stat priority, Arms | 11 dec 2026, client 71346 | 2,2 | 1,82 | 1 | 0,455 |
| wowhandbook, Fury | 11 dec 2026 | 2,2 | 2,25 | 1 | 0,455 |
| brokenmeta Arms | build 70753 | 2,2 | 1,76 | 1 | 0,455 |
| brokenmeta Fury | build 70753 | 2,2 | 1,63 | 1 | 0,455 |
| timesaver Arms | 5 dec 2026, gewichten 1 dec | 2 | 1,3 | 1 | 0,5 |
| swingtimer stat-weights, Arms | 13 dec 2026, WoWSims Forever b493565, raid buffs | 2,16 | 1,92 | 1 | 0,463 |
| swingtimer, Fury / Fury 2H | 13 dec 2026 | 2,16 | 1,70 / 1,99 | 1 | 0,463 |
| Icy Veins Arms (tekst) | 4 nov 2026 | 2 AP, met Kings 2,2 | 0 AP | - | 0,5 / 0,455 |

De getallen van A voor wowhandbook en brokenmeta Fury komen overeen met wat ik zag (GEMETEN).
Alle bronnen samen: AP is 0,45 tot 0,5 van Strength (AFGELEID).

### 3.2 Paladin Retribution

| Bron | Datum | Strength | Agility | AP | AP/Str |
|---|---|---|---|---|---|
| foreverdb sim Retribution | 13 dec 2026, build 71346 | 2,20 | 1,33 | 1 | 0,455 |
| wowhandbook Paladin stat priority | 13 dec 2026 | 2,43 | 2,07 | 1 | 0,41 |
| brokenmeta Retribution | run 12 dec 2026, build 70753 | 2,4 | 1,89 | 1 | 0,417 |
| SixtySim Retribution | 13 dec 2026 | 1 | 1,19 | 0,41 | 0,41 |
| MythicSim Retribution | 9 dec 2026, build 70707 | 1 | 1,25 | 0,41 | 0,41 |
| timesaver Retribution | 5 dec 2026 | 2 | 1,3 | 1 | 0,5 |
| swingtimer, Ret / Shockadin | 13 dec 2026 | 2,40 / 2,48 | 1,85 | 1 | 0,417 / 0,40 |
| distillnote Retribution (DPS per punt) | 6 dec 2026 | 0,293 | - | 0,133 | 0,454 |

Waarom Ret lager uitkomt dan Warrior:
- GEMETEN: timesaver Ret (5 dec) zegt "Divine Strength adds 10%". SixtySim Ret (13 dec) zegt: "One Strength is two attack power, 2.2 with Blessing of Kings and about 2.4 with Divine Strength 5/5, which every build takes."
- AFGELEID: met Kings en Divine Strength is 1 Str = 2 x 1,1 x 1,1 = 2,42 AP. Dan is AP 0,41 van Strength. Dat is het raid-getal.
- AFGELEID: solo, zonder Kings maar met Divine Strength, is 1 Str = 2,2 AP. Dan is AP precies 0,45 van Strength.
- GEMETEN (code): de kop van `ForeverMainStats.lua` (regel 3-18) zegt dat de rijen gaan over "LEVELING solo".
- AFGELEID: voor MH past 0,45 dus beter dan 0,42. A noemt 0,42 "mag ook". Dat is niet fout, maar het is het raid-getal.
- NIET GEMETEN: vanaf welk level Divine Strength te kiezen is, en of elke Ret het tijdens leveling kiest.
- NIET GEMETEN: of een Paladin in Forever zichzelf Kings kan geven.
- Let op: bij SixtySim en MythicSim is Agility hoger dan Strength. Dat is vreemd. Ik heb die Agility-getallen niet voor mijn advies gebruikt.

### 3.3 Shaman Enhancement

| Bron | Datum | Strength | Intellect | Agility | AP | AP/Str |
|---|---|---|---|---|---|---|
| wowhandbook Shaman stat priority | 13 dec 2026 | 2,2 | 1,99 | 1,32 | 1 | 0,455 |
| brokenmeta Enhancement | run 12 dec 2026 | 2,2 | 2,07 | 1,46 | 1 | 0,455 |
| foreverdb sim Enhancement | 13 dec 2026, build 71346 | 2,00 | 1,20 | 1,71 | 1 | 0,5 |
| MythicSim Enhancement | 9 dec 2026 | 1 | 0,91 | 0,59 | 0,45 | 0,45 |
| SixtySim Enhancement | 13 dec 2026 | 2,20 | 2,63 | 1,62 | 1 | 0,455 |
| timesaver Enhancement | bijgewerkt 8 dec, gecontroleerd 12 dec 2026, gewichten 1 dec | 2 | 1,6 | 1,3 | 1 | 0,5 |
| swingtimer stat-weights | 13 dec 2026 | 2,19 | - | 1,44 | 1 | 0,457 |
| distillnote Enhancement (DPS per punt) | 6 dec 2026 | 0,49 | - | - | 0,223 | 0,455 |
| Icy Veins Enhancement (tekst) | 7 dec 2026 | 2 AP, met Kings ~2,2 | - | 0 AP | - | 0,5 / 0,455 |

A schrijft dat er maar één Enhancement-bron met getallen is. Ik vond er acht, en ze zeggen allemaal 0,45 tot 0,5 (GEMETEN getallen, AFGELEID conclusie). De twijfel van A over Enhancement is dus weg.

### 3.4 Welke buffs zitten in de sims?

- GEMETEN: alleen swingtimer zegt het zelf: "raid buffs", 20.000 gevechten.
- AFGELEID: de bronnen met 2,2 rekenen met Kings (2 x 1,1). De bronnen met 2,0 (timesaver, foreverdb Enhancement) rekenen waarschijnlijk zonder Kings.
- NIET GEMETEN: welke buffs elke andere sim precies aanzet.

### 3.5 Dan 0,45 of 0,5?

Voor 0,5:
- GEMETEN: de kale regel is 1 Str = 2 AP (DB2). Solo heb je vaak geen Kings.
- GEMETEN (code, regel 229 en 234): de beer gebruikt precies de helft (`STRENGTH = 0.45`, `ATTACK_POWER = 0.225`).

Voor 0,45 (AFGELEID, dit weegt voor mij zwaarder):
1. Strength is altijd minstens 2 AP. Elke Str-buff (Kings, Divine Strength) maakt Strength beter, nooit slechter. Met 0,45 wint +10 Str net van +20 AP. Met 0,5 is dat gelijk. Strength laten winnen is nooit fout.
2. Warrior-rij: Agility is de tweede hoofdstat en weegt 0,5 (regel 51, GEMETEN code). In alle Warrior-bronnen is 1 Agility meer waard dan 1 AP (1,3 tot 2,25 AP, GEMETEN). Met AP 0,5 wordt +1 AP even goed als +1 Agility. Met 0,45 blijft Agility boven AP, zoals de sims zeggen.
3. Enhancement na Mental Dexterity: Intellect is dan de tweede hoofdstat (0,5, regel 161, GEMETEN code). In de sims is 1 Intellect 0,91 tot 2,63 AP waard (GEMETEN). Met AP 0,45 blijft Intellect boven AP.
4. De bron van de beer zelf (Method Feral Tank, 11 dec 2026, zoals genoemd in de code-comment regel 229-230) geeft AP 0,22 tegen Str 0,49. Dat is ook 0,45. Die bron heb ik niet zelf gelezen (NIET GEMETEN door mij).
5. Het verschil is klein. Een item met +20 AP krijgt 9 punten in plaats van 10. Het beslist alleen bij bijna-gelijke items.

Advies: 0,45 voor Arms/Fury, Ret en Enhancement. De beer hoeft niet te veranderen: daar is de volgorde Agility 0,5 > Strength 0,45 > AP 0,225 al goed.

## 4. Vraag 3: Protection Warrior

### 4.1 Is er een tweede bron voor level 60? Ja, drie.

| Bron | Datum | Wat de bron geeft | Op schaal Stamina = 1 | AP/Str |
|---|---|---|---|---|
| wowhandbook Warrior, Protection | 11 dec 2026, client 71346 | Defense 1,5, Stamina 1, Agility 0,57, Strength 0,54, AP 0,27, Block Value 0,1 | AP 0,27, Str 0,54 | 0,5 |
| timesaver Protection (level 60) | gewichten 1 dec 2026 | Agility 2,8, Stamina 2,5, Strength 2, Defense 1,8, AP 1, Block Value 0,5, Armor 0,08 | Agi 1,12, Str 0,80, Def 0,72, AP 0,40 | 0,5 |
| MythicSim Protection Warrior (schade/dreiging) | 29 nov 2026, build 70707 | Strength 1, AP 0,44, Agility 0,56 (0,54) | - | 0,44 |
| swingtimer stat-weights, Prot (alleen dreiging) | 13 dec 2026 | Balanced: Str 2,31, Agi 0,88, Sta 0,16. Offensive: Str 2,30, Agi 1,01 (AP = 1) | - | 0,43 |

- GEMETEN: de getallen hierboven.
- AFGELEID: alle vier zeggen dat AP 0,43 tot 0,5 van Strength waard is. Op de schaal Stamina = 1 is AP 0,27 tot 0,40.
- A noemt wowhandbook zwak omdat het een "Leveling"-blad is. GEMETEN: wowhandbook schrijft zelf "Below level 60, the sheets switch to leveling weights." AFGELEID: voor MH, dat helpt bij leveling, is een leveling-blad juist goed en geen zwakte.
- AFGELEID: A schrijft dat Icy Veins/Method AP of Strength laag zetten voor Prot. timesaver zet Strength op 0,80 en AP op 0,40 (Stamina = 1). Dat is niet laag.

### 4.2 Het grote punt: `TANK.WARRIOR` telt niet mee in de berekening

- GEMETEN (code, gelezen 14 dec 2026): `ns.ForeverStatDef` (regel 242-268) geeft de rij `BY_TREE[klasse][richting]`, en anders de klasserij. De beer is de enige uitzondering (alleen DRUID).
- GEMETEN (grep, 14 dec 2026): `BY_TREE` heeft PALADIN (regel 127), SHAMAN (regel 157) en DRUID (regel 187), maar geen WARRIOR. WARRIOR staat alleen op regel 51 (klasserij) en regel 203 (`TANK`).
- GEMETEN (code): dus een Prot Warrior wordt gewogen met `WARRIOR = { main = { "STRENGTH", "AGILITY" }, ... }` (Strength 1, Agility 0,5).
- GEMETEN (code): `ns.ForeverTankStatDef` (regel 270-273) geeft `TANK[klasse]`. Grep vond het alleen in `ForeverDoNow.lua` regel 382 (de tekstregel "als je tankt") en regel 1846 (een debug-regel). De comment op regel 200 zegt: "Text only gets the weapon DPS lead and Armor".
- GEMETEN (code): de quest-hint leest `def.minor` uit `ns.ForeverStatDef` (`ForeverQuestHint.lua` regel 318 en 338-343), niet uit `TANK`.
- AFGELEID: `minor.ATTACK_POWER = 0.27` in `TANK.WARRIOR` zetten doet dus niets. Het advies van A voor Prot verandert niets in het spel.
- AFGELEID: zet 0,45 in de rij `WARRIOR`. Dan krijgt een Prot Warrior vanzelf AP = 0,45 van Strength. Dat past bij alle vier de Prot-bronnen (0,43 tot 0,5).
- Dat de rij `WARRIOR` Strength boven Stamina zet voor een tank, is een oude eigen keuze van MH. Dat valt buiten deze vraag.

### 4.3 Als er later een echte Prot-rij komt (zoals de beer)

- AFGELEID: tel dan Strength en AP samen, nooit AP alleen. Strength geeft 2 AP (GEMETEN, DB2). Als alleen AP telt, scoort +10 Strength 0 en +20 AP wel punten. Dat is omgekeerd.
- AFGELEID: een veilige keuze is de beer kopiëren: `STRENGTH = 0.45`, `ATTACK_POWER = 0.225` (Stamina = 1). Dan is de volgorde Agility 0,5 > Strength 0,45 > AP 0,225. Dat is dezelfde volgorde als wowhandbook en timesaver.
- AFGELEID: de getallen van A (`STRENGTH = 0.54`, `ATTACK_POWER = 0.27`) zijn ook goed. Ze komen uit één bron (wowhandbook).
- Dit is alleen nodig als de bouwers een tank-rij voor de Warrior willen maken. Nu is het niet nodig.

## 5. Vraag 4: wat A fout heeft of mist

1. Prot op de verkeerde plek (zie 4.2). `TANK.WARRIOR` is alleen tekst. De Prot Warrior krijgt het AP-gewicht van de rij `WARRIOR`. (AFGELEID uit GEMETEN code)
2. A schrijft dat de loader `ITEM_MOD_ATTACK_POWER_SHORT` nog moet omzetten naar `ATTACK_POWER`. Dat staat al in de code. GEMETEN (code, 14 dec 2026): `ForeverQuestHint.lua` regel 35:
   `ATTACK_POWER = "ITEM_MOD_ATTACK_POWER_SHORT",`
   De comment op regel 32-34 zegt: "Read for every class; it only COUNTS where a row's `minor` weighs it (the bear)." Dus alleen het getal in `minor` toevoegen is genoeg.
   NIET GEMETEN: of `GetItemStats` die sleutel in het spel echt vult. De code-comment zegt zelf ook "AFGELEID".
3. A vond maar één Enhancement-bron. Ik vond er acht (zie 3.3).
4. A mist een botsing met Agility. De rijen Ret en Enhancement hebben `AGILITY = 0.2` in `minor` (regel 146 en 162, en de klasserijen, GEMETEN code). In alle bronnen is 1 Agility veel meer waard dan 1 AP: 1,3 tot 2,07 AP (GEMETEN). Met AP 0,45 en Agility 0,2 wint +1 AP van +1 Agility. Alle bronnen zeggen het omgekeerde (AFGELEID). Dit hoort niet bij deze vraag. Ik raad aan het apart te laten controleren, en het nu niet te veranderen.
5. A schrijft dat de beer "ongeveer 0,5" van Strength gebruikt. Het is precies 0,5 (0,225 / 0,45, en de comment op regel 229 zegt "half of Strength"). GEMETEN (code). Klein punt.
6. A geeft geen reden waarom 0,45 beter is dan 0,5 in de rijen zelf. Die reden is er wel: Agility (Warrior) en Intellect (Enhancement) blijven dan boven AP (zie 3.5). (AFGELEID)

Wat A goed heeft:
- 1 Str = 2 AP, 1 Agi = 0 AP voor alle drie de klassen (GEMETEN, zie 2).
- 0,45 voor Arms/Fury, Ret en Enhancement (AFGELEID, ik kom zelf op hetzelfde).
- AP moet niet alleen in een Prot-rij komen zonder Strength (A zegt dit ook, regel 90 van A).

## 6. Beperkingen

- Ik las de bronnen via Exa-zoekresultaten (stukjes van de pagina), op 14 dec 2026. Niet elke pagina in zijn geheel.
- Method.gg heb ik niet gelezen. Wowhead heb ik alleen voor Fury gelezen (tekst, geen getallen).
- Niet elke sim zegt welke buffs hij gebruikt. Alleen swingtimer zegt "raid buffs".
- Geen test in het spel. Of `GetItemStats` de AP-sleutel vult: NIET GEMETEN.
- Divine Strength (level, of iedereen het kiest): NIET GEMETEN.
- De conclusie over `TANK.WARRIOR` komt uit het lezen van code en grep (`ForeverMainStats.lua`, `ForeverDoNow.lua`, `ForeverQuestHint.lua`). Niet uit een test in het spel.
- De Agility-getallen van SixtySim en MythicSim Ret (hoger dan Strength) lijken vreemd. Ik heb ze niet gebruikt.

## Bronnen

Spelgegevens:
- `C:\Users\RobHu\AppData\Local\MidnightHelper\gamedata_cache\db2\1.60.1.71346\ChrClasses.enUS.csv` (Forever build 1.60.1.71346, gelezen 14 dec 2026).

Gidsen en sims (allemaal gelezen 14 dec 2026 via Exa):
- wowhandbook Warrior (11 dec 2026, client 71346): https://wowhandbook.com/classes/warrior/stat-priority/
- wowhandbook Paladin (13 dec 2026): https://wowhandbook.com/classes/paladin/stat-priority/
- wowhandbook Shaman (13 dec 2026): https://wowhandbook.com/classes/shaman/stat-priority/
- brokenmeta Arms (build 70753): https://brokenmeta.gg/en/wow-forever/guides/warrior/arms/
- brokenmeta Fury (build 70753): https://brokenmeta.gg/en/wow-forever/guides/warrior/fury/
- brokenmeta Retribution (run 12 dec 2026, build 70753): https://brokenmeta.gg/en/wow-forever/guides/paladin/retribution/
- brokenmeta Enhancement (run 12 dec 2026): https://brokenmeta.gg/en/wow-forever/guides/shaman/enhancement/
- timesaver Arms (5 dec 2026): https://timesaver.gg/guides/wow-forever/warrior/arms/stats
- timesaver Protection (gewichten 1 dec 2026): https://timesaver.gg/guides/wow-forever/warrior/protection/stats
- timesaver Retribution (5 dec 2026): https://timesaver.gg/guides/wow-forever/paladin/retribution/stats
- timesaver Enhancement (8 dec, gecontroleerd 12 dec 2026): https://timesaver.gg/guides/wow-forever/shaman/enhancement/stats
- MythicSim Protection Warrior (29 nov 2026, build 70707): https://www.mythicsim.com/wow-forever/stat-priority/protection-warrior
- MythicSim Retribution (9 dec 2026): https://mythicsim.com/wow-forever/stat-priority/retribution-paladin
- MythicSim Enhancement (9 dec 2026): https://mythicsim.com/wow-forever/stat-priority/enhancement-shaman
- foreverdb sim Retribution (13 dec 2026, build 71346): https://foreverdb.net/sim/paladin/retribution
- foreverdb sim Enhancement (13 dec 2026, build 71346): https://foreverdb.net/sim/shaman/enhancement
- SixtySim Retribution (13 dec 2026): https://sixtysim.com/guides/paladin/retribution/stats/
- SixtySim Enhancement (13 dec 2026): https://sixtysim.com/guides/shaman/enhancement/stats/
- swingtimer stat-weights (13 dec 2026, WoWSims Forever b493565): https://swingtimer.com/wow-forever/stat-weights/
- distillnote Retribution (6 dec 2026): https://distillnote.com/classes/paladin/retribution/stats
- distillnote Enhancement (6 dec 2026): https://distillnote.com/classes/shaman/enhancement/stats
- Icy Veins Arms Warrior (4 nov 2026): https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority
- Icy Veins Retribution (23 nov 2026): https://www.icy-veins.com/wow-forever/retribution-paladin-melee-dps-pve-stat-priority
- Icy Veins Enhancement (7 dec 2026): https://www.icy-veins.com/wow-forever/enhancement-shaman-melee-dps-pve-stat-priority
- Wowhead Fury Warrior (10 dec 2026): https://www.wowhead.com/forever/guide/classes/warrior/fury/stat-priority-pve-dps

MH-code (alleen gelezen, 14 dec 2026):
- `Modules/ForeverMainStats.lua` regel 3-18, 51, 55-59, 78-80, 119-165, 196-273.
- `Modules/ForeverQuestHint.lua` regel 29-38, 300-343.
- `Modules/ForeverDoNow.lua` regel 370-399 en 1835-1859.
