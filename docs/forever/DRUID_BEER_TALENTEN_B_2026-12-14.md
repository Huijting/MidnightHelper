# Feral Druid als BEER-tank, level 10-60 (WoW Forever) - Ronde B, 14 dec 2026

Ronde B (Opus): ik heb alles zelf opnieuw in de bron gecontroleerd en geef advies. Alleen gelezen, niets aan de code veranderd.
Forever-client, build 1.60.1.71346 (GEMETEN: de kop van elke gamedata-uitvoer). Dit is niet Classic Era en niet SoD.

Etiketten:
- **GEMETEN** betekent een van twee dingen:
  - een DB2-rij uit Forever-build 1.60.1.71346, opgevraagd via `tools/gamedata.py` (TraitTree 1089);
  - of een gidspagina die ik zelf heb gelezen, met naam en datum erbij.
- **AFGELEID** = door mij uit die rijen of gidsen geredeneerd.
- **gids** = wat een gids zegt. Ik heb het niet in het spel nagemeten.

Werkwijze:
- Eerst deed ik al mijn eigen metingen en las ik de gidsen.
- Pas daarna las ik het A-bestand (`DRUID_BEER_TALENTEN_A_2026-12-14.md`). Dat is het enige bestand onder `docs/` dat ik gelezen heb.
- Elke probe-run gaf een "job:"-regel. Die regel was steeds mijn eigen job.

---

## 1. Oordeel per bewering van A

### Puntentelling en DB2 (A, Deel 2)

**A1. Puntentelling.** Level 10 geeft het eerste punt. Op level N heb je N-9 punten, dus 51 punten op level 60.
- **KLOPT** (AFGELEID uit de gidsen).
- Elke volgorde die ik las heeft precies één punt per level, van 10 t/m 60 = 51 punten.

**A2. De 20 Feral-nodes.** Node-id, spell-id en MaxRanks.
- **KLOPT, GEMETEN.** Alle 20 zijn gelijk aan mijn eigen meting (TraitDefinition → TraitNodeEntry → TraitNode, boom 1089).
- Feral telt in totaal 50 rangen (AFGELEID: de som van de MaxRanks).

**A3. Rijdrempels 0/5/10/15/20/25/30 per node.**
- **KLOPT, GEMETEN.** Rij 1 heeft geen eis. Daarna vraagt elke rij: rij 2 = 5, rij 3 = 10, rij 4 = 15, rij 5 = 20, rij 6 = 25, rij 7 = 30.

**A4. Rij-indeling via PosY.** Van 2130 tot 5730, in stappen van 600.
- **KLOPT, GEMETEN.**

**A5. Berserk staat niet in de 20 Feral-nodes.**
- **KLOPT, GEMETEN.** Mijn eigen lijst van 20 nodes bevat geen Berserk.
- Forever Tavern (gids, "Updated December 2026") zegt: "Primal Bite replaced Berserk shortly before launch".

**A6. TraitCond 42781-42786: bedragen en telgroepen.**
- **KLOPT, GEMETEN.** Ik heb het vandaag opnieuw opgevraagd:

| TraitCond | Eis | Telgroep |
|---|---|---|
| 42786 | 5 | 12709 |
| 42785 | 10 | 12708 |
| 42784 | 15 | 12707 |
| 42783 | 20 | 12706 |
| 42782 | 25 | 12705 |
| 42781 | 30 | 11347 |

- Voor alle zes geldt: CondType 0, valuta 3820, RequiredLevel 0.
- Telgroep 12709 bestaat uit Ferocity 104938 + Furor 104939 (GEMETEN, TraitNodeGroupXTraitNode).

**A7. TraitNodeGroupXTraitCond: 42781→11341 ... 42786→11346.**
- **TWIJFEL (niet opnieuw nagelopen).** De werking zelf heb ik wel GEMETEN: welke rij welke eis heeft.
- De groep-id's 11341 t/m 11346 heb ik niet apart genoteerd. Voor de bouw maakt dat niets uit.

