# Feral Druid die als BEER tankt, level 1-60 (WoW Forever) - Ronde A, 14 dec 2026

Ronde A (Sonnet, feiten). Alleen lezen; geen keuze gemaakt. Forever-client, build 1.60.1.x (niet Classic Era, niet SoD).

Etiketten per bewering:
- GEMETEN = DB2-rij uit de Forever-build (wago.tools CSV via gamedata, build 1.60.1.71346, enUS), of gids/pagina met naam en datum erbij.
- AFGELEID = door mij uit die rijen of gidsen geredeneerd.
- NIET GEMETEN / niet af = zie laatste kopje.

Puntentelling (AFGELEID uit gidsen): level 10 geeft het eerste punt; op level N heb je N-9 punten; 51 punten op level 60. Alle gidsen hieronder rekenen zo.

---

## Deel 2. DB2: talenten in boom 1089 (Feral-tab), GEMETEN

Ketting: TraitNode -> TraitNodeXTraitNodeEntry -> TraitNodeEntry (MaxRanks) -> TraitDefinition (SpellID) -> SpellName. Positieve controle: alle 13 spell-id's die MH al heeft in `Modules/ForeverTalentNext.lua` komen exact terug (zelfde node + spell-id).

Rijdrempel = "punten die je al in de bovenliggende rijen van deze boom moet hebben" (zie uitleg onder de tabel). Kolom Drempel is GEMETEN als tabelrij, de betekenis ervan is AFGELEID (maar sluit aan op elke gids hieronder).

| Drempel | TraitNode | Spell-id | Naam | MaxRanks | In MH al? |
|---|---|---|---|---|---|
| 0 | 104938 | 16934 | Ferocity | 5 | ja |
| 0 | 104939 | 17056 | Furor | 5 | ja |
| 5 | 104940 | 16947 | Feral Instinct | 3 | nee |
| 5 | 104941 | 16940 | Brutal Impact | 2 | nee |
| 5 | 104942 | 16929 | Thick Hide | 3 | nee |
| 5 | 104943 | 17002 | Feral Swiftness | 2 | ja |
| 10 | 104944 | 1238122 | Feral Charge | 1 | ja |
| 10 | 104945 | 16966 | Shredding Attacks | 3 | nee |
| 10 | 104946 | 16942 | Sharpened Claws | 2 | ja |
| 10 | 104948 | 16998 | Savage Fury | 2 | ja |
| 15 | 104947 | 16958 | Blood Frenzy | 2 | ja |
| 15 | 104949 | 1328617 | Lacerate | 1 | nee |
| 15 | 104951 | 1328613 | Predatory Discipline | 1 | ja |
| 15 | 104952 | 16972 | Predatory Strikes | 3 | ja |
| 20 | 104950 | 1223242 | Natural Instinct | 2 | ja |
| 20 | 104955 | 17007 | Leader of the Pack | 1 | ja |
| 25 | 104953 | 1223246 | Rend and Tear | 5 | ja |
| 25 | 104954 | 417051 | Natural Reaction | 5 | nee |
| 30 | 104956 | 407995 | Primal Bite | 1 | nee |
| 30 | 113563 | 1322605 | Shifting Power | 1 | ja |

Rij-indeling klopt met TraitNode.PosY (GEMETEN): 2130 = rij 0; 2730 = rij 5; 3330 = rij 10; 3930 = rij 15; 4530 = rij 20; 5130 = rij 25; 5730 = rij 30. Berserk komt niet voor in deze 20 nodes (GEMETEN: niet in de Feral-nodes van deze build).

### Hoe de drempel in DB2 zit (GEMETEN rijen, uitleg AFGELEID)

Eerst de zes Feral-drempelcondities (TraitCond voor boom 1089; allemaal CondType 0, RequiredLevel 0, valuta 3820):

