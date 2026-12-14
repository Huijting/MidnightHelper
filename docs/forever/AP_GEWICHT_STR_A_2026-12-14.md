# Wat is 1 Attack Power waard naast Strength? (ronde A, 14 dec 2026)

Vraag: groene item-stat "+X Attack Power" (ItemSparse stat 38) naast Strength / Agility / Stamina, voor Warrior Arms/Fury, Warrior Protection, Paladin Retribution en Shaman Enhancement in WoW Forever (patch 1.60.1).
Per bewering: GEMETEN (gezien in een bron met datum), AFGELEID (bedacht uit die bronnen), NIET GEMETEN.
Er is niets in code of git veranderd. Van `docs/` is alleen het beer-rapport gelezen dat in de opdracht stond (als vormvoorbeeld).

## 1. Kort antwoord

| Rol | AP per Str / per Agi | Voorstel `minor.ATTACK_POWER` (Strength = 1) | Rij in `ForeverMainStats.lua` |
|---|---|---|---|
| Warrior Arms/Fury | 2 / 0 | 0,45 | `WARRIOR` (regel 51), nog geen `minor` |
| Warrior Protection | 2 / 0 | 0,27 (Stamina = 1, zwakke bron) | `TANK.WARRIOR` (regel 203), nog geen `minor` |
| Paladin Retribution | 2 / 0 | 0,45 (0,42 mag ook) | `PALADIN` (regel 55) en `BY_TREE.PALADIN[3]` (regel 144) |
| Shaman Enhancement | 2 / 0 | 0,45 | `SHAMAN` (regel 78) en `BY_TREE.SHAMAN[2]` (regel 160) |

Alle waarden zijn AFGELEID uit de bronnen hieronder. Er is geen gids met een officieel "AP-gewicht voor MH". Wel zeggen vijf onafhankelijke bronnen hetzelfde: 1 AP is ongeveer 0,42 tot 0,5 van 1 Strength.

## 2. (a) AP per Strength en per Agility

GEMETEN, DB2 ChrClasses, Forever build 1.60.1.71346 (wago.tools via `gamedata.py`, cache):

| Klasse | AttackPowerPerStrength | AttackPowerPerAgility | RangedAttackPowerPerAgility |
|---|---|---|---|
| Warrior (ID 1) | 2 | 0 | 2 |
| Paladin (ID 2) | 2 | 0 | 0 |
| Shaman (ID 7) | 2 | 0 | 0 |
| Druid (ID 11) | 2 | 0 | (code-commentaar noemt dit al) |

Dus 1 Strength = 2 AP en 1 Agility = 0 AP voor alle vier de rollen.
Dit klopt met de tekst van de gidsen: Icy Veins Arms/Fury/Prot Warrior (4 nov 2026): "Each point of Strength gives ... 2 melee Attack Power", Agility "but no melee Attack Power". Icy Veins Enhancement (7 dec 2026): "Strength provides 2 Attack Power per point", Agility "does not provide Attack Power". Method Ret (9 nov 2026): "1 Str = 2 AP".
Met Blessing of Kings (+10% Strength) wordt 1 Strength 2,2 AP. Icy Veins zegt dat zelf (Enhancement: "roughly 2.2 AP per point of Strength").
Ranged AP per Agility (alleen Warrior, 2) is niet van belang: de drie melee-rollen gebruiken stat 38. Stat 39 (ranged AP, 20 items) valt buiten deze vraag.

## 3. (b) Wat zeggen de gidsen?

Eerst de gidsen met alleen een volgorde (geen getallen), dan de bronnen met getallen.

### Volgorde zonder getallen
GEMETEN (via WebFetch-samenvatting, dus uit de tweede hand):
- Method Arms Warrior, 30 nov 2026, patch 1.60.1: Hit tot 8% > Crit > Haste > Strength > Agility > Stamina. AP staat er niet bij.
- Method Fury Warrior, 30 nov 2026: Hit tot 8% > Crit > Haste > Strength > Agility > Hit boven 8% > Stamina.
- Method Protection Warrior, 30 nov 2026: Stamina > Expertise > Hit > Defense > Armor > Crit > Agility > Strength > ... AP staat er niet bij.
- Method Retribution Paladin, 9 nov 2026 (werk in uitvoering): "Hit > Expertise > Spell Power > Strength/Attack Power > Intellect > Crit".
- Method Enhancement Shaman, 3 dec 2026: Hit > Strength > Intellect > Crit/Agility > Spirit/Mp5.
- Icy Veins Arms Warrior (bijgewerkt 4 nov 2026): "Haste, Agility, Attack Power, and the amount of each stat still matter". Over AP: "Compare flat Attack Power with the amount you'd gain from Strength". Geen gewicht.
- Icy Veins Fury Warrior (4 nov 2026): "a starting point rather than a set of fixed stat weights". "Attack Power ... is not a weaker version of Strength that should be ignored: compare the amount on the item with the Attack Power you would gain from Strength." Bloodthirst gebruikt 45% van je AP. 14 AP = 1 wapen-DPS.
- Icy Veins Protection Warrior (4 nov 2026): Strength geeft threat via AP; Shield Slam schaalt met Block Value, niet met AP. Sunder Armor krijgt threat direct van AP.
- Icy Veins Enhancement Shaman (7 dec 2026): Hit > Expertise > Crit > Intellect > Strength. "Attack Power: Every 14 points increases your Weapon DPS by 1."
- Wowhead Forever Ret (23 nov 2026): zet "Attack Power" op plaats 11 van 13, onder Strength, Spell Damage, Agility en Intellect.

