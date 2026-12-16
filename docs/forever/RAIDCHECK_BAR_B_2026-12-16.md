# RAIDCHECK The Barrow Deeps (map 3052) - ronde B - 16 dec 2026

Onafhankelijke ronde B. Ronde A NIET gelezen.
Gelezen in de addon: ForeverRaidGuideData.lua regels 29-32 en 102-190, plus de FDG_BAR_-regels in Locales/enUS.lua (7220-7266).
Achtergrond: barrow_B1.md / barrow_B2.md (10 dec).

Woorden:
- GEMETEN = zelf gezien in de genoemde bron, op de genoemde datum.
- AFGELEID = mijn redenering.
- NIET NAGELOPEN = deze ronde niet gecontroleerd.

## Bronnen

| Code | Bron | Datum |
|---|---|---|
| BLZ-HF | Blizzard, "WoW Forever Hotfixes" (blokken 10, 11, 14 en 15 dec): worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-15-2026 | 15 dec 21:50 UTC |
| BLZ-K10 | Kaivax, forum: us.forums.blizzard.com/en/wow/t/wow-forever-raid-adjustments-december-10/2446356 | 10 dec 23:20 UTC |
| BLZ-K16 | Kaivax, forum: us.forums.blizzard.com/en/wow/t/wow-forever-additional-raid-adjustments-december-16/2452302 | 16 dec 02:13 UTC |
| FORUM | Speler Arkelias, forum: us.forums.blizzard.com/en/wow/t/barrow-deeps-was-fun-after-the-nerfs/2452618 | 16 dec 12:24 UTC |
| DB2 | wago.tools, forever build 1.60.1.71427 (via gamedata) | gelezen 16 dec |
| WH | Wowhead forever tooltip-JSON (via gamedata) | gelezen 16 dec |
| WCL | forever.warcraftlogs.com/zone/race/3003 | 16 dec |
| WFP | wowforeverprogress.com/en/raids/barrow-deeps/sonya-darkhallow (telt alleen aangemelde guilds) | 16 dec |
| AWF | armorywowforever.com/world-first/raids/barrow-deeps | 16 dec |
| UM | umbralmarket.com/forever/guides/barrow-deeps/{dellynar-songwood, ravus-and-darlissa, sonya-darkhallow, umbrinoth}. Gids op basis van kills; kills tot 16 dec 10:15 CET. | 15-16 dec |
| WCF | wowcampfire.com/guides/raid-barrow-deeps | bijgewerkt 16 dec |
| TS | timesaver.gg/guides/wow-forever/barrow-deeps en timesaver.gg/blog/wow-forever-barrow-deeps-raid-guide | bijgewerkt 16 dec |
| HS | hotspawn.com/world-of-warcraft/news/barrow-deeps-secret-boss-umbrinoth-wow-forever | 16 dec 13:22 UTC |
| EC | epiccarry.com/blogs/barrow-deeps-bosses/ | 16 dec 12:32 UTC |
| WFB | wowforever.be/news/a-hidden-ninth-boss-waits-in-the-barrow-deeps/ | 15 dec 22:10 UTC |
| IV | icy-veins.com/wow-forever/...-boss-guide (alleen datamine, "coming soon") | 11-12 dec |
| WM | warcraftmaps.com/raids/barrow-deeps/sonya-darkhallow (datamine) | 14 dec |
| RT | raventome.com/en/raids/the-barrow-deeps/ (datamine) | 15 dec |
| K | Kesslive, YouTube "WEEK 1 BARROW DEEPS EASY 5/8 RAID BOSS GUIDE!" (uit barrow_B1) | 9 dec |
| MN | mmonerds.com/guides/the-barrow-deeps-raid-guide-wow-forever/ (uit barrow_B2) | 10 dec |
| B1 | barrow_B1.md: tooltip-spell-ids van de bazen 6-8 | 10 dec |

Over onafhankelijkheid:
- UM, HS, EC, WFB en TS vertellen allemaal hetzelfde Umbrinoth-verhaal. Ze kunnen één bron delen (AFGELEID).
- Ik tel ze daarom samen als maximaal 2 bronnen.
- UM gebruikt voor Inexorable Advance een ander spell-id (1387356) dan de tooltip (1297898). Dat wijst op echte logs, niet op een kopie van de tooltip (AFGELEID).

---