| TraitCond | SpentAmountRequired | Telgroep (TraitCond.TraitNodeGroupID) | Afgesloten groep (TraitNodeGroupXTraitCond) | Nodes in afgesloten groep |
|---|---|---|---|---|
| 42786 | 5 | 12709 = {Ferocity, Furor} | 11346 | Feral Instinct, Brutal Impact, Thick Hide, Feral Swiftness |
| 42785 | 10 | 12708 = rij 0 + rij 5 | 11345 | Feral Charge, Sharpened Claws, Savage Fury, Shredding Attacks |
| 42784 | 15 | 12707 = rij 0, 5, 10 | 11344 | Blood Frenzy, Lacerate, Predatory Discipline, Predatory Strikes |
| 42783 | 20 | 12706 = rij 0 t/m 15 | 11343 | Natural Instinct, Leader of the Pack |
| 42782 | 25 | 12705 = rij 0 t/m 20 | 11342 | Rend and Tear, Natural Reaction |
| 42781 | 30 | 11347 = alle 19 Feral-nodes + Shifting Power | 11341 | Primal Bite, Shifting Power |

TraitNodeGroupXTraitCond (GEMETEN, alle 19 conds opgevraagd): 42781->11341, 42782->11342, 42783->11343, 42784->11344, 42785->11345, 42786->11346 (dus de tabel hierboven klopt rij voor rij).

AFGELEID: je moet X punten hebben uitgegeven in de telgroep (de rijen erboven; voor rij 30 tellen alle Feral-nodes) om de afgesloten groep te kunnen kopen. Heart of the Wild (104958) zit NIET in telgroep 11347 (GEMETEN, opgevraagd), dus Restoration-punten tellen niet mee voor de Feral-rijen. Bevestigd door gidsen: Mobalytics koopt Lacerate (drempel 15) op level 25 = exact 15 punten eerder; Timesaver koopt Rend and Tear (25) op level 35 = exact 25 punten eerder; Wowhead (L0uki) koopt Primal Bite (30) op level 40 = exact 30 Feral-punten eerder; wowfdb: "Primal Bite is the 31st point at 40".

### Buiten de Feral-tab (ook GEMETEN, zelfde ketting, build 1.60.1.71346)

| TraitNode | Spell-id | Naam (SpellName) | MaxRanks | Poort (AFGELEID uit TraitNodeGroupXTraitCond) |
|---|---|---|---|---|
| 104958 | 17003 | Heart of the Wild | 5 | geen eigen poort gevonden |
| 104922 | 17069 | Naturalist | 5 | 5 punten in Heart of the Wild (cond 42776, telgroep 12714) |
| 104919 | 16833 | Natural Shapeshifter | 3 | zelfde poort als Naturalist (groep 11339) |
| 104924 | 1223081 | Genesis | 5 | geen eigen poort gevonden |
| 104927 | 1223082 | Nature's Majesty | 2 | 5 punten in Genesis (cond 42789, telgroep 12701) |
| 104929 | 16819 | Nature's Reach | 2 | zelfde poort als Nature's Majesty (groep 11327) |

Let op: bij deze zes nodes vroeg ik alleen hun eigen groep-rijen op; of telgroep 12714 of 12701 nog meer nodes bevat, is niet nagegaan. Reflection en Swiftmend (genoemd door Wowhead L0uki) heb ik NIET in DB2 gemeten.

Raakt de bouwtaak: Brutal Impact, Feral Instinct, Thick Hide, Lacerate, Shredding Attacks, Natural Reaction en Primal Bite staan nog niet in MH (GEMETEN: grep van mijn eerdere lezing van ForeverTalentNext.lua r.223-251).

---

## Deel 1. Forever-gidsen van 2026 (alles GIDS-gegevens, AFGELEID/geciteerd; de DB2-controle staat in Deel 2)

Alle hieronder zijn Forever-pagina's; Classic/SoD zijn niet meegeteld. Volgorde per level. "FI" enz. voluit geschreven om fouten te voorkomen.

