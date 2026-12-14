# Agility voor Retribution en Enhancement in Forever - ronde A (14 dec 2026)

Build 1.60.1.71346. Alleen gelezen, niets in code of git veranderd.
Schaal: Strength = 1. Labels: GEMETEN (gezien in een bron met datum), AFGELEID (gerekend of geredeneerd), NIET GEMETEN.

## Kort antwoord

| Rol | Nu | Voorstel (één getal) | Bandbreedte | Beter: per level |
| --- | --- | --- | --- | --- |
| Paladin Ret | 0,2 | 0,5 | 0,2 - 0,8 | 0,2 tot level 20, dan lineair naar 0,7 op level 60 |
| Shaman Enh | 0,2 | 0,5 | 0,2 - 0,8 | idem |

Alles hieronder dat dit onderbouwt is AFGELEID uit gemeten brongetallen. De sims zijn level 60 en raid. Voor solo leveling onder level 40 is er GEEN bron die Agility meet (NIET GEMETEN).

## 1. Wat geeft 1 Agility een Ret of Enh?

| Wat | Waarde | Status |
| --- | --- | --- |
| Attack Power per Agility | 0 voor Paladin en Shaman (ChrClasses 2/0/0 voor Strength/Agility/Ranged) | GEMETEN (foreverdb.net/stats, build 71346, uitgelezen 13 dec; B-doc 14 dec uit ChrClasses.csv in de cache) |
| Armor per Agility | 2 | GEMETEN (foreverdb.net/stats 13 dec; B-doc 6 dec, Forever 71309) |
| Dodge per Agility | bedrag staat niet in de client | GEMETEN dat het ontbreekt (foreverdb 13 dec: "the amount isn't in the client"); de waarde zelf NIET GEMETEN |
| Crit per Agility | zie tabel | GEMETEN (foreverdb PlayerExpectedStat, 13 dec) |
| Melee crit doet 2x schade | ja (GlobalStrings "Melee critical strikes deal 100% increased damage"; sim: "Crits deal 200%") | GEMETEN |
| Basis-crit (bij 0 Agility) | niet in client | NIET GEMETEN |

Crit per punt Agility, in procent (= 100 gedeeld door "Agility per 1%" van foreverdb, 13 dec):

| Level | Ret: Agility per 1% | Ret: crit per Agi | Enh: Agility per 1% | Enh: crit per Agi |
| --- | --- | --- | --- | --- |
| 10 | 5,8 | 0,172% | 7,3 | 0,137% |
| 18 | 7,7 | 0,130% | 8,8 | 0,114% |
| 20 | 8,1 | 0,123% | 9,4 | 0,106% |
| 30 | 10,7 | 0,093% | 11,5 | 0,087% |
| 40 | 13,5 | 0,074% | 13,9 | 0,072% |
| 50 | 16,5 | 0,061% | 16,7 | 0,060% |
| 60 | 19,8 | 0,051% | 19,7 | 0,051% |

De cijfers zijn GEMETEN; de procenten zijn mijn deling (AFGELEID). Let op: crit per Agility is op level 18-20 ruim twee keer zo hoog als op level 60. De level-18 waarde voor Enh (8,8) klopt met de 8,9 in het B-doc van 6 dec (zelfde bron, nu tot level 60 ingevuld).

Controle (AFGELEID): 1 Agility = 0,051% crit = 0,714 crit rating (14 rating = 1%). Ret: 0,714 x 2,06 (gewicht crit rating, foreverdb sim) = 1,47 AP-waarde; de sim geeft 1,33. Enh: 0,711 x 2,53 = 1,80; de sim geeft 1,71. Dus: in de sim is Agility vrijwel alleen crit waard, armor en dodge tellen niet mee.

## 2. Gewichten uit bronnen (Agility t.o.v. Strength)

Alle getallen zijn "waard in Attack Power". Verhouding = Agility gedeeld door Strength. Dat is dezelfde schaal als onze Strength = 1.

| Bron | Datum | Ret: Agi / Str | Ret ratio | Enh: Agi / Str | Enh ratio | Soort |
| --- | --- | --- | --- | --- | --- | --- |
| foreverdb sim | 13 dec, build 71346 | 1,33 / 2,20 | 0,60 | 1,71 / 2,00 (fout +-0,118 op Agi) | 0,86 (0,80 - 0,92) | sim level 60, raid |
| wowhandbook | 13 dec, build 71346 | 2,07 / 2,43 | 0,85 | 1,32 / 2,2 | 0,60 | gewichtstabel (Ret en Enh staan onder de kop "Leveling") |
| brokenmeta (WoWSims) | 12 dec | 1,89 / 2,40 | 0,79 | 1,46 / 2,2 | 0,66 | sim level 60, raid |
| timesaver | 5 / 8 dec (gewichten 1 dec) | 1,3 / 2 | 0,65 | 1,3 / 2 | 0,65 | gewichtstabel level 60 |

