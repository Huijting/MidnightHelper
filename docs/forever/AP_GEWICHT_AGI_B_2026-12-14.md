# Wat is 1 Attack Power waard voor Rogue, Hunter en kat-Druid in Forever (ronde B, 14 dec 2026)

Dit is de onafhankelijke controle van `AP_GEWICHT_AGI_A_2026-12-14.md`.
Alles geldt voor WoW Forever, patch 1.60.1 (build 1.60.1.71346), tenzij anders vermeld.
Bij elke bewering staat GEMETEN (gezien in een bron met datum), AFGELEID (zelf beredeneerd) of NIET GEMETEN.
Onze schaal: de eerste hoofdstat weegt 1. `minor` is het gewicht per punt van een extra stat.
"Stat 38" is de groene itemregel "+X Attack Power". "Stat 39" is "+X Ranged Attack Power".

## 0. Korte tabel

| Rol | Stat | Advies B | Ten opzichte van A |
| --- | --- | --- | --- |
| Rogue (alle drie de bomen) | ATTACK_POWER (38) | **0,5** | OK |
| Rogue | RANGED_ATTACK_POWER (39) | **0** | OK |
| Hunter BM / MM | RANGED_ATTACK_POWER (39) | **0,35** | FOUT, klein (A: 0,4) |
| Hunter BM / MM | ATTACK_POWER (38) | **0,35** | FOUT (A: "geen bron"; er zijn wel bronnen) |
| Hunter Survival (melee, zoals in onze data) | ATTACK_POWER (38) | **0,4** | FOUT (A: "geen bron, hooguit 0,04") |
| Hunter Survival (melee) | RANGED_ATTACK_POWER (39) | **0,05** | FOUT (A: 0,4) |
| Druid Feral als kat | ATTACK_POWER (38) | **0,4** | FOUT, klein (A: 0,5) |
| Druid Feral als kat | RANGED_ATTACK_POWER (39) | **0** | OK |

Alle advieswaarden zijn AFGELEID uit gemeten bronnen (zie punt 4). Er is niets zelf in het spel gemeten.

## 1. Hoeveel AP geeft 1 Agility en 1 Strength? (DB2 ChrClasses)

GEMETEN. Bron: `ChrClasses.enUS.csv` in de gamedata-cache, build 1.60.1.71346, gelezen op 14 dec 2026.
Kolommen: `RangedAttackPowerPerAgility`, `AttackPowerPerAgility`, `AttackPowerPerStrength`.

| Klasse (ID) | Ranged AP per Agi | AP per Agi | AP per Str |
| --- | --- | --- | --- |
| Hunter (3) | 2 | 1 | 1 |
| Rogue (4) | 2 | 1 | 1 |
| Druid (11) | 0 | 0 | 2 |
| Warrior (1), ter controle | 2 | 0 | 2 |

- A zegt: Rogue krijgt 2 ranged AP per Agility. Dat klopt met de csv. GEMETEN.
- Tweede bron: StatRat (bekeken 4 okt 2026, build 70205) toont dezelfde tabel, ook Rogue 2. GEMETEN.
- Ter vergelijking: Classic Era (1.15.9.70576) heeft in deze kolommen overal 0. Retail (12.1.7.71263) heeft voor Hunter en Rogue 1 / 1 / 0. GEMETEN in de cache. Forever is dus echt anders dan beide.
- Of het getal "2 ranged AP per Agi" voor een Rogue ook zo op het karakterblad staat: NIET GEMETEN. Voor ons maakt het niet uit, want een Rogue heeft niets aan ranged AP.
- Druid: Agility geeft alleen AP in Cat Form. GEMETEN in GlobalStrings 60047 `DRUID_MELEE_ATTACK_POWER_TOOLTIP` en in conquestcapped Feral (25 nov 2026): "Cat Form geeft 1 AP per Agi".
- Druid Strength in de praktijk: conquestcapped Feral (25 nov 2026) zegt 1 Str = 2 AP, 2,2 AP met Heart of the Wild 5/5, ongeveer 2,4 AP met Kings erbij. GEMETEN.

## 2. De hamvraag: telt een gewone "+Attack Power"-regel (stat 38) ook voor ranged AP van een Hunter?