### G1. Wowhead, "Feral Druid Tank Leveling Guide - WoW: Forever" - L0uki, update 7 dec 2026
URL: https://www.wowhead.com/forever/guide/classes/druid/feral/tank-leveling-tips (build niet op de pagina gelezen). Bouw "Feral's Splendor", verdeling 0 / 34 / 17 (Balance/Feral/Restoration, AFGELEID uit de afgebeelde rasters en de volgorde). Auteur beveelt de Restoration-variant aan; een variant met Nature's Splendor (Balance) staat als alternatief genoemd, volgorde daarvan niet gelezen.
- 10-14 Ferocity 1-5
- 15-17 Furor 1-3
- 18-19 Feral Swiftness 1-2
- 20 Feral Charge
- 21-22 Savage Fury 1-2
- 23-24 Sharpened Claws 1-2
- 25 Lacerate
- 26 Predatory Discipline
- 27-29 Predatory Strikes 1-3
- 30 Leader of the Pack
- 31-32 Natural Instinct 1-2
- 33 Blood Frenzy 1
- 34 Furor 4
- 35-38 Rend and Tear 1-4
- 39 Furor 5
- 40 Primal Bite
- 41 Shifting Power
- 42-46 Heart of the Wild 1-5
- 47-51 Naturalist 1-5
- 52-54 Natural Shapeshifter 1-3
- 55-57 Reflection 1-3
- 58 Swiftmend
- 59 Rend and Tear 5
- 60 Blood Frenzy 2

### G2. Wowhead, "Best Feral Druid Tank Talent Builds - WoW: Forever" - L0uki, update 6 dec 2026
URL: https://www.wowhead.com/forever/guide/classes/druid/feral/talent-builds-pve-tank. Dit is een level-60 tankbouw, geen levelbouw: "Hybrid (Recommended)" 9 / 32 / 10 (Balance/Feral/Restoration), "Required level: 60". Volgorde die de pagina toont voor die Hybrid (zoals gelezen, Balance eerst):
- 10-14 Genesis 1-5; 15-16 Nature's Majesty 1-2; 17-18 Nature's Reach 1-2
- 19-23 Ferocity 1-5; 24-25 Feral Swiftness 1-2
- 26-30 Heart of the Wild 1-5; 31-35 Naturalist 1-5
- 36-38 Feral Instinct 1-3; 39-41 Thick Hide 1-3; 42-43 Savage Fury 1-2; 44 Feral Charge; 45-46 Sharpened Claws 1-2; 47 Lacerate; 48 Predatory Discipline; 49 Leader of the Pack; 50-51 Natural Instinct 1-2; 52-54 Predatory Strikes 1-3; 55-58 Rend and Tear 1-4; 59 Primal Bite; 60 Shifting Power.
Varianten op die pagina: "Bear-Brained" (laat alle Balance-punten vallen voor Natural Reaction; auteur raadt dit standaard af), "Cat-Conscious". Dezelfde pagina heeft een kopje "Feral Druid Tank Open World and Leveling Builds" (twee builds, "can be run from level 1 to 60"); mijn uittreksel daarvan was afgekapt: 10-14 Ferocity 1-5, 15-16 Furor, 17-18 Feral Swiftness, daarna o.a. Naturalist, Genesis, Nature's Reach (34-35), Feral Instinct (36), Feral Charge (37), Savage Fury (38-39), Sharpened Claws (40-), Lacerate, Rend and Tear, Primal Bite (59), Shifting Power (60). De volledige volgorde is NIET gelezen.

