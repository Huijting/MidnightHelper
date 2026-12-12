# Wat kost een wapenvaardigheid in WoW Forever? Ronde B (Opus), 12 dec 2026

Onafhankelijk van ronde A gemaakt (het A-bestand heb ik niet gelezen). Alleen gelezen, niets veranderd.
Per bewering staat erbij of hij **GEMETEN** is (gezien in een bron met naam en datum) of **AFGELEID** (beredeneerd).

## Kort

- **Prijs:** 10 silver per wapen, Polearms 1 gold. Dat zeggen alle bronnen. **Niemand heeft het in Forever gemeten
  en opgeschreven met een getal uit het spel.** Er zijn twee aanwijzingen voor reputatiekorting (Honored = 10% minder).
  Level en ras spelen volgens geen enkele bron mee.
- **Level:** elke wapenvaardigheid vanaf level 1, alleen Polearms vanaf level 20. Een Warrior van level 9 zag ze bij
  ons al als "available". De "level 10" uit de Wowhead-gids is oude Classic-kennis.
- **MH kan de prijs zelf meten:** `GetTrainerServiceCost(i)` wordt al gebruikt in MH. Maar de wapenmeester-meting van MH
  bewaart de prijs nu niet. MH toont een vaste prijs uit de code (`DEFAULT_COST = 1000`).

---

## Vraag 1: wat kost het, en hangt het ergens van af?

**Antwoord:** de basisprijs is 10 silver per wapenvaardigheid, en 1 gold voor Polearms. Dat is bij alle wapenmeesters en
voor alle wapens hetzelfde (behalve Polearms). Reputatie kan de prijs waarschijnlijk iets lager maken. Level en ras
niet, volgens de bronnen. Een meting in het spel met een getal is er niet: geen bron en geen bestand van ons heeft de
prijs uit het spel zelf afgelezen.

| Bewering | Soort | Bron (datum) |
| --- | --- | --- |
| 10 silver per vaardigheid, Polearms 1 gold op level 20 | GEMETEN in gidsen (niet in het spel) | Wowhead Forever-gids van Serenal, bijgewerkt 19 nov 2026; Warcraft Tavern Forever-gids (geen datum); forevermastery.com 4 nov 2026; elitegrindlab 6 dec 2026; conquestcapped 12 nov 2026; rankedboost 12 nov 2026 |
| Een speler zegt het ook: "Other weapon skills require lvl 10 and 10 silver", Polearms "lvl 20 and 1 gold" | GEMETEN (spelersreactie, geen schermafdruk) | Reactie van MirethBale onder de Wowhead-gids, ongeveer 17 nov 2026 ("25 days ago") |
| Veel van die gidsen nemen Classic-data over (cMaNGOS, vmangos) | GEMETEN (staat in die bronnen zelf) | forevermastery.com 4 nov 2026; thewowdb 10 dec 2026; reactie van averngreen onder Wowhead: "mindlessly copied from vanilla guides" |
| Blizzard heeft zelf geen prijs gepubliceerd | AFGELEID (niets gevonden; leeg zoeken bewijst niets) | Mijn zoekronde 12 dec 2026 |
| "Costs are at Friendly reputation; a trainer whose faction you are Honored with charges 10% less." | GEMETEN (tekst op de wiki) | Fextralife WoW Forever wiki, pagina Weapon Masters, laatst bewerkt 11 dec 2026 |
| Op die wiki kost Two-Handed Swords bij Archibald **9 silver**. Bij Woo Ping kosten vier wapens **11 silver 11 copper**, maar Staves daar 10 silver. Polearms overal 1 gold, level 20 | GEMETEN (getallen op de wiki) | Zelfde pagina, 11 dec 2026 |
| 9 silver = 10 silver min 10%. 11s11c (1111 copper) = 10 silver gedeeld door 0,9. Dat lijkt een terugrekening ("wat zou het bij Friendly kosten?"), geen aflezing | AFGELEID (rekensom) | Eigen rekensom |
| De Fextralife-pagina is deels kapot: bij Food & Drink-verkopers staan "Arcane Resistance ... 5 copper". De getallen zijn dus weinig betrouwbaar | GEMETEN (zelf gelezen) | Zelfde pagina, 11 dec 2026 |
| "Faction discounts apply to these prices." | GEMETEN (tekst in gids) | Warcraft Tavern Forever-gids (geen datum) |
| "Your reputation with the city's faction discounts the price" | GEMETEN (tekst in gids) | elitegrindlab, 6 dec 2026 (noemt build 71309) |
| Reputatiekorting bestaat dus waarschijnlijk. Hoeveel per stand (Friendly, Honored, enz.) is niet zeker | AFGELEID | Uit de drie bronnen hierboven |
| De prijs hangt niet af van level of ras | AFGELEID (geen bron zegt dat het wel zo is) | Alle bronnen hierboven noemen alleen wapen en reputatie |
| Verschil per wapenmeester: alleen welke wapens hij leert, niet de prijs (behalve via reputatie met zijn stad) | AFGELEID | Wowhead 19 nov 2026, Fextralife 11 dec 2026 |