## Per sleutel

### Ingang en info-regels

- **Ingang Hyjal 70,62** (ForeverRaidGuideData regel 30, `guess = true`): **NOG ONZEKER**.
  - TS schrijft "not yet verified" (GEMETEN, 16 dec).
  - UM haalt het via ConquestCapped en noemt het "unconfirmed" (GEMETEN).
  - Niemand heeft het punt in het spel gemeten.
  - WCF zegt dat de Hyjal-ingang direct naar Well of Sorrow leidt (GEMETEN, 16 dec).
  - De DB2-tabel JournalInstance kon ik niet lezen voor forever (HTTP 400, 16 dec). Dat bewijst niets.
  - Guess laten staan.
- **FDG_BAR_INFO_WAYS**: **KLOPT**.
  - WCF (16 dec): de ingangen in Hyjal en Winterspring leiden naar verschillende eerste bazen.
  - K (9 dec): via Winterspring is Chillhowl de eerste baas, via Hyjal is dat Well of Sorrow.
- **FDG_BAR_INFO_BLACKMAW**: **NIET NAGELOPEN** (heeft geen guess-vlag).
- **FDG_BAR_INFO_DOOR**: **FOUT in het detail**.
  - De deur en de brooch kloppen (WCF, WM).
  - De Intricate Filigree heeft in DB2 ItemSparse 277153 MinFactionID 2819 en MinReputation 5 (GEMETEN, build 71427). Dat 5 "Honored" betekent, is AFGELEID: DB2 telt de standen vanaf 0.
  - Volgens WCF en de gidsen wordt de filigree verkocht bij Honored met The Watchers (GEMETEN).
  - Volgens UM kwamen raiders met Friendly gewoon door de deur (GEMETEN, 16 dec).
  - Conclusie: alleen wie de brooch maakt, heeft Honored nodig (AFGELEID uit deze twee).
  - Voorstel: "The last three bosses are behind a locked door. You need the Brooch of the Wardens for it. Only the player who makes the brooch needs Honored reputation with The Watchers."
- **FDG_BAR_INFO_UMBRINOTH**: **KLOPT**.
  - BLZ-K16 (16 dec), letterlijk: "The recently discovered Umbrinoth will not be adjusted. He's intended to be an optional challenge."
  - Kleine aanpassing: Blizzard noemt hem nergens een "boss nine". "Ninth boss" komt van de gidsen.
- **FDG_BAR_INFO_UMBRINOTH_HOW**: **FOUT / onvolledig**.
  - Hij komt pas na Sonya (de 8e baas). Je moet haar lijk met een res-spell weer tot leven wekken, met haar praten en dan door de gang lopen die zij opent.
  - Bronnen: UM, HS, EC, WFB en TS (GEMETEN, 15-16 dec). Dat zijn mogelijk 2 bronnen of minder, zie boven.
  - Voorstel: "He only appears after Sonya Darkhallow is beaten: bring her back to life with a resurrection spell, talk to her, and follow the passage she opens."
  - Guess mag eraf.
- **FDG_BAR_INFO_BROOCH**: **KLOPT**.
  - Bronnen: WCF (16 dec) en WM (14 dec): Thera Duskwhisper bij Lake Kel'Theril in Winterspring.
  - De gidsen noemen nog meer stappen voor Secret of the Barrow Deeps: 2 Arcanite Bar, 1 Greater Eternal Essence en de Intricate Filigree (GEMETEN). Deze stappen staan niet in onze tekst.
- **FDG_BAR_INFO_UNBEATEN**: **FOUT (verouderd)**. Alle 9 zijn verslagen. Zie "Nieuw sinds 11 dec".
  - Advies: de regel weghalen, of vervangen door: "The first raids beat bosses 6 to 8 and Umbrinoth on 15 December."

### Baas 1 Chillhowl

- **FDG_BAR_1_D1**: NIET NAGELOPEN.
- **FDG_BAR_1_D2**: NIET NAGELOPEN. Blizzard heeft wel 10% van zijn Blizzard af gehaald (BLZ-HF 10 dec).
- **FDG_BAR_1_D3**: NIET NAGELOPEN.
  - BLZ-HF: op 10 dec is een fout opgelost waarbij Stalagmite Upheaval twee keer raakte.
  - Op 15 dec is er 10% van Stalagmite Upheaval af gehaald.
  - De spellnaam bestaat dus (GEMETEN).