### G3. Wowhead gebruikersgids, "Feral Bear Tank Druid Guide for WoW: Forever" - Drakanthos, geplaatst 14 okt 2026, update 20 okt 2026, build 1.60.1.70291
URL: https://www.wowhead.com/forever/guide/feral-bear-tank-druid-guide-for-wow-forever-35078. Gebruikersgids ("Wowhead only updates official guides"). Verdeling 9 / 42 / 0 (zegt zelf: community 9/42/0). Volgorde:
- 10-13 Ferocity 4/5; 14-18 Heart of the Wild 5/5; 19-20 Feral Swiftness; 21-23 Feral Instinct; 24-26 Thick Hide; 27-28 Savage Fury; 29 Feral Charge; 30-31 Sharpened Claws; 32 Primal Bite; 33-35 Predatory Strikes; 36-37 Blood Frenzy; 38 Leader of the Pack; 39-40 Natural Instinct; 41-45 Natural Reaction; 46-50 Rend and Tear; 51 Berserk; 52-56 Genesis; 57-58 Nature's Majesty; 59-60 Nature's Reach.
LET OP (AFGELEID uit Deel 2): deze volgorde past niet bij de Forever-DB2. Hij zet Heart of the Wild onder Feral, maar HotW is een Restoration-node die niet meetelt voor de Feral-rijen; daardoor zou Primal Bite op level 32 maar 17 Feral-punten hebben tegen de benodigde 30. Berserk staat niet in de 20 Feral-nodes van build 71346. De gids is ouder dan de launch-wijzigingen (Icy Veins: "talent changes ahead of game launch", 3 nov).

### G4. Mobalytics, tank-gids - Visp, gepubliceerd 28 okt 2026, update 6 dec 2026
(Mobalytics WoW Forever Feral tank; gelezen via Exa. Exacte URL stond in mijn eerdere notitie niet apart; zoek "Mobalytics WoW Forever Feral Druid tank"). Verdeling 7 / 34 / 10. Volgorde:
- 10-14 Ferocity 1-5; 15 Furor; 16-17 Feral Instinct 1-2; 18-19 Feral Swiftness; 20 Feral Charge; 21-22 Savage Fury; 23-24 Sharpened Claws; 25 Lacerate; 26 Furor; 27 Predatory Discipline; 28-29 Furor (x2); 30 Leader of the Pack; 31-32 Natural Instinct; 33-34 Blood Frenzy 1-2; 35-37 Predatory Strikes 1-3; 38 Feral Instinct 3; 39 Rend and Tear 1; 40 Primal Bite; 41 Shifting Power; 42-46 Heart of the Wild; 47-51 Naturalist; 52-56 Genesis; 57-58 Nature's Reach; 59-60 Rend and Tear 2-3 (de 2 extra punten volgens mijn notitie "59-60 Rend and Tear x2").

### G5. Mobalytics, levelgids - DoubleZug, gepubliceerd 30 okt 2026, update 4 dec 2026
Zelfde site; mijn notities bevatten hiervan alleen de datums en dat de bouw anders is dan G4 (details van de volgorde stonden in de eerdere samenvatting niet apart; zie ook G6 voor een gelijkende cat-gerichte volgorde). Volgorde NIET opnieuw uitgeschreven.

### G6. Timesaver - Sam Okonkwo, update 13 dec 2026, patch 1.60.1
Levelvolgorde 7 / 34 / 10 (gericht op cat/hybride):
- 10-14 Furor 1-5; 15-16 Feral Swiftness; 17-19 Feral Instinct 1-3; 20 Feral Charge; 21-22 Sharpened Claws; 23-24 Shredding Attacks 1-2; 25 Predatory Discipline; 26-28 Predatory Strikes; 29 Blood Frenzy 1; 30 Leader of the Pack; 31-32 Natural Instinct; 33 Blood Frenzy 2; 34 Shredding Attacks 3; 35-39 Rend and Tear 1-5; 40 Shifting Power; 41-45 Heart of the Wild; 46-50 Naturalist; 51-55 Genesis; 56-57 Nature's Majesty; 58-59 Savage Fury; 60 Ferocity 1.
Hybride tankvariant op level 60: ruilt Furor, Shredding Attacks en Blood Frenzy voor Thick Hide, Feral Instinct, Lacerate en Primal Bite (volle ranks door de fetch-tool afgeleid, niet in de calculator nagelopen).