### Bronnen met getallen (stat-gewichten, alles ten opzichte van 1 AP = 1)
Dit zijn sim- of sheet-gewichten van derden. Ze zijn geen officiële Blizzard-cijfers.

| Rol | Bron (datum, patch/build) | Strength | Agility | Attack Power | Stamina |
|---|---|---|---|---|---|
| Arms | wowhandbook.com (11 dec 2026, client 1.60.1.71346) | 2,2 | 1,82 | 1 | 0,4 |
| Fury | wowhandbook.com (11 dec 2026) | 2,2 | 2,25 | 1 | 0,4 |
| Fury | brokenmeta.gg (undatum) | 2,2 | 1,63 | 1 | - |
| Ret | wowhandbook.com (13 dec 2026) | 2,43 | 2,07 | 1 | 0,4 |
| Ret | foreverdb.net sim (13 dec 2026, build 1.60.1.71346) | 2,2 | 1,33 | 1 | - |
| Ret | brokenmeta.gg (build 1.60.1.70753) | 2,4 | 1,89 | 1 | - |
| Ret | Wowhead Forever (23 nov 2026) | 2,4 AP | 1,9 AP | 1 | - |
| Ret | timesaver.gg (5 dec 2026, patch 1.60.1) | 2 | 1,3 | 1 | 0,25 |
| Enhancement | brokenmeta.gg (undatum) | 2,2 | 1,46 | 1 | - |

Daaruit AP / Strength (gedeeld door de Strength-kolom):
- 1 / 2,2 = 0,45 (Arms, Fury, Enhancement, Ret volgens foreverdb)
- 1 / 2,4 = 0,42 en 1 / 2,43 = 0,41 (Ret volgens brokenmeta, Wowhead, wowhandbook)
- 1 / 2 = 0,5 (timesaver Ret, en het kale "1 Str = 2 AP" zonder Kings)

De waarde 2,2 komt overeen met 2 AP x 1,1 (Blessing of Kings). Dat is AFGELEID, het staat niet zo in de bron.

### Protection Warrior
GEMETEN, wowhandbook.com (13 dec 2026, client 1.60.1.71346), blad "Protection Leveling", met Stamina = 1:
Defense 1,5, Stamina 1, Agility 0,57, Strength 0,54, Attack Power 0,27, Block Value 0,1.
Dit is de enige bron met getallen voor Prot Warrior. Het blad heet "Leveling", dus het is niet bewezen dat het ook voor level 60 geldt. Icy Veins en Method zetten AP/Strength bij Prot onderaan of noemen het niet.
Op de MH-schaal (Stamina = 1) is AP dan 0,27, en 0,27 / 0,54 = 0,5 van Strength.

## 4. (c) Voorstel op onze schaal

### Warrior Arms/Fury (rij `WARRIOR`)
- AFGELEID: `minor = { ATTACK_POWER = 0.45 }`. Strength = 1 (eerste hoofdstat), dus 1 AP = 0,45 Strength. Past bij wowhandbook (2,2 voor Arms en Fury), brokenmeta en Icy Veins (2,2 AP per Strength met Kings).
- Het is één rij voor Arms en Fury samen (geen `BY_TREE.WARRIOR`). Beide bronnen geven voor Arms en Fury dezelfde 2,2. Dus één getal is genoeg.
- De rij heeft nog geen `minor`. Een `minor` toevoegen heeft geen invloed op `stamTie = true` zolang je alleen ATTACK_POWER in `minor` zet (AFGELEID, ForeverQuestHint.lua zet alleen stats uit `minor` die niet al in `main` staan).
- Kanttekening (niet gevraagd, AFGELEID): wowhandbook zet Agility voor Arms op 1,82/2,2 = 0,83 van Strength en voor Fury op 2,25/2,2 = 1,02. Onze rij telt Agility als 0,5. Dat staat los van AP, maar de rij ligt daar mogelijk te laag.

### Warrior Protection (`TANK.WARRIOR`, regel 203)
- Enige getallen: wowhandbook Prot-blad. Op de schaal Stamina = 1 geeft dat `ATTACK_POWER = 0.27`.
- Ik zou 0,27 alleen gebruiken als Rob een oordeel over AP-items bij Prot wil. Reden: één bron, een "Leveling"-blad, en Icy Veins/Method zetten AP of Strength laag. Zonder dat getal geeft MH geen oordeel over AP-items voor Prot ("geen bron" voor level 60).
- Bij een Prot Warrior geeft Strength ook AP, maar `TANK.WARRIOR` heeft Strength niet in `main`. Wowhandbook geeft Strength 0,54 (Stamina = 1). Als `ATTACK_POWER` erin komt, hoort Strength er logischerwijs ook in (`minor.STRENGTH = 0.54`). Dat is AFGELEID.