- **FDG_BAR_1_T**: NIET NAGELOPEN.

### Baas 2 Elder Tangleclaw

- **FDG_BAR_2_D1**: **KLOPT** voor Fire en Wind.
  - WCF (16 dec): "Flame Nova hits the whole raid and grows 20% stronger with every pulse" en "every melee hit he lands speeds up his attacks by another 10%".
  - B1 had dit uit de tooltips 1298920/1298921.
  - Water en Earth: NIET NAGELOPEN.
- **FDG_BAR_2_D2**: NIET NAGELOPEN. In B1 al bevestigd door K en CC.
- **FDG_BAR_2_D3**: **KLOPT**.
  - WCF (16 dec): "Chain Lightning at up to five players, so ranged should stand about five yards apart".
  - Tooltip 1302131 (B1).
- **FDG_BAR_2_T**: **KLOPT** voor "Fire first" (WCF, 16 dec). De rest van de volgorde: NIET NAGELOPEN.

### Baas 3 Khalith en Broodweaver Arrax

- **FDG_BAR_3_D1**: **KLOPT**.
  - Blizzard noemt de grote spin officieel "Broodweaver Arrax" (BLZ-K10 en BLZ-HF, 10 dec).
  - Mag erbij, maar het hoeft niet: "Two spiders: Khalith and the big Broodweaver Arrax. The tank takes the big one."
- **FDG_BAR_3_D2**: NIET NAGELOPEN. Blizzard heeft wel een fout in Coiled Gallows opgelost (BLZ-HF, 15 dec). De naam bestaat dus (GEMETEN).
- **FDG_BAR_3_D3**: NIET NAGELOPEN.
  - BLZ-HF noemt bij Ruinous Blight een eerste klap en een gif.
  - Op 10 dec ging er 10% van de eerste klap af. Op 15 dec nog eens 10% van de eerste klap en 15% van het gif.
  - Dat past bij "poisons the whole raid" (AFGELEID).
- **FDG_BAR_3_D4**: **NU BEVESTIGD (guess eraf)**.
  - K (9 dec) en WCF (16 dec): houd de kleine spin, die achter spelers aan zit, het hele gevecht vertraagd.
- **FDG_BAR_3_T**: NIET NAGELOPEN.

### Baas 4 Well of Sorrow

- **FDG_BAR_4_D1**: NIET NAGELOPEN.
  - BLZ-HF 14 dec: fout opgelost met Power Overwhelming en Clearcasting.
  - Dat past bij "free spells" (AFGELEID).
- **FDG_BAR_4_D2**: NIET NAGELOPEN. De naam Corrupted Tears staat in BLZ-HF (10 dec, -20%).
- **FDG_BAR_4_D3**: NIET NAGELOPEN.
- **FDG_BAR_4_T**: NIET NAGELOPEN.
  - "About 4 minutes" kwam uit B1 (K + UM).
  - Na de verlagingen van 10, 15 en 16 dec is het gevecht vermoedelijk makkelijker. De timer zelf is volgens mij niet aangepast (AFGELEID).

### Baas 5 Amethrax

- **FDG_BAR_5_D1**: NIET NAGELOPEN. De naam Geode Pulse staat in BLZ-HF (10 dec, -10%).
- **FDG_BAR_5_D2**: NIET NAGELOPEN.
- **FDG_BAR_5_D3**: NIET NAGELOPEN.
- **FDG_BAR_5_D4**: **NU BEVESTIGD (guess eraf)**. MN (10 dec) en WCF (16 dec): tank hem tegen een muur, met zijn voorkant van de raid af.
- **FDG_BAR_5_T**: **KLOPT**.
  - WCF (16 dec): elke Crystal Breaker wist de threat, dus de andere tank taunt meteen.
  - Dat steunt "swap after every Crystal Breaker".

### Baas 6 Del'lynar Songwood (npc 259911, WH)

Alle vier de regels waren een guess. Ze waren op tooltips gebaseerd. Nu zijn ze getoetst aan een kill-gids (UM) en WCF.

- **FDG_BAR_6_D1**: **NU BEVESTIGD (guess eraf)**.
  - UM: Runic Tempest komt ongeveer eens per minuut, raakt binnen 5 yd en duurt 12 s.
  - TS: Runic Tempest is 9% van de schade.
  - Tooltip (B1).