Antwoord: **ja**. Er zijn meerdere bronnen die het zeggen, en één speler heeft het in het spel getest. Zelf heb ik het niet in het spel gemeten.

Bewijs uit de DB2 (GEMETEN, cache 1.60.1.71346, 14 dec 2026):
- `SpellItemEnchantment` 1563 tot 1627 heten "+N Attack Power". Hun equip-spells zijn onder meer 9136, 9140, 9331, 14027 en 15807.
- In `SpellEffect` hebben die spells twee effecten: effect 0 is aura 99 en effect 1 is aura 124, met dezelfde waarde.
- `SpellItemEnchantment` 2040 tot 2053 heten "+N Ranged Attack Power" (spells 21426 tot 21439). Spells 21426 en 21430 hebben alleen aura 124.
- Positieve controle: Aspect of the Hawk (13165) is aura 124 met waarde 20. Trueshot (19506) is aura 124 met 45, Trueshot (20905) met 65. Dat zijn bekende ranged-AP-effecten.
- AFGELEID uit dat patroon: aura 99 = melee AP, aura 124 = ranged AP. Een gewone "+Attack Power" geeft dus allebei.
- Let op: dit bewijs gaat over enchants en equip-spells. Voor de groene item-stat 38 zelf komt het bewijs uit de bronnen hieronder.

Bewijs uit bronnen:
- GEMETEN, Blizzard-forum, WoW Forever General Discussion, topic "Tooltip Request: Clarify ranged/melee attack power for hunters":
  - Lunabaguna, 7 nov 2026: "Currently, gear with +AP affect both melee attack power and ranged attack power".
  - AzeGod, 17 nov 2026: "i just tested that with a attack power glove +20 attack power and both attack power(melee) and ranged attack power went up." Dit is een test in het spel, door een speler.
  - Deathscythe, 18 nov 2026: "AP gear that does not state range or melee attack power will it effects BOTH stats".
- GEMETEN, forever-hunter GitHub-wiki, pagina "Stat Mechanics" (30 okt 2026): "Generic Attack Power bonuses can contribute to both melee and ranged Attack Power, while effects specifically labeled Ranged Attack Power affect only the ranged side."
- GEMETEN, ForeverPlusPlus `docs/stat-weights.md` (bijgewerkt 7 dec 2026): gewone Attack Power telt voor "Attack Power and Ranged Attack Power. So a Hunter's 0.1 for Attack Power is only its melee half". Zij lazen het uit de itemtabel van build 71139 en schrijven zelf "not yet seen on a Hunter's sheet".
- GEMETEN, wowbuildsforever MM BiS (2 dec 2026): "Ranged Attack Power counts in full; plain Attack Power also works for ranged attacks". Mark of Fordring (+26 AP) staat daar als beste halsketting voor MM.

Tegenbron:
- Timesaver BM en Survival (dec 2026) noemen "Attack Power (melee)" met 0,10 (in ranged-AP-eenheden). AFGELEID: dat is alleen de melee-helft, precies wat ForeverPlusPlus beschrijft. Het zegt niets over een gewoon "+Attack Power"-item.

Wat A mist: A schreef "NIET GEMETEN, geen Forever-bron". Die bronnen bestaan wel (forum 7, 17 en 18 nov 2026; wiki 30 okt 2026; ForeverPlusPlus 7 dec 2026; wowbuildsforever 2 dec 2026).

Eigen test in het spel blijft nuttig: NIET GEMETEN door ons. A's test (Hunter, karakterblad, "Ranged Attack Power" bekijken, Tracker's Signet of Ferocity 275972 aantrekken) is goed. GEMETEN in ItemSparse: Fine Longbow 11304 heeft alleen stat 38. Dat is een boog met gewone AP, dus ook een bruikbaar testitem.

## 3. Bestaat `ITEM_MOD_RANGED_ATTACK_POWER_SHORT` in de Forever-client?