**Onze eigen meting:** in de Forever-SavedVariables (`foreverWeaponSeen`) staan 5 wapenmeesters die Rob opende
(10 nov tot 9 dec 2026). Daar staat **geen prijs** in, omdat MH die niet opslaat (zie vraag 3). GEMETEN.

---

## Vraag 2: vanaf welk level, en begin je op skill 1 (max = level x 5)?

**Antwoord:** elke wapenvaardigheid kun je leren vanaf level 1. Alleen Polearms vraagt level 20. Een nieuwe vaardigheid
begint (volgens de gidsen) laag, en de grens is jouw level x 5 (300 op level 60). Dat laatste is niet in het spel
gemeten.

| Bewering | Soort | Bron (datum) |
| --- | --- | --- |
| In de Forever-tabel `SkillRaceClassInfo` hebben alle wapenskills MinLevel 0, behalve Polearms (SkillID 229) | GEMETEN | wago DB2, Forever build 1.60.1.71346, opgevraagd 12 dec 2026. Van de opgevraagde rijen gaf het filter MinLevel!=0 er precies 2 (positieve controle: het filter raakt wel iets) |
| Polearms: rij 136 met ClassMask 7 (Warrior, Paladin, Hunter) MinLevel 20, en rij 2483 met ClassMask 1024 (Druid) MinLevel 20 | GEMETEN | Zelfde opvraging, 12 dec 2026 |
| Een Warrior van level 9 zag bij Hanashi Bows, Staves en Two-Handed Axes als "available" (filter alleen "available") | GEMETEN | Forever-SV van Rob, `foreverWeaponSeen`, 2 dec 2026 23:14 |
| Andere metingen van ons: Druid lvl 11 (Buliwyf, 10 nov), Priest lvl 10 (Archibald, 1 dec), Hunter lvl 12 (Sayoc, 5 dec), Hunter lvl 13 (Ansekhwa, 9 dec). Alle rijen "available" | GEMETEN | Zelfde SV |
| Een speler leerde Two-Handed Axes (Orgrimmar) en daarna Swords (Undercity) met een **Troll Warrior van level 6** | GEMETEN (spelersreactie) | Reactie van averngreen onder de Wowhead-gids, ongeveer 25 nov 2026 ("17 days ago") |
| Warcraft Tavern zegt ook: vanaf level 1 | GEMETEN (tekst in gids) | Warcraft Tavern Forever-gids (geen datum) |
| De Wowhead-gids zegt "trained at level 10". Dat klopt niet voor Forever | AFGELEID (tegengesproken door DB2, onze SV en averngreen) | Wowhead 19 nov 2026 |
| Level 1 zelf is door niemand in het spel getest. Laagste meting: level 6 (speler), level 9 (wij) | GEMETEN (wat er wel is) / AFGELEID (dat 1 ook werkt) | Hierboven |
| Grens = level x 5, dus 300 op level 60; op level 1 is de grens 5 | GEMETEN (in gids, niet in het spel) | Wowhead Forever-gids, 19 nov 2026 |
| PvP: "your weapon skill will always be considered to be your level times 5". Maar dezelfde gids zegt ook dat wapenvaardigheid in battlegrounds je raakkans niet beinvloedt, en bij world PvP en duels wel. De gids spreekt zichzelf dus half tegen | GEMETEN (tekst in gids, niet in het spel) | Wowhead Forever-gids, 19 nov 2026 |
| Een nieuw geleerde vaardigheid begint op 1 | AFGELEID (staat zo in MH, `ForeverWeapons.lua` r.297-299, met de Wowhead-gids als bron; die gids zegt dit niet letterlijk) | Niet gemeten in Forever |
| Druids kunnen in Forever Polearms leren (in Classic niet) | GEMETEN (gids) en GEMETEN (DB2 rij 2483) | Wowhead 19 nov 2026; DB2 71346 |

