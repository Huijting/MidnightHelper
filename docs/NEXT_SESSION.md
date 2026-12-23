# Midnight Helper — waar we staan

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — infobalk klikbaar, twee schakelaars op de goede plek, kratten in twee groepen GEBOUWD, wacht op Robs blik
Klus 16 van Sparring 21-12. Alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- **Infobalk** (`InfoBar.lua`, beide spellen): level opent je karakter, tasvakjes openen je tas, gear in Forever = de pijl naar de
  dichtstbijzijnde reparateur (`ns.ForeverRepairGoNearest`). Goud, coördinaten, fps en ping doen niets.
- Level en tas gaan NIET via onze eigen code (`ToggleCharacter`/`OpenAllBags` geven taint, 25 nov). Over dat deel ligt een
  onzichtbare secure knop (naast UIParent, weg in een gevecht) die op de eigen knop van het spel klikt: `CharacterMicroButton` en
  `MainMenuBarBackpackButton`. Bestaat die knop niet, dan noemt de tooltip de toets. Plaatsen gebeurt alleen buiten een gevecht.
- Midnight: MH kent daar geen reparateurs. Een klik op gear doet dus niets, en de tooltip zegt dat.
- Losse tassen: een klik opent alleen de rugzak, Shift+klik alles (zo doet de knop van het spel het).
- **Schakelaars**: infobalk staat nu ook op de pagina achter het tandwiel, kaart "Buttons & bars". `mh_quickBar` verhuisde in
  `/mh settings` naar On-screen buttons. De oude kaart heet nu "Minimap & auction house" (Forever: "Minimap").
- **Kratten** (`ForeverCrates.lua`): twee groepen met een eigen kop en een eigen telling: kratten die je hebt en nu kunt vullen, en
  kratten waarvoor je alleen de spullen hebt. Ook in `/mh crates`. De afgekapte zin "you do not have this crate yet" is weg.
- GEMETEN in Blizzards broncode: wat die twee knoppen doen. GEMETEN buiten het spel (nagemaakte vensters, beide spellen, 9
  talen): elk deel, slepen, Shift+scroll, rechtsklik, geen klik in een gevecht, breedte van de kratten-teksten.
- AFGELEID: dat deze weg geen taint geeft. NIET gemeten: niets in het spel gezien. Vertalingen zijn van ons.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: paneel "What to press" op Twinmap + drie foutjes GEBOUWD, wacht op Robs blik
Klus 15 van Sparring 21-12. Alleen Forever, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- **Twinmap-paneel** (`ForeverTwinmap.lua`, tweede `Panel`, sleutel `press`). De inhoud komt uit `ns.ForeverOrderInfo()` in
  `ForeverHowToPlay.lua`. Die gebruikt dezelfde `OrderData` als ons eigen paneel, dus er is geen tweede kopie van de logica.
  Het werkt ook als ons eigen paneel uit staat.
- Twinmap staat stil in een gevecht. Daarom: bij Keep on de HELE lijst (niet "wat je nu mist"), en de rol staat boven de volgorde.
- Verversen: `ns.ForeverOrderPanelRefresh` zet alleen een vlag; de tik van 1 seconde kijkt dan, en verder elke 5 seconden
  (toetsen hebben geen eigen seintje). Alleen als het paneel open staat en je niet vecht. Twinmap hoort het pas als er iets anders is.
- `/mh twinmap` toont het paneel, de rol met de reden, en waarom het leeg is. De feed "Do this now" is NIET aangeraakt (Rob wil hem groot).
- Weggelaten: de lange uitleg die bij ons alleen in een tooltip staat.
- **Trainer** (`ForeverTrainer.lua`): 34 spells waarvan rang 1 een talent is (Insect Swarm, Pyroblast, Mortal Strike…) staan in
  `TALENT_FIRST`. Hun hogere rangen krijgen bij het laden vanzelf `tal`. Heb je het talent niet, dan zie je ze nergens meer.
  Ook nieuw: wacht rang 3 op rang 2 die zelf al wacht, dan staat er één regel in plaats van twee.
- **Find-pagina** (`ForeverOverview.lua`): de twee knoppen delen de ruimte naar de lengte van hun tekst.
- **3D-plaatje** (`ns.ForeverStyle.Beside`, voor de Boss guide én de rares): zoekt een plek die "Do this now" en What to press
  niet bedekt. Is nergens plek, dan kiest hij de plek die het minst bedekt.
- GEMETEN buiten het spel, echte modules: paneel 6600 schermen per taal (9 classes, 60 levels, 2 lay-outs, alle rollen) in 8
  talen, 0 fouten tegen de grenzen van Twinmap, nooit leeg. Trainer: 0 regels "X: first X" zonder reden (eerst tientallen).
  Talenten: DB2 TraitDefinition, build 1.60.1.71619. Knop Engels: letter 10, niet meer afgekapt; andere talen 10-13.
- AFGELEID: Twinmap krijgt van elke spell het nummer. Of de app er een plaatje bij tekent, staat niet in zijn uitleg. Een rij heeft
  geen eigen veld voor een plaatje. Rob moet kijken.
- NIET gemeten: niets in het spel of in de Twinmap-app gezien.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: Stille hulpjes in de stijl van het instellingenvenster GEBOUWD, wacht op Robs blik
Klus 14 van Sparring 21-12. Alleen Forever (het venster `/mh settings` zelf hoort er in beide spellen hetzelfde uit te zien).
Alleen op main. Geen nieuwe bestanden, geen nieuwe teksten: `/reload` is genoeg.
- `SettingsWindow.lua` geeft zijn bouwstenen nu door als `ns.SettingsKit` (`NewView`, `LayoutCards`, `PaintInfo`, `ShowRow`…).
  Er is geen tweede kopie: het instellingenvenster en Stille hulpjes tekenen met dezelfde code.
- `ForeverOverview.lua`: `BuildQuietPage` heeft groepen met een plaatje, kaarten in twee kolommen, schuifjes en een uitlegbalk.
  `QUIET` blijft de bron. `QUIET_GROUPS` zegt alleen wáár een rij staat; een rij die daar niet in staat, landt vanzelf op de
  laatste kaart van de groep van zijn kop. Een nieuwe schakelaar hoef je dus alleen in `QUIET` te zetten.
- Gelijklopen: `ns.SettingChangedByName` (overzicht → instellingen) en `ns.ForeverSwitchesChanged` (andersom).
  Ook "zet dit uit" (`SwitchOffMenu.lua`) roept de eerste aan.
- Anders dan eerst: de twee keuzes (upgrade oppakken, grootte van de pijl) waren een knop die je doorklikte. Nu is het een
  menu met alle waarden. Zelfde waarden, zelfde opslag. De tekst `FOV_TIP_CYCLE` wordt niet meer gebruikt; hij staat nog in de packs.
- GEMETEN (proef buiten het spel met de echte lettertypes, 9 talen × 2 lay-outs, elk ruim 1150 controles, alles goed): 77
  schakelaars + 2 keuzes + 4 knoppen = 83; 82 op kaarten + de resetknop. Zelfde functies en waarden als de oude pagina. Zoeken
  springt, licht op en zet de rij in beeld. 24 schakelaars staan in beide vensters en volgen elkaar. Geen tekst over elkaar.
- GEMETEN: het instellingenvenster houdt 110 instellingen (Midnight) en 58 (Forever). In Midnight is `SETWIN_OPEN_TIP` in
  de/fr/es/pt/ru nog Engels; die tekst is niet aangeraakt en wordt alleen in Forever gebruikt.
- AFGELEID: dat het er in het spel net zo uitziet. NIET gemeten: niets in het spel gezien, ook niet tijdens een gevecht.
- Niet gebouwd: de pagina's Tools, Alle commando's en Wat is wat zien er nog uit zoals eerst (voorstel aan Sparring).

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves: geen verhaal van gisteren meer, Tal'aman is geen Atal'Aman HERSTELD, wacht op Robs blik
Klus 13 van Sparring 21-12. Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg. **Verandert Engels.**
- `DelveBossShowcase.lua`, `GetStoryDayKey`: de dag van een verhaal is nu het uur van de volgende dagelijkse reset
  (`C_DateAndTime.GetSecondsUntilDailyReset` + `GetServerTime`), niet meer de datum van de pc. `poiStoryCache` (kende geen dag) is
  weg. Na de reset is het verhaal "nog niet bekend" tot de kaart het nieuwe geeft. Geeft de client geen bruikbare tijd: ook "niet
  bekend". Een run die over de reset heen loopt, houdt zijn eigen verhaal. Verhalen die al bewaard waren met een datum tellen
  één keer niet mee; ze worden niet gewist.
- **AFGELEID: dat het verhaal op de dagelijkse reset wisselt.** Bronnen (wiki, Blizzard, DailyDelve) zeggen alleen "elke dag";
  Robs SavedVariables hebben er geen bewijs voor (166 runs, 1 met een verhaal). De testlijst heeft een punt dat dit meet.
- `DelveTipsData.lua`, `namesMatch`: een deel van een naam telt alleen nog als het hele woorden zijn (`containsWords`).
- GEMETEN (proef buiten het spel, 12.1.7.71586, 8 talen): van alle plaatsnamen verandert alleen Tal'aman. Echte delve-plekken
  44 van 44, verhalen 630 van 630. Dag-proef: om 01:00 blijft het verhaal staan, na de reset niet meer (oud: wel).
- NIET gemeten: niets in het spel gezien.
- Gezien, niet veranderd: The Arcway (oude dungeon in Suramar) en heel Eversong Woods tellen in het Engels als The Darkway, door
  de `zoneAliases` "Arcway" en "Eversong". Dat was al zo.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — doodskaart: lava, verdrinken en vallen in de taal van de speler GEBOUWD, wacht op Robs blik
Klus 12 van Sparring 21-12, deel 2 (punt C, eigen commit). Alleen Midnight, alleen op main. `/reload` is genoeg.
- `Retrospective.lua`, `EnvironmentName`: de client geeft een vaste code (Falling, Drowning, Fatigue, Fire, Lava, Slime). Het woord
  komt nu uit `ACTION_ENVIRONMENTAL_DAMAGE_<CODE>`. Onbekende code: MH toont de code zelf. De val-regel vergelijkt nog met de code.
- GEMETEN (proef buiten het spel, GlobalStrings 12.1.7.71586): Engels oud = nieuw (23 van 23 regels). In de zeven andere talen
  staat het eigen woord er, en een val geeft overal de val-tekst.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- De reeks "vaste Engelse speltekst" (klus 10 tot en met 12) is hiermee klaar.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves: twee verhalen, "Bountiful Delve" en dubbele plaatsnamen HERSTELD, wacht op Robs blik
Klus 12 van Sparring 21-12, deel 1 (punten A, B, D). Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- A, **verandert Engels** (`DelveStoryData.lua`): de kaart schrijft "Basalisk Blitz" en "Why Did it Have to Be Snakes?". Beide
  spellingen geven nu het verhaal, de baas en de tip. De speler ziet de spelling van de client.
- B, **verandert Engels** (`DelveBossShowcase.lua`): "Bountiful Delve" is de omschrijving van het kaartpunt zelf. GEMETEN in
  AreaPOI: 41 delve-punten, en die zeggen alleen "Delve", "Bountiful Delve" of niets. Er is geen vaste clienttekst (GlobalString)
  voor, dus de woorden per taal staan in `GENERIC_STORY_NAMES`. Een al bewaarde verkeerde naam wordt bij het lezen
  overgeslagen (`GetPersistedDelveStory`), niet gewist.
- D (`DelveTipsData.lua`): buiten het Engels moet de naam nu precies gelijk zijn (op een lidwoord na). Dat is niet genoeg: in het
  Spaans heten Circle of Glory (Skyhold) en The Ring of Glory letterlijk hetzelfde. Daarom tellen zes oude gebieden niet mee, op
  instance-id (`LOOKALIKE_INSTANCES`). GEMETEN in alle 8 talen: frFR The Umbral Locus, esES Circle of Glory en ruRU Raven's Glory,
  meer zijn er niet.
- GEMETEN (proef buiten het spel, 12.1.7.71586): Engels oud = nieuw, behalve A en B. Echte delve-plekken 44 van 44 in elke taal.
  Verhalen 630 van 630.
- AFGELEID: dat `GetInstanceInfo` in de open wereld het id van het continent geeft. NIET gemeten: niets in het spel gezien.
- Het verhaal van gisteren en "Tal'aman" (Zuldazar) als Atal'Aman: hersteld in klus 13, zie hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves in andere talen: verhaal, plek en kamers herkend GEBOUWD, wacht op Robs blik
Klus 11 van Sparring 21-12, deel 2 (eigen commit). Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- `DelveBossShowcase.lua`: MH leest "Story Variant: ..." op de kaart nu in elke taal (`STORY_LABELS_LOCAL`). Een losse tekst
  (een queststap als "Sprecht mit Valeera") telt buiten het Engels alleen als verhaal als we de naam kennen.
- `DelveStoryData.lua`: 17 verhalen heten op de kaart anders dan in het gesprek; die namen staan in
  `DELVE_STORY_MAP_NAMES_LOCAL`. Nieuw verhaal in het spel: ook daar kijken.
- `DelveTipsData.lua`: de delve waar je staat werd buiten het Engels bijna nooit herkend (alleen het Labyrinth), want er werd
  met de Engelse naam vergeleken. Nu ook met de naam uit ons taalpakket. De plek moet de hele delvenaam bevatten: andersom
  werd Frans Torghast ("Tourment") een delve.
- `DelveChestData.lua`: kamers van het Labyrinth via AreaTable-id (`ROOM_AREA`). De Flooded Chamber staat niet in AreaTable en
  blijft dus Engels.
- GEMETEN (proef buiten het spel, clientteksten 12.1.7.71586): Engels oud = nieuw. Andere talen: verhaalregels 0 → 630 van 630
  (45 regels bij 14 delves), delve-plekken 4 tot 8 → 44 van 44, kamers 0 → 9 van 9.
- De Franse plek "Enclave Ombreuse" (The Umbral Locus) telde nog mee: hersteld in klus 12, zie hierboven.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client. Dat `C_Map.GetAreaInfo` daar dezelfde naam geeft als de
  minimap is AFGELEID.
- De voorstellen van hier ("Basalisk Blitz", "Why Did it Have to Be Snakes?" en "Bountiful Delve" als verhaal) zijn gebouwd in
  klus 12, zie hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — vaste Engelse speltekst: tierset, cosmetics, Dundun, vault GEBOUWD, wacht op Robs blik
Klus 11 van Sparring 21-12, deel 1. Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- `TierSet.lua`: de bonusregel gaat nu ook via `ITEM_SET_BONUS` en `ITEM_SET_BONUS_GRAY` van de client. Beide zijn nodig: fr
  schrijft "Complet : %s" als je hem hebt en "(%d) Ensemble : %s" als je hem niet hebt. Engels en Duits zeggen allebei "Set:".
- `Openables.lua` (beide spellen): **dit verandert Engels, bewust.** Een cosmetic die je al hebt, wordt niet meer aangeboden. De
  oude regel zocht "have collected this appearance"; de client schrijft "You've collected this appearance".
- `Profession.lua`: alleen Russisch was fout ("Фрагмент Дандана"); de andere zeven talen zeggen "Dundun".
- `VaultAdvisor.lua`: de track "Adventurer" per taal, alleen in een regel met een rang ("3/8"). En een item dat je niet kunt
  dragen telt buiten het Engels als token via zijn slotnaam (`INVTYPE_NON_EQUIP_IGNORE`). Dat laatste is AFGELEID: dat de
  client die slotnaam bij een vault-token geeft, is niet in het spel gezien.
- Geen fout, niets veranderd: Retrospective "Falling" (GEMETEN: vaste code van de client, geen tekst), Delves 2403-2405
  (AFGELEID uit de code: het id gaat voor) en CraftShoppingList 1113 (GEMETEN: 4170 trainerteksten, 0 gemist in 8 talen).
- GEMETEN (proef buiten het spel met clientteksten, 12.1.7.71586 en 1.60.1.71619): Engels oud = nieuw, behalve de al
  verzamelde cosmetic (ook 21776 + 3116 gebruiksregels gelijk). Alle andere talen geven dezelfde uitkomst als Engels.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- Het voorstel voor de doodskaart (Lava, Drowning in de taal van de speler) is gebouwd in klus 12, zie bovenaan.

## ▶▶▶ 23 dec (Bouwchat 23-12) — vaste Engelse speltekst: Openables, "Discovery" en rollen in de bank GEBOUWD, wacht op Robs blik
Klus 10 van Sparring 21-12. Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- `Openables.lua` (beide spellen): buiten het Engels herkende hij bijna alleen "rechtsklik om te openen". Nu ook crest-zakjes,
  leerboeken, studie-items en cosmetics. Eerst de GlobalStrings van de client (`ITEM_SPELL_TRIGGER_ONUSE`,
  `ITEM_COSMETIC_LEARN`, "al verzameld"); voor de rest woorden per taal in `USE_WORDS`, GEMETEN in Spell en ItemSparse.
- GEMETEN (proef buiten het spel, DB2 12.1.7.71586 en 1.60.1.71619): Engels oud en nieuw gelijk (56240 + 7992 teksten).
  Van wat Engels vindt (Midnight ~9877, Forever ~2300) vindt elke andere taal nu 99% of meer; dat was 0 tot 2.
- Bekende resten: artefactboeken en "Collect 100 Dragon Isles Supplies" in enkele talen; in ru worden een paar items te
  veel "openbaar" genoemd (spell 134923, 370384). In Forever fr/ru tellen meer spreukboeken als leerbaar dan in het Engels.
- `/mh open` zegt nu ook in welke taal hij de teksten leest.
- `CraftShoppingList.lua`: "Discovery" gaat via `BATTLE_PET_SOURCE_11` van de client (ru ook "Открытие"). Van 1175
  bronteksten mist hij er 0 (es/esMX/pt/it) of 10 (de/fr/ru: de treatises).
- `RaidShoppingList.lua`: rollen, kits en gems in de bank tellen mee, met "+N op de bank". Dit verandert Engels ook (bewust).
  Proef: 9 gear-regels in 8 talen goed.
- `lint_addon.py` [36], zacht: tooltiptekst vergeleken met een vast Engels woord. Bekende plekken staan in
  `_ENGLISH_TIP_KNOWN`; repareer je er een, haal hem daar weg.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- Nog open: DelveHistory (reserve via de tracker), OmniumFolio (laatste reserve), ForeverWinterVeil (questtitel; datum vangt
  op). De andere voorstellen van hier zijn afgehandeld: zie de twee blokken van klus 11 hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12) — boodschappenlijst: itemnamen in de taal van de speler HERSTELD (alleen Midnight), wacht op Robs blik
Vondst van de site-chat, via Sparring 21-12 (klus 9). Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- Fout: enchantrollen, armor kits en gems stonden in "Klaar voor de raid?" met hun Engelse naam. MH zocht er ook mee in het
  auction house, gaf hem aan Auctionator en telde er de rollen in tas en post mee. Ook de kopieerbalk op de pagina Enchants.
  GEMETEN (proef buiten het spel, echte clientnamen): in 7 andere talen vond de oude lijst 0 van 648 gear-regels.
- Nu: item-id's. `GearEnchantCheck.lua` zoekt bij een rol de item-id's van beide kwaliteiten op in `ns.MH_ENCHANT_IDS` en
  vraagt de naam aan de client (`EntryName`). Laadt die nog, dan staat er "…"; de lijst vult zich vanzelf. Tellen gaat op id
  (`GearCounts` in `RaidShoppingList.lua`).
- Eten: "Hearty" werd alleen in het Engels weggelaten bij het zoeken. Nu zoekt MH in elke taal het gewone gerecht op id
  (`HEARTY_PLAIN`, 9 gerechten). Komt er een nieuw Hearty-gerecht bij, zet het dan ook daar.
- GEMETEN (wago DB2 12.1.7.71586): alle 42 adviesnamen horen bij onze id's, beide kwaliteiten heten in elke taal gelijk, en geen
  ander item heeft de naam van een rol. Proef: 648 van 648 gevonden in alle 8 talen; Engels oud en nieuw gelijk (2424 regels:
  tekst, zoeknaam, Auctionator, tas, post).
- Diagnose: `/mh enchants names` toont per regel de naam, de item-id's, het aantal in je tas en de Engelse naam.
- Nagelopen en in orde: ConsumablesPanel, GuideConsumables, CraftShoppingList en de Forever-modules halen itemnamen al op id op.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client, en geen echte zoekopdracht in een auction house.
- De drie open punten van hier (Openables, "Discovery", rollen in de bank) zijn gebouwd: zie het blok hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12) — Gear check: enchantnaam in de taal van de speler HERSTELD (beide spellen), wacht op Robs blik
Vondst van de site-chat, via Sparring 21-12 (klus 8). Alleen op main; geen release. Nieuw bestand `EnchantName.lua` in beide
toc's: het spel moet HERSTART worden.
- Fout 1 (Midnight, alle talen behalve Engels): `GearEnchantCheck.lua` las `ENCHANTED_TOOLTIP`. Die staat niet in de
  GlobalStrings van de client (GEMETEN, wago DB2 12.1.7.71586); alleen `ENCHANTED_TOOLTIP_LINE`. MH zocht dus overal naar het
  Engelse "Enchanted:". Gevolg (AFGELEID, nagespeeld in de proef): de Gear-check toonde de Engelse naam en de pagina
  Enchants geen naam. Een Portugese speler zag dus "Arcane Mastery", niet "Arma".
- Fout 2 (beide spellen): "houd wat na de laatste ' - ' staat" klopt alleen in en, de en it. ptBR zet het slot achteraan
  (Midnight zou na fout 1 "Arma" tonen; in Forever kon het wel echt: "Braçadeiras"). fr, es, esMX en ru gebruiken een lang streepje,
  dubbele punt of haakjes: daar bleef de hele lange naam staan. Nu één functie `ns.EnchantShortName`, per clienttaal.
- De kleur (groen/oranje/geel) had er geen last van: die vergelijkt op enchant-id, niet op de clientnaam. Forever geeft geen
  advies per enchant, dus daar is geen kleur-oordeel.
- GEMETEN (proef buiten het spel, echte clientnamen): Midnight 86 enchants in 8 talen, Forever 180 in 7: overal alleen de naam.
  De echte Gear-check met 88 enchants: in elke taal dezelfde kleuren als in het Engels. Namen die geen enchant van dit soort
  zijn (runes, armor kits) blijven heel.
- NIET gemeten: niets in het spel gezien, en geen niet-Engelse client; dat de tooltipregel daar precies
  ENCHANTED_TOOLTIP_LINE volgt is AFGELEID (in de Engelse client wel gezien, 10 okt).

## ▶▶▶ 23 dec (Bouwchat 23-12) — baastips Gnomeregan, Razorfen Kraul en Scarlet Monastery verbeterd (alleen Forever), wacht op Robs blik
18 regels herschreven, 5 nieuw (FDG_GNOMER_5_D4, RFK_3_D3, RFK_8_D3, RFK_8_D4, SM_11_D4), in alle talen. Feiten van Sparring 21-12:
twee onafhankelijke rondes (maxdps-kill-logs, DB2 1.60.1.71619, Method e.a.); de bouwchat heeft ze niet opnieuw onderzocht.
Per baas staat de reden in `ForeverDungeonGuideData.lua`. Alleen op main; `/reload` is genoeg.
- Geen kill-logs voor Blind Hunter, Fallen Champion en Ironspine. RFK_8_D3 komt alleen uit gidsen; SM_3_RT is afgeleid.
- Namen van mobs en de quest per taal GEMETEN (Wowhead Forever-tooltips); vertalingen van ons (mh-writer).
- ✅ Nagekeken door Sparring 21-12 (en + nl): goed. FDG_RFK_4_T daarna herschreven in alle talen: de spin (DB2 8259) reikt
  30 yards, dus "blijf uit melee" hielp niet. Vertalingen van de bouwchat. FDG_SM_7_RT en FDG_RFK_6_RH blijven (Sparring):
  de eerste gaat over vóór zijn schild; bij de tweede ging het verschil over interrupten van Renew, niet over Magic.
- ✂️ Dit bestand is daarna gesplitst: het blok van 15 dec staat nu bovenaan in `NEXT_SESSION_ARCHIVE.md`.