- GEMETEN, GlobalStrings DB2, build 1.60.1.71346: ID 19874 `ITEM_MOD_RANGED_ATTACK_POWER_SHORT` = "Ranged Attack Power".
- Ook aanwezig (GEMETEN, zelfde tabel): 23732 `ITEM_MOD_ATTACK_POWER_SHORT`, 19891 `ITEM_MOD_MELEE_ATTACK_POWER_SHORT`, 19882 `ITEM_MOD_FERAL_ATTACK_POWER_SHORT`.
- NIET GEMETEN: dat de stat-functie in het spel voor een item met stat 39 precies deze sleutel teruggeeft. Test: een item met stat 39 bekijken in het spel. GEMETEN in ItemSparse: stat 39 staat op 20 items, vooral afstandswapens, plus Swift Flight Bracers 18508 en Zandalar Predator's Bracers 19833. Stat 38 staat op 285 items.
- Voorstel (AFGELEID, niet zelf toegepast): in `ForeverQuestHint.lua` bij `STAT_KEY` erbij zetten: `RANGED_ATTACK_POWER = "ITEM_MOD_RANGED_ATTACK_POWER_SHORT"`.

## 4. Gidsen en simulaties per rol (minstens twee per rol)

Omrekenen: gewicht van de stat gedeeld door het gewicht van onze eerste hoofdstat (Agility).

### Rogue (Agility 1, Strength 0,5 in onze data)

| Bron | Datum | AP per Agi | Str per Agi |
| --- | --- | --- | --- |
| SixtySim Combat | 13 dec 2026 | 1 / 1,98 = 0,505 | 0,56 |
| SixtySim Subtlety | 13 dec 2026 | 0,50 | - |
| wowhandbook Assa / Combat / Sub | 13 dec 2026 | 0,485 / 0,51 / 0,518 | - |
| Naowh Assa / Combat / Sub | 2 dec 2026 | 0,52 / 0,53 / 0,56 | 0,57 / 0,58 / 0,62 |
| Timesaver Combat | 5 dec 2026 | 1 / 1,9 = 0,53 | - |
| The Forever Era (build 70170) | 25 okt 2026 | 0,5 | 0,6 |

- Alle getallen GEMETEN in de genoemde bron. Conclusie AFGELEID: AP = **0,5**. A had gelijk.
- Waarom Str iets hoger dan AP: SixtySim rekent met Kings (+10% stats). 0,505 x 1,1 is ongeveer 0,56. AFGELEID, past bij 1 Str = 1 AP uit DB2.
- RANGED_ATTACK_POWER: 0. Geen bron geeft ranged AP gewicht voor een Rogue. The Forever Era (25 okt 2026) geeft alleen ranged wapen-DPS 0,2. AFGELEID.
- Kanttekening buiten de vraag: onze Rogue-Strength staat op 0,5. De bronnen geven 0,56 tot 0,62. Klein verschil. AFGELEID.

### Hunter BM / MM (Agility 1 in onze data)

| Bron | Datum | Ranged AP per Agi |
| --- | --- | --- |
| SixtySim BM | 13 dec 2026 | 0,33 |
| SixtySim MM | 13 dec 2026 | 0,34 |
| swingtimer BM | 13 dec 2026 | 1 / 3,07 = 0,33 |
| swingtimer MM | 13 dec 2026 | 1 / 3,08 = 0,32 |
| wowhandbook BM (client 71346) | 13 dec 2026 | 1 / 2,77 = 0,36 |
| wowhandbook MM | 13 dec 2026 | 1 / 2,83 = 0,35 |
| foreversixty MM | geen datum | 0,31 |
| Timesaver BM / MM | 9 dec / 5 dec 2026 | 1 / 2,5 = 0,40 |
| warcraftmaps BM (Miisuto, "not simulated") | 26 nov 2026 | AP 0,7, RAP 0,5 |

- Getallen GEMETEN in de bron. Conclusie AFGELEID: RANGED_ATTACK_POWER = **0,35**.
- Waarom A's 0,4 te hoog is: A had alleen Timesaver en Icy Veins (2,4 RAP per Agi). Zes simulaties van 13 dec 2026 geven 0,31 tot 0,36. Timesaver is de uitschieter. AFGELEID.
- ATTACK_POWER (stat 38): **0,35**. Reden: gewone AP geeft ook ranged AP (punt 2). De melee-helft doet bijna niets voor een afstands-Hunter. Volgens Timesaver is die helft 0,10 / 2,5 = 0,04 (GEMETEN getal, AFGELEID omrekenen). De pet krijgt 10% van de hoogste van melee of ranged AP (GEMETEN: GlobalStrings 60217; SixtySim 13 dec 2026: "the cat takes the higher of your two attack powers, the ranged one"). Dus de melee-helft helpt de pet ook niet. Gelijk aan RAP zetten is dus redelijk. AFGELEID.
- Wowhead BM (Docoda, 13 dec 2026): alleen volgorde, Agi > Int > (Ranged) AP. Geen cijfers. GEMETEN.
- warcraftmaps zet AP (0,7) boven RAP (0,5). Dat past bij "gewone AP telt voor beide". Het is wel geen simulatie. GEMETEN, zwakke bron.