- **FDG_BAR_6_D2**: **NU BEVESTIGD (guess eraf)**.
  - UM: de orb heeft 4 ladingen en gaat naar zijn doelwit. Elke speler die hij raakt, kost een lading. Arcane Vulnerability geeft 30 s lang +500% orb-schade.
  - WCF: drie spelers vangen de orb op.
  - TS: de orb is 64% van alle schade.
- **FDG_BAR_6_D3**: **NU BEVESTIGD (guess eraf)**, met één kanttekening.
  - UM noemt de 4 Arcane Images, die je geen schade kunt doen. Ze kanaliseren Arcane Cascade binnen 8 yd.
  - Inexorable Advance (UM): ongeveer eens per minuut teleporteert hij. Dan raakt het iedereen binnen 10 yd van hem of van een image.
  - De Overflowing Mana-plassen blijven 6 s liggen.
  - Time Stop: onder 10% een stun van 12 s. Daarna is het gevecht gewonnen.
  - Ook tooltip (B1).
  - Kanttekening: WCF beschrijft de verplaatsing anders. Hij springt naar een muur en een arcane muur veegt door de kamer. Deze bronnen spreken elkaar dus deels tegen.
  - WCF zegt verder: op 8% opent hij een portaal en ontsnapt hij. Dat telt als kill.
  - Mag erbij, maar het hoeft niet: "Time Stop at the end stuns everyone for 12 seconds. Then he escapes through a portal and the fight is won."
- **FDG_BAR_6_T**: **KLOPT**, maar er is een betere tip met 2 bronnen.
  - UM: twee soak-groepjes van 3-4 spelers wisselen elkaar af. Blijf 8 yd van de images.
  - WCF: 3 spelers vangen de orb. Wie nog Vulnerability heeft, slaat de volgende orb over.
  - Voorstel: "Catch the orb with 3 players and take turns: anyone who still has Arcane Vulnerability stays out of the next orb."

### Baas 7 Ravus and Darlissa (npc 259905 + 259906, WH)

DB2 DungeonEncounter 3485 heet "Torment of the Sayaad" (GEMETEN, build 71427). Dat dit dit gevecht is, heb ik AFGELEID: het is de enige naam die geen bazennaam is. Zie "Nieuw sinds 11 dec".

- **FDG_BAR_7_D1**: **NU BEVESTIGD (guess eraf)**, met een kleine aanpassing.
  - UM: elke 40 s. De charm breekt bij de helft van de health.
  - WCF: de speler loopt naar Ravus, naar Darlissa of naar zijn "soulmate". Het treft de speler die het verst van elke baas staat.
  - "Love Crazed" komt alleen uit de tooltip.
  - Voorstel: "Primal Attraction charms players and makes them walk to a boss or to their \"soulmate\". Root, slow or stun them so they never get there."
- **FDG_BAR_7_D2**: **NU BEVESTIGD (guess eraf)**.
  - UM, letterlijk: "Heartbreak: Instantly kills a charmed player within 15 yards."
  - Tooltip 1308991 (B1).
- **FDG_BAR_7_D3**: **NU BEVESTIGD (guess eraf)**.
  - UM: 2 s cast, 2,499 Shadow binnen 30 yd, ongeveer elke 20 s.
  - TS: Passion Nova is 32% van de schade.
  - Tooltip 1293180 (B1).
- **FDG_BAR_7_T**: **NOG ONZEKER**, er is een betere tip met 2 bronnen.
  - "Ranged more than 30 yards away" is AFGELEID en staat in geen enkele kill-gids.
  - UM: elke baas zijn eigen tank, meer dan 30 yd uit elkaar. Charmed spelers rooten, stunnen, slowen of fearen.
  - WCF: houd ze uit elkaar, anders worden ze allebei enraged. Charmed spelers stoppen komt eerst.
  - Voorstel: "Give each boss its own tank and keep the two bosses far apart. Stop charmed players with roots, slows or stuns."
- **NIEUW (voorstel extra regel)**:
  - UM: Ravish is een cast van 2 s, ongeveer elke 13 s, 9.2-10.2k Physical. Wie geen tank is, gaat in één klap dood.
  - TS: Ravish is 19% van de schade.
  - Voorstel: "Ravish hits so hard that only a tank survives it."