### Paladin Retribution (`BY_TREE.PALADIN[3]` regel 144 en klasserij `PALADIN` regel 55)
- AFGELEID: `ATTACK_POWER = 0.45` in beide rijen (ze zijn elkaar spiegel: "Same as the Ret row below").
- Bronnen geven 1 / 2,2 tot 1 / 2,43. Dat is 0,41 tot 0,45. Een getal van 0,42 is evenmin fout. Het verschil is kleiner dan de onzekerheid in de bronnen zelf. Ik kies 0,45 omdat dat gelijk is aan Arms, Fury en Enhancement.
- Dit verandert niet bij Champion of the Light (level 35, Intellect gelijk aan Strength): AP komt alleen uit Strength, niet uit Intellect.
- De rij heeft al `minor = { AGILITY = 0.2, STAMINA = 0.3, ARMOR = 0.02 }`. Voeg `ATTACK_POWER = 0.45` daar bij.

### Shaman Enhancement (`BY_TREE.SHAMAN[2]` regel 160 en klasserij `SHAMAN` regel 78)
- AFGELEID: `ATTACK_POWER = 0.45` in beide rijen. Bron: brokenmeta Enhancement (Strength 2,2 tegen AP 1) en Icy Veins (Strength 2 AP, ruwweg 2,2 met Kings).
- Eén extra bron met getallen voor Enhancement heb ik niet gevonden (alleen brokenmeta, undatum). Daarom is de zekerheid hier lager dan bij Warrior en Paladin.
- Kanttekening (niet gevraagd): met Mental Dexterity geeft Intellect 1 AP per punt (Icy Veins 7 dec 2026, "100% conversion"). Dat geeft AP via Intellect, niet via een item-stat. Het verandert het gewicht van de stat AP op een item niet.

## 5. Voor de code (AFGELEID)

- De loader moet `ITEM_MOD_ATTACK_POWER_SHORT` omzetten naar de sleutel `ATTACK_POWER`. Zonder die koppeling telt de 285-items-stat niet mee (zie `BEER_ATTACK_POWER_A_2026-12-14.md`). Of `C_Item.GetItemStats` die sleutel echt teruggeeft is in het spel nog niet gemeten (NIET GEMETEN).
- Het beer-voorbeeld is `ATTACK_POWER = 0.225` met Strength 0,45, dus ook ongeveer 0,5 van Strength. De nieuwe waarden volgen dezelfde regel, alleen met 0,45 omdat de bronnen 2,2 noemen.

## 6. Beperkingen

- De Method- en Icy Veins-gegevens zijn gelezen via WebFetch. Dat geeft een korte samenvatting van een klein model, dus citaten zijn uit de tweede hand. Alleen de Icy Veins-tekst via de Exa-zoekmachine kwam direct uit de pagina.
- De bronnen met getallen (wowhandbook, brokenmeta, foreverdb, timesaver) zijn sims of eigen sheets van derden. Ze meten wat 1 AP kost in DPS (of "waarde"), niet wat Blizzard bedoelt. Ze lopen onderling een paar procent uiteen (2,0 tot 2,43 voor Strength).
- De ChrClasses-tabel is gelezen via de deelde voordeur. Mijn eerste twee jobs werden door een andere helper opgepakt (de uitvoer had geen "job:"-regel). De derde keer lukte via het Write-gereedschap, direct gevolgd door `_probe.py`.
- Niet gedaan: wowforeverbuilder en Wowhead Forever voor Arms/Enhancement (geen getallen te vinden; Wowhead Fury noemt alleen een volgorde zonder AP).

## Bronnen
- Wago.tools DB2 ChrClasses, Forever build 1.60.1.71346 (`tools/gamedata.py`, in cache).
- Method.gg Forever: Arms Warrior, Fury Warrior, Protection Warrior (30 nov 2026), Retribution Paladin (9 nov 2026), Enhancement Shaman (3 dec 2026).
- Icy Veins Forever stat-pagina's: Arms, Fury, Protection Warrior (4 nov 2026), Enhancement Shaman (7 dec 2026).
- wowhandbook.com: Warrior (11 dec 2026) en Paladin (13 dec 2026) stat priority, client 1.60.1.71346.
- brokenmeta.gg: Fury, Arms, Ret (build 1.60.1.70753), Enhancement guides, Level 60 stat priority.
- foreverdb.net/sim/paladin/retribution (13 dec 2026, build 1.60.1.71346).
- timesaver.gg Ret stat priority (5 dec 2026, patch 1.60.1).
- Wowhead Forever: Fury (10 dec 2026), Ret (23 nov 2026) stat priority.
- `Modules/ForeverMainStats.lua` regels 50-245, `Modules/ForeverQuestHint.lua` regels 240-365 (alleen gelezen).
- `docs/forever/BEER_ATTACK_POWER_A_2026-12-14.md` (vormvoorbeeld uit de opdracht).
