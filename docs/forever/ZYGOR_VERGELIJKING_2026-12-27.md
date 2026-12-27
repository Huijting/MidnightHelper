# Zygor Forever naast onze eigen data (Bouwchat 27-12, 27 dec 2026)

Opdracht van Sparring 27-12 (niet van Rob): alleen lezen en verslag. Niets uit Zygor overgenomen, niets gebouwd. Zygor is hier alleen de aanwijzing;
de controle is Wowhead Forever (tooltip), Blizzards DB2 (Forever 1.60.1.71619) of onze eigen documenten. Een gat vullen we alleen via zo'n eigen bron.

⚠️ **Wat dit niet is:** geen oud tegen nieuw. De oude kopie van Zygor was al overschreven (25 en 27 dec). Dit is Zygor van vandaag (versie 1.6) naast MH.
Niets hiervan is in het spel gezien.

## Kort
1. **Drie dungeons hebben geen questlijst in MH**: Alcaz Prison, Blackmaw Hold en The Shaper's Terrace. Samen 44 quests in Zygor.
2. **Een paar losse dungeonquests missen**, vooral bij Maraudon, Uldaman en Razorfen Downs.
3. **Sommige plekken staan op de oude Classic-kaart**, vooral in Eastern Plaguelands. De pijl wijst daar zo'n 8 tot 16 kaartpunten verkeerd. Ook bij rares.
4. De rest klopt: 0 verschillen bij reparateurs, stadsplekken, trainers en plekken van class quests.

## 1. Dungeons zonder questlijst
GEMETEN: MH kent deze drie dungeons, maar `ForeverDungeonQuestsData.lua` heeft er geen enkele quest voor. Oorzaak: de sleutels ontbreken in `GUIDE_KEY`
van `tools/build_dungeon_quests.py`. Alle namen bestaan op Wowhead Forever. Veel staat al in `DUNGEONS_2026-11-14.md`, uit eigen bronnen.
A = Alliance, H = Horde (kant volgens Zygor, niet apart nagekeken).

| Dungeon | Quest-id's |
|---|---|
| Alcaz Prison (18) | A: 96772, 95194, 95196, 95198, 95262, 95263, 95264 · H: 95283, 95284, 95285, 95309, 96332, 96334, 95454, 96369, 95483 · beide: 96335, 96337 |
| Blackmaw Hold (20) | A: 97173, 92345, 92344 · H: 97198, 92346, 92343 · rest: 92069, 97327, 86746, 86752, 86791, 86777, 86792, 86797, 86798, 92066, 87346, 86814, 92065, 92070 |
| The Shaper's Terrace (6) | A: 95924, 95925, 95790 · H: 95926, 97049, 95928 |

- GEMETEN, de questtekst op Wowhead noemt de dungeon: 96772, 95262, 96335, 95309, 96332, 96334, 92344, 92343, 97327, 92066, 97173, 97198 en alle zes van
  The Shaper's Terrace. De andere zijn aanloop of vervolg buiten de dungeon (AFGELEID).
- 92344: Zygor zet hem bij beide kanten; de tekst op Wowhead noemt Darnassus, dus waarschijnlijk alleen Alliance (AFGELEID).

## 2. Losse quests die missen
| Dungeon | Quest | Wat we weten |
|---|---|---|
| Razorfen Downs | 96773 (A), 97196 (H) The Coldbringer's Eye | GEMETEN op Wowhead: level 41, uit Razorfen Downs |
| Uldaman | 1360 Reclaimed Treasures (A) | GEMETEN op Wowhead: level 43, Uldaman |
| Maraudon | 93404 Rot and Regret | GEMETEN op Wowhead: level 49, Maraudon |
| Maraudon, aanloop | 92914, 96010, 96018, 93016, 93394, 93341, 93594 | Buiten de dungeon, in Desolace. 92914 en 96010 zijn de nieuwe van 27 dec |
| The Drowned City | 95786 (A) | Aanloop of vervolg |
| Krol'dok Stronghold | 94891 (A) | Aanloop of vervolg |
| Ruins of Lordaeron | 358 Graverobbers (H) | Twijfel: de questtekst noemt geen dungeon. Advies: niet toevoegen |

- **94982 Eye of Mugg** staat wel in MH, maar zonder questgever. GEMETEN op Wowhead: Demar Brant (257558). `DUNGEONS_2026-11-14.md` heeft de plek al:
  Farholde Keep, Riverglades 66.6, 81.0.
- 96984 Heart of Disruption heeft alleen MH. Dat is met opzet (`QUEST_EXTRA`).
- Bij de quests die beide hebben: geen verschil in kant of plek.

## 3. Plekken op de oude Classic-kaart
✅ **HERSTELD op 27 dec, alleen op main** (opdracht van Sparring op Robs vaste regel voor bevestigde fouten; Rob had dit verslag toen nog niet gezien). De nieuwe plekken
zijn echte Wowhead-punten, niet die van Zygor. Niet in het spel gezien.
- **Verplaatst (GEMETEN):** Khole (alleen nog 62.2,70.4), Wonderform Operator (67.7,71.6: Wowhead heeft twee groepen van drie punten, precies elkaars omrekening),
  Caretaker Alen (70.0,53.6), Jase Farlane (70.8,48.2) en Miranda Breechlock (71.6,50.2). De twee verkopers doen nu mee met de pijl.