## ▶▶▶ 23 dec (Bouwchat 23-12) — kratten: Merchant's Favor per krat + "wat kun je nu vullen" GEBOUWD (alleen Forever), wacht op Robs test
Idee 2 uit Gulli_by (Robs ja van 28 nov, IDEEEN; alleen het idee, Gulli is GPLv3). Alleen op main; geen release, tag of
upload. Geen nieuwe bestanden: `/reload` is genoeg (de dungeon-ingang hieronder vraagt nog wel een herstart).
- `ForeverCrates.lua`: de tooltip van een krat en van een Sealed crate zegt hoeveel Favor hij geeft, en per bundel hoeveel er in
  de bank ligt. Het venster bij een nieuwe Sealed crate noemt de Favor ook.
- Pagina Vinden → In de stad → Kratten inleveren: onder de handelaar de kratten die je kunt vullen, voor jouw level, de meeste
  Favor eerst. Geen prijzen. `ns.ForeverCrateReadyRows()`. Sinds klus 16 in twee groepen: zie bovenaan.
- Bank: MH bewaart per character een foto zolang de bank open is (`foreverCrates.banks`), met de datum erbij in de lijst.
- Favor-waarden: 5/10/15/20 (gewone spullen) en 10/20/30/40 (gemaakte), uit AllTheThings (MIT, vaste commit 3329f27, in
  `tools/forever_crates.py` en THIRD_PARTY A7). GEMETEN op Wowheads questpagina's: dezelfde waarden. NIET in client-data:
  questbeloningen staan niet in DB2. Elite en blauwe Sealed crates: geen bron, dus "nog niet bekend".
- `/mh crates` zet per krat naast elkaar: onze waarde, wat de client zegt, en wat een inlevering je echt gaf
  (`foreverCrates.paid`, vanaf nu bijgehouden). Klopt er een niet: de client en de echte uitbetaling winnen.
- Wat is wat gecorrigeerd: Favor komt niet alleen uit kratten en het Shipping Label. You're Hired! (25) en Special Deliveries
  (30) geven het ook één keer. 25 GEMETEN op Wowhead; 30 uit AllTheThings en één gids. In de/fr/es/pt/ru staan die twee zonder
  naam: Wowhead heeft er nog geen vertaalde naam voor.
- GEMETEN (proef buiten het spel, echte data): lijst gelijk aan een tweede telling, bankfoto, ander character, sorteren,
  betaald-meting, 7 clienttalen met dezelfde %-tekens.
- NIET gemeten: niets in het spel gezien. Vooral: telt `GetItemCount(id, true)` de bank mee in Forever, en vuren
  BANKFRAME_OPENED/CLOSED daar.
- Teksten FCRATE_* en de twee Wat-is-wat-teksten: eigen vertalingen.

## ▶▶▶ 23 dec (Bouwchat 23-12) — quests over bij de dungeon-ingang + eigen dropteller per baas GEBOUWD (alleen Forever), wacht op Robs test
Idee 3 uit Gulli_by (Robs ja van 28 nov, IDEEEN; alleen het idee, Gulli is GPLv3). Alleen op main; geen release, tag of
upload. Twee nieuwe bestanden in `MidnightHelper_Camelot.toc`, dus het spel moet herstart worden.
- `ForeverDungeonEntrance.lua`: elke 4 s de afstand tot de ingangen uit `ns.FOREVER_DUNGEONS`. Binnen 80 yards (40 in een
  hoofdstad) één toast, 15 s; klik = de questlijst, bij meer dungeons op één plek de pagina Dungeons & group. Eén keer per
  bezoek (bezoek voorbij op 250 yards), en niet nog eens binnen 30 minuten. Niet in gevecht, dood of op een vlucht.
- Wat telt: `ns.ForeverDungeonQuestsLeft(key)` in `ForeverDungeonQuests.lua`: in je log en nog niet af, op te halen, of in de
  dungeon te krijgen. Niet: andere kant of class, klaar om in te leveren, later in een reeks.
- Level: onze data heeft geen questlevels. Met QuestieDB erbij leest MH `requiredLevel` live (`ns.ForeverQuestieMinLevel`)
  en telt te hoge quests niet mee; zonder QuestieDB staat er een grijze zin dat MH het niet kan zien.
- Eigen keuzes: een dungeon meer dan 2 levels te hoog, of een die je ontgroeid bent IN een hoofdstad (Ragefire, Stockade,
  Hall of Thanes: daar loop je steeds langs), telt alleen wat al in je log staat.
- `ForeverBossLoot.lua`: bij LOOT_OPENED per lijk één kill en per item één keer, in `ns.db.foreverBossLoot`. In de boss
  guide onder de baas: "Dropped in your kills (N): ...", plus één zin onderaan (telt vanaf nu, alleen je eigen lootvenster,
  geen dropkans). Een lijk met alleen geld telt ook als kill. Loot uit een kist telt niet: die hoort niet bij een baas.
- Schakelaar FDENT_SW in Stille hulpjes (Leveling), standaard aan; rechtsklik op de toast zet hem ook uit
  (`switchQuiet`, nieuw in `MidnightToast.lua`).
- Diagnose: `/mh dungeons entrance [test [KEY]]` en `/mh bosses loot` (noemt ook gewone mobs: zo zie je of het lezen werkt).
- GEMETEN (proef buiten het spel, echte data): alle regels hierboven; 64 tellingen dungeon x factie gelijk aan een tweede
  telling; teksten in 7 clienttalen aanwezig met dezelfde %-tekens.
- NIET gemeten: niets in het spel gezien. Vooral: geeft de kaart een plek binnen in een berg of grot (Blackrock, Wailing
  Caverns, Deadmines), kloppen 80/40 yards, en geeft Forever `GetLootSourceInfo`.
- Teksten FDENT_* / FBL_*: eigen vertalingen.

## ▶▶▶ 23 dec (Bouwchat 23-12) — trainer: geld voor je volgende bezoeken + sparen voor riding GEBOUWD (alleen Forever), wacht op Robs test
Robs eigen idee van 10 dec (IDEEEN); het "wanneer is nu" kwam van Sparring 21-12 op zijn *"Ik volg sowieso jouw advies, dus
ga voorlopig maar door en toon maar initiatief."* Alleen op main; geen release, tag of upload.
- `ForeverTrainer.lua`: `MoneyPlan(r)` rekent, `MoneyPlanRows(r)` maakt de regels, `ForeverTrainerPageData().plan` geeft ze door.
  `ForeverOverview.lua` `FillTrainerPage` tekent ze onder "Je kunt er nu N leren". Alleen op die pagina: het oude losse
  venster (alleen nog zonder overzicht) heeft het niet.
- De som loopt door: geld van nu, min wat je nu kunt leren, min elk bezoek tot en met die regel. Max 3 levels (`PLAN_VISITS`).
  Teleports/portals van een Mage en spells die eerst een quest nodig hebben tellen niet mee (zelfde regel als `now`).
- Vinkje "100 goud apart houden voor rijden": per character (`ns.db.foreverRideAside`), standaard UIT. Reden: bijna niemand
  heeft 100 goud vóór 40; aan zou elk bezoek "te weinig" zeggen en dan zie je niet meer of je spells te betalen zijn.
- Warlock en Paladin: geen spaarregel en geen vinkje, wel de zin dat hun eigen paard gratis is. Weg zodra je riding (33388 /
  33391) of dat paard kent.
- ⚠️ 100 goud (90 bij Honored) is niet door Blizzard bevestigd; de tekst zegt "ongeveer". Er wordt met 100 gerekend.
- `/mh trainer check` print het geld, het vinkje, waarom er wel of geen riding-regel is, en per level kosten en tekort.
- GEMETEN (proef buiten het spel, echte trainerdata): 9 classes x 60 levels zonder fout; de som klopt met een tweede telling.
- NIET gemeten: niets in het spel gezien, dus ook niet of de lange regels op de pagina passen (2 regels per rij).
- Teksten FTRAIN_PLAN_* / FTRAIN_RIDE_* in 7 talen + 1 regel esMX: eigen vertalingen; geen Italiaans (geen Forever-client).

## ▶▶▶ 23 dec (Bouwchat 23-12) — twaalf zinnen in de Forever-bazengids hersteld, in alle talen
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* Alleen op main;
geen release of tag. `/reload` is genoeg. Niets in het spel getest. Nagekeken door Sparring in twee losse rondes
(mh-research en tips-xhigh, beide Opus; vooral maxdps Forever-logs, DB2, gidsen); de bouwchat heeft dat niet opnieuw onderzocht.
- Zinnen van dezelfde baas spraken elkaar tegen of klopten niet: `FDG_ZF_5_RD`, `FDG_KROL_7_T`, `FDG_DM_6_RD`, `FDG_DM_6_D2`,
  `FDG_DM_5_D2`, `FDG_DM_5_RT`, `FDG_MARA_1_RH`, `FDG_BRD_14_D2`, `_RD`, `_RH`, `FDG_BMAW_7_T`, `FDG_SHAPER_7_T`.
- ⚠️ Zwak bewijs: Kroog en King Op rusten alleen op gidsen die deels van elkaar overschrijven. De schok van King Op is in
  Forever niet bevestigd; de tekst zegt daarom "guides name".
- Spelnamen GEMETEN per taal (SpellName 1.60.1.71619): Thunderclap, Shadow Bolt Volley, Ward of Zum'rah. Daarom heet de ward
  nu ook in `FDG_ZF_5_D2` en `_T` "guardia" (es) en "guarda" (pt), en zijn er vijf esMX-regels bij (Guarda, Atronar).
- Commentaar in `ForeverDungeonGuideData.lua` bijgewerkt: Kroog ("geen bron gevonden"), King Op en Varrox ("alleen MOBU")
  waren verouderd (nagelezen in ROLTIPS_P5_B, P9_A, P9_B en DGCHECK_R3_A).
- Lengte GEMETEN: langste nieuwe zin 204 tekens (es); het paneel van Twinmap kan 600 per blok aan. Kaartje: groeit mee met
  de tekst, AFGELEID uit de code, niet gezien.
- Vertalingen (nl, de, fr, es, pt, ru, esMX) zijn van ons. Geen Italiaans: er is geen Italiaanse Forever-client.

## ▶▶▶ 23 dec (Bouwchat 23-12) — paneel "Volgende baas" voor Twinmap GEBOUWD (alleen Forever), wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* (de vraag: IDEEEN,
bovenaan Open). Alleen op main; geen release, tag of upload.
- `ForeverTwinmap.lua`: `me:Panel("nextboss", …)` (sleutel nooit veranderen). Kop = dungeon, volgende baas (met vleugel),
  wat hij doet, tip, regel voor jouw rol, bazenlijst met vinkjes. Geen open run = alleen de lijst. Buiten = `empty`-tekst.
- `ForeverDungeonGuide.lua`: `BossLines` gesplitst; `BossParts` geeft de delen, alleen het kaartje schrijft `cardRole`.
  Nieuw: `ns.ForeverGuideNextInfo()` (gegevens) en `ns.ForeverGuideNextSign()` (kort teken: plek, run, doden, rol).
- `Changed()` komt uit de bestaande timer van 1 s die het teken vergelijkt. Zo telt elke kill mee die de gids ziet
  (ENCOUNTER_END én baas dood gezien), plus rolwissel en in/uit de dungeon.
- Uitleg "Edit layout > Add panel > From your addons": onderaan de bazengids, alleen met Twinmap geladen en zolang het
  paneel nooit open was (`ns.db.foreverTwinPanelSeen`). De drie Engelse knopnamen komen uit Twinmaps docs, niet gezien.
- `/mh twinmap` heeft een deel "Panel": getoond of niet, hoe vaak gevraagd, wat er nu in staat of waarom niets.
- ⚠️ Bekende grens: in een dungeon met vleugels weet MH vóór de eerste kill niet in welke vleugel je bent (dat deed de gids
  al). Daarom staat de vleugel achter de naam.
- GEMETEN (proef buiten het spel, echte gidsdata, nagemaakte Twinmap): 792 pagina's passen binnen Twinmaps grenzen, langste
  tekst 204 tekens (max 600); kill langs beide wegen, rolwissel, alles dood, buiten, onbekende dungeon, zonder paneel-functie.
- NIET gemeten: niets in het spel of in de app gezien, ook de extra regel onder in de bazengids niet.
- Teksten FTWIN_BOSS_* in 7 talen + esMX: eigen vertalingen; geen Italiaans (geen Forever-client).

