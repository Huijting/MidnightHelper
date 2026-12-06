# Shaman statwaarde, ronde A (feiten) - 6 dec 2026

Alleen onderzoek. Er is geen code gewijzigd. Forever-build in de bronnen: 1.60.1.71309 (client) en DB2 ChrClasses build 70959.
GEMETEN = gezien in een genoemde bron met datum. AFGELEID = zelf beredeneerd.
Let op: bijna alles hieronder komt van derden (foreverdb.net, RankedBoost, Method.gg, Warcraft Tavern). Alleen de Blizzard-regels zijn van Blizzard zelf.

## Tabel met de feiten

| # | Feit | Waarde | Bron en datum | Status |
|---|---|---|---|---|
| 1 | Agility naar crit, Shaman, per level | Agility voor 1% crit: L1 6,1 / L10 7,3 / L15 8,2 / L20 9,4 / L25 10,3 / L30 11,5 / L60 19,7. Dus bij level 15-20: ongeveer 0,12 tot 0,11% crit per Agility | foreverdb.net/stats/shaman, "extracted 2026-12-05", uit WoW Forever beta-client build 1.60.1.71309 | GEMETEN (derde partij die de client uitleest; zelf niet nagerekend) |
| 2 | Agility naar crit, level 60 | 1% per ongeveer 20 Agility (19,7 bij foreverdb) | Warcraft Tavern (geen datum), RankedBoost (3 okt en 26 nov 2026, build 1.60.1.71139), foreverdb 5 dec | GEMETEN, 3 bronnen, geen Blizzard |
| 3 | Agility naar armor | 2 armor per Agility | foreverdb 5 dec 2026; Warcraft Tavern; Forever client-string noemt Armor | GEMETEN (getal van derden, string van de client) |
| 4 | Agility naar dodge | Getal NIET bekend. foreverdb: "de hoeveelheid staat niet in de client". Warcraft Tavern zegt 1% per 20 Agility, maar RankedBoost zegt "nog aan het controleren" | foreverdb 5 dec; Warcraft Tavern; RankedBoost | Niet gemeten. Het Tavern-getal is AFGELEID uit Classic |
| 5 | Agility naar AP voor Shaman | 0 AP. Strength geeft 2 AP | DB2 ChrClasses build 70959 (al bekend); foreverdb 5 dec: Strength +2 AP | GEMETEN |
| 6 | Stamina naar health | foreverdb (uit client, 5 dec): 10 health per Stamina na de eerste 20; de eerste 20 geven 1 health per punt. Blizzard hotfix 1 dec: 15 health per Stamina (was 10). Typisch levelend karakter +25% health, level 60 dungeon-gear +35% | Blizzard-forum "WoW: Forever Hotfixes - December 1, 2026"; foreverdb.net/stats | Beide GEMETEN, maar ze botsen. foreverdb toont 10, de hotfix zegt 15. Waarschijnlijk wordt de hotfix aan de serverkant gedaan en staat hij niet in de client-tabel (AFGELEID). Hotfix noemt geen levelvoorwaarde. Of de eerste 20 punten nu 1 of iets anders geven na de hotfix: niet gemeten |
| 7 | Toughness (Shaman) | Blizzard 7 okt: "geeft geen Armor meer, geeft nu een percentage Stamina". Rang 1 = +2% Stamina; 5 rangen, dus 10% op 5/5 | Blizzard Class Deep Dive Mage en Shaman, 7 okt 2026 (worldofwarcraft.blizzard.com/en-us/news/24302097); Wowhead Forever tooltip spell 16252 via gamedata, 6 dec 2026; DB2 SpellEffect 16252: aura 137, base points 2, build 1.60.1.71309; RankedBoost 26 nov | Blizzard-regel en rang 1 GEMETEN. 10% op 5/5 komt van RankedBoost (derde partij), niet zelf getest |
| 8 | Armor naar damage reduction | Geen Forever-formule gepubliceerd. foreverdb noemt alleen het plafond: "Armor kan schade niet met meer dan 75% verminderen". Hun rekenmachine gebruikt de Classic-formule, zelf gelabeld "Speculation". Classic-formule: DR = Armor / (Armor + 400 + 85 x level van de aanvaller); voor een level 20 mob is de noemer Armor + 2100 (1000 armor is dan ongeveer 32%) | foreverdb 5 dec (plafond 75%); Classic-formule uit zoekresultaten van wiki-spiegels (niet op een eerste bron gelezen); een bugmelding op kami-labs.fr: Sunder in Forever-dungeons zou 40% verliezen waar de formule 14% geeft | Het plafond is GEMETEN. De formule voor Forever is AFGELEID uit Classic en niet bevestigd. De bugmelding wijst erop dat Forever misschien anders rekent |
| 9 | AP naar DPS | 14 AP = 1 DPS (voor wapenschade) | foreverdb.net/stats, 5 dec 2026: "elke 14 voegt 1 schade per seconde toe aan je wapen" | GEMETEN (derde partij). Dus 1 Strength = 2 AP = ongeveer 0,14 DPS (AFGELEID, rekensom) |
| 10 | Agility in DPS | Agility geeft Shaman geen AP, dus alleen crit. Bij level 20: 1 Agility = ongeveer 0,106% crit (1/9,4) | Rekensom op feit 1 | AFGELEID |
| 11 | Wat Blizzard zegt over Enhancement-stats | "Strength is altijd hun sterkste stat" (6 nov). In de deep dive van 7 okt, de dev notes van 3 nov en de hotfix van 1 dec staat niets over Agility of Stamina voor Enhancement | Blizzard 6 nov (al bekend); de drie andere teksten gelezen via WebFetch | GEMETEN dat die drie teksten het niet noemen. Andere blauwe posts niet allemaal doorzocht |
| 12 | Mental Dexterity | AP = 50/100/150% van Intellect (was 33/67/100%) | Blizzard Beta Development Notes, bijgewerkt 2 nov (forumdatum 3 nov 2026) | GEMETEN |
| 13 | Guide-volgorde Enhancement | "Hit > Strength > Intellect > Crit/Agility > Spirit/Mp5". "Flat crit is zeldzamer en meestal beter, maar Agility is ook prima" | Method.gg Forever, 3 dec 2026, patch 1.60.1 | GEMETEN (derde partij) |
| 14 | Enemy-schade, zelfde hotfix | Buitenwereld +20%, dungeons 50+ +10%, bandage/eten/healing potion +25% health | Blizzard-forum, 1 dec 2026 | GEMETEN |

