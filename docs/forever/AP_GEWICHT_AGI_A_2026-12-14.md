# Wat is 1 Attack Power waard voor Rogue, Hunter en kat-Druid in Forever (ronde A, 14 dec 2026)

Alles hieronder is voor WoW Forever, patch 1.60.1 (build 1.60.1.71346), tenzij anders vermeld.
Per bewering: GEMETEN (gezien in een bron met datum), AFGELEID (bedacht), NIET GEMETEN.
Onze schaal: eerste hoofdstat = 1, tweede = 0,5 (of 1 bij `equal`). `minor` = gewicht per punt.

## 1. Hoeveel AP geeft 1 Agility en 1 Strength? (DB2 ChrClasses)

GEMETEN (ChrClasses, kolommen `AttackPowerPerAgility`, `RangedAttackPowerPerAgility`, `AttackPowerPerStrength`; wago.tools via `gamedata.py`, build 1.60.1.71346):

| Klasse | 1 Agility geeft | 1 Strength geeft |
| --- | --- | --- |
| Rogue | 1 AP en 2 ranged AP | 1 AP |
| Hunter | 1 AP en 2 ranged AP | 1 AP (geen "ranged per Strength"-kolom) |
| Druid | 0 in DB2 (zie onder) | 2 AP |
| Warrior (ter controle) | 0 | 2 AP |

Druid: GEMETEN in Method (Feral DPS, 2 dec 2026): "Strength = 2 AP, Agility = 1 AP" in kat-vorm. Dus Agility geeft de Druid alleen AP in Cat Form (via een spell, niet via DB2).
GEMETEN Icy Veins Forever Combat Rogue (Sellin, 4 nov 2026): "Attack Power is increased by 1 for each point of Agility." Dit komt overeen met DB2.
GEMETEN Icy Veins Forever BM Hunter (Impakt, 4 nov 2026): 1 Agility is "roughly equivalent to 2.4 ranged attack power". Dit past bij 2 ranged AP uit DB2 plus de extra crit.
Let op: de Rogue-waarde "2 ranged AP per Agility" wijkt af van wat ik uit Classic-geheugen verwacht (1). NIET GEMETEN of dat getal in het spel klopt. Voor de Rogue maakt het niet uit (een Rogue heeft geen ranged AP-bron die ertoe doet).

## 2. Telt "+X Attack Power" ook voor afstandsschoten van een Hunter?

NIET GEMETEN. Geen Forever-bron zegt het met zoveel woorden.
- GEMETEN: Icy Veins Forever BM en Survival Hunter (Impakt, 4 nov 2026): Agility geeft 2 ranged AP en 1 melee AP; Aimed Shot rekent met ranged AP; de pet erft 10% van de hoogste van melee of ranged AP. Over gewone "+AP"-items staat er niets.
- GEMETEN: Timesaver Hunter-gewichten (BM 9/10 dec 2026, Survival 5/8 dec 2026) tellen aparte regels voor ranged AP (1) en melee AP (0,10). Dat wijst erop dat melee-AP weinig doet voor afstandsschoten. Maar ze zeggen niet wat een gewoon "+Attack Power"-item geeft. Zwakke aanwijzing, AFGELEID.
- AFGELEID, niet bevestigd: een webbron zegt dat in Classic een gewone "+Attack Power"-regel zowel melee als ranged AP geeft. Die rust op oude wiki-pagina's die ik niet heb nagekeken.
- RankedBoost AP-pagina (bijgewerkt 12 dec 2026) zegt ook niets over items.