**A8. Restoration-punten tellen niet mee voor de Feral-rijen.**
- **KLOPT, GEMETEN.** De eis van 30 voor rij 7 telt alleen over de Feral-nodes.

**A9. Gidsen bevestigen de drempels.**

| Gids | Wat A zegt | Oordeel |
|---|---|---|
| Timesaver | Rend and Tear op level 35 | **KLOPT** (gids nagelezen, telling AFGELEID) |
| Wowhead L0uki | Primal Bite op level 40 | **KLOPT** (gids nagelezen, telling AFGELEID) |
| wowfdb | "31st point at 40" | **KLOPT** (gids nagelezen, telling AFGELEID) |
| Mobalytics | Lacerate op level 25 | **TWIJFEL**: die tankvolgorde heb ik niet zelf gelezen (zie A18) |

**A10. Zes nodes buiten Feral.** Heart of the Wild, Naturalist, Natural Shapeshifter, Genesis, Nature's Majesty en Nature's Reach: id's en MaxRanks.
- **KLOPT, GEMETEN.**

**A11. Poorten van Naturalist en Nature's Majesty.** A zegt: Naturalist vraagt "5 punten in Heart of the Wild" en Nature's Majesty vraagt "5 punten in Genesis".
- **FOUT (te smal).** Vandaag GEMETEN in TraitNodeGroupXTraitNode:
  - Telgroep 12714 bestaat uit Nature's Focus 104957 + Heart of the Wild 104958.
  - Telgroep 12701 bestaat uit Starlight Wrath 104923 + Genesis 104924.
- De eis is dus 5 punten in rij 1 van die boom, in welke van de twee nodes maakt niet uit.
- Voor de bouw hieronder verandert dat niets: HotW 5/5 en Genesis 5/5 halen de eis allebei.

**A12. Natural Shapeshifter heeft dezelfde poort als Naturalist.**
- **KLOPT, GEMETEN.** Beide staan in Resto rij 2, met eis 5 (TraitCond 42776).
- Het groep-id 11339 heb ik niet zelf gezien.

**A13. "Reflection en Swiftmend niet gemeten".** Dit gat is nu gevuld. Alles hieronder is GEMETEN:

| Node | Spell | Naam | Max | Rij (PosY) | Eis |
|---|---|---|---|---|---|
| 104920 | 17106 | Reflection | 3 | Resto rij 2 (2730) | 5 (TraitCond 42776, telgroep 12714) |
| 104918 | 1328621 | Bloom | 1 | Resto rij 3 (3330) | 10 (TraitCond 42775, telgroep 12713) |
| 104912 | 18562 | Swiftmend | 1 | Resto rij 4 (3930) | 15 (TraitCond 42774, telgroep 12712 = rij 2 en 3 plus de rijen erboven) |

- Er lopen geen pijlen (TraitEdge) naar 104912, 104918, 104919, 104920 of 104922.
- Positieve controle in dezelfde query: 104947 gaf wel 1 rij, edge 124668 van 104946 naar 104947, Type 2. Het lege resultaat voor de andere nodes is dus betrouwbaar.

**A14. Kolom "In MH al?"**
- **KLOPT, GEMETEN.** Ik las `Modules/ForeverTalentNext.lua` r.230-250, de huidige DRUID [2]-lijst.
- Die lijst bevat deze 13 Feral-talenten: Ferocity, Furor, Feral Swiftness, Sharpened Claws, Savage Fury, Feral Charge, Predatory Discipline, Blood Frenzy, Predatory Strikes, Leader of the Pack, Natural Instinct, Rend and Tear en Shifting Power.
- Deze 7 staan er niet in: Feral Instinct, Brutal Impact, Thick Hide, Shredding Attacks, Lacerate, Natural Reaction en Primal Bite.
- Voor de beer-lijst hieronder zijn **Lacerate 104949/1328617, Primal Bite 104956/407995, Reflection 104920/17106 en Swiftmend 104912/18562** nieuw voor MH (alle vier GEMETEN).