## ▶▶▶ 23 dec (Bouwchat 23-12) — infobalk B GEBOUWD (beide spellen, standaard uit), wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* (de vraag: IDEEEN,
bovenaan Open). Alleen op main; geen release, tag of upload. ⚠️ Nieuw bestand + toc + plaatje: spel HERSTARTEN.
- `Modules/InfoBar.lua`: `MidnightHelperInfoBar`. Opslag `ns.db.infoBar` = on, size, fight, pos (in schermmaat), show.
  Standaard erop: level + XP, gear, vrije tasvakjes, goud. Los aan te zetten: coördinaten, fps, ping (één timer van
  0,5 s, alleen als er zo'n deel aan staat). Op max level geen XP. Leeg = onzichtbaar en geen muis.
- Gevecht: vaag (0,35) / weg / blijft staan; in alle drie nooit een klik. Slepen, Shift+scrollen, rechtsklik = uitzetten. Klikken: klus 16, bovenaan.
- Zelfde bron als de waarschuwing: `ns.ForeverDurabilityParts` (Forever), `ns.GetDurabilityState` (Midnight;
  DurabilityWarn.lua staat NIET in de Camelot-toc). Vrije vakjes telt de balk zelf, alleen gewone tassen.
- Instellingen `mh_infoBar*`: eigen kaart in "On-screen buttons"; "alles op aanbevolen" laat ze met rust. Eén keer
  gevraagd bij Nieuwe keuzes. `/mh infobar` = aan/uit, `/mh infobar why` = per deel wat er staat of waarom niet.
- `SET_FOREVER_BARTEXT_TITLE` heet nu "Info bar of another addon: …", anders waren er twee dingen met de naam Info bar.
- Plaatje `Media/InfoBar/icons.tga`: eigen tekening. Teksten in 8 talen + esMX: eigen vertalingen.
- GEMETEN (proef buiten het spel, nagemaakte vensters, beide spellen, 9 talen): alles hierboven, ook geheime waarden, geen
  plek, slepen dat door een gevecht wordt afgebroken, en de plek die gelijk blijft bij een andere grootte.
- NIET gemeten: niets in het spel gezien. Of `C_Map.GetPlayerMapPosition` in live Midnight buiten een dungeon een plek
  geeft, is niet nagekeken; zo niet, dan blijft dat deel weg en zegt `/mh infobar why` waarom.

## ▶▶▶ 23 dec (Bouwchat 23-12) — drie Forever-baastips hersteld, in alle talen
Rob via Sparring 21-12, letterlijk: *"Ja en evt wat we meer kunnen doen met twinmap"* (op het voorstel om de twijfelachtige
baastips te laten nakijken en te herstellen wat echt fout is). Alleen op main. `/reload` is genoeg. Niets in het spel getest.
Nagekeken door Sparring in twee losse rondes (A Sonnet, B tips-xhigh); de bouwchat heeft dat niet opnieuw onderzocht.
- Onyxia `FDG_ONY_1_D4`: FOUT. Een Tremor Totem werkt alleen op de eigen party van de shaman (30 yd), niet "near the raid".
- Nythus `FDG_HY_12_D1`: onvolledig. Unstable Dream geeft ook 15% meer schade die je krijgt. Het haste-getal is weg:
  tooltip en gidsen zeggen 15%, DB2 20%.
- Rethilgore `FDG_SFK_1_D1`: A en B ONEENS (elke speler / meestal de tank). De tekst zegt nu "a player" en dat je het kunt
  onderbreken, net als `FDG_SFK_1_RD`. Wie hij kiest is in Forever NIET gemeten.
- De andere zeven bekeken zinnen zijn bewust niet gewijzigd.
- Vertalingen (nl, de, fr, es, pt, ru, esMX) zijn van ons. Geen Italiaans: er is geen Italiaanse Forever-client.

## ▶▶▶ 23 dec (Bouwchat 23-12) — infobalk: de plaatjes (✅ B gekozen en GEBOUWD, zie hierboven)
Rob via Sparring 21-12, letterlijk: *"Ja en evt wat we meer kunnen doen met twinmap"* (de vraag: IDEEEN, bovenaan Open).
- A = strook onderaan over de hele breedte; B = los balkje dat je versleept. Advies: B. Beide standaard uit.
- Te hergebruiken: `ns.GetDurabilityState` (DurabilityWarn.lua, beide spellen); alleen Forever: `ns.ForeverFreeBagSlots`,
  `ns.ForeverBagWarnAt`, `ns.ForeverXPRate`, `ns.ForeverRepairGoNearest`. Slepen en plek bewaren: zie `QuickBar.lua`.
  Voor Midnight moeten de vrije tasvakjes nog een eigen teller krijgen.
- Keuzes van de speler: een nieuwe kaart in `CARDS` (SettingsWindow.lua), groep "On-screen buttons".
- GEMETEN (broncode Forever): het spel toont zelf al coördinaten, fps, ping en vrije tasvakjes als je dat aanzet. Daarom
  staan coördinaten, fps en ping in het voorstel standaard uit.
- NIET gemeten: of de coördinaten bij de minimap in live Midnight ook werken.

## ▶▶▶ 23 dec (Bouwchat 23-12) — Forever: tekst in de infobalk + losse rang-knop GEBOUWD, wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg weer je advies"* (de vraag: IDEEEN, bovenaan Open). Alleen op main; geen
release, tag of upload. Geen nieuw bestand: `/reload` is genoeg (het instellingenvenster hieronder vraagt wél een herstart).
- `Broker.lua` `ns.RefreshBrokerText`: zet de eerste to-do (`ns.ForeverDoNowFirst`, ForeverTwinmap.lua) op ons LDB-object.
  Eerste zin, hooguit 42 tekens. Schakelaar `mh_foreverBrokerText` (`ns.db.foreverBrokerText`, nil = aan). Reden: `/mh donow check`.
- **Het type blijft "launcher"**, bewust. GEMETEN in hun broncode: ElvUI en Bazooka tonen de tekst van een launcher pas als
  de speler dat daar aanzet; Titan Panel nooit; Twinmap heeft onze eigen feed; LibDBIcon (minimap) kijkt niet naar tekst of
  type. "data source" zou de tekst daar wel meteen tonen, maar onze knop bij Titan/Bazooka laten verspringen en bij ElvUI
  een lege plek geven als er niets te doen is.
- DaylightUI staat niet op deze pc. Wat het doet (toont obj.text; hangt trainer- en verkoopvenster onder alpha 0, schaal
  0.001) komt uit Sparrings lezing van de code, niet uit een eigen meting.
- `ForeverRanks.lua` `Unseen()`: venster open maar alpha of schaal < 0.05 → rang-knop aan UIParent, versleepbaar, plek in
  `foreverRanks.loose`. `/mh ranks button` toont hem 15 seconden. `/mh ranks`, `/mh trainer check` en `/mh trainer button`
  noemen een verborgen trainer- of verkoopvenster. Sell junk en Train all blijven waar ze zijn.
- Teksten SET_FOREVER_BARTEXT_* en FRANK_BTN_TIP_DRAG in en/nl/de/fr/es/pt/ru: eigen vertalingen.
- GEMETEN (proef buiten het spel, nagemaakte vensters): tekst, inkorten (ook Russisch), aan/uit, niets te doen, Midnight
  krijgt nooit tekst; knop normaal / verborgen / terug / verslepen / dicht. Check_drift 0.
- NIET gemeten: niets in het spel gezien; niet met DaylightUI, ElvUI, Bazooka of Titan geprobeerd.

## ▶▶▶ 23 dec (Bouwchat 23-12) — nieuw instellingenvenster (B) GEBOUWD, wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"B en met verbeteringen"* (de vraag en de drie verbeteringen: IDEEEN, bovenaan Open).
Alleen op main; geen release, tag of upload. ⚠️ Nieuw bestand + toc + plaatjes: spel HERSTARTEN. NIETS in het spel gezien.
- `Modules/SettingsWindow.lua` (beide toc's): eigen venster `MidnightHelperSettingsWindow`, een pagina van WindowStack
  (hoofdvenster of overzicht maakt plaats). Vervangt de pagina "All settings" uit `SettingsPage.lua`; het Settings-tabblad
  zelf blijft. In Forever ging alles tot nu toe naar Blizzards paneel; nu ook naar dit venster. Blizzards paneel blijft.
- De instellingen komen nog steeds uit `SettingsDefs.lua`; opslag is niet veranderd. Kaarten: tabel `CARDS`. **Nieuwe
  instelling = niets doen** (komt op de laatste kaart van zijn groep) of in `CARDS` zetten.
- Verbeteringen: één zoekvak (het hoofdvenster is dan dicht); "alles op aanbevolen" vraagt altijd eerst
  (`ns.AskEverythingToRecommended`, ook op het Settings-tabblad); Forever: groepen met 1-2 instellingen samen in "General".
- Plaatjes: `run make_settings_media` tekent `Media/Settings/*.tga` (eigen vormen). Van DaylightUI is niets overgenomen.
- Teksten SETWIN_* in 8 talen + esMX: eigen vertalingen. SET_LAUNCH_BODY en FOV_TIP_Q_ALLSETTINGS zijn vervangen.
- GEMETEN (proef buiten het spel, nagemaakte vensters, echte lijst en teksten, beide spellen, 9 talen): Midnight 100
  instellingen in 10 groepen, Forever 47 in 6; elke instelling staat er precies één keer; schakelaar, schuifbalk, keuze,
  pijltje, Ctrl+klik, vergrootglas, zoeken, springen en aanbevolen werken; toegankelijkheid blijft gespaard. Lint HARD 0.
- NIET gemeten: hoe het er in het spel uitziet, echte tekstbreedtes, echt slepen, en de volgorde van vensters.
- Gevonden en opgelost: wie als laatste scherm de oude pagina had, kreeg bij `/mh` het instellingenvenster (UI.lua SelectTab).

## ▶▶▶ 23 dec (Bouwchat 23-12) — MH op het tweede scherm van Twinmap (Forever)
Rob via Sparring 21-12, letterlijk: *"Doe de kleine dingen nu. Ik moet de hele dag werken"*. Het is eindejaarspauze: alleen
deze klus. ⚠️ Nieuw bestand + toc: spel HERSTARTEN. Niets in het spel gezien; test: TESTLIJST "23 dec".
- ✅ Nieuw `Modules/ForeverTwinmap.lua` (alleen Camelot-toc, `## OptionalDeps: TwinmapForever`), via de officiële deur
  `TwinmapAPI.v1` (bèta). A = feed "Do this now" (lijst komt uit `ForeverDoNow.lua` Update → `ns.ForeverTwinmapDoNow`).
  B = één teken op Twinmaps kaart: het doel van onze pijl (`ns.GetActiveArrowLead`, NativeArrow.lua niet veranderd).
- Geen knop in MH: de speler kiest beide in Twinmap zelf (feed: Feeds > Choose; teken: kaart > Filters).
- Diagnose `/mh twinmap` (Engels). Teksten FTWIN_* in 7 talen (eigen vertalingen); geen Italiaans, want geen Forever-client.
- GEMETEN: Twinmaps grenzen en "niets in gevecht" (gelezen in hun code/docs 1.11.0); offline test met een nagemaakte
  Twinmap: alles goed, ook zonder Twinmap, met een kapotte API en bij een weigering.
- AFGELEID, nog te zien: hoe het er in de app uitziet, of de tekens-laag standaard aan staat, of het icoon werkt.
- Licentie: Twinmap is GPL-3.0-only, MH is MIT. Alleen hun functies aangeroepen, geen regel code overgenomen.
- NIET gebouwd (bewust): bazenkaart, questroute, "Wat druk je in".

## ▶▶▶ SLOT 21 dec (Bouwchat 21-12) — lees dit eerst
🚀 **6.0.0 "Role Call" RELEASE** (Rob via Sparring 21-12, letterlijk: *"1 en 2 oke, 3 kan ik nog niet doen … Daarna go"*):
beide toc's 6.0.0, CHANGELOG_600_1-7, `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.0.0.md`, CHANGELOG.md, SITE_SEIN,
gather-seed 164 plekken / 9 kaarten. Tag v6.0.0; run en CurseForge: zie SITE_SEIN. TESTLIJST: 1 (schadecijfers Forever)
en 2 (Winter Veil Horde + Powderfuse) afgevinkt; 3 Barrow Deeps blijft open.
**Stand 6.0 "Role Call"** (wat erin zit):
- Gebouwd en gepusht (laatste code-commit bdc0880): rolkeuze + 523 rol-tips (28 dungeons + 3 raids, Rob keurde goed),
  rolknoppen op het kaartje (goedgekeurd), en de vijf 6.0-klussen van Robs *"we doen ze allemaal voor deze release"*:
  elixir-duur ✅, Winter Veil Horde/Powderfuse ✅, Barrow Deeps Fallen Warden ✅, escort/laag = METING, balken = METING.
- Klus 4 en 5 zijn nog alleen metingen: de spelerfunctie komt pas als Robs data iets laat zien.
  Klus 5 GEMETEN 21 dec 15:01 (Robs `/mh barspec`): talentset-API in Forever = `C_SpecializationInfo.GetActiveSpecGroup`;
  set 1 stabiel (25 knoppen bij 0/+3/+15 s), 0 dalingen. Set 2 nog niet gemeten (daar zit de gemelde bug).
**Open tests voor Rob** (TESTLIJST, blokken van 21 dec; ⚠️ eerst het spel HERSTARTEN, nieuw `ForeverBarsProbe.lua`):
- Barrow Deeps `/mh ghost test barrow` (Winterspring vs Hyjal); Winter Veil stap 1 Horde (Durotar) + Powderfuse;
  `/mh barspec` (talentset-API + dalingen); `/mh layer` (IMMINENT-teller, mislukte escort); `/mh camera` MIXED → één klik
  aan/uit; elixir: alleen `/reload` zonder fout.
- Ouder, nog open: rol-tip in een echte raid, baas zonder rol-tips (geen knoppen op het kaartje), naam-guard,
  schadecijfers in Midnight. ✅ Slaapzak-melding GETEST 21 dec (Rob: *"slaapzak werkt ook goed, de melding dus die is
  ook klaar"*); IDEEEN op Af (geen Notion-kaartje voor dit punt).
**🔴 Open regel-punt:** "Fallen Warden" (npc 281400) in de/fr/es/esMX/pt/ru NIET gemeten. Wowhead-tooltip per taal geeft
  overal "[Fallen Warden]" (= geen vertaling bij Wowhead); DB2 Creature heeft deze npc niet (controle 15732 ook 0 rijen,
  dus niets bewezen). Staat nu Engels in FDEATH_BARROW_WARDEN in alle packs. Meten kan alleen in een client van die taal
  (target de npc, of later Wowhead opnieuw). Tot dan: AFGELEID, niet gemeten.

## ▶▶▶ 21 dec (Bouwchat 21-12) — de stand
- ✅ 6.0-klus 3 Barrow Deeps: BARROW-rij in `ForeverRaidGuideData.lua` kreeg `entrances` (Winterspring 1452,
  49.8,47.2, warden = true); `ForeverTravel.lua` EntranceFor leest die (dichtstbijzijnde wint), en bij de
  Winterspring-ingang zegt het venster FDEATH_BARROW_WARDEN (7 talen). Gids toont de raid niet dubbel. Bronnen +
  wat AFGELEID is: IDEEEN "dood in Barrow Deeps". Test: `/mh ghost test barrow` in Winterspring.
- ✅ 6.0-klus 2 Winter Veil: `ForeverWinterVeil.lua` pins operatorDur (Durotar 1411, 50.0,13.5; warcrafttavern +
  guide.wow4ever.se 2 spelers + Wowhead "Durotar (2)") en operatorRG (Riverglades 2548, 77.8,56.2; alleen
  warcrafttavern met coördinaat, cand). Stap 1 Horde had geen pin, nu wel; RG voor beide. FWV_PRESENTS_H nieuw
  (enUS, nlNL, de/fr/es/pt in Translations2026, esMX, ruRU). Object 180796 Winter Wondervolt; Wowhead-tooltip 404.
  Tirisfal 61.1,59.3 (1 bron) niet ingebouwd. NIET gemeten: geeft de Operator in Forever de quest.
- ⏳ 6.0-klus 4 (escort + laagwissel), STAP 1 METING gebouwd in `ForeverLayer.lua`: tellers per event (d.counts),
  quest-timers bij elke wissel, mislukte quests met "x s na een laagwissel" (d.fails), `/mh layer`. GEMETEN vooraf in
  Robs Forever-SV: 40 logregels, SHARD_TRANSFER ±2 s vóór ZONE_CHANGED_NEW_AREA, IMMINENT/CANCELLED 0×. Dus nu geen
  waarschuwing vóóraf te bouwen. Offline test: scratchpad `layer_test.lua`.
- ⏳ 6.0-klus 5 (balken na spec-wissel), STAP 1 METING: nieuw `Modules/ForeverBarsProbe.lua` (alleen Camelot-toc,
  herstart nodig), `/mh barspec` (Core.lua route, CommandList unlisted). Telt knoppen per talentset bij elk laden
  (0/+3/+15 s), bewaart dalingen; probeert 3 talentset-API's (geen gemeten). Verandert niets.
- ✅ Schadecijfers (Robs screenshot via Sparring 21-12: "off", CombatDamage/Healing=0, Periodic/PetMelee/PetSpell=1).
  Geen fout in de schakelaar: een klik zet alle vijf (`ApplyFct`, GEMETEN in code). De gemengde stand komt van Robs twee
  `/console`-commando's van 20 dec. Wel: `/mh camera` zei gewoon "off" en verborg dat. Nu staat er "(MIXED: …)" als de
  vijf verschillen (`CameraZoom.lua` PrintFctStatus). NIET gemeten: of Periodic/Pet nog cijfers tonen als CombatDamage=0.
- 📌 Rob via Sparring 21-12, letterlijk: *"we doen ze allemaal voor deze release"* = ja op de 6.0-lijst (geen tag-go):
  1 elixirs ✅, 2 Winter Veil Powderfuse Port, 3 Barrow Deeps geest Fallen Warden, 4 escort + layer-wissel, 5 actiebalken
  na spec-wissel. Slaapzak-regel zweeg terecht (`/mh camp`: Well-Rested 3 stacks); echte melding nog niet gezien.
- ✅ Elixir-duur (6.0-klus 1, Sparring 21-12, op de vaste ja voor bevestigde fouten): `ForeverReadyBoardData.lua`,
  38 van de 67 elixir-`dur`-regels gerepareerd. GEMETEN in DB2 wowf 1.60.1.71542 (SpellMisc.DurationIndex →
  SpellDuration): index 42 = 3600 s voor alle elixirs, behalve Firewater 17038 en SoD Lesser Arcane Elixir 439959:
  index 30 = 1800 s. Flask 17626 = 367 = 7200 s (controle). Klopt met hotfix 11 dec. GEMETEN: geen code leest
  `dur` (grep `\.dur\b`, controle ForeverShield raakt), dus speler ziet niets; geen diagnose nodig.
  World buffs (hotfix 9 dec): MH noemt ze nergens in code of tekst (grep, controle "Rallying Cry" raakt); alleen het
  niet-gebouwde idee in IDEEEN ("world buff komt eraan") kreeg een ⚠️-regel. REGIE "elixir-duur (75 dur-regels)" is
  hiermee af (75 = 8 flasks + 67 elixirs; flasks niet aangeraakt).
- ✅ GETEST 21 dec (Rob via Sparring 21-12): rolknoppen in de gids, rol-tips (porties 1–11), zoeken = klein kaartje,
  rol-regel + rolknoppen op het kaartje (*"helemaal goed gekeurd :)"*). TESTLIJST 18 regels afgevinkt, IDEEEN op Af,
  Notion-kaartjes 43d3… en 43c3… op Af. Nog open: rol-tip in een echte raid, baas zonder rol-tips (geen knoppen),
  slaapzak-regel, schadecijfers-schakelaar, naam-guard.
- 📌 Robs besluiten (via Sparring 21-12): (1) volgende grote versie = **6.0 "Role Call"** zodra de rol-tips voor álle
  dungeons + raids klaar zijn (letterlijk *"2 jouw advies"*); versienummer + tag pas na zijn letterlijke go.
  (2) elke [MOET GEFIKST] van een wachter wordt dezelfde ochtend een Notion-kaartje "Bouwchat / Wacht op jou"
  (letterlijk *"1 ja"*; Sparring maakt de kaartjes). Beide in IDEEEN.md.
- ⏳ Rol-tips alle dungeons + raids: 12 porties (plan: P1 RFC/Thanes/Lordaeron/WC, P2 DM/SFK/Stocks, P3 BFD/Excavation/
  Dalaran/Gnomer, P4 RFK/Drowned/RFD, P5 Krol/Ulda/ZF, P6 Mara/Alcaz/ST, P7 BRD, P8 DM(Dire Maul), P9 BRS+Blackmaw,
  P10 Shaper+Scholo, P11 Strat, P12 raids Ony/Barrow/Hyjal). 291 bazen, 11 (SM) al klaar. Bestanden per portie:
  docs/forever/ROLTIPS_P<n>_A/B_2026-12-21.md. P1 + P2 ronde A gestart 21 dec.
  Gereedschap (scratchpad Bouwchat 21-12, herbruikbaar; kopieer naar je eigen scratchpad): `roles_insert.py <map.txt>
  [--write]` (regel per baas `<KEY>_<n> | tank = {...}, ...`, zet `roles =` na de tip-regel, weigert dubbelen) en
  `roles_check.lua/.py` (elke roles-sleutel: bestaat in enUS, %s-aantal = args in alle 7 talen, {npc=} = baas op
  dezelfde pagina). ⚠️ `{npc=}` geeft ALLEEN de naam van een BAAS van die pagina (RoleText); bijdieren dus als gewoon
  woord ("the bats"), spellnamen via spell-id.
  ⚠️ Twee ronde-B-agenten tegelijk = botsing op probe_job.txt (gamedata). B's dus na elkaar; ronde A mag parallel.
- ✅ GEBOUWD portie 2 (DM, SFK, Stockade): B = docs/forever/ROLTIPS_P2_B_2026-12-21.md (36 CONFIRMED, 14 WEAKEN met
  nieuwe tekst, 0 WRONG, 5 UNSURE eruit; 47/47 spell-ids in Forever DB2 71542, controle 8690). 50 rol-tips op 21 bazen
  (Razorclaw, Bruegal: geen). enUS + nlNL door mij, de/fr/es/pt/ru door mh-writer. Bijdieren als gewoon woord (Watchmen,
  Blackguards, papegaai, vleermuizen, voidwalkers); Hamhock "lightning spell" (id 421 niet zeker: 2,5 s in DB2, bron
  zegt 2 s). FOUT IN ONZE TEKST hersteld (B): FDG_SFK_8_D3 "often the tank" weg, in 7 talen (bronnen: willekeurige
  speler). OPEN (B, onzeker, niet aangeraakt): FDG_SFK_9_D2/_T (Deathsworn Captain "two helpers"; 1 bron),
  FDG_SFK_1_D1 (✅ 23 dec: tekst zegt nu "a player"), FDG_SFK_5_D1 (aantal vleermuizen), FDG_DM_6_T (✅ 23 dec: blijft, `_RD` volgt hem nu).
- ✅ GEBOUWD portie 1 (RFC, Thanes, Lordaeron, WC): B = docs/forever/ROLTIPS_P1_B_2026-12-21.md (29 CONFIRMED, 17
  WEAKEN, 0 WRONG, 13 UNSURE eruit; 22/22 ids in Forever DB2 + 25 extra, controle 8690). 46 rol-tips op 22 bazen.
  Twee kandidaat-ids (Sleep 700/8040, Cleave, Sinister Strike, Healing Touch) = geen %s maar een gewoon woord
  ("sleep spell"). Bijdieren als gewoon woord (summoner, golems, spinnen, slangen, "the friendly druid you escorted").
  Geen fouten in onze tekst bewezen. OPEN (B, betwist): FDG_LORD_2_D2 ("almost half his health … loses threat": geen
  bron zegt het, DB2 17307 heeft geen threat-effect — sterkste kandidaat voor een fout), FDG_RFC_4_T (doodvolgorde
  betwist), FDG_THANES_3_D2 (charge betwist), FDG_THANES_1_D3 (interruptbaar onbewezen), FDG_WC_2_D2 ("when low").
- ✅ GEBOUWD portie 3 (BFD, Excavation, Dalaran, Gnomeregan): B = docs/forever/ROLTIPS_P3_B_2026-12-21.md (23
  CONFIRMED, 15 WEAKEN, 1 WRONG gecorrigeerd, 5 UNSURE eruit; 35/35 ids in Forever DB2, controle 8690). 39 rol-tips op
  23 bazen (vertalingen mh-writer, 0 esMX; nieuw in de packs: "offensive dispel", "health potion", adds — even
  nalezen in een controleronde). Twee kandidaat-ids (Knock Away 10101/11130, Fire Shield 184/3053) en niet-gecheckte namen (Wild
  Regeneration, Mana Burn) = geen spellnaam. FOUT/BETWIST in onze tekst: FDG_BFD_6_D1 "No special moves" weggehaald in
  7 talen (bronnen 2 tegen 2: Leech Pulse volgens conquestcapped + WT; geen id gecheckt, dus niets toegevoegd).
- ✅ GEBOUWD portie 4 (RFK, Drowned, RFD): B = docs/forever/ROLTIPS_P4_B_2026-12-21.md (27 CONFIRMED, 14 WEAKEN, 2
  WRONG gecorrigeerd, 16 UNSURE eruit; ids 8286, 8285, 8361, 8270, 1282511, 12255, 12946 in DB2). 41 rol-tips op 21
  bazen. Spells zonder één gecheckt id als gewoon woord; getallen (seconden, yards, %) weggelaten. Blind Hunter: geen
  rol-tips (herhaalden de Tip). FOUT in onze tekst hersteld: FDG_RFK_8_D2 zei dat alleen de vleermuizen silencen; nu
  "he and the bats" (4 bronnen: Sonic Burst van de baas zelf), in 7 talen. "Belnistrasz" (geen baas) = "the friendly NPC".
  Vertalingen mh-writer (41 per taal, 0 esMX). NALEZEN in een controleronde (nieuwe woorden, niet gemeten tegen de
  client): NPC = PNJ (fr/es/pt) / НИП (ru) / NPC (de); burst = Burst/burst/ráfaga de daño/бурст; gewone woorden die
  toevallig op een spellnaam lijken (de Schattenblitz/Frostblitz/Feuernova, fr trait de l'ombre/éclair de givre/nova de
  feu, es descarga de sombras/escarcha, nova de fuego).
- ✅ Rob testte de rol-tips (via Sparring 21-12): *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ...
  damage als we knopjes drukken"*.
- ✅ GEBOUWD: rolknoppen op het kleine kaartje (Rob via Sparring 21-12: *"krijg inderdaad het kleine kaartje, maar ik kan
  daar geen rol in kiezen"*). ForeverDungeonGuide.lua: nieuwe local FillCard(f) (titel, regels, rolknoppen; ook na een
  klik) + ns.ForeverBossCardRefresh (aangeroepen vanuit ns.ForeverDungeonGuideRefresh, dus een keuze in gids/What to
  press volgt ook op het kaartje). Knoppen: S.Button 46x18 linksonder op de rij van "Boss guide" (kaartje groeit niet),
  zelfde regels als de gids (rol-tips + 2+ rollen + knoppen aan), zelfde gedeelde keuze (ns.ForeverGuideRoleClick).
  Geldt bij target én zoektreffer; de klik laat strata en knop-doel van het kaartje staan. Offline (card_test.lua) 26/26.
- ✅ GEBOUWD: zoektreffer op een BAAS opent het kleine kaartje (Rob via Sparring 21-12, zoekend op Taragaman:
  *"eigenlijk verwachte ik een los venster met alleen Taragaman"*). Nieuw ns.ShowForeverBossCard(map, boss) in
  ForeverDungeonGuide.lua: ShowCard + knop opent de grote gids OP die baas (card.open.boss) + strata DIALOG en Raise
  (het Forever-venster met de zoekbalk is DIALOG, het kaartje MEDIUM: zou erachter vallen, AFGELEID); cardWhy "search
  hit: …". ForeverOverview.lua zoekrij "boss": eerst het kaartje, valt terug op de grote gids. Plaatsen (dungeon/raid)
  en items openen nog de grote gids. Target-regel (CardDecision) ongewijzigd; een target-kaartje zet de strata terug op
  MEDIUM. Bewust: bij een zoektreffer verschijnt het kaartje ook als het in Quiet helpers uit staat (je vroeg erom).
  Offline test (card_test.lua) 18/18.
- ✅ GEBOUWD: rol-tip op het kleine baaskaartje (Robs vraag of je bij een baas een losse pop-up krijgt; Sparrings
  advies). ForeverDungeonGuide.lua BossLines(b, g): na de Tip één regel voor MyRole() (zelfde tekst als de grote gids,
  RoleText + RoleWord), geen "other roles". Geen rol-tip = kaartje ongewijzigd. Diagnose: `/mh bosses check` regel
  "small boss card role line: <rol> — <reden>". GEMETEN in de code: het kaartje zoekt bazen in ns.FOREVER_DGUIDE, waar
  ook de raids in staan, en toont alleen als IsInInstance() true is; dat dat in een raid true is, is AFGELEID (API),
  niet in Forever gemeten. Offline test (scratch card_test.lua: dungeonbaas, rolkeuze, baas zonder tips, raidbaas) 9/9.
- ✅ GEBOUWD portie 12 (raids Onyxia, Barrow Deeps, Hyjal): B = docs/forever/ROLTIPS_P12_B_2026-12-21.md (14 CONFIRMED,
  14 WEAKEN, 1 WRONG, 36 UNSURE eruit — 60 van A's 65 tips hadden één bron, Campfire). 25 rol-tips op 16 bazen; weggelaten:
  close repeats (HY_4 D/H, HY_9 D). roles_insert.py kreeg tolerantie voor commentaar achter de tip-regel (raid-data).
  FOUT hersteld (7 talen): FDG_BAR_4_T "about 4 minutes" -> "against an enrage" (Blizzard-hotfix 16 dec, Kaivax post #27:
  enrage +60 s). NIET overgenomen (B fout): ONY_1_T "Taunt works on her" BLIJFT — B las het oude onyxia_B (11 dec); de
  raidcheck van 16 dec (docs/forever/RAIDCHECK_ONY_A/B_2026-12-16.md) vond 4 Forever-bronnen dat taunt werkt (WT Forever:
  "that's not the case in Forever"). Het data-commentaar bij ONY_1_T ("no taunt") is verouderd. OPEN: ONY_1_D4 Tremor
  "near the raid" (B: alleen eigen party; 1 Forever-bron + 1 Classic-wiki = niet genoeg); HY_12_D1 mist "+15% damage
  taken" (DB2 1270810) — de nieuwe healer-tip HY_12_RH zegt het wel; HY_12 regen-bug niet beslecht.
  Venstertest nu MET raids: scratch guide_test2.lua (laadt ook ForeverRaidGuideData.lua): 31 pagina's, 0 fouten,
  24 rol-blokken op raidpagina's. (De oude guide_test.lua laadde alleen de 28 dungeons.)
  ✅ ROL-TIPS ALLE DUNGEONS + RAIDS KLAAR (21 dec): 523 rol-tips (incl. SM; geteld door roles_check) op 28 dungeons + 3 raids, in 7 talen.
  Volgende: Robs test; dan release 6.0 "Role Call" alleen op Robs letterlijke go.
- ✅ GEBOUWD portie 11 (Stratholme): B = docs/forever/ROLTIPS_P11_B_2026-12-21.md (16 CONFIRMED, 18 WEAKEN, 1 WRONG
  gecorrigeerd, 22 UNSURE eruit; ids 16798, 7713, 12734, 17293, 4962, 10887, 17307). 28 rol-tips op 14 bazen; weggelaten:
  6 die de Tip herhaalden + 9 D (herhaalde D3); bazen 1, 8, 12, 15 geen. B beslechtte: STRAT_11_D1 "40%" KLOPT
  (Blizzard Forever-hotfix 9 dec: "should now always transform when his health reaches 40%"); STRAT_14_T blijft (7
  bronnen). FOUTEN in onze tekst hersteld (7 talen): STRAT_5_D2 Malown "fears the group" -> "one player at a time" (2
  onafhankelijke bronnen); STRAT_16_D2/_T Maleki: ijs op "a player" (bronnen 4 tegen 4 tank/speler) en "cannot be
  dispelled" (DB2 16869 Ice Tomb DispelType 0, 10 s).
- ✅ GEBOUWD portie 10 (Shaper's Terrace, Scholomance): B = docs/forever/ROLTIPS_P10_B_2026-12-21.md (43 CONFIRMED
  waarvan 8 "nothing special", 10 WEAKEN, 9 WRONG gecorrigeerd, 13 UNSURE eruit; ids 1287756, 27688, 18702). 48 rol-tips
  op 23 bazen; weggelaten: 6 die de Tip (bijna) herhaalden. FOUT in onze tekst hersteld: FDG_SHAPER_10_T (Vitrix)
  "Everyone except the tank stays more than 10 yards away" -> ranged + healer weg, melee mag blijven (5 bronnen; DB2
  1312870 Poison Shock = 10-yard gebied rond het doel), in 7 talen. FDG_SHAPER_10_D2 ("very dangerous") blijft.
- ✅ GEBOUWD portie 9 (BRS, Blackmaw): B = docs/forever/ROLTIPS_P9_B_2026-12-21.md (41 CONFIRMED waarvan 12 "nothing
  special", 14 WEAKEN, 3 WRONG gecorrigeerd, 29 UNSURE eruit incl. heel Bannok; ids 16468, 16497, 1243318). 36 rol-tips
  op 19 bazen; weggelaten: tips die (bijna) de Tip herhaalden (Vosh'gajin H, Wyrmthalak T, Jed T, Beast D, Withermaw
  D/H, Impaan D, Bonesnout H, Unbound D, Varrox D). Bloodmane: alleen "spread out", GEEN doodvolgorde (die is 5 dec bewust
  weggelaten na de Purge-wijziging; B's bronnen zijn mogelijk van vóór die hotfix).
  GEMETEN (B, DB2 GroupFinderActivity 71542): UBRS = 10 spelers (837), LBRS = 5 (812); MH heeft al `ten = true`.
  FOUT in onze tekst hersteld: FDG_BMAW_7_T (Varrox) "runs out of the group at once" -> "must walk to him; once free,
  move away" (DB2 1246456 Crimson Wrest: fear- + slow-aura; 4 bronnen), in 7 talen. Bijnoot: het Varrox-commentaar in
  ForeverDungeonGuideData.lua ("alleen MOBU, weggelaten") is verouderd — 4 bronnen zeggen interrupt nu ook (✅ 23 dec bijgewerkt).
- ✅ GEBOUWD portie 8 (Dire Maul): B = docs/forever/ROLTIPS_P8_B_2026-12-21.md (39 CONFIRMED waarvan 7 "nothing
  special", 11 WEAKEN, 0 WRONG, 4 UNSURE eruit; ids 22735, 22714, 22421, 22478, 22860, 22859, 22950). 39 rol-tips op 18
  bazen; weggelaten: 4 die de Tip herhaalden (Lethtendris D, Cho'Rush D, Illyanna D, Tsu'zee D). Klasse-spells
  (Divine Shield, Ice Block, Fear Ward, Tremor Totem, Sunder/Expose Armor) als gewoon woord. Geen fouten in onze tekst
  (B). Let op: Wowhead "Spell #11599" (Alzzin) bestaat NIET in Forever DB2 — nooit gebruiken.
- ✅ GEBOUWD portie 7 (BRD): B = docs/forever/ROLTIPS_P7_B_2026-12-21.md (39 CONFIRMED waarvan 16 "nothing special", 16
  WEAKEN, 1 WRONG gecorrigeerd, 7 UNSURE eruit; ids 13899 Fire Storm, 15636 Avatar of Flame, 17492 Hand of Thaurissan).
  35 rol-tips op 19 bazen; weggelaten: 4 die de Tip herhaalden (Bael'Gar T, Angerforge D, Flamelash D, Magmus T) en Ring
  of Law (tip over één willekeurige kampioen). B beslechtte: The Seven komt op een timer (BRD_18_D2 blijft), Avatar of
  Flame = immuun voor magie (DB2 15636 school mask 126), Flamelash-adds = burning spirits, Angerforge-helpers bij lage
  health (BRD_11_D1 blijft). Onze tekst: FDG_BRD_21_D2 "a stun on the tank" -> "a stun" in 7 talen (betwist wie).
  ✅ De drie ZF-twijfels (Sparring 21-12) in P7 B via DB2: ZF_4_T Theka BEVESTIGD (11089 transform + immuun physical/
  shadow); ZF_3_T Antu'sul en ZF_9_D2 Ukorz NIET TE METEN (DB2 heeft geen NPC->spell-koppeling) -> blijven staan.
  NALEZEN (vertalingen P7, mh-writer): "voidwalkers" verschilt per blok (ptBR SFK_6 "Emissários do Caos" vs BRD_18
  "caminhantes do vazio"; esES idem) — één woord kiezen; gewone woorden die op clientnamen lijken (fr "choc de feu",
  "explosion mentale", es/pt "explosión/explosão mental", de "Schattenblitz").
- ✅ GEBOUWD portie 6 (Maraudon, Alcaz, ST): B = docs/forever/ROLTIPS_P6_B_2026-12-21.md (37 CONFIRMED, 26 WEAKEN, 0
  WRONG, 6 UNSURE eruit; ids 1275847 Reveal Form, 1271604 Searing Scales). 53 rol-tips op 23 bazen (Noxxion damage weg:
  herhaalde MARA_1_T). Vertalingen incl. nlNL: mh-writer. FDG_ALCAZ_4_D1 "black dragon" -> "dragon" in 7 talen
  (bronnen: rood FORG+FDB tegen zwart warcraft.wiki.gg). Geen fouten in onze tekst (B).
  🔴 GEMETEN (scratch order_check.lua): de tip-nummers volgen NIET altijd de lijstvolgorde. Afwijkend: Maraudon
  (Gizlock = MARA_7, Vyletongue = MARA_3, Celebras = MARA_4, Meshlok = MARA_5, Landslide = MARA_6) en Blackmaw
  (Impaan = BMAW_2, Withermaw = BMAW_1). Alle andere 284 bazen: plek = nummer, dus porties 1-5 staan goed.
  Bij Blackmaw (P9) dus op NAAM koppelen, niet op plek.
- ✅ GEBOUWD portie 5 (Krol, Uldaman, ZF): B = docs/forever/ROLTIPS_P5_B_2026-12-21.md (21 CONFIRMED, 29 WEAKEN, 5
  WRONG gecorrigeerd, 8 UNSURE eruit; ids 1282071, 1280259, 1282394, 10061, 9482, 3636, 10252, 11836 = elk de enige
  DB2-rij met die naam). 56 rol-tips op 26 bazen. Vertalingen incl. nlNL: mh-writer. Bijdieren/niet-bazen (Terrorhowl,
  Eric/Olaf/Baelog, Murta/Oro/Raven, Geologists) als gewone omschrijving. OPEN (B, niet bewezen, NIET aangeraakt):
  FDG_ZF_3_T (Antu'sul "healing totem": MaxDPS-log toont alleen Earthgrab Totem; 1 bron = niet genoeg), FDG_ZF_9_D2
  (Ukorz enrage), FDG_ZF_4_T (Theka changes form). Naamnoot B: client zegt "Handler Ashka" en "Overseer Mugg".
  ⏭️ Sparring 21-12: die drie (ZF_3_T, ZF_9_D2, ZF_4_T) mee in de eerstvolgende ronde B (P7 B): Forever DB2 kijken of
  de spells bij die NPC horen. DB2 bevestigt = blijft; DB2 spreekt tegen = verbeteren in alle talen; niet te meten =
  laten staan + één regel melden.
  ULDA_4_RT zonder spellnaam (las "piece from Summon Obsidian Shard"), in 7 talen herschreven. NALEZEN: de gewone
  woorden "Kampfrausch", "Schattenblitzsalve", "Heilwelle" (deDE) kunnen ook de clientnaam van een spell zijn.
- ✅ The Baron FDG_LORD_2_D2: P4 B vond bronnen (Wowhead Forever journal "threat drop", Icy Veins 19 okt "knockback that
  reduces tank threat", Method 17 nov "nearly half of the tank's health"); tekst blijft (Sparrings regel).
  ⏭️ (afgehandeld) Sparring 21-12: FDG_LORD_2_D2 (The Baron "almost half his health … loses threat") apart laten nakijken in de
  eerstvolgende ronde B (P4 B): Forever DB2 (spells/effects van de baas) + bronnen. Bron gevonden = tekst blijft;
  geen bron = alleen dat zinsdeel weg in alle talen (+ check_drift) en melden in de portie-regel.
  Witherfang (LORD_1) rol-tips bewust zonder hij/zij ("the boss"): geslacht niet gemeten; de oude LORD_1_T in
  de/fr/ru zegt "his", enUS is neutraal. Vertalingen portie 1: mh-writer (46 per taal, 0 esMX).
- ✅ GEBOUWD (a) rolkeuze in de Forever Boss guide (Sparring 21-12 "Start (a)", grond Robs zin van 20 dec hieronder).
  GEMETEN eerst: What to press bewaart zijn keuze in `ns.db.foreverOrderView[GUID]` = index in ROLES[token], alleen
  voor Druid/Priest/Paladin/Shaman (ROLE_BUTTONS), aan/uit via `ns.db.foreverOrderRoleBtns` (Quiet helpers).
  Nieuw in ForeverHowToPlay.lua: `ns.ForeverGuideClassRoles`, `ns.ForeverGuidePickedRole`, `ns.ForeverGuideRoleClick`
  (rol van een ROLES-index: healer = true → healer, "tank" in de titel → tank, anders dps). EÉN keuze: heeft de class
  What-to-press-knoppen en is een passende rol nu speelbaar, dan zet de gids díe (bij voorkeur de getoonde, anders je
  talentrichting); anders (Warrior, < level 10) een gids-eigen keuze `ns.db.foreverGuideRole[GUID]`. Nieuwste klik wint:
  ForeverOrderRoleClick wist de gids-eigen keuze en ververst de gids. ForeverDungeonGuide.lua: MyRole() kijkt eerst naar
  die keuze (wint ook van de groepsrol); tekstknoppen (S.Button, client-woorden TANK/HEALER/DAMAGER) rechts op de
  naamregel, alleen op een pagina met rol-tips, class met 2+ rollen, knoppen aan. Getoond = actief, door jou gekozen =
  goud vlak (S.SetMarked). GEEN iconen: per rol niet voor elke class gemeten (Warrior heeft er geen in ROLE_ICONS).
  Diagnose: `/mh bosses check` → "role tips follow: <rol> — <reden>" + "role buttons in the guide: …".
  Teksten: FDG_ROLE_BTN_PICK/_MINE/_AUTO/_SHARED nieuw; FORDER_ROLE_TIP(_DRUID) laatste zin "… this panel and the boss
  guide show" (was "this panel"). enUS/nlNL/de/fr/es/pt/ru door ons (geen esMX-regel nodig: geen spelwoord). check_drift
  0; luac 455 bestanden OK. Test offline (scratch role_test.lua, echte HowToPlay + gids geladen): 21/21 OK. Echte
  weergave NIET gezien: wacht op Robs test (TESTLIJST "21 dec (Boss guide: zelf je rol kiezen)"). `/reload` genoeg.
- Open: (b) rol-tips andere dungeons = pas na Robs ja via Sparring; (c) Robs open tests slaapzak + schadecijfers.
  ⏩ (b) HEEFT NU ROBS JA (via Sparring 21-12, letterlijk: *"Wat betreft de dungeons en de rolls dergelijke: die moeten
  natuurlijk voor allemaal komen en ook voor de raids."*) — alle dungeons + raids, in porties; "per dungeon Robs ja"
  vervalt.
- ✅ GEBOUWD: UnitFullName-guard (API_WATCH [2026-12-20] [MOET GEFIKST] #1, Forever-PTR 1.60.2: "UnitFullName … now
  return secret values under the same conditions as UnitName"). Sparring 21-12: *"Ja op #1: doe de guard tussendoor, op
  de 3 Forever-plekken én de 4 retail-plekken"* (vaste ja bevestigde fouten). Nieuw `ns.PlayerFullName()` in Core.lua
  (pcall + ns.CanAccessText: secret → nil, "" blijft ""). Gebruikt in ForeverWarnings.lua:433, ForeverVendors.lua:1058,
  ForeverRanks.lua:97 (alleen de naam, zoals de oude `UnitFullName and …` deed → sleutels ongewijzigd),
  AltOverview.lua:470, VaultReminder.lua:132, CurrencyAccount.lua:232 (alleen naam, als vroeger), ClickCast.lua:368.
  UnitName-terugval daar ook via CanAccessText. Grep na afloop: 0 kale aanroepen (positieve controle: FriendMarks.lua:206
  gevonden, die was al afgedekt via Key()). Test offline (scratch fullname_test.lua, de echte functies uit Core.lua) 8/8.
  Of je EIGEN naam ooit secret wordt: NIET gemeten (AFGELEID waarschijnlijk niet). #2 (TOC 16002) en #3 (SuperTrack in
  instances): niets gedaan, Sparring zet ze als Notion-kaartje. Live-datum 1.60.2: onbekend (websearch 21 dec).

## ✔️ (a gedaan 21 dec) MORGEN, ma 21 dec — eerst dit (slot Bouwchat 20-12)
Rob, 20 dec, via Sparring: *"het ziet er goed uit, maar ik wil het graag ook dynamisch kunnen veranderen van rol, bij
what 2 press kan ik al de rol kiezen."* + *"onthoud dit voor morgen want we gaan slapen"*.
1. **(a) Rolkeuze in de Forever Boss guide**, op dezelfde manier als in What to press: zelfde knop/stijl
   (ForeverHowToPlay.lua: ns.IsForeverOrderRoleButtonsOn / ns.ForeverOrderRoleClick). Eerst METEN of die keuze daar
   opgeslagen wordt (en waar); zo ja: de gids deelt die keuze. Nu kiest de gids de rol in ForeverDungeonGuide.lua MyRole()
   (= ns.ForeverGuideMyRole: groepsrol, anders ForeverIsTank / IsForeverHealerBand). De keuze moet daar vóór komen.
   Diagnose: zeg in een bestaande diagnose welke rol en waarom.
2. **(b) Rol-tips op de andere dungeons**, dezelfde aanpak (ronde A tips-xhigh + ronde B mh-research, alleen B's
   "safe" lijst, namen via spell-id/{npc=}), per stap na Robs ja. Proef SM: docs/forever/ROLTIPS_SM_A/B_2026-12-20.md.
3. **(c) Open tests van Rob:** de slaapzak-regel in Do this now (TESTLIJST "20 dec (slaapzak klaar …)") en de schakelaar
   "Damage numbers over enemies" (TESTLIJST "20 dec (schakelaar: schadecijfers …)"; welke CVars Forever kent: `/mh camera`).
Stand 20 dec avond: alles gepusht, laatste commit zie `git log -1`. Live: 5.21.1 (CurseForge + site). Op main sinds 5.21.1,
nog niet uit: slaapzak-regel, schadecijfers-schakelaar, Boss guide v2 (tabs, kaartjes, rol-tips SM). Geen tag zonder
Robs letterlijke go.

## ▶▶▶ 20 dec (Bouwchat 20-12) — de stand
- Robs testuitslag Midnight (via Sparring 20-12): Midnight en Forever starten zonder fouten; zoekbalk `winterveil` en
  `greench` vinden de Codex-kaart; kaart begint met "What is it.". Klacht: `/mh winterveil` opende het Codex bovenaan
  (Weekly reset/Great Vault), hij moest zelf scrollen.
- ✅ GEBOUWD (Sparring 20-12, vaste ja voor bevestigd ongemak): Core.lua `/mh winterveil` (retail-tak) roept na
  `OpenMidnightCodex("weekly")` nu `ns.MH_ScrollCodexToArticle("winter_veil_2026")` aan, dezelfde landing als een klik
  in de zoekbalk (NavSearch.lua r.397). De zoekbalk-landing zelf niet aangeraakt (code gelezen: werkt via
  pendingArticleId; Rob klaagde er niet over). GETEST: Rob via Sparring 20-12 *"midnight versie goed gekeurd :)"*.
- ✅ TESTLIJST Midnight afgevinkt (Rob 20 dec): 20 dec punt 1; 18 dec Codex-kaart punt 1 + 2; 19 dec Midnight-zoekbalk
  en "What is it.". OPEN: 18 dec punt 3 (tekst tegen het spel) en 4 (na 9 jan), 20 dec punt 2.
- ✅ TESTLIJST Forever afgevinkt (Rob 20 dec, *"forever 1 goed"* + screenshot Boss guide): 19 dec Camping punt 1;
  dungeongids Whitemane + Herod/Ravager. Rest open. Rob vindt de Boss guide-layout onoverzichtelijk: Sparring overlegt
  eerst met hem, NIETS bouwen tot er een opdracht is.
- ✅ GEBOUWD: Boss guide nieuwe opmaak (Rob via Sparring 20-12, letterlijk *"toch wil ik een betere layout in deze
  release voor de boss guide"*; Sparring gaf 6 punten). ForeverDungeonGuide.lua: `ForeverDungeonGuideText` geeft nu
  blokken met een `kind` (text/wing/boss/line/warn/tip/note/loothead/loot/section/foot); `Fill` tekent per soort
  (BLOCK_STYLE: inspringing, ruimte, lettertype, bolletje, lijn onder een wing, goud streepje bij een tip). Buit staat
  onder de baas die hem laat vallen (regel 2 = de stats tussen de haakjes van de rol-tekst, kleiner en grijs; in alle 7
  talen 109 van 113 rol-teksten met haakjes, GEMETEN). Waarschuwing = de ENGELSE tekst van de sleutel begint met
  "Do not/Don't/Never" (GEMETEN: 1 van 681 regels, FDG_SM_11_D3). Beide kolommen nu S.Card + S.Scroll (slanke balk; de
  grijze vierkantjes waren de knoppen van UIPanelScrollFrameTemplate, AFGELEID), plus een vervaging bovenaan.
  Gekozen dungeon: S.SetMarked (goud vlak) i.p.v. een uitgeschakelde knop. Geen teksten veranderd. NIET gedaan: een
  knop per wing (koppen met lijn zijn rustiger; meld het als Rob knoppen wil). Test: offline met nep-API (scratch
  guide_test.lua): 28 pagina's, venster voor alle 28 gevuld, 0 fouten; luac OK. Echte opmaak NIET gezien: wacht op
  Robs test (TESTLIJST "20 dec (Boss guide …)").
- ✅ Release 5.21.0 KLAARGEZET, NIET GETAGD (Sparring 20-12, Robs *"ben met je eens dat we klaar zijn voor de release
  maar toch wil ik een betere layout in deze release voor de boss guide"* = ja voor klaarzetten, GEEN tag-go): beide
  toc's 5.21.0, Changelog.lua + CHANGELOG_5210_1-6 (enUS), RELEASE_NOTES.md = docs/CURSEFORGE_5.21.0.md (cmp: gelijk),
  CHANGELOG.md, SITE_SEIN. NOG TE DOEN na Robs letterlijke go, vóór de tag: Rob `/reload` in Forever, dan
  `run build_gather_seed` (proefrun) + `--write`; dan `git tag -a v5.21.0 -m "…"` + push. Forever moet herstarten
  (nieuw bestand ForeverWinterVeil.lua); Midnight: /reload.
- ✅ RELEASE 5.21.0 (Rob via Sparring 20-12, letterlijk *"voor nu GO voor 5.21.0"*). Rob zag de nieuwe bazengids na een
  /reload: *"Dit ziet er veel beter uit, maar kan beter 🙂 maar dat doen we na de release"*. Gather-seed opnieuw: 157
  plekken op 9 kaarten. Tag v5.21.0 op de release-commit. SITE_SEIN = "getagd"; op "staat op CurseForge" zetten zodra
  de CF-API het bestand toont. NA de release (IDEEEN, niets gebouwd): bazengids kan beter (Rob kiest hoe); tips per rol
  tank/dps/healer (Rob: *"we kunnen natuurlijk ook de tank dps en healer tips toevoegen"*).
- ✅ 5.21.0 STAAT OP CURSEFORGE (Robs screenshot via Sparring: beide bestanden "Approved"; run 50597447666 groen;
  GitHub-release met beide zips GEMETEN). SITE_SEIN bijgewerkt; site-chat is door Sparring geseind.
- ✅ GEBOUWD voor 5.21.1: KERSTTHEMA (Rob via Sparring 20-12: *"a en b"*, *"graag ook voor de midnight versie :)"*,
  *"en de kerst sfeer is goed"*). NIEUW `Modules/WinterTheme.lua` (beide toc's, na LevelUpFireworks) + `Media/Winter/*.tga`
  (7 bestanden, gekopieerd uit de kluis E:\ComfyMCP\mh_kerst\00_KLUIS_goedgekeurd via scratch kerst_tga.py; TGA met
  oorsprong linksboven zoals Addon_Icon.tga, teruggelezen = de PNG, GEMETEN).
  A winterjasje 15 dec-2 jan (pc-datum, zoals de Codex-kaart): muts-logo (ns.MHLogoPath; UI.lua titel, Broker
  minimap), hulst + lint ACHTER het hoofdvenster (ns.WinterDecorate in UI.lua en ForeverOverview.lua: alleen het deel
  buiten de rand zichtbaar), sneeuw 5 px onder de knoptekst (ns.WinterSnowButton: Midnight ns.tabButtons, Forever
  S.Button). B aftellen: 31 dec vanaf 22:00 PC-klok (bewust niet de realmklok), klokje MidnightHelperNewYearClock
  (schaalbaar, sleepbaar, rechtsklik = vannacht weg); 0:00 → ns.PlayFireworksShow(3) (nieuw in LevelUpFireworks.lua,
  los van de level-up-schakelaar) via ns.WhenCalm, maar alleen tot 0:15. Schakelaars WINTER_SW / NEWYEAR_SW in
  Settings + Quiet helpers (standaard aan). `/mh xmas` (diagnose) + `/mh xmas test` (doet alsof het 23:59:50 is, zelfde
  code). 7 teksten in 7 talen + esMX (door ons; dungeon/delve/raid-woorden uit REZLUST_CLOSE_TIP). Test: scratch
  winter_test.lua met nep-klok, 16/16 OK; luac OK; lint 0 HARD. HERSTART nodig. Wacht op Robs test (TESTLIJST
  "20 dec (kerst: …)"). Niet gedaan: QuickBar-icoon blijft het gewone logo; versienummer 5.21.1 nog niet gezet.
- 🔧 Kerstthema RONDE 2 (Robs test in Forever, via Sparring: *"volgens mij mis ik dingen, zoals de kerst hulst en mutje
  op de icoon"*; sneeuw over de letters op lage knoppen; /mh xmas en de test werkten). Oorzaak hulst (AFGELEID uit de
  code): de deco hing aan het OnShow-hook van het venster, en ForeverOverview zet daarna zijn eigen OnShow (SetScript wist
  een eerder HookScript). Nu: deco = KIND van het venster (toont/verbergt vanzelf), BOVENOP (level +60, muis erdoor),
  hoeken 56 px waarvan 22 px buiten de rand (~13x6 px hulst binnen; titel x22 en X-knop vrij), lint 6 px óp de randlijn.
  Muts: het hele muts-logo had een ~11% kleiner schild en de muts in een hoek die het ronde minimapknopje wegsnijdt. Nu het
  GEWONE logo + een losse muts (Media/Winter/hat_64.tga, op kleur uitgeknipt uit kluis kerstlogo_vol_1024, scratch
  hat_cut.py) schuin over de rand: minimapknop (LibDBIcon GetMinimapButton, ook als die na de login komt), Midnight-titel,
  QuickBar-MH-knop (nieuw: ns.WinterHatOnButton). logo_hat_128/256.tga weggehaald (Rob via Sparring, letterlijk
  *"ja op jouw advies"*; ze staan nog in de git-geschiedenis en in de ComfyUI-kluis).
- 🔧 Kerstthema RONDE 3 (Rob via Sparring: *"ik vind de muts mooi maar staat net te ver af, verder hoort de hulst in de
  schermen, toch ? en de wat is nieuw heeft niets"*). (1) Muts aan LibDBIcon's button.icon (17-18 px midden in de 31 px
  knop, GEMETEN in Libs/LibDBIcon-1.0.lua r.608-614) i.p.v. de knophoek. (2) Hulst in ELK MH-venster: DialogPopup.lua
  AttachScaling (de deur van alle benoemde MH-vensters) roept ns.WinterDecorate; kleine vensters (<260x160) en het
  nieuwjaarsklokje niet. Hoeken 84 px, 30 px buiten de rand; deco op het frame-level van het venster zelf, dus knoppen
  (ook de X) en kaarten liggen erboven. (3) Lint → effen lijn 2 px (goud/koper), Sparrings advies (Rob reageerde niet
  apart: terugdraaien als hij het niet wil). ribbon_*.tga zijn nu ongebruikt (laten staan: weghalen = Robs ja).
  (4) Changelog 5.21.1 + CHANGELOG_5211_1/_2 (Engels). /mh xmas telt vensters (drawn / too small / closed / off).
  Test nep-klok 20/20 OK. `/reload` genoeg. Versie nog 5.21.0 in de toc; geen tag.
- ✅ RELEASE 5.21.1 KLAARGEZET (Rob via Sparring 20-12, letterlijk *"Nee, is goed zo. Doe maar een go."* na ronde 3 in
  Forever): toc's 5.21.1, Changelog 5.21.1 (CHANGELOG_5211_1/_2), RELEASE_NOTES = docs/CURSEFORGE_5.21.1.md (cmp gelijk),
  CHANGELOG.md, SITE_SEIN, gather-seed 158 plekken op 9 kaarten. Notes eerst naar Sparring ter nalezing; tag v5.21.1 pas
  na Sparrings seintje. Midnight-kant van ronde 3 heeft Rob NIET gezien (alleen Forever).
- ✅ TAG v5.21.1 op 4733211 (Sparring: notes nagelezen, "TAG"; grond Robs go hierboven). Release-actie run 50610508373
  groen, GitHub-release met beide zips (GEMETEN). ✅ STAAT OP CURSEFORGE (CF-API ~10:28 UTC: beide zips, GEMETEN);
  SITE_SEIN bijgewerkt, Sparring seint de site-chat.
- ✅ GEBOUWD: Boss guide v2 deel b/c) rol-tips, PROEF Scarlet Monastery. Ronde A tips-xhigh
  (docs/forever/ROLTIPS_SM_A_2026-12-20.md: 30 tips, 27 met 2+ bronnen) + controleronde B mh-research
  (ROLTIPS_SM_B_2026-12-20.md: 16 BEVESTIGD, 9 ZWAKKER, 1 FOUT Fairbanks-schild = DispelType None, 4 ONZEKER; 29/29
  spell-ids GEMETEN in Forever DB2 71542). In de data alleen B's "safe" lijst (25 regels), als roles = { tank/dps/healer
  = { key, spell-id of {npc=}, … } } in ForeverDungeonGuideData.lua; namen komen uit de client (C_Spell.GetSpellName,
  boss names), dus geen spellnaam-meting per taal nodig. Rol: groepsrol, anders ns.ForeverIsTank / IsForeverHealerBand
  (ns.ForeverGuideMyRole). Labels = client-globals TANK/HEALER/DAMAGER. Blokken rolemine (jouw rol, goud streepje),
  rolemore (klikbaar, f.rolesOpen), roleother. FDG_ROLE_OTHERS + FDG_SM_*_RT/RD/RH: enUS + nlNL door mij; de/fr/es/pt/ru
  (+esMX) door mh-writer. Weggelaten (B): Herod Enrage-%, Divine Shield-duur, Deep Sleep breekt op schade?, Doan
  Polymorph onderbreekbaar?. Test: guide_test.lua (Whitemane-kaart, klik op andere rollen) OK.
- ✅ GEBOUWD: Boss guide v2 deel a) (Rob via Sparring: *"en de boss window volg ik je advies"*). ForeverDungeonGuide.lua:
  blokken dragen nu `part` (wing) en `owner` (baas); Fill maakt een tabrij (S.Button) per wing tussen kop en kaart (kaart
  schuift 28 px omlaag), toont alleen de actieve wing (blokken zonder wing op elke tab), laat wing-koppen weg, en
  klapt kaartjes: open = target/zoekhit (boss of item), anders de eerste baas van de tab; klik op de naamrij (nu een
  Button met highlight) wisselt, die keuze wint (f.openSet, per sessie). Nieuwe target in een andere wing zet de tab één
  keer om (f.autoTabKey). Kaartachtergrond per baas (vlak + goud streepje). Portret in het kaartje NIET: Forever DB2
  Creature heeft 190 rijen zonder deze bazen (GEMETEN, geen display-id) en een PlayerModel in een ScrollFrame knipt niet
  af (AFGELEID); muis-over-3D blijft. Test (scratch guide_test.lua): 28 pagina's + vensters 0 fouten; SM tabs/kaartjes/
  klik gecontroleerd. b/c) rol-tips: tips-xhigh ronde A voor SM loopt (→ docs/forever/ROLTIPS_SM_A_2026-12-20.md),
  daarna controleronde B, dan pas tekst + rol uit talenten.
- ✅ GEBOUWD: schakelaar "Damage numbers over enemies" (Rob via Sparring: *"kunnen we dat als een knop in de settings
  zetten"*). CameraZoom.lua: ns.IsDamageNumbersOn / ns.SetDamageNumbers over 5 floatingCombatText…_v2-CVars; alleen
  namen die de client kent (C_CVar.GetCVarInfo), de stand = CombatDamage_v2 live gelezen, in gevecht wachten op
  PLAYER_REGEN_ENABLED. Settings (Midnight, Toggle zonder rec = niet in "Recommended") + Quiet helpers (Forever, +
  zoekwoorden). `/mh camera` toont nu ook elke naam met zijn waarde of "unknown". SET_DMGNUM_TITLE/_DESC in 8 talen
  (door ons). Test (scratch fct_test.lua, client die één naam niet kent) 10/10 OK. Welke namen Forever kent: NIET
  gemeten, `/mh camera` laat het zien. Daarna klus 2: Boss guide v2.
- ✅ Kerstthema GEZIEN (Rob via Sparring): Forever ronde 3 *"Nee, is goed zo."*, Midnight *"midnight had ik bekeken en
  daar stond de hulst ook goed"*. TESTLIJST "20 dec (kerst: …)": muts, hulst, effen lijn, sneeuw (Forever) afgevinkt;
  de rest open (What's new, kleine vensters, QuickBar, Midnight-tab-sneeuw, klokje, schakelaars, 31 dec, 2 jan).
- ✅ GEBOUWD (na 5.21.1, voor de volgende versie): "slaapzak klaar"-regel in Forever Do this now (Rob via Sparring:
  *"… dat onze rested XP is expired en dat we eventueel onze sleeping bag … kunnen gebruiken als opmerking?"*).
  ForeverCamp.lua BagReadyLine + ns.ForeverCampFireLine (de oude kampvuurregels, ongewijzigd). Volgorde: bij een slaapzak
  ("lie down") > bij een kampvuur > deze herinnering. GEMETEN Forever DB2 71542: 211527 is GEEN toy (Toy 22 rijen),
  Unroll Bag 429961 cooldown 1 uur (ItemEffect CategoryCoolDownMSec 3600000; controle 8690), slaapzak ligt 20 min,
  Well-Rested 429959 duurt 2 uur. De cooldown leest MH uit de client (C_Container.GetItemCooldown), niet uit een getal.
  Nieuw FCAMP_BAG_READY_FMT in enUS/nlNL/de/fr/es/pt/ru + esMX (door ons; "Erholt/Reposé/Descansado/Бодрость" zoals
  FREST_WIN_TITLE). /mh camp: regel "sleeping bag reminder: … — reden". Test (scratch bag_test.lua) 10/10 OK; check_drift 0.
- Controles site-chat (20 dec): (1) deDE Blackrock Depths = "Blackrocktiefen" GEMETEN (gamedata Map 230, Forever
  1.60.1.71542 deDE; positieve controle Map 189 = "Scharlachrotes Kloster"): onze tekst klopt, niets veranderd.
  (2) "Home page" in de 5.21.0-notes: GEMETEN (WindowStack.lua r.26/56) gaat de HOME-knop in Forever naar het
  overzicht (Now). De klikbare Winter Veil-regels staan in HomeDashboard.lua onder "This week in Forever" (venster
  "Midnight Helper Forever"); de knop FWV_OPEN_BTN staat op de "This week"-kaart van Now. In de 5.21.1-notes dus niet
  "Home page" maar die namen. De 5.21.0-tekst op CurseForge blijft staan. De
  addonlijst (## IconTexture in de toc) kan niet per datum wisselen: daar geen muts. Sneeuw: 4 px óp de bovenrand (3 px
  erboven, 1 px erin). /mh xmas meet nu wat GETEKEND wordt (IsVisible). Test nep-klok 19/19 OK. Weer HERSTART (nieuw plaatje).

## ✔️ (gedaan 20 dec) zo 20 dec — eerst dit (Sparring 19-12, slot Bouwchat 19-12)
Rob over de release, 19 dec: *"Dat wordt idd morgen."* Dat is GEEN go voor een tag: de tag komt pas na zijn testronde,
met zijn letterlijke zin.
1. **Robs korte testronde** (TESTLIJST "19 dec …"): Codex-kaart Winter Veil (Midnight), zoeken op `winterveil` (Forever +
   Midnight), `/mh play` kampbuff (Camping "Clashes") + gratis riding (paladin/warlock), één dungeontip (bv. Whitemane),
   Riptide of Power Infusion.
2. Daarna **release 5.21.0 voorbereiden**: versie in de toc, Changelog (CHANGELOG_5210_*, Engels), RELEASE_NOTES =
   alleen spelersdingen (geen /mh selftest e.d.), docs/CURSEFORGE_5.21.0.md byte-gelijk, SITE_SEIN bijwerken.
   Class-teksten (Riptide/Power Infusion/Soul Warding): class_check + controleronde zijn 19 dec gedaan (schoon).
3. **Wachten op Robs letterlijke go** via Sparring. Geen tag zonder.
Stand 19 dec avond: alles gepusht, laatste commit zie `git log -1`. addon_watch (Tools, buiten de repo) maakt morgen om
07:15 zijn eerste kopie (52 MB); diffs pas vanaf de volgende nieuwe versie van een addon.

## ▶▶▶ 19 dec (Bouwchat 19-12) — de stand
Rob reist terug uit Londen; vragen via Sparring 19-12. Ochtend: pull 6336d89 → 150413f (19 commits, cloud-chat 18 dec + wachters).
- ✅ Stap 1 (Sparring 19-12): check_drift = 0 drift in alle talen (GEMETEN), niets te repareren.
- ✅ Stap 2: de 26 FWV_-teksten (Forever Winter Veil) vertaald in deDE/frFR/esES/ptBR (`Translations2026.lua`), ruRU
  (`ruRU.lua`) en 3 esMX-regels (`esMX.lua`). Geen itIT (Forever heeft geen Italiaanse client). Alle spelnamen GEMETEN
  19 dec (wago Forever 1.60.1.71542 + Wowhead Forever-tooltips per taal): tabel in `docs/forever/WINTERVEIL_NAMEN_METEN.md`.
  locale_probe: alle 5 talen OK; check_drift 0; Lua OK. Wacht op Robs test (TESTLIJST "18 dec (Winter Veil-gids)", laatste punt).
- ✅ Metzen: twee plekken, Searing Gorge én Tanaris (mh-research-a 19 dec: Wowhead Forever npc-pagina "Searing Gorge (4)
  and Tanaris", Wowhead Forever-gids 13 dec, warcrafttavern, bytetavern + 5 databases). De tekst klopt, blijft staan.
  (Mijn eerdere "alleen SG" kwam uit de tooltip, en die toont maar één zone.) OPEN: of beide tegelijk actief zijn.
- ✅ Stap 3 uitgezocht, NIET gebouwd: de machine is de PX-238 Winter Wondervolt, "just outside Powderfuse Port",
  Riverglades 77.8,56.2 (alleen warcrafttavern + 1 spelerreactie; geen 2e bron met coördinaten). Geen object- of npc-id
  gevonden. Horde mag hem waarschijnlijk gebruiken (AFGELEID: neutrale haven). Is NIET quest 8827 (die geeft de
  Operator in de steden).
- ✅ Stap 4 GEBOUWD (Sparring 19-12: Robs vaste ja voor bevestigde fouten met advies, 30 nov). Bron: Blizzard
  Forever-hotfixes 17 + 18 dec, zelf gelezen. (1) Camping: regel "Clashes" = de kampbuff geeft 0, blijft staan en werkt
  weer; Camp Chair + Leader of the Pack (SpellName 17007/24932 per taal GEMETEN). ForeverHowToPlay.lua + 7
  `ForeverHowToPlay_*.lua`. ForeverCamp.lua zelf nagelezen: kijkt alleen óf een aura er is, geen "botst"-tekst: blijft.
  (2) Apprentice Riding gratis: FDONOW_RIDE_PALADIN_FMT / _SAVE_PALADIN_FMT / _FELSTEED_FMT in enUS, nlNL en
  `ForeverClassQuests_{de,fr,es,esMX,pt,ru}.lua`, plus de warlock-regel op 40 in ForeverHowToPlay (8 talen). NPC-namen
  per taal GEMETEN (Wowhead Forever 928/246378/5495/3326); plaatsnamen uit de bestaande Charger-regel. Niet gezegd HOE
  (gesprek of quest: niet gemeten). Pijl naar die NPC's: later. ⚠️ locale_probe ziet `ForeverClassQuests_*` niet (leest
  alleen de retail-toc; die bestanden draaien alleen in Forever): dat was al zo. TESTLIJST "19 dec (Camping en gratis
  Apprentice Riding …)".
- ✅ Wachtlijst NIEUWE SPELERTEKSTEN (Rob via Sparring 19-12: *"Ja op advies"*): 9, 12, 13, 14, 15 GEBOUWD in enUS, nlNL,
  `ForeverClassQuests_{de,fr,es,pt,ru}.lua` + esMX (2 regels) en `ForeverDungeonGuideData.lua` (does-lijsten, buit-rij
  17719). 12 zegt eerlijk dat gidsen het oneens zijn waar het boek ligt. Questnaam 96800 per taal GEMETEN. 10 + 11 NEE,
  20 + 21 LATER. IDEEEN + TESTLIJST "19 dec (dungeongids: wachtlijst 9 en 12-15)".
- ✅ Klus A (Sparring 19-12): 4 achterlopende regels rechtgezet (aeed71e) + speltips 6-12 op GEBOUWD (100b11b).
  Open met Robs ja, niet bouwbaar: aftelcijfer geel/rood wacht op Robs `/mh partytargets colorprobe`.
- ✅ Klus B, disenchant-drempel: A (Sonnet) en B (Opus) eens: Forever heeft GEEN skill-drempel (DB2 71542 0 op alle 54
  rijen, maar ook Classic Era heeft 0 mét drempel, dus het bewijs zijn de tests van Kaychak 1 nov en We Ding Again 8 nov).
  MH klopte; alleen de onderbouwing in ForeverDisenchant.lua r.11-17 verbeterd, spelertekst ongewijzigd. What to
  Disenchant toont volgens zijn CurseForge-pagina ook geen drempel. Robs test (zou het beslissen): alt met Enchanting 1,
  groen/blauw item level 50+, Disenchant.
- ✅ Grote klus "alle classes kloppend maken" (Sparring 19-12): Priest-releasepoort was al AF (ebf1c28, 13 dec). Open
  was de class-tuning van 15 dec (Kaivax forum 2447984 + hotfixpagina 15 dec). GEMETEN (wago 71427 → 71542, zelf + ronde A):
  Riptide cd 12 → 8 s en Chain Heal-bonus 25 → 50%, Soul Warding −15 → −60%, Power Infusion 2 nieuwe effecten op de caster.
  GEBOUWD in 8 talen (ForeverHowToPlay + FHOWTO_EARLY_PINF_FMT): Riptide-regel (was onwaar), Power Infusion "on a caster:
  you always get it too", Soul Warding "60% less mana". class_check 0 FOUT; controleronde (mh-research-a) alle 8 talen OK.
  Niet veranderd (MH zegt niets onwaars, alleen onvolledig): Paladin (Holy Shock, Oath of Light, Illumination, Light's
  Vigil), Warrior (Spearing Strike geeft nu Rage, Mortal Strike 150%, Enrage, Iron Will), Shaman Purification/Tidal
  Focus/Mana Tide, Penance. TESTLIJST "19 dec (class-tuning 15 dec …)".
- ✅ Gat in 4c55dca (site-chat vond het, via Sparring): FWIW_RIDING_B en NEWC_FIVE_5_PALADIN gaven nog "100 gold / niet
  zeker" voor paladins. Systematische grep (enUS, Modules/Forever*, alle Locales; positieve controle: 60 treffers op
  Grayson/Zevrost in 18 bestanden): 2 sleutels × 8 talen aangepast. Rest gelezen en goed: generieke riding-regels (andere
  classes betalen nog), warlock-regels (al gratis), Camping-teksten (al in 4c55dca). SITE_SEIN bijgewerkt.
- ✅ Rob test Winter Veil (Horde): venster + pijl werken (stap 2 → Kaymard via de flight master in The Barrens).
  FWV_METZEN in 7 talen: "He is listed in Searing Gorge and in Tanaris: go to the nearest one first." (OPEN: beide
  tegelijk actief?). NIET gedaan, gemeld aan Sparring: alle FTRAVEL_*-labels beginnen bewust met een kleine letter
  (ze staan ook midden in zinnen: FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN), dus "the flight master: …" bovenaan de pijl
  en "1. the flight master in …" in het routevenster. Een hoofdletter raakt alle routes en alle talen.
- ✅ Hoofdletter GEBOUWD (Rob via Sparring 19-12, letterlijk *"Allebei, ja."*): `ns.CapFirst` in Core.lua (eerste letter,
  ASCII + tabel Latin-1 à-þ/œ + Cyrillisch а-я/ё; een |c-kleurcode vooraan blijft staan; secret/niet-string = ongewijzigd).
  Gebruikt in NativeArrow.lua (t.name vooraan de pijlregel) en ForeverTravel.lua r.1917 (routevenster). Teksten zelf
  ongewijzigd: in zinnen (FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN, ForeverTravelSentence) blijft het klein. Test
  (scratch capfirst_test.lua, leest Core.lua zelf): 13/13 OK. Wacht op Robs test.
- ✅ Zoekbalk, hele soort (Sparring 19-12, onder Robs "we moeten het kunnen vinden …"): GEMETEN dat de Forever-zoekbalk
  NavSearch's CMD_KEYWORDS nooit zag (Forever gebruikt alleen ForeverSearchIndex). Nu een veld `words` per commando in
  CommandList.lua; ForeverOverview SearchRows en NavSearch lezen het allebei. Test (scratch search_words_test.lua, leest de
  echte CommandList.lua): 47/47 in Forever zichtbare commando's vindbaar met een spelerswoord buiten de commandonaam. De 7
  "onbekende" openers (travel, ghost, mail, wear, zonetip, questiedb, charkey) zijn GEMETEN diagnose-/schakelcommando's,
  geen eigen vensters; ghost-venster en mail-envelop gaan vanzelf open, hun schakelaar staat in Quiet helpers (zoekbaar).
  Woorden alleen Engels: het label is de vertaalde beschrijving, dus de eigen taal zoekt via het label.
- ✅ Winter Veil vindbaar (Rob via Sparring 19-12, letterlijk *"Ja, en we moeten het kunnen vinden, natuurlijk, als ik
  het in de zoekbalk zet en zoek op winter veil"*): ForeverWinterVeilRows geeft onClick (ns.ForeverWinterVeilOpen, nieuw,
  opent ook buiten het feest; het venster zegt dan "not on"). HomeDashboard tekent zo'n regel als link; ForeverOverview
  "This week"-kaarten (Now + week-pagina) krijgen een knop FWV_OPEN_BTN onder de tekst. Forever-zoekbalk: eigen rij
  (Engelse woorden + FWV_WIN_TITLE/INTRO/GREENCH = clientnamen per taal); context FWV_OPEN_BTN of FWV_SEARCH_OFF.
  Midnight Codex searchKeys + "winterveil" + Greatfather per taal. Rob: rare-knop gaf geen fout meer ("ik kreeg dit keer
  geen foutmelding"); of hij ook target, vraagt Sparring na.
- ✅ GETEST 19 dec (Rob via Sparring: geen fout + op "werd hij echt je target?" letterlijk *"ja"*) — Rare-venster Target-knop (Rob 19 dec ~19:12, BugGrabber Forever: ADDON_ACTION_FORBIDDEN TargetUnit, self =
  MidnightHelperForeverRareTarget, unit nameplate7, geen MH-regel in de stack). GEMETEN: de enige MH-secure-knop met een
  tweede template (UIPanelButtonTemplate); ForeverPartyPanel targett met een kale SecureActionButtonTemplate en werkt.
  AFGELEID: de scripts van UIPanelButtonTemplate besmetten de klik (ook waarom de macrotext van 5 dec faalde). GEBOUWD:
  kale secure knop, look met textures + fontstring, geen scripts; `/mh rares why` toont wat de knop vasthoudt.
  NIET bewezen tot Rob klikt (TESTLIJST "19 dec (rare-venster …)"). Bijvangst ForeverPartyPanel "secret boolean"
  (15 dec): al gerepareerd, r.724 `issecretvalue(s)` vóór de vergelijking (GEMETEN).
- ✅ Winter Veil-uitleg GEBOUWD (Rob *"Allebei, ja."*): ronde A (Sonnet) + B (Opus) los, alleen wat B BEVESTIGDE.
  Nieuw FWV_WIN_INTRO (periode 15 dec - 2 jan: DB2 Holidays 141 + Blizzard News 15 dec; Greatfather Winter in IF/Org;
  cadeaus 25 dec), als eerste blok in het scrollgebied (ForeverWinterVeil.lua Fill). Beloningen in de staptekst: Treats
  → Gift Pack 17727; Greench-reeks → laatste quest Special Gift 17726; Metzen → 5 Preserved Holly 21213; gifts + "A Winter
  Veil Gift" 286210 (inhoud onbekend). WEG omdat B ze niet in Forever kon bevestigen: "one of six holiday recipes"
  (FWV_GREENCH) en "Cooking 300" (FWV_HERO → "for a master cook", de questtekst). Itemnamen per taal GEMETEN (ItemSparse
  71542). 7 talen + esMX-regel. Midnight Codex: "What is it."-alinea in enUS + nlNL.
- ✅ Codex Winter Veil-kaart VERTAALD (Sparring 19-12; Robs "Ja en bouw maar vast iets" + "Allebei, ja."): mh-writer,
  de/fr/es/pt/it in Translations2026, ruRU, esMX (BODY; Founder's Point en meer woorden anders). Namen GEMETEN retail DB2
  12.1.7.71586 + Wowhead-tooltips (lijst in het commentaar boven de blokken). Engels gebleven (niet gemeten): Holly
  Twinklebright, Jolli Maxiboom, Hobbs Copperpinch, Guardian of the Tree, Tree-fense. locale_probe: alle 7 OK (zelf).
  Let op: Stolen Present/Gently Shaken Gift hebben meerdere items met dezelfde Engelse naam (gekozen 116762/286667).

## 🎄 18 dec (cloud-chat, Rob uit Londen): Winter Veil-gids GEBOUWD, wacht op Robs test
Rob rechtstreeks, 18-12: *"Begin maar met maken zover je kan"*. NIEUW: `Modules/ForeverWinterVeil.lua` (alleen Camelot-toc), `/mh winterveil` (VENSTER, Forever-stijl; `why` = diagnose, `go <n>` = pijl), rijen op de startpagina via `ForeverWeek.lua` (`ns.ForeverTodayEvents`, `ns.ForeverWinterVeilRows`), 18 FWV_-teksten in enUS + nlNL. De andere 5 talen vallen terug op Engels (clientnamen niet gemeten). GEMETEN: lint 0 HARD, Lua 5.1-syntax OK op 5 bestanden; Proefrun met nagebootste spel-API: `why`, venster, `go`, rijen draaien zonder fout (echte opmaak ongetest). NIET gedaan: `check_drift` (geen `lua`), in-game test, release/tag, namen per taal meten (wago/wowhead geblokkeerd in de cloud: zie `docs/forever/WINTERVEIL_NAMEN_METEN.md`). MIDNIGHT (retail), 18-12 *"Ja en bouw maar vast iets"*: Codex-kaart `winter_veil_2026` (categorie weekly, alleen 1 dec - 9 jan via nieuw `showWindow`-veld in `MidnightCodexData.lua`), `/mh winterveil` opent op retail het Codex; alleen tekst, GEEN pijl/coördinaten (bronnen spreken elkaar tegen; weggelaten: namen Snowflake-verkopers, level Greench, uur cadeaus). Bronnen: Wowhead-gids (17-12), MMO-Champion, wow.gg, ExpCarry; niets in de client gemeten. GameNews NIET aangepast: `ev_winterveil_26` is een Retail-regel met Retail-tijd en hoort niet in Forever. OPEN voor Rob: uur cadeaus 25-12, quest 99145, Metzen-plek, Khole-cluster, Horde-Operator, titel/eventID van Winter Veil in `/mh week`. Pins met `cand`/`approx` zijn kandidaten of midden van een stuk.

## ☁️ Voor een cloud-chat tijdens Londen (17-19 dec)
Rob, via Sparring 17-12: *"alles staat dan in de github ?? zodat ik als ik de kriebels onderweg krijg we iets kunnen
doen ??"* De pc staat uit. Een cloud-chat (claude.ai/code, env "Midnight Helper") heeft GEEN geheugen en GEEN helpers.
- Lees eerst `CLAUDE.md`, dit blok en "🛑 STAND BIJ HET AFSLUITEN, 17 dec" hieronder.
- Praat Nederlands met Rob, korte simpele zinnen. Zeg per bewering GEMETEN of AFGELEID.
- Geen release of tag zonder Robs letterlijke zin. Geen class-teksten naar spelers zonder schone class_check + controleronde.
- Clientnaam-regel: in de/fr/es/pt/it/ru de naam die DIE client toont; enUS en nlNL Engels. nl altijd "spells", nooit "spreuken".
- Nieuwe spelertekst: feiten in 2 onafhankelijke rondes (zonder helpers: zelf 2 bronnen), 7 talen, `check_drift`,
  lint (`tools/lint_addon.py`) als laatste vóór de commit, TESTLIJST + deze handoff in dezelfde commit.
- In-game testen kan niet: alles is "wacht op Robs test".
- De shell-hook (bash_guard) en de Windows-paden gelden niet in de cloud. Push met `git push -u origin <branch>`, nooit force.
- Kleine klusjes die wél kunnen: wachtlijst-punten met Robs ja (lijst "NIEUWE SPELERTEKSTEN" hieronder), de Winter
  Veil-gids bouwen als Rob dat zegt (voorstel: `docs/forever/WINTERVEIL_B_2026-12-17.md`).

## 🔴 VASTE REGELS TEGOED SPAREN — sinds 3 dec 2026 (elke bouwchat leest dit)

Rob via Sparring 03-12, letterlijk: *"ja doe 1 en 2 maar"*. Aanleiding, GEMETEN met session-report 26 nov-3 dec:
helpers 40% van alle tokens, mh-research alleen al 36% (gem. 18 mln tokens per opdracht); de rest vooral bouwchats die
groeien tot ~900k context (elke stap herleest alles; één beurt Bouwchat 02-12 = 1,26 mld = 16% van de week).
1. **Wissel rond 220-250k context, vóór het automatisch samenvatten (grens 300k, globale autoCompactWindow).** Werk
   deze handoff bij en laat de ingang ("Master-PC MH") je opvolger starten; Rob klikt Allow (geheugen
   successor-chat-via-ingang). NIET leunen op automatisch samenvatten. Rob via Sparring 03-12, letterlijk: *"Laat wat
   erop houden dat ik gewoon altijd even op de knop druk. Ik denk dat dat het meest veilig is, dat ze dan ook het meest
   compleet zijn."*
2. **Helpers kleiner inzetten.** Eén afgebakende klus per helper (bv. één class, niet vier). Ronde A feiten (id's,
   levels, prijzen, plekken) via `mh-research-a` (Sonnet, high; nieuw 3 dec); ronde B en tactisch advies (Wat druk je in,
   noodknoppen) blijven `mh-research` (Opus). Geef helpers alleen de bestanden/regels die ze nodig hebben, nooit
   "lees alles".

## ▶▶▶ 17 dec (Bouwchat 17-12) — de stand

Rob is 17-19 dec in Londen; push na elke ronde. Sparring 17-12 = session_01AezjgjHxoeqjZ1fdFV8Fdg.
- Ochtendronde: werkmap schoon, pull 48d769f → 6adf859 (API-wachter 0 MOET GEFIKST; nachtcontrole: snapshot achter).
  `run event_snapshot --write` gedaan (live 71423, ptr 71238, forever 71427; GEMETEN).
- ✅ R9 (ST, BRD) A+B KLAAR + GEBOUWD: alleen FDG_BRD_16_D2 (Plugger: zakkenrollen of stelen van zijn tafel, niet "too
  many mugs"; WFDB 12 dec + Icy Veins 7 dec). B wees de 4 ONZEKER van A af (ST_1 stun GEMETEN WFDB, BRD_15 quest bestaat,
  BRD_18 timer: 4 bronnen).
- ✅ R10 (DIRE) A+B KLAAR + GEBOUWD: FDG_DIRE_12_D3 tribute-kist (elke reset kost een Rare-item, Kromcrush op zijn post
  ook; Wowhead Forever-tests 28 nov, timesaver 16 dec; NIET door Blizzard bevestigd). ⚠️ Op 29 nov koos Sparring nog
  "DIRE_12_D3 ongewijzigd, tribute zonder kistgetallen" (archief r.4543); de nieuwe tekst noemt ook geen getallen en
  die tests kwamen pas daarna. 3 nieuwe spelerteksten → wachtlijst punt 16-18.
- Beide: 7 talen zelf (Kromcrush-namen uit de `names`-tabel van de datafile), check_drift 0, lint 0 HARD, Lua OK
  (GEMETEN). TESTLIJST "17 dec (dungeongids: controleronde Blackrock Depths + Dire Maul)".
- ✅ Disenchant-klus (Sparring 17-12, Rob letterlijk: *"ja doe maar, testen hieran wordt pas later :)"*): 1) GEBOUWD,
  `ForeverDisenchant.lua` deel 1b: "Disenchant next" + Ctrl+Shift-klik slaan items in een equipment set en met een niet
  verzamelde look over; reden in de itemtooltip (client-woorden) en `/mh disenchant` (+ `keep on|off`). API's GEMETEN in
  Forevers API-documentatie (wow-ui-source forever 71427), GlobalStrings GEMETEN (DB2 71427). NIET gemeten: of Forevers
  wardrobe gear een look geeft (zie de "no look data"-teller). IDEEEN + TESTLIJST "17 dec (disenchant: set-items en
  looks bewaren)". 2) tekstvoorstel = wachtlijst punt 19. 3) geparkeerd (Sparring, Notion).
- ✅ R11 (BRS) A+B KLAAR + GEBOUWD: BRS_1_D3/3_D2/10_D3 "Can drop" (de gems zijn een kans), BRS_5_D2 Mother's Milk
  zet vast i.p.v. stun (DB2 16468). 7 talen + esMX zelf. Valthalak = wachtlijst punt 20.
- ✅ R12 (SCHOLO, STRAT) A+B KLAAR: 0 correcties (B wees A's twijfels af: "Powerful Seaforium" GEMETEN Blasting 300,
  Encasing Webs root GEMETEN, 45 min blijft). 2 nieuwe spelerteksten = wachtlijst 21-22.
- 🏁 DUNGEON-CONTROLERONDE ROND (R1-R12, alle 35 dungeons). Wacht op Rob: wachtlijst NIEUWE SPELERTEKSTEN punt 9-22
  (punt 5-8 al gebouwd) + TESTLIJST 16 en 17 dec.
- ✅ Robs antwoord op de wachtlijst (via Sparring 17-12, letterlijk *"1 en 2 ja"*): 16 + 22 GEBOUWD (Dire Maul
  FDG_DIRE_12_D4 BoP-loot alleen voor aanwezigen, "Binds when picked up" per taal = GlobalString ITEM_BIND_ON_PICKUP,
  GEMETEN DB2 71427; Stratholme STRAT_11_D1 "at 40% health"). 17 + 18 NEE. 20 + 21 LATER (na Londen). 19 pas na 3-5
  metingen van Rob. 9-15 nog NIET beantwoord.
- ✅ Winter Veil-gids ronde B KLAAR (Rob via Sparring: *"1 en 2 ja"*, alleen onderzoek, NIET gebouwd): zie hieronder.

🛑 **STAND BIJ HET AFSLUITEN, 17 dec (Bouwchat 17-12)** — Rob is tot en met 19 dec in Londen; pc uit (Rob via Sparring:
   *"waneer jullie klaar zijn mag de pc uit"*). Werkmap schoon, alles gepusht (zie `git log -1`). Geen release.
   **Gebouwd vandaag (alles wacht op Robs test, TESTLIJST "17 dec …"):** dungeon-controleronde R9-R12 (BRD Plugger, DIRE
   tribute-kist + BoP-regel, BRS gems "Can drop" + Mother's Milk, STRAT Dathrohan 40%); disenchant bewaart set-items en
   niet verzamelde looks (`/mh disenchant keep on|off`); event-snapshot bijgewerkt.
   **Wachtlijst NIEUWE SPELERTEKSTEN (hieronder, punt 9-22), Robs antwoorden 17 dec:** 16 + 22 gebouwd; 17 + 18 NEE;
   20 + 21 LATER (na Londen); 19 pas na 3-5 metingen; **9-15 nog niet beantwoord**.
   **Winter Veil-gids, ronde B** (`docs/forever/WINTERVEIL_B_2026-12-17.md`, mh-research; liep tegen de beurtengrens,
   verslag daarna afgemaakt):
   - A klopt grotendeels (Holidays 141: 15 dec 06:00 – 2 jan 06:00 realmtijd, GEMETEN DB2 71427). Fouten in A: Metzen
     staat in Searing Gorge 68.8,34.2 óf Tanaris 73.4,48.1; Horde-keten lvl 10 = Furmund → Sagorne Creststrider 13417
     (Orgrimmar 38.6,36.2, niet TB) → 7061 → Cairne; er zijn 10 Smokywood-verkopers in 5 steden (IF, SW, Org, TB, UC) +
     startquests 7023 SW, 7021 TB, 7024 UC (verkopers GEMETEN, quests AFGELEID).
   - OPEN: het uur van de cadeaus op 25 dec (niet in de client); wie quest 99145 geeft en wat in item 286210 zit;
     id van Carefully Wrapped Present.
   - MH nu (GEMETEN): de GameNews-regel `ev_winterveil_26` staat alleen in de retail-toc, niet in
     `MidnightHelper_Camelot.toc` (zelf nagemeten 17 dec: ForeverWeek r.99 en ForeverVendorSpots r.105 wel, GameNews
     niet); Forever toont Winter Veil alleen via de feestdagregel in `ForeverWeek.lua`.
   - **Bouwvoorstel (middel):** nieuwe `Modules/ForeverWinterVeil.lua`, alleen in de Camelot-toc na ForeverVendorSpots;
     aan/uit via de feestdag uit C_Calendar (reserve: venster Holidays 141); pijl `ns._mhRouteOwner = "winterveil"`;
     pins zoals ForeverVendorSpots. ~10 kaarten (banner, lvl 1 Winter's Presents, lvl 10 Greatfather + Treats + Reason
     for the Season per kant, lvl 30 Greench, lvl 40 Metzen, Cooking 300 Hero of the Day, 25 dec cadeaus + 99145,
     verkoper-pins). ~16-20 enUS-teksten + 6 talen, ~30 coördinaten, spelnamen per taal nog meten. Engelse
     conceptteksten in het verslag.
   - **Rob meet in het spel:** uur van de cadeaus op 25 dec (EU, kijk rond 00:00 en 06:00); Stormwind-plek Khole/Guchie;
     waar Metzen staat; wie 99145 geeft + inhoud 286210; level op 7043/6983; titel/eventID in de ForeverWeek-debug.
   - Bouwen pas op Robs ja (via Sparring). Krap voor 25 dec: kan in een cloud-chat (zie ☁️-blok bovenaan).
- Ideeën zonder vraag (This week-datum, slaapzak andere characters) pas na Londen met Rob.
- 📨 Sparring 17-12 alleen via de LOKALE SendMessage (to: "Sparring 17-12"); de remote send_message geeft Rob een
  "Allow once"-vraag.

## ▶▶▶ 16 dec (Bouwchat 16-12) — de stand

✅ **5.20.0 STAAT OP CURSEFORGE** (Bouwchat 16-12 (6), GEMETEN 16 dec ~21:12 UTC): Rob via Sparring, letterlijk *"go
   voor 5.20.0"*; (5) tagde v5.20.0 op 06b2d3b; release-run 49904392108 success; CF-API: 10364350 MidnightHelper-v5.20.0.zip
   en 10364372 MidnightHelper-v5.20.0-forever.zip, beide status 4. SITE_SEIN bijgewerkt (blok + 6 losse regels).
   Gather-seed en `/mh selftest` zijn NIET gedaan vóór de tag (go kwam zonder; Sparring: niet blokkeren).
   b57d1a6 heeft per ongeluk de commit-tekst van 06b2d3b (inhoud: SITE_SEIN "getagd" + handoff); bewust zo gelaten.

🛑 **STAND BIJ HET AFSLUITEN, 16 dec laat (Bouwchat 16-12 (6))** — Rob is 17-19 dec in Londen; pc uit tot zaterdagavond of
   zondag. Werkmap schoon, alles gepusht (zie `git log -1`).
   **Rij voor de volgende bouwchat:**
   1. Dungeon-controleronde verder met **R9** (ST 1096-1158, BRD 1159-1293), dan R10 DIRE, R11 BRS, R12 SCHOLO + STRAT.
      Werkwijze en brief-sjablonen: `docs/forever/DGCHECK_BOUW_2026-12-16.md`. R1-R8 klaar (R8 B: alleen Gizlock gebouwd).
      ⚠️ Regelnummers in de rondelijst schuiven: R8 verplaatste een blok binnen MARA (aantal regels gelijk).
   2. **Winter Veil-gids voor Forever** — Notion-kaartje "Forever: Winter Veil-gids (quests, cadeau 25 dec, Smokywood,
      pijl)": https://app.notion.com/p/4383ebab867e814ebc99e19e06e2db57. Rob via Sparring, letterlijk: *"Ja, zet het idee
      maar klaar. Kijk even of het haalbaar is"*. Ronde A gedaan (haalbaar, klein tot middel); quest-id's, NPC's en open
      punten voor ronde B staan op het kaartje. Rob mat dat C_Calendar Winter Veil toont in Forever. Plan Sparring:
      zondag ronde B, bouwen, testen, begin volgende week een kleine update.
   3. Wachtlijst nieuwe spelerteksten voor Rob: zie "NIEUWE SPELERTEKSTEN" hieronder, punt 12-15 zijn nieuw (R7 B, R8 B).
   **Ideeën, nog NIET gevraagd om te bouwen (na Londen met Rob wegen):**
   - "This week" (Forever, `ForeverWeek.lua`, holiday-regels uit C_Calendar): Robs screenshot toont "Feast of Winter Veil
     (until 2/1)" en "Call to Arms: Arathi Basin (until 22/12)". Een US-speler leest "2/1" als 1 februari. Voorstel: de
     einddatum met de maandnaam van de client, bv. "until 2 Jan".
   - Slaapzak: andere characters bij Rix Xizzix kopen (nog niet in het spel getest).

🧭 **SLAAPZAK-PIJL VIA DE PASSAGES — GEBOUWD (Bouwchat 16-12 (6)), voor de volgende versie, wacht op test.** Rob via
   Sparring (zijn zin in IDEEEN) + rechtstreeks: *"polestar gaf wel de juiste richting"*, *"zygor gaat voor"*.
   `Modules/ForeverClassQuests.lua`: `p.doors` (lijst tussenpunten; `NextDoor` kiest het eerste punt waar je nog niet
   voorbij bent; `WatchDoor` loopt ze af; `d.say` = chatregel bij dat punt; `ZoneText` vult 1 of meer zonenamen in).
   Punten in het `SB`-blok: Zygor (pad 51.02,52.41 + 46.10,53.58; dam 40.61,13.54 + 49.50,13.38; kar Hillsbrad 87.58,47.88)
   en Polestar-KANDIDATEN (rand kamp Stonetalon 39.9,52.2; rivieroever Wetlands 64.4,79.4). Tips per kant (Alliance litter,
   Horde figurine). 7 talen zelf, check_drift 0, Lua-syntax OK (GEMETEN). AFGELEID, niet in het spel gezien: of "voorbij"
   bij de rivieroever goed kiest. TESTLIJST "16 dec (slaapzak: pijl via de passages)".
   ✅ R8 B KLAAR + GEBOUWD (Bouwchat 16-12 (6)): Tinkerer Gizlock (npc 13601) staat nu tussen Razorlash en Vyletongue,
   `part = "FDGP_PURPLE_SIDE"` (DB2 DungeonEncounter OrderIndex 1500, CQ 9 dec; de MEASURE-noot is beantwoord). Geen
   teksten veranderd. ZF en ULDA kloppen (B vond CQ 7 nov + IVC 3 dec voor ZF). ULDA_8 MEASURE (aantal spelers op het
   altaar) blijft open. Rotgrip/Theradras: niets. Optionele nieuwe tekst MARA_L5 = punt 15 van de wachtlijst.
   R7 B: niets te bouwen; 3 nieuwe spelerteksten (Doan "Past Due", Whitemane/Mograine-loot, SM_L7 vertraging) = punt 12-14
   van de lijst "NIEUWE SPELERTEKSTEN" (wacht op Rob).

📦 (oud) **RELEASE 5.20.0 KLAARGEZET, NIET GETAGD (Bouwchat 16-12 (5))** — Sparring 16-12; Rob, letterlijk: *"ik wil vanavond
   een update uitbrengen omdat ik een paar dagen weg ben :)"* = nog GEEN go. Tag alleen met Robs letterlijke zin.
   - Klaar: beide .toc 5.20.0; Changelog.lua + CHANGELOG_5200_1 t/m _6 (enUS); RELEASE_NOTES.md = docs/CURSEFORGE_5.20.0.md
     (met Robs regel over Londen en Winter Veil, onderaan); CHANGELOG.md; SITE_SEIN (status "alleen op main");
     CURSEFORGE_DESCRIPTION.md (rondleiding, Legacy-klik, raids + nagekeken gids, groepspaneel-kleur, afstand/alarm/schild).
   - Sparring akkoord (16-12): Legacy-knop laten staan (Rob testte hem, 5 vinkjes), geen beta.
   - Na Robs go, vóór de tag (RELEASE_CHECKLIST): Rob `/reload` in Forever → `run build_gather_seed` (proefrun) →
     `--write`; Rob `/mh selftest`; dan `git tag v5.20.0` + push tag; daarna SITE_SEIN naar "getagd"/"staat op CurseForge".
   - Sparring 16-12 (Rob: *"ga nog maar even door …"*): rondes gaan door naast de klare release. Komt Robs go midden in
     een ronde: stap afmaken of terugzetten (werkmap schoon, lint 0 HARD), dan HEAD taggen; B-bevestigde teksten mogen mee.
     R7 B loopt (Bouwchat 16-12 (5)); daarna R8-R12.
   - Perk-zin gerepareerd (Sparring: advies is neutraal): "The tooltip also gives a short tip for your first perk." in
     RELEASE_NOTES = CURSEFORGE_5.20.0, beschrijving en CHANGELOG_5200_3.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (6))** — laatste commit: zie `git log -1` (na 1744355).
   1. ✅ **5.20.0 GETAGD** (Rob via Sparring 16-12, letterlijk: *"go voor 5.20.0"*): tag v5.20.0 op 06b2d3b, gepusht
      16 dec 21:04 UTC; release-run stond toen "queued". TE DOEN: run nakijken
      (`api.github.com/repos/Huijting/MidnightHelper/actions/runs?per_page=3`: groen?), dan CurseForge-API
      (`curseforge.com/api/v1/mods/1528577/files`): twee bestanden (gewoon + -forever)? Dan SITE_SEIN naar "staat op
      CurseForge" + Sparring melden. ⚠️ NIET gedaan vóór de tag: gather-seed opnieuw bouwen (Rob was niet in Forever
      voor een /reload; de oude seed van 5.19.0 zit erin) en `/mh selftest` (alleen in het spel). Lokale package.ps1 niet
      gedraaid; de GitHub-run pakt zelf.
   2. **Dungeons verder met R7 (Scarlet Monastery)**. Bouwchat (5) startte nog twee helpers: R7 B en R8 A (Uldaman,
      Zul'Farrak, Maraudon). Hun verslagen landen als `docs/forever/DGCHECK_R7_B_2026-12-16.md` en
      `DGCHECK_R8_A_2026-12-16.md`, maar NIET gecommit. Kijk of ze er zijn (Glob in `docs/forever`). Zijn ze er: lezen,
      R7 B-correcties bouwen (7 talen, namen per taal meten), R8 B starten. Niet compleet of er niet: die ronde opnieuw
      starten. Daarna R9-R12 (zie de rondelijst hieronder).
   3. Werkwijze per ronde: zie `docs/forever/DGCHECK_BOUW_2026-12-16.md` (brief-sjablonen). Spellnamen/npc-namen per taal:
      `run gamedata db2 SpellName ID=… --game forever --locale deDE` en `run gamedata npc <id> --game forever --locale
      deDE` (esMX apart meten; wijkt het af, dan een regel in ForeverClassQuests_esMX.lua). Push na elke stap: Rob zet de
      pc uit.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (4)) — DUNGEON-CONTROLERONDE, ALLE 35**
   Sparring 16-12 (Rob is 17-19 dec weg; letterlijk: *"We zijn donderdag, vrijdag en zaterdag de hele dag weg … dus er
   zal er weinig aan de add-on gewerkt worden. Dus we houden in principe bijna 3 dagen over."*): na de 9 nieuwe ook de
   26 klassieke. A = mh-research-a, B = mh-research (B leest A pas na eigen controle), 3 per ronde. Bouw ALLEEN wat B
   bevestigt (vaste ja controleronde). Nieuwe spelerteksten NIET bouwen → lijst hieronder, met advies; Rob kiest na
   terugkomst. Geen release. Meld Sparring na elke ronde in één regel. Verslagen: `docs/forever/DGCHECK_R<n>_{A,B}_2026-12-16.md`,
   wat gebouwd is: `docs/forever/DGCHECK_BOUW_2026-12-16.md`.
   - ⚠️ Helpers delen `probe_job.txt` (zelfde session-id): ze overschreven elkaars job. Max 2 helpers tegelijk die de
     voordeur gebruiken, en zeg in de brief: controleer de "job:"-regel. Ronde B liep 1x tegen 60 beurten: zeg "compact".
   - Rondes (regels in `Modules/ForeverDungeonGuideData.lua`):
     ✅ R1 Thanes 51-83, Lordaeron 84-134, Excavation 420-452 · ✅ R2 Dalaran 453-509, Drowned 696-758, Krol'dok 804-854 ·
     ✅ R3 Alcaz 1057-1095, Blackmaw 1531-1599, Shaper's 1600-1674 (R1-R3: 24 correcties + Robs 4 punten gebouwd, 7 talen + esMX, TESTLIJST "16 dec (dungeongids: controleronde 9 nieuwe dungeons)") ·
     ⏳ R4 RFC 18-50, WC 135-197, DM 198-254 (A KLAAR: DGCHECK_R4_A, 2 FOUT: DM Miner Johnson Pierce Armor, WC Kresh
     Dazed) · ✅ R4 B KLAAR + GEBOUWD (Bouwchat 16-12 (5)): DM_3_D2 Pierce Armor (zonder naam), DM_4_D1 (threat-zin
     weg, vertraging erbij), WC_3_D1 Dazed (naam per taal GEMETEN, spell 1604), WC_8_D2 stun erbij; 7 talen zelf ·
     R5 SFK 255-317, STOCKS 318-362, BFD 363-419 (A KLAAR:
     DGCHECK_R5_A) · ✅ R5 B KLAAR + GEBOUWD (Bouwchat 16-12 (5)): SFK_3_T curse weghalen, SFK_6_D1 poison 2 min
     (DB2 7125 DispelType Poison), SFK_6_D2 vier voidwalkers bij zijn dood (2 gidsen: al op de helft), BFD_5_D2 Frost
     Nova, BFD_7_D2 "you can interrupt" weg (bronnen botsen); 7 talen zelf · ✅ R6 A+B KLAAR + GEBOUWD: RFK_8_D2/_T
     (Blind Hunter: de vleermuizen silencen; Amnennar "rug naar de tent" KLOPT) · ⏸️ R7 SM: A KLAAR (DGCHECK_R7_A, 0 FOUT,
     4 ONZEKER), B NIET gestart — Sparring 16-12: rondes stil tot na de release · nog te doen: R6 GNOMER 510-554,
     RFK 555-611, RFD 759-803 · ✅ R7 SM 612-695 (A+B, niets te bouwen) · ✅ R8 ULDA 855-911, ZF 912-992, MARA 993-1056 (A+B, Gizlock verplaatst) ·
     R9 ST 1096-1158, BRD 1159-1293 · R10 DIRE 1294-1416 · R11 BRS 1417-1530 · R12 SCHOLO 1675-1767, STRAT 1768-1893.
   - **Rob via Sparring 16-12, letterlijk: *"Voor de eerste 4 jaar je advies"*** → GEBOUWD (Bouwchat 16-12 (4)):
     1. FDG_DAL_8_T + "When his mana runs out, hide behind a wall so the polymorph misses you."
     2. FDG_KROL_2_T + eigen woorden (Sparring: neutraal, niet van Wowhead): "Near the end of the fight he gets stronger:
        keep your healing and defensive spells for that moment."
     3. Blackmaw rares Mopes (npc 247412) en Sabella No-Eyes (npc 269151): eigen kaart, FDG_BMAW_11_* / 12_*; namen per
        taal GEMETEN (Wowhead Forever tooltip 16 dec: de Miesepeter / Sabella Ohne-Augen, fr Broie-du-noir / Sabella
        Sans-Regard, es Tristón, esMX Mustio, pt Mopes, ru Куксь / Сабелла Безглазая).
     4. Blackmaw: Impaan vóór Withermaw.
   - **NIEUWE SPELERTEKSTEN** — 19 dec, Rob via Sparring 19-12, letterlijk *"Ja op advies"*: 9, 12, 13, 14, 15 ✅
     GEBOUWD (Bouwchat 19-12); 10 + 11 NEE (tot een tweede bron); 20 + 21 blijven LATER; 19 blijft na metingen. Wat
     nog open staat: 17 + 18 NEE (17 dec). Lijst met advies:
     5. ✅ GEBOUWD (Bouwchat 16-12 (5)), Rob via Sparring 16-12, letterlijk: *"Ja, zet die 2 tips maar bij."*
        THANES_3_D2 "… and stuns them."; EXCAV_4_T begint met "The tank turns it away from the group: its Arcing Smash
        hits everyone in front of it." (cone GEMETEN in DB2 Spell 8374; dat Relic Guardian hem gebruikt: één bron,
        Outputlag). 7 talen zelf, namen GEMETEN. IDEEEN + TESTLIJST.
     6. ✅ GEBOUWD (Bouwchat 16-12 (5); Rob via Sparring: *"nieuwe tip ja"*; namen per taal GEMETEN, esMX eigen regel). (R4 B) WC Pythas, FDG_WC_4_T nu "Ranged: stay away from him." → voorstel "A Druid of the Fang and a Deviate
        Shambler stand with him: crowd-control the druid and kill the Shambler first. Ranged: stay away from him."
        (Wowhead WC 27 okt, Method 17 nov). Advies JA: nu staat nergens dat hij helpers heeft.
     7.+8. ✅ GEBOUWD (Bouwchat 16-12 (5); Rob via Sparring: *"ik volg je advies"*), 7 talen, datafile bijgewerkt.
     7. (R5 B) SFK Arugal, nieuwe regel FDG_SFK_8_D4 "Stuns people close to him for a few seconds." (Thundershock
        7803 in DB2; wowforeverinfo 20 okt, Wowhead-gids 11 okt). Vraagt ook een regel in de datafile. Advies JA.
     8. (R5 B, optioneel) SFK Deathsworn Captain, nieuwe regel FDG_SFK_9_D3 "Cleaves hard: turn him away from the
        group." (Wowhead 11 okt, Warcraft Tavern, wowforeverguides; Icy Veins zegt niets). Advies: mag, lage prio.
     9. (R6 B) RFK Agathelos 5_D2: "Now and then he knocks a player down as if dead: that player cannot attack or cast
        for a moment." en 5_T: "Healer and ranged stand apart from him: his rampage stuns everyone close." (Hearthproof
        RFK; spells 8555/8285 DB2). Advies JA.
     10. (R6 B, optioneel) RFD Ragglesnout 5_T "… don't kill a player he controls: stun or crowd-control them instead."
        (Hearthproof, zelf onzeker). Advies NEE tot een tweede bron.
     11. (R6 B, optioneel) RFK Aggem 2_T "… and interrupt his heal." (één bron). Advies NEE tot een tweede bron.
     12. (R7 B) SM Library Doan, nieuwe regel bij FDG_SM_7: "Alliance: the quest Past Due needs a book from his room. If
         he does not drop it, look on the table to the right." (Wowhead Forever quest 96800 + 4 gidsen; waar het boek ligt
         verschilt per bron). Advies JA.
     13. (R7 B) SM Cathedral, nieuwe regel bij FDG_SM_11: "Do not kill Whitemane before she raises Mograine, or his loot is
         lost." (Wowhead Forever Dungeon Journal, wow-forever.gg; mogelijk één oorsprong). Advies JA.
     14. (R7 B, optioneel) FDG_SM_L7 Ravager: "two-hand melee (axe with a spin-attack proc that also slows you)" (DB2
         spell 9632, 80% trager). Advies JA (klein, gemeten).
     15. (R8 B, optioneel) Maraudon Gizlock-buit, nieuwe rij `{ item = 17719, boss = 13601, role = "FDG_MARA_L5", part =
         "FDGP_PURPLE_SIDE" }` tussen de rijen van 17744 en 17752, enUS FDG_MARA_L5 = "caster/healer (main-hand sword,
         +60 spell power)". Item "Inventor's Focal Sword" (Wowhead Forever tooltip 16 dec; 31.74% drop; CQ 9 dec). Advies
         JA (gemeten, klein); vraagt 7 talen.
     16. (R10 B) Dire Maul King Gordok, nieuwe regel FDG_DIRE_12_D4: "Only players who were there when the king died
         can get the chest's bind-on-pickup loot." (Blizzard-hotfix 7 dec, geciteerd op wowforeverguides 8 dec). Advies JA.
     17. (R10 B) Isalien (encounter 3759) als baas toevoegen? Alleen via de quest (Brazier of Beckoning). Advies NEE. Zo
         ja, alleen D1 "Quest boss: only appears when summoned with the Brazier of Beckoning; not part of a normal clear."
     18. (R10 B) Lord Hel'nurath (encounter 2793) toevoegen? Alleen in het warlock Dreadsteed-ritueel; mechanics alleen
         uit Classic-bronnen. Advies NEE. Zo ja: D1 "Quest boss: only appears in the warlock Dreadsteed ritual in
         Immol'thar's room."
     19. (Sparring 17-12, What to Disenchant-idee 2; ALLEEN tekstvoorstel, pas bouwen na meer metingen + Robs ja) De
         Enchanting-route (`ForeverSkillup*.lua`) zegt nergens dat disenchanten skill geeft (Sparring GEMETEN: grep
         "disenchant" in ForeverSkill*.lua = 0). Concept enUS: "Disenchant your green items too: that can also raise your
         Enchanting skill." Meting tot nu toe (Rob): Brown Linen Robe (groen, req 5) gedisenchant bij Enchanting 40 → 41
         (1 van 1). Nodig: meer metingen (hoe vaak, tot welk niveau). Advies: JA na 3-5 metingen.
     20. (R11 B) Blackrock Spire: Lord Valthalak (encounter 3070, npc 16042) als optionele baas toevoegen. Alleen D1:
         "Optional: only there if a player summons him in The Beast's room, at the end of a long quest chain." (DB2 +
         Wowhead Forever + hotfix 10 dec; tactiek alleen uit Classic-bronnen, dus niet). Advies: mag, lage prio.
         Mor Grayhoof (3761): B zegt niet toevoegen (geen Forever-bron dat je hem kunt oproepen).
     21. (R12 B) Stratholme: Jarien and Sothos als optionele baas (encounter 3760, npc 16101 + extraNpc 16102, part
         FDGP_MAIN_GATE, optional, one; na Balnazzar). D1: "Optional: only for the Dungeon Set 2 quests; summon them in
         Balnazzar's room with the brazier from those quests." Optioneel D2: "Since the 1 December hotfix their loot goes
         to the whole group." (DB2 + 4 gidsen nov-dec; hotfix 1 dec). Geen tip (niet gemeten). Advies: mag, lage prio.
     22. (R12 B) FDG_STRAT_11_D1 preciezer: "Starts as Grand Crusader Dathrohan; at 40% health he turns into the demon
         Balnazzar." (Blizzard-hotfix 9 dec: "always transform when his health reaches 40%"). Huidige zin "partway
         through" is niet onwaar. Advies JA (klein, gemeten).
     (Controleronde rond: R1-R12 klaar, 17 dec.)
   - **Opvolger starten als je vol zit en Sparring er niet is** (Sparring 16-12, voor 17-19 dec): stuur de ingang
     "Master-PC MH 16-12" (session_01AezjgkJij8ZZpArayfGzFx) een verzoek met `mcp__claude-code-remote__send_message`
     (of `SendMessage` naar "Master-PC MH 16-12" als die in ListAgents staat): "Start een opvolger voor Bouwchat …,
     lees NEXT_SESSION blok OPEN VOOR DE OPVOLGER." Eerst handoff bijwerken en pushen. Niet zelf testen of het werkt
     (dat start echt een chat); NIET GEMETEN of het van een lokale chat naar de ingang aankomt — controleer daarna met
     ListAgents of de nieuwe chat draait (geheugen night-handover-verify-new-chat).

✅ **CLIENTNAMEN RAIDGIDS — AF (Bouwchat 16-12 (4))**. Geen release. Verslag + tabel: `docs/forever/RAIDNAMES_2026-12-16.md`.
   - GEMETEN (DB2 SpellName per locale, Forever build 71427; positieve controle 18435 Flammenatem; scratch raidnames.py
     liep alle FDG_ONY/BAR/HY-regels van enUS naast de 5 packs + esMX): Onyxia al goed (spells, plaatsen AreaTable,
     npc 9562/9077). Hyjal: alleen HY_1_D1 Wild Slash + HY_1_D2 Heaven's Wrath nog Engels → zelf gerepareerd.
     Barrow Deeps: 25 spellnamen in bazen 1-8 nog Engels in alle 5 packs → 2 mh-writers (de/fr/ru en es/pt/esMX),
     20 sleutels per taal; esMX 11 nieuwe regels (ForeverClassQuests_esMX.lua, na FDG_BAR_L_SHARD). Tweede meting na
     de bouw: 0 spellnamen meer Engels.
   - Blijven Engels (NIET te meten): bazen- en add-namen; Wowhead Forever deDE geeft "[Sonya Darkhallow]" en
     "[Kathris]" (haken = geen vertaling). Corrupted Tears / Avatar + Spirits of Vengeance: spellnaam ≠ bewezen npc-naam.
     "Blizzard" in ONY_INFO_FIRE en BAR_INFO_UMBRINOTH = het bedrijf.
   - AFGELEID: Stalagmite Upheaval frFR "Soulèvement de stalagmite" (4 van 5 id's; 1320984 zegt "Agitation des
     stalagmites"; welke id de cast is niet gemeten). ru: namen soms verbogen binnen «» (bv. «Снежную бурю»).
   - TESTLIJST "16 dec (raidgids: spellnamen in je eigen taal)".
   - Volgende: dungeons (zelfde werkwijze) — eerst melden bij Sparring.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (3))**:
   1. ✅ AF (zie blok hierboven). **Clientnamen in ALLE raidgids-regels (de/fr/es/pt/ru)** — Sparring 16-12: bevestigde regelbreuk, de vaste ja van
      de controleronde geldt, als hele soort. Eén controle over ALLE `FDG_ONY_*`, `FDG_BAR_*`, `FDG_HY_*` in
      `Locales/ForeverClassQuests_{deDE,frFR,esES,ptBR,ruRU}.lua` (+ esMX-overrides): elke spellnaam/itemnaam = de
      naam van die client, gemeten in DB2 per locale (`run gamedata db2 SpellName ID=<id> --game forever --locale deDE`;
      spell-id's staan in de comments van `Modules/ForeverRaidGuideData.lua` en in `docs/forever/RAIDCHECK_*_B`).
      Voorbeelden die nu nog Engels staan: Arcane Vulnerability, Arcane Orb, Heartbreak, Passion Nova, Shadow Strike.
      Al gemeten vandaag (mh-writer): Prismatic Aegis 1291148, Serrated Barb 1287976, Tiger's Fury, Primal Attraction
      1292375, Arcane Vulnerability 1298674, Shadow Barrage 1305053, Fan of Knives 1292395/6 (id AFGELEID). Bazennamen
      blijven Engels (geen locale-namen gemeten). Eerst een lijst (welke naam, welke regel, gemeten of niet), dan per
      raid één mh-writer. Lint, commit, push. Geen release.
   2. **De 7 nieuwe teksten** — Rob via Sparring 16-12, letterlijk: *"Advies"*. 1-4 GEBOUWD (Bouwchat 16-12 (3)):
      FDG_ONY_L_HEAD (lootrijen 18423 Alliance / 18422 Horde met `side`; ForeverDungeonGuide.lua filtert lootrijen nu
      per factie, net als info-regels), FDG_BAR_7_D4 Ravish (spell 1292465, namen per taal GEMETEN: de Hinreißen, fr
      Capture, es Destruir, pt Devassar, ru Растление), FDG_BAR_8_D4 Avatar (guess), FDG_HY_3_D3 Kathris na Gharalis.
      esMX: eigen regel voor FDG_ONY_L_HEAD (abalorio). TESTLIJST "16 dec (raidgids: vier nieuwe regels)".
      **LATER (Rob: Advies)**: 5 = tier-tokens Kathris/Wild King + Tome of Tranquilizing Shot (eerst item-id's meten);
      6 = eigen bazenkaart Umbrinoth (npc 259913, encounter 3488, 11 spell-id's in RAIDCHECK_BAR_B; loot NIET bevestigd).
      **NEE**: 7 = geen vervanger voor de datumregel FDG_BAR_INFO_UNBEATEN (blijft verborgen).
   3. **Dungeons**: nog niet. Alleen na Sparrings ja.

🔎 **RAIDGIDS CONTROLERONDE 16 DEC (Bouwchat 16-12 (3))** — Rob (via /mhtest): *"inmiddels zal er wel meer info zijn dus
   uitzoeken, dat geld voor elke dungeon en raid"*; Sparring 16-12: eerst de 3 raids, A (mh-research-a) + B (mh-research),
   bevestigde fouten bouwen, nieuwe spelersteksten eerst aan Sparring, dungeons pas na melding. Geen release.
   - Verslagen: `docs/forever/RAIDCHECK_{ONY,HYJ,BAR}_{A,B}_2026-12-16.md` (B wint).
   - **Onyxia GEBOUWD** (A en B eens): FDG_ONY_1_T taunt werkt wél (was "can't be taunted"); FDG_ONY_L2 ring zonder
     getallen (hotfix 14 dec: +40/+8/+6, Blizzard past items nog aan); FDG_ONY_1_D5 guards bevestigd → guess eraf, tekst
     "can come in" (niet elke pull). FDG_ONY_1_D6 Knock Away blijft guess (geen log). 7 talen zelf.
   - **Hyjal GEBOUWD**: 14 sleutels herschreven via mh-writer in 7 talen (INFO_ROUTE, 3_D2, 5_D3, 5_T, 6_T, 7_D3, 8_D2,
     9_D2, 10_T, 11_D2, 11_D4, 11_D5, 13_D4, L_CASTER). Guess eraf: 3_D2, 3_T, 7_D2, 7_D3, 7_T, 11_D5, 12_D3, 12_T; guess
     erbij: 5_D3 (alleen MOB). Encounter-id's 3337-3349 in de data (DB2 build 71427, GEMETEN door B) → ook Time-Lost
     Battalion kan nu een vinkje krijgen (ENCOUNTER_END; of Forever dat stuurt: NIET GEMETEN). Spellnamen per taal
     GEMETEN (Prismatic Aegis 1291148, Serrated Barb 1287976, Tiger's Fury); "Druid of the Claw" Engels (npc niet in DB2).
   - **Barrow Deeps GEBOUWD**: bazen 6-8 + Umbrinoth verslagen 15-16 dec (GEMETEN door A en B: WCL/AWF/UM). Guess eraf:
     INFO_UMBRINOTH_HOW, 3_D4, 5_D4, 6_D1-3, 6_T, 7_D1-3, 7_T, 8_D1, 8_T. Herschreven (mh-writer, 7 talen): INFO_DOOR
     (alleen wie de broche maakt heeft Honored nodig), INFO_UMBRINOTH_HOW (na Sonya: lijk opwekken, praten, gang in),
     6_T, 7_D1, 7_T, 8_D2, 8_D3 (8_D2/8_D3 blijven guess: één kill-gids, UM). Sonya encounter = 3490 (DB2, B).
     Ravus "Torment of the Sayaad" 3485 is AFGELEID → NIET in de data. Spelling Darkhallow GEMETEN. Ronde B kwam niet
     toe aan bazen 1-5 (behalve 2_D1/D3, 3_D1, 5_T: klopt) en INFO_BLACKMAW → die zijn NIET opnieuw nagelopen.
     check_drift nlNL: 2 sleutels gemarkeerd. ⚠️ check_drift ziet de ForeverClassQuests_*-packs niet ("onvertaald").
   - ⚠️ **Open, hele soort** (mh-writer zag het): in de/fr/es/pt/ru staan in OUDERE raidgids-regels nog Engelse
     spellnamen (Arcane Vulnerability, Arcane Orb, Heartbreak, Passion Nova, Shadow Strike …), terwijl de nieuwe regels
     de clientnaam hebben. Tegen de clientnaam-regel. Niet gerepareerd; aparte klus (één dekkingscontrole over alle
     FDG_-regels van de raids).
   - **Nieuwe teksten, wachten op Sparring** (NIET gebouwd): Head of Onyxia (18423/18422, quest in je hoofdstad); Hyjal
     Gharalis-start met parels + Kathris tot 40%; tier-tokens Kathris/Wild King + Tome of Tranquilizing Shot.
   - TESTLIJST "16 dec (raidgids: controleronde Onyxia + Hyjal)".

✅ **DE TWEE KLUSJES VAN DE OPVOLGER — AF (Bouwchat 16-12 (3))**. Geen release.
   1. /mhtest-antwoorden (Rob: *"Controleer die, en je kunt het dan uit de lijst, denk ik."*): GEMETEN via
      `run testlist_ingame read`: 52 goed, 0 fout, 3 overgeslagen (renown, oude punten). 52 regels afgevinkt in
      TESTLIJST.md, `run testlist_ingame` opnieuw gebouwd (630 open). Robs notitie bij Barrow Deeps "8 bazen":
      *"inmiddels zal er wel meer info zijn dus uitzoeken, dat geld voor elke dungeon en raid"* → nieuwe
      onderzoeksvraag, naar Sparring (NIET begonnen; ForeverRaidGuideData.lua r.16 noemde al een controleronde ~17 dec).
      Oude notitie (cf64374e91, geen Goed/Fout): *"ik denk dat ik dit op mijn paladin moet testen ?!?"* — dat punt
      staat niet meer open in de lijst.
   2. Verlopen datum (Rob: *"bijvoorbeeld tot 10 december: deze dungeon of deze raid bekeken"*): GEMETEN één spelertekst,
      FDG_BAR_INFO_UNBEATEN "On 10 December nobody had beaten bosses 6 to 8 yet." (raidgids Barrow Deeps, handwerk-data
      in ForeverRaidGuideData.lua). Verborgen (uit de info-lijst; sleutel blijft in de packs). Bazen 6-8 houden hun
      "Assumption:"-label. ForeverWeek.lua ("This week") leest alles live uit de client (GEMETEN in de kop + code), dus
      daar kan niets verlopen. KEYBLOCK_KEYS_ASK_FMT noemt "9 and 10 December" als gebeurtenis, niet als stand: blijft.
      TESTLIJST "16 dec (raidgids: verlopen datumregel weg)".

🎓 **LEGACY: WELKE PERK EERST (Bouwchat 16-12 (2))** — Rob via Sparring 16-12: *"ja"*. Geen release.
   - Bron: ronde A `docs/forever/LEGACY_ADVIES_A_2026-12-16.md` + ronde B (mh-research Opus, via Sparring): Talented
     vereist Well Rested 5/5 (eerste rang = 6 punten); Talented/Well Rested helpen niet meer vanaf 60 (AFGELEID); reset
     bij de class trainer (DB2-string), prijs NIET bevestigd → niet genoemd; geen gids geeft advies per class/rol.
     ⚠️ Rechtgezet door Sparring 16-12 (ronde B letterlijk): de koppeling Well Rested → Talented en de poort op 5
     punten zijn GEMETEN (DB2 TraitEdge/TraitCond); dat Well Rested daarvoor 5/5 moet zijn is AFGELEID (uit het type
     koppeling; Method 9 okt en allthings.how 11 nov zeggen hetzelfde). Dus NIET bevestigd, zoals LEGACY_VERIFIED r.370
     al zei. De spelerstekst blijft.
   - `ns.ForeverLegacyAdvice()` (ForeverLegacy.lua): alleen als ForeverLegacyNow een regel geeft; perk-namen via
     C_Spell.GetSpellName(1225472 / 1225478 / 1225474, GEMETEN LEGACY_VERIFIED hfst 9), Engels als terugval. Tweede zin
     alleen onder level 60. ForeverOverview: veld `advice` op het legacy-item → Now-kaart (mainHover), rij-tooltip, en
     het Now-rondje (textHover + de secure klik-knop krijgt dezelfde tekst).
   - NIET in het kleine "Do this now"-venster: dat heeft geen tooltip per regel.
   - Teksten FLEGACY_ADVICE_FMT / _LOW_FMT in 7 talen, zelf. TESTLIJST "16 dec (Legacy: welke perk eerst …)".

🔕 **QUIET HELPERS: 3 SCHAKELAARS ERBIJ (Bouwchat 16-12 (2))** — Sparring 16-12, met Robs Discord-belofte aan Samtat
   (12 dec): *"Every line, window and warning has its own switch there."* Geen release.
   - GEMETEN in ForeverOverview.lua (Quiet-lijst): afstandsband (FRANGE_SW), schild-balk (FSHIELD_SW) en de
     rondleidingsvraag (FTOUR_OFFER_SW) stonden er al. Ontbraken: het tank-alarm, het aftelcijfer, en het groepspaneel
     zelf (stond alleen op Dungeons & group, GROUP_SWITCHES). Alle drie toegevoegd na FTOUR_OFFER_SW.
   - Aftelcijfer: `ns.db.foreverPartyCountdown` (nil/true = aan, false = uit); `ns.SetForeverPartyCountdown` geeft de al
     gebouwde vakjes ClearDurationText/SetDurationText (lijst durSlots). Nieuwe teksten FTANKALARM_SW_DESC, FPARTY_DUR_SW,
     FPARTY_DUR_SW_DESC in 7 talen (zelf; de/fr/es/pt/ru-woord voor debuff AFGELEID, niet gemeten in GlobalStrings).
   - TESTLIJST "16 dec (Quiet helpers: drie nieuwe schakelaars)".
   - ✅ Daarmee is de bouwchat KLAAR voor vandaag: geen open bouwklus. Volgende stappen hangen af van Robs tests
     (Legacy-klik, aftelcijfer + colorprobe voor geel/rood, tank-alarm, partyprobe voor idee 2). Legacy-adviesregel:
     wacht op Robs besluit.

🛡️ **TANK-ALARM + PARTYPROBE (Bouwchat 16-12 (2))** — Rob via Sparring 16-12: *"beide ja"*. Legacy-adviesregel NIET
   gebouwd (Rob besliste nog niet). Geen release.
   - GEMETEN (Forever DB2 GlobalStrings 71427, 6 talen): COMBAT_THREAT_DECREASE_2 "Losing Threat" (de Bedrohung sinkt,
     fr Perte de menace, es Perdiendo amenaza, pt Perdendo ameaça, ru Снижение уровня угрозы), _1 "Changed Target!",
     UNIT_NAMEPLATES_THREAT_DISPLAY "Aggro Display" (de Aggroanzeige …), _HEALTHBAR_COLOR "Health Bar Color", TANK
     (de **Schutz**, fr Tank, es/pt Tanque, ru Танк). In de code komen ze uit de client (rawget), Engels als terugval.
   - ForeverThreat.lua: `ns.ForeverIsTank()` (groepsrol TANK, of Warrior richting 3 = Protection AFGELEID uit de
     boomvolgorde, of ForeverStatDef-rol "tank" = Prot Paladin / Feral-beer). Ticker 0,25 s alleen in een gevecht;
     alarm alleen bij een daling op HETZELFDE target (reset bij target-wissel en gevechtsbegin). `ns.db.foreverTankAlarm`
     nil = niet gekozen = uit. `/mh threat alarm [on|off|test|reset]`; test gaat door dezelfde Fire().
   - NewChoices.lua kaart "tankalarm" (bodyFn = uitleg + tip), alleen als tank en nog niet gekozen.
   - `/mh threat partyprobe`: 30 s, vak bovenaan met SetText(naam) per party1-4target; telt name/icon ok/secret/nil per
     fight/calm in `ns.db.foreverPartyTargetProbe`. Secret wordt nooit vergeleken of aan tekst geplakt.
   - NIET gemeten: of het alarm in het echt afgaat (status-dalingen in een dungeon), en of het venster van New choices
     de kaart op een tank laat zien. TESTLIJST "16 dec (tank-alarm + meting doel van groepsleden)".
   - Niet gedaan (optie voor later): een schakelaar in Quiet helpers; nu alleen de kaart en /mh threat alarm.

⏱️ **AFTELCIJFER OP DE DEBUFFRAND (Bouwchat 16-12 (2))** — Party Target Master idee 1, via Sparring 16-12 na Robs
   kleurtest (GEMETEN 16 dec, screenshot dungeon: paars bij curse op Ima en Ragnor; TESTLIJST afgevinkt). Geen release.
   - GEMETEN: het engine-vakje van de rand heeft SetDurationText/SetDurationCooldown/SetDurationBar (Robs
     foreverColorProbe.slotKeys, 15 dec 22:18). Bron (Gethe forever 71427, Blizzard_CustomAuraButton.lua):
     `SetDurationText(fontString, options)`; opties binding / textFormatter / textFormat / textColor {curve, property}.
   - GEBOUWD (ForeverPartyPanel.lua PaintSlot): wit getal met rand (OUTLINE), rechts in de rij op -50 px, op het canvas
     van het vakje (komt en gaat met de rand). Zonder opties = Blizzards standaardformaat; faalt dat, dan nog één keer met
     `{}`. `/mh partytargets check` regel "seconds left on the edge".
   - NIET gebouwd: geel 6 s / rood 3 s. De types van textColor.curve/property en het enum staan niet in de spiegel.
     colorprobe slaat nu `durationInfo` op (methodes van de binding, C_CurveUtil, C_DurationUtil, Enum-namen met
     Duration/Curve/Timer). Daarna kan stap 2.
   - TESTLIJST "16 dec (aftelcijfer op de debuffrand)".
   - Tank-meting 2 (foreverTankProbe 11:43, zelf gelezen): alleen "target" geeft threat (28 van 29 ok; tanking 21 / niet
     7; status 2 komt voor). Elke "is zijn doel ik?" (UnitIsUnit x.."target","player") is secret, ook voor target zelf.
     Advies naar Sparring; niets gebouwd. NIET gemeten: UnitName("partyNtarget").

🖱️ **LEGACY KLIKBAAR IN YOUR PATH (Bouwchat 16-12 (2))** — Rob, letterlijk: *"Kunnen we dat hier ook klikbaar maken, dat
   hij automatisch dat Legacy Points-venster opent?"*; keuze via Sparring 16-12: *"jou advies"* (B + C). Geen release.
   - GEMETEN (Gethe forever, build 71427): LegacyMicroButton → `ToggleLegacySystemUI()` → `ToggleFrame(LegacySystemFrame)`
     (UI-paneel, PortraitFrameTemplate, niet protected). OnShow: geluid, UpdateMicroButtons, punten, talentboom; geen
     actiebalk/EditMode in de 12 .lua-bestanden. NIET gemeten: UIParent.lua (paneelbeheer, 404 in de spiegel).
   - B: `ForeverLegacy.lua` maakt één SecureActionButton (type "click", clickbutton = LegacyMicroButton) op UIParent,
     DIALOG, state driver "[combat] hide; nil". Hij volgt de buitenrand van het Now-rondje + de tekst eronder (OnUpdate
     0,2 s, alleen buiten een gevecht) en heeft de oude tooltip + groene regel FLEGACY_CLICK_FMT. Alleen als de Now-regel
     over Legacy gaat (`ns.ForeverLegacyClickFollow`, aangeroepen uit ForeverOverview.lua FillPath). Geen micro-knop =
     geen klik, tekst blijft. "AnyUp","AnyDown" zoals CharacterForever: of dat één of twee keer schakelt is NIET gemeten
     (`/mh legacy` zegt "opened" of "did not open").
   - C: de "Do this now"-regel krijgt FLEGACY_KEY_FMT ("Or press %s.") met de eigen toets TOGGLELEGACYSYSTEM, alleen als
     er een toets is. Teksten en/nl/de/fr/es/pt/ru, zelf, zonder spelnamen (LEGACY_BUTTON komt van de client); geen itIT.
   - TESTLIJST "16 dec (Legacy klikbaar in Your path)". IDEEEN bovenaan "Open".
   - Het bestand `docs/forever/LEGACY_ADVIES_A_2026-12-16.md` (als het er staat) is van de helper van Sparring 16-12.

✂️ **HANDOFF GESPLITST (Bouwchat 16-12)** — regie meldde 1570 regels (grens 1500). `split_handoff --resplit "## ▶▶▶ 12 dec
   (Bouwchat 12-12) — de stand"`: 668 regels (2 secties vanaf die kop) naar `NEXT_SESSION_ARCHIVE.md`. GEMETEN:
   hier nu 936 regels, archief 29428 (alleen toegevoegd, niets gewist). Geen nieuwere sectie verwees naar die kop (grep).

🏰 **RAIDGIDS BARROW DEEPS: HONORED + UMBRINOTH (Bouwchat 16-12)** — regie/blue-post-wachter 16 dec; Sparring 16-12
   akkoord ("eerst de bron meten"). Geen release.
   - Watchers-rang GEMETEN in Blizzard-data (Forever DB2 build 71427): ItemSparse 277153 Intricate Filigree (nodig voor
     de broche-quest) MinFactionID 2819 = Faction "The Watchers", MinReputation 5 = Honored. FDG_BAR_INFO_DOOR zegt nu
     "Honored" i.p.v. "enough". Rangnaam per client = MH's eerder gemeten FACTION_STANDING_LABEL6 (de Wohlwollend, fr
     Honoré, es/pt Honrado, esMX Honorable, ru Уважение).
   - Umbrinoth GEMETEN: DungeonEncounter 3488 op map 3052, OrderIndex 9000 (Sonya 3490 = 7000). Blizzard-post zelf
     gelezen (Kaivax, forum 2452302, 16 dec): "will not be adjusted … intended to be an optional challenge". Naam per
     client GEMETEN: Umbrinoth in en/de/fr/es/esMX/pt, ru Мраконот. npc-id NIET bekend → geen bazenkaart, maar twee
     info-regels: FDG_BAR_INFO_UMBRINOTH en FDG_BAR_INFO_UMBRINOTH_HOW (guess = true: "verschijnt pas na de achtste
     baas"; bron alleen Wowhead-nieuws + spiegels + DB2-volgorde). 7 talen zelf (itIT valt terug op en). check_drift
     --mark: nlNL gemarkeerd; Forever-packs ziet hij niet ("onvertaald"), zoals eerder. TESTLIJST "16 dec (raidgids …)".
   - Klus 3 (Sparring: alleen uitzoeken): raid-loot ilvl 65 → 68/70/72. GEMETEN: geen MH-tekst of code noemt 65 voor
     raid-loot (grep met positieve controle "ilvl 75" en VaultAdvisor MIN_GEAR_ILVL). Wowhead Forever-tooltip 16 dec:
     Hexcalibur 278661 = ilvl 70, speed 3.40 (past bij de hotfix); Chillhowl's Dominion 279493 = ilvl 75 (klopt met
     het commentaar r.~181). Loot staat NIET in Forever-DB2 ItemSparse (controle 277153 wel). Niets te bouwen.
   - C2 nachtcontrole (`ForeverRaidGuideData.lua` map = 249/3052/2981): vals alarm. GEMETEN: die 3 regels zijn de enige
     `map =` in het bestand en het zijn instance-Map-id's (kop r.13). Advies aan Sparring: het bestand toevoegen aan
     `MAP_IS_INSTANCE` in `tools/data_check.py` (zoals ForeverDungeons.lua op 15 nov). ✅ GEDAAN na Sparrings ja
     (controleronde-vaste-ja). GEMETEN `run data_check --c2`: 0 nakijken, instance 28 → 31, map 77 → 74, controles OK.
   - Daarna: GEEN nieuwe klus (Sparring 16-12). Wacht op Rob.

🧭 **RONDLEIDING MET NEXT, FOREVER (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"Dat wil ik ook. Bedenk
   daar een goed plan voor."* (DropCounter-screenshot), *"forever"*, en *"en over dat ander je advies"* (één keer vanzelf
   vragen). IDEEEN bovenaan "Open", TESTLIJST "16 dec (rondleiding met Next)". Nieuw bestand → HERSTART.
   - `Modules/Tour.lua` = DE motor (geen tweede): `ns.RegisterUITour(id, def)`, `ns.StartTour(id)`, `ns.UITourCheck(id)`;
     stap-velden `open` (tab openen), `frameFn` (1 of 2 frames: kader spant), `title`/`body` als functie, `anchor` ook
     "LEFT" of een functie. Een stap zonder zichtbaar doel valt uit deze run (de teller krimpt mee). Voortgangsbalk +
     TOUR_STEP_FMT "Step N of M". Midnight-tour = "midnight", `ns.StartUITour()` werkt zoals vroeger. ⚠️ Raakt ook
     RETAIL: de oude teller "1 / 5" is nu "Step 1 of 5", en een doel dat bestaat maar verborgen is valt nu uit (eerst
     kreeg het een kader om niets). ✅ In retail getest door Rob 16-12 (TESTLIJST "16 dec (rondleiding met Next)", laatste punt).
   - Forever-toc: + `Locales\StartHere.lua` (de woorden Back/Next/Skip/Done, TOUR_CM_*, stonden alleen in de retail-toc:
     GEMETEN), + `Modules\Tour.lua`, + `Modules\ForeverTour.lua`.
   - `Modules/ForeverTour.lua`: 14 stappen (jij links, de tabs, zoeken, Now-rij, je pad, Your class, Find, Professions,
     Dungeons & group, Keys & macros, Characters, tandwiel/Quiet helpers, groepspaneel als het zichtbaar is, "? Tour").
     Knop "? Tour" in de titelrij links van het tandwiel (ForeverOverview.lua; zoekbalk 70 px smaller). `f.leftCard` toegevoegd.
   - Eenmalige vraag: StaticPopup (YES/NO van de client) bij de eerste opening van het venster, via ns.WhenCalm (niet in
     een gevecht/instance). Per ACCOUNT: `MidnightHelperDB.foreverTourAsked` (datum), gezet zodra de vraag verschijnt.
     De Forever-toc heeft alleen `## SavedVariables: MidnightHelperDB` (GEMETEN r.9), geen per-character-bestand.
     Schakelaar FTOUR_OFFER_SW (`ns.db.foreverTourOffer == false` = nooit). `/mh tour reset` = opnieuw vragen.
   - `/mh tour` (Forever: Forever-tour; retail: de Midnight-tour), `/mh tour check`, `/mh tour reset`; "/mh tour" in de
     spelers-commandolijst (CMDLIST_TOUR).
   - Teksten: en/nl + de/fr/es/pt (Translations2026, eigen blok) + ru (ruRU.lua), zelf, zonder spelnamen. itIT alleen
     de twee gedeelde keys (TOUR_STEP_FMT, CMDLIST_TOUR): Forever heeft geen Italiaanse client (GlobalStrings itIT =
     Engels, GEMETEN 8 en 16 dec), vaste regel; de Forever-only itIT-regels zijn weer weg (Sparring 16-12). NIET GEMETEN:
     of de StaticPopup boven het venster komt (strata opgetild, AFGELEID), en de stappen in het spel.
   - ✅ Daarna GEBOUWD (Sparring 16-12, Rob letterlijk: *"Kunnen we hier ook meters kiezen in plaats van yards?"*):
     afstandsband in meters volgens de routepijl-instelling "Show route distance in meters" (`ns.GetNativeArrowMeters`,
     zoals ForeverTrainer.lua Distance). Geen nieuwe schakelaar. MH rekent om (×0,9144, afgerond) met een eigen tekst
     FRANGE_METERS_FMT in 7 talen, want de client heeft geen meters-GlobalString: deDE SPELL_RANGE "%s m Reichweite"
     plakt alleen "m" op het yard-getal (GEMETEN 71427). Melee/te dichtbij/te ver blijven de client-woorden.
     TESTLIJST "16 dec (afstandsband + schild-balk)", punt Meters.

🧭 **RONDLEIDING: ROBS TEST (Bouwchat 16-12)** — Rob: rondleiding *"op zich goed"*. Twee punten (via Sparring 16-12):
   - YOUR PATH, Rob letterlijk: *"Bij 30 [Bash] en 8 meer kan ik er niet op klikken om te kijken wat er werkelijk meer
     is."* GEMETEN: de hele lijst stond alleen in de tooltip van het level-rondje (ForeverOverview.lua FillNow). Nu:
     `n.textHover` over naam + "+ N more" met dezelfde tooltip (één spell per regel) + klik = trainer-pagina (met Back).
     Op "Now": de afgekapte regel (main.title) heel in de tooltip. Nieuwe key FOV_TIP_NODE_CLICK (en/nl/de/fr/es/pt/ru).
     RONDE 2 (Rob: hover werkt GEMETEN; *"De klik, dat werkt niet."*): textHover is nu een Button (OnClick,
     RegisterForClicks, framelevel +5) en er is `n.iconBtn` over het icoon (spell-tooltip + klik). Oorzaak van de dode
     klik NIET GEMETEN (AFGELEID: een Frame met OnMouseUp). `n.sub` loopt nu door (max. 3 regels). Naar het level
     springen kan de trainer-pagina niet (geen springpunt): gezegd in TESTLIJST.
   - GROEPSPANEEL-STAP, Rob letterlijk: *"Zet hij hem dan automatisch open, of kunnen we dan een voorbeeld ervoor
     maken?"* (Sparrings besluit: tijdelijk open in solo-vorm). ForeverPartyPanel.lua: `preview` (niet opgeslagen) in
     Wanted(); `ns.ForeverPartyPanelPreview(on)` weigert in een gevecht (secure knoppen). Tour.lua: stappen kunnen nu
     `leave` hebben (bij Next/Back/Skip/Escape/einde en na /mh tour check). ForeverTour.lua: de paneel-stap opent de
     preview alleen als het paneel niet al echt staat; FTOUR_PARTY_PREVIEW legt het uit (en/nl/de/fr/es/pt/ru). Geen
     nepspelers of nep-debuffs. TESTLIJST "16 dec (Your path … groepspaneel …)". NIET GEMETEN in het spel.

📦 **AFSTANDSBAND OPTIE A: VAKKEN (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"a"* (B vervalt).
   - ForeverRange.lua Judge: elk antwoord maakt het vak smaller. "Ja" op een grens = dichterbij (hi), "nee" = verder
     (lo). Grenzen: CheckInteractDistance ~10 en ~28 yd (GEMETEN: antwoorden ook in een gevecht) + de max-range van elke
     eigen harmful spell. Een "nee" van een spell met minimum-range telt niet (kan ook te dichtbij zijn); een "ja" van
     zo'n spell telt ook zijn minimum als lo. lo ≥ hi (afronding) → alleen hi. Volgorde: Melee Range → dode zone (zoals
     het was) → vak ("within 10 yd", "10-28 yd", "28-30 yd"; groen als een spell reikt, oranje als alleen de
     afstandscheck) → "Out of range". `/mh distance` print de regel "box: lo to hi yd".
   - Eenheid: FRANGE_YD_FMT = het etiket dat de client zelf voor yards gebruikt (GEMETEN GlobalStrings SPELL_RANGE 71427:
     en "yd"; de/fr/es/pt "m"; ru "м"). Meters (routepijl-instelling): MH rekent om, FRANGE_M_FMT. FRANGE_WITHIN_FMT
     in 7 talen. FRANGE_METERS_FMT is weg (vervangen).
   - `/mh distance items` BLIJFT als alleen-diagnose (B-uitslag in het commentaar; "met item in de tas" blijft NIET
     GEMETEN).

🧪 **AFSTANDSBAND B: PROBE `/mh distance items` (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ik wil b
   proberen"*. Stap 1 = alleen meten; de band zelf is NIET veranderd. Stap 2 (de echte 5-yd-band) pas na de meting;
   zegt IsItemInRange in een gevecht niets of secret, dan valt B af (Sparring legt Rob dan A voor).
   - Eigen itemlijst, GEMETEN Forever-DB2 71427 (ItemSparse → ItemXItemEffect → ItemEffect.SpellID → SpellMisc.RangeIndex
     → SpellRange): 4370 Large Copper Bomb 15 yd, 4360 Rough Copper Bomb 20 yd, 4358 Rough Dynamite 30 yd, 1251 Linen
     Bandage 15 yd (vriendelijk item = controle). Ook gevonden: 4365 Coarse Dynamite 30, 4374 Small Bronze Bomb 20,
     6451 Heavy Silk Bandage 15. Alleen 15/20/30 dus; voor 5-yd-stappen zijn meer items nodig (later, na de meting).
   - Probe (ForeverRange.lua ItemProbe): per item IsItemInRange(target) true/false/geen antwoord/secret, GetItemCount,
     IsItemDataCachedByID (vraagt het laden aan), plus CheckInteractDistance ter vergelijking. SV
     `foreverRangeItemProbe.inFight / outOfFight`. TESTLIJST "16 dec (afstandsband B: meting met items)".
   - NIET GEMETEN: of het item in je tas moet zitten, en of een bom (op een plek gegooid) voor een unit antwoordt.
   - ✅ UITSLAG (Rob in het spel 16 dec 09:11, SV gelezen door Sparring en door mij): alle 4 items "no answer" (nil),
     in bags 0, data loaded true, zowel buiten (ver weg) als IN een gevecht (binnen ~10 yd: de bommen hadden true
     moeten zijn). AFGELEID: zonder item in de tas geen antwoord. Met item in de tas: NIET GEMETEN. Dan werkt B alleen
     voor wie zulke items bij zich heeft. Niets gebouwd; Rob kiest via Sparring: A, of eerst een meting mét item.

❓ **AFSTANDSBAND: EERST VRAGEN, DAN AAN (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"Ja, daar ben ik het
   mee eens. Als die maar wel bij nieuwe gebruikers eerst gevraagd wordt: wil je het hebben, ja of nee?"*
   - NewChoices.lua: kaart id "distanceband" (head FRANGE_SW, body NEWC_RANGE_BODY, On/Off = ns.SetForeverRange). Geldt
     alleen als `ns.db.foreverRange == nil` (nog niets gekozen; ook bestaande spelers). Tot de keuze: uit. Eén keer per
     account (newChoicesSeen), wacht op WhenCalm zoals alle kaarten.
   - Volgorde: New choices komt bij het inloggen; de rondleidingsvraag wacht tot dat venster dicht is (ForeverTour.lua
     NewChoicesOpen + OnHide). Andersom wacht New choices zolang de rondleidingsvraag of de rondleiding loopt
     (`ns.ForeverTourBusy` in OtherQuestionOpen). Nooit tegelijk.
   - `/mh distance reset` = weer "niet gekozen" (testen: daarna `/mh new`). NEWC_RANGE_BODY in en/nl/de/fr/es/pt/ru.
   - NIET GEMETEN in het spel.

📐 **AFSTANDSBAND: ROBS TEST + WAAROM IN STAPPEN (Bouwchat 16-12, alleen uitgezocht)** — Rob via Sparring 16-12,
   letterlijk: *"buitenom en in gevecht afstands meting, maar volgens mij per 5 yards"*. TESTLIJST afgevinkt.
   - GEMETEN (Robs Forever-SV `foreverRangeProbe`, Druid, 16 dec 08:50 buiten / 08:51 in een gevecht, "Outraged
     Pillager"): IsSpellInRange en CheckInteractDistance(3/4) geven OOK in een gevecht gewone true/false. Zijn edges:
     melee-spells (0 yd: Claw/Bash/Growl/Ferocious Bite false, War Stomp/Demoralizing Roar geen antwoord), Feral Charge
     (Bear) 8-25, Entangling Roots 0-30, Soothe Animal 0-40 (geen antwoord: alleen op beesten), CID 3 ~10, CID 4 ~28.
     Getoond beide keren "30 yd range" (CID 3 zei in het gevecht al true = binnen ~10 yd).
   - Waarom stappen: de band toont alleen de KLEINSTE spell-range waar je binnen zit. Voor deze Druid dus "30 yd range"
     van 5 tot 30 yd; CID 3 (~10) en 4 (~28) worden gemeten maar alleen gebruikt voor de dode zone / als terugval.
   - Fijner kan op twee manieren (Sparring legt Rob de keuze voor): A) zonder nieuwe data een vak "10-28 yd" uit wat we
     al meten; B) vaste items met een bekende range via C_Item.IsItemInRange (MageKit's idee; hun itemlijst is ARR, dus
     eigen lijst uit Forever-DB2). Forever API-docs: IsItemInRange heeft alleen `SecretArguments = "AllowedWhenUntainted"`,
     geen SecretReturns. Of hij op een vijand IN een gevecht antwoordt: NIET GEMETEN (eerst één probe in het spel).

📏 **AFSTANDSBAND + SCHILD-BALK (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ja doe maar"* (ideeën uit
   MageKit v1.6.6, All Rights Reserved: alleen het idee). Beide nieuw (HERSTART), Stille helpers, standaard UIT
   (Sparrings voorstel; Rob kiest na zijn test). IDEEEN bovenaan "Open", TESTLIJST "16 dec (afstandsband + schild-balk)".
   - `Modules/ForeverRange.lua`: je eigen harmful spells met een bereik uit het spellbook (C_SpellBook + C_Spell.GetSpellInfo
     min/maxRange), per spell C_Spell.IsSpellInRange; plus CheckInteractDistance 3 (~10 yd) en 4 (~28 yd). Woorden uit
     de client (GlobalStrings GEMETEN 71427: SPELL_RANGE, MELEE_RANGE, ERR_OUT_OF_RANGE, SPELL_FAILED_TOO_CLOSE).
     `/mh distance [test|on|off]`; SV `foreverRangeProbe` (in / buiten een gevecht).
   - `Modules/ForeverShield.lua`: schilden GEMETEN (DB2 71427, SkillLineAbility + SpellMisc/SpellDuration): PW:S 10 ranks
     30 s, Ice Barrier 4 / Mana Shield 6 = 60 s, Fire Ward 5 / Frost Ward 5 / Shadow Ward 4 = 30 s. Start op je eigen
     cast (UNIT_SPELLCAST_SUCCEEDED; PW:S alleen als UNIT_SPELLCAST_SENT jou noemde); buiten een gevecht leest hij de
     buff (echte eindtijd, weg = balk weg). In een gevecht: eigen buffs onleesbaar (GEMETEN 2 dec), dus de klok beslist.
     Hoeveelheid: UnitGetTotalAbsorbs = `SecretReturns = true` (Forever API-docs, Gethe forever 71427, gelezen) →
     alleen aan SetText gegeven, nooit vergeleken. `/mh shield [test|on|off]`; SV `foreverShieldProbe`.
   - API-feiten (Gethe/wow-ui-source forever 1.60.1 (71427), gelezen 16 dec): IsSpellInRange, GetSpellInfo,
     IsSpellHarmful, C_SpellBook-functies en C_Item.IsItemInRange hebben géén SecretReturns; GetPlayerAuraBySpellID
     heeft SecretWhenUnitAuraRestricted + RequiresNonSecretAura; CheckInteractDistance staat niet in de docs.
   - NIET GEMETEN in het spel: of IsSpellInRange/CheckInteractDistance op een vijand in een gevecht antwoorden; of
     UNIT_SPELLCAST_SENT de doelnaam leesbaar geeft; of de geheime hoeveelheid op de tekst mag. Voidwalker's Sacrifice
     niet meegenomen (pet-spell, aura niet gemeten).

📦 **WAYLAID CRATES + MAGE STUDY: TESTS TERUG (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ik volg je
   advies"* (nu testen; goed = site mag). De 11 punten uit TESTLIJST_ARCHIEF (21 nov, "vervallen, niet getest") staan
   nu in TESTLIJST "16 dec (Forever: Waylaid Crates en mage Study …)". Eerst in de code nagekeken (GEMETEN 16 dec):
   `/mh crates` en `crates test` (ForeverCrates.lua r.481-531, Core.lua r.4933), tooltipregels FCRATE_*, Find → In town
   "Deliver crates" en "Library (Study)" (ForeverVendors.lua r.64), Quiet helpers FCRATE_SW (ForeverOverview.lua
   r.1484), Comprehension-kaartje (ForeverProfGuide.lua r.233-242), Study-tooltip (r.144-154), Do this now
   FDONOW_STUDY_READY_FMT (ForeverDoNow.lua r.633). SITE_SEIN "21 nov Waylaid Crates": "Mag op de site: na Robs test
   (16 dec)". Geen release.
   - Party Target Master (Sparring 16-12): Rob koos idee 1 = aftelcijfer op de debuffrand van het groepspaneel. Bouwen
     pas NA Robs kleur-test bij een echte poison. Idee 2 (doel van een groepslid) pas na tank-meting 2. Nu niets. Hyjal-tokens en idee 9 B staan op "later", door Rob nog
     niet gestart.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

- ▶▶▶ VOOR MORGEN (4 dec) — eerst doen
- ▶▶ VOLGENDE BOUWCHAT (21 nov, avond): nieuwe Forever-reeks "leren van Polestar/FlowUp" — punt 4 en 2 GEBOUWD, 1 = B, 3 rust
- ▶▶ VOLGENDE BOUWCHAT: Forever-overzicht "D" — stap 1 en 3 gebouwd; stap 2 wacht op Robs screenshots (20 nov, avond)
- ⏭️ VOLGENDE BOUWCHAT (Bouwchat 17-11 (3) draagt over; laatste commit 542715e, alles gepusht, geen release)
- ▶ OPEN OPDRACHT: `/mh selftest` + vensterlijst (opdracht 7, sparring-chat; Rob: "niks later", dus al op 11 nov)
- 🔜 OPEN na 28 okt (overdracht naar de bouwchat van 29 okt)
- 🔜 OPEN na 26 okt (overdracht naar de bouwchat van 27 okt)
- 🔜 OPEN na 23 okt (overdracht naar de bouwchat van 24 okt)
- 🌅 VOLGENDE CHAT EERST (stand eind 16 okt; bouwchat gearchiveerd door Rob)
- 🌅 16 okt — MORGEN EERST (Rob, 15 okt nacht: "onthoud dit dan kunnen we morgen verder")
- (verslag) 🔴 VOOR MORGEN — Venom Lancer Ori'kassi is geen rare maar een SCENARIO
- 🔴 9 sep — de weekly-vinkjes rusten op bewijs dat niets waard is (OPEN)
- 🆕 30 aug — waar komen onaangeleerde recepten vandaan? (OPEN)
- 🔵 OPEN 29 aug — de SMC-pin zet TWEE waypoints, plus één die niemand vroeg
- 💡 ROB-VERZOEK 19 AUG — "dit soort info moeten wij ook gaan bieden!!!"
- 🎯 MORGEN 19 AUG — PRIORITEIT: de EU-seizoensstart
- ⚠️ OPEN, en het raakt alle vertaalwerk
- 🌅 MORGENVROEG — twee dingen, en Rob brengt data mee
- 🔴 De grootste openstaande vraag (Rob, 11 aug)
- ⏳ Wacht op Rob

📌 Al het afgeronde werk staat in het archief; daar wordt niets meer aan
toegevoegd. Nieuwe regels horen bovenaan dit bestand.
