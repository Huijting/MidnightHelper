# Prot Paladin statwaarde, ronde A (feiten) - 6 dec 2026

Alleen onderzoek. Er is geen code gewijzigd. Forever-build in de bronnen: client 1.60.1.71309.
GEMETEN = gezien in een genoemde bron met datum. AFGELEID = zelf beredeneerd.
Let op: bijna alle cijfers komen van derden (foreverdb.net, Method.gg, Warcraft Tavern, kami-labs). Alleen de Blizzard-regels en de DB2/Wowhead-tooltips zijn eerste bron.
Dit rapport hergebruikt `docs/forever/SHAMAN_STATWAARDE_RONDE_A_2026-12-06.md`. Wat voor de Paladin anders is, staat in blok 3.

## 1. Wat Blizzard zegt over Prot Paladin

| # | Feit | Bron en datum | Status |
|---|---|---|---|
| 1 | "We are leaning more into Paladin tanks favoring Spell Power as their primary stat for dealing damage." | Blizzard-forum "WoW Forever Hotfixes" (thread 2403040), post 12, 17 nov 2026 (notes van 17 nov) | GEMETEN |
| 2 | "Soulforge Armor (upgraded Dungeon Set for tanks) now has Spell Power (was Strength)." | Zelfde post 12, 17 nov 2026 | GEMETEN |
| 3 | Soulforge-set: Strength is vervangen door Spell Power. Per stuk Spell Power erbij: pols +6, riem +12, schouders +9, broek +16, helm +13, handen +12, schoenen +8, borst +14. Intellect ging ook omhoog (bv. borst 12 naar 18, pols 5 naar 8). Strength-cijfers staan er niet in. | GameLeap artikel "WoW Forever hotfixes: UBRS difficulty and Soulforge changes", 18 nov 2026 | GEMETEN (derde partij) |
| 4 | "Stamina now provides 15 health per point (was 10 health per point) of Stamina above 20 points of Stamina." | Zelfde thread, post 17, 1 dec 2026 | GEMETEN |
| 5 | Over Defense, Block (als stat), Agility en Armor voor Paladins: geen regel gevonden in de posts 1 tot en met 19 (laatste post 5 dec 2026). Alleen "Plated Armorfish ... Armor multiplied by Bear Form" (Druid, 1 dec) en "Abyssal Bubble ... can no longer block, dodge or parry" (mob, 16 nov) komen voor. | Zelfde thread. De pagina is groot; ik las alle tekst via twee WebFetch-aanroepen (tekens 0-100000 en 100000-einde) | GEMETEN dat die woorden daar niet staan voor Paladins. Een lege zoekactie bewijst niet dat Blizzard het nergens zegt |
| 6 | Class Deep Dive Paladin (artikel 24302099, "15 oktober", jaar niet in de tekst): Toughness "moved from row 2 up to row 1"; Anticipation "Maximum increase to Defense doubled to 20 Defense, was 10"; Sacred Duty "Increases total Stamina by up to 4%"; Redoubt "Block Chance ... up to 20% instead of 30%"; Improved Righteous Fury "up to 6% reduced damage taken". Stats, Spell Power, Strength, Armor en Shieldsworn staan er NIET in. | worldofwarcraft.blizzard.com/en-us/news/24302099 | GEMETEN |
| 7 | Toughness (Paladin) staat op Wowhead Forever als: "Increases your armor value from items by 2%." (rang 1, spell 20143, vereist level 1) | Wowhead tooltip via gamedata, 6 dec 2026 | GEMETEN |

## 2. Waarde per punt voor een Paladin