### De gidsen (A, Deel 1)

**A15. G1, Wowhead L0uki "Feral Druid Tank Leveling Guide" (7 dec 2026), volgorde 0/34/17.**
- **KLOPT** (gids). Ik las de pagina zelf. De volgorde is per level gelijk aan die van A.
- De auteur noemt deze build ("build 1") de aanrader voor de meeste spelers.
- De namen "Feral's Splendor" en "Nature's Splendor": **TWIJFEL**. Die heb ik niet gezien.
- A zegt dat de volgorde van de tweede variant niet gelezen is. Ik heb hem wel gelezen: "build 2", 8/32/11. Zie §3.

**A16. G2, Wowhead L0uki "Best Feral Druid Tank Talent Builds" (6 dec).**
- **TWIJFEL: niet door mij nagelezen.** A zegt zelf dat het levelstuk afgekapt was.
- Voor levelen is de aparte tank-leveling-pagina van dezelfde auteur (G1, 7 dec) de meer specifieke en nieuwere bron.

**A17. G3, Drakanthos (Wowhead-gebruikersgids, 14 okt).**
- **KLOPT** (gids). Ik zag zelf dat Heart of the Wild als Feral-talent wordt behandeld, en dat Berserk erin staat.
- Die gids past dus niet bij build 71346.
- De update van 20 okt en build 70291 heb ik niet nagekeken.