- **Craftsman Wilhelm blijft `unsure`:** Wowhead heeft alleen het oude punt. In de rij staat nu het omgerekende punt 71.2,49.7 (AFGELEID); de winkelpijl slaat hem over.
- **Negen rares verplaatst:** Emilgund 41.0,26.6 · Selendre 35.0,41.6 · Gish 51.6,45.4 · Darkscythe 32.0,20.2 · Thresh'jin 60.2,15.0 · Abbendis 76.4,73.2 ·
  Zul'Brin 62.8,11.4 · Hawkspear 45.9,11.9 · Dro'zem 57.0,43.6. Eis: de echte verschuiving legt meer van zijn Wowhead-punten op elkaar dan elk van
  33 verkeerde richtingen, en vlak bij ons punt lagen alleen oude punten. Darkscythe is de zwakste (23 tegen hooguit 22).
- **Niet bewezen, dus laten staan:** Mazzranache (1 tegen 1), Boulderheart (17 tegen 17), Rohh (42 tegen 45) en Kazon (2 tegen 4). Duggan Wildhammer: geen Wowhead-punt bij de
  omgerekende plek. Snagglespear schuift maar 1,7.
- **Buiten npc's en rares:** 48 plekken zonder npc (brievenbussen, vluchtpunten, herbergen, ingangen, voorwerpen) staan op zo'n kaart. Geen ervan is aantoonbaar oud. Goed: Tower of
  Ilgalar in Redridge (Wowhead heeft Morganth daar op 73.9-75.2, 48-49.5). **Niet te bewijzen met onze bronnen:** de kist van Lucius (Redridge 46.95,44.69), twee visplekken
  (Stormwind 55.2,69.7; Redridge 24.6,56.3), de dungeoningangen van de Stockade en Stratholme, en losse class-quest-voorwerpen in Stormwind en Mulgore.
- **Vaste controle:** `run forever_frames` (`tools/forever_frames.py`). Na de reparatie: 412 plekken, 0 oud, 5 met de hand beoordeeld, 211 niet te
  beslissen omdat Wowhead geen tweede punt heeft. Hij heeft het internet nodig en zit daarom niet in de lint: draai hem na nieuwe Forever-plekken.

De tabellen hieronder zijn de stand van vóór de reparatie.

**Hoe dit zit.** GEMETEN in DB2 (`UiMapAssignment`, Classic Era 1.15.9.71313 tegen Forever): vier kaarten hebben in Forever andere randen: Mulgore (1412),
Eastern Plaguelands (1423), Redridge (1433) en Stormwind (1453). Dezelfde plek heeft daar dus andere cijfers. Wowhead toont voor veel NPC's beide
punten door elkaar. Dat was al bekend (`FOREVER_PROF_TRAINERS_2026-11-08.md`), maar niet overal toegepast.
Controle van de omrekening: vluchtmeester Light's Hope, Classic 81.5,59.2 wordt 71.68,49.53; DB2 zegt 71.70,49.56.

Nagekeken: 344 rijen met een NPC in die vier zones, in alle `Modules/Forever*.lua` waarvan de rij op één regel staat.
"Oude kaart" = ons punt omgerekend valt binnen 0,8 op een tweede punt dat Wowhead ook toont.

### Zeker genoeg om te herstellen
| Bestand | Wie | Nu | Wordt (omgerekend) |
|---|---|---|---|
| `ForeverVendorSpots.lua` l. 90 | Caretaker Alen 11038 | 79.6, 63.8 | 70.0, 53.7 |
| `ForeverVendorSpots.lua` l. 93 en 357 | Jase Farlane 12941 | 80.4, 57.6 | 70.7, 48.1 |
| `ForeverVendorSpots.lua` l. 91 | Craftsman Wilhelm 16376 | 81.0, 59.4 | 71.2, 49.7 (Wowhead heeft alleen het oude punt; onze eigen `ForeverRepairData.lua` zegt 71.24, 49.9) |
| `ForeverWritData.lua` l. 172 | Miranda Breechlock 11536 | 81.4, 60.0 | 71.6, 50.2 |
| `ForeverRaresAll.lua` l. 145 | Deathspeaker Selendre 10827 | 40.8, 50.6 | 35.1, 41.8 |
| `ForeverRaresAll.lua` l. 154 | Ranger Lord Hawkspear 10824 | 52.4, 17.6 | 45.5, 12.1 |
| `ForeverRaresAll.lua` l. 151 | Zul'Brin Warpbranch 10823 | 71.6, 16.4 | 62.8, 11.0 |
| `ForeverRaresAll.lua` l. 39 | Enforcer Emilgund 5787 (Mulgore) | 40.4, 15.8 | 40.7, 26.3 |