## Korte uitleg voor Rob (alleen rekenvoorbeeld, AFGELEID)

- Fine Leather Belt tegenover Handstitched: +2 Agility en +2 Stamina en 40 tegen 31 armor, maar 1 Strength minder.
- 1 Strength = 2 AP = ongeveer 0,14 DPS. Dat is zeker meer dan 2 Agility = ongeveer 0,2% crit bij level 20.
- Reken bij level 20: 2 Agility is ongeveer 0,21% crit (2 / 9,4). Bij een basisschade van 10 DPS is dat ongeveer 0,02 DPS extra. De 1 Strength levert ongeveer 0,14 DPS. Dus puur op schade wint Strength ruim.
- De Stamina is wel echt iets: 2 Stamina = ongeveer 20 tot 30 health (10 of 15 per punt, zie feit 6). Daarom is "een beetje tellen" voor Agility, Stamina en Armor verdedigbaar. Maar het blijft een kleine waarde.
- Dit is een voorbeeld voor de Opus-ronde, geen weging.

## Wat ik NIET kon meten

1. Dodge per Agility. foreverdb zegt dat het niet in de client staat. Het Tavern-getal (1 per 20) is Classic-afgeleid en onbevestigd.
2. De echte Forever-formule voor armor naar schadevermindering. Alleen het plafond van 75% is gezien. Gt-tabellen (GameTables) zijn niet beschikbaar via DB2, dus ik kon ze niet zelf uitlezen.
3. Of 15 health per Stamina (hotfix 1 dec) ook in de client staat. foreverdb (5 dec) toont nog 10. Dit moet in het spel gemeten worden.
4. Health van de eerste 20 Stamina-punten na de hotfix. Alleen "1 per punt" van foreverdb (uit de client).
5. Of de 14-AP-naar-1-DPS-regel ook na de beta-aanpassingen blijft gelden. Het komt van foreverdb, niet van Blizzard.
6. Toughness op rang 5 in het spel (alleen RankedBoost).
7. Of Blizzard ergens anders (andere blauwe posts, Q&A) iets zegt over Agility of Stamina voor Enhancement. Ik heb drie teksten gelezen. Leeg zoeken bewijst niets.
8. De bronnen foreverdb.net, RankedBoost, Method.gg en Warcraft Tavern zijn derde partijen. Ik heb er geen code of data uit gekopieerd. Alleen getallen als feit gemeld.

## Bronnen

- https://foreverdb.net/stats/shaman en https://foreverdb.net/stats (5 dec 2026, build 1.60.1.71309)
- Blizzard-forum "WoW: Forever Hotfixes - December 1, 2026" (us.forums.blizzard.com/en/wow/p/31138095)
- Blizzard Class Deep Dive Mage en Shaman, 7 okt 2026 (worldofwarcraft.blizzard.com/en-us/news/24302097)
- Blizzard Beta Development Notes (forumdatum 3 nov 2026)
- RankedBoost Forever stats (rankedboost.com/world-of-warcraft/forever/stats/agility/), 3 okt en 26 nov 2026
- Method.gg Forever Enhancement, 3 dec 2026
- Warcraft Tavern stats guide (geen datum)
- gamedata.py via de voordeur: SpellEffect 16252 en Wowhead Forever tooltip, 6 dec 2026
- DB2 ChrClasses build 70959 (al bekend)