Echte test (in het spel): kijk op het karakterblad naar "Ranged Attack Power" van een Hunter, trek een "+Attack Power"-item aan (bv. Tracker's Signet of Ferocity 275972, +24 AP) en kijk of het getal omhoog gaat.

## 3. Gidsen met gewichten of volgorde

Alle gidsen hieronder zijn voor Forever, patch 1.60.1. Alle getallen komen per rol maar uit één bron (Timesaver), dus gewichten zijn AFGELEID na omrekenen.

| Rol | Bron en datum | Wat staat er |
| --- | --- | --- |
| Rogue Combat | Timesaver, geverifieerd 5 dec 2026 | Agi 1,9; Str 1; AP 1; Sta 0,25 (in AP-eenheden). Volgorde: Hit, Expertise, Weapon Skill, Agility, Crit, Haste, Strength, AP |
| Rogue Combat | Method, 10 dec 2026 | alleen volgorde: Agility, Crit, Strength ("iets slechter dan Agility"), Stamina; geen cijfers |
| Rogue Combat | Icy Veins Forever, 4 nov 2026 | Expertise, Hit, Agility, Weapon Damage, Crit; AP alleen als gevolg van Agility |
| Hunter BM | Timesaver, 9/10 dec 2026 | in ranged-AP-eenheden: Agi 2,5; Int 1,1; ranged AP 1; melee-wapen-DPS 0,50; Sta 0,30; Str 0,20; melee AP 0,10; Spirit 0,10 |
| Hunter BM | Method, 29 nov 2026 | Agility = Intellect > Strength (met Careful Aim), anders Agility > Strength > Intellect; geen cijfers |
| Hunter BM | Icy Veins Forever, 4 nov 2026 | 1 Agility is ongeveer 2,4 ranged AP |
| Hunter Survival | Timesaver, 5/8 dec 2026 | Agi 2,5; ranged AP 1; Str 0,50; melee AP 0,10; Sta 0,30 |
| Druid kat | Timesaver, 5 dec 2026 | Agi 2,3; Str 2; AP 1; Sta 0,30 (AP-eenheden) |
| Druid kat | Method Feral DPS, 2 dec 2026 | Str = 2 AP; Agi = 1 AP; geen gewichten |
| Druid kat | Icy Veins Forever, 4 nov 2026 | Weapon DPS, Expertise, Hit, Agility, Strength; Crit en "raw Attack Power" "about as much as Agility and Strength" |

Niet gevonden: wowforeverbuilder en Wowhead Forever (geen bruikbare gewichten) en een tweede cijferbron voor Rogue en kat. Dus geen onafhankelijke controle van Timesaver. Dat geldt ook voor de beer (zie `BEER_ATTACK_POWER_A_2026-12-14.md`: Method geeft AP 0,22 bij Str 0,49).

## 4. Voorstel `minor` per rol (AFGELEID)

Omrekenen: deel het gids-gewicht door het gewicht van onze eerste hoofdstat.

| Rol | Rij in `ForeverMainStats.lua` | Eerste stat | `ATTACK_POWER` | `RANGED_ATTACK_POWER` | Bron en redenering |
| --- | --- | --- | --- | --- | --- |
| Rogue (alle drie de bomen) | klasserij `ROGUE`, geen `BY_TREE` | Agility (1), Strength (0,5) | **0,5** | 0 (geen bron nodig) | 1 Str = 1 AP, dus 1 AP = 1 Str = 0,5. Timesaver: 1 / 1,9 = 0,53. Beide kloppen met onze Strength 0,5 |
| Hunter BM / MM (afstand) | klasserij `HUNTER` | Agility (1), Spirit (0,5; bestaand) | geen bron | **0,4** | Timesaver 1 / 2,5 = 0,40; Icy Veins 1 / 2,4 = 0,42. Gewone `ATTACK_POWER`: geen bron, zie punt 2. MH geeft er dan geen oordeel over. Als de test zegt dat het ook voor afstand telt: 0,4. Telt het alleen melee: ongeveer 0,04 (Timesaver 0,10 / 2,5) |
| Hunter Survival (melee-bouw in onze data) | `BY_TREE.HUNTER[3]` | Agility (1), Strength (0,5) | geen bron (hooguit 0,04) | **0,4** | Timesaver Survival: ranged AP 1 en Agi 2,5, dus 0,40. Melee AP 0,10 / 2,5 = 0,04. Let op: Timesaver zet Str maar op 0,2 van een ranged AP (0,08 in onze schaal), wij hebben 0,5. Dat is een bestaand verschil, niet nieuw |
| Druid Feral als kat | `BY_TREE.DRUID[2]` (equal) | Strength (1), Agility (1) | **0,5** | 0 | 1 Str = 2 AP (GEMETEN, DB2 en Method), dus 1 AP = 0,5 Str. Timesaver: 1 / 2 = 0,5 tegen Str; 1 / 2,3 = 0,43 tegen Agi. Kies 0,5 |

Opmerkingen:
- De kat-AP geldt alleen in Cat Form. Een gewone "+Attack Power"-regel telt voor een Druid mee (GEMETEN voor de beer, zelfde stat). "+Attack Power in Cat, Bear, and Dire Bear forms only" (spell 24694) komt op een testitem voor; dat is een Equip-spell en geen item-stat, dus er is geen stat-sleutel voor in `GetItemStats` (AFGELEID).
- Bij de kat staat Agility in onze schaal op 1 (gelijk aan Strength), terwijl Timesaver Agility op 1,15 Strength zet (2,3 tegen 2). Dat is een bestaand verschil van 15%, buiten deze vraag.
- Rogue: Agility geeft 1 AP en Strength geeft 1 AP. Dus een Rogue die Strength en AP vergelijkt, ziet ze als gelijk. Dat past bij "1 AP = 0,5 punt (Strength-gewicht)".

## 5. Kort antwoord

Rogue: 1 Agi = 1 AP, 1 Str = 1 AP, gewicht AP 0,5 (bron: DB2, Timesaver 5 dec 2026).
Hunter BM/MM en Survival: 1 Agi = 1 AP + 2 ranged AP, 1 Str = 1 AP; RANGED_ATTACK_POWER 0,4 (Timesaver 9/10 dec 2026, Icy Veins 4 nov 2026); gewone ATTACK_POWER: geen bron (open vraag, in-game test nodig).
Druid kat: 1 Str = 2 AP, 1 Agi = 1 AP alleen in Cat Form; ATTACK_POWER 0,5 (DB2, Method 2 dec 2026, Timesaver 5 dec 2026).

## Bronnen
- Wago.tools DB2 ChrClasses, Forever build 1.60.1.71346 (via `tools/gamedata.py`).
- Timesaver Forever gidsen Rogue Combat, BM Hunter, Survival Hunter, Feral kat (dec 2026, genoemde data).
- Method.gg Forever: Combat Rogue (10 dec 2026), Beast Mastery Hunter (29 nov 2026), Feral DPS Druid (2 dec 2026).
- Icy Veins Forever: Combat Rogue stat priority (Sellin, 4 nov 2026), BM Hunter stat priority (Impakt, 4 nov 2026), Feral Druid stat priority (Meyra, 4 nov 2026).
- RankedBoost AP-pagina (12 dec 2026).
- Voorbeeldverslag: `docs/forever/BEER_ATTACK_POWER_A_2026-12-14.md`.