| # | Stat | Waarde | Bron en datum | Status |
|---|---|---|---|---|
| 8 | 1 Strength | 2 attack power (Warrior, Paladin, Shaman, Druid: 2; anderen 1) | foreverdb.net/stats en /stats/paladin, uit client 1.60.1.71309, 5 dec 2026 | GEMETEN (derde partij die de client uitleest) |
| 9 | 1 Strength | 1 Block Value per 20 Strength (Warrior, Paladin, Shaman) | Zelfde bron | GEMETEN. Dus 1 Strength = 0,05 block value (AFGELEID, rekensom) |
| 10 | 14 attack power | 1 schade per seconde voor je wapen | foreverdb.net/stats/paladin, 5 dec 2026 | GEMETEN. 1 Strength = 2 AP = ongeveer 0,14 DPS (AFGELEID) |
| 11 | 1 Agility | 2 armor | foreverdb 5 dec 2026 | GEMETEN |
| 12 | 1 Agility, crit | Paladin: Agility per 1% crit: L1 4,7 / L10 5,8 / L15 7,0 / L20 8,1 / L30 10,7 / L40 13,5 / L50 16,5 / L60 19,8 | foreverdb.net/stats/paladin, 5 dec 2026 (PlayerExpectedStat) | GEMETEN. Bij level 20 is 1 Agility ongeveer 0,12% crit (1/8,1, AFGELEID) |
| 13 | 1 Agility, dodge | De waarde staat niet in de client ("a bonus exists, but the amount isn't in the client") | foreverdb 5 dec 2026 | Niet gemeten |
| 14 | 1 Agility, attack power | Voor de Paladin niet genoemd. foreverdb noemt AP per Agility alleen voor Hunter en Rogue (1). | foreverdb 5 dec 2026 | GEMETEN dat Paladin er niet bij staat. Dus 0 AP is AFGELEID |
| 15 | 1 Stamina | foreverdb (client): 10 health per punt na de eerste 20; de eerste 20 geven 1 per punt. Blizzard-hotfix 1 dec: 15 per punt boven 20 Stamina. | foreverdb 5 dec 2026; Blizzard post 17, 1 dec 2026 | Beide GEMETEN, maar ze botsen. Zelfde situatie als bij de Shaman: de hotfix zit waarschijnlijk niet in de clienttabel (AFGELEID). Telt voor ieder level hetzelfde |
| 16 | 1 Intellect | 15 mana per punt na de eerste 20. Spell crit: 1% per 59,9 Intellect op level 60 (L1 13,3 / L20 24,0 / L40 40,7) | foreverdb.net/stats/paladin, 5 dec 2026 | GEMETEN |
| 17 | 1 Spirit | Geen waarde in de client (health en mana regen niet uit te lezen) | foreverdb 5 dec 2026 | Niet gemeten |
| 18 | Ratings (alle levels) | 5 block rating = 1% block; 15 parry = 1%; 12 dodge = 1%; 14 crit = 1%; 10 hit = 1% | foreverdb 5 dec 2026 | GEMETEN |
| 19 | Defense | Elk punt boven het maximum van je level: +0,04% dodge, parry en block, en 0,04% minder kans om geraakt of gecrit te worden. 440 Defense = immuun tegen crits van raidbazen. | foreverdb 5 dec 2026 | GEMETEN (derde partij) |
| 20 | Toughness | +2% armor uit items per rang (rang 1 gemeten). DB2 SpellEffect 20143 (build 1.60.1.71309): effect 0 aura 142 basis 2; effect 1 aura 466 basis 2. Wat aura 466 doet is niet uitgezocht. | Wowhead tooltip + DB2, 6 dec 2026 | Tooltip GEMETEN. Aura-betekenis AFGELEID (142 = armor-percentage uit items zoals in Classic) |
| 21 | Sacred Duty | +4% totale Stamina (tot 4%) | Blizzard deep dive, 15 okt | GEMETEN |

## 3. Armor naar schadevermindering (zie het Shaman-rapport)

| # | Feit | Bron | Status |
|---|---|---|---|
| 22 | Armor kan schade niet meer dan 75% verminderen. | foreverdb 5 dec 2026 | GEMETEN |
| 23 | Formule: Classic is DR = Armor / (Armor + 400 + 85 x level van de aanvaller). Forever heeft geen gepubliceerde formule. foreverdb zegt zelf "speculation, based on Classic". Een bugmelding op kami-labs.fr (Sunder) wijst erop dat Forever misschien anders rekent. | foreverdb; Shaman-rapport | Plafond GEMETEN. Formule voor Forever is AFGELEID |
| 24 | Verschil met de Shaman: de Paladin draagt Plate (Warrior-pak). Bastion of Stormwind (schild, item level 25) heeft 495 Armor; dat is veel meer dan wat een Shaman uit lederen/mail items haalt. Warcraft Tavern: "Mail before level 40 and Plate after". Een schild telt dus zwaar mee in Armor. | Wowhead Forever tooltip item 9607, 6 dec 2026; Warcraft Tavern (geen datum) | Tooltip GEMETEN. Het "zwaar tellen" is AFGELEID |
| 25 | Paladin heeft Toughness op rang 1 van level 1: +2% armor uit items, geen Stamina (de Shaman-versie is +2% Stamina per rang). | Wowhead tooltip, 6 dec 2026 | GEMETEN |

## 4. Hoe guides tank-stats ordenen (Forever)