### Baas 8 Sonya Darkhallow (npc 259912, WH, "<The Iron Raven>")

- **Spelling "Darkhallow"**: **KLOPT** (GEMETEN, 16 dec).
  - Zo staat het in DB2 (DungeonEncounter 3490), WH, WCL, WFP, AWF, UM, IV, WCF, WM, HS, EC en RT.
  - Alleen de TS-blog schrijft "Darkhollow" en zegt dat de logs het zo spellen. WCL zegt iets anders.
- **FDG_BAR_8_D1**: **NU BEVESTIGD (guess eraf)**.
  - UM: Shadow Strike is een debuff op de tank die armor en snelheid verlaagt.
  - Tooltip 1292387 (B1). WM (datamine).
  - De getallen 25% en 95% komen alleen uit de tooltip.
  - Mag erbij, maar het hoeft niet: zet er "on the tank" in.
- **FDG_BAR_8_D2**: **FOUT (deels)**.
  - De eerste zin klopt. UM noemt Enveloping Shadows, en Deepening Shadows stapelt (UM: "a third of all damage taken").
  - De tweede zin is de tooltip van Shadowstep/Shadow Wave. UM zegt daarover letterlijk: "Not cast in the kills so far". Er is maar één kill-bron, dus deze zin is FOUT met 1 bron.
  - In de kills knippert ze ongeveer elke 70 s naar een speler (UM) en gooit ze daarna Fan of Knives op iedereen om haar heen. Dat staat in UM en in de datamine-tekst (IV/WCF).
  - Voorstel: "Shadows cover the raid and hurt everyone every second. Now and then she blinks to a player and hits everyone around her with Fan of Knives."
- **FDG_BAR_8_D3**: **FOUT (deels)**.
  - UM: Shadow Barrage geeft drie hinderlagen, met knockback en een plas. Het raakt dus niet "everyone around her".
  - Spirits of Vengeance komen pas met de Avatar of Vengeance, bij ongeveer 20% (UM). WM en RT (datamine) noemen de Avatar en de Spirits ook.
  - Voorstel: "Shadow Barrage hits three spots, knocks players back and leaves shadow pools. At about 20% health an Avatar of Vengeance appears, with Spirits of Vengeance that cannot be hurt."
- **FDG_BAR_8_T**: **KLOPT**.
  - UM: Shadow Barrage laat plassen achter.
  - Een andere gids (16 dec) zegt "knocks people back into shadow pools that never fade".
- **NIEUW (voorstel extra tip)**:
  - UM: bij ongeveer 20% is Sonya 5 s gestund en neemt ze 99% minder schade zolang de Avatar leeft. Letterlijk: "Every raid that could not kill the Avatar died to the spheres within about a minute".
  - WCL (16 dec): veel guilds lopen vast bij 17.5-22%. Dat past bij een muur bij 20% (AFGELEID).
  - Er is maar één kill-bron (UM), dus de 99% blijft NOG ONZEKER.
  - Voorstel: "At about 20% health an Avatar of Vengeance appears. Kill it fast: Sonya takes almost no damage while it lives."

### Labels

- **FDG_BAR_L_SHARD / L_TANK / L_HUNTER / L_CASTER / L_HEALER / L_MELEE**: NIET NAGELOPEN. Dit zijn labels zonder spelfeit.
- **Loot van de bazen 6-8**: **NOG ONZEKER**.
  - UM, letterlijk: "Which boss drops which piece is not in the data yet." Het zegt ook dat het niets aan Del'lynar kan koppelen.
  - In DB2 bestaat item 286300 "Sonya Darkhallow's Gold Coin" (stapel van 20). Waar het valt, is ONBEKEND.
  - Geen loot toevoegen.

---

## Umbrinoth

- **Id's** (GEMETEN):
  - DB2 DungeonEncounter 3488 "Umbrinoth", map 3052, OrderIndex 9000 (build 71427, 16 dec).
  - Npc 259913 "Umbrinoth" (Demon, Elite) in WH. UM noemt hetzelfde id.
- **Hoe hij verschijnt** (GEMETEN):
  - Versla Sonya en wek haar lijk tot leven met een res-spell.
  - Praat met haar en volg de gang die zij opent.
  - Bronnen: UM, HS, EC, WFB en TS (15-16 dec). Ze delen misschien één bron (AFGELEID).
