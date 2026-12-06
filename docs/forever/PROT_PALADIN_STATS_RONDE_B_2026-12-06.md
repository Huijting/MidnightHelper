# Prot Paladin statwaarde, ronde B (controle en weging) - 6 dec 2026

**Voorstel (Stamina = 1, hoofdstat): `minor = { ARMOR = 0.025, INTELLECT = 0.15, STRENGTH = 0.1, AGILITY = 0.1 }` en `spellW = 0.5` (blijft).** Voor een tankende Prot Paladin, levelen 15-60, dungeons en solo. Alle gewichten zijn AFGELEID.

Ik heb alleen onderzoek gedaan en geen code gewijzigd. Onder `docs/` las ik alleen de twee bestanden die de opdracht noemt: het ronde A-rapport en het Shaman ronde B-rapport. Verder heb ik alleen dit bestand geschreven.
GEMETEN = gezien in een genoemde bron met datum. AFGELEID = zelf beredeneerd.

## 1. Toetsing van ronde A

| # | Punt van A | Oordeel | Waarom |
|---|---|---|---|
| 1 | Blizzard 17 nov: "Spell Power as their primary stat" (A #1-2) | BEVESTIGD | Post 12 van Kaivax in thread 2403040. Mijn pagina toonde 18 nov 3:24 (dat is 17 nov in de VS). Gelezen op 6 dec (GEMETEN). Daar staat ook: Soulforge Armor "now has Spell Power (was Strength)". Let op de woorden: "primary stat **for dealing damage**". Blizzard zegt dus niet dat Spell Power boven Stamina gaat. Dat past bij de huidige rij: Stamina eerst, spell damage als tweede (AFGELEID). |
| 2 | Stamina = 15 health per punt boven 20 (hotfix 1 dec; A #4/#15) | BEVESTIGD (in het spel nog meten) | Post 17, 1 dec (getoond 21:58), onder het kopje Classes en nog een keer onder PvP (GEMETEN). In dezelfde post: health van een levelend character "about 25%" hoger, op level 60 "about 35%". Eten, bandages en potions +25%. Vijanden buiten doen +20% schade, vijanden in dungeons vanaf 50 +10% (GEMETEN). De client zet 15 niet vast in de code. Hij vraagt het op met `UnitHPPerStamina` (client-Lua, Forever 71309; GEMETEN). De "10" van foreverdb is dus waarschijnlijk oud (AFGELEID). |
| 3 | 2 armor per Agility (A #11) | BEVESTIGD | `ARMOR_PER_AGILITY = 2` in de client-Lua, Forever 71309 (GEMETEN). Agility geeft ook dodge. Dat vraagt de client aan een C-functie (`GetDodgeChanceFromAttribute`). De grootte is dus onbekend (GEMETEN dat het zo werkt, getal niet gemeten). |
| 4 | Strength = 2 AP, plus 1 block value per 20 Strength (A #8-9) | BEVESTIGD | DB2 ChrClasses, Forever build 1.60.1.71309, via gamedata op 6 dec: Paladin AttackPowerPerStrength 2, AttackPowerPerAgility 0, RangedAttackPowerPerAgility 0. Positieve controle: Shaman 2 / 0 (GEMETEN). In de client-Lua staat `BLOCK_VALUE_PER_STRENGTH = 20` (GEMETEN). Dat dit voor de Paladin geldt, zegt foreverdb (derde partij). De Lua toont het getal, niet de lijst met classes. |
| 5 | Toughness: +2% armor uit items (A #7/#20/#25) | BEVESTIGD voor rang 1 | DB2 SpellEffect 20143: aura 142 met basis 2 en MiscValue 1, en aura 466 met basis 2. DB2 Spell 20143: "Increases your armor value from items by $s1%." (GEMETEN, 6 dec). Wat aura 466 doet, weet ik niet. In dezelfde zoekactie vond ik geen rijen voor 20144 en 20145. Dat bewijst niet dat er geen hogere rangen zijn. |
| 6 | 14 AP = 1 DPS (A #10) | BEVESTIGD voor de client | `ATTACK_POWER_MAGIC_NUMBER = 14` in de client-Lua (GEMETEN). |
| 7 | Intellect = 15 mana per punt boven 20 (A #16) | BEVESTIGD | `MANA_PER_INTELLECT = 15` en `INTELLECT_BREAK = 20` in de client-Lua. Ook `STAMINA_BREAK = 20` (GEMETEN). |
| 8 | Defense: 0,04% per punt (A #19) | Deels BEVESTIGD | In de client-Lua staat `STAT_PER_DEFENSE = 0.04` per Defense-punt boven level x 5. Een vijand mist of crit 0,04% minder per punt verschil. `BASE_ENEMY_MISS` en `BASE_ENEMY_CRIT` zijn 5.0 (GEMETEN). Dat Defense ook 0,04% dodge, parry en block geeft, staat alleen bij foreverdb (derde partij). Block chance en block value komen uit C-functies (`GetBlockChance`, `GetShieldBlock`). |

Rob kan twee dingen zelf in het spel bekijken:
- **Muis op Stamina.** De regel "Increases Health by X" toont zijn echte health uit Stamina.
- **Muis op Armor.** Die tooltip toont zijn echte schadevermindering (STAT_ARMOR_TOTAL_TOOLTIP, zie het Shaman-rapport).

## 2. Hoe ik weeg (alles AFGELEID)

**Uitgangspunt.** De tank moet eerst blijven leven. Daarna moet hij de vijanden vasthouden (dreiging). Dan pas komt sneller doden. 1 Stamina = 15 health, en dat noem ik 1 punt.

**Schattingen die ik gebruik (NIET gemeten).** De health komt uit mijn geheugen van Classic, plus de +25% van Blizzard. De armor is een schatting voor een tank met schild.

| Level | Health | Armor (A) | 400 + 85 x mob-level (K) | A + K |
|---|---|---|---|---|
| 15 | ~650 | ~600 | 1675 | 2275 |
| 30 | ~1500 | ~1500 | 2950 | 4450 |
| 45 | ~2800 | ~2700 | 4225 | 6925 |
| 60 | ~4500 | ~4500 | 5500 | 10000 |

### Armor: 0,025 (marge 0,02-0,03)

- De formule voor armor naar schadevermindering is in Classic: armor / (armor + 400 + 85 x level). Voor Forever is die niet bevestigd. De client vraagt het aan een C-functie.
- Met die formule geldt: 1 armor meer haalt ongeveer 1/(A + K) van de fysieke klappen weg.
- 1 Stamina geeft 15/health meer buffer.
- Zet je die twee naast elkaar, dan is 1 armor waard: health / (15 x (A + K)) Stamina. Dat vermenigvuldig je nog met het deel van de schade dat fysiek is (p).

| Level | p = 1 (alles fysiek) | p = 0,8 |
|---|---|---|
| 15 | 0,019 | 0,015 |
| 30 | 0,0225 | 0,018 |
| 45 | 0,027 | 0,022 |
| 60 | 0,030 | 0,024 |

- **Goed nieuws.** Health en armor groeien samen. Het gewicht blijft dus bijna gelijk van level 15 tot 60.
- **Armor doet meer dan buffer.** Elke klap wordt kleiner. Dan hoeft de healer minder te healen, en solo hoef je minder te eten. Stamina doet dat niet. Daarom kies ik de bovenkant van het midden: 0,025.
- **Toughness** (+2% op item-armor) verandert dit bijna niet.
- **Vergelijking met de Shaman.** Daar is Armor/Stamina 0,02/0,3 = 0,067. Dat is hoger, omdat de Shaman-ronde Stamina bewust zwak telde (alleen veiligheid). Voor een tank telt Stamina volledig. Dan is armor-per-punt naast Stamina klein. Dat botst dus niet.

### Spell damage: 0,5 (blijft; 0,4 is ook te verdedigen)

- Blizzard: Spell Power is de hoofdstat **voor schade** (17 nov, GEMETEN). Voor een tank is schade vooral dreiging.
- De guides zetten Stamina boven Spell Power. Method (max level, 1 dec): Stamina 2e, Spell Power 5e. wowforeverbuilder: Defense, Stamina, Spell power. Zie A #26 en #28. Mobalytics (A #29) zegt "from 20 Spell Power, Stamina, ...".
- 0,5 betekent: 1 spell damage telt half zoveel als 1 Stamina. Dat is de keuze van 25 nov. Ik vond niets dat die keuze weerlegt.
- **Wat ervoor pleit om te zakken.**
  - De hotfix van 1 dec gaf 15 in plaats van 10 health per Stamina. Maar de health steeg ook met ongeveer 25%.
  - Per punt is Stamina daardoor ongeveer 1,2 keer zo veel waard geworden (15/1,25 = 12, tegen 10).
  - Strikt doorgerekend wordt 0,5 dan 0,42.
  - Vijanden slaan ook harder (+20% buiten, +10% in dungeons vanaf 50; GEMETEN). Dat maakt overleven belangrijker.
- **Waarom ik toch 0,5 houd.**
  - Het verschil tussen 0,4 en 0,5 is kleiner dan de onzekerheid van de oorspronkelijke keuze.
  - In een dungeon houdt dreiging de groep in leven. Ook dat is overleven.
  - De Soulforge-set geeft tanks nu Spell Power (GEMETEN). Blizzard wil dus dat tanks het dragen.
- Als Rob ziet dat Spell Power-items te vaak winnen van Stamina, zet dan 0,4.

### Intellect: 0,15 (marge 0,1-0,2)

- 1 Intellect = 15 mana (GEMETEN).
- Een Prot Paladin betaalt zijn dreigingsspells met mana, en solo ook zijn heals. Zonder mana houdt hij niets meer vast.
- Mana komt wel terug, en het telt alleen in lange gevechten. Daarom weegt het veel minder dan 15 health uit Stamina.
- wowforeverbuilder en Mobalytics zetten Intellect boven Strength (A #28-29, uit MH-code, niet herlezen). Daarom zet ik Intellect iets boven Strength.

### Strength: 0,1 (marge 0,05-0,15)

- 1 Strength = 2 AP = 0,143 melee-DPS (rekensom op GEMETEN getallen).
- De block value (0,05 per punt) is te klein om te tellen.
- Strength helpt dus alleen voor dreiging. Warcraft Tavern noemt het de "second damaging stat", na Spell Power (A #27).
- Ik neem 1 Strength = een vijfde van 1 spell damage. Dat is een keuze. De Forever-coëfficiënten van Paladin-spells heb ik niet.

### Agility: 0,1 (marge 0,07-0,17)

- 2 armor x 0,025 = 0,05. Dat stuk rust op GEMETEN getallen.
- Crit: op level 30 ongeveer 0,09% per punt (A #12, foreverdb). Dat geeft een beetje dreiging, ongeveer 0,02-0,03.
- Dodge: onbekend. Het levert misschien 0 tot 0,09 op.
- Samen: 0,07-0,17. Het midden is ongeveer 0,1.
- Het armor-stuk telt niet dubbel. De armor-regel op een item toont alleen de armor van het item, niet de armor uit Agility.
- Icy Veins zet Agility boven Strength (A #30, uit MH-code). Warcraft Tavern noemt Strength eerder. De guides zijn het oneens, en dodge is onbekend. Daarom geef ik ze hetzelfde gewicht.

### Defense en Block: nu niet lezen

- **Waarde van Defense** (AFGELEID). Eén punt geeft ongeveer 0,12% minder raak (miss, plus dodge en parry volgens foreverdb), plus wat block en minder crits. Samen is dat ongeveer 0,16-0,2% minder fysieke schade.
  - In Stamina is dat ongeveer 0,07-0,09 op level 15, 0,16-0,2 op level 30 en 0,5-0,6 op level 60. Het groeit met het level.
  - Voor levelen zou ik later `DEFENSE = 0.15` kiezen.
- **Waarom nu niet.**
  - MH leest geen Defense-sleutel (`Stats()` in ForeverQuestHint.lua; GEMETEN). Een minor-sleutel DEFENSE geeft dus altijd 0 zolang de code niet verandert.
  - De sleutelnaam die het spel teruggeeft, is niet gemeten (A #37).
  - Het is zeldzaam: 45 items in slot 0 (A #34).
- **Block rating en block value.** De block chance en block value van een Paladin zijn niet gemeten (C-functies). Ze leveren per punt waarschijnlijk weinig op, en de items zijn zeldzaam. Niet toevoegen.
- Eerst moet Rob één schild met Defense laten dumpen, bijvoorbeeld Bastion of Stormwind (9607). Daarna kun je pas iets bouwen.

## 3. Doorrekeningen

Gewichten: Stamina 1, spell damage 0,5, Armor 0,025, Intellect 0,15, Strength 0,1, Agility 0,1. Voor de Prot-rij is `row.dsta` altijd 0, want `stamTie = false` en Stamina is de hoofdstat (Score, r.347; GEMETEN). Alles staat dus in `row.ds`.

### (a) Borststuk +40 armor +3 Sta, tegen borststuk +0 armor +5 Sta

- 3 + 40 x 0,025 = **4,0** tegen **5**. Het +5 Sta-item wint met 1,0.
- Marge armor 0,02-0,03: 3,8 tot 4,2. Het +5 Sta-item wint altijd.
- **Omslagpunt:** armor 0,05 per punt. Of: 80 armor verschil in plaats van 40.
- **Klopt dat?** Op level 30 is 40 armor ongeveer 0,9% minder fysieke schade. 2 Stamina is 30 health, ongeveer 2% meer. Stamina wint terecht (AFGELEID).
- **Wat MH verandert.** Draag je het armor-item en krijg je het +5 Sta-item aangeboden? Vandaag: ds = 2, armorverlies 40/10 = 4. Dat is meer dan 2, dus "ongeveer gelijk". Nieuw: ds = 5 - 4 = 1, dus "beter".

### (b) Schild +60 armor, tegen schild +6 spell damage

- 60 x 0,025 = **1,5** tegen 6 x 0,5 = **3,0**. Het spell damage-schild wint ruim.
- Marge: met spellW 0,4 en armor 0,03 wordt het 1,8 tegen 2,4. Spell damage wint nog steeds.
- **Omslagpunt:** spellW 0,25, of armor 0,05, of 120 armor verschil.
- **Eerlijk gezegd.** Hier kies je tussen overleven en dreiging.
  - 60 armor is op level 30 ongeveer 1,35% minder fysieke schade (AFGELEID).
  - Wat 6 spell damage aan dreiging oplevert, weet ik niet. De coëfficiënten zijn niet gemeten.
  - Mijn gewichten laten dreiging winnen als het armorverschil klein is. Dat is een keuze, geen meting.
  - Schilden hebben veel armor (Bastion of Stormwind: 495; GEMETEN). Tussen twee echte schilden is het verschil waarschijnlijk vaak groter dan 120. Dan wint het armor-schild (AFGELEID).
- **Wat MH verandert.** Vandaag: ds = 3, armorverlies 60/10 = 6. Dat is meer dan 3, dus "ongeveer gelijk". Nieuw: ds = 3 - 1,5 = 1,5, dus "beter". Rob gaat dit verschil zien.
- **Let op.** Het telt alleen als de regel "spell damage" (algemeen) of "Holy damage" is. Is het een andere school of alleen healing? Dan geeft MH geen oordeel (SpellUnweighable, r.279-292 en r.842-846; GEMETEN).

### (c) +4 Str, tegen +2 Sta

- 4 x 0,1 = **0,4** tegen **2**. Stamina wint met 1,6.
- **Omslagpunt:** Strength 0,5. Dan zou Strength net zoveel waard zijn als spell damage. Dat haalt het nergens.
- **Klopt dat?** 4 Str is 0,57 melee-DPS en 0,2 block value. 2 Sta is 30 health. Ja (AFGELEID).
- De uitkomst is dezelfde als vandaag. Alleen het verschil wordt kleiner (vandaag 2).

### (d) +3 Agi, tegen +1 Sta

- 3 x 0,1 = **0,3** tegen **1**. Stamina wint met 0,7.
- **Omslagpunt:** Agility 0,33.
- **Klopt dat?** 3 Agi is 6 armor (ongeveer 0,13% op level 30), wat crit en onbekende dodge. 1 Sta is 15 health, ongeveer 1%. Zelfs met veel dodge wint Stamina (AFGELEID).
- De uitkomst is dezelfde als vandaag.

### Extra: stof tegen mail of plate (de sterkste reden voor ARMOR)

- Ik vond in ForeverQuestHint.lua geen filter op armorsoort. Ik zocht op cloth, plate, subclass en classID. Alleen wapens en schilden worden op soort bekeken (r.1136-1146, voor de "past bij je richting"-regel). Een lege zoekactie bewijst niets, dus dit is AFGELEID. Een Paladin mag stof dragen.
- Voorbeeld met verzonnen getallen, alleen voor de som: een stoffen borststuk met +10 spell damage en +5 Sta, tegen een borststuk met +7 Sta en 200 armor meer.
- **Je draagt het zware borststuk, en krijgt stof aangeboden.**
  - Vandaag: ds = 5 + 5 - 7 = 3. Armorverlies 200/10 = 20, dus "ongeveer gelijk".
  - Nieuw: 10 - (7 + 5) = -2, dus "niet beter". Dat is beter advies.
- **Je draagt stof, en krijgt het zware borststuk aangeboden.**
  - Vandaag: ds = -3, dus "niet beter". Dat is fout voor een tank.
  - Nieuw: +2, dus "beter". De reden-tekst zegt dan dat de kleine stats de doorslag geven.
- **Omslagpunt:** 120 armor verschil.

### Extra controles (AFGELEID)

| Geval | Som | Uitkomst | Redelijk? |
|---|---|---|---|
| +10 Int tegen +2 Sta | 1,5 tegen 2 | Stamina | Ja |
| +6 spell damage +5 Int tegen +4 Sta | 3 + 0,75 = 3,75 tegen 4 | Stamina, net | Ja, twijfelgeval |
| +1 Sta en -15 armor tegen niets | 1 - 0,375 = 0,625 | Beter (vandaag: "ongeveer gelijk") | Ja. 15 health (1%) tegen 15 armor (0,34%) |
| +2 Sta en -100 armor tegen niets | 2 - 2,5 = -0,5 | Niet beter (vandaag: "ongeveer gelijk") | Ja. 30 health (2%) tegen 100 armor (2,2%) |

## 4. Sidegrade-advies

**Wat de code nu doet** (ForeverQuestHint.lua r.809-822; GEMETEN).
- Sidegrade telt het Stamina-verlies, plus 1 punt per 10 armor verlies (0,1 per punt). Dat werkt als een veto.
- Is `curMinor.ARMOR` gezet, dan telt het armor-verlies niet mee.
- Voor de Prot-rij is `row.dsta` altijd 0. Met ARMOR in minor gaat Sidegrade voor Prot dus **nooit** meer af.

**Mijn advies: zo laten.**
- De veto rekent 0,1 per armorpunt. Mijn schatting is 0,019-0,03. De veto is dus 3 tot 5 keer te streng voor een tank.
- Met ARMOR in minor telt elk armorpunt gewoon mee in de score. Dan is de veto niet meer nodig. Dubbel tellen zou fout zijn.
- **Wat Rob gaat zien:** (a) omgekeerd en (b) gaan van "ongeveer gelijk" naar "beter". Kleine armorverliezen tegen echte winst worden "beter". Grote armorverliezen worden "niet beter".
- Een extra band voor "ongeveer gelijk" raad ik niet aan.
- Een randgeval: bij precies gelijke score kijkt IsBetter nog naar armor (r.867). Dan telt armor een tweede keer, maar alleen als tiebreak. Dat doet geen kwaad.

**Zijopmerkingen (GEMETEN in de code, niet gevraagd).**
- De Prot-rij staat nu op r.97 van ForeverMainStats.lua, niet meer op r.89.
- De Ret-rij (r.100-101) heeft sinds 6 dec al `minor = { AGILITY = 0.2, STAMINA = 0.3, ARMOR = 0.02 }`, de Shaman-getallen. Die heb ik niet onderzocht.
- Wapen-DPS telt voor Prot nooit mee. De code telt DPS alleen als STRENGTH of AGILITY een hoofdstat is. Dit voorstel verandert dat niet.

## 5. Wat ik niet kon meten

1. **Rob's echte health en armor per level.** Mijn tabel is een schatting. Is de health hoger dan ik denk, dan wordt het armor-gewicht iets hoger.
2. **Of `UnitHPPerStamina` in het spel echt 15 geeft.** Muis op Stamina.
3. **De armor-formule van Forever.** Die zit in een C-functie. Muis op Armor geeft het echte percentage.
4. **Dodge per Agility.** C-functie, geen getal.
5. **De dreiging en coëfficiënten van Paladin-spells in Forever** (Righteous Fury, Consecration, Holy Shield, seals). Daardoor zijn spellW, Strength en Intellect beleidskeuzes.
6. **Welk deel van de schade fysiek is** in dungeons van level 15-60. Ik nam 0,8 tot 1.
7. **De `ITEM_MOD_*`-namen voor Defense, Block, Dodge, Parry en Block value.** Ook niet of "Increased Defense +3" in `GetItemStats` staat.
8. **Wat aura 466 in Toughness doet, en of er rang 2 tot 5 is.** Geen rijen voor 20144 en 20145 gevonden. Leeg zoeken bewijst niets.
9. **Block chance en block value van een Paladin.** C-functies.
10. **Hoe vaak een Prot Paladin in Forever zonder mana valt.** Het Intellect-gewicht is een schatting.
11. **Icy Veins, Mobalytics en wowforeverbuilder** heb ik niet herlezen. Die volgorden komen uit MH-code, via ronde A.
12. **Niets is in het spel getest.** Alle "vandaag" en "nieuw" uitkomsten komen uit het lezen van de code.

## 6. Bronnen

- DB2 ChrClasses, SpellEffect en Spell, Forever build 1.60.1.71309, via gamedata.py (voordeur), 6 dec 2026.
- Blizzard-forum "WoW Forever Hotfixes", thread 2403040: post 12 (notes 17 nov, getoond 18 nov 3:24) en post 17 (1 dec, getoond 21:58). Gelezen op 6 dec 2026.
- Gethe/wow-ui-source, tak `forever`, "1.60.1 (71309)", 5 dec 2026. Dit is Blizzard's eigen UI-code, gespiegeld. Gelezen op 6 dec: PaperDollFrameStats.lua en PaperDollFrameConstants.lua. Dat armor uit `C_PaperDollInfo.GetArmorEffectiveness` komt en de tooltip-string, heb ik uit het Shaman ronde B-rapport (zelfde bron).
- MH-code, alleen gelezen: `Modules/ForeverMainStats.lua` r.97 en r.100-101; `Modules/ForeverQuestHint.lua` r.243-355 (WEIGHT, curSpellW, curMinor, SpellValue, SpellUnweighable, MainFor, Score) en r.809-868 (Sidegrade, IsBetter).
- `docs/forever/PROT_PALADIN_STATS_RONDE_A_2026-12-06.md` en `docs/forever/SHAMAN_STATWAARDE_RONDE_B_2026-12-06.md` (door de opdracht genoemd).
- Derde partijen (foreverdb.net, Method.gg, Warcraft Tavern, GameLeap) alleen via ronde A, als getal of korte quote. Ik heb geen code of data uit addons gebruikt.