### G7. wowfdb.com, "Feral Bear Druid talents and builds" - geen auteur, geplaatst 22 okt 2026, build 1.60.1.71346
URL: https://wowfdb.com/classes/druid/feral-bear/talents/. Verdeling 4 / 37 / 10 voor zowel "leveling order (solo build at level 60)" als "dungeon and raid". Eindverdeling: Genesis 4; Feral: Ferocity 5, Feral Swiftness 2, Feral Instinct 3, Thick Hide 3, Savage Fury 2, Feral Charge 1, Sharpened Claws 2, Predatory Strikes 3, Lacerate 1, Blood Frenzy 1, Leader of the Pack 1, Natural Instinct 2, Rend and Tear 5, Natural Reaction 5, Primal Bite 1; Restoration: Heart of the Wild 5, Naturalist 5. Tekst bij de volgorde (niet de tabel): begint met Ferocity, Feral Instinct, Savage Fury, Sharpened Claws; Lacerate op 25; Leader of the Pack op 30; Thick Hide 3/3 op 33-35; vier Rend and Tear bij 39 -> Primal Bite is punt 31 op level 40; HotW en Naturalist wachten tot 42; daarna vier Genesis; Natural Reaction 56-60. Geen Furor en geen Predatory Discipline. Volledige level-voor-level tabel niet gelezen.

### G8. Forever Tavern, "Druid Leveling Guide 1-60" - geen auteur/datum op pagina behalve "Updated December 2026 - December 1 hotfixes"
URL: https://forever-tavern.com/guides/druid-leveling-guide/. (Aparte eerdere notitie "Warcraft Tavern (Luxrah, undated)" is een andere pagina; niet verder gelezen.) Volgorde (Cat voor questen, Bear voor packs/dungeons, "one build"):
- 10-14 Furor 1-5; 15-16 Brutal Impact 1-2; 17-18 Ferocity 1-2; 19-20 Feral Swiftness; 21 Feral Charge; 22-23 Savage Fury; 24-25 Sharpened Claws; 26-28 Predatory Strikes; 29 Predatory Discipline; 30 Blood Frenzy 1; 31 Leader of the Pack; 32-33 Natural Instinct; 34 Blood Frenzy 2; 35-39 Rend and Tear 1-5; 40 Ferocity 3; 41-45 Genesis; 46-47 Nature's Majesty; 48-49 Nature's Reach; 50-54 Heart of the Wild; 55-59 Naturalist; 60 Shifting Power (of Primal Bite "if you will tank more").
Zegt zelf dat je op 60 waarschijnlijk wilt respeccen.

### G9. Icy Veins, "Feral Druid - Spec, Builds, and Talents" - Meyra, geplaatst 31 okt 2026, update 13 dec 2026
URL: https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-spec-builds-talents. Drie bouwen: Hybride, "Bear Tank Focused" (alleen Feral, geen Balance, houdt Predatory Discipline en Shifting Power, neemt Blood Frenzy niet; opties: Brutal Impact via twee punten uit Shredding Attacks), Cat DPS. In mijn uittreksel stonden de ranks/volgorde niet; ik heb alleen de beschrijving. Volgorde NIET gemeten.

### G10. Method (twee pagina's, uit eerdere sessieschets)
- Method leveling - BirraGzeeZ, 29 nov 2026.
- Method tank talents - Perseis, 11 dec 2026, patch 1.60.1, gericht op raid.
Details van de volgorde staan niet in mijn notities; NIET gemeten.

### Alleen gevonden als titel/fragment, niet gelezen
- wofwforever.com (Seren, 9 nov 2026) "WoW Forever Druid Leveling Talents": "Feral (Bear) order for dungeon tanks" verschilt van Cat bij Thick Hide rank 3, Lacerate, Natural Reaction en Primal Bite; tabel niet in uittreksel.
- simplifiedforever.gg "Feral Druid Tank Leveling Guide" (update 6 dec 2026, build 1.60.1.71309): "Bear-first dungeon leveling with armor, Swipe support, Lacerate and dodge before Primal Bite. Restoration points later improve Bear stamina and damage." Volgorde niet gelezen.
- nossuary.com "Feral - Bear" (13 nov 2026, build 1.60.1.70938): zegt dat de volgorde van Icy Veins en Wowhead komt.
- Wowhead "Level 30 Feral Druid Tank Guide" (L0uki, 6 okt 2026): beta-gids, "no longer updated".

