# Cozy Sleeping Bag-keten: clientnamen van de wereldobjecten (Forever, build 1.60.1)

Gemeten 6 dec 2026 met `tools/gamedata.py object <ids> --game forever --locale <loc>`.
Bron per cel: Wowhead Forever tooltip-JSON (`nether.wowhead.com/forever/<locale>/tooltip/object/<id>`), via gamedata.py.
Alle cellen hieronder zijn GEMETEN in die bron, tenzij "NIET GEMETEN" staat. Geen enkele cel is NIET GEMETEN.

Positieve controle (zelfde run als deDE): object 61934 deDE = "Kohlenpfanne der schlafenden Flamme" (GEMETEN, klopt met de opdracht).
Zone-ID's zijn die van de tooltip; de zonenamen komen uit DB2 AreaTable (Forever build 1.60.1.71309, enUS): 17 The Barrens, 38 Loch Modan, 40 Westfall, 45 Arathi Highlands, 406 Stonetalon Mountains.

| ID | enUS | deDE | frFR | esES | esMX | ptBR | ruRU |
|---|---|---|---|---|---|---|---|
| 415106 | Burned-Out Remains | Ausgebrannte Überreste | Restes brûlés | Restos carbonizados | Restos quemados | Restos Queimados | Прогоревшие останки |
| 415107 | Burned-Out Remains | Ausgebrannte Überreste | Restes brûlés | Restos carbonizados | Restos quemados | Restos Queimados | Прогоревшие останки |
| 424010 | Nailed Plank | Planke mit Nagel | Planche clouée | Tablón claveteado | Tabla clavada | Tábua com Pregos | Доска с гвоздями |
| 417072 | Nailed Plank | Festgenagelte Planke | Planche à clous | Tablón claveteado | Tabla clavada | Tábua com Pregos | Доска с гвоздями |
| 424005 | Pocket Litter | Taschenmüll | Litière de poche | Basura de bolsillo | Basura de bolsillo | Lixo de Bolso | Карманный мусор |
| 424012 | Mound of Dirt | Erdhaufen | Monticule de terre | Túmulo de barro | Túmulo de barro | Monturo de Terra | Куча грязи |
| 424007 | Carved Figurine | Geschnitzte Figure | Figurine sculptée | Figurilla tallada | Figurilla tallada | Estatueta Entalhada | Вырезанная статуэтка |
| 406918 | Messenger Bag | Kuriertasche | Sac de messager | Bolsa de mensajero | Bolso de mensajero | Bolsa de Mensageiro | Сумка посланника |
| 424006 | Hastily Rolled-Up Satchel | Hastig eingerollter Beutel | Besace roulée à la hâte | Cartera enrollada a toda prisa | Cartera enrollada a las apuradas | Algibeira Enrolada às Pressas | Наскоро завернутая сумка |

Telling: 9 objecten x 7 talen = 63 cellen, alle 63 GEMETEN. Plus de controle 61934 deDE.

## Let op

- **424010 en 417072 zijn twee verschillende objecten met dezelfde enUS-naam "Nailed Plank", maar in deDE en frFR heten ze verschillend** (deDE "Planke mit Nagel" vs "Festgenagelte Planke"; frFR "Planche clouée" vs "Planche à clous"). In esES, esMX, ptBR en ruRU zijn ze gelijk. Zoek dus per ID, niet per naam.
- 415106 en 415107 hebben in alle 7 talen dezelfde naam.
- deDE 424007 staat in de bron als "Geschnitzte Figure" (zo gemeten; "Figur" zou de gewone spelling zijn). Letterlijk overgenomen uit de tooltip; niet gecorrigeerd. AFGELEID: mogelijk een Blizzard-typefout of een Wowhead-fout, niet nagemeten in de client.
- esMX verschilt van esES bij 415106/415107, 424010/417072, 406918 en 424006.
- "cache" bij enUS: die run las de cache van een eerdere enUS-tooltip-lookup (tooltips blijven 3 dagen); de inhoud staat er hierboven.

## Zone en plek volgens de Wowhead-tooltip (per object, in alle 7 talen gelijk)

De tooltip noemt een zone-ID en spawn-coordinaten (x,y in procenten van de kaart).

| ID | zone-ID | zone | spawns (x,y) |
|---|---|---|---|
| 415106 | 40 | Westfall | 37.4,50.6 / 37.5,50.7 |
| 415107 | 40 | Westfall | 37.4,50.6 / 37.5,50.4 / 37.5,50.7 |
| 424010 | 40 | Westfall | 37.4,50.7 / 37.5,50.8 |
| 417072 | 17 | The Barrens | 46.4,73.8 / 46.5,73.9 |
| 424005 | 406 | Stonetalon Mountains | 40.7,52.4 / 40.8,52.6 |
| 424012 | 406 | Stonetalon Mountains | 39.6,49.9 |
| 424007 | 38 | Loch Modan | 49.4,12.9 / 49.5,12.8 |
| 406918 | 45 | Arathi Highlands | 22.4,24.2 / 22.5,24.2 |
| 424006 | 45 | Arathi Highlands | 22.4,24.2 / 22.5,24.2 |

Antwoord op de vraag: **415106 staat in Westfall (zone 40), niet in de Barrens.** In de Barrens (zone 17) staat 417072 (Nailed Plank).
Wat de tooltip NIET zegt: bij welke quest elk object hoort en in welke volgorde van de keten. Dat is niet gemeten.
Onderverdeling: elk object toont als type "Quest" (de tooltip-regel, in de taal van de client: Quest, Quête, Misión, Missão, Задание).