| # | Bron | Volgorde | Datum | Status |
|---|---|---|---|---|
| 26 | Method.gg, cheat sheet en Stats & BIS pagina, patch 1.60.1 | Max level: 1) Critical Strike Immunity (440 Defense) 2) Stamina 3) Hit (8%) 4) Expertise 5) Spell Power 6) Shield Block Chance 7) Critical Strike 8) Shield Block Value. Pagina zegt: "early assumption ... will be verified". Armor, Strength en Agility staan niet in de volgorde. | Pagina "last updated 1st Dec, 2026" | GEMETEN (alleen max level, geen levelen) |
| 27 | Warcraft Tavern (www.warcrafttavern.com/forever/guides/protection-paladin/) | Geen rangorde ("We're waiting to see level 60 to figure out exact stat priorities"). Volgorde van de secties: Hit, Spell Power, Stamina/Armor/Avoidance, Strength en AP, Crit, Agility. Spell Power = "primary damaging stat". Strength = AP 1:2, "second damaging stat". Stamina: "always better, especially as a tank". Agility: "some crit and armor". Defense niet besproken. Block geen stat; "always use a shield". | Geen datum op de pagina; zijbalk toont posts van 4 dec 2026 | GEMETEN (sectievolgorde is geen echte rangorde) |
| 28 | wowforeverbuilder (snapshot, uit MH-code `ForeverMainStats.lua`) | "Defense to 440, Stamina, Spell power, Intellect, Block value, Armor" | Snapshot 3 nov 2026, client 1.60.1.70753 | GEMETEN door eerdere sessie; dit keer niet zelf herlezen (de URL gaf 404) |
| 29 | Mobalytics Prot (uit MH-code) | "from 20 Spell Power, Stamina, Intellect, Strength" | 8 nov 2026 | Uit MH-code overgenomen, niet herlezen (Mobalytics gaf 403) |
| 30 | Icy Veins Forever Prot stat priority (uit MH-code) | Agility voor Strength bij een tank | 4 nov 2026 | Uit MH-code overgenomen, niet herlezen (403). Zoekresultaat zegt wel: bij het levelen heb je vaak weinig keus en "Protection Paladin can benefit from every stat" |
| 31 | kami-labs.fr Prot Paladin | Geen statvolgorde. Wel: Redoubt en Shield Specialization bouwen "a wall of blocks rather than dodges". | Gepubliceerd 14 sept 2026, simulatiedata 15 nov 2026 | GEMETEN |

Geen echte volgorde voor levelen (15 tot 60, dungeons) gevonden. Method (26) is voor max level. Blizzard noemt Spell Power als hoofdstat (1, 2).

## 5. Defense en Block als itemstat, en wat de client geeft

| # | Feit | Bron | Status |
|---|---|---|---|
| 32 | Forever ItemSparse bevat itemstats van de soorten 12, 13, 14, 15 en 48. De testitems heten "Test Defense Chest" (12), "Test Dodge Chest" (13), "Test Parry Chest" (14) en "Test Block Chest" (15). Dus 12 = Defense rating, 13 = Dodge, 14 = Parry, 15 = Block rating. | DB2 ItemSparse build 1.60.1.71309 (wago.tools), 6 dec 2026 | GEMETEN |
| 33 | Soort 48 komt voor bij o.a. item 11307 (Massive Longbow) en item 19431 (naast 15 en 12). Dat 48 = Block Value is Classic/retail-kennis, niet in deze tabel gelezen. | DB2 ItemSparse | Item-ids GEMETEN. Betekenis van 48 AFGELEID |
| 34 | Slechts 45 items hebben zo'n stat in slot 0. Alleen in slot 0 geteld; slot 1 en later zijn niet geteld. Voor een gewoon levelend-gear is dit dus zeldzaam. | DB2 ItemSparse `--count`, 6 dec 2026 | GEMETEN (slot 0 alleen) |
| 35 | Bastion of Stormwind (9607, schild, Paladin-only, ilvl 25): tooltip "495 Armor", "9 Block", "Equip: Increased Defense +3." Defense staat in DB2 in slot 0 als soort 12. De "9 Block" is de basiswaarde van het schild, niet een bonusstat. | Wowhead Forever tooltip + DB2, 6 dec 2026 | GEMETEN |
| 36 | `ForeverQuestHint.lua`, functie `Stats`: leest STRENGTH, AGILITY, INTELLECT, SPIRIT, STAMINA, SPELL_POWER, SPELL_HEALING_DONE, SPELL_DAMAGE_DONE, MANA_REGENERATION, school-damage keys en DPS (plus enchant-stats). Defense, Block, Block Value, Dodge, Parry en Hit worden NIET gelezen. Armor komt via aparte functie `Armor()`. | MH-code, gelezen 6 dec 2026 | GEMETEN |
| 37 | De exacte sleutelnamen die `C_Item.GetItemStats` in Forever teruggeeft voor 12, 13, 14, 15, 48 zijn niet in het spel gemeten. Waarschijnlijk (retail-namen): `ITEM_MOD_DEFENSE_SKILL_RATING_SHORT`, `ITEM_MOD_DODGE_RATING_SHORT`, `ITEM_MOD_PARRY_RATING_SHORT`, `ITEM_MOD_BLOCK_RATING_SHORT`, `ITEM_MOD_BLOCK_VALUE_SHORT`. | Retail-kennis | AFGELEID |
| 38 | Of de client "Equip: Increased Defense +3" (een spell-effect van het item, geen itemstat) via GetItemStats teruggeeft: niet gemeten. Zo'n effect staat meestal niet in GetItemStats. | Redenering | AFGELEID |