---

## Vraag 3: kan MH de prijs zelf in het spel lezen?

**Antwoord:** ja, dat kan waarschijnlijk. Maar MH doet het nu niet voor wapenmeesters.

| Bewering | Soort | Bron |
| --- | --- | --- |
| De prijs die MH toont komt uit de code: `DEFAULT_COST = 1000` (10 silver) en `cost = 10000` (1 gold) voor Polearms | GEMETEN | `Modules/ForeverWeapons.lua` r.36 en r.45 |
| Die prijs wordt getoond in de wapenmeester-zinnen | GEMETEN | `ForeverWeapons.lua` r.850-857 (`FWEAP_SUB_LEVEL_FMT`, `FWEAP_SUB_LEARN_FMT`) en r.940-947 (`FOV_FIND_WEAP_LEARN_FMT`) |
| Er is geen prijstabel voor wapenmeesters. `ForeverTrainerData.lua` (veld `c` = prijs in koper) gaat alleen over class-trainers (bron: What's Training?, Camelot-data, commit 0654674ef735, gemaakt 7 nov 2026) | GEMETEN | `ForeverTrainerData.lua` r.4-13. Grep op de wapen-spell-ids (196-202, 227, 1180, 15590, 264, 266, 2567, 5011) gaf niets; positieve controle in dezelfde zoekopdracht: Dual Wield 674 wel, 3 keer (r.253, 885, 1331) |
| Woo Ping (11867) staat alleen in `ForeverWeapons.lua` | GEMETEN | Grep in `Modules/`, 12 dec 2026 |
| DB2 heeft geen prijzen ("DB2 has structure and ids, not server-side facts") | GEMETEN | `run gamedata help`, 12 dec 2026 |
| `GetTrainerServiceCost(i)` wordt al aangeroepen in MH: in `ForeverTrainAll.lua` r.86-92 (geeft prijs en punten) en in `ForeverPet.lua` r.448-449 (punten) | GEMETEN | Grep in `Modules/`: alleen deze 2 bestanden |
| Of die functie in Forever bij een wapenmeester het goede getal geeft, is niet gemeten. `ForeverTrainAll.lua` r.9 zegt zelf "not yet measured by us" | GEMETEN (de zin) / niet gemeten (de functie) | `ForeverTrainAll.lua` r.9 |
| De meting bij een wapenmeester (`RecordTrainer`) bewaart naam, toestand en een tweede getal, maar **geen prijs** | GEMETEN | `ForeverWeapons.lua` r.987-1013; SV-regels zoals `"Two-Handed Axes = available/132395"` |
| Dat tweede getal (132395, 135493 ...) lijkt een icoon-nummer, geen prijs | AFGELEID (de getallen zijn per wapen gelijk bij verschillende trainers) | SV, 1 tot 9 dec 2026 |

**Advies om het te meten (voor de bouwchat):**
1. Laat `RecordTrainer` (`ForeverWeapons.lua` r.995-1000) per rij ook `GetTrainerServiceCost(i)` opslaan, met `pcall`, net
   zoals `ForeverTrainAll.lua` r.86-92 al doet. Eventueel ook het levelvereiste per rij (`ForeverTrainer.lua` vangt
   `GetTrainerServiceLevelReq` al op bij `TRAINER_SHOW`, rond r.1852-1896; dat stuk heb ik niet helemaal gelezen).
2. Laat `/mh weapons check` (r.1018-1044) die prijs ook tonen.
3. Rob opent een wapenmeester, typt `/reload`, en wij lezen `foreverWeaponSeen` in de SV.
4. Voor de korting: meet met een character dat Honored is met die stad, en met een dat dat niet is. Sla dan ook de
   reputatiestand op, als de client die aan een addon geeft (niet nagekeken welke functie dat in Forever is).

---

## Extra: hoe MH de regel "nieuwe wapenvaardigheden" bouwt (file:line)

**1. Waar de lijst vandaan komt** (`Modules/ForeverWeapons.lua`):
- r.29-44 `WEAPONS`: 14 wapens, elk met spell-id, sleutel (`mace`, `sword2`, `polearm` ...), class-bits, en voor
  Polearms `level = 20, cost = 10000`. De class-bits komen uit DB2 `SkillRaceClassInfo` (r.13, r.27-28).
- r.49-67 `TRAINERS`: 8 wapenmeesters met kant (A/H), plek en `teaches` (welke spell-ids hij leert). Volgens r.11-12 is
  "wie leert wat" AFGELEID (gidsen en Classic-data). Sayoc zonder Staves (r.58).
- r.200-208 `MyWeapons()`: de wapens die jouw class mag leren, met "ken je het al?" via `IsPlayerSpell`/`IsSpellKnown`
  (r.95-105).
- r.212-225 `ns.ForeverWeaponsLearnable()`: wapens die je nog niet kent, waarvoor je level hoog genoeg is
  (`lvl >= (e.w.level or 1)`, dus alleen Polearms heeft een grens), en die een trainer van jouw kant leert. Geeft een
  lijst met sleutels terug.
- r.228-230 `ns.ForeverWeaponsLearnableCount()`: hetzelfde, alleen het aantal.

**2. Hoe MH bepaalt wat "past" bij je richting** (`Modules/ForeverDirection.lua`):
- r.229-230: per richting (band 1-3) zegt de tabel `GUIDE` welke wapen-sleutels passen (`fit`). Bron: spelersgidsen
  (Warcraft Tavern, Icy Veins; zie r.170-173).
- r.232-265 voorbeelden: Warrior richting 1 (r.234) = tweehanders (`mace2`, `axe2`, `sword2`, `polearm`); Hunter
  (r.247-253) = afstandswapens, en richting 3 (Survival) bijna alles behalve maces.
- r.331-339 `ns.ForeverDirectionWeaponFit()`: geeft band, naam van de richting, de `fit`-tabel en het schild terug.
  Geen gekozen richting of geen regel voor je class = `nil`.

**3. De regel in "Doe dit nu"** (`Modules/ForeverDoNow.lua` r.617-638):
- r.619: haalt de lijst op met `ns.ForeverWeaponsLearnable()`.
- r.621: één wapen = `FDONOW_WEAP_ONE`, meer = `FDONOW_WEAP_MANY_FMT` met het aantal.
- r.622-634: is er een richting met een `fit`-tabel, dan telt MH hoeveel sleutels uit de lijst in `fit` staan, en
  plakt `FDONOW_WEAP_FIT_FMT` (naam richting, aantal) erachter.
- r.635-637: de zin gaat in `out.now`, krijgt het item `"weapons"`, en `out.actions.weapons = true` (de knop).

**4. De regel op de startpagina** (`Modules/HomeDashboard.lua` r.283-290):
- r.284: `ns.ForeverWeaponsLearnableCount()`.
- r.288: dezelfde zinnen `FDONOW_WEAP_ONE` / `FDONOW_WEAP_MANY_FMT`, maar zonder het richting-stuk.
- r.289: knop `FWEAP_TITLE` die `ns.ShowForeverWeapons` opent.

**5. Teksten:** `Locales/enUS.lua` r.9272-9274 en `Locales/nlNL.lua` r.6718-6720 (de drie `FDONOW_WEAP_*`-sleutels).
De prijs staat **niet** in deze regel; die staat alleen in het wapenmeester-venster (zie vraag 3).

---

## Zwakke plekken in de code (voor de bouwchat, niets veranderd)

1. `ForeverWeapons.lua` r.287-288: "Shared facts (DB2 SkillRaceClassInfo 71091, GEMETEN): any weapon skill from level 1
   (10 silver), Polearms from 20 (1 gold)". Het level is GEMETEN in DB2. De prijs niet: DB2 heeft geen prijzen. De
   prijs hoort bij "gidsen + spelersreactie", niet bij GEMETEN.
2. `ForeverWeapons.lua` r.14: "Polearms 1 gold from level 20 (client MinLevel + a player report)". Dat klopt: het level
   uit de client, de prijs uit een spelersreactie.
3. MH toont spelers één vaste prijs (r.850 en r.940). Met reputatiekorting kan het in het spel iets minder zijn (bv.
   9 silver). Dat is niet erg, maar de tekst kan "ongeveer" of "10 silver (minder met reputatie)" zeggen, of de
   gemeten prijs gebruiken zodra die er is.

## Bijvangst (buiten de vraag)

- Een Hunter van level 12 zag bij Sayoc (5 dec 2026, filter alleen "available") Bows, Fist Weapons, Thrown en Two-Handed
  Axes. Geen Staves (past bij r.58) en geen Daggers. MH zegt dat Sayoc Daggers leert (r.59-60). Dat kan betekenen dat
  Sayoc geen Daggers leert, of dat deze Hunter Daggers al kende. Niet zeker: AFGELEID.
- Een Warrior van level 9 zag Staves bij Hanashi (2 dec 2026). Dat past bij MH (r.61-62). GEMETEN.

## Wat ik niet kon meten

- De echte prijs in het spel. Er is geen schermafdruk en geen SV-regel met een prijs.
- Hoeveel korting elke reputatiestand geeft.
- Of je op level 1 al kunt leren (laagste meting: level 6).
- Of een nieuwe vaardigheid op 1 begint.

## Bronnen

| Bron | Datum | Wat |
| --- | --- | --- |
| Wowhead, "Weapon Trainer & Skill Guide" (Serenal), https://www.wowhead.com/forever/guide/classes/weapon-trainer-skill-locations | bijgewerkt 19 nov 2026, gelezen 12 dec 2026 | 10s / 1g, "level 10", grens level x 5, trainerlijst |
| Reacties onder die gids: MirethBale (ca. 17 nov), averngreen (ca. 25 nov) | relatief op de pagina ("25 / 17 days ago") | level 20 + 1 gold Polearms; level 6 Warrior leerde wel |
| Fextralife WoW Forever wiki, https://wowforever.wiki.fextralife.com/Weapon_Masters | laatst bewerkt 11 dec 2026, gelezen 12 dec 2026 | kortingszin, 9s en 11s11c, deels kapotte pagina |
| Warcraft Tavern, Forever-gids wapenvaardigheden | geen datum | level 1, 10s, Polearms 20 / 1g, "faction discounts apply" |
| elitegrindlab | 6 dec 2026 (build 71309) | reputatie geeft korting |
| forevermastery.com | 1 nov, bijgewerkt 4 nov 2026 | Classic-data; forumpost speler 25 okt 2026 "10 silver at level 10" |
| thewowdb (vmangos-data), conquestcapped, rankedboost, stillsixty, loreforeverwow | 10 dec, 12 nov, 12 nov, 9 nov, 27 okt 2026 | allemaal 10s / Polearms 1g op 20, meest Classic-data |
| wago DB2 `SkillLine`, `SkillRaceClassInfo`, Forever 1.60.1.71346 | opgevraagd 12 dec 2026 | MinLevel per wapenskill |
| Forever-SV, `foreverWeaponSeen` (`_forever_\WTF\...\MidnightHelper.lua` r.60061-60119) | 10 nov tot 9 dec 2026 | wat 5 wapenmeesters lieten zien, zonder prijs |
| MH-code: `ForeverWeapons.lua`, `ForeverTrainAll.lua`, `ForeverPet.lua`, `ForeverTrainerData.lua`, `ForeverDoNow.lua`, `HomeDashboard.lua`, `ForeverDirection.lua` | gelezen 12 dec 2026 | regelnummers hierboven |