**A18. G4, Mobalytics tank (Visp, 28 okt / 6 dec), de volgorde 7/34/10.**
- **TWIJFEL.** Op die pagina zag ik zelf alleen dat Thick Hide "generally not needed for leveling" is.
- De volgorde per level heb ik niet zelf gelezen.
- Wel is A's volgorde koopbaar (AFGELEID, nagerekend):
  - Lacerate op 25 heeft 15 punten in rij 1-3 en Savage Fury 2/2.
  - Primal Bite op 40 heeft precies 30 Feral-punten.
  - Feral 34, Resto 10, Balance 7 (Genesis 5 + Nature's Reach 2) = 51.

**A19. G5, Mobalytics leveling (DoubleZug, 30 okt).** A heeft hier geen volgorde. Ik zag deze stukken (gids, niet compleet):
- Feral Instinct op 14-17 en Feral Swiftness op 17-19.
- Rend and Tear óf Natural Reaction op 34-39.
- Primal Bite óf Shifting Power op 40.

**A20. G6, Timesaver leveling (Sam Okonkwo, 13 dec), 7/34/10.**
- **KLOPT** (gids). De volgorde per level is gelijk aan die van A. Het is een katbouw: zonder Lacerate en zonder Primal Bite.
- A zegt verder: de "hybride tankvariant ruilt Furor, Shredding Attacks en Blood Frenzy". Dat is **FOUT voor de tankpagina van Timesaver**.
  - Die pagina is https://timesaver.gg/guides/wow-forever/druid/builds/feral-tank (gepubliceerd 5 dec, bijgewerkt 10 dec, gids). Hij geeft 0/41/10.
  - Shredding Attacks 3 en Blood Frenzy 2 blijven daar staan.
  - Furor, Predatory Discipline en Shifting Power vallen af.
  - Ferocity 5, Feral Instinct 3, Thick Hide 3, Lacerate 1, Natural Reaction 5 en Primal Bite 1 komen erbij.
  - Die pagina geeft alleen de build voor level 60, geen volgorde per level.
  - Of A een andere variant op de levelpagina zag, weet ik niet (TWIJFEL).

**A21. G7, wowfdb (22 okt, build 71346), 4/37/10.**
- **KLOPT** (gids). De eindverdeling en de tekst over de volgorde zijn gelijk aan wat A zegt.
- Er is geen tabel per level, alleen lopende tekst.

**A22. G8, Forever Tavern ("Updated December 2026 · December 1 hotfixes").**
- **KLOPT** (gids). De volgorde per level is gelijk aan die van A, ook "Primal Bite instead if you will tank more" op 60.
- De pagina noemt ook: "If you tank frequently, consider one point in Lacerate from 25".

**A23. G9, Icy Veins (Meyra).**
- **TWIJFEL.** Ik zag een gids van 31 okt met builds voor het eindspel, zonder volgorde voor levelen.
- De update van 13 dec en de details van de "Bear Tank Focused"-build heb ik niet zelf gezien.

**A24. G10, Method.**
- Perseis (11 dec): builds voor het eindspel, geen levelvolgorde. **KLOPT** (gids).
- BirraGzeeZ (29 nov): niet door mij gelezen.

**A25. simplifiedforever.gg, "volgorde niet gelezen".**
- Ik heb die pagina wel helemaal gelezen. Het is een pure beer-build, 0/41/10, compleet per level (zie §3).
- Op de pagina zag ik **geen datum en geen auteur**. A's "update 6 dec, build 71309" kan uit een zoekfragment komen: **TWIJFEL**.

**A26. "Geen van G1, G4, G6 en G8 neemt Thick Hide of Natural Reaction vóór 40."**
- **KLOPT** voor G1, G6 en G8 (gids, nagelezen).
- Voor G4 hangt het af van A's volgorde (zie A18).

**A27. Tabel "talenten op level 40".**
- **KLOPT** (AFGELEID). Ik heb de kolommen voor G1, G6 en G8 nagerekend: elk telt op tot 31 punten en de waarden zijn gelijk aan mijn lezing.

### Verschillen tussen de gidsen (A, Deel 3)

**A28. De verschillen 1-13.**
- **KLOPT** voor zover ik de gidsen zelf heb gelezen.
- In punt 7 staat dat de beer-build van Icy Veins Blood Frenzy overslaat. Dat is **TWIJFEL** (niet gezien).

**A29. Punt 14 (G2 tegenover G1).**
- **TWIJFEL**: G2 heb ik niet gelezen.

**Wat A mist (gids, GEMETEN als gidstekst):**
- Rond 4-8 dec waren er wijzigingen die er voor een beer toe doen.
- GrindClassic (pagina bijgewerkt na 7 dec):
  - Natural Reaction gaat van 5% naar 10% (buff).
  - Thick Hide gaat "van 2 naar 3" (buff). Wat die eenheid is, staat er niet bij.
  - De threat van de beer gaat omlaag: Maul van 1.75 naar 1.2, Primal Bite van 3 naar 2.1.
- Timesaver, wijzigingslog van 8 dec:
  - Natural Reaction geeft nu tot 10% dodge.
  - Nieuwe threat-multipliers: bleed van Lacerate 2.3, Primal Bite 2.1, Maul 1.2.
- Of L0uki's update van 7 dec al rekening houdt met de wijziging van 8 dec, weet ik niet (TWIJFEL).

---

## 2. Gemeten boom (Forever 1.60.1.71346, TraitTree 1089), alleen wat de stappenlijst nodig heeft

### Feral

| Rij | Eis | Nodes (node / spell / naam / max) |
|---|---|---|
| 1 | 0 | 104938/16934 Ferocity 5; 104939/17056 Furor 5 |
| 2 | 5 | 104943/17002 Feral Swiftness 2; 104940/16947 Feral Instinct 3; 104941/16940 Brutal Impact 2; 104942/16929 Thick Hide 3 |
| 3 | 10 | 104945/16966 Shredding Attacks 3; 104948/16998 Savage Fury 2; 104944/1238122 Feral Charge 1; 104946/16942 Sharpened Claws 2 |
| 4 | 15 | 104952/16972 Predatory Strikes 3; 104949/1328617 Lacerate 1; 104951/1328613 Predatory Discipline 1; 104947/16958 Blood Frenzy 2 |
| 5 | 20 | 104955/17007 Leader of the Pack 1; 104950/1223242 Natural Instinct 2 |
| 6 | 25 | 104953/1223246 Rend and Tear 5; 104954/417051 Natural Reaction 5 |
| 7 | 30 (alleen Feral telt) | 104956/407995 Primal Bite 1; 113563/1322605 Shifting Power 1 |

Pijlen (TraitEdge Type 2: de ouder moet vol zijn):
- Sharpened Claws → Blood Frenzy
- Savage Fury → Lacerate
- Predatory Strikes → Rend and Tear
- Leader of the Pack → Primal Bite
- Predatory Discipline → Shifting Power

### Restoration

| Rij | Eis | Nodes |
|---|---|---|
| 1 | 0 | 104957/17063 Nature's Focus 5; 104958/17003 Heart of the Wild 5 |
| 2 | 5 | 104922/17069 Naturalist 5; 104920/17106 Reflection 3; 104919/16833 Natural Shapeshifter 3 |
| 3 | 10 | 104918/1328621 Bloom 1 |
| 4 | 15 | 104912/18562 Swiftmend 1 |

Geen pijlen naar deze nodes (GEMETEN, met positieve controle).

### Balance (alleen voor build 2)

| Rij | Eis | Nodes |
|---|---|---|
| 1 | 0 | 104923/16814 Starlight Wrath 5; 104924/1223081 Genesis 5 |
| 2 | 5 | 104929/16819 Nature's Reach 2; 104927/1223082 Nature's Majesty 2 (ook 104925 Moonglow 3 en 104931 Moon and Stars 2) |

---

## 3. Gidsen naast elkaar: waar ze het oneens zijn (alles gids, door mij gelezen)

| Bron | Datum / auteur | Soort | Per level compleet? | Verdeling |
|---|---|---|---|---|
| **Wowhead, Feral Druid Tank Leveling Guide, build 1** | bijgewerkt 7 dec 2026, L0uki | beer, levelen en dungeons ("for most players") | ja, 10-60 | 0/34/17 |
| Wowhead, zelfde gids, build 2 | idem | idem, met Balance | ja, 10-60 | 8/32/11 |
| GrindClassic | 29 nov (later bijgewerkt) | **kopie** van L0uki build 1 (noemt L0uki 18 nov zelf als bron) | ja | 0/34/17 |
| wowfdb feral-bear | 22 okt, geen auteur | beer, levelen = dungeon | nee, alleen lopende tekst | 4/37/10 |
| Timesaver feral-tank | 5 dec / 10 dec, Sam Okonkwo | beer, alleen level 60 | nee | 0/41/10 |
| simplifiedforever.gg | geen datum of auteur op de pagina | pure beer | ja, 10-60 | 0/41/10 |
| Timesaver leveling | 13 dec, Sam Okonkwo | kat | ja | 7/34/10 |
| Forever Tavern | dec 2026, geen auteur | kat, "Bear for packs" | ja | 7/34/10 (op 60 SP óf PB) |
| Mobalytics leveling | 30 okt, DoubleZug | kat/hybride | fragmenten | - |
| Icy Veins / Method | 31 okt Meyra / 11 dec Perseis | eindspel | nee | - |

Volgorde van L0uki build 2 (gids): tot en met level 25 gelijk aan build 1. Daarna:
- 26-28 Predatory Strikes
- 29 Predatory Discipline
- 30 Leader of the Pack
- 31-32 Natural Instinct
- 33 Blood Frenzy 1
- 34 Furor 4
- 35-39 Rend and Tear 5
- 40 Primal Bite
- 41 Shifting Power
- 42-46 Heart of the Wild
- 47-51 Naturalist
- 52 Bloom
- 53-57 Genesis
- 58-59 Nature's Reach
- 60 Nature's Majesty 1

Koopbaar (AFGELEID): Bloom op 52 heeft 10 punten in Resto rij 1-2, en Nature's Reach op 58 heeft Genesis 5.

Volgorde van simplifiedforever (gids):
- 10-14 Ferocity
- 15-17 Thick Hide
- 18-19 Feral Instinct 2
- 20 Feral Charge
- 21-22 Savage Fury
- 23-24 Sharpened Claws
- 25 Lacerate
- 26-27 Blood Frenzy
- 28-29 Predatory Strikes 2
- 30 Leader of the Pack
- 31 Predatory Strikes 3
- 32-33 Natural Instinct
- 34 Feral Instinct 3
- 35-39 Natural Reaction
- 40 Primal Bite
- 41-45 Heart of the Wild
- 46-50 Naturalist
- 51-55 Furor
- 56-57 Brutal Impact
- 58-60 Rend and Tear 3

Ik heb elke stap nagerekend (AFGELEID): alles is koopbaar, en het geheel is 41 + 10 = 51.

### Waar ze het oneens zijn

1. **Thick Hide en Natural Reaction.**
   - Wél bij de pure beer-bronnen (simplified, Timesaver-tank, wowfdb). simplified neemt ze zelfs al vroeg: Thick Hide op 15-17, Natural Reaction op 35-39.
   - Niet bij L0uki (beide builds), Forever Tavern en Timesaver leveling.
2. **Furor.**
   - L0uki neemt 5 (build 1) of 4 (build 2), net als de kat-gidsen.
   - wowfdb en Timesaver-tank nemen 0. simplified neemt het pas op 51-55.
3. **Predatory Discipline en Shifting Power.**
   - L0uki, Tavern en Timesaver leveling nemen ze.
   - wowfdb, Timesaver-tank en simplified nemen ze niet.
4. **Lacerate op 25 en Primal Bite op 40.** Dat is het gedeelde skelet van alle beer-bronnen: L0uki, wowfdb, simplified, en Mobalytics-tank volgens A.
   - De kat-gidsen nemen ze niet. Tavern zegt dat je Lacerate en Primal Bite moet nemen "if you tank".
5. **Level 41-60, buiten Feral.**
   - Alle beer-bronnen nemen Heart of the Wild 5 + Naturalist 5.
   - Daarna verschillen ze:
     - L0uki 1: Natural Shapeshifter 3, Reflection 3, Swiftmend 1.
     - L0uki 2: Bloom en Genesis/Reach/Majesty.
     - wowfdb: Genesis 4.
     - simplified: Furor, Brutal Impact en Rend and Tear.

---

## 4. Advies: één bron, één volgorde

**Keuze: Wowhead, "Feral Druid Tank Leveling Guide" van L0uki (bijgewerkt 7 dec 2026), build 1 (0/34/17).**

Waarom (gids-feiten GEMETEN, afweging AFGELEID):
- Het is de enige bron die tegelijk aan al deze eisen voldoet:
  - expliciet een gids voor een *tank die levelt*;
  - een auteur bij naam;
  - een datum na 18 aug (Season 2);
  - compleet voor alle 51 punten, per level;
  - door de auteur zelf aanbevolen ("build 1 for most players").
- Het skelet is hetzelfde als bij de andere beer-bronnen: Lacerate 25, Leader of the Pack 30, Primal Bite 40, Heart of the Wild + Naturalist 42-51.
- Elke stap is koopbaar (zie de lijst hieronder).
- GrindClassic neemt precies deze volgorde over. Dat telt niet als onafhankelijke bevestiging, maar laat wel zien dat de volgorde sinds eind november stabiel is.

Waarom niet de andere bronnen:
- **simplified (pure beer):** wel compleet, maar zonder datum of auteur op de pagina.
- **wowfdb en Timesaver-tank:** geen volgorde per level. wowfdb is ook van 22 okt, dus van vóór de wijzigingen van december.

Twijfels die de bouwchat en Rob moeten weten:
- **L0uki 1 neemt geen Thick Hide, geen Natural Reaction en geen Feral Instinct.** De pure beer-bronnen nemen die wel, en Natural Reaction kreeg rond 4-8 dec een buff (gids). Of L0uki dat op 7 dec al meewoog, weet ik niet.
  - Wil Rob een pure beer-lijst, dan is simplified de enige complete. Maar die heeft geen datum of auteur, en dat botst met de regel "gedateerde, benoemde bron".
- **L0uki 1 neemt ook talenten die de kat-gidsen nemen** (Predatory Discipline, Shifting Power, Furor 5). Het is dus een hybride: de beer gaat voor, maar hij werkt ook als kat. Wat die talenten precies doen, heb ik niet gemeten.
- **MH heeft één lijst per boom.** DRUID [2] (Feral) is nu de kat-lijst van Mobalytics/yumytv (14 nov).
  - Als deze beer-lijst die vervangt, krijgen kat-spelers de beer-lijst te zien.
  - Of de beer-lijst de kat-lijst vervangt, of een aparte variant wordt (zoals HEAL_LEVEL bij Resto), is een keuze voor Rob of de bouwchat. Dat beslis ik niet.

### Stappenlijst (vorm van `ForeverTalentNext.lua`: node, spell, Engelse naam, "tot rang")

Alle node- en spell-id's zijn GEMETEN (DB2 1.60.1.71346, boom 1089). De volgorde komt uit de gids. De koopbaarheid is AFGELEID uit de GEMETEN drempels en pijlen.

```lua
source = "Wowhead, Feral Druid Tank Leveling Guide by L0uki (updated 7 Dec 2026)",
steps = {
	S(104938, 16934, "Ferocity", 5),            -- lvl 10-14
	S(104939, 17056, "Furor", 3),               -- lvl 15-17
	S(104943, 17002, "Feral Swiftness", 2),     -- lvl 18-19
	S(104944, 1238122, "Feral Charge", 1),      -- lvl 20
	S(104948, 16998, "Savage Fury", 2),         -- lvl 21-22
	S(104946, 16942, "Sharpened Claws", 2),     -- lvl 23-24
	S(104949, 1328617, "Lacerate", 1),          -- lvl 25
	S(104951, 1328613, "Predatory Discipline", 1), -- lvl 26
	S(104952, 16972, "Predatory Strikes", 3),   -- lvl 27-29
	S(104955, 17007, "Leader of the Pack", 1),  -- lvl 30
	S(104950, 1223242, "Natural Instinct", 2),  -- lvl 31-32
	S(104947, 16958, "Blood Frenzy", 1),        -- lvl 33
	S(104939, 17056, "Furor", 4),               -- lvl 34
	S(104953, 1223246, "Rend and Tear", 4),     -- lvl 35-38
	S(104939, 17056, "Furor", 5),               -- lvl 39
	S(104956, 407995, "Primal Bite", 1),        -- lvl 40
	S(113563, 1322605, "Shifting Power", 1),    -- lvl 41
	S(104958, 17003, "Heart of the Wild", 5),   -- lvl 42-46  (Restoration)
	S(104922, 17069, "Naturalist", 5),          -- lvl 47-51  (Restoration)
	S(104919, 16833, "Natural Shapeshifter", 3),-- lvl 52-54  (Restoration)
	S(104920, 17106, "Reflection", 3),          -- lvl 55-57  (Restoration)
	S(104912, 18562, "Swiftmend", 1),           -- lvl 58     (Restoration)
	S(104953, 1223246, "Rend and Tear", 5),     -- lvl 59
	S(104947, 16958, "Blood Frenzy", 2),        -- lvl 60
},
```

Totaal (AFGELEID): Feral 34 + Restoration 17 + Balance 0 = 51. Geen enkele stap gaat boven de GEMETEN MaxRanks.

### Koopbaarheid per stap (AFGELEID uit GEMETEN eisen en pijlen)

| Level | Stap | Eis | Wat je dan hebt | OK |
|---|---|---|---|---|
| 10-17 | Ferocity 5, Furor 3 | rij 1, geen eis | - | ja |
| 18-19 | Feral Swiftness | 5 in telgroep 12709 (Ferocity + Furor) | 8 | ja |
| 20-24 | Feral Charge, Savage Fury 2, Sharpened Claws 2 | rij 3: 10 in rij 1-2 | 10 | ja |
| 25 | Lacerate | rij 4: 15 in rij 1-3, en Savage Fury vol | 15, Savage Fury 2/2 | ja |
| 26-29 | Predatory Discipline, Predatory Strikes 3 | rij 4: 15 | 16 tot 19 | ja |
| 30 | Leader of the Pack | rij 5: 20 in rij 1-4 | 20 | ja |
| 31-32 | Natural Instinct 2 | rij 5 | - | ja |
| 33 | Blood Frenzy 1 | rij 4, en Sharpened Claws vol | Sharpened Claws 2/2 | ja |
| 34 | Furor 4 | rij 1 | - | ja |
| 35-38 | Rend and Tear 4 | rij 6: 25 in rij 1-5, en Predatory Strikes vol | precies 25, Predatory Strikes 3/3 | ja |
| 39 | Furor 5 | rij 1 | - | ja |
| 40 | Primal Bite | rij 7: 30 Feral-punten (telgroep 11347), en Leader of the Pack vol | precies 30 Feral | ja |
| 41 | Shifting Power | rij 7, en Predatory Discipline vol | 31 Feral, Predatory Discipline 1/1 | ja |
| 42-46 | Heart of the Wild 5 | Resto rij 1, geen eis | - | ja |
| 47-57 | Naturalist 5, Natural Shapeshifter 3, Reflection 3 | Resto rij 2: 5 in telgroep 12714 (Nature's Focus + HotW) | 5 | ja |
| 58 | Swiftmend | Resto rij 4: 15 in telgroep 12712 | 16 (5+5+3+3) | ja |
| 59 | Rend and Tear 5 | rij 6, max 5 | - | ja |
| 60 | Blood Frenzy 2 | rij 4, max 2 | - | ja |

### Talenten buiten Feral (level 41-60, volgens deze gids)

Alle vijf liggen in de Restoration-boom:

| Talent | Node / spell | Rangen | Level |
|---|---|---|---|
| Heart of the Wild | 104958/17003 | 5 | 42-46 |
| Naturalist | 104922/17069 | 5 | 47-51 |
| Natural Shapeshifter | 104919/16833 | 3 | 52-54 |
| Reflection | 104920/17106 | 3 | 55-57 |
| Swiftmend | 104912/18562 | 1 | 58 |

Alle vijf zijn GEMETEN. Balance: 0 punten.

### Nieuw voor MH

Deze vier nodes staan nog niet in ForeverTalentNext.lua (GEMETEN, r.230-250 gelezen):
- Lacerate (104949/1328617)
- Primal Bite (104956/407995)
- Reflection (104920/17106)
- Swiftmend (104912/18562)

Natural Shapeshifter staat er nu op rang 1. In de beer-lijst gaat hij naar rang 3.

---

## 5. Niet gedaan / open

- Wowhead G2 ("Best Feral Druid Tank Talent Builds", 6 dec) heb ik niet zelf gelezen. Ook de volgorde van Mobalytics-tank (Visp) en de details van Icy Veins "Bear Tank Focused" niet.
- Wat Furor, Predatory Discipline, Shifting Power, Thick Hide en Natural Reaction precies doen in Forever, heb ik niet in tooltips gemeten. Alle uitspraken over "beer" en "kat" komen uit de gidsen.
- Wat de wijzigingen van 4-8 dec precies inhouden, ken ik alleen uit de teksten van GrindClassic en Timesaver.
- Een spelerstekst (`note`) bij deze lijst valt onder de releasepoort voor class-teksten. Die heb ik daarom niet voorgesteld.