## Korte uitleg voor Rob (rekenvoorbeeld, AFGELEID)

- Een Prot Paladin met Spell Power als hoofdstat: Blizzard zegt dat (17 nov). Strength geeft nog 2 AP en 1 block value per 20, maar de Soulforge-set heeft Strength laten vallen.
- Stamina: 1 punt = 10 of 15 health (zie rij 15). Dat is veilig om te tellen.
- Agility: 2 armor per punt en een beetje crit (ongeveer 0,12% per punt op level 20). Dodge is niet bekend. Klein getal.
- Armor: een schild geeft al snel honderden armor. Toughness voegt maar 2% op de items-armor toe. De Armor-regel in MH zou dus meetellen, maar of 1 Armor gelijk staat aan een stuk Stamina is een keuze voor de Opus-ronde.
- Dit is geen weging.

## Wat ik NIET kon meten

1. Dodge per Agility (foreverdb: staat niet in de client).
2. De echte Forever-formule voor armor naar schadevermindering. Alleen het plafond 75% is gezien. GameTables zijn niet via DB2 leesbaar.
3. Of 15 health per Stamina (hotfix 1 dec) in de client staat. foreverdb (5 dec) toont 10. Dit moet in het spel gemeten worden.
4. Wat aura 466 doet in Toughness (spell 20143) en of rang 2 tot 5 +2% extra geven. Alleen rang 1 is gelezen.
5. De exacte `ITEM_MOD_*`-namen voor Defense, Block, Dodge en Parry in Forever. Rob moet een schild met Defense (bv. item 9607) in het spel laten dumpen via `C_Item.GetItemStats`.
6. Het aantal items met Defense/Block in slot 1 tot 9 van `StatModifier_bonusStat`. Alleen slot 0 geteld.
7. Een echte tank-volgorde voor levelen 15-60. Icy Veins Forever (403), Mobalytics (403), wowforeverbuilder (404) en het Method-levelen (404) waren niet te lezen. De cijfers uit wowforeverbuilder, Mobalytics en Icy Veins hierboven komen uit MH-code, niet uit deze ronde.
8. Of Blizzard elders (andere blauwe posts, Q&A) iets zegt over Defense, Block of Armor voor Paladins. Lege zoekactie bewijst niets.
9. Wowhead.com zelf (guidepagina's) niet geprobeerd: 403 voor scripts en CAPTCHA in de browser.
10. Derde partijen (foreverdb.net, Method.gg, Warcraft Tavern, GameLeap, kami-labs) zijn alleen als getal of korte quote gebruikt. Er is geen code of data gekopieerd.

## Bronnen

- foreverdb.net/stats/paladin en /stats (5 dec 2026, client 1.60.1.71309)
- Blizzard-forum "WoW Forever Hotfixes" thread 2403040 (posts t/m 5 dec 2026)
- Blizzard Class Deep Dive Paladin (worldofwarcraft.blizzard.com/en-us/news/24302099, 15 okt)
- GameLeap "WoW Forever hotfixes: UBRS difficulty and Soulforge changes" (18 nov 2026)
- Method.gg Forever Protection Paladin, cheat sheet en Stats & BIS (1 dec 2026, patch 1.60.1)
- Warcraft Tavern Forever Protection Paladin (geen datum)
- kami-labs.fr Prot Paladin Forever (14 sept 2026)
- gamedata.py via de voordeur: DB2 ItemSparse en SpellEffect, Wowhead Forever tooltips item 9607 en spell 20143 (6 dec 2026, build 1.60.1.71309)
- MH-code: `Modules/ForeverMainStats.lua` en `Modules/ForeverQuestHint.lua` (6 dec 2026)
- `docs/forever/SHAMAN_STATWAARDE_RONDE_A_2026-12-06.md`