- De drie winkelrijen (Alen, Farlane, Wilhelm) hebben al `unsure = true`. `ForeverVendors.lua` slaat zulke rijen over, dus daar ziet de speler ze niet; het
  gat is dat ze ontbreken. Miranda Breechlock en de rares hebben die rem niet.
- MH spreekt zichzelf tegen: `ForeverClassVendorData.lua` heeft Alen al goed (69.93, 53.57).

### Waarschijnlijk, eerst per rare de punten bekijken (AFGELEID)
- Eastern Plaguelands: Gish the Unmoving 10825 en Lord Darkscythe 10826 (lopen ver rond, veel punten). Warlord Thresh'jin 10822 en High General Abbendis
  10828 vallen net buiten de grens (1,3 en 1,4), maar de meeste of de helft van hun punten heeft wel een dubbelganger.
- Mulgore: Mazzranache 3068. Snagglespear 5786 schuift maar 1,7: maakt niet uit.
- Redridge (schuift 5,1 naar links): Dro'zem 214456, Boulderheart 14273, Rohh the Silent 947, Kazon 584. Ze lopen rond, dus toeval kan.
- **Tegenproef op de 32 rares:** met de echte verschuiving 12 treffers, met drie expres verkeerde verschuivingen 1, 3 en 1. De 3 zitten vooral in
  Redridge en bij Snagglespear. De vondst is dus echt, maar niet elke rare apart is bewezen.
- ⚠️ Tegen de vondst: `ForeverRaresAll.lua` koos het Wowhead-punt dat het dichtst bij HandyNotes lag. AFGELEID: HandyNotes gebruikt voor deze rares zelf nog de oude plekken.
- `rares_build.py` moet dit ook weten, anders zet een nieuwe run de oude punten terug.

### Winter Veil in Stormwind
- Khole Jinglepocket 13435: MH heeft twee kandidaten, 55.0,59.6 en 62.2,70.4, met "OPEN which is right". De eerste omgerekend is de tweede (62.2, 70.6).
  Het is dus één plek, en kandidaat B is de goede (GEMETEN door omrekenen).
- Wonderform Operator 15732: MH heeft 61.9,61.0; omgerekend 67.6,71.6, en dat punt heeft Wowhead ook. Waarschijnlijk dezelfde fout.
- Haast: Winter Veil loopt nu nog.

### Niet te beslissen met Wowhead alleen
- 182 rijen, bijna allemaal Stormwind, hebben op Wowhead geen tweede punt. Dat is geen foutmelding. Bij de stadsplekken en trainers in Stormwind zeggen onze
  documenten dat de Classic-punten al zijn weggelaten, dus daar is dit juist het goede punt. De rest is niet rij voor rij nagegaan.
- Tel'Athir 5500: MH 55.4,85.4, Zygor 46.25,79.1. Ons document zegt dat de Classic-punten daar al weggelaten zijn. Geen reden om iets te wijzigen.

## 4. Klopt, of met opzet anders
- **Reparateurs**: 353 tegen 353, geen verschil. **Pijlen, kogels, reagentia**: 220 tegen 220, alleen de naam van 13219: MH en Wowhead zeggen Jekyll Flandring,
  Zygor Jorek Ironside. MH houdt gelijk.
- **Stadsplekken, trainers, class-winkels, plekken van class quests**: 0 verschillen. In totaal 1898 plekken van NPC's vergeleken.
- Lopers of kleine verschillen, geen fout: Donald Rabonne 2367, Felika 3367, Reginald Windsor 12580.
- Namdo Bizzfizzle 2683 en Kalldan Felmoon 5783: MH heeft ze op de kaart van het hele continent (1415 en 1414), Zygor op een zonekaart. Eén punt op Wowhead.
  Niet nagegaan of de pijl daar goed mee werkt.
- **Class quests**: Druid, Paladin en Warrior missen niets. Weggelaten met reden volgens onze documenten: Hunter 7632, 7633, 7635, 7636; Mage 2861, 2846;
  Priest 8916; Warlock 1717, 1499; Rogue 2607, 2608, 3503, 3421.
- **Nieuw voor MH: Shaman 95753 Challenge of the Desert Wolf**, een loop op tijd tussen twee totems in Tanaris. GEMETEN: bestaat op Wowhead en staat nergens
  in MH. Level, beloning en vervolg niet gemeten.

## 5. Niet vergeleken
Beroepen en de levelroute van beroepen, rares van Zygor zelf (geen id's in dat bestand), levelroutes, goud, talenten, pets, en de gids voor Mount Hyjal
(58-60, 115 quests).

## Advies (niets gebouwd)
1. **Eerst de plekken op de oude kaart** (deel 3). Dat zijn fouten die de speler nu ziet, het is klein werk, en de bron is van onszelf (DB2 en Wowhead).
   Winter Veil daarbij voorop.
2. **Dan de drie dungeons zonder questlijst**, uit `DUNGEONS_2026-11-14.md` en Wowhead. Eerst ronde A en B voor questgever, plek, level en kant.
3. **Dan de losse quests** (Razorfen Downs, Uldaman, Maraudon, Eye of Mugg) in dezelfde ronde.
4. **Shaman 95753** uitzoeken bij een volgende ronde class quests.