Geen enkele gids die ik las zegt iets over "level 40 is lastiger te tanken". Dat klopt wel met wat de gidsen kiezen (zie hieronder): geen enkele van G1, G4, G6, G8 heeft Thick Hide of Natural Reaction vóór level 40.

---

## Deel 3. Verschillen tussen de gidsen (geen keuze gemaakt)

### Talenten die een beer-tank op level 40 heeft (31 punten, AFGELEID uit de bovenstaande volgordes; kloppend gecontroleerd op som 31)

| Talent | Wowhead lvl (G1) | Mobalytics tank (G4) | Timesaver (G6) | Tavern (G8) | wowfdb (G7) | Drakanthos (G3) |
|---|---|---|---|---|---|---|
| Ferocity | 5 | 5 | 0 | 3 | 5 (bij einde 5) | 4 |
| Furor | 5 | 4 | 5 | 5 | 0 | 0 |
| Feral Instinct | 0 | 3 | 3 | 0 | ja (bij 60: 3) | 3 |
| Thick Hide | 0 | 0 | 0 | 0 | 3 (33-35) | 3 |
| Brutal Impact | 0 | 0 | 0 | 2 | 0 | 0 |
| Feral Swiftness | 2 | 2 | 2 | 2 | 2 | 2 |
| Feral Charge | 1 | 1 | 1 | 1 | 1 | 1 |
| Savage Fury | 2 | 2 | 0 (pas 58) | 2 | 2 | 2 |
| Sharpened Claws | 2 | 2 | 2 | 2 | 2 | 2 |
| Shredding Attacks | 0 | 0 | 3 | 0 | 0 | 0 |
| Lacerate | 1 (lvl 25) | 1 (lvl 25) | 0 | 0 | 1 (lvl 25) | 0 |
| Predatory Discipline | 1 | 1 | 1 | 1 | 0 | 0 |
| Predatory Strikes | 3 | 3 | 3 | 3 | 3 | 3 |
| Blood Frenzy | 1 | 2 | 2 | 2 | 1 (1 in totaal) | 2 |
| Leader of the Pack | 1 | 1 | 1 | 1 | 1 | 1 |
| Natural Instinct | 2 | 2 | 2 | 2 | 2 | 2 |
| Rend and Tear | 4 | 1 | 5 | 5 | 4 | 0 |
| Natural Reaction | 0 | 0 | 0 | 0 | 0 (pas 56-60) | 0 |
| Primal Bite | 1 (lvl 40) | 1 (lvl 40) | 0 | 0 | 1 (lvl 40) | 1 (lvl 32) |
| Shifting Power | 0 | 0 | 1 (lvl 40) | 0 | 0 | 0 |
| Heart of the Wild | 0 | 0 | 0 | 0 | 0 | 5 (zie waarschuwing G3) |

Kolom wowfdb = alleen wat de tekst zegt; de rest van de kolom is dus niet bewezen leeg.