### Hunter Survival (in onze data melee: Agility 1, Strength 0,5)

Melee-speelstijl:

| Bron | Datum | AP | Str | RAP |
| --- | --- | --- | --- | --- |
| MythicSim melee 7/10/34 (client 70707) | 29 nov 2026 | 0,44 | 0,49 | 0,04 |
| swingtimer Survival (Melee) | 13 dec 2026 | 1 / 2,71 = 0,37 | 1,08 / 2,71 = 0,40 | - |
| distillnote sim | 6 nov 2026 | 0,136 / 0,293 = 0,46 | - | ongeveer 0 |

Weave- of afstands-speelstijl (ter vergelijking):

| Bron | Datum | AP | RAP | Str |
| --- | --- | --- | --- | --- |
| MythicSim weave 0/20/31 | 9 dec 2026 | 0,17 | 0,20 | 0,19 |
| SixtySim (community build) | 13 dec 2026 | 0,16 | 0,21 | 0,18 |
| Naowh (MythicSim) | 2 dec 2026 | 0,16 | 0,2 | 0,17 |
| swingtimer Melee Weave / Ranged | 13 dec 2026 | - | 0,20 / 0,31 | - |

- Getallen GEMETEN in de bron. Conclusie AFGELEID: bij de melee-bouw ATTACK_POWER = **0,4** en RANGED_ATTACK_POWER = **0,05**.
- Wat A fout heeft: A rekende Survival als afstands-Hunter (RAP 0,4, AP hooguit 0,04). Onze data (`BY_TREE.HUNTER[3]`) is melee. Bij melee is het andersom: AP telt veel, RAP bijna niets.
- Timesaver Survival (5 dec 2026) is intern tegenstrijdig: omgerekend RAP 0,4, melee AP 0,04 en Str 0,2. Maar 1 Str = 1 melee AP (DB2). Dan kunnen Str en melee AP niet zo ver uit elkaar liggen. AFGELEID.
- A's eigen bestand botst ook: de tabel in A's punt 3 zegt Timesaver Survival Str 0,50 (in ranged-AP-eenheden), de opmerking in A's punt 4 zegt 0,2 (0,08 in onze schaal). GEMETEN in A's bestand.
- Onze Survival-Strength 0,5 past bij de melee-sims (0,40 tot 0,49). AFGELEID.
- Wowhead Survival (Docoda, 8 dec 2026): Agi > Int > Str > AP. Geen cijfers. GEMETEN.
- Let op: als MH Survival ooit als weave of afstand behandelt, dan worden AP en RAP allebei ongeveer 0,2. AFGELEID.

### Druid Feral als kat (Agility 1 en Strength 1, `equal`)

| Bron | Datum | AP per Agi | AP per Str |
| --- | --- | --- | --- |
| SixtySim | 13 dec 2026 | 0,37 | 0,37 / 0,88 = 0,42 |
| MythicSim | 9 dec 2026 | 0,36 | 0,41 |
| foreverdb sim (data 71346) | 13 dec 2026 | 1 / 2,5 = 0,40 | 1 / 2,2 = 0,45 |
| swingtimer | 13 dec 2026 | 1 / 2,6 = 0,385 | 1 / 2,4 = 0,42 |
| brokenmeta (WoWSims) | 12 dec 2026 | 1 / 2,8 = 0,357 | - |
| classicwowforever | 8 dec 2026 | 0,27 / 0,77 = 0,35 | - |
| distillnote | 22 nov 2026 | 0,209 / 0,53 = 0,39 | - |
| Timesaver | 5 dec 2026 | 0,43 | 0,5 |