- **Kills** (GEMETEN):
  - Eerste kill: ice bear (US), 15 dec 23:56 CET (UM). Dit staat ook in een WarcraftLogs-tweet van 15 dec, geciteerd in HS.
  - Tweede kill: ripbozo, 16 dec 1:36 AM ET (WCL, HS, UM).
- **Tuning**:
  - Berserk op 8:34, met nog 23% health over (WFB, UM, EC, TS).
  - 2.25M health en +770 Watchers-reputatie per kill (alleen UM, NOG ONZEKER).
  - Hij krijgt de verlagingen niet (BLZ-K16, letterlijk, zie boven).
- **Spells** (namen GEMETEN in DB2 SpellName, build 71427):
  - Infernal Slash 1295687
  - Mark of Doom 1295704
  - Rain of Chaos 1295719
  - Mark of Chaos 1295767
  - Hellfire 1295874
  - Nether Tear 1295984
  - Marks of the Legion 1296016
  - Phase Explosion 1296425
  - Leeching Strike 1296665
  - Fiery Remains 1308537
  - Pit Lord Siphoned 1317826
- **Wat hij doet** (UM + HS, GEMETEN, 16 dec):
  1. Infernal Slash: een klap naar voren waarvan de schade gedeeld wordt. Daarna neem je 20 s lang +50% schade van Infernal Slash (UM).
  2. Mark of Doom: dispel je hem, dan ontploft hij binnen 3 yd (HS: 17,807-19,681). Dispel je hem niet, dan gaat het doelwit dood.
  3. Mark of Chaos: Legion Flames, en als hij afloopt een Infernal. Die doet Hellfire: 1,718 elke 3 s binnen 10 yd (HS).
  4. Nether Tear: een portaal met Fel Imps. Hun Phase Explosion doet 2,523-2,788 binnen 10 yd (HS).
  5. Marks of the Legion: Doom en Chaos tegelijk op twee spelers.
  6. Laat in het gevecht komen Felhunters en een Enraged Felguard die stunt (UM + HS).
- **Voorstel voor de tekst** (eenvoudig Engels; dit zijn nieuwe regels):
  - D1: "Infernal Slash hits in front of him and the damage is shared. Stand together in front of him."
  - D2: "Mark of Doom: if it is dispelled, it explodes within 3 yards. If it is not dispelled, the player dies. Step away from the group before the dispel."
  - D3: "Mark of Chaos leaves fire and then an Infernal. Walk away from the raid with it. Nether Tear opens a portal with imps: kill them."
  - Tip: "He has a berserk timer, so use your best consumables. Fire resistance helps."
  - Bronnen: HS + UM, tactiek GEMETEN 16 dec. "Use your best consumables" is AFGELEID uit de berserk en uit FORUM ("IF YOU USE CONSUMES").
- **Loot**: **NOG ONZEKER**.
  - Alleen UM noemt Legionmaster's Handgrips, Deepburn Mantle en Umbrinoth's Heart.
  - Geen van de drie staat in DB2 ItemSparse 71427. Zoeken op "~Legionmaster" gaf 0 rijen.
  - Positieve controle: "~Umbrinoth" vond wel 286298 "Umbrinoth's Gold Coin".
  - TS: "loot isn't documented yet".
  - Left Tusk en Right Tusk of Umbrinoth staan in UM nog op "Still locked".
  - Quest "The Darkened Glaive" 97273 (UM): de WH-tooltip gaf 404. Dat bewijst niets, dus ONBEKEND.

---

## Nieuw sinds 11 dec

- **Alles is verslagen** (GEMETEN):
  - ice bear (US) staat op 9/9, in 16 pulls (WCL, 16 dec).
  - Sonya world first: 15 dec 18:08 UTC (AWF). Del'lynar: 17:51 CET (UM).
  - WFP telt alleen aangemelde guilds. Daar is "who" de eerste op Sonya: 16 dec 04:27 UTC, pull 4, 5:01.
  - Volgens WFP heeft "Eternal" de eerste Del'lynar-kill en "Disband" de eerste Ravus and Darlissa-kill.
  - Volgens WCF hebben de eerste groepen alle drie de bazen achter de deur verslagen.
  - Gevolg: INFO_UNBEATEN is verouderd, en bij bazen 6-8 kan `guess = true` eraf waar dat hierboven staat.