Alle getallen GEMETEN (gelezen op de genoemde pagina's op 14 dec). Mediaan Ret 0,72; Enh 0,66 (AFGELEID).

- Elke bron zet Agility boven Attack Power (1,3 tot 2,07 AP per Agility). GEMETEN.
- Het verschil tussen Ret en Enh zit in de ruis van de bronnen, niet in het spel. Eén bron zet Ret hoger, een andere Enh. AFGELEID.
- Geen enkele bron schaalt het Agility-gewicht met het level. Timesaver schaalt alleen hit en crit met level/60 (GEMETEN, 5 dec). wowhandbook zegt dat de sheets onder 60 "leveling weights" gebruiken, maar noemt geen getal voor Agility (GEMETEN, 13 dec).
- Rangorde in de gidsen: wowhandbook Ret "Strength > Agility > AP", Enh "Strength > Intellect > Agility > AP" (13 dec). Timesaver Ret: Agility staat onder Strength en spell damage, boven Intellect en AP (5 dec). GEMETEN.
- Icy Veins, Method en Wowhead Forever: die heb ik in deze ronde niet opnieuw gelezen. Het B-doc van 14 dec noemt ze; NIET opnieuw gemeten door mij.
- Armor: timesaver geeft 0,01 AP per punt armor (5 dec). MH gebruikt 0,02 op de Str-schaal (= 0,04 AP). Dat is 4 keer zo hoog als timesaver; AFGELEID, onderzoeken los van deze vraag.

## 3. Is 0,2 onder level 60 juist?

Hoe de 0,2 is gemaakt (B-doc 6 dec): 0,00112 crit per Agility x ongeveer 15-20 DPS, gedeeld door 0,143 DPS per Strength = 0,12 - 0,16, plus armor en dodge = 0,16 - 0,24. De rekenregel klopt (AFGELEID). Het zwakke punt is "15-20 DPS": die is NIET GEMETEN, het is een schatting voor level 18-25.

Mijn eigen schaling (AFGELEID, zwaar op aannames):
- Waarde van Agility = crit per Agility x schade die crit kan worden. Crit per Agility daalt met het level (tabel hierboven), maar je schade stijgt veel sneller. Dus de waarde stijgt met het level.
- Neem de sim op level 60 als anker (Ret 0,60 - 0,85, Enh 0,60 - 0,86 op de Strength-schaal). Op level 18 met 15-20 DPS geeft dezelfde rekenwijze maar ongeveer 0,05 - 0,10 voor alleen crit. Met het eenvoudige B-model (zonder de sim-vermenigvuldigers) komt er 0,12 - 0,16 uit. Plus armor en dodge: ongeveer 0,1 - 0,25 in totaal.
- Conclusie: 0,2 is redelijk voor level 15-25 (bovenkant van de spreiding), te laag vanaf ongeveer level 35-40, en veel te laag op level 60. Dat is AFGELEID en niet gemeten.
- Ook het Attack Power-gewicht (0,45) is niet het probleem. 1 Strength = 2 AP, dus 1 AP = 0,5 Strength, op elk level. AP is een vaste som, Agility niet. Daarom hoort Agility onder level ongeveer 40 terecht onder AP (0,45) en op level 60 erboven. AFGELEID.

## 4. Voorstel

Een getal per rol (de vraag): Ret 0,5, Enh 0,5. Bandbreedte 0,2 - 0,8.
- Zet Agility net boven AP (0,45), zoals alle bronnen willen.
- Prijs: voor level onder 30 wordt Agility te hoog gewaardeerd (0,5 tegen ongeveer 0,1 - 0,25), op 60 te laag (0,5 tegen 0,6 - 0,85).
- Waarom niet 0,6 - 0,7 voor iedereen: onze doelgroep levelt solo en de meeste levels zijn onder 60.

Beter, als de code per level kan schalen (AFGELEID, geen bron): AGILITY = 0,2 tot en met level 20, daarna lineair naar 0,7 op level 60 (ongeveer 0,0125 per level). Dat geeft 0,45 op level 40, daar kruist het AP. Voor Ret en Enh hetzelfde getal.

Wat zou dit verder zekerder maken (open, NIET GEMETEN):
- Rob zijn echte DPS en health op level 20, 40 en 60.
- Dodge per Agility en basis-crit (de server geeft ze niet aan de client).
- Of Agility-gear in Forever op level 60 solo hetzelfde weegt als in de raid-sim (sims gebruiken raid-buffs).

## Bronnen (alle gelezen op 14 dec 2026)

- foreverdb.net/stats/paladin en /stats/shaman (extracted 13 dec, build 71346)
- foreverdb.net/sim/paladin/retribution en /sim/shaman/enhancement (13 dec)
- wowhandbook.com/classes/paladin/stat-priority/ en .../shaman/... (13 dec)
- brokenmeta.gg/en/wow-forever/guides/paladin/retribution/ en .../shaman/enhancement/ (sim 12 dec)
- timesaver.gg/guides/wow-forever/paladin/retribution/stats en .../shaman/enhancement/stats (5 en 8 dec)
- docs/forever/SHAMAN_STATWAARDE_RONDE_B_2026-12-06.md en docs/forever/AP_GEWICHT_STR_B_2026-12-14.md
- GlobalStrings.enUS.csv uit de gamedata-cache (DEFAULT_AGILITY_TOOLTIP, STAT_CRIT_BONUS)