- Getallen GEMETEN in de bron. Conclusie AFGELEID: ATTACK_POWER = **0,4**.
- Waarom A's 0,5 te hoog is: A rekende "1 Str = 2 AP, dus 1 AP = 0,5". Maar met Heart of the Wild 5/5 en Kings geeft 1 Str ongeveer 2,4 AP (conquestcapped Feral, 25 nov 2026, GEMETEN). Dan is 1 AP ongeveer 0,42 Str. En Agility geeft ook crit, dus 1 AP is nog minder waard tegen Agility. Zeven van de acht bronnen geven 0,35 tot 0,45; alleen Timesaver komt aan 0,5 (tegen Str). AFGELEID.
- Wowhead Feral (Lexolas, 4 dec 2026): Agi = Str > AP. Geen cijfers. GEMETEN.
- RANGED_ATTACK_POWER: 0. Een kat gebruikt geen ranged AP. AFGELEID.

## 5. Wat A goed had, fout had of miste

Goed:
- Rogue AP 0,5. Rogue en kat RAP 0.
- De DB2-getallen uit ChrClasses, ook Rogue 2 ranged AP per Agi.
- De test met een "+Attack Power"-item op een Hunter.

Fout of te grof:
- Hunter: "gewone AP telt voor afstand: geen bron". Er zijn vijf bronnen plus het DB2-patroon (punt 2).
- Hunter BM/MM RAP 0,4: te hoog. Zes sims van 13 dec 2026 geven 0,31 tot 0,36.
- Survival: als afstand gerekend, terwijl onze data melee is. AP moet ongeveer 0,4 zijn, RAP ongeveer 0,05.
- Kat AP 0,5: iets te hoog. Bronnen geven 0,35 tot 0,45.

Gemist:
- Er zijn wel meer cijferbronnen voor Rogue en kat (SixtySim, MythicSim, wowhandbook, Naowh, swingtimer, foreverdb, brokenmeta, distillnote).
- Timesaver Survival spreekt zichzelf tegen (Str tegen melee AP).
- Kings en Heart of the Wild maken Strength meer AP waard, dus 1 AP minder waard.
- De GlobalStrings-sleutel voor ranged AP bestaat (punt 3).

## Bronnen

- Wago.tools DB2 uit de gamedata-cache (build 1.60.1.71346, gelezen 14 dec 2026): ChrClasses, GlobalStrings, SpellItemEnchantment, SpellEffect, ItemSparse. Ter vergelijking Classic Era 1.15.9.70576 en Retail 12.1.7.71263.
- StatRat ChrClasses-overzicht (bekeken 4 okt 2026, build 70205).
- Blizzard-forum, WoW Forever General Discussion, "Tooltip Request: Clarify ranged/melee attack power for hunters" (posts 7, 17 en 18 nov 2026).
- forever-hunter GitHub-wiki, "Stat Mechanics" (30 okt 2026).
- ForeverPlusPlus `docs/stat-weights.md` (bijgewerkt 7 dec 2026).
- wowbuildsforever MM BiS (2 dec 2026).
- SixtySim: Combat en Sub Rogue, BM en MM Hunter, Survival, Feral (13 dec 2026).
- swingtimer: BM, MM, Survival (Melee, Melee Weave, Ranged), Feral (13 dec 2026).
- wowhandbook: Rogue drie bomen, BM, MM (13 dec 2026).
- MythicSim: Survival melee (29 nov 2026), Survival weave (9 dec 2026), Feral (9 dec 2026).
- Naowh: Rogue drie bomen en Survival (2 dec 2026).
- foreverdb sim Feral (13 dec 2026); brokenmeta Feral (12 dec 2026); classicwowforever Feral (8 dec 2026); distillnote Survival (6 nov 2026) en Feral (22 nov 2026); foreversixty MM (geen datum).
- The Forever Era Rogue (25 okt 2026).
- Timesaver: Rogue Combat (5 dec 2026), BM (9 dec 2026), MM (5 dec 2026), Survival (5 dec 2026), Feral (5 dec 2026).
- conquestcapped Feral (25 nov 2026).
- warcraftmaps BM (Miisuto, 26 nov 2026).
- Wowhead Forever: BM (Docoda, 13 dec 2026), Survival (Docoda, 8 dec 2026), Feral (Lexolas, 4 dec 2026).
- Ronde A: `docs/forever/AP_GEWICHT_AGI_A_2026-12-14.md`.