### Verschillen om apart te noemen
1. Thick Hide (armor, bear): staat voor level 40 alleen bij wowfdb (33-35) en G3 (24-26); G1, G4, G6, G8 nemen het pas later of niet. G2-Hybrid neemt het op 39-41, G6-hybride op 60.
2. Feral Instinct: Mobalytics en Timesaver vroeg (16-19), G1 en G8 niet vóór 40.
3. Furor: Wowhead en Timesaver en Tavern nemen het vol (5/5) als eerste of tweede punt, Mobalytics 4 punten verspreid, wowfdb en Drakanthos niet.
4. Ferocity: G1 en G4 vol 5 op 10-14; G8 maar 2 op 17-18 (+1 op 40); G6 pas op 60.
5. Lacerate: op level 25 bij G1, G4, G7; niet bij G6 en G8.
6. Primal Bite: op level 40 bij G1, G4, G7 (30 Feral-punten verplicht); G6 en G8 nemen Shifting Power of niets; G3 al op 32.
7. Blood Frenzy: 1 punt (G1 33, G7 totaal 1) of 2 punten (G4, G6, G8); Icy Veins' Bear Tank-bouw slaat het over.
8. Rend and Tear: G1 4 punten voor 40, G8 5 punten (35-39), G6 5 punten (35-39), G4 maar 1 voor 40 en 2-3 later.
9. Shredding Attacks: alleen G6 (3/3), de meeste anderen niet.
10. Brutal Impact (Bash 30s korter): alleen G8 vroeg (15-16); Icy Veins noemt het als optie.
11. Natural Reaction: bij G7 pas op 56-60, G3 41-45; G1, G4, G6, G8 niet; G2 alleen in de Bear-Brained-variant.
12. Bestemming 41-60: Heart of the Wild + Naturalist + Genesis/Natural Shapeshifter/Reflection/Swiftmend (G1: 0/34/17); HotW + Naturalist + Genesis + Majesty/Reach (G4, G6, G8); HotW + Naturalist + Genesis (G7, 4 Genesis).
13. Level-60 eindverdeling: 0/34/17 (G1), 7/34/10 (G4, G6), 4/37/10 (G7), 9/32/10 (G2 Hybrid), 9/42/0 (G3), alleen Feral voor Icy Veins' Bear Tank (aantal niet gelezen).
14. Onderling: G2 (Hybrid 9/32/10) neemt eerst alle Balance-punten, G1 helemaal niet: de twee Wowhead-pagina's van dezelfde auteur geven dus verschillende "beste" bouwen (levelen vs. max-level).

### Wat niet wordt tegengesproken (AFGELEID, alle volledig gelezen gidsen)
Feral Swiftness 2/2, Feral Charge 1/1, Sharpened Claws 2/2, Predatory Strikes 3/3, Leader of the Pack 1/1, Natural Instinct 2/2 komen in elke gids met bruikbare volgorde voor.

---

## NIET GEMETEN / niet af

- Geen enkele bewering over "wat op level 40 zwaarder is" of over threat/overleving is gemeten; alleen gidsen bevatten die redenen.
- Mobalytics-pagina's (G4, G5): URL's niet apart genoteerd; levelgids G5 niet uitgeschreven; G4 laatste regel (59-60) komt uit mijn notitie en kan een rank-verschuiving hebben.
- Icy Veins (G9) en Method (G10): talentranks en volgorde niet gelezen.
- Wowhead G2 deel "Open World and Leveling Builds" afgekapt; G1's Nature's Splendor-variant (Balance) niet gelezen.
- wowfdb (G7) level-voor-level tabel niet gelezen; alleen tekstzin.
- wofwforever.com, simplifiedforever.gg, nossuary.com, Warcraft Tavern (Luxrah) en wowforeverbuilder.com / games.gg niet (verder) gelezen.
- Reflection en Swiftmend (Wowhead G1) niet in DB2 gemeten. Berserk: alleen vastgesteld dat het niet in de 20 gemeten Feral-nodes zit.
- Of telgroepen 12714 en 12701 meer nodes bevatten dan Heart of the Wild respectievelijk Genesis: niet nagegaan.
- Wowhead-pagina's geven 403 aan scripts; Mobalytics/Icy Veins ook. Gelezen via Exa-uittreksels, niet via de pagina zelf.
- Probe-opmerking: de gedeelde `probe_job.txt` is eerder door een andere proces verbruikt; ik heb bij elke run de "job:"-regel gecontroleerd, alle runs in deze sessie waren van mij.