- **Nieuwe DB2-rijen** (GEMETEN):
  - Build 71427 (14 dec) heeft voor map 3052 negen DungeonEncounter-rijen. Build 71346 had er geen.
  - 3483 Well of Sorrow, 3484 Amethrax, 3485 Torment of the Sayaad, 3486 Elder Tangleclaw, 3487 Del'lynar Songwood, 3488 Umbrinoth, 3489 Khalith the Dreadspinner, 3490 Sonya Darkhallow, 3491 Chillhowl.
- **Naam van baas 7**:
  - Het gevecht heet in DB2 "Torment of the Sayaad". Gidsen en npc's zeggen "Ravus and Darlissa".
  - Welke naam de client toont (bijvoorbeeld in een baas-melding) is NIET NAGELOPEN. De bouwchat moet hier naar kijken.
- **Brooch en deur**: de reputatie-eis geldt alleen voor de filigree. Zie INFO_DOOR.
- **Baas 3**: de grote spin heet officieel "Broodweaver Arrax" (BLZ-K10, BLZ-HF).

## Hotfixes 9-16 dec

Op 9 dec heb ik geen hotfix gevonden. Dat bewijst niets.

- **10 dec** (BLZ-K10 + BLZ-HF, GEMETEN):
  - Alle melee van vijanden -25%.
  - Trash:
    - Webspinner Poison Spray -12%.
    - Matriarch Poison Charge tikt minder vaak.
    - Wendigo Frost Breath -10%.
    - Brute: War Stomp -30%, Cleave -40% en maar 3 doelen, Execute -30%.
    - Hunter Rend Flesh -10%.
  - Chillhowl: health -20%, Blizzard -10%. De fout waarbij Stalagmite twee keer raakte, is opgelost.
  - Arrax en Khalith: elk -10% health. Eerste klap van Ruinous Blight -10%.
  - Amethrax: Geode Pulse -10%.
  - Tangleclaw: totems -20%, baas -20%, Crushing Waters -20%.
  - Well of Sorrow: health -20%, Power Overwhelming -20% per stack, Corrupted Tears -20%.
- **11 dec** (GEMETEN in WCF en UM; BLZ-HF heeft ook een blok van 11 dec):
  - Elixirs gaan langer mee, en recepten zijn aangepast.
  - De twee vijanden bij het Winterspring-portaal zijn weg.
  - Raid-items die je zelf maakt, geven bij disenchant geen Malleable Essence of Nature meer.
- **14 dec** (BLZ-HF): fout opgelost met Power Overwhelming en Clearcasting bij Well of Sorrow. Er is ook een update van raid-items (UM: 38 van de 51 items).
- **15 dec** (BLZ-HF, GEMETEN):
  - Vijanden buiten de bazen -15% health.
  - Deathvenom Crawler Poison Charge heeft nu een minimale afstand van 8 yd.
  - Stalagmite Upheaval -10%.
  - Ruinous Blight: eerste klap -10% en gif -15%. Fout in Coiled Gallows opgelost.
  - Tangleclaw: Flame Nova -9%. Fout waarbij hij reset, opgelost.
  - Power Overwhelming per puls -10%.
  - Fout opgelost waardoor Del'lynar zijn gevecht soms niet afsloot.
  - Trash in Hyjal Summit -15%.
- **16 dec** (BLZ-K16, 02:13 UTC):
  - "Starting tomorrow": in beide raids gaan health en schade van bijna elke baas fors omlaag. Umbrinoth niet.
  - Het doel, letterlijk: "much more in line with what a World of Warcraft player might expect from an opening raid tier."
  - Blizzard kijkt ook naar consumables en materialen. In januari komt een podcast.
  - Of dit al live staat: NOG ONZEKER.
    - UM zegt dat de verlaging op de ochtend van 16 dec nog niet bij de bazen achter de deur was.
    - WCF zegt "vanaf 16 december".
    - FORUM (16 dec 12:24 UTC) is blij met "the nerfs".
- **Gevolg voor onze tekst** (AFGELEID):
  - De hotfixes veranderen alleen getallen en lossen fouten op. Ze veranderen geen mechaniek.
  - Onze teksten noemen bijna geen getallen die door de hotfixes geraakt worden.
  - Uitzondering: de "about 4 minutes" bij Well of Sorrow (4_T) voelt na de verlagingen misschien anders.
