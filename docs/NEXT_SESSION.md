# Midnight Helper — waar we staan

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

## ▶▶▶ 7 dec (Bouwchat 07-12 (2)) — de stand

R3. 🚀 **RELEASE 5.18.3 — getagd door Bouwchat 07-12 (3)** (Rob via Sparring 07-12, letterlijk: *"Go voor 5.18.3.
   Vermeld ook duidelijk bij de changelog dat we nu een tabblad Extra's hebben voor de extra dingen die we zoveel mogelijk
   gaan vullen in de komende tijd. Zoiets."*). Bevat alles v5.18.2..HEAD (Extras-tab, rust bij level-up, class-quest-
   kaartje, Shaman shocks, gear-tip enchant, fixes). class_check 0 FOUT (Forever build 1.60.1.71309), gather-seed 119
   plekken. ✅ **Staat op CurseForge** (GEMETEN, CF-API 7 dec): 10120359 MidnightHelper-v5.18.3.zip (12.0.7-12.1.7),
   10120399 MidnightHelper-v5.18.3-forever.zip (1.60.1), beide status 4, release; run 47905832212 groen.

SN. 🔢 **"Quest N of M" op het gewone class-quest-kaartje — GEBOUWD door Bouwchat 07-12 (3), wacht op test, NIET in
   5.18.3** (Rob via Sparring 07-12, letterlijk: *"Kunnen wij ook aangeven in ons schermpje hoeveel stappen het zijn"*
   … *"Ja, doe alleen maar de stappen, en de tijd doen we niet."*). ForeverClassQuests.lua: `StepLineOf(c)` = plek
   van `Current(c)` in `c.quests` / aantal (een alt-quest = dezelfde stap). Weggelaten bij een keten van 1 quest en bij
   `strict`-ketens (takken naast elkaar: Dreadsteed, Charger). CQWUpdate zet hem vóór "SHAMAN · LEVEL 20"; extra's
   gebruiken dezelfde hulp (de oude vergelijking `e.alt == s.q` raakte nooit: alt is een lijst). fcq_check 0 fouten.
   ✅ itIT zonder `FCQ_CARD_STEP_FMT` is GOED, geen fout (Bouwchat 08-12, 8 dec, GEMETEN): Forever-itIT GlobalStrings
   (1.60.1.71309) zijn Engels (QUESTS_LABEL "Quests", QUEST_LOG "Quest Log"; controle frFR = "Quêtes"), dus de client
   toont "Quest". Live itIT zegt "Missioni", maar het kaartje is Forever-only. Zelfde vaste keuze als de andere
   Forever-blokken in Translations2026.lua ("No itIT: Forever has no Italian client"). Niets aan veranderd.

GT. 🦺 **GETEST door Rob 7 dec (via Sparring 07-12: *"Volgens mij gaat alles goed zo, toch?"*) — Forever draag-advies
   zwijgt bij een upgrade** (Rob via Sparring 07-12, letterlijk: *"ja doe maar"*). Na de test (GEMETEN op Robs nlNL-
   screenshot): de naam stond dubbel, "Armor +8, Stamina +1 (+8 Armor, +1 Stamina)", en onze naam is niet die van de
   client ("Stamina +1 and Armor +8"). Gerepareerd: `EnchantCost` geeft nu alleen de stats; de naam alleen voor een
   enchant zonder weegbare stats. Daarna de hele soort (Sparring 07-12, onder Robs ja): `ns.ForeverEnchantName`
   (ForeverEnchantCheck.lua) geeft nu zelf de stats in clientwoorden, de spellnaam alleen zonder stats; zo volgen de
   groene upgrade-regel (LoseText), de oppak-melding, Doe dit nu, de grijze regel én het enchant-overzicht (row.name)
   dezelfde deur. Gegrept: dit waren de enige plekken waar FOREVER_ENCH_BY_ID als naam naar de speler gaat. Wacht op
   twee testregels (TESTLIJST "Nieuw (na de test)" en "Nieuw: overal dezelfde woorden"). Belt/Bracers (b) dicht:
   why "score -1.52 = main stats -1.5 + minor [...]; stamina +0, armor -1" leest logisch. Uitkomst B (GEMETEN in een Lua-test met Robs getallen, scratch gt_test,
   score -0.2 exact terug): "main -0.2" was de HELE score (main stats + `minor` Stamina 0,3 / Armor 0,02 / Agility 0,2
   per punt). Nieuw 71 armor = 1,42; gedragen 58 + 8 (kit) armor = 1,32 plus 1 Stamina = 0,3 → -0,2. Spirit telt niet
   voor Enhancement. "stamina +0" was een fout in het why-regeltje: Stamina is `minor`, dus de tie-kolom is altijd 0.
   Het OORDEEL klopt (netto +5 armor, -1 Stamina, +2 Spirit = bijna gelijk); Pawn/Polestar rekenen de kit AFGELEID niet
   mee. Gebouwd A: `EnchantCost` (ForeverQuestHint.lua, na IsBetter): hetzelfde IsBetter-oordeel op het gedragen stuk
   ZONDER de enchant(s) die je kwijtraakt; zegt dat "beter", dan 9e return van `ns.ForeverGearTipText` = grijze
   tooltipregel `FGEAR_ENCH_COST_FMT` (8 talen: enUS/nl/ru + de/fr/es/pt/it in Translations2026, door ons vertaald) met
   naam (`ns.ForeverEnchantName`) + stats ("+8 Armor, +1 Stamina", client-woorden). Gaat vóór de gele sidegrade-regel.
   `/mh wear why` toont nu "score … = main stats … + minor [..]; stamina <echt>, … without that enchant it WOULD be
   better: …". Doe dit nu/Wear it lezen alleen de 1e return: blijven stil (zelfde deur). Belt/Bracers "-1.52": niet te
   meten zonder hun links; Rob stuurt de nieuwe why-regels (TESTLIJST). Testregel in TESTLIJST "7 dec (gear-tip enchant)".
   Oude tekst van het punt: Aanleiding: Rob,
   Ima Shammydude, Shaman 19 Enhancement, Forever. In zijn tas Grizzly Jerkin of Spirit (71 armor, +4 Spirit, BoE); hij
   draagt Burnt Leather Vest (58 armor, +2 Spirit, enchant "Stamina +1 and Armor +8"). Pawn en Polestar: +38% tot +88%.
   MH zwijgt. Rob: *"waarom geen advies voor deze ??"* `/mh wear why`: "[Grizzly Jerkin of Spirit] (INVTYPE_CHEST, bag 0
   slot 20): not better (main -0.2, stamina +0, armor +5, dps n/a, spell damage +0 x 0; enchant(s) you would lose: 15)".
   Ook Patched Leather Belt / Canvas Bracers met "main -1.52".
   A. Bouwen: als MH een draagbaar stuk "net niet beter" vindt, vooral door een enchant die je kwijtraakt, een grijze
      MH-regel in de tooltip met de reden, bv. "MH: not better: you would lose your enchant (+8 Armor, +1 Stamina)" — de
      enchant zoals de client hem noemt. 7 talen. Zelfde deur als `ns.ForeverGearTipText` (ForeverQuestHint.lua:1192),
      zodat tooltip, Doe dit nu en `/mh wear why` het eens zijn. Geen regel bij duidelijk slechtere spullen (geen ruis).
   B. Uitzoeken + fixen als het fout is: waar komt "main -0.2" vandaan als geen van beide Str/Agi heeft (telt Spirit
      negatief? `Score` in ForeverQuestHint.lua:338)? Waarom "stamina +0" terwijl de enchant +1 Stamina geeft (en "armor
      +5": 71 − 58 − 8 = 5, dus de enchant-armor telt wél)? Meet met echte itemdata (gamedata item-tooltips; id's uit de
      links in Robs chat-dump/SavedVariables), per punt GEMETEN of AFGELEID.
   Testregel in TESTLIJST, lint 0 HARD, commit-hash naar Sparring 07-12. Geen release zonder Robs letterlijke go.
   Werk: eerst `docs/OCHTENDRONDE`-achtig ophalen (git status, pull --rebase), dan ForeverQuestHint.lua lezen rond 338 en
   1192 en ForeverWear.lua (`/mh wear why`).

🔴 **WERKREGEL (Sparring 07-12, op Robs vraag *"Zijn alle vragen eerst goed onderzocht in de addons en online?"*): bij elk
"niet te meten" eerst ALLE lokale addons van `_forever_` grepen** — Spoken (`SpokenQuests*\generated\*_lookups.lua`,
`text_table.lua`: gever/inleveraar/questtekst), Polestar (`Polestar_QuestDB\Quests.lua` + `Npcs.lua`, `Polestar_Codex`:
alleen vergelijken, GPL), Zygor (`Guides-Forever`, `Data-Forever\QuestDBData.lua`, `Chains.lua`), QuestieDB. Pas daarna
"NIET GEMETEN" zeggen. Snel: een scratch-script dat `os.walk` over `_forever_\Interface\AddOns` doet en per id een stukje
context print (zo vond ik op 7 dec in één run: Tauren-gever, 97446, de exclusieve mount-groep, Sebastians tweede bron).

ET. 🗂️ **Extras eigen tab + kaartje van een extra — ✅ GOEDGEKEURD door Rob 7 dec** (via Sparring 07-12: *"Ook heb ik de
   extra's bekeken, en dat is goedgekeurd"*) (Rob via
   Sparring 07-12, letterlijk: *"Ja, de [Extras] krijgt een eigen tabblad, en ik volg jouw advies waar je hem neerzet"*; en
   *"bovenaan grooter gewoon staan dat dit dus voor de cozy bag is"*). ForeverOverview.lua: TABS Now · Your class ·
   **Extras** · Find …; weg uit GROUPS.class; TAB_SLOTS 7 → 8 (layout D: 96 + 8×46 + 4×30 = 584 van 600 px, AFGELEID uit
   de constanten, niet in het spel gezien). Optie C (tip in Doe dit nu), B en D bewust NIET (Rob 6 dec: Doe dit nu voelt
   dan "verplicht"). Kaartje (ForeverClassQuests.lua CardData/CQWUpdate): voor `c.optIn` → head = "Quest N of M ·
   <questnaam>", title = beloning (ChainName), icoon = `C_Item.GetItemIconByID(nameItem)` of `c.icon` (mount:
   Ability_Mount_RidingHorse, ook gebruikt in ForeverKeyExtras.lua); de note houdt alleen "open a flight map". Gewone
   kaartjes: class-icoon terug via `f.classIcon`. Tests fcqextras/fcqsbB/fcqquiet 0 fouten.
   Checker-uitzoekwerk (Sparring vroeg): de 7 zachte C6-FOUT (Rogue 12x4 lvl 27 met Priest-macro's) kwamen NIET terug:
   `run class_check --keep` op dezelfde bestanden = 0 FOUT (GEMETEN). Oorzaak AFGELEID: twee lint-runs tegelijk (de
   stop-hook van Sparring en mijn eigen) schrijven hetzelfde `class_check_dump.txt` in de gamedata-cache; de M-regels
   (macro's) hangen aan het laatst geschreven scherm, dus een gemengd bestand plakt Priest-macro's aan een Rogue-scherm.
   Fix-idee (niet gebouwd): een dumpnaam per run (pid) in class_check.py.

RT. 🧪 **Robs test 7 dec (Shaman 19, Crossroads, nlNL) — 3 zinnen gerepareerd, wacht op test** (Sparring 07-12; bugs
   onder Robs eerdere ja). Afgevinkt in TESTLIJST: shaman-rij + 2 regels, class-quest-kaartje en slaapzak komen niet
   vanzelf; Midnight-herstart zonder fouten. Gerepareerd: (1) `ns.ArrowAtStepText` (NativeArrow.lua): `linkKind ==
   "flight"` → nieuw `ARROW_AT_FLIGHT_FMT` ("fly to %s … where you land") i.p.v. "go through". (2) `FTRAVEL_IN_FMT` enUS
   "%s, from %s" (nl "vanuit", es "desde", pt "saindo de", ru "отправление:"; de "ab"/fr "depuis" bleven) + vertrek-haven
   bij naam: step `fromName` = link.aName/bName; N1 kreeg `FTRAVEL_RATCHET`/`FTRAVEL_BOOTYBAY` (AreaTable 392/35, GEMETEN
   per taal; ⚠️ gamedata `--locale` wil de VOLLEDIGE code, `frFR`; `fr`/`de` geven stil Engels). (3) Plek met `pickup =
   true` (Knapsack-rol) → `FCQ_CARD_PICKUP_FMT`/`FCQ_PICKUP_FMT`. Slaapzak heeft dit patroon niet (daar geeft een object
   de quest). Open (Rob kiest): Extras beter vindbaar — opties in het bericht aan Sparring.

XT. 🐂 **Tauren-mount + twijfels — GEBOUWD door Bouwchat 07-12 (2), wacht op test** (Sparring 07-12, onder Robs
   "Alles bouwen"). GEMETEN in lokale addons: 97204 Kar 3690 → Harb Clawhoof 3685 (Polestar Quests.lua ender 3685); 96982
   Harb → Harb (Spoken questlog_npc_lookups + quest_id_lookups "Harb Clawhoof" = 96982; Polestar hetzelfde), doelen Grey
   267226 /1, Brown 267227 /2, White 267216 /3 (Polestar + WH-volgorde). 97446 = dezelfde kodo-quest bij Tylana Clawhoof
   269152, Stonetalon 46.0, 59.9 (Spoken + Polestar). Alle "Your First …"-quests (13 id's) zijn één exclusieve groep
   (Polestar): nieuw `c.doneAny` in Step → één ervan af = mount klaar (ook 97171/98166/99326, de andere Human-paarden).
   `MOUNT_NOT_SHOWN` is nu leeg (mechaniek blijft). Twijfels: (a) Sebastian: Polestar Npcs 55.3, 95.5 = Zephras → pijl
   verplaatst van 59.2, 99.6 naar 55.3, 95.5 (twee tegen één, Icy Veins + één reactie). (b) Red Bag als beloning: NIET
   lokaal te bewijzen; Polestar heeft geen beloning voor 84146, de questtekst (Spoken) zegt alleen dat je de tas op de tafel
   vindt; WH News en Icy Veins zeggen Red Bag 226697 (NIET 10959, dat is de Demon Hide Sack). Open → Rob in het spel.
   (c) Rijprijs: Spoken-questtekst zegt alleen "for a fee"; Zygor discountgold(…,1000000) = 100g; gidsen 100/90g. In-game
   prijs open → Rob. Alles staat in `/mh classquest` (NOT SURE). Checks: fcqextras 0 fouten (incl. Tauren, 97446, 97171),
   fcq_check 0 fouten.

XB. 🎒 **Forever Extras: drie tassen + gratis eerste mount — GEBOUWD door Bouwchat 07-12 (2), wacht op test** (Rob via
   Sparring 07-12, letterlijk: *"Alles bouwen"*). `ForeverClassQuests.lua`, na de slaapzak: `BothFactions(make)` zet een
   keten voor beide facties in CHAINS.ALL. Keys `knapsack` (11324; 624 → 626, start item 4056 uit object 2554 op de STV-
   schepen, `e.item`), `hyjalsatchel` (260307 + Clasp 260308; 93197 → 93406 met objs idx 1 → 93269), `redbag` (226697;
   84135 → 84146), `firstmount` (per ras via `races`, 8 rassen incl. Skyborne beide facties; leer-quest objs idx 1 bij de
   trainer, inleveren bij de mount-verkoper; mount-quest 3-4 "look"-doelen). Tauren eerst weg, ✅ later toegevoegd (XT). Nieuw in de motor: `c.bodyArgs(c, H)` voor eigen Extras-teksten, `c.unsure` (lijst "NOT SURE" in
   /mh classquest, ook de slaapzak-regel nu zo), `cardPrefer` (kaartje volgt de extra van "Help me with this"; Show the way
   in Do this now zet het terug; te zien in de kaartregel van /mh classquest). NPC/OBJ-namen per taal: 25 nieuwe regels
   (WH-tooltips). Zoekwoorden: EXTRA_WORDS in ForeverOverview.lua. Teksten: 15 keys enUS + nlNL, de/fr/es/pt/ru door
   mh-writer (door ons vertaald). Data: `Tools\verhuizing\extras_data_{knapsack,hyjal,redbag,mount}_2026-12-07.md`;
   controleronde `extras_teksten_controle_{A,B}_2026-12-07.md` → gebouwd uit B (vaste ja): mount-inlevering bij de
   verkoper, Red Bag stealth -2 voor Rogues/Druids + fatigue + nieuwe potion in Booty Bay, Knapsack "none are elite".
   NIET ZEKER (in /mh classquest): plek Sebastian Jurgens (59.2, 99.6 uit Icy Veins/reactie; Zephras 55.3, 95.5), Red Bag
   op Wowhead nog "unconfirmed", Hyjal req 56 uit één database, rijles 100g uit gidsen (niet in-game).
   Checks: scratch fcqextras 0 fouten (10 ras/factie-combinaties), fcqsbB 4/4, fcqquiet 16/16, fcq_check 0 fouten,
   luac OK, lint 0 HARD, SelftestData opnieuw (data_check --emit). TESTLIJST "7 dec (tassen + eerste mount)", SITE_SEIN.

## ▶▶▶ 7 dec (Bouwchat 07-12) — de stand

Ochtend: werkmap schoon op dd1d4be; pull bracht 57c78bd (alleen docs van de nachtwachters). Gereleased: 5.18.2.

CQ. 🤫 **Forever: class-quest-kaartje rustiger, net als de slaapzak — GEBOUWD door Bouwchat 07-12, wacht op test** (Rob, 6 dec
   in Sparring 06-12, letterlijk: *"Ja maar dat doen we morgen"*; Sparring 07-12 gaf het door als "Ga"). ForeverClassQuests.lua,
   blok bij `cqwClosedFor`: `CardSeen(id)` = per character (`ns.db.fcqCardSeenChar[<GUID via ns.ForeverCharKey("fcqCardSeen",
   copy=false)>]`) de stap-id waarvoor het kaartje laatst opkwam of stil genoteerd werd. CQWUpdate: kaartje niet op en geen
   `extraWake`/`cardWake` → (a) binnen `CARD_QUIET_S` = 10 s na PLAYER_ENTERING_WORLD (QUEST_LOG_UPDATE rekt dat met 3 s, nooit
   voorbij 30 s) alleen noteren; (b) zelfde id als genoteerd → weg; (c) nieuwe id maar niet `ns.IsCalm()` → `ns.WhenCalm(
   "classquest new step", CQWUpdate)`; anders op + noteren. Al open = blijft volgen. `cardWake`: "Show the way"
   (`ns.ForeverClassQuestGo` wordt onderaan het bestand ingepakt) en aanzetten in Quiet helpers. Kruisje/Escape houden het nu ook
   na /reload weg (punt K hieronder is daarmee opgelost). `/mh classquest`: reden + "last step it came up for". Geen nieuwe teksten.
   Offline: scratch fcqquiet 16/16 (login, zone, questlog, nieuwe stap, Escape, /reload, Go, gevecht, laat-ladende log,
   schakelaar), fcq_check 0 fouten. TESTLIJST "7 dec (class-quest-kaartje rustig)", IDEEEN bovenaan. AFGELEID, niet gemeten:
   10 s is genoeg voor de questlog in Forever na het inloggen (zo niet: een stap die later "landt" geeft nog één keer het kaartje).
   Commit 4143259.

SV. ✈️ **Slaapzak: vliegadvies + route-begeleiding — optie B GEBOUWD, wacht op test** (Samtat; Rob via Sparring 07-12:
   *"Ja, vliegadvies over slaapzak uitzoeken en de route onthouden en begeleiden."* → *"ik volg jouw advies met betrekking
   tot de slaapzak"* = B). Het meeste bestond al (reisplanner, "The way there", routepaneel, ring op de vluchtkaart, pijl
   volgt de keten). Nieuw: CardData (ForeverClassQuests.lua) zet voor een extra (`c.optIn`) "Quest N of #c.quests"
   (`FCQ_CARD_STEP_FMT`) vóór de note, en `FCQ_CARD_OPEN_TAXI` erachter als `ns.ForeverTaxiLearnedCount()` (nieuw,
   ForeverTravel.lua) 0 is. 2 teksten in enUS/nlNL + ForeverClassQuests_{de,es,fr,pt,ru}.lua (door ons vertaald; termen
   als FTRAVEL_FLY_FMT: Flugmeister, maître de vol, maestro de vuelo, mestre de voo, распорядитель полетов). Scratch
   fcqsbB 4/4, fcq_check 0 fouten. TESTLIJST "7 dec (slaapzak B)".
   ✅ Zoekbalk vindt de extra's — GEBOUWD door Bouwchat 07-12 (2), wacht op test (Rob via Sparring 07-12, letterlijk:
   *"Ja dat mag gebouwd worden"*). SearchRows (ForeverOverview.lua, blok "Extras" na de class quests): per extra uit
   ns.ForeverExtrasList één rij, label = e.title (clientnaam), zoekwoorden "extra optional " .. EXTRA_WORDS[e.key]
   (tabel boven SEARCH_TTL; sleepingbag = "sleeping bag cozy bag rest camp"), context FOV_TAB_EXTRAS, klik →
   ShowForeverOverviewPage("extras"). Nieuwe extra = vanzelf mee; eigen woorden in EXTRA_WORDS. Geen nieuwe teksten.
   Scratch fovxsearch 4/4 (96 rijen totaal), luac OK. TESTLIJST "7 dec (zoekbalk extra's)". Tassen/extra's: onderzoek A+B KLAAR, lijst + advies in IDEEEN
   bovenaan ("grotere tassen"), wacht op Robs keuze.

RF. 🛠️ **Regie r.107 [MOET GEFIKST] — GEBOUWD door Bouwchat 07-12, wacht op test** (Rob via Sparring 07-12, letterlijk:
   *"Op vraag twee en drie is het antwoord ja."*).
   1. `SpecBand` (ForeverMacros.lua ~933): nodes buiten X 800-11100 / Y 1900-6000 tellen niet mee; de reden ("N hidden
      talent(s) off the grid not counted, M point(s) in them") komt in `/mh macros check` en ForeverDirection. GEMETEN (DB2 TraitNode
      1.60.1.71309, scratch traitpos): 470 nodes in de 9 bomen; 467 in X 1020-10880 / Y 2120-5740; buiten het raster: Hunter
      104982 (X 102800), Hunter 105003 (Y 39300), Priest 105865 (Y 21300). AFGELEID: posX/posY van C_Traits.GetNodeInfo =
      de DB2-getallen (dat nam de band-code al aan). Zonder posY telt een node zoals vroeger. Scratch specband 5/5.
      Niet aangeraakt: `Modules/SimcExport.lua:407-412` (zelfde vorm; exporteert een gekocht verborgen talent mee naar
      Raidbots) — vraag voor Sparring.
   2. Hemorrhage (ForeverHowToPlay.lua:836 + de/fr/es/esMX/pt/ru/nl, itIT valt terug op enUS): "15%" weg → "do more damage".
      Ronde A (mh-research-a): Kaivax' Forever-post zegt 40% (was 15%); DB2 71309 (5 dec) nog 15% (SpellEffect 693309), geen
      hotfix van 7 dec gevonden → live niet bevestigd. 35 Energy (SpellPower 181408), 1 cp (SpellEffect 693308), 15 s
      (SpellDuration 8), level 30, Serrated Blades ervoor (TraitEdge 132628) GEMETEN. Ronde B (mh-research, Opus) op r. 824 +
      836: alles KLOPT (ook "elk wapen, harder met dagger": SpellEquippedItems 173555; bonus-masker 0x100100 = Garrote +
      Rupture; Preparation 10 min); "van voren" AFGELEID (geen Behind-vlag). Kaivax' post maakt niets anders onwaar. Open,
      niet gebouwd: Boot Knife krijgt volgens de post ook "volgende finisher 10 Energy minder" (r. 836 onvolledig, niet
      onwaar).
   Vervolg (Rob via Sparring 07-12, letterlijk: *"En de andere punten die je vroeg, daarbij volg ik jouw advies."*):
   - SimcExport: GEEN fix nodig. GEMETEN: `Modules\SimcExport.lua` staat alleen in `MidnightHelper.toc` (r. 136), niet in
     `MidnightHelper_Camelot.toc` (positieve controle: ForeverMacros.lua wél daar, r. 98). AFGELEID: de Forever-client laadt
     alleen de Camelot-toc, dus de export draait nooit waar verborgen talenten bestaan.
   - Boot Knife: blijft liggen tot het getal live bevestigd is (Robs keuze).
   - r. 824 "levelen alleen trager dan met Combat": KLOPT, niet veranderd (mh-research, Opus: Mobalytics 4 dec ×2, timesaver
     6 dec, Method 14 nov, games.gg 2 dec zeggen Combat voor solo; geen gids zegt het tegendeel). Alle gidsen zijn van vóór
     of rond de tuning van 4/7 dec, die Subtlety meer gaf dan Combat → over een paar weken opnieuw nakijken. Veiligere
     zin als het moet: "Most guides advise Combat for levelling alone, and Subtlety in a group or with a good dagger."
   Checks: check_drift alleen de 3 oude. TESTLIJST "7 dec (regie-fixes)", IDEEEN bovenaan.

## ▶▶▶ 6 dec (Bouwchat 06-12) — de stand

SB. 🛏️ **Slaapzak-kaartje sprong ongevraagd in beeld — GEREPAREERD door Bouwchat 06-12 (5), wacht op test** (taak van
   Sparring; Rob, letterlijk: *"Ik krijg onverwachts deze meldingen tussendoor … ineens stond hij weer in beeld."*).
   Oorzaak GEMETEN door Sparring in de account-SavedVariables: `fcqExtras = { sleepingbag = true }` gold voor het hele
   account. Nu `ExtraDB()` in `Modules/ForeverClassQuests.lua`: `ns.db.fcqExtrasChar[<player GUID via ns.ForeverCharKey,
   copy=false>][key]`; de oude `ns.db.fcqExtras` wordt weggegooid (`fcqExtrasOldDropped`), niet overgezet. Kaartje voor
   een extra (`d.extra` uit CardData) komt alleen op met `extraWake`: "Help me with this" (ForeverExtraStart) of
   QUEST_ACCEPTED/QUEST_TURNED_IN van een quest van die keten (via ns.WhenCalm; QUEST_ACCEPTED leest `arg2 or questID`
   zoals ResetRoutine). Al open = blijft volgen. Kop `FCQ_CARD_EXTRA_HEAD_FMT` (7 talen, door ons vertaald).
   `/mh classquest`: "extra switched on for this character: … (waarom)" + de kaartregel zegt waarom hij wegbleef.
   Gemeld, toen NIET veranderd: de class-quest-kaartjes zelf kwamen wél ongevraagd op (login, zone, questlog-ververs) —
   ✅ 7 dec veranderd, zie CQ hierboven. Checks: fcq_check OK, luac OK, drift 3 oude, lint.

SH. 🌩️ **Forever Shaman: Earth Shock vs Flame Shock in de class-teksten — GEBOUWD door Bouwchat 06-12 (5), wacht op test**
   (TESTLIJST "6 dec (shaman shocks)", IDEEEN bovenaan; `/reload`). Wat er nu staat (GEMETEN in de class_check-dump):
   Enhancement-rij 1 vijand = Searing Totem → Lightning Bolt → Flame Shock (Earth Shock geen stap meer, ook niet `step`);
   onder de rij via nieuw `s.order` (data.orderNotes, zoals ORDER_BEHIND) `FHOWTO_EARLY_ESHOCK_SOON_FMT` (band 2, needs de
   Flame Shock-ranks uit ForeverSpellIds) en `FHOWTO_EARLY_ESHOCK_CAST_FMT` (alle richtingen; vervangt INTERRUPT voor de
   Shaman). Weg: FHOWTO_EARLY_FSHOCK_GRP_FMT (key uit alle packs). Tooltips: SHOCKCD (nu 3x %s), FSHOCK_AOE_TIP (zonder
   getallen: Call of Flame 16038 maakt FS langer), SSTRIKE_TIP_FMT (Stormstrike 17364 + Earth Shock, clientnamen; NIET in de
   dump te zien, checker kent geen talenten). Enh-stap 4 herschreven in enUS + 7 ForeverHowToPlay-vertalingen (FS vóór ES).
   Controleronde A+B (Opus): `C:\Users\RobHu\Tools\verhuizing\shaman_shocks_controle_{A,B}_2026-12-06.md`. Feiten KLOPT
   (DB2 71309). Gebouwd uit B (vaste ja): AoE-tip zonder "hooguit 2", vanaf 25 Earth Shock direct na Stormstrike, "brandt
   al? Earth Shock". Bewust NIET: CAST-regel alleen band 2 (A; de oude interrupt-regel stond ook bij alle richtingen);
   SHOCKCD noemt Frost Shock al vóór 20 (A; was al zo). Open bijvangst (A): frFR RMAC_SH_FLAMESHOCK "Horion de flamme" →
   client "Horion de flammes" (Translations2026.lua ~23808). Level 4-9: Earth Shock staat niet in de rij (was al zo;
   Mobalytics zegt daar "on cooldown") — niet aangeraakt. Checks: class_check 0 FOUT / 60 NAKIJKEN, drift alleen de 3
   oude, lint HARD 0.
   Oorspronkelijk: Bouwchat 06-12 (4) gaf het meteen door wegens grote context. Rob via Sparring, letterlijk:
   *"ik speel nu een shaman. Het valt me op dat, als ik één vijand heb, ik Earth Shock moet doen aan het einde, en als ik
   meerdere vijanden heb, moet ik Flame Shock doen. Ik heb het gevoel dat dat niet helemaal klopt. Ik heb meer het idee
   dat Earth Shock een interrupt meer is dan iets wat je erop doet. Kan je dat eens even goed uitzoeken?"* en *"niet
   zomaar zeggen dat ik gelijk heb"*, en op het voorstel hieronder: *"ja"*.
   Onderzoek (twee onafhankelijke Opus-helpers, oordeel "deels goed"): `C:\Users\RobHu\Tools\verhuizing\shaman_shocks_A_2026-12-06.md`
   en `..._B_2026-12-06.md` — lees BEIDE. GEMETEN (DB2 71309, volgens Sparring): alleen Earth Shock onderbreekt (2 s);
   Earth/Flame/Frost delen 6 s cooldown (Category 19); mana ES r3 85, FS r2 95, Frost 115; FS 12 s DoT. Gidsen na aug
   (Mobalytics 4 dec, Method 24 nov, ForeverDB, Warcraft Tavern): 1 vijand eerst Flame Shock als hij 12+ s leeft, Earth
   Shock voor casters/onderbreken; alleen Icy Veins zegt "Earth Shock on cooldown".
   Voorstel (Robs ja):
   1. Enhancement-rij "1 vijand" (rond 18-20): Searing Totem → Lightning Bolt → Flame Shock als de vijand nog 12+ s leeft,
      anders Earth Shock.
   2. Duidelijke regel: "Caster? Houd je shock vrij en druk Earth Shock zodra hij een spell begint." — waar de speler het
      ziet (in/bij de rij, niet alleen in een tooltip).
   3. Tegenspraak weg: E = "your interrupt" + class-tekst regel 404/420 + tooltip "houd er één vrij" moeten bij de rij passen.
   4. Rij 3+ blijft (Searing → Fire Nova → Flame Shock), met de kanttekening uit het rapport (FS op hooguit 2 vijanden;
      vanaf 26 Magma Totem) als dat in de bestaande opzet past.
   5. Dekking: kijk of Elemental en zonder-richting dezelfde Earth-Shock-als-schade-fout hebben (zelfde regel).
   6. check_drift, class_check, lint HARD 0, controleronde (class-teksten releasepoort: A mh-research-a / B mh-research op
      Opus; tactisch → A ook Opus), TESTLIJST, IDEEEN met Robs woorden. Meld elke stap aan Sparring.

C. 🤫 **Geen pop-ups bij een level-up in een gevecht of dungeon — GEBOUWD door Bouwchat 06-12 (4), wacht op test** (idee
   van Samtat, Discord #suggestions; Rob via Sparring 06-12, letterlijk: *"doe maar A"*). Nieuw `Modules/Calm.lua` (beide
   toc's → spel herstarten): `ns.WhenCalm(key, fn, why)` (rustig = niet InCombatLockdown én IsInInstance-type niet
   party/raid/scenario/pvp/arena; wacht op PLAYER_REGEN_ENABLED / PLAYER_ENTERING_WORLD (+2 s) / ZONE_CHANGED_NEW_AREA;
   zelfde key = vervangen, dus één keer de nieuwste stand), `ns.IsCalm()`, `/mh calm` (Core.lua + CommandList).
   Dekking, alle 14 PLAYER_LEVEL_UP-modules GELEZEN: erdoor gaan LevelUpFireworks (`ns.FireFireworks`; de oude
   "max 60 s"-regel is weg), ForeverTrainer (OnLevel: regel + trainer-pagina), ForeverDoNow (`levelHold`: gaat niet open,
   al open blijft), ForeverClassQuests (kaartje, `ns._fcqLevelHold`), MaxLevelWelcome (Midnight "You are 90").
   Niets op het scherm (alleen data/chat/verversen van wat al open is): ForeverChars, ForeverHowToPlay (2×), ForeverMacros,
   SpellbookDump, PlayCardWindow, KeyboardLayoutPrototype, ZoneLevelGate, EventProbe. Bewust NIET: Openables (klein
   secure knopje, al verborgen in gevecht; in een dungeon blijft het, ook voor gewone buit) — gemeld aan Sparring.
   AFGELEID: housing telt als rustig (niet gemeten). Offline: scratch calmtest 12/12, fcq_check 0 fouten.
   TESTLIJST "6 dec (rust bij level-up)".

S. 🛏️ **Forever: quest-helper Cozy Sleeping Bag — GEBOUWD door Bouwchat 06-12 (4), wacht op test** (idee van Samtat,
   Discord #suggestions; Rob via Sparring 06-12, letterlijk: *"Ja slaapzak"*).
   GEBOUWD (GEMETEN in de code): ForeverClassQuests.lua `CHAINS.ALL` (blok "Cozy Sleeping Bag", 2 ketens H/A, velden
   `general`, `low`, `always`, `doneItem = 211527`, `nameItem` = clientnaam van het item); MyChains leest CHAINS.ALL;
   StepRaw "done: item in your bags"; Listed verbergt `general` (geen class-quest-pagina/Zo speel je); CardData pas na
   de eerste quest (`Started`); plek-veld `tip`/`tipMap` (muur Arathi met clientnaam Hillsbrad 1424, richel Loch Modan);
   OBJ_NAMES +9 objecten (63/63 uit het meetbestand); QUEST_TURNED_IN 79976 → `ns.FireFireworks` (nieuw in
   LevelUpFireworks.lua, zelfde schakelaar + gevecht-wacht als de level-up). Overzicht-titel "Quest chain: %s". 5 nieuwe
   teksten (enUS + nlNL + de/fr/es/pt/ru in ForeverClassQuests_<taal>.lua, door ons vertaald; it valt terug op Engels).
   UiMap 1442 Stonetalon / 1417 Arathi / 1424 Hillsbrad GEMETEN (DB2 71309). Offline: fcq_check 0 fouten (1.039.501
   runs), scratch fcqsb 16/16; lua_syntax OK; check_drift alleen de 3 oude; lint HARD 0. NIET in het spel gezien.
   TESTLIJST "6 dec (slaapzak)", IDEEEN, SITE_SEIN. Open: welk object stap 1 echt afsluit (Rob/testers melden).
   🔄 VERANDERD (Rob via Sparring: *"… 'doe dit nu', wordt het een beetje verplicht, en dat klopt niet …"* → *"Ik kies
   voor optie A"*): keten-veld `optIn` + `ExtraOn(c)` (aan = `ns.db.fcqExtras[key]` of zelf een quest genomen);
   `NowPick(withExtras)`: "Doe dit nu"/NowParts NOOIT extras, kaartje/Go/FollowStep alleen aangezette. Nieuw
   `ns.ForeverExtrasList()` + `ns.ForeverExtraStart(key)` (onderaan het bestand, na de CQW-locals). Overzicht: page
   "extras" in groep class (FillExtrasPage, rijen van WiwRow, knop 170 px). 12 nieuwe teksten (FOV_TAB_EXTRAS…,
   FCQ_EXTRA_*, FCQ_SB_BODY met clientnamen) in 7 talen (door ons vertaald). Scratch fcqsb 16/16, fcq_check 0 fouten.
   Hieronder de oude opdracht (ter info):
   Onderzoek: `C:\Users\RobHu\Tools\verhuizing\slaapzak_ronde_A_2026-12-06.md` en `..._ronde_B_2026-12-06.md` (B =
   bevestigd, met bron per cel). Keten: H 79007 / A 79008 → 79192 → 79980 → 79974 → 79975 → 79976 (beloning item
   211527); vereist level 14; alleen wereldobjecten. Onzeker: eindobject stap 1 (415107/415106 vs plank 424010/417072,
   zelfde plek) en de zone van 415106 (3 bronnen Barrens, Wowhead-tooltip Westfall) → in de diagnose melden, niet raden.
   Objectnamen per taal: KLAAR → `docs/forever/SLAAPZAK_OBJNAMEN_2026-12-06.md` (mh-research-a, 63/63 cellen GEMETEN
   in Wowhead Forever-tooltips; controle 61934 deDE klopte). Let op: plank 424010 en 417072 heten in deDE/frFR
   verschillend → per object-id, niet per naam; deDE 424007 "Geschnitzte Figure" letterlijk uit de bron; esMX wijkt af
   bij 6 objecten. Wowhead zet 415106 wéér in Westfall (37.4,50.6) — de tegenstrijdigheid met P/Q/Z (Barrens) blijft.
   Sparrings plan (Robs ja geldt hiervoor):
   1. In de ForeverClassQuests-motor, maar voor iedereen: kaartje per stap, knop = onze pijl, weg via de reisplanner.
   2. Vóór de eerste quest een tip in "Doe dit nu" vanaf level 14 (pijl naar het startobject van jouw factie); weg zodra
      je 211527 hebt of 79976 done is; laag (zoals Study, `low = true`).
   3. Klaar → vuurwerk via dezelfde deur als LevelUpFireworks.
   4. Bronnen: Zygor/Wowhead/DB2 (bron per regel); Polestar (GPL) en Questie alleen vergelijken.
   5. Geen game-ping (SendMacroPing protected) — onze pijl.
   6. Diagnose via `/mh classquest`, offline `tools/fcq_check.lua` (H en A), niet dood/geest, 7 talen (objectnamen =
      clientnaam), TESTLIJST, IDEEEN (Robs woorden + "idee van Samtat"), lint HARD 0, Sparring kort melden.
   GELEZEN door (3) in ForeverClassQuests.lua (alleen Forever-toc, `if not ns.IS_FOREVER`): `CHAINS[CLASS]` = lijst
   ketens `{ key, nameKey, level, faction, races, low, spell, doneAfter, quests = { { q, alt, from, to, objs } } }`;
   plekken `{ npc = "Naam", obj = <objectid>, m, x, y }` — een object-plek gebruikt `OBJ_NAMES[obj]` (r. ~2557, per
   locale) via `NpcName` (r. 2563; zonder `npc` geeft hij "?"!). `MyChains()` (r. 2597) leest alleen
   `CHAINS[classToken]` → daar een tweede bron bij (bv. `CHAINS.ALL`) voor class-loze ketens. `Ready` (r. 2653: level +
   needs), `Current` (r. 2702: laatste done/in-log beslist), `StepRaw` (r. 2985: spell known / doneAfter / get / do /
   turn), `NowPick` (r. 3377: pass 4 = `low`). Zonder `spell` is het een item-keten: `NowSkip` verbergt die na
   level+10 (`ITEM_CHAIN_SPAN`) tenzij `always = true` — voor de slaapzak `always` overwegen, en "klaar" = item 211527
   in bezit (eigen veld, bv. `doneItem`). Vuurwerk: zoek de deur in LevelUpFireworks.lua.

R2. 🚀 **RELEASE 5.18.2** (Rob via Sparring 06-12, letterlijk: *"Testronje voor Midnight Forever is goed gegaan. Je hebt
   een go voor 5.18.2."*). Alles van v5.18.1 t/m 1b7545b + de release-commit: V (Midnight-vliegklok), D2 (dood/geest),
   M (post-envelop + 38 dorpsbussen), K (Kor Gem/Verigan doneAfter, bedankt Samtat). In-game CHANGELOG_5182_1-4;
   RELEASE_NOTES = docs/CURSEFORGE_5.18.2.md. Gather-seed 116 plekken. Herstart in beide spellen. Tag v5.18.2 op
   355bb46, run 47683319376 groen; staat op CurseForge (GEMETEN, CF-API): 10092509 (Midnight) + 10092534 (Forever),
   status 4.

K. 🐞 **Discord (Samtat): Kor Gem bleef hangen — GEREPAREERD** (Rob: *"Kijk maar eventjes."*; Discord-fouten mogen
   gerepareerd worden). ForeverClassQuests.lua: nieuw veld `doneAfter` op een zijketen = klaar zodra die quest van de
   hoofdketen af is (StepRaw, reden in /mh classquest). wolfsbanegem doneAfter 95036; veriganore + verigangem doneAfter
   1654 (zelfde patroon, Alliance). Dekking: de andere ketens met chain-`needs` (whirlwind, bhossca, holylight, mage
   items, tempest, training, firstweapon, notes) zijn geen "haal iets voor de hoofdquest"-zijketens. Offline scratch
   fcqgem 5/5. AFGELEID (niet gemeten in QuestV2): 95036/1654 vragen de gems/het erts (onze eigen objectieven) → de
   zij-quest is daarna niet meer nodig. Het × bestaat WEL (GEMETEN door Sparring: ForeverClassQuests.lua ~4053-4058,
   `cqwClosedFor = f.stepId`), maar een gewone variabele, dus na /reload of inloggen komt de kaart terug (AFGELEID).
   Samtat kan tot de update op × klikken (helpt tot de volgende /reload). ✅ 7 dec meegekomen met CQ: × (en Escape) wordt
   nu per character in ns.db onthouden (fcqCardSeenChar), ook na /reload — wacht op test.
M. ✉️ **Forever-post: envelopje GEBOUWD + getest; dorpsbussen GEBOUWD** — 37 rijen + Booty Bay live (ForeverCitySpots.lua,
   blok "Village mailboxes", uit ronde B hoofdstuk 8; 37 GEMETEN met grep). Niet erin: de 24 met één bron (Hyjal 2482,
   Zephras 2521, Riverglades 2548, Alterac 1416, Felwood alleen H, …). Ronde B: Hyjal-id 198 was FOUT (2482); Lakeshire
   21.3,46.5 (Zygor in het Classic-kader). TESTLIJST "6 dec (post)" punt dorpsbussen. Oude kop hieronder:
   **Forever-post: envelopje GEBOUWD, dorpsbussen OPEN** (Rob via Sparring 06-12, letterlijk: *"Kunnen wij in (doe ik
   nu in het fancy onderin links naast de gear) een envelopje krijgen? En als ik die aanklik, de link naar de
   dichtstbijzijnde brievenbus"*; *"ik kies ook B, ook dorpen"*). Code: ForeverVendors.lua (ForeverMailWaiting/Nearest/
   GoNearest/Slash), ForeverDoNow.lua (MailText links naast DurText; events UPDATE_PENDING_MAIL/MAIL_INBOX_UPDATE/
   MAIL_CLOSED). TESTLIJST "6 dec (post)". OPEN voor de opvolger: (1) ronde B (`DORPSBUSSEN_RONDE_B_2026-12-06.md`,
   mh-research) afwachten/lezen, dan de 2+-bronnen-rijen in ForeverCitySpots.lua (kind "mail", bron per regel, zelfde
   vorm als de stadsrijen; ONE SOURCE als commentaar); (2) Sparring melden hoeveel. Ronde A: 38 live / 21 één bron;
   Lakeshire twijfel (Zygor x 26.4 tegen wowfdb/Wowhead 21.3-21.6). HasNewMail GEMETEN in Forever (Rob: `true`);
   envelop + tooltip + klik = pijl getest door Rob (*"Dus dat stukje werkt."*), en weg na ophalen ook (*"het
   envelopje is inderdaad verdwenen"*). Open: alleen de dorpsbussen.
V. ✈️ **Vliegklok ook voor Midnight — GEBOUWD, wacht op test** (Bouwchat 06-12 (3); Rob, letterlijk: *"Kunnen we dit
   ook in de Midnight Helper zelf voor Midnight bouwen, of zit dat er nu al in?"* en *"Ja."*). Nieuw
   `Modules/FlightTrips.lua` (beide toc's): reis in de lucht + leren, ONGEWIJZIGD verhuisd uit ForeverTravel.lua;
   elk spel geeft een deur via `ns.FlightTripSetup(cfg)`. Forever-deur in ForeverTravel.lua (zelfde db-sleutels
   foreverFlight*, zelfde landingscheck bij de meester). Nieuw `Modules/FlightTripsMidnight.lua` (alleen retail-toc):
   van/naar uit de vliegkaart-pins (slotIndexToPin[slot].taxiNodeData.nodeID; state 0 = waar je staat — GEMETEN in
   Robs SavedVariables taxiSeen, bv. Shadebasin Watch 3129 state 0), terugval GetAllTaxiNodes.slotIndex (NIET gemeten)
   en de stand bij het openen. GEEN schatting (snelheid niet gemeten): eerste vlucht telt op, tooltip pas na één vlucht.
   Landing in Midnight niet te controleren → telt tenzij vroeg landen (nieuwe TaxiRequestEarlyLanding-hook, ook
   Forever), laadscherm of < 70%. db: flightTimes/flightCounts/flightNow. ForeverFlightTimer.lua nu in beide toc's
   (guard weg, API ns.FlightTrip*, PinSlot-terugval, dood/geest = paneel weg, `/mh flighttimer` noemt het spel en de
   deur). Schakelaar Midnight: SettingsDefs.lua kopje Route-pijl (FFLY_SW + nieuw FFLY_SW_DESC_MN, 6 talen; it valt
   terug zoals de andere FFLY_*). Offline 24/24 (scratch flytest2: Midnight leren/70%/vroeg/laadscherm/gemiddelde/
   /reload, Forever-schatting 110,1 s via de kern), luac schoon, lint HARD 0 ([34]: 7 oude volgordemeldingen, geen
   nieuwe), drift 3 oude. NIET in het spel gezien. HERSTART beide spellen. TESTLIJST "6 dec (vluchten Midnight)".
   Open: laadscherm-routes in Midnight leren nooit (zelfde regel als Forever) — alleen aanpassen als Rob het ziet.
D2. 💀 **Fout-reparatie: geen "doe iets"-meldingen als je dood/geest bent** (Rob via Sparring 06-12, letterlijk: *"Kunnen
   we deze meldingen weghalen totdat ik weer tot leven ben, zodat ze niet hinderlijk in het scherm staan?"*). NIET in
   5.18.1. `ns.PlayerDeadOrGhost` (MissingBuff.lua, UnitIsDeadOrGhost + secret-check). Toegepast: MissingBuff (buff-,
   wapen- en pet-melding, beide spellen; ook Forever via GetForeverMissingBuffs), Openables ("open"-knop), ForeverDoNow
   (Decision), ActionPrompt (interrupt/dispel, Midnight), DelveItemsPopup (alleen auto-show; verbergt bij doodgaan).
   Events PLAYER_DEAD/ALIVE/UNGHOST (pcall). Diagnoses: /mh buffs, /mh open, /mh donow check, Midnight-buffcheck.
   Bewust NIET: PotionButton en ForeverBlessTip (verborgen toetsknoppen, geen melding), ForeverDisenchant (tas-icoon/
   tooltip), ReadyBoards (alleen bij een ready check / op afroep), PickupUpgrade (je kunt als geest niet looten),
   ForeverRares (informatie over de wereld), het "Je bent dood"-venster en de reisroute (die heb je als geest juist nodig).
   TESTLIJST "6 dec (dood)". luac schoon; NIET in het spel gezien.
R. 🚀 **RELEASE 5.18.1** (Rob via Sparring 06-12, letterlijk: *"go voor 5.18.1"*). Alles van v5.18.0 t/m dd4da20 + de
   release-commit: vluchten (F), gebied-tip (A), gear-tip (B/C), secret-tooltip-fix (E), How you play-tooltips en
   rare-knop/Hearthstone (5 dec). In-game CHANGELOG_5181_1-5; RELEASE_NOTES = docs/CURSEFORGE_5.18.1.md (byte-gelijk,
   GEMETEN). class_check 0 FOUT, gather-seed 115 plekken. Forever herstart, Midnight /reload. Tag v5.18.1 op 8dec061,
   run 47643332993 groen; staat op CurseForge (GEMETEN, CF-API): 10082742 (Midnight) + 10082771 (Forever), status 4.
F. ✈️ **Forever-vluchten GEBOUWD** (Bouwchat 06-12 (2); Rob via Sparring 06-12, letterlijk: *"1, 2 ,3 ja , 4 nee"*).
  Nieuw `Modules/ForeverFlightTimer.lua` (alleen Forever-toc → HERSTART): aftelpaneel tijdens een vlucht, vliegtijd in
  de vliegpunt-tooltip, `/mh flighttimer [test|stop]`, schakelaar FFLY_SW (Quiet helpers). ForeverTravel.lua:
  `ns.ForeverFlightSlotTime`, reis bewaard per char (`foreverFlightNow`, /reload in de lucht), netter leren (laadscherm
  en < 70% tellen niet, gewogen gemiddelde max. 5, `foreverFlightCounts`). Welke vliegkaart Forever heeft (TaxiFrame of
  FlightMap): NIET gemeten, beide gehaakt; Robs `/mh flighttimer` zegt het. 9 teksten FFLY_* (de/fr/es/pt/ru van ons;
  it valt terug). Offline 8/8 (scratch flytest), lint HARD 0. NIET in het spel gezien. TESTLIJST "6 dec (vluchten)".
  FlightGames-dubbeling: Rob via Sparring 06-12, letterlijk: *"ik kies voor a maar ik wil wel een optie voor mezelf om
  hem te testen"* → GEBOUWD: MH-klok en -tooltipregel zwijgen als FlightGames geladen is (reden in `/mh flighttimer`);
  `/mh flighttimer force on|off` (`ns.db.foreverFlightTimerForce`, standaard uit) laat MH toch tonen.
G. 🤖 **Discord-bot #bug-reports** (buiten de repo): `C:\Users\RobHu\Tools\discord_bugs\` (`bug_reader.py`, `nieuw.md`,
  `bijlagen\`, Taakplanner "MH Discord bug-reader" elk uur). Geheugen-item `discord-bug-reports-bot`. Token nooit lezen.

E. 🐞 **Discord-fout gerepareerd: secret spell-id in tooltip** (Rob via Sparring 06-12, letterlijk: *"de Discord-fout, ja,
   die mag natuurlijk gerepareerd worden en alle zestien tooltplekken nalopen."*). Speler: "ForeverProfGuide.lua:148:
   attempt to compare field 'id' (a secret number value …)" via Blizzard_DamageMeter (Forever heeft de damage meter; in
   een gevecht is de spell-id geheim). Gerepareerd: ForeverProfGuide (eerst type + issecretvalue, dan == 1302508),
   ForeverToolGuard (TOOLS[id] zonder check), LootUpgrade (data.hyperlink + GetDisplayedItem in pcall), DelveBossShowcase
   (poiId alleen als leesbaar getal). Nagelopen en in orde (GEMETEN, gelezen): AltProfTip, CraftShoppingList, ForeverBagFull,
   ForeverBlessTip (Clean), ForeverCrates, ForeverDisenchant (geen data-veld), ForeverGatherSpots, ForeverItemTips,
   ForeverQuestHint (link-check; CannotUse in pcall), ForeverSkillup, ForeverWrits, ReagentUse; Achievements.lua:2216 is
   geen tooltip (eigen popup-data). Nieuwe lint-regel **[35]** (HARD): een PostCall die een data-veld leest zonder
   secret-check; 17 plekken beoordeeld, 0 fout, controle OK. NIET in het spel nagespeeld (secret value kun je niet
   nabouwen). Geen release: Sparring stelt 5.18.1 voor, Robs go apart. TESTLIJST "6 dec (secret-tooltip)".
A. 🔨 **Gebied-tip GEBOUWD** (Rob via Sparring 06-12, letterlijk: *"alles ja, paladin is best belangrijk en word het
   meest voor tanken gebruikt,,"*; idee 1 NEE: *"we zijn geen levelingsguide …"*). Nieuw: `tools/forever_zonelevels.py`
   → `Modules/ForeverZoneLevelData.lua` (41 gebieden), `Modules/ForeverZoneTip.lua` (tip + knop "Next zone" + `/mh
   zonetip [test <level>]`), beide alleen in de Forever-toc (HERSTART). Haak in ForeverDoNow.lua (Collect, ACTS.zonetip,
   f.btnZone). 4 teksten FZONE_* (de/fr/es/pt/ru/nl van ons; it valt terug). `/mh queststeps` weer weg (ForeverQuestieDB,
   Core, CommandList); meetuitkomst staat in IDEEEN. Offline 13 gevallen goed (scratch zttest). TESTLIJST "6 dec
   (gebied-tip)". Details en regels: IDEEEN bovenaan.
B. 🔨 **Hunter zonder richting / BM / MM: stamTie aan** (zelfde ja). ForeverMainStats.lua HUNTER. "Doe dit nu" krijgt
   daardoor de bestaande Stamina-gelijkspel-zin (class-tekst → releasepoort: controleronde nodig vóór release).
C. 🔨 **Shaman gear-tip, optie A** (Rob via Sparring 06-12: *"optie a , trek aan"*): rekenwerk GEBOUWD in
   ForeverQuestHint.lua (`curMinor`, Score, MainOnly, Sidegrade zonder dubbel tellen, Explain toont Agility/Stamina,
   nieuwe reden FQH_WHY_MINOR_FMT in 6 talen). GEWICHTEN GEBOUWD uit ronde B (`docs/forever/SHAMAN_STATWAARDE_RONDE_B_
   2026-12-06.md`, AFGELEID): `minor = { AGILITY = 0.2, STAMINA = 0.3, ARMOR = 0.02 }` op SHAMAN + BY_TREE.SHAMAN[2] en
   (zelfde ja, "dezelfde regel") PALADIN + BY_TREE.PALADIN[3] (Paladin-gewichten niet apart onderzocht). Offline (scratch
   qhtest): Robs riem = upgrade (+0,18, B noemt het een twijfelgeval), +3 Str wint van +3 Sta +10 armor, +2 Str wint van
   +4 Agi, Warrior ongewijzigd. TESTLIJST "6 dec (gear-tip)". Controleronde (releasepoort) nog te doen, samen met Prot.
   Prot Paladin GEBOUWD (ronde A + B: `PROT_PALADIN_STATS_RONDE_A/B_2026-12-06.md`): BY_TREE.PALADIN[2] `minor = { ARMOR =
   0.025, INTELLECT = 0.15, STRENGTH = 0.1, AGILITY = 0.1 }`, spellW blijft 0,5 (B: 0,4 ook te verdedigen als spell-items
   te vaak winnen). Defense/Block leest MH niet (sleutelnamen niet gemeten; eerst een /dump van schild 9607). Explain: als
   alleen armor verschilt blijft de reden "more armor". Bijvangst gerepareerd: spell-damage-verlies -10 stond als -11
   (afronden). Offline qhtest 11/11. Controleronde op de delta van vandaag: zie D.
D. 🔎 **Controleronde (releasepoort) op de delta van 6 dec** (Hunter-zin, gear-tip Shaman/Paladin/Prot, reden-teksten,
   gebied-tip-teksten): ronde A (mh-research-a) → ronde B (mh-research) → `docs/forever/CONTROLERONDE_A/B_2026-12-06.md`.
   Ronde A KLAAR: 0 FOUT, 7 twijfel. Meteen gerepareerd (vaste ja controleronde): F10 deDE "für einen %s" → "für die
   Klasse %s" in FQH_WHY_MAIN_FMT, FQH_WHY_MINOR_FMT en (zelfde soort) FHOWTO_NOT_WRITTEN_FMT ("Für den %s");
   F5 Paladin + Ret stamTie=false (Stamina zit al in minor; de gelijkspel-zin in "Doe dit nu" valt voor hen weg);
   F14 zonetabel: ook NA de uitschieters minstens 3 sub-gebieden → Deadwind Pass eruit (40 gebieden). Alleen
   genoteerd: F4 (Ret-gewichten = Shaman-kopie), F11 (de "Gebiet" vs client "Zone"), F12 (itIT valt terug op Engels).
   Ronde B KLAAR (`CONTROLERONDE_B_2026-12-06.md`): 3 FOUT, 7 twijfel. Gerepareerd: G1 "no stat difference" terwijl
   een hoofdstat afging (Explain kijkt nu ook naar de hoofdstats); G2 rekenruis (1e-16) maakte een exacte gelijkstand
   "beter" (Score rondt af op 6 decimalen); G3 armor telde dubbel als tiebreak bij minor.ARMOR (IsBetter slaat die nu
   over); G7 gebied-tip zweeg/ sprong op 58-59 (volgend gebied: hoogste ≥ level+1, was +2). Offline qhtest 14/14,
   zttest goed. Genoteerd, NIET gedaan: G4 Hunter met alleen meer Stamina ziet "main stats" (oud patroon, alle
   stamTie-classes); G5 "the extra stats outweigh it" ook zonder iets te compenseren (onduidelijk, niet onwaar); G6
   Paladin/Ret-gewichten niet apart onderzocht; G8 vanaf Zephras Isle springt de tip per level tussen continenten;
   G9 FZONE in fr/es/ru letterlijk; G10 dubbele haakjes "(main stats for a Hunter (Beast Mastery))" (sinds 26 nov).
   ➡️ Controleronde op de delta van 6 dec is hiermee AF (A + B, bevestigde fouten gerepareerd).

0. 📏 **NEXT_SESSION gesplitst** (vaste regel; Sparring 06-12 akkoord): bij "1 dec middag (… WACHTRIJ …)", 18 secties /
   462 regels naar het archief (proefrun eerst, `--resplit`). Geen verwijzing vanuit de nieuwere secties (GEMETEN, grep).
1. 🔬 **Forever "volgende quest-stap" + "volgend questgebied": STAP 0** (Rob via Sparring 06-12, letterlijk: *"werk een
   plan uit voor eeen en twee"*, en op 1A/2A/3B: *"jouw advies 🙂 en ik gebruik nu zelf polestar voor forever :)"*).
   NIET bouwen vóór de meting en Robs nieuwe ja. IDEEEN bovenaan.
   - Idee 1 GEBOUWD: `/mh queststeps` (onderaan ForeverQuestieDB.lua, Core.lua-route, CommandList unlisted) →
     `ns.db.questStepsProbe` (laatste 5 runs). Per quest: GetInfo, GetNextWaypoint(+Text), ReadyForTurnIn, IsComplete,
     GetQuestObjectives, GetQuestWatchType, IsOnMap, GetQuestDifficultyLevel; GetQuestsOnMap(je kaart);
     GetSuperTrackedQuestID; UnitQuestTrivialLevelRange; C_Map.GetMapLevels voor je kaart + 7 vaste ids + alle zones
     onder de continenten van 947. "missing"/"error: …"/"nil" apart. lua_syntax OK, lint HARD 0, offline stubtest goed
     (scratch qstest). NIET in het spel gezien. Na Robs test: SavedVariables `_forever_/WTF/Account/…/SavedVariables/
     MidnightHelper.lua`, sleutel questStepsProbe, lezen en Sparring melden. TESTLIJST "6 dec".
   - Idee 2 onderzoek: ronde A (mh-research-a) KLAAR → `docs/forever/ZONE_LEVELS_RONDE_A_2026-12-06.md` (build 71309):
     GEEN zone-bereik in de Forever-DB2 (LFGDungeons TypeID 4 → CT 5146 = nullen; UiMap.ContentTuningID overal 0), dus
     `C_Map.GetMapLevels` geeft op Forever waarschijnlijk 0 (AFGELEID; de meting hierboven beslist). WEL
     AreaTable.ExplorationLevel per sub-gebied (707 rijen) → bereik per zone AFGELEID (bv. Durotar 5-10, Barrens 10-25,
     Riverglades 36-44, Zephras Isle 3-12). Mount Hyjal en Shen'dralas: geen data.
     Ronde B (mh-research, Opus) KLAAR → `ZONE_LEVELS_RONDE_B_2026-12-06.md`: 1, 3 en 5 BEVESTIGD (GEMETEN); 2 bevestigd
     met kanttekeningen. Correcties: startzones beginnen op 1 (valleien hebben ExplorationLevel 0; mobs 1-2 in Elwynn/
     Durotar, Wowhead Forever); A haalt uitschieters niet overal gelijk weg (Duskwood 799, STV Jaguero Isle) → bij de
     bouw één regel kiezen. Factie = AreaTable.FactionGroupMask op de ZONE-rij (2 Alliance, 4 Horde, 0 beide). Nieuw:
     CT 6147-6156 zijn levelbanden (13-18 … 46-55) maar geen client-tabel wijst ernaar (AFGELEID: server). Niet gemeten:
     quest-levels zelf, GetMapLevels in de client. Eindrapport aan Sparring gemeld 6 dec.

## ▶▶▶ 5 dec (Bouwchat 05-12) — de stand

0. 🚀 **RELEASE 5.18.0** (Rob via Sparring 05-12, letterlijk: *"Go"*). Tag v5.18.0 op 8c79697, run 47517687817 groen;
   staat op CurseForge (GEMETEN): 10057927 (Midnight) + 10057968 (Forever), beide goedgekeurd.
   Eerlijk over de controleronde: ronde A (mh-research-a, Sonnet) vond de 3 hotfix-teksten goed in alle 7 talen, GEMETEN
   met Blizzards hotfix-pagina en wago DB2 build 71309. Ronde B (Opus) is NIET afgerond (gestopt door Rob of de app);
   Rob gaf daarna toch zijn go. Vlak vóór de tag: Strider Kick "cooldown 8 seconds" weg in alle talen (ForeverHowToPlay.lua
   :909 + 7 locales; check_drift en class_check schoon, 0 FOUT). Gather-seed opnieuw gebouwd (110 plekken). Release-tekst:
   alleen spelersdingen; de stille kamer-meter bewust niet genoemd. Geen beta-alinea (praktijk sinds 5.1.0, GEMETEN).
   Toc gewijzigd → herstart nodig (staat in de notes).
0a. 🔁 **Forever-fout: Target-knop van het rare-venster** (Rob, BugSack 2× "[ADDON_ACTION_FORBIDDEN] … RunMacroText()",
   text "/targetexact Captain Flat Tusk"; via Sparring 05-12, fout-reparatie). ForeverRares.lua: knop was type "macro" +
   macrotext; nu type "target" + unit = het naamplaatje van die rare (gezocht op GUID, `RareUnit`), anders "target"; geen
   naamplaatje = geen knop + tekst FRALERT_NO_UNIT "Target: come closer" (7 talen, van ons). Volgt plaatjes bij
   NAME_PLATE_UNIT_ADDED/REMOVED (buiten gevecht). `/mh rares why` regel "Target button:"; `/mh rares test` gebruikt de
   GUID van je target, zodat het zonder rare te testen is. AFGELEID dat type "target" werkt in Forever (zelfde soort als
   type "spell", dat GEMETEN werkt); NIET in het spel gezien. Dekkingscontrole macrotext in de Forever-toc (GEMETEN, grep
   met positieve controle ForeverRares): **FastMark.lua** (/tm-knoppen, macrotext1) laadt ook in Forever en WERKT daar:
   Rob 5 dec via Sparring 05-12, letterlijk: *"Tot nu toe, wanneer ik samen in een groep was met mijn zusje, kon ik zonder
   problemen een marker opzetten"* en *"Dat was in Forever, en ik gebruik dan onze balk, inderdaad, die we hebben
   gemaakt."* → niet uitzetten, niet ombouwen. Dus "type macro + macrotext doet in Forever niets" geldt NIET voor elke
   knop; het verschil (/tm vs /targetexact, de template SecureActionButtonTemplate+UIPanelButtonTemplate, of iets
   anders) is niet bekend. MissingBuff: Forever
   zet macroTarget = false (ForeverBuffs.lua:179/496), dus geen macrotext. ForeverBlessTip: verborgen knop houdt macrotext,
   maar de macro klikt hem niet meer (sinds 21 nov EditMacro). ForeverBlock: alleen commentaar. TESTLIJST "5 dec (avond)".
0c. 🔁 **Hearthstone op dezelfde kaart GEBOUWD** (Rob via Sparring 05-12, letterlijk: *"b"* = alleen als lopen meer dan
   3 min langer duurt). ForeverTravel.lua Plan(): HS (en Astral Recall, zelfde bind) mag op je eigen kaart als hij klaar
   is; prijs HEARTH_SAME_MAP_MIN = 3 op de rand, achteraf van de getoonde minuten af. Moonglade/Mage-teleports blijven
   uit (30 nov-regel). `/mh travel` regel "hearthstone on your own map". Nieuwe offline test
   `tools/travel_harness/forever_test.lua` (10/10, via scratch ftest.py met class_check.lua_exe): Robs 977 m = lopen
   (scheelt ~2,8 min), 1200 yd = HS, cooldown/geen HS = lopen, Moonglade/Orgrimmar-teleport nooit, controle andere kaart
   = HS. Oude harness test.lua 28/28. NIET in het spel gezien. TESTLIJST "5 dec (avond)".
0b. 🔁 **Tooltips in "Zo speel je" GEBOUWD** (Rob via Sparring 05-12: *"Go"*). `LinkSpells` in ForeverHowToPlay.lua maakt
   van elke spellnaam (clientnaam + Engels, hele woorden, langste eerst, nooit in opmaak/bestaande link) een spell-link;
   blauw buiten een kleur, alleen link binnen goud; id = hoogste bekende rang. Gehaakt in ForeverOverview FillPlayPage
   (ns.ForeverHookLinks op body.child) en het oude venster. Diagnose `/mh howtolinks` (Core.lua, CommandList
   unlisted). GEMETEN offline (scratch linktest, enUS, 9 classes): 2293 links, 0 opmaakfouten, 6/6 losse gevallen.
   NIET gemeten: niet-Engelse clients (de offline stub kent alleen Engelse namen). ✅ Getest door Rob (via Sparring
   05-12: *"onderstaan getest en goed gekeurd :"*): blauw/goud, tooltip, shift-klik; blauw goedgekeurd. Open in TESTLIJST
   "5 dec (na 5.18.0)": "Heal" in "Healing Touch", andere taal, `/mh howtolinks`.
1. 🔁 **Drie Forever-teksten gerepareerd na de hotfix van 4 dec** (Rob via Sparring 05-12, letterlijk: *"3 teksten  opzoeken
   en evt repareren,"*). Bron: CONTENT_WATCH 2026-12-05 (de Blizzard-tekst is niet door de bouwchat zelf gelezen).
   Lone Wolf 20→15% (ForeverHowToPlay.lua:871 + 7 locales; GEMETEN met grep: elke regel nagekeken); FDG_BMAW_5_D3
   (Bloodmane-Purge) weg uit `does` + alle 7 packs (positieve controle: D2 nog 7×); Strider Kick-zin + "deelt een cooldown
   met Aimed Shot en Multi-Shot" (8 talen). check_drift: alleen de 3 oude gedrifte keys; class_check 0 FOUT (61 NAKIJKEN,
   oud). Wacht op test: TESTLIJST "5 dec". Niet gedaan: Kaivax' class-tuning voor ma 7 dec (nog niet live).
2. ✅ **Testlijst afgevinkt** (Rob via Sparring 05-12: *"1 t/m 4 is goed gekeurd"*): de secties van 4 dec, behalve Polestar
   ronde 2, het 36+-muis-over-randje en twee controles in "4 dec" (navraag bij Sparring). Lege vakjes (409d734): Rogue
   Stealth apart getest (Rob: *"het lege vakje bij rook, dat werkt ook keurig"*); Warrior NIET getest (Rob neemt het
   aan), dat vakje staat weer open. "Doe dit nu" blijft staan in een gevecht: getest; het [Aantrekken]-grijs ook
   (Rob 5 dec, screenshot "… na het gevecht [Deze niet]" met *":)"*; daarna *"Ja dat kwam weer terug"*).
3. ✅ **Paladin slimme zegen nagekeken: NIET kapot, niets gerepareerd** (Rob: *"Paladin blessing checken en evt repareren"*).
   De overdracht dacht "dood door type macro, zoals de oude C-knop"; dat klopt alleen voor de oude /click-weg van 19-21 nov.
   Sinds 71521af (21 nov) schrijft MH de /cast-regel IN de macro "MH Smart Bless" zelf (EditMacro), geen verborgen knop.
   Rob testte dat op 21 nov: *"Ja, hij kreeg werkelijk wat ik gaf. Zowel iemand die niet getarget was, als iemand die wel
   getarget was."* (TESTLIJST 21 nov). GEMETEN 5 dec: ForeverBlessTip.lua sinds 71521af niet veranderd (git log); in Robs
   `_forever_/WTF/.../Ima-Pallie/macros-cache` (30 nov) staan twee door MH geschreven bodies (.old: "/cast [@mouseover,
   help,nodead] Blessing of Wisdom", .txt: de "geen vriendelijke speler"-regel), dus EditMacro werkte nog op 30 nov.
   Diagnose bestaat al: `/mh blesstip`. Nog open (TESTLIJST 21 nov): geen doelwit = niets, `/mh blesstip`-regels, in een
   gevecht de laatste keuze, de chatregel. Bijvangst: Ima-Magieman (mage) heeft nog een oude "MH Smart Bless" met
   "/click MidnightHelperSmartBless" (doet niets; MH werkt hem niet bij voor een niet-paladin). Niet aangeraakt.
   ✅ **Rest-tests gedaan** (Rob via Sparring 05-12: *"paladin testen zijn afgewerkt en goed gekeurd"*, 2 screenshots:
   `/mh blesstip` met "mouseover WARRIOR → might", macro "/cast [@mouseover,help,nodead] Blessing of Might", en de
   chatregel "geen vriendelijke speler"). TESTLIJST 21 nov afgevinkt. Bijvangst gerepareerd: in de `/mh blesstip`-tabel
   heetten Warrior én Warlock "WAR"; Warlock is nu "WLK" (alleen diagnose, ForeverBlessTip.lua). Wacht op niets.
4. ✅ **Testlijst 3 dec + 4 dec Upgrade afgevinkt** (Rob via Sparring 05-12, letterlijk: *"1 2 4 en 5 gedaan en goed
   gekeurd"*): "3 dec (na 5.17.0)" werpbijl-tooltip, "3 dec (nacht)" controleronde (hele sectie, ook Overview), "3 dec —
   Forever Warrior" nieuwe wapensoort, en "4 dec — geen Upgrade" incl. de 2 controles. Blijft OPEN: "3 dec (later)" When
   needed + Dampen Magic (punt 3 van Robs lijst), en de andere 3 dec-secties (laat, avond).
5. 📝 **Nieuw IDEEEN-item, alleen docs:** Forever bazengids "Je bent in: [kamer]" + de baas van die kamer (idee 1 uit het
   Twinmap-onderzoek). Rob: *"begin met een maar zoek eerst alles af voor dat ik moet gaan meten in een dungeon …"*.
   JA voor onderzoek; het onderzoek loopt bij Sparring 05-12. NIET bouwen vóór het rapport en Robs ja. Idee 2 en 3
   (pijl naar groepslid; verdieping per groepslid) nog niet gekozen. Verwijzing staat ook onder het Twinmap-item.
6. 🔨 **Twee bouwsels** (Rob via Sparring 05-12, letterlijk: *"beide ja en bij 2 standaard aan"*). Wacht op test: TESTLIJST
   "5 dec (later)".
   - **A. "Doe dit nu" blijft staan in een gevecht** (ForeverDoNow.lua: KeepInCombat, `ns.db.foreverDoNowKeepCombat`,
     nil = aan). Tandwieltje 4e regel, Opties-vinkje `mh_foreverDoNowKeepCombat` (SettingsDefs.lua), `/mh donow combat
     on|off`, `/mh donow check` toont het. Tekenen 0,1 s na PLAYER_REGEN_DISABLED (in dat event zegt InCombatLockdown nog
     false; AFGELEID uit Blizzards volgorde, niet in Forever gemeten); daarna geen hertekening tot het gevecht voorbij is.
     5 nieuwe keys + GEAR_TIP en SET_FOREVER_DONOW_DESC aangepast ("Hidden in combat" klopte niet meer), in 7 talen;
     de/fr/es/pt/ru zijn onze eigen vertaling (niet native nagekeken). itIT valt terug op Engels (had deze keys al niet).
   - **B. Stille kamer-meter** (onderaan ForeverDungeonGuide.lua) → `ns.db.foreverRoomLog` {rooms, bosses}; max 300
     rijen elk. `/mh bosses rooms [reset]`. Na Robs dungeon + /reload: de SavedVariables lezen (`_forever_/WTF/Account/
     …/SavedVariables/MidnightHelper.lua`, sleutel foreverRoomLog) en Sparring het resultaat geven. Pas daarna "Je bent in".
   - Checks: lua_syntax OK, check_drift alleen de 3 oude keys, class_check 0 FOUT, lint HARD 0 (een `and false or` van
     mij zelf eerst gerepareerd).
7. 🔨 **Code-doorlichting** (`C:\Users\RobHu\Tools\verhuizing\code-doorlichting-2026-12-05.md`; Rob via Sparring 05-12:
   *"begin met 1 t/m 7 …"* en *"go tot je klaar bent voor 9.59 mijn tijd voor alles"*). Wacht op test: TESTLIJST
   "5 dec (code-doorlichting)". Geen enUS-tekst veranderd (geen check_drift nodig).
   - Gedaan: A1 PartyTargets `local` (EnsureDispelGlow, ApplyDispelAttributes); A4 rem 1 s in DelveCoach en 0,25 s in
     DelveItemsPopup (OnUpdate); A7 pcall-uitkomst van EditMacro (InterruptMacros) en SaveBindings (ApplyLayout ×3,
     BarEightKeys, ForeverMacros ×2) → Engelse chatregel bij mislukken; A2 package.ps1 gelijk aan .pkgmeta (+ Media/.gitkeep
     in beide); A8 nieuw `ns.SafeRegisterEvent` (Core.lua) in LayoutGrowth en HomeDashboard; A6 NativeArrow hergebruikt de
     activeLead-tabel (GEMETEN: niets vergelijkt hem als tabel, alleen TargetKey/leadWorldKey-tekst; GetActiveLead geeft een
     kopie); B1 nieuw `ns.EscapeCloseOutOfCombat` (Core.lua) voor de reispopup (Delves.lua) en het Hearthstone-venster
     (TravelRoute.lua; daar ook slepen alleen buiten een gevecht, zoals FastMark); B2 migraties (Core.lua
     RunSchemaMigrations): stopt bij de eerste fout, `schemaVersion` alleen tot de laatste gelukte stap, fout in
     `db.schemaMigrationError`, bij downgrade blijft het nummer staan; B4 MissingBuff: UNIT_AURA alleen player+party1-4
     (3 frames), in een raid het oude alle-units-event (wisselt op GROUP_ROSTER_UPDATE/PLAYER_ENTERING_WORLD).
   - Bewust NIET veranderd: A5 InterruptScore (OnInterrupted stopt al meteen zonder `pending`; RegisterUnitEvent zou
     vijanden op naamplaatjes missen). B5 CombatSafety: niet aangeraakt, eerst de dungeon-test van B4.
   - Ronde 2 (Sparring: *"Pak de kleine punten zonder nieuw bestand op"*): B6 Rares + HomeDashboard tekenen het paneel
     hoogstens 1× per 0,2 s en alleen als het zichtbaar is (HomeDashboard nu IsVisible i.p.v. IsShown); de rare-route
     (ns.Travel.Refresh) zelf niet geremd. B7 alleen DialogPopup: de schaal-ticker stopt als alle vensters uit de lijst
     schaal hebben. CombatLogLamp en ClickCard moeten blijven pollen (geen event voor /combatlog of een /df-wissel);
     Core 1388, NativeArrow, TravelRoute ×3, QuickBar, WindowStack niet bekeken. B10 niet gedaan: VaultReminder knippert
     alleen zolang het frame zichtbaar is (GEMETEN) en dat op de minimapknop van een andere addon; MissingBuff 750 en
     CombatSafety 264 niet bekeken.
   - Ronde 3 (alleen de linter): A3 = nieuwe lint-controle [33] "namen bovenaan een bestand zonder `local`" (komen in
     _G). HARD (Sparring: *"een echt globaal lek: dat mag HARD"*). Eerste run 93, allemaal vooraf gedeclareerde locals
     (`local X` … later `X = function`); die slaat hij nu over → 0 (GEMETEN, controle OK). Uitgezonderd: BINDING_*,
     SLASH_*, MidnightHelper*, _G. Raakt het spel niet.
   - Ronde 4 (Rob via Sparring: *"we hebben nog 9 minuten dus ik denk dat die 3 er nog voor kunnen :)"* = C1, C3, C4):
     C4 = lint-controle [34] "Forever-toc vs retail-toc" (SOFT): gedeelde bestanden in een andere volgorde (het kleinste
     aantal dat moet verhuizen) en bestanden die alleen in de Forever-toc staan. Eerste run: 31 andere volgorde, 0 alleen
     Forever (GEMETEN; zelfde 31 als het rapport). Die 31 NIET rechtgezet (een toc-wijziging = herstart; eerst kijken of
     de volgorde ergens toe doet).
   - C1 GEDAAN en ✅ GETEST (Rob via Sparring, na herstart in Midnight én Forever: *"alles werkt probleemloos zonder
     fouten."*): 106 van de 107 Forever-bestanden
     uit MidnightHelper.toc; ze staan nu alleen in MidnightHelper_Camelot.toc. Alleen bestanden die op retail bovenaan
     stoppen (`if not ns.IS_FOREVER then return end` vóór elke andere regel, alleen `local x = ...` ervoor; GEMETEN per
     bestand). Dus op retail verandert alleen de laadtijd (~6,5 MB minder). ForeverKeyExtras.lua blijft in beide tocs
     (stopt niet bovenaan). Lint parse_toc leest nu beide tocs (anders ns-functies "nooit gedefinieerd"); [34] deel b
     meldt nu alleen een alleen-Forever-bestand dat op retail NIET bovenaan stopt. Andere tools die de toc lezen
     (event_check, check_drift, release_text_check, locale_probe, i18n_*) nagelopen: geen wijziging nodig (GEMETEN).
   - C3 BESLOTEN: laten zoals het is (Rob via Sparring: *"jouw advies volg ik op 🙂"*; advies was C). Later eventueel A
     (aparte dev-addon). Reden: een toc kent geen schakelaar en de probes zijn verplichte diagnoses.
   - Getest (Rob via Sparring): geen rode fout in Midnight en Forever; buff-melding solo + dungeon *"keurig op tijd"*.
     Daarmee is de voorwaarde voor B5 (CombatSafety) vervuld: B5 kan later. Niet gebouwd.
   - Lint [34] na C1: nog 7 gedeelde bestanden in een andere volgorde (was 31; de rest waren Forever-bestanden). Niet rechtgezet.
   - Vanaf 10:00 geen Fable meer (Rob: *"fable alleen zoals vooraf is afgesproken"*): vaste helper-tabel.
   - OPEN: B5, B8 gedeeld hulpbestand (nieuw bestand = toc = herstart), B3,
     rest van B7, B9 (voorvoegsel-per-familie bij [18], nooit-aangeroepen ns-functies bij [9]), B10, C2, C5, C6.
8. 📝 **Alleen docs** (Rob via Sparring 05-12, letterlijk: *"Beide ja"*):
   - TESTLIJST opgeschoond: de 21 secties van 2 en 3 dec (87 open punten) staan nu als één sectie "Oude tests 2-3 dec
     (samengevoegd 5 dec)" met 72 kortere punten. Ingedeeld: Midnight (Overview, december-events), Forever voor elke
     class, Forever per class, en de meetpunten apart onderaan. Niets afgevinkt. De oude tekst staat ongewijzigd in
     TESTLIJST_ARCHIEF.md, "Vierde verhuizing, 5 dec" (open punten daar = `[samengevoegd 5 dec]`). 4 dec: 0 open punten (GEMETEN).
   - 1 dec en ouder: Rob koos B (via Sparring, letterlijk: *"B"*) → naar TESTLIJST_ARCHIEF.md, "Vijfde verhuizing":
     401 secties, 1577 open punten als `[vervallen, niet getest (Rob 5 dec: B)]`, 355 al-afgevinkte punten zoals ze
     waren (GEMETEN met het verhuisscript; open voor + na klopt: 1669 = 1577 + 92). In TESTLIJST blijven 12 secties
     (2-5 dec) met 92 open punten. Telefoonpagina niet opnieuw gebouwd.
   - IDEEEN: nieuw item "Forever verzamelplekken op de kaart: per soort aan/uit, grijze nodes verbergen, eigen icoon"
     (Idee, Rob: ja, in de lijst). Alleen het idee, geen Twinmap-code of -data.

## ▶▶▶ VOOR MORGEN (4 dec) — eerst doen

1. ✅ **5.17.0 staat op CurseForge** (GEMETEN 3 dec avond, na ~4 uur "Processing"): 10014075 Midnight (12.0.7-12.1.7)
   en 10014116 forever (1.60.1), releaseType 1. SITE_SEIN staat op "staat op CurseForge". Niets meer na te meten.
2. ✅ **CURSEFORGE_DESCRIPTION.md staat op CF** (Rob 4 dec via Sparring: *"Punt twee is gedaan. De CurseForge-tekst is
   geplakt."*).
3. ✅ **dae741f getest: GOED** (Rob 4 dec via Sparring, screenshot Crude Throwing Axe met de grijze ranged-regel, geen
   oranje regel). Op main, niet in 5.17.0; gaat mee in de volgende release.
3e. 🔁 **RELEASE 5.17.1 getagd (4 dec laat)** — Rob via Sparring 04-12, letterlijk: *"Ja, go voor 5.17.1, en daarna
   gaan we de plaatjes uitzoeken of we het inderdaad weg kunnen halen, ja of nee."* en *"Nu een go voor de 5.17.1."*
   Zijn test vooraf: *"Ja, het C, het plaatje is nu goed na de reload."* (b8d4171 ✅). Releasebestanden byte-gelijk
   (cmp), CHANGELOG_5171_1-4, toc 5.17.1 (beide), SITE_SEIN "getagd". ⏭️ Run + CF-API nameten → SITE_SEIN "staat op
   CurseForge". Run 47408634047 ✅ geslaagd, tag v5.17.1 = b67ecad, GitHub-release met beide zips + release.json
   (GEMETEN 4 dec, `gh release view`). ✅ STAAT OP CURSEFORGE (GEMETEN CF-API 4 dec): 10042441 (Midnight) en 10042489
   (Forever 1.60.1), status 4; SITE_SEIN bijgewerkt.
   ✅ Caster-plaatjes in Bear/Cat: GEBOUWD 4 dec (na 5.17.1, niet in een release). Rob via Sparring, letterlijk: *"Maar
   dit is inderdaad wat ik wil"* en na zijn gevechtstest *"Nee, dit gaat ook goed. Dat vakje wordt leeg, dus ik denk dat
   we de oplossing gevonden hebben."* ForeverBlock.lua `IconRule`/`BodyIdle`: leest de MH-macro zelf; leeg (icon alpha 0)
   als elke /cast-, /castsequence-, /use- en /click-regel een bonusbar-voorwaarde heeft die nu niet past. Daardoor
   ook Rogue (Stealth) en Warrior (stances), met dezelfde code. Events UPDATE_SHAPESHIFT_FORM/UPDATE_BONUS_ACTIONBAR/
   UPDATE_MACROS + de hook op Update. Diagnose `/mh blockicons`. Offline (scratch icons_test.lua): 48236 checks tegen
   een orakel uit de class-tabel, 0 fouten (Druid/Rogue/Warrior, beide layouts, muis-over aan/uit, lv 1-60, macro
   geschreven in de ene vorm en bekeken in de andere). class_check 0 FOUT. ✅ Druid GETEST door Rob (via Sparring):
   *"Ja, dit ziet er keurig uit. Dus dit: ja, super, ben blij mee."* ⏭️ Rogue (Stealth) en Warrior (stances) nog niet
   in het spel getest: TESTLIJST "4 dec (na 5.17.1)". Niet in een release zonder Robs go. AFGELEID, niet gemeten: GetActionInfo-id niet gebruikt (macro via naam); Bartender/ElvUI niet.
3d. ✅ **Mini-controleronde 5.17.1 gedaan (4 dec laat)** — releasepoort van 30 nov. Rob via Sparring, letterlijk:
   *"Ja, ik moet toch een mini-controle vinden."* (Willow: "wil"). Scope: alle nieuwe spelersteksten sinds v5.17.0
   (~21 enUS-keys, spelersdata f1aa163/3190a3a, releasetekst-ontwerp, vertalingen van die keys).
   Ronde A = mh-research-a (Sonnet), ronde B = mh-research (Opus), los van elkaar. B stopte op zijn limiet en leverde
   een deelrapport (niet nagekeken door B: SND/ORFIREBALL/RUPTURE tegen de class-tekst, Holy r.735, FORDER_ROLE*-woorden,
   vertalingen; die deed A wel: OK).
   - Geen harde FOUT in de keys of vertalingen (A: alle keys + vertalingen OK; B: geen FOUT in wat hij zag).
   - Releasetekst Druid C: A + B eens → **gerepareerd** in het ontwerp (36+ Bear = Frenzied Regeneration; terug-naar-
     vorm alleen bij richting Bear/Cat — GEMETEN in de offline test: richting 1/3 heeft geen /click).
   - Releasetekst wapens: B (alleen B) "zegt nog Upgrade als de richting past" → GEMETEN in ForeverQuestHint.lua:788-794
     (blokkeert alleen als fitWhy ~= "yes"): **ontwerp aangepast** ("A weapon that does not fit your direction …").
   - Cone of Cold-regel: B (alleen B) "Ice Lance is een talent" → GEMETEN (ForeverMacros.lua:765 talent=true,
     ForeverTalentNext.lua:430): **gerepareerd**: `needs = 1312002, skipNeeds = true`; zonder het talent blijft Cone of
     Cold een stap in de rij, zoals vóór b17bb7b. Releasetekst zegt het erbij.
   - Scorch "a shorter cast": A + B twijfel → **GEMETEN, klopt**: DB2 71139 Scorch 2948 index 16 = 1,5 s; Fireball 3140
     (18) index 14 = 3,0 s, 8400 (24) index 22 = 3,5 s; Scorch komt pas op 22. Geen wijziging.
   - Talent-reset "1 gold, goes up": A twijfel (spelersmeldingen), B OK tegen de code. Was al A+B op 4 dec (r.117 e.v.).
     Geen wijziging; wel risico zoals toen gemeld.
3b. ⏹️ **Layer Swap-meting vervalt** (Rob 4 dec via Sparring: *"De Layer Swap-meting, die doen we niet, want ik weet per
   god niet bij wie ik het moet vragen."*). Niet meer als open test voorstellen (TESTLIJST 23 nov, IDEEEN Layer Swap).
   Meting 3 (drukte) vervalt ook (Rob 4 dec via Sparring: *"ja"*).
3c. **Upgrade-fout Rogue + Mining Pick gerepareerd, wacht op Robs `/reload`-test** (zie "4 dec" hieronder).
3a. 🔁 **VERSIE 3 GEBOUWD 4 dec avond, wacht op Robs test** (TESTLIJST "4 dec (dag)").
   - ✅ Versie 2 (9ca48cb) GOED: Rob via Sparring 04-12, letterlijk: *"Ja, alles is goed. Ik ging in beer-vorm C-D, wat
     hij moest doen, dubbel kat-vorm precies hetzelfde, en in gevecht ook."*
   - Versie 3 (Rob letterlijk: *"we hebben natuurlijk Rejuvenation standaard ook op een andere knop staan als we niet in
     gevecht zijn. Ik denk dat het beter is om dan de C gewoon daar te laten, want anders hebben we de C niet als we
     tussendoor willen."*; op Sparrings samenvatting: *"Ja, dat klopt."*): niet in een vorm = **Healing Touch** (de base
     van C), ook in een gevecht. Header-attribuut "mhbase"; plaatje: "[combat] Rejuvenation" weg uit de tip-regel.
   - Offline GEMETEN: 0 fouten (+ nieuwe gevallen "zonder vorm" en "C, C, dan met de hand uit je vorm" = Healing Touch).
     class_check 0 FOUT, luac OK.
   - ✅ v3 getest door Rob (via Sparring, letterlijk: *"Ja, dit werkt, en maak hem eerst maar korter."*).
   - 🔁 **Korter gemaakt** (zelfde avond, op dat ja): Druid 36+ richting 2 was 262 bytes met tip-regel (> 255, tip viel
     weg → "?" in een gevecht, AFGELEID). Nu in de knop-tak: de laatste clausule "[nocombat,nobonusbar:1/2/3] <base>"
     wordt "[nocombat] <base>" ALS de clausules ervoor alle bewaakte bars buiten een gevecht al vangen (alleen
     clausules met niets dan nocombat/@player/bonusbar tellen). GEMETEN offline: 40 richting 2 = 245 bytes mét
     tip-regel; <36 = 189. Buiten-gevecht-check per vorm (caster HT, Cat Rejuv, Bear Rejuv/FR) 0 fouten, alle levels.
     Wacht op Robs test (hij is 21: alleen het "<36"-deel is voor hem zichtbaar). NIET gemeten: andere talen (langere
     spellnamen kunnen de tip-regel nog steeds laten vallen; dan "?" als voorheen).
   - ❌ df5f325 in het spel: C werkt, maar **"?" in een gevecht in Bear/Cat**, ook na `/reload` (Rob via Sparring:
     *"ja nog steeds een vraagteken na de reload"*). Oorzaak GEMETEN in Robs `_forever_/WTF/.../Ima-Druiddude/
     macros-cache.txt`: "MH C" had een kale `#showtooltip`; muis-over staat bij hem AAN, de laatste clausule was
     "[nocombat,@mouseover,help,nodead,nobonusbar:1/2/3][nocombat,nobonusbar:1/2/3] Healing Touch" — het inkorten
     ving alleen de vorm zonder muis-over; met tip-regel ~258 bytes → tip viel weg. De offline test had muis-over uit.
   - 🔁 **Gerepareerd (zelfde avond):** (1) de bewaking gaat uit ELKE haak van de laatste clausule; (2) de tip-regel
     zegt "[bonusbar:1/2/3] Rejuvenation" in één keer (was per vorm), en slaat bars over die een eerdere tip al vangt.
     GEMETEN offline (test nu ook met muis-over AAN en level 21): 21 met muis-over = 197 bytes mét tip-regel; zonder
     muis-over 164; 40 zonder muis-over 245. Plaatje in een gevecht per vorm + elke druk: 0 fouten.
     ⚠️ Blijft open: **36+ MET muis-over** = 199 bytes zonder tip (met tip ~279) → daar nog "?" in Cat in een gevecht
     (drukken werkt). Regel van 2 dec: het plaatje valt als eerste weg. Rob is 21: niet zichtbaar voor hem nu.
     Klein randje (AFGELEID uit de test): na C in een vorm toont het plaatje Healing Touch, terwijl de volgende C je
     terugzet in de vorm (het plaatje kent "net op C gedrukt" niet).
   - class_check gaf één keer "screens 3180" (van 3240); opnieuw met dezelfde code 3240, 0 FOUT. AFGELEID: hapering
     in de check zelf, niet in de code.
   Versie 2 (9ca48cb, getest ✅):
   - ❌ Robs test van e8960db (versie 1, hieronder): in Bear én Cat deed C in een gevecht NIETS, plaatje "?". GEMETEN in
     zijn `/mh healbtn`: klikken komen aan ("LeftButton up"), driver ziet Bear, macrotext klopt, ook buiten een gevecht
     via een kale "/click MHDruidHeal" niets. Dus: **een type="macro"-knop doet in Forever niets** (waarom: onbekend).
   - Versie 2: knop **type="spell", unit="player"** (dat soort werkt in Forever, GEMETEN: Disenchant-knop, Rob ✅).
     Header-snippet zet de spell: in Bear/Cat → Rejuvenation; uit een vorm → de vorm ALLEEN als de vorige C in die vorm
     werd ingedrukt (knop-attribuut "mhpending"), anders Rejuvenation. "mhpending" wordt gezet vóór elke klik door
     **SecureHandlerWrapScript(knop, "OnClick", header, pre)** (GEMETEN in Forever-bron
     Blizzard_RestrictedAddOnEnvironment/SecureHandlers.lua: bestaat; pre draait vóór de knop, ook in een gevecht voor
     een beschermde knop; RestrictedFrames.lua: handle:SetAttribute/GetAttribute/GetFrameRef bestaan).
   - Robs regel (via Sparring 04-12, letterlijk: *"Hoe weet hij nou of ik nou in beer vorm wil of dat ik wil in kat
     vorm? En wie weet wil ik C gewoon gebruiken om mezelf te healen."*): niet in een vorm = gewoon Rejuvenation, C kiest
     nooit zelf een vorm. Ingebouwd.
   - Plaatje: conditionele #showtooltip → Rejuvenation in een gevecht (ook als C je terugzet; AFGELEID, niet gemeten).
   - Offline GEMETEN (scratch healbtn_test.lua, snippet én wrap echt uitgevoerd): Druid 15/25/30/40, gewoon Bear/Cat,
     Robs Bear→Cat, Cat→Bear, niet-in-vorm (C,C = 2x Rejuvenation), met-de-hand-terug, 36+ Frenzied: 0 fouten.
     class_check 0 FOUT (59 NAKIJKEN, oude lijst). luac 433 bestanden OK.
   - NIET gemeten: dat Forever de spell-knop via `/click` in een gevecht echt cast. Robs test.
   - Werkt het niet: terugval = de oude C (inline castsequence), alleen als Rob dat kiest via Sparring.
   Versie 1 (e8960db, werkte niet):
   `Modules/ForeverBlock.lua` HealButton (boven BodyRaw): verborgen SecureActionButton `MHDruidHeal` (type macro,
   **useOnKeyDown = false**) + aparte SecureHandlerStateTemplate-header met state driver
   "[bonusbar:3] bear; [bonusbar:1/2] cat; none"; _onstate zet bij bear/cat de macrotext van de knop op
   "/castsequence [@player] reset=combat Rejuvenation, !<vorm>" (ook in een gevecht); none = laatste regel blijft.
   De C-macro zegt nu "/click [combat(,nobonusbar:3)] MHDruidHeal" i.p.v. de castsequence (93/140 bytes). Geen knop
   (geen RegisterStateDriver, of eerste gevecht vóór de bouw) = oude castsequence in de macro. `/mh healbtn` (Core.lua,
   in MH_UNLISTED_ON_PURPOSE) print knop, vorm, terug-vorm, regels, klikken. ns.db.foreverHealBack.btn = de stand.
   - 🔑 GEMETEN (Gethe/wow-ui-source branch forever, Blizzard_FrameXML/SecureTemplates.lua): SecureActionButton_OnClick
     werkt op een DOWN-klik als useOnKeyDown (attribuut, anders CVar ActionButtonUseKeyDown) waar is, anders op UP.
     AFGELEID: daarom deed de Smart Bless-/click (21 nov, "up", CVar 1) niets. Kan die knop later ook redden (idee, niet gedaan).
   - NIET gemeten in Forever: `/click` met [voorwaarden]; castsequence-plek in een macrotext tussen drukken. Robs test.
   - Plaatje op C in een gevecht kan nu "?" zijn (testpunt; Rob beslist).
   - Offline GEMETEN (scratch healbtn_test.lua, echte snippet uitgevoerd): Druid 15/25/30/40, Bear/Cat/Robs Bear→Cat/
     Cat→Bear, 36+ Frenzied Regeneration: 0 fouten. class_check 3240 schermen 0 FOUT (59 NAKIJKEN, oude C10-lijst).
   - Volgende stap na Robs ✅: release-teksten 5.17.1 (zie hieronder).
   Oude tekst van 3a:
   🔴 **(was OPEN) Druid C-heal-knop optie A** (Rob via Sparring 04-12, melding letterlijk: *"Net was ik in
   B-form en ik was aan het vechten. Ik drukte op C en gelijk weer op C en ik kwam terug in cat-form."*; keuze
   letterlijk: *"A"* = C brengt je terug naar de vorm waar je in stond vóór de eerste C, ook bij wisselen IN een gevecht).
   - GEMETEN in de code: ForeverBlock.lua:786-808 bouwt in een gevecht "/castsequence [combat,…,@player] reset=combat
     Rejuvenation, !<vorm>"; <vorm> = ns.ForeverHealBackForm() (r.1540), alleen herschreven BUITEN een gevecht
     (RewriteHealKeys r.1551, EditMacro). Wissel je pas in het gevecht van vorm, dan klopt <vorm> niet (Robs geval, AFGELEID).
   - Alleen-macro kan A niet: bij de 2e C sta je al in je gewone vorm; een truc met twee castsequence-regels geeft vanuit
     Cat een 2e Rejuvenation (uitgewerkt, niet gebouwd).
   - ✅ **Rob zegt JA** (via Sparring 04-12, letterlijk: *"En de veilige knop bouwen: ik ga er even van uit dat je de
     C-knop bedoelde."*; Sparring bevestigde: ja, de C-knop). Volgorde: eerst veilige C-knop + diagnose + offline tests
     + TESTLIJST, dan Robs test in een gevecht, daarna pas 5.17.1-teksten en release.
   - Grijze plaatjes in Bear Form: NIETS aan doen (Rob, letterlijk: *"laat dit wat maar zo staan. Dat is veilig zo"*).
   - Plan (AFGELEID, niet gemeten in Forever): veilige knop
     (SecureActionButtonTemplate, type=macro) + SecureHandlerStateTemplate met RegisterStateDriver
     "[bonusbar:3] bear; [bonusbar:1] cat; none"; _onstate-snippet zet bij bear/cat (niet bij none) de macrotext van de
     knop op "/castsequence reset=combat [@player] Rejuvenation, !<vorm>" (Dire Bear Form/Bear Form of Cat Form, wat je
     kent). Het combat-deel van C wordt "/click <knop>". Frenzied Regeneration (Bear 36+, eigen clause) blijft. Let op 255
     tekens. Plus `/mh`-diagnose: welke vorm de knop nu onthoudt (CLAUDE.md "kan zwijgen"). Offline test: Bear 10-19,
     Bear 20+, Cat 20+, buiten gevecht ongewijzigd. Daarna lint, TESTLIJST.
   - Daarna: release-teksten 5.17.1 voorbereiden (RELEASE_NOTES + docs/CURSEFORGE_5.17.1.md, alleen spelersdingen sinds
     v5.17.0). NIET bumpen/taggen: Robs go komt letterlijk na zijn test (Rob: *"Ik denk dat we een punt 1-release kunnen
     maken nu, want dan kan zo meteen ook Carola hem downloaden."*).
3d. **Rol-knopjes op "Wat druk je in" GEBOUWD 4 dec nacht (Bouwchat 04-12), wacht op test** (TESTLIJST "4 dec (nacht)").
   Rob via Sparring: *"Daar wil ik graag dan die knopjes hebben …"* / *"Ja, het klopt."*; Sparring: *"Akkoord op A-F"*.
   Code `Modules/ForeverHowToPlay.lua`: ROLE_BUTTONS (Druid 1,2,4 = Bear/Cat/Resto; Priest/Paladin/Shaman 1-3),
   RoleView (ns.db.foreverOrderView[GUID] = rolindex, nil = automatisch), RoleButtonList (alleen speelbare rollen, ≥2),
   RoleOrderSecs(token, lvl, view) — de keuze geldt ALLEEN voor het paneel; ns.ForeverRoleForm (C-heal-toets) volgt
   nog steeds de richting. Vinkje ns.db.foreverOrderRoleBtns (false = uit) in ForeverOverview.lua; `/mh order roles
   on|off` (Core.lua); `/mh order why` print een tweede regel met de knopjes-stand. GEMETEN offline (scratch
   roletest.lua): Druid 25 Bear/Cat/Resto-rijen, klik-terug = automatisch, uit = automatisch; class_check 3240 schermen
   0 fouten; check_drift alleen de 3 oude keys. AFGELEID: klikken in een gevecht werkt (geen secure frames, GEMETEN 0
   in dit bestand) — testpunt voor Rob. Eigen vertalingen de/fr/es/pt/ru (ForeverClassQuests_*.lua).
   Ook: talent-reset-zin in alle packs nu "begint op 1 goud en wordt elke keer duurder" (5/10 betwist, A+B).
   **Na Robs test (Druid 20, nlNL):** ROLE_BUTTONS.DRUID nu 1,2,3,4 (Balance erbij; Rob: *"zouden we ook niet een knop
   moeten hebben voor Moonkin …"*). GEMETEN offline: Druid 25 = 4 knopjes, Druid 10-19 = 3 (Cat Form pas 20), onder 10
   geen; class_check 3240 schermen 0 fouten. nlNL "Beer"/"Kat" → Bear/Cat (clientnaam-regel) in
   ForeverHowToPlay_nlNL.lua (rol-titels + teksten) en nlNL.lua (PLAYCARD_104_TERMS, r.3939, FDIR_DRUID_2,
   FBLOCK_FG_SW_DESC, FORDER_ROLE_TIP_DRUID). Echte dieren (Hunter-pets, NPC-beren, Black Tabby) bleven. Druid-tooltip
   noemt nu ook Balance (7 talen; de/fr/es/pt/ru eigen vertaling).
   **Iconen i.p.v. tekst** (Rob: *"we kunnen ook de iconen gebruiken ipv tekst :)"*): ROLE_ICONS in
   ForeverHowToPlay.lua (vormrol = icoon van de vorm, anders van de talentboom; GEMETEN SpellMisc + TalentTab),
   28 px (OP_ICON); gekozen = gouden rand + gloed, automatisch = witte rand + woord FORDER_ROLE_AUTO_WORD achter de rij,
   rest grijs. Naam van de rol = eerste regel van de tooltip. Offline: roletest zonder fout, 3240 schermen 0 fouten.
   AFGELEID (niet buiten het spel te zien): hoe het eruitziet — TESTLIJST "4 dec (nacht)".
   **OPEN voor de volgende baastip-ronde** (Sparring: "nu niets"): DungeonTips.lua nlNL Ruia "moonkin-vorm"/"beervorm"
   (baasvorm; wat de client toont is niet gemeten).
   **Rol-titels GEMETEN 4 dec** (gamedata TalentTab + SpellName 5487/768, Forever 1.60.1.71139, de/fr/es/esMX/pt/ru):
   alle 27 titels per taal = de naam van die client (fr "Equilibre" zonder É klopt: zo staat het in de client),
   Bear/Cat-titels = woord uit de vormnaam (Bärengestalt, Forme d'ours, Forma de oso, Forma de Urso, Облик медведя).
   Eén afwijking, vraag aan Rob via Sparring: deDE-client kort af tot "Wiederherst" (Druid + Shaman) en "Verstärk";
   wij schrijven Wiederherstellung/Verstärkung. Advies: zo laten (zelfde naam, afgekort om de smalle talent-tab).
4. Rob testen ook TESTLIJST "3 dec (nacht)" (7 punten controleronde).

## ▶▶▶ 4 dec avond (Bouwchat 04-12): "Volgorde nu" — meer Backstab-achtige fouten, alle 9 classes (Rob via Sparring)

Rob: *"En zijn er meer van die "fouten" zoals backstab op de verkeerde plek ? bij welke classes dan ook ?"*. Sparring: start A+B en
bouw (Robs vaste ja 30 nov); keuzes die de speler merkt eerst naar Sparring.
- **Oorzaak (GEMETEN):** de rij neemt ELKE genoemde spell in tekstvolgorde; "of", "anders", "alleen als" ziet hij niet.
- **Gebouwd (ronde A + B eens):** situ-regels in `ORDER_EXTRA` (haalt de spell uit de rij, zin eronder): Mage Fire Scorch (b2),
  Frost Cone of Cold (b3); Shaman Enh Fire Nova (b2; geen zin want de 3+-rij noemt hem al, `aoeSkip`); Warlock Affl Immolate (b1) en
  Destro Bane of Agony (b3) met `FHOWTO_EARLY_STRONG_FMT`; Druid Cat Ferocious Bite; Rogue Rupture (b1, b3) en Sub Slice and Dice (b3).
  6 nieuwe keys `FHOWTO_EARLY_{SCORCH,CONECOLD,RUPTURE,SND,FIRENOVA,FBITE}_FMT` in enUS/nlNL + de/fr/es/pt/ru (ForeverClassQuests-packs;
  vertalingen van ons, niet nagekeken). FIRENOVA wordt nu nooit getoond (aoeSkip) maar staat klaar.
- **Getest (offline, GEMETEN):** class_check_dump met talenten (talenttest.lua) en dagger/zwaard: 3240 schermen elk, 0 fouten.
  Rijen na de bouw: geen Scorch/Cone of Cold/Fire Nova/Ferocious Bite/Rupture meer; zinnen aanwezig. TESTLIJST "4 dec (avond)": Druid Cat ✅ getest door Rob (4 dec, BugSack leeg; ook Druid
  Shred/Claw van "4 dec (later)"). Rogue Rupture/SnD weer open (Rob noemde niet welke zin). Mage/Shaman/Warlock en het
  zwaard-punt nog open.
- **Gat in de test (GEMETEN):** Arcane Blast, Ice Lance, Mind Flay, Holy Shield (`talent = true` in ForeverMacros), Mortal Strike
  (talentknoop), Pyroblast (rank 1 niet bij de trainer) ontbraken in de dump omdat KNOWN geen talenten kent. Met talenten: correct.
- **Healer-rijen:** volgen de soloRow-tabellen (1-2 dec). Klein verschil: Priest Holy-tekst (:735) zegt "Smite and your wand", krijgt de Disc-rij.
- **✅ Beslist (Rob via Sparring, letterlijk: *"En ik volg je advies."*):** K1 Mage onder 10: Frostbolt de stap vanaf 4,
  Fireball een zin (`FHOWTO_EARLY_ORFIREBALL_FMT`, nieuwe situ-vlag `classText` = alleen zonder role band) — GEBOUWD.
  K2 Rogue SnD → Eviscerate, K3 Arcane Missiles/Fire Blast, K5 Affliction-vuller: zo laten. Priest Holy alleen: rij = Smite
  (`soloRowBand`, eigen tekst r.735) — GEBOUWD. K4 Frost Ice Lance: ronde A + B eens (Forever-tooltips/DB2 71139: niet-bevroren 1/2 tot 1/4 van Fire Blast,
  gedeelde cooldown Category 19; gidsen: alleen Frozen/Fingers of Frost) → Ice Lance een zin (`FHOWTO_EARLY_ICELANCE_FMT`),
  de `replaces` van 30 nov weg, Fire Blast weer de laatste stap — GEBOUWD. Offline 3240 schermen, 0 fouten.
  Rob testte d195aa7 (Mining Pick weg) en 3190a3a (Backstab-plek): ✅ afgevinkt in TESTLIJST.

## ▶▶▶ 4 dec (Bouwchat 04-12): Forever "Volgorde nu" — Backstab vóór Sinister Strike (taak 3, Rob via Sparring)

Rob: *"klopt die volgorde wel ?? zou 2 niet voor 1 moeten zitten ??? op een rogue"*. Rij was Stealth → SS (1) → Backstab (2) → Eviscerate (4).
- **Oorzaak (GEMETEN):** de rij sorteert op waar de "Simple order"-tekst een spell noemt (`ForeverHowToPlay.lua` ~3561 FindWord).
  De Rogue-classtekst (:316) noemt "Sinister Strike (1) … Backstab (2) instead" → een alternatief werd een volgende stap.
  Assa (:785)/Sub (:828) zetten 2 al vóór 1, maar hielden Backstab ook zonder dagger. Druid Cat Shred/Claw (:514/:516) = zelfde soort.
- **Onderzoek:** ronde A + B (mh-research, onafhankelijk) eens: Backstab/SS is één keuze, geen twee stappen; Backstab alleen met
  dagger (DB2 Forever: Backstab 53 Daggers only, GEMETEN); Shred achter / Claw voren. Stealth-openers (Garrote/Ambush/Cheap Shot) zijn al situ-regels.
- **Fix:** `ORDER_BEHIND` (ROGUE Backstab→SS met `dagger=true`, DRUID Shred→Claw) na het `replaces`-blok: achter-spell direct
  vóór de voren-spell; geen dagger in de hoofdhand (`MainHandDagger()`, GetItemInfoInstant class 2/sub 15) → Backstab uit de rij.
  Onder de rij een order-regel `FHOWTO_EARLY_BEHIND_FMT` (enUS/nlNL + de/fr/es/pt/ru in de ForeverClassQuests-packs;
  die 5 vertalingen zijn van ons, niet door moedertaalsprekers nagekeken).
- **Getest (offline, GEMETEN):** class_check_dump met dagger en met zwaard, 3240 schermen elk: 0 fouten. Lint 0 HARD, [31] 0 FOUT.
  In-game nog NIET getest → TESTLIJST "4 dec (later)".

## ▶▶▶ 4 dec (Bouwchat 04-12): CLAUDE.md ingekort (324 → 209 regels)

Rob, rechtstreeks in de bouwchat: *"Maak CLAUDE.md korter, naar ongeveer 200 regels. Laat alle regels staan."* → na
de lijst van wat eruit ging: *"commit maar"*. Alle regels staan er nog (83 kernwoorden nagelopen, 0 weg, GEMETEN); de
hele oude tekst staat ongewijzigd bovenaan `docs/CLAUDE_HISTORIE.md`. Rogue-volgorde (taak 3): gebouwd, zie de sectie
hierboven.

## ▶▶▶ 4 dec (Bouwchat 04-12): Forever-upgrade die je spells uitzet (bug Rob, Rogue + Mining Pick)

- Rob via Sparring 04-12, letterlijk: *"Mijn Rogue adviseert nu: upgrade Mining Pick in mijn Main Hand. Als ik dat doe,
  dan kan ik mijn ability die ik gebruik, dat is Sinister Strike, niet gebruiken. … het advies voor Main Hand is dus
  absoluut niet goed."*
- Oorzaak GEMETEN: DB2 Forever 1.60.1.71139: Mining Pick 2901 = Item ClassID 2 / SubclassID 14 (Miscellaneous); Sinister
  Strike 1752 = SpellEquippedItems mask 173555 (geen bit 14); Backstab 53 = mask 32768 (alleen dagger). Het oordeel
  (`ns.ForeverGearTipText` / `IsBetter`, ForeverQuestHint.lua) keek alleen naar stats en DPS. De "past bij je
  richting"-regel was alleen een tooltipregel, en alleen met een gekozen richting.
- Hele soort: scratch `weapreq.py` = alle class-spells (SkillLine CategoryID 7, zonder pets/mounts) x SpellEquippedItems:
  313 rijen, 31 passief eruit (SpellMisc 0x40), plus Weaponmaster / Hack and Slash eruit (talent-procs, AFGELEID). Tabel
  `SPELL_NEEDS` in ForeverQuestHint.lua: elke melee-spell (173555: Warrior, Rogue, Paladin Holy Strike, Shaman-imbues,
  Hunter melee), schoten (bow/gun/crossbow), dagger-spells, shield-spells, Devastate / Lava Lash / Quick Strike.
- Nieuw: `IsBetter` zegt "niet beter" als het item een spell uitzet die je kent en die je huidige wapen/shield toelaat,
  behalve als je richting deze wapensoort noemt (dan upgrade + zin "With this you can no longer use …"). Tooltip: oranje
  regel FGEAR_SPELLS_LOST_FMT (8 talen; de/fr/es/pt/it/ru zelf vertaald, niet door moedertaalspreker nagekeken). Geldt
  voor Doe dit nu, oppak-melding, questbeloning-hint en tooltip (één oordeel). Welke hand een rij nodig heeft = AFGELEID.
- Offline test (scratch weaptest.lua, echte file + stubs): 9/9 OK (Mining Pick geblokt, betere dagger blijft upgrade,
  Combat + zwaard = upgrade met Backstab-zin, two-hander bij shield geblokt, spell niet gekend = geen blok, lege hand =
  geen blok). `/reload` (geen nieuw bestand). Testregels TESTLIJST "4 dec".
- ✅ Beslist (Rob via Sparring 04-12, letterlijk: *"zo laten"*): (1) zonder richting blokt een zwaard over een dagger
  (Backstab), ook als het zwaard beter is; (2) lege hoofdhand + Mining Pick blijft een upgrade (je verliest niets).

## ▶▶▶ 3 dec nacht: RELEASE 5.17.0 (Rob via Sparring 03-12, letterlijk: *"go"*)

- Gewone release, geen beta. Tekst = het voorstel dat Rob zag + één herstart-zin (nieuw bestand MidnightOverview.lua).
  In-game CHANGELOG_5170_1..4. ForeverGatherSeed opnieuw: 77 plekken op 4 kaarten (was 59/3).
  CURSEFORGE_DESCRIPTION.md bijgewerkt (Overview, wapensoort, Skill up kosten): Rob moet hem op CF plakken.
- Tag v5.17.0 / bc62c6e, run 47151931217 groen. GitHub-release heeft beide zips (GEMETEN). CF-API toonde om 16:53Z
  (20 min na de run) nog géén 5.17.0-bestanden; 5.16.0 stond er gisteren binnen 2 min. Open: nameten, en zo nodig Rob
  op de CF-projectpagina laten kijken (keuring of fout bij upload). SITE_SEIN pas op "staat op CurseForge" met file-id's.
- Na de release, op main (Rob via Sparring, bug Troll Prot Warrior + Crude Throwing Axe: *"Is dat niet dan een beetje te
  kort door de bocht?"*): `ns.ForeverDirectionFitText` toetste bow/gun/thrown/crossbow tegen de hoofdhand-lijst. Nu: als
  de richting geen ranged-soort noemt (alles behalve Hunter), grijze regel FDIRFIT_RANGED (ranged slot om te pullen).
  Wands (sub 19) stonden al niet in WEAPON_KEY → zwijgen. 6 talen (it valt terug op enUS; geen FDIRFIT in it).

## ▶▶▶ 3 dec laat (Bouwchat 03-12 (2)): controleronde vóór de release (Rob via Sparring: *"Ja, start de controle ronde maar."*)

- Geen release-go. Scope = alle spelersteksten sinds v5.16.0 (68 enUS-keys), 6 porties, A+B mh-research (Opus).
  Rapporten + reparatielijst: `C:\Users\RobHu\Tools\verhuizing\controleronde-0312-*.md`.
- Gerepareerd (A+B eens of B met bron): FWADV_WAR_9 / NEWTYPE / CAST_NEWTYPE / DRU_NEWTYPE (Druid-regel nu pas vanaf
  level 10, ForeverWeapons.lua), FSKILL_COST_TOTAL_PART_FMT (ingrediënten, geen stuks), FHOWTO_EARLY_DISARM /
  GROUPTAUNT / DAMPEN / SJUSTICE, nieuwe keys FHOWTO_EARLY_TPOISON/TDISEASE (eigen totem-regels). nlNL zelf; de/fr/es/pt/
  it/ru + ForeverClassQuests_* door mh-writer (niet door moedertaalspreker nagekeken). nlNL miste FWADV_WAR_9 (nu erin).
  pt Tanqua→Tanqueia, pt melhoria→aprimoramento (GS 50339), ru Talebound-knop «Редактировать» (GS 48867).
  Overview (P5): INFO_DRAWER_BODY_OVERVIEW/OVERVIEW_SUBTITLE ("naar de details", gear-knop is een venster),
  OVERVIEW_VAULT_MORE (tab toont alleen de World-rij), OVERVIEW_GEAR_ALL_MAX ("upgradable"), Vault-knop = L("TAB_DELVES")
  (OVERVIEW_BTN_VAULT niet meer gebruikt).
  Open P5: NEWS_TALEBOUND "free"/EU 2 dec (alleen A), TALEBOUND_MORE mist Final Confrontation (alleen B),
  OVERVIEW_NEWS_NONE ook als nieuws uit staat (alleen B).
- ✅ Prijs per stuk vs bundel van 5 (Rob via Sparring: *"Ja, laat punt één maar doen."*): GEMETEN, code klopte al.
  DB2 ItemSparse 71139: BuyPrice is per verkoopstapel (positieve controle Refreshing Spring Water 159: 25 / stapel 5).
  `UnitPrice` deelt door VendorStackCount. Alle 5 stapel-5-items (2678, 3371, 3372, 4536, 8925) = BuyPrice/5 = Robs
  eigen Forever-Auctionator AUCTIONATOR_VENDOR_PRICE_CACHE (2, 4, 40, 5, 500); stapel-1-controle 2320/3466/6217/8343 ook
  gelijk. Niets gewijzigd.
- Open: NGRASP "outdoors" (alleen A), SWISDOM "keep using" kost mana (alleen B), client-namen van 42 vertaalde keys niet nagelopen, "ingredient"-woord vs client "reagents" (de/fr/es/pt/ru).
- Checks: lua_syntax OK, class_check 0 FOUT (59 NAKIJKEN, bestaand), check_drift 3 (bestaand, niet van vandaag).
- Releasetekst-voorstel 5.17.0: `C:\Users\RobHu\Tools\verhuizing\releasetekst-5.17.0-voorstel.md` (wacht op Robs go).

## ▶▶▶ 3 dec avond (Bouwchat 03-12 (2)): vijf klussen van Rob (via Sparring: *"Doe alle vijf stappen maar"*)

- ✅ 1 December-events: `GameNews.lua` kreeg `starts` + `lead` + `days`; drie meldingen (Delves Bonus, Midnight Dungeon
  Event, Winter Veil), een week vooraf tot het einde. GEMETEN in live Holidays 12.1.7.71263 (rijen 1559/1560, 1802/1803,
  141). Uren in UTC AFGELEID. Nieuwe keys NEWS_DATE_FMT, NEWS_MON_12/1, NEWS_EV_*_FMT (8 talen + esMX). `{lab}` =
  DELVE_NAME_LABYRINTH (fr/es/pt: met eigen hoofdletter-lidwoord, klein stijlpuntje).
- ❌ 2 Prospecting/Milling: bestaat niet in Forever (GEMETEN 71139). Niets gebouwd.
- ✅ 3 Geld: kosten per ingrediënt + totaal in Skill up "Next step" (`ns.REAGENT_VENDOR_PRICE` in
  ForeverReagentSourceData.lua, anders Auctionator.API.v1.GetAuctionPriceByItemID, anders "no price"). FSKILL_COST_*.
- ✅ 4 Alt-tooltip gear: was al gebouwd op 25 nov (AltProfTip.lua); alleen de IDEEEN-kop was oud.
- ✅ 5 Midnight "eerste blik" (Rob: *"Uiteraard volg je advies."*): nieuwe eerste pagina **Overview**,
  `Modules/MidnightOverview.lua` (nieuw bestand in de .toc). UI.lua: tab `overview` vooraan in TAB_DEFS en sectie me_now,
  Me-kamer defaultTab, LOOK_SCREENS/info-drawer, bouw/refresh in CreateModulePanel/SelectTab; alleen retail. Opent bij
  elke ToggleMainWindow en bij de eerste bouw (`ns.OverviewOpensFirst`); vinkje `ns.db.ui.openOnThisWeek` = zoals
  vroeger (eerste keer Deze week, daarna laatste tab). Vijf kaarten lezen dezelfde bronnen als de tabbladen;
  GearLadder.lua kreeg `ns.GetGearLadderSummary` (stappen open / betaalbaar tegen volle prijs). NavSearch-regel erbij.
  Lint [25] 0 HARD (de scroll hangt in het hoofdvenster, Shift+scroll schaalt zoals op Deze week). Keys TAB_OVERVIEW,
  TAB_TAGLINE_OVERVIEW, INFO_DRAWER_BODY_OVERVIEW, OVERVIEW_* (7 talen; vertaling door mh-writer, niet nagekeken).
- ✅ Talebound-uitleg (Rob: *"Ja, je mag controle start op Talebound uitleg, en de waarschuwing over de reservekopie mag
  er ook in."*): twee GameNews-meldingen `talebound` (herkijk 13 jan 2027) en `talebound_backup` (herkijk **16 dec**:
  is de bug van Edit Mode/keybinds/macro's dan gefixt? Zo nee: nieuwe datum, zelfde id). Nieuw: `moreKey` → regel met
  [+]/[-] die openklapt (`ns.ToggleGameNewsMore`, `ns.GameNewsLineText`; HomeDashboard en de Overview-kaart). Tekst =
  ronde B (Opus). Spelnamen per taal GEMETEN door mh-writer in DB2 12.1.7.71263 (GlobalStrings 54832 Talebound, 60417,
  57079/57082/57083 rollen, 48867/48864 Edit Mode; AreaTable 16402/16391/16409/16387/16533; Difficulty 240/234/238;
  CurrencyTypes 3325/3361; Achievement 64416/64418 Traveling Raven). "Show in Explorer" (Battle.net-app) blijft Engels.
  esMX heeft eigen regels voor alle 4. Niet nagekeken door moedertaalsprekers. Géén Talebound-functie.
- ✅ Rob testte Overview + Talebound na herstart (3 dec): *"Volgens mij ziet het er allemaal goed uit en er zijn geen
  fouten in de buksak."* Daarna: Vault-kaart telt alleen types 3/1/6 via `ns.GetVaultSnapshot` (was alle
  GetActivities = 10; welk type de 10e is: niet gemeten), kaarttitel "Delves" (OVERVIEW_BTN_DELVES). Test: `/reload`.
- Test: TESTLIJST "3 dec (laat)" (de twee reparaties) en "3 dec (avond)".

## ▶▶▶ 3 dec (Bouwchat 03-12)

- Helpers: `mh-research-a` nieuw (Sonnet/high); `tips-xhigh` kreeg model opus; mh-research, mh-research-a en tips-xhigh
  kregen `maxTurns: 60` en `autoCompactWindow: 150000` (Rob via Sparring: *"ik volg je advies"*, *"ja doe beide maar"*).
  Staat in `AddOns/.claude/agents/`, buiten de repo.
- Forever Warrior "Which weapon?": FWADV_WAR_9 nieuw + FWADV_WAR_7 aangevuld (wapensoort eerst leren, skill start op 1,
  BiS kiest om stats; Weaponmaster 20 Arms-punten; tanken met schild = soort maakt niet uit). 7 talen (vertaling door
  mh-writer, niet door een moedertaalspreker nagekeken). class_check 0 FOUT (59 NAKIJKEN, allemaal bestaande C10-rolregels).
  Wacht op Robs test (TESTLIJST 3 dec). Releasepoort: controleronde op deze twee regels vóór de volgende release.
- Zelfde regel voor alle classes: FWADV_NEWTYPE / _HUN_ / _CAST_ / _DRU_NEWTYPE (A+B per groep, eens; zie IDEEEN).
  Ook die gaan mee in de controleronde vóór de release.
  ✅ Commit 9d267a3 (klus 1 af; Sparring gemeld door de opvolger).
- ✅ **Bouwchat 03-12 (2): Dampen Magic + stapel d GEBOUWD** (wacht op Robs test, TESTLIJST 3 dec). In
  `ORDER_EXTRA[...].situ` van `Modules/ForeverHowToPlay.lua`: 21 A+B-eens-regels + Dampen Magic (nieuwe vlag
  `alone = true`: alleen buiten een groep). 18 nieuwe keys FHOWTO_EARLY_DISARM/GROUPTAUNT/NGRASP/HIBERNATE/DASH/
  THREAT/FROSTTRAP/MSHIELD/DAMPEN/CRUSADER/SJUSTICE/TURNUNDEAD/HOLYWRATH/FEARWARD/SHACKLE/TONGUES/RECKCURSE/BANISH;
  hergebruikt: POISON (Poison Cleansing Totem), DISEASE (Disease Cleansing Totem, groep). Challenging Shout + Roar
  delen GROUPTAUNT, Feint + Cower delen THREAT (beide alleen in een groep). Keuzes van mij (AFGELEID): Nature's Grasp
  en Hibernate `caster` (key X/Shift-Q is in Bear/Cat een andere spell); Holy Wrath Holy + Prot; Crusader alleen Ret.
  Block-D-spells kregen `liveD`. Vertalingen de/fr/es/pt/ru door mh-writer (niet door een moedertaalspreker
  nagekeken). 10 twijfels: Rob via Sparring *"Uiteraard volg ik je advies"* → GEBOUWD Cold Snap (Frost, band 3),
  Seal of Wisdom (één regel, alle richtingen), Curse of the Elements (Shift-V); NEE op Scare Beast, Viper Sting,
  Frostfire Bolt (niets veranderd), Seal of Light, Distract, Totemic Call, Curse of Weakness. Keys COLDSNAP/SWISDOM/
  ELEMENTS, 7 talen.
- ✅ Bug "Doe dit nu" (Rob via Sparring: *"elke keer als ik op 'Aantrekken' sta, dan krijg ik ook de tooltip eroverheen"*):
  `ns.ForeverWearLinkEnter` (ForeverWear.lua) toont bij [Aantrekken]/[Wear it] geen item-tooltip meer; de itemnaam in
  dezelfde regel houdt de tooltip (ForeverDoNow OnHyperlinkEnter). Overzichtskaart had dit niet (knop zonder tipLink). Dire Bear Form-notitie niet gebouwd (geen nieuwe regel). Releasepoort: deze regels gaan
  mee in de controleronde vóór de release.
- ✅ Ook (Sparring, controleronde vaste ja): FWADV_CAST_NEWTYPE class-neutraal ("A weapon type you don't know yet"),
  want Priests leren in Forever geen zwaarden (ForeverWeapons: One-Handed Swords classes 399, geen Priest-bit). 7 talen.
- (was) **OPEN voor de opvolger (Bouwchat 03-12 (2)): klus 2 Dampen Magic + klus 3 stapel d BOUWEN.** Al het onderzoek is
  klaar; start GEEN nieuwe onderzoekers. Alles staat in
  `C:\Users\RobHu\AppData\Local\Temp\claude\E--World-of-Warcraft--retail--Interface-AddOns\529cb81a-213c-52d5-8b6a-b9b102b30dd3\scratchpad\`:
  **`d_merge.md`** (A+B naast elkaar, 98 regels: 21 EENS met kant-en-klare enUS + nlNL "When needed"-regels, 15
  EENS-NEE, 10 TWIJFEL met advies, plus Dampen Magic). Ronde-rapporten: `d_A_1..6.md`, `d_B_1..6.md`, `dampen_A/B.md`.
  Opdracht Sparring (Rob: *"we kunnen gewoon alles gaan doen"*): bevestigde A+B bouwen (vaste ja controleronde);
  twijfel → kort naar Sparring met opties + advies. Releasepoort class-teksten blijft.
  - Waar: tabel `situ = { { "Spell", "FHOWTO_EARLY_<X>_FMT" }, … }` per class/richting in `Modules/ForeverHowToPlay.lua`
    (bv. Mage rond regel 2472). Format-string met twee %s: spellnaam, toets. Vertalingen NIET in Translations2026 maar
    in `Locales/ForeverClassQuests_<taal>.lua` (de/fr/es/pt/ru; geen it) + `nlNL.lua`.
  - Let op (merge-helper): 7 voorgestelde keys lijken op bestaande generieke regels (STRONG, UNDEAD, MANA, TROUBLE, SLOW,
    POISON, DISEASE): eerst greppen, bestaande key hergebruiken.
  - Twijfels al gezien: Totemic Call (A ja / B nee), Distract (A nee / B ja), Curse of Weakness (A ja / B nee), Curse of
    the Elements (volgorde vs. when needed), Seal of Light (A ja / B nee), Seal of Wisdom (solo vs. groep), Hibernate/
    Crusader/Holy Wrath richting. Cold Snap level onzeker (20 of 30).
  - Dampen Magic: A+B eens = optionele "When needed"-regel (solo tegen casters/elementals, niet als iemand je healt).
  - Daarna: class_check, check_drift, lint als laatste, IDEEEN + TESTLIJST + deze regel bijwerken, commit, één
    bundelbericht per klus naar Sparring.

✅ **Rob: CF-description plakken — GEDAAN 30 nov (via Sparring)** — `CURSEFORGE_DESCRIPTION.md` is bijgewerkt voor
5.14.0 (30 nov, op Robs vraag "is er een nieuwe description ??" via Sparring): What to press per klasse (Keep on, rij voor
meer vijanden, When needed, class-quest-regel), pijl volgt de keten, trainer-melding (Cat Form → Shred), Train all tweede
klik, beroepen-tools één keer. CurseForge → project → Description → Markdown → alles vervangen → opslaan.

## ▶▶▶ STAND EIND 2 DEC — lees dit eerst

- 🚀 **RELEASE 5.16.0** (Rob via Sparring 02-12, letterlijk: *"doe de controle ronde en go voor een release, zeg jij maar
  welk nr die moet krijgen"*; tekst: *"oke"*; gewone release). Controleronde A+B (Opus): A 7 F / 1 ernstig, B 9 F /
  1 ernstig (dezelfde: Keep on telde elke wapen-enchant, ook een slijpsteen); geen onwaar spelfeit in de Engelse
  class-teksten; reparaties 1b2a2b3. Rob testte /reload (geen fouten) en Battle Shout in een gevecht (eerst NIET, oorzaak:
  eigen buffs onleesbaar in een gevecht → fix 86fb891 met keepKnown + eigen cast; daarna *"lol, nu werkt het al wel"*).
  ForeverGatherSeed 59 plekken (was 55). RELEASE_NOTES.md = docs/CURSEFORGE_5.16.0.md (byte-gelijk, GEMETEN). Tag v5.16.0
  op e963a88, run 46970888916 groen. ✅ STAAT OP CURSEFORGE (GEMETEN CF-API): 9977615 Midnight (12.0.7-12.1.7),
  9977688 Forever (1.60.1), Release. SITE_SEIN bijgewerkt. `CURSEFORGE_DESCRIPTION.md` bijgewerkt voor 5.16.0 (elke
  spell uitgelegd, Keep on alleen wat je mist + in een gevecht, noodknoppen/dispels/CC, inklappen, alt-recepten per
  server) → **Rob plakt hem** (CF → Description → Markdown → alles vervangen).
- Hieronder: de stand vóór de release (wat in 5.16.0 zit).
- **Vorige release: 5.15.0** (tag v5.15.0, op CurseForge). Sinds 5.15.0 gebouwd en nu in 5.16.0
  (GEMETEN `git log v5.15.0..HEAD`: 16 commits t/m 44b4ac8, plus 49c9794, 1b2a2b3, 86fb891 en de release-commit).
- Sinds 5.15.0 gebouwd (Forever): dekkingsgaten uitgelegd bij alle classes (Mage, Hunter, Shaman, Priest, Warlock,
  Paladin, Druid, Rogue; "niet uitgelegd" = 0); "What to press": noodknoppen + dispels (f51ea9c), crowd control + rest
  van stapel a (de87c33), Keep on: Moonkin Form / Divine Spirit / Instant Poison (ff68b33), Keep on alleen wat je mist +
  inklapbare kopjes (b05b0da, 44b4ac8; Rob GEMETEN: *"Ja, nu klapt het netjes dicht."*); tas-vol en writs volgen je
  tassen, alt-tooltip per servernummer (Rob GEMETEN OK), First Aid 1 silver, heal-macro voor niet-Warlocks.
  Dekking "niet in Wat druk je in": 174 (rest = c-spells, stapel d, en bewuste nee's uit b).
- ✅ (GEDAAN 2 dec voor 5.16.0, zie boven) **Vóór de volgende release (Sparring 02-12):** een mini-controleronde (A+B, Opus) op de NIEUWE class-teksten van na
  5.15.0: de 31 nieuwe "When needed"-zinnen (19 in f51ea9c, 12 in de87c33; samen 41 regels), de Keep on-notities (KEEP_MOONKIN, KEEP_POISON),
  de How you play-aanvullingen per class (b6d7e80, 539b857, cee2957, 11629e3) en hun 6 vertalingen. Releasepoort: schone
  class_check + die ronde (memory class-texts-release-gate). Daarna pas Robs go.
- Open voor Rob: stapel d (twijfel, 47); Dampen Magic als solo-optie?; de meetpunten op de TESTLIJST (2 dec nacht-secties:
  Berserker Rage tijdens fear, Mocking Blow-wissel, Roots + casten, Vampiric Embrace-level, wapenbuff 30/60 min,
  tracking in Keep on).
- Rapporten: `C:\Users\RobHu\Tools\verhuizing\` (noodknoppen-*, stapel-a-rest-*, stapel-b-*, drie-meetpunten-online-*).

## ▶▶▶ 2 dec (Bouwchat 02-12): werk van Rob via Sparring 02-12

- 🚀 **RELEASE 5.15.0** (Rob, letterlijk: *"Dan gaan we nu voor een go voor een release."*; gewone release, geen beta).
  Beide toc's 5.15.0; CHANGELOG_5150_1..8; `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.15.0.md` (byte-gelijk, `cmp`);
  CHANGELOG.md; SITE_SEIN (release-regel + 6 regels "getagd"); ForeverGatherSeed opnieuw (55 plekken, 3 kaarten).
  NIEUWE bestanden → spelers moeten herstarten (staat in de notes). ✅ STAAT OP CURSEFORGE (GEMETEN CF-API 2 dec):
  9968193 Midnight (12.0.7-12.1.7), 9968207 Forever (1.60.1), Release; tag v5.15.0 op 6c3af12, run 46891750340 groen.
  SITE_SEIN bijgewerkt. `CURSEFORGE_DESCRIPTION.md` bijgewerkt (12.1.7, Coreway, Folio, What is what, verzamelplekken,
  ras-spells, macro's opruimen) → **Rob moet hem plakken** (CF → Description → Markdown → alles vervangen). SITE_SEIN:
  11 oude regels van vóór 5.14.0 ("alleen op main") rechtgezet naar "staat op CurseForge (uit in 5.12.0 / 5.6.0)".
  Rob: *"Ja, de tekst is goed."* (na herstart werkte alles) → twee alinea's (excuus macro's + "who we are") letterlijk
  bovenaan RELEASE_NOTES.md = docs/CURSEFORGE_5.15.0.md, en `docs/CF_COMMENT_5.15.0.md` als CF-reactie. Geen nieuwe
  tag: **Rob plakt zelf** in de changelog van 9968193 én 9968207, en de reactie.
- 🧪 **Proef dekkingsgaten met Sonnet** (Rob: *"Begin nu maar met het testen."*): Mage, 17 spells. Ronde A =
  mh-research op Sonnet (model-override, agentbestand ongewijzigd), B = Opus los, daarna B over A. Uitslag: **A 5 F
  (1 ernstig: "walk through" i.p.v. klikken) + 8 T klein**; alle feiten (id's, levels, runen, prijzen, getallen) A+B
  gelijk. Advies aan Sparring: doorgaan met Sonnet-A zolang B Opus blijft. Rapporten `Tools\verhuizing\magegaten-*`.
  Gebouwd: Mage "What comes later" (Dampen/Amplify, 12 teleports/portals bij naam, gems) + 7 vertalingen (mh-writer,
  clientnamen gemeten). Meetpunten op TESTLIJST. NIET in een release; releasepoort geldt.
  Rob: *"ja, maak ze maar af"* → Hunter (16): Sonnet-A **1 F ernstig** (Pack: "hele groep dazed bij één klap"; fout:
  alleen wie geraakt wordt) + 6 T klein; B's advies per item gebouwd (Hunter What comes later + 1 Beginner mistake),
  7 vertalingen. Shaman (12): Sonnet-A 1 F (klein: Flametongue Totem "alle melee" → main-hand) + 7 T; gebouwd
  (Frostbrand, 6 regels What comes later, 1 Beginner mistake, "Since 12 Nov" i.p.v. 10 nov: Blizzard zette het pas
  12 nov live), TOTEM_ITEM +9 totems (A+B gelijk gemeten), 7 vertalingen. Priest/Warlock/Paladin/Druid/Rogue (23):
  Sonnet-A 9 F (0 ernstig, rank-details/woorden) + 9 T. 3 skips (forever_coverage_skip.json, met gemeten reden):
  Priest Racial Ability (SoD-runeslot), Berserk (verwijderd 2 nov), Occult Poison (alleen SoD-boeken). BESTAANDE FOUT
  gerepareerd: Paladin "Greater Blessings last longer" → beide 1 uur (DB2 DurationIndex 42, A+B), 8 packs. Gebouwd:
  Paladin auras/Warhorse/Greater Blessings, Priest + Warlock bullet, Druid 22/32, FWIW_POISONS_B (+ esMX-overlay
  Veneno hiriente). Daarmee is "niet uitgelegd" 0 voor alle klassen (zie DEKKING_GATEN). Klaar met Robs "maak ze af".
- Rob: *"Ja, sorteer maar."* → `docs/forever/WTP_SORTERING.md`: de 209 "niet in Wat druk je in" ingedeeld: a 43
  (gevechtsknop), b 26 (aan laten staan), c 93 (geen gevechtsknop; data-vlag "niet in gevecht" bevestigt een deel), d 47
  (twijfel). Blinde vlek forever_coverage: Flametongue/Frostbrand Weapon en Mage Armor staan al in KEEP_ON. Niets
  gebouwd; Rob kiest.
- Rob: *"Misschien moeten we de buffs inklapbaar maken of zoiets"* → op Sparrings twee opties *"Allebei"*: (1) kopjes
  Keep on / When needed inklapbaar (klik; per character in ns.db.foreverOrderFold[GUID]; ingeklapt "+ kop (n)"; na
  Robs test ("daar kan ik helemaal niks mee doen", paneel op slot) ook OP SLOT klikbaar: alleen de smalle kopregel vangt
  de klik, tooltip FORDER_FOLD_TIP, 7 talen), (2) Keep on toont alleen wat je NU mist (KeepIsOn: ns.Aura + covers, stance-balk,
  wapen-enchant voor Shaman-imbues en Instant Poison; onleesbaar = tonen), alles aan = "Everything is on." met vinkje-
  textuur (FORDER_KEEP_ALLON, 7 talen). UNIT_AURA ververst het paneel (0,5 s, niet in een gevecht). `/mh order why`
  meldt per buff on/missing/unreadable en de vouwstand. Alleen visueel (paneel heeft geen secure frames, GEMETEN:
  SpellButton = Frame). TESTLIJST "2 dec (nacht, allerlaatst)". SITE_SEIN-regel (alleen op main).
- Rob: *"Begin maar met b"* → stapel b (24 buffs), A en B Opus, B over A (`Tools\verhuizing\stapel-b-*`). **Opus-A: 2 F,
  0 ernstig** (Windfury terug naar "10 Nov" = fout: aankondiging 10 nov, live 12 nov volgens Kaivax-forumpost; Deadly
  Poison rang V gemist). Maar 3 echte keep-ons gebouwd: Moonkin Form (Balance, KEEP_ALWAYS notBand 2/3 + notitie
  KEEP_MOONKIN), Divine Spirit (Priest 30+, notitie "(in a group: Prayer of Spirit)" via KEEP_FLAME_FMT), Instant Poison
  (Rogue: ITEM-icoon in Keep on, beste rang die je level toelaat, toets van je balk of block D; KEEP_POISON). Alle
  totems, resist-aura's/-totems, Aspect of the Wild, Dampen/Amplify, Shadow Protection, andere poisons, Frostbrand: NEE
  (situatie of pull-stap; Dampen eventueel later als solo-optie als Rob wil). Tekst: Mage r.185 "block D", Shadow r.768
  Divine Spirit. Windfury "Since 12 Nov" BLIJFT. Drukte max 4 iconen (Shadow Priest, Holy Paladin). Dekking 178 → 174.
- Rob: *"Ik volg jouw advies en die 3 testjes, is dat niet online te vinden dan?"* → (1) online: Blessing of Freedom
  (haalt bestaande root weg) en Rebirth (Moonkin blijft, Bear/Cat niet) BESLIST, van de TESTLIJST (1b2fc99); Berserker
  Rage tijdens fear blijft meetpunt. (2) Rest van stapel a (14), A én B op Opus (Sonnet te zwak voor tactiek):
  **Opus-A: 2 F, 1 ernstig** (Roots "één vijand tegelijk": fout met Overgrowth). Gebouwd 13 regels (Polymorph, Freezing
  Trap, Kidney Shot, Gouge, Blind, Roots, Pounce, Hamstring, Mocking Blow [tank, groep], Intercept, Recklessness,
  Vampiric Embrace, Stoneclaw), 12 nieuwe FMT-keys (7 talen); Magma Totem niet (tip op Searing Totem dekt hem). Priest
  r.368 "25" → "25 or 30" (gelijk aan r.767), Pounce "and behind the enemy". liveD-terugval controleert nu ook het
  Totem-item (A vond het gat). Rapporten `Tools\verhuizing\stapel-a-rest-*`. Rogue: als het paneel te druk is, gaat Gouge
  eerst weg (advies B). Stapel a is daarmee op (behalve Magma); b en d wachten op Rob. Dekking 192 → 178 (GEMETEN;
Magma Totem in CODE_PANEL: zijn tip op Searing Totem staat in het paneel).
- Rob: *"Ja begin met de nood knoppen"* → stapel a uit WTP_SORTERING: 29 noodknoppen/dispels (8 classes) als "When
  needed"-regels (ORDER_EXTRA situ). Ronde A = mh-research op Sonnet, B = Opus los, B over A
  (`Tools\verhuizing\noodknoppen-{opdracht,A,B,B-over-A}-02-12.md`). **Sonnet-A: 5 F, 3 ernstig** (Purge onzichtbaar op
  12 x 4; Rebirth-zin "uit je vorm" fout voor Moonkin/Tree; BoP-zin zonder "not the tank") + 2 licht. Gebouwd wat A+B
  eens zijn: 19 nieuwe FHOWTO_EARLY_*_FMT (7 talen), hergebruik BIGHIT/TROUBLE/RACE_ROOT. Code: nieuwe situ-optie
  `group` (alleen in een groep: Rebirth, Blessing of Protection) en `liveD` (terugval op balk/blok D, alleen Purge).
  Frenzied Regeneration niet (staat al in de Bear-regel). Warrior Beginner mistake: Shield Wall heeft ook een schild
  nodig. Dekking: "niet in Wat druk je in" 207 → 178 (GEMETEN). Daarna tweede blinde vlek gerepareerd (hele soort):
  forever_coverage telde Lua-COMMENTAAR in ORDER_EXTRA e.d. als paneel (mijn eigen "Frenzied Regeneration already has…"
  telde mee). Nu zonder commentaar + CODE_PANEL (Frenzied Regeneration, door de code gebouwd) + 2 positieve controles.
  Eerlijk getal: **192**; nieuw zichtbaar: Study (6, alle 10 rassen), Bear Form, Cat Form, Teleport: Orgrimmar/Stormwind
  (stonden alleen in commentaar). Niet gebouwd: Rob kiest. Meetpunten op TESTLIJST. NIET in een release.
  Nog open uit WTP_SORTERING: CC (Polymorph, Blind, Freezing Trap, Gouge, Entangling Roots …), de rest van a
  (Hamstring, Mocking Blow, Intercept, Recklessness, Pounce, Kidney Shot, Stoneclaw/Magma Totem, Vampiric Embrace), b
  en d: Rob kiest.
- Tussendoor (Rob via Sparring): (1) ForeverBagFull: venster leest de tas opnieuw bij BAG_UPDATE_DELAYED; automatisch
  geopend en weer boven /mh bags-grens = dicht (Rob: *"Kan dit dynamisch meewerken?"*). Hele soort nagelopen (mh-sweep +
  zelf): Writs-venster ververst alleen bij een NIEUWE writ (open, klein). (2) First Aid = 1 silver (Rob GEMETEN bij
  Rawrk), 7 talen. (3) AltProfTip: "MH: none of your characters has <beroep>" als niemand het heeft (Rob: *"Ja, op je
  vraag"*), naam = client-subklasse. (4) Heal-macro (go Sparring): niet-Warlock met alleen potions → "Healing potion"
  + eigen uitleg, ook in de chatmelding (plainTitleFn/descFn, FMAC_HEAL_POTION_*). (5) Writs-venster: GEMETEN dat het
  geen tas-aantal toont (vaste data); het gaat nu dicht als je die writ niet meer hebt (afgegeven). (6) AltProfTip
  Reach(): FOUT gevonden via Robs /mh alttip: 13 chars "another realm (CAMWOW EU4 Realm 10 RP)" terwijl ALLE GUIDs
  server 6944 hebben (GEMETEN SV). De opgeslagen realmnaam is in Forever niet stabiel (oud "CAMWOW…", nieuw leeg/geen,
  BEVESTIGD door Rob: `/dump GetRealmName()` = "" op de Warrior, en mail naar Ima Druiddude "mail sent". Reparatie
  gebouwd: het GUID-servernummer beslist, een lege of ontbrekende naam sluit nooit uit; plus FALT_RECIPE_NONE/FAR-regels.
  Hele soort (GEMETEN): alleen AltProfTip vergeleek op realmnaam; ForeverCharKey/ForeverClassQuests kennen de lege naam
  al, ForeverChars slaat alleen een niet-lege naam op en gebruikt hem alleen voor de weergave.
- ⚠️ Site: `tools/build_site.py` PATCH_LIVE kreeg 120107 (cf5a3e5). De nachtbouw van de site draait uit de TAG, dus
  CODEX_TT6/LOREWALK komen pas met de VOLGENDE release-tag op /guides/ (site-chat GEMETEN).
- TESTLIJST: Rob 2 dec: Show the way naar Lor'themar werkt; Missive WAS nodig; Spaanse client niet testbaar.

- ✅ Mini-ronde A+B op ededef3..56ae9b2 (releasepoort; rapporten `Tools\verhuizing\controleronde-delta-02-12-avond.md`
  A 4F/7T, `-avond-B.md` B 3F/6T). Gerepareerd: FWIW_SICK_B "tot en met 10 gratis, vanaf 11 …" (A+B; ook "(korter op
  laag level)" weg: niet gemeten) + FWIW_DURABILITY_B "vanaf 11" (A; zelfde gemeten feit), 7 talen; ruRU "Esc >
  Параметры" 2× (A+B, GlobalStrings 44098); Priest soloRow = Discipline-tekst r.694 (Holy Fire, Smite, Mind Blast, SW:P;
  A+B: rij en "Alone"-regel gaven twee antwoorden); deDE "Geistheilerin" (A; zelf GEMETEN Wowhead npc 6491 locale 3);
  esMX "Runa de teletransporte" (B, client-schrijfwijze). Ook (A+B eens, T's): Holy Paladin/Disc Priest krijgen ook
  ONDER 40 de eerlijke zin (FTALENT_HEAL_NOORDER, niet meer de belofte van FTALENT_HEAL_LEVEL); Fire stap 5 "Blast Wave
  … while the enemy is still right next to you" (8 packs); frFR "tu vois"; es/fr/pt "camino/voie/caminho". Niet
  aangepast: "toets I" (Rob GEMETEN), "gratis t/m 10" (Blizzard-code + Rob), "één gids" (rapport Warlock A T8).
- ✅ Ras-spells in "Wat druk je in" GEBOUWD (Rob, later, letterlijk: *"voordat release, repareren. Waarom maak ik niet
  nou die andere ras-spellen ook gelijk regelen?"* — vervangt zijn eerdere "niet in de release"). ForeverHowToPlay.lua
  RACE_SITU (per ras-id, alleen A+B-feiten; regel ook zonder bloktoets via LiveD "block D"); 7 nieuwe FHOWTO_RACE_*_FMT
  (7 talen); Rogue/Hunter Shift-E: Will to Survive i.p.v. Perception; FRACE_GNO_1 "geen root of slow … niet tegen stun
  of fear" (7 talen). forever_coverage kent RACE_SITU (146 i.p.v. 159 "niet in Wat druk je in"). Meetpunten (Eureka!/
  Shield, DoT Gnome Mage, Cultivation, Skyborne/Innervate) NIET als feit: TESTLIJST. Mini-ronde A+B GEDAAN (rapporten
  `Tools\verhuizing\controleronde-ras-02-12.md` A 4F/5T, `-B.md` B 3F/8T). Gerepareerd (A+B eens): Rogue/Hunter toBlockD
  Perception i.p.v. dubbele Will to Survive; Shadowmeld niet voor bear/defensive (`notank`) + "stand still … moving,
  attacking or taking a hit ends it" (7 talen); es/pt clientwoorden (LOSS_OF_CONTROL: Asustado/Embelesado/Enraizado/
  Frenado; Amedrontado/Enfeitiçado/Enraizado/Lerdo). Overige T's niet aangepast.
  Coreway-controle (`controle-coreway-02-12.md`, 3F/11T): es/esMX "Ciudad de Lunargenta" (UiMap 2393 GEMETEN) in mijn
  regels + HOME_PROMISE/HOME_CAMPAIGN_AVAILABLE; 2 commentaren.
- ✅ es/esMX "Lunargenta" → "Ciudad de Lunargenta" overal waar de stad als plek bedoeld is (Sparring: valt onder Robs
  vaste regel 20 okt). Telling op es-regels: 208 → 25. Bewust NIET veranderd (GEMETEN in DB2 of een object-naam):
  "Corte de Lunargenta" (Faction 2710), "Portal a Lunargenta" (PORTAL_NAME_SILVERMOON = Engels "Portal to Silvermoon",
  zonder City; es-objectnaam niet gemeten), "Estantería de biblioteca de Lunargenta" (item), MH's eigen titel "Guía de la
  ciudad de Lunargenta". Italiaans "Lunargenta" klopt (UiMap 2393 itIT) en is niet aangeraakt. Script + rapport:
  scratchpad `lunar_fix.py` / `lunar_fix.txt`.
- ✅ Coreway-gat GEBOUWD (Rob: *"mee in deze release"*). CampaignLeadIn.lua COREWAY: startplek Lor'themar Theron
  Silvermoon 45.43/70.33 (Zygor "The Coreway Advance Campaign" ~19247; Shift-J = Rob GEMETEN) → nu een routeknop.
  HOME_CORE_AVAILABLE noemt Lor'themar + Shift-J (8 packs; Adventure Guide/Suggested Content/Shift per taal GEMETEN in
  GlobalStrings 25748/25749/17213). OMNIUM_WK_OBJ_6 = route Missive (50.9, 73.6) → Umbric → Rommath; campagne uitspelen;
  Runic Archive Orb + de quest van het eind (99647, automatisch na 95307, Zygor) naar Rommath (8 packs incl. esMX). NPC-/
  itemnamen GEMETEN (Wowhead per taal; esMX via DB2 Creature/ItemSparse). Quest-titels 12.1.7 in andere talen NIET
  meetbaar (Wowhead "Unbekannt") → niet genoemd; de Missive staat in geen DB2 → esMX "la carta del magíster".
  AFGELEID/open: of de Missive altijd nodig is (Zygor: alleen zonder 99509) → TESTLIJST "2 dec (nacht)".
  Rob test 1 (GEMETEN): Home-regel + knop OK. Maar de Folio-route stond alleen in de tooltip van de account-tab
  (AccountWeeklyChecklist, en alleen zolang deze week nog geen stap gedaan). Nu ook op de Folio-tab zelf onder
  "Unlocked: 5/7 steps" (OmniumFolio.lua BodyText, alleen 12.1.7 en stap 6 de volgende) + link "mhfoliomissive" →
  waypoint Missive (OMNIUM_MISSIVE_NAME, 8 packs). Rob: *"doe die tijdelijke campagne maar naar boven toe … Dat mag
  voor de release nog."* → CampaignLeadIn `current = true` (Coreway); HomeDashboard bouwt die vóór "Also handy"
  (reference.campaignNow); af = weg. Bij een nieuwe patch de vlag verhuizen.
  Rob: *"Misschien moeten we, voor als mensen voor het eerst, nog een pop-up geven en dit eenmalig aanbieden. Ja, zet hem
  aan de teller bij."* → teller HOME_CAMPAIGN_PROGRESS_FMT (alleen `current`, per character via IsQuestFlaggedCompleted;
  8 packs) + NewChoices-kaartje "campaignnow" (perChar, alleen zolang de keten op dit char niet af is; knoppen route +
  "Got it"). Het account-brede kaartje "patch1217" kon het niet dragen (al gezien). ⚠️ Bij de volgende patch: `current`
  verhuizen én het kaartje een `again` geven (anders ziet niemand de nieuwe).
- ⏸️ Talebound: NIETS voor bouwen (Rob: *"We gaan er niks voor maken … Ik kom op terug, maar op dit moment zeker niet."*);
  IDEEEN.md "Talebound … LATER".

**Avond — macro's opruimen + "MH …"-label weg + terugval-icoon** (Rob: *"Ja, die mogen weggehaald worden"*, *"Ja, de
Bouwchat mag de vraagtekens zo oplossen."*). ForeverBlock.lua onderaan:
- OldMacros/ForeverMacroClean: alleen "MH <bloktoets>[ <tag>]", nooit op een actieslot 1-180 (Robs muis 7/9 = "MH SHIFT-X"/
  "MH SHIFT-Z", GEMETEN macros-cache), nooit wat het blok gebruikt, nooit een andere tag. 🔴 Eerste versie haalde ook
  GEDEELDE account-macro's zonder tag weg: Robs Warrior verloor er 10 ("MH 4", "MH CTRL-Q" 2× …; GEMETEN chat). Nu alleen
  met `/mh macros clean shared` + waarschuwing. Herstel op andere chars: KeyBlock ziet de lege knop → "Nieuw voor je
  toetsenblok" / Bijwerken (AFGELEID KeyBlock.lua r.1967). Kaartje NewChoices "macroclean" (per char, alleen als N>0).
- Label: hooksecurefunc op Update van de Blizzard-knoppen; Name leeg bij MH-blokmacro's (ActionButton.lua r.622 GEMETEN).
- TipLine: `#showtooltip [cond] X; …; fallback` waar geen clause altijd past (vormbeveiliging, Stealth, Warrior-stances);
  eerst weg bij >255 bytes. Niet op de heal-toets (formHeal). Offline GEMETEN (eigen class_check-dump, 12x4, 1-60): "?"
  mogelijk alleen bij Druid C op levels zonder vorm; Warrior 11 en Rogue 6 toetsen met terugval-icoon; Shaman 21/21,
  Paladin 19/19, Mage 17/18, Priest 16/17, Hunter 17/22, Warlock 16/19, Druid 4/21 toetsen = de spell zelf.
  Of het icoon in een vorm dof is: niet gemeten (testpunt).

**Middag — Robs keuzes, letterlijk "We volgen even jouw advies" (via Sparring 02-12). GEBOUWD, niet in het spel gezien:**
- Ctrl-R/F3 (Druid rez) `open = true`: geen vormbeveiliging meer (ForeverBlock_Druid.lua).
- Holy Paladin / Discipline Priest: zonder healer-ORDERS blijft ook na 40 de levelvolgorde + FTALENT_HEAL_NOORDER (7 talen).
- Resto Shaman <40: zo gelaten. Vorm-onderwerpen What is what: LATER (IDEEEN.md).
- Macro's 3: `MAX_CHARACTER_MACROS or 18` → Constants.MacroConsts (30 in Forever, GEMETEN branch forever) op alle 6
  plekken (ForeverBlock MaxChar/MaxAcct, ForeverMacros, InterruptMacros).
- Macro's 4: een toets zonder keuze (PlainBody: alleen "#showtooltip\n/cast X", geen [ ] ; !, geen cmd) krijgt de
  spell zelf (occ.spell zonder macroName). KeyBlock PlacePlan: dezelfde toets in een andere vorm (oudere rank, eigen oude
  "MH <key>"-macro, of omgekeerd) = keep + row.foreverSwap (ns.ForeverBlockSameKey), nooit opzij naar blok D;
  ns.ForeverBlockSwapInPlace (na elke RefreshExisting, buiten gevecht) zet hem ter plekke goed. Diagnose:
  ns.db.foreverSwapLast + /mh block why ("Forever spell (no choice, no macro)"). Oude "MH …"/"28B"-macro's NIET verwijderd
  (Robs aparte go). Druid 1 (Maul-lampje) blijft een macro: het lampje-punt is op Robs woord afgesloten.
- Teksten: FHOWTO_ROLES_FOLDED_FMT "op de knop Alle rollen" (niet "bovenaan"; 6 talen). Shifting Power: GEMETEN Wowhead
  Forever-tooltip 1322605 = kost 55% basismana, geeft 40 Energy → "costs mana … gives 40 Energy" (8 packs); de
  beginnersfout klopte. PRD-zin ook bij Cat (stond alleen bij Bear; menunamen per taal al GEMETEN 30 nov).
- Korte Druid-20-testlijst bovenaan TESTLIJST.

**Dekkingscontrole GEBOUWD** (Rob via Sparring 02-12: *"eigenlijk moeten we dat dus voor alles en voor iedereen
hebben"* → *"ik zeg ja"*; zonder helpers): `run forever_coverage` (tools/forever_coverage.py). Universum = DB2 wowf 71139:
class-spells die je echt krijgt (MH-trainerlijst ∪ forever_spellsource auto/quest ∪ TraitDefinition), ras-spells
(SkillLine categorie 9), zonder passives / runes / talen / wapen-skills; ranks = één spell. Twee vragen: UITGELEGD
(naam of `<S:id>`-token in ForeverHowToPlay CLASSES/ROLES/PLANS/COMMON + enUS FHOWTO/FWIW/FDONOW/FTALENT/FORDER/FRACE)
en IN WAT DRUK JE IN (ORDER_EXTRA/AOE_ORDER/KEEP_* + "Simple order"). Controles OK (Wrath, Heroic Strike, Berserking via
<S:20554>, negatief). Uitkomst 2 dec: 68 nergens uitgelegd (alle ras-spells WEL), 159 niet in Wat druk je in.
Lijst: `docs/forever/DEKKING_GATEN.md` (`--write` maakt hem opnieuw + baseline). Lint [32] (SOFT): een NIEUWE
onuitgelegde spell t.o.v. `tools/forever_coverage_baseline.json`. "Niet nodig" = `tools/forever_coverage_skip.json`
(alleen met gemeten reden; nu leeg). ⚠️ Berserking stond WEL in "Your race" (als <S:20554>, daarom vond grep niets);
wat ontbrak is de regel in Wat druk je in.

**Kleine controleronde A+B op 5614ec8..ededef3** (Sparring 02-12 onder Robs ja "de tweede ronde ... en de class check";
rapporten `Tools\verhuizing\controleronde-delta-02-12.md` (A, 2F/6T) en `-B.md` (B, 3F/10T)). Gerepareerd, A+B eens:
- F1 Fury Warrior 10-29 kreeg de kale class-volgorde (1e5ec48 `return nil` vóór de playAs-terugval) → `and not low.playAs`
  (ForeverHowToPlay.lua RoleOrderSecs; zelf nagelezen).
- ptBR "Serguei Hinoto" / "A ajuda de Hinoto", ruRU «Помощь Хинотта» (pack-eigen namen, GEMETEN door beide).
- Blast Wave raakt alleen rond jou (beide, DB2) → Fire AoE-zin herschreven (8 packs); Charger "350 gold in total (150 of it
  is a donation)" (8 packs); esMX "una Palabra de poder".
- ✅ Keuzes daarna GEBOUWD (Sparring 02-12: Robs vaste ja van 30 nov "Ik volg uiteraard weer jouw advies ... gewoon
  doorgaan"): Prot Warrior 10 zo gelaten; Frost AoE + "Cone of Cold and Arcane Explosion can break it too" (8 packs);
  Priest `soloRow` = Holy Fire, Shadow Word: Pain, Mind Blast, Smite (volgt de eigen Priest-teksten; Shield niet erbij);
  Thistle Tea "The poison quest also gives" (8 packs); esMX FWIW_REAGENTS_B "Pólvora cegadora"; Symbol of Divinity-
  commentaar; MBUFF_PET_WHY_SOLO_SUCC "one guide says" (8 talen); nlNL Arcane Brilliance-zin. Mind Control channeled:
  niet aangepast (Classic-gedrag, niet in Forever-data te meten).
- (was) OPEN, keuzes naar Sparring: Prot Warrior 10 zonder Defensive Stance krijgt nu de kale volgorde (A T3 / B T10); Frost
  AoE-zin waarschuwt alleen voor Blizzard (B T2); Priest solo-rij vs eigen Priest-tekst (B T3); Thistle Tea-zin (B T5);
  esMX FWIW_REAGENTS_B poedernaam (B T6); Symbol of Divinity (B T7); Mind Control channeled (B T8); Succubus "the guides"
  = één gids (A T2); nlNL "cast je toets van Arcane Intellect" leest scheef (A T6).

- ✅ B GEBOUWD: What is what verbergt onderwerpen van een andere class (WIW_TOPICS `cls`: PETS/PETTRICKS/PETBEST/PETRARE
  Hunter, POISONS Rogue, COMP Mage), op de pagina én in de zoekbalk; knop "Show all classes" (`ns.db.foreverWiwAllClasses`).
  7 talen (zelf vertaald). Er is GEEN Cat Form-onderwerp: gemeld, niet verzonnen. Niet in het spel gezien.
- ✅ What is what "Finding a group": toets I + naam "Looking For Group" nu zeker (Rob GEMETEN 2 dec); namen per taal
  GEMETEN (GlobalStrings LFG_TITLE, Forever 71139). TESTLIJST: Maple Seed, toets I, `/mh new` op [x].
- A (uitzoeken, niets bouwen): Druid Ctrl-R toont in Cat Form "MH CTRL-R 28B". Oorzaak GEMETEN: de vormbeveiliging
  (ForeverBlock.lua BodyRaw pair-tak, r.~631, `[nobonusbar:1/2/3]` op Rebirth én Revive) → in een vorm past geen
  clause, #showtooltip heeft niets, de knop toont de macronaam. Voorstel + macro-systeemvraag: naar Sparring.
- C GEMETEN, gemeld aan Sparring (keuzes, niets gebouwd): V1 Holy Paladin en Discipline Priest hebben geen ORDERS-band 1
  → vanaf 40 (of met "heal from the start") geen talentregel; V2 Resto Shaman <40 krijgt Enhancement-talenten terwijl
  het paneel solo cast (geen Elemental-volgorde). class_check 0 FOUT; Lightning Bolt "from 5" = vals alarm (r.926).
- ✅ Spirit Healer-teksten (Robs vaste ja, Sparring 02-12; bron zelf nagemeten: Forever EventImplementation.lua r.863,
  MIN_RES_SICKNESS_LEVEL 11, CONFIRM_XP_LOSS 25% "equipped and inventory"): FDEATH_COST_NONE (was "durability toch weg"
  = FOUT), FDEATH_COST_FMT (+armor), NEWC_FIVE_4 (vast 25%, tassen, vanaf 11), FWIW_SICK_B (+tassen). 7 talen, zelf vertaald.
  SicknessMinutes() (ForeverTravel.lua r.2208, min(10, level-10)) NIET aangepast: MEETPUNT in de TESTLIJST.

## ▶▶▶ 1 dec avond laat: ROBS FOUT "Wat druk je in" (Priest healer solo) — vaste ja (Sparring 01-12), NOG TE BOUWEN

Rob (Willow; "Aaron" = addon), letterlijk: "Er staat nu volgorde nu. En daaronder krijgen we alleen niemand om te healen.
Doen we eerst smite, mindblast en shadow with pain. En maak af met je wond. Behalve dat ik mijn wond er niet heb ... Maar
wat moet ik nou precies doen? ... Of is dat fout van onze Aaron? En als het een fout van onze Aaron is, hebben we meer van
dit soort fouten." Screenshot: Priest level 10, healer-richting, solo, nlNL. Opdracht Sparring:
1. SOLO vs GROEP: niet in een groep → "Volgorde nu" = de solo-schadevolgorde, en de heal-volgorde wordt een regel "In een
   groep: …"; in een groep andersom. Alle healer-richtingen (Priest Holy/Disc, Druid Resto, Shaman Resto, Paladin Holy).
   Zoek ook andere plekken waar de rol-volgorde solo/groep niet volgt.
2. WAND: "maak af met je wand" alleen met een wand in het ranged-vak.
3. LAYOUT: een situatieregel met meerdere iconen + lange tekst overlapt de regel erboven (hoogte/uitlijning).
4. Daarna een paneel-dump (zoals hunterA_dump.lua 30 nov) per class/richting, level 1-20, solo én groep: past de
   volgorde, geen spell die je niet hebt, geen item dat je niet draagt, geen afgekapte/overlappende tekst. Melden.
Wat ik al GEMETEN heb in de code (ForeverHowToPlay.lua, regelnummers 1 dec avond):
- r.3215 `local healer = opt and opt.healer`; r.3241 healer houdt heals in de rij. ORDER_EXTRA r.2431 PRIEST
  `solo = { Holy Fire, Smite, Penance, Mind Blast, Shadow Word: Pain }`, Shaman r.2503 `soloKey = FHOWTO_EARLY_SOLOSH_FMT`,
  Druid r.2461 Wrath-regel FHOWTO_EARLY_SOLO_FMT (healer = true).
- r.3950-3962: de solo-regel (max 3 iconen) gebruikt FHOWTO_EARLY_SOLOB_FMT = "Alone, nobody to heal? %s, then finish
  with your wand." ZONDER wand-check. De losse wand-regel r.3883 gebruikt wél `HasWand()` (r.~3860-3882, slot 18,
  ItemWeaponSubclass Wand 19). ✅ Fix 2 GEBOUWD (1 dec avond): SOLOB alleen als HasWand(), anders SOLOSH ("Alone,
  nobody to heal? %s."). Niet in het spel gezien. Andere wand-zinnen: r.3883 had de check al.
- Groep-check: nog niets in deze functie (geen IsInGroup); de volgorde-rij komt uit de rol-tekst (RoleOrderSecs) +
  data.seq. Het paneel: OrderPanel, rijen data.seq / data.situ / data.orderNotes (r.~4880-4940).
- Layout: de situ-rijen worden in het paneel getekend rond r.4880-4990 (rijhoogte per regel met iconen).
- ✅ Fix 1 GEBOUWD (Bouwchat 01-12 (6)): healer NIET in een groep (`IsInGroup()`) → rij = aanvallen (ORDER_EXTRA
  `solo` / nieuw `soloRow`: Priest Holy Fire/Smite/Penance/Mind Blast/SW:P, Shaman Flame Shock/Lightning Bolt, Druid
  Moonfire/Wrath, Paladin Seal/Judgement/Holy Strike/Holy Shock — uit MH's eigen roltekst), plus "Low on health?" en
  een regel "In a group, you heal with: …" (FHOWTO_EARLY_GROUPHEAL_FMT, alleen heals uit `groupHeal`, max 3; 7 talen,
  zelf vertaald). In een groep: zoals het was (heals in de rij + "Alone, nobody to heal?"). Paneel ververst bij
  GROUP_ROSTER_UPDATE. Druid "Level as a caster"-regel alleen in een groep (soloOff). Niet in het spel gezien.
- 🔧 Nieuw: `run panel_dump` (tools/panel_dump.py + class_check_dump.lua "panel"-stand): alle classes/richtingen,
  level 1-20, alleen + groep, zonder wand → `C:\Users\RobHu\Tools\verhuizing\paneel-dump.md`, met markeringen
  SPELL/WAND/HEAL-S/HEAL-G/SAME/LONG/ERROR. GEMETEN 1 dec na fix 1: 1080 schermen, 0 errors, healers 10-20 schoon;
  alleen 68× LONG (regel met 2+ iconen en >90 tekens = fix 3). Onder 10 heeft een class nog geen richting (geen healer).
- ✅ Fix 3 GEBOUWD: oorzaak GEMETEN in LayoutIcons (When needed-rijen): het label hing met "LEFT" aan "RIGHT" van het
  laatste icoon, dus verticaal gecentreerd; een label hoger dan het icoon (28 px) stak boven de rij uit. Nu TOPLEFT op
  de rij (gecentreerd alleen als het label lager is dan het icoon). Niet in het spel gezien.
- ✅ TALENTEN A+B GEBOUWD (Rob "a en b" via Sparring): ForeverTalentNext.lua. A: healer-richting (Priest Holy/Disc,
  Shaman Resto, Druid Resto, Paladin Holy) onder 40 → levelvolgorde HEAL_LEVEL (Priest 3 Shadow = Wand Spec 2 + Spirit
  Tap 5 eerst, Shaman 2 Enh, Druid 2 Feral, Paladin 3 Ret); vanaf 40 de healer-volgorde (Dual Spec). B: schakelaar
  per character "I heal dungeons from the start" (Stille hulpjes, FTALENT_HEALEARLY_SW, ns.db.foreverHealEarly[GUID],
  standaard uit). De talentregel in Doe dit nu krijgt dan FTALENT_HEAL_LEVEL (uitleg + naam van de schakelaar).
  Bronnen GEMETEN door mh-research 1 dec (Wowhead/Icy Veins/Mobalytics/stillsixty/warcraftmaps/conquestcapped): voor
  alle 5 richtingen levelen de meeste gidsen in de levelboom en kopen ze op 40 Dual Spec. Wij weken af omdat we een
  DUNGEON-volgorde (warcraftmaps/stillsixty Holy, Holy Specialization 5 eerst) vanaf 10 toonden. Teksten 6 talen
  (zelf vertaald); itIT niet (Dual Spec-naam in it niet gemeten → Engels). Niet in het spel gezien.
  Keuzes, Rob via Sparring: "advies": (1) Disc: zo laten (Shadow als levelvolgorde). (2) ✅ Druid Resto onder 40 →
  Balance-levelvolgorde GEBOUWD: ORDERS.DRUID[1] (wowfdb.com, na Blizzards Balance-rework van 25 nov), HEAL_LEVEL.DRUID
  = 1. Twee losse mh-research-rondes eens (alle node/spell-paren GEMETEN DB2 71139 boom 1089, rij-eisen OK). Let op: DB2
  heeft de hotfix nog niet (oude namen, Improved Starfire 5 rangen; hotfix = 2). Bijeffect: richting Balance krijgt nu
  ook een talentvolgorde (had er geen). Niet in het spel gezien. (3) LATER: vanaf 40 leest MH de ACTIEVE talentset; staat je levelset actief,
  dan noemt hij toch healer-talenten (bestond al).
  🔴 Vóór de release: de healer-levelvolgordes van 506fb21 (HEAL_LEVEL) krijgen nog een tweede onafhankelijke
  controle; ze zijn nu door één onderzoeksronde gemeten (Sparring 01-12, Rob: juistheid gaat voor).
- Later (Sparring 01-12, Rob): stable masters in de nieuwe gebieden.

## ▶▶▶ 1 dec avond (Bouwchat 01-12 (5)): controleronde op de delta sinds v5.14.0 (bfc36c0), per class A+B

Opdracht Sparring 01-12 (onder Robs go): alleen de tekst die sinds 5.14.0 bij kwam; A (met voordeur) en B (zonder,
leest A niet) per class; eens = repareren, oneens of keuze = naar Sparring. Diff: `C:\Users\RobHu\Tools\verhuizing\
delta-01-12.diff`. Rapporten: `...\verhuizing\controleronde-<class>-01-12.md` en `-B.md`.
Stand per class:
- ✅ Hunter (A 2F/8T, B 2F/9T). Gerepareerd: mana-regel COMMON (wand alleen Mage/Priest/Warlock, DB2 SkillRaceClassInfo
  228 ClassMask 400), pet trainers +Harruk/Keldas/Quel'dora (FWIW_PETTRICKS_B/_K), Tracking "all creatures of one kind",
  stal-reden, FCITY_SUB_PETTRAINER (jij leert, dan Beast Training), Trueshot Aura kop "put back on" (KeepIsToggle;
  DB2 30 min), en op Sparrings keuze: voorraadregel munitie = wat in je ammo-vak zit (anders meest in tassen; anders
  beste voor je level; ForeverAmmoHave 2e return), "40: Mail" bij de Hunter, Dismiss Pet "a little less happy".
  Vertaald door mh-writer (7 packs). Harruk ruRU = Харрук (GEMETEN, gezet). Open: deDE/esES
  Shaman-tekst zegt "Panzer"/"Armadura de mallas" voor Mail, de client zegt "Schwere Rüstung"/"Mallas" (SkillLine 413,
  cache 71139) → in de Shaman-ronde meenemen.
- ✅ Warlock (A 5F/9T, B 6F/5T). Gerepareerd (A+B eens): rijden = gratis via Felsteed-quest (Do this now 30-39 en 40+
  eigen regels FDONOW_RIDE_SAVE_WARLOCK_FMT / _WARLOCK_ONLY_FMT, knop naar class quest; welkomstkaart NEWC_FIVE_5_WARLOCK
  → What is what Riding); ForeverBuffs: Imp-advies volgen is geen eigen keuze meer; Summon Incubus in DEMONS; "20:
  Ritual of Summoning … out of a fight"; Blood Pact = boek vanaf 4 (HTP + MBUFF_PET_WHY_GROUP); Dreadsteed vóór 25 nov
  → warlock trainer Org/SW gratis; Curse of Recklessness "from 14"; FCITY_SUB_DEMONTRAINER "first villages: only Imp
  and Voidwalker books, the guides say". FDONOW_RIDE_WARLOCK_FMT wordt niet meer gebruikt (sleutel blijft staan).
- ✅ Warlock gecommit 6f79870.
- ✅ Paladin (A 2F/7T, B 2F/7T). Gerepareerd (A+B eens): volgorde "What comes later" (60 onderaan); rijden: paard op
  40 gratis en zonder rij-skill (DB2 MountCapability 555/556 ReqRidingSkill 0, GEMETEN; in het spel niet gezien) →
  Do this now eigen takken (FDONOW_RIDE_SAVE_PALADIN_FMT 30-39, _PALADIN_ONLY_FMT 40 zonder paard, _PALADIN_FMT als
  tip met paard, _PALADIN_CHARGER_FMT met Charger zonder rij-skill → Grayson/Danitha gratis) en welkomstkaart
  NEWC_FIVE_5_PALADIN; Charger-regel met snelheid en "Did it before that?"; "Forsaken" → "Undead" (ChrRaces). Ook
  (twee losse B-helpers, Warlock+Paladin): COMMON First Aid "the bigger ones come from manuals".
  Vertaald (mh-writer). GEMETEN 1 dec: ChrRaces 5 = Untoter/Untote, Mort-vivant, No-muerto, Morto-vivo, Нежить (de
  meervouden in de tekst volgen daaruit, AFGELEID); SpellName 13819 esES "Invocar a caballo de combate", esMX "Invocar
  caballo de guerra" (klopt met de packs).
- ✅ Paladin gecommit e543ded.
- ✅ Mage (A 2F/8T, B 2F/8T). Gerepareerd (A+B eens): Immune-regel per school (Fire Blast is ook vuur, DB2 SchoolMask
  4); Conjure rang 60 uit een boek maakt 10 (DB2 28612); Teleport: Dalaran (Alliance 50) niet bij de Portal Trainer,
  plek onbekend; "his own city" → "their"; Well Fed niet van elk gekookt eten (Charred Wolf Meat, DB2) ook in
  FWIW_FIRSTAID_B. Vertaling loopt.
- ✅ Priest (A 1F/5T, B 2F/2T; nieuwe Priest-zinnen zelf kloppen met DB2). Gerepareerd (A+B eens): welkomstkaart
  NEWC_FIVE_4 (bij lage levels minder of geen Resurrection Sickness; GEEN getal, zie keuzes); Light Feather voor
  Levitate 1706 in de voorraadregel (MADE_SUPPLIES PRIEST); Touch of Weakness "hits you up close" + 10-min-buff.
- ✅ Mage + Priest gecommit c4a766b.
- ✅ Warrior (A 1F/4T, B 2F/3T). Gerepareerd (A+B eens): welkomstkaart punt 1 voor Warrior/Rogue = NEWC_FIVE_1_MELEE
  (nieuwe rank komt vanzelf op je knop; DB2 SupercedesSpell-ketens GEMETEN, in het spel NIET gezien) en FWIW_RANKS_B
  (mana-spells houden de oude rank, Warrior/Rogue/Bear-Cat niet); Bloodthrill "30 at the earliest" (rij 5, DB2);
  "A fight starts with little or no Rage" (Charge geeft 9 vanaf 4) in HS_RAGE-zin en Warrior-tekst r.252.
- ✅ Warrior gecommit 4a9b92c.
- ✅ Rogue (A 0F/5T, B 1F/8T; Rogue-spelregels zelf kloppen met DB2). Gerepareerd (A+B eens): Touch of Zanzil krijg je
  altijd bij de kist en kost Agility; Pick Lock heeft Thieves' Tools nodig (class quest 16 of kopen); Garrote/Ambush-
  vraag bevat nu "behind the enemy" (het paneel toont alleen de vraag); "no heal spell of its own (some races have
  one: F4)". Ook (Warrior B T3 + Rogue B F1, twee losse helpers): rijzinnen "next to the trainer" i.p.v. "him" (Velma
  Warnam is een vrouw) en "on Zephras Isle the trainer does both" (Genn).
  Vertaald (mh-writer). Open: esMX noemt Lockpicking "Forzar cerraduras" (ForeverClassQuests_esMX r.203) én "Ganzúa"
  (ForeverHowToPlay_esMX) — SkillLine 633 esMX meten.
- ✅ Rogue gecommit 33ee73e.
- ✅ Shaman (A 2F/7T, B 2F/4T). Gerepareerd (A+B eens): de/fr perk-naam Reagenzwirtschaft / Économie des composants
  (DB2 1225503); Windfury Totem "(32, on the totem bar, needs the Air Totem)"; Astral Recall "(block D)". Ook (A F2 +
  mijn open punt van vanmiddag, DB2 GEMETEN): Mail-namen es "Mallas", mx "Malla", pt "Malha", de "Panzer" (trainer,
  SpellName 8737) / "Schwere Rüstung" (vaardigheid) — ook de Hunter-regel deDE. En "40: Mail" in de Shaman-klasseregel
  (A T6; zelfde DB2-feit als bij de Hunter, Sparring koos dat daar). Vertaling loopt.
- ✅ Druid (A 1F/5T, B 0F/5T). Gerepareerd (A+B eens): Skyborne-keten "moonglade" `untilDone` (de teleport komt bij het
  AANNEMEN van de laatste quest, dus de keten loopt tot die is ingeleverd; ForeverClassQuests StepRaw); Teleport:
  Moonglade "from a quest …"; Feral Swiftness "15 at the earliest" + Dash "R in Cat Form"; "Stuck in roots … From level
  10 (Bear Form)". Vertaling loopt.
  Één helper: Maple Seed rood zonder "For Rebirth" (B T4); Alfina-stap misschien overbodig (A T4: meten of Sheldras
  "Moonglade" ook zonder Child of Nature geeft); Balance 32+ label "Eclipse (3 points)?" kort (A T5, oud).
  Vertaald. Nog meten: questnaam "Child of Nature" (94911/94912) per taal (staat Engels); deDE "Moonglade"/"Nighthaven"
  Engels in de packs — AreaTable 493 / 7. deDE meten (Thunder Bluff blijft daar Engels, dus kan kloppen).
- CONTROLERONDE KLAAR voor alle 9 classes. Daarna: Robs fout hierboven (fix 1, 3, dump), stable masters nieuwe gebieden.

### ▶▶ BESLIST 1 dec laat — Rob via Sparring 01-12, letterlijk "advies" voor ALLE keuzes hieronder. NOG TE BOUWEN.
Regels (Sparring) voor elk punt, ook de niet genoemde (Rogue/Shaman/Priest/Druid verderop): gemeten feit = repareren;
gidsen oneens = beide noemen of zachter; alleen in het spel te meten = testpunt en de tekst niet stellig. Rob: juistheid
gaat voor zuinigheid. Wel: één nette ronde, zelf meten waar het kan, weinig helpers (weeklimiet). Lint, push, geen tag.
Vertalen: enUS + nlNL zelf, de 5 packs + it via één mh-writer-batch aan het eind.
- Hunter: afleren/aanvalssnelheid → alleen testpunt. Hunter's Mark → "others skip it on enemies that will die soon (it
  costs mana)". Kat → "a cat or a raptor". Start-quiver → "keep it: it holds your ammo and shoots faster". Niet temmen
  boven je level → toevoegen als tooltip/DB2 het bevestigt. Slaapzak Thoradin's Wall → meten (Zygor), dan repareren.
  "see Your pet" → "(on the Your keys tab)". Ammo (Hunter) → rood bij 0, oranje onder 200.
- Warlock: "No stone … makes one" → alleen zeggen als de knop de MH-macro is (code). Na 20 → "Alone: the Voidwalker (or
  Succubus/Incubus)". Soul bags → "the guides say". Felsteed/rijden-detectie → testpunt met de /run uit rapport A.
- Paladin: Charger-kosten erbij (data heeft MH al). Seal of the Crusader → laten. Symbol of Divinity/Kings → niet
  rood/oranje. Plate Mail → testpunt op 40 + tekst "at your trainer if the game does not teach it". Holy/Prot-tekst →
  paard en Charger ook noemen. What is what Riding → Paladin-paard + Journeyman-terugweg toevoegen.
- Mage: Shift-X op 12x4 (Arcane Brilliance-zin) → juiste toets of geen toets. Teleports in Overzicht/Do this now →
  Portal Trainer i.p.v. class trainer. Mage Armor vs Ice Armor → één lijn: Ice/Frost Armor bij levelen, Mage Armor als
  mana het probleem is; paneel en tekst gelijk. "half of your mana keeps coming back" → duidelijker. "Step back before
  you cast" bij meer vijanden → toevoegen.
- Overige keuzes in dit blok (Priest/Rogue/Shaman/Druid): volgens de regels hierboven.
STAND Bouwchat 01-12 (7) (bijwerken per commit; enUS + nlNL zelf, de 5 packs nog NIET vertaald):
- ✅ Hunter: Hunter's Mark "others skip it on enemies that will die soon"; "a cat or a raptor (both have Claw)" (DB2
  SkillLineAbility 217 Raptor ↔ 16827 Claw, GEMETEN); koker "Keep … until you have a better one"; temmen boven je level
  kan niet (GlobalStrings 12194 PETTAME_TOOHIGHLEVEL, GEMETEN; de grens "boven je level" zelf AFGELEID); slaapzak
  "top of Thoradin's Wall … climb up from the Hillsbrad side, over a cart" (Zygor Forever GEMETEN: Arathi 22.48,24.13,
  kar Hillsbrad 87.58,47.88); "(see "Your pet", on the Your keys tab)"; Hunter-munitie rood bij 0, oranje onder 200
  (ForeverClassVendors). Afleren/aanvalssnelheid = testpunt.
- ✅ Warlock: "No stone … makes one" noemt alleen nog de toets van MH's healthstone-MACRO (ForeverHowToPlay ~r.1340);
  demon-regel MBUFF_PET_WHY_SOLO_SUCC zodra je Succubus/Incubus hebt; FWIW_BAGS_B "the guides say soul bags fit too".
  Felsteed = testpunt met de /run uit rapport A.
- ✅ Paladin: Charger-keten "three dungeons (Stratholme, Dire Maul, Scholomance), materials and 350 gold" (Wowhead
  Forever, GEMETEN door rapport A); Plate Mail "if the game does not teach it to you by itself" (testpunt op 40);
  Holy/Prot-teksten noemen nu Warhorse (40) en Charger (60); FWIW_RIDING_B: paard gratis op 40 zonder rij-skill +
  Journeyman-terugweg (Grayson/Danitha); Symbol of Divinity 17033 / Symbol of Kings 21177 nooit rood/oranje, geen
  koop-regel, geen opraak-melding (ForeverClassVendors OPTIONAL_REAGENT). Seal of the Crusader: gelaten.
- ✅ Mage: Arcane Brilliance-zin "your Arcane Intellect key (**Shift-X**)" — vet, dus de 12x4-omzetting pakt hem nu
  (was platte tekst = niet omgezet; de oorzaak GEMETEN in KeyMap-commentaar r.~1188); teleports/portals uit
  `now`/`total` van ForeverTrainerCompute naar `out.portal` (Overzicht, Doe dit nu, trainer-pijl tellen ze niet meer;
  "Learn now" noemt ze nog met hun Portal Trainer); Keep on Ice/Frost Armor + "(mana runs out before your health?
  Mage Armor instead)" alleen als je Mage Armor kent (KEEP_NOTE `known`); Mage Armor-zin "half of your normal mana
  regeneration" (DB2 6117, GEMETEN door B); Fire/Frost "step away" vóór Flamestrike/Blizzard. OPEN: de AoE-rij in het
  paneel zelf heeft geen "stap weg"-noot (AOE_ORDER kent geen noten).
- ✅ Warrior: "A swing of yours that misses, or that the enemy dodges or parries, gives no Rage."
- ✅ Priest: Weakened Soul uitgelegd waar hij eerst staat (Human-regel); Mind Control "it is a **channel** …"; nieuwe tip
  FDONOW_RIDE_FREEMOUNT op 40-41 mét rijden (niet Warlock/Paladin), want de oude regel verdween juist als je de gratis
  mount kon halen. Res Sickness-grens = testpunt (getal blijft weg).
- ✅ Rogue: Blind-regel "recipe from your class trainer at 34 (some guides: Poisons 150); Fadeleaf is a herb" (DB2 6510
  GEMETEN door A); Horde leert Poisons pas bij Serge Hinott (quest 2480, WH GEMETEN door A); Pick Pocket-kistjes "from
  about level 20" (ItemSparse 16882 iLvl 20, GEMETEN door B); voorraadregel Blinding Powder krijgt tooltip
  FDONOW_SUP_MAKE_BLIND; welkomstkaart "no extra cost" i.p.v. "free"; esMX FCQ_CHAIN_RO_TOOLS "Ganzúa" (SkillLine 633
  esMX + esES = Ganzúa, GEMETEN). "most guides" bij Stealth: gelaten (A: 4/5 gidsen).
- ✅ Shaman: FWIW_REAGENTS_B "players report that Reincarnation still asked for an Ankh, so keep one with you".
  esES/esMX Plate Mail GEMETEN: SpellName 750 = "Peto de malla" / "Malla de placas", 8737 = "Mallas" / "Malla" (de packs
  kloppen).
- ✅ Druid: Maple Seed-tooltip FDONOW_SUP_REBIRTH_HINT; deDE "Moonglade" (AreaTable 493) en "Nighthaven" (2361) zijn in de
  client Engels (GEMETEN, packs kloppen). OPEN: questnaam "Child of Nature" per taal niet gemeten; Alfina = testpunt.
- ✅ VERTAALD (één mh-writer-batch, zelf vertaald, niet door moedertaalsprekers nagekeken): ForeverHowToPlay_de/fr/es/
  esMX/pt/ru, ForeverClassQuests_de/fr/es/esMX/pt/ru, Translations2026 (de/fr/es/pt/it), ruRU.lua. Namen GEMETEN in de
  gamedata-cache (PETTAME_TOOHIGHLEVEL, Tarren Mill, Hillsbrad, Mage Armor, Rebirth, Succubus/Incubus, Warhorse,
  Charger; quest 2479 de/fr/es). Engels gebleven: questnaam "Hinott's Assistance" in ptBR/ruRU (niet gemeten);
  "raptor" als diersoort niet gemeten (CreatureFamily). itIT heeft geen ForeverHowToPlay/ClassQuests-bestand (valt
  terug op Engels); itIT FWADV_HUN_4 is een oudere korte versie zonder koker-zin. check_drift: 3 oude gedrifte keys
  (CODEX_VENOMSTONE_BODY, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT), geen van deze ronde.
- ✅ DRUID ZONDER BEAR FORM (Rob + Cisca via Sparring, vaste ja): oorzaak GEMETEN — RoleOrderSecs nam `pick or low`, dus
  de Beer-rol zonder Bear Form (panel_dump: alleen Demoralizing Roar). Nu: geen rol bereikt én de eerste rol mist zijn
  vorm → nil → de class-volgorde (Moonfire → Wrath) + "You get Bear Form from a class quest: do it now" (dump GEMETEN).
  `run panel_dump` heeft nu per class-quest-level een scherm "solo, zonder quest N (…)" en de markering LEEG:
  1551 schermen, 0 errors, LEEG 9 = alleen Paladin 1-3 zonder Seal of Righteousness (quest op 1; dan heb je alleen
  autoattack en Holy Light: AFGELEID onschuldig, niet aangepast). Cat 20 zonder Cat Form: bleef Bear (al zo sinds 30 nov).
  Testpunten: TESTLIJST "1 dec (heel laat)".

### 🗳️ Keuzes voor Rob (controleronde) — Sparring legt ze hem voor
Hunter (elk door één helper gevonden, niet gerepareerd):
- Pet laten afleren kan ook zijn aanvalssnelheid wissen (A T4; Warcraft Tavern beta, launch-fix alleen tweedehands).
  a) laten; b) zin "Check your pet's attack speed in its tooltip before and after."; c) één keer laten meten.
- Hunter's Mark "enemies that need 3 or 4 shots" staat in geen gids (A T3). Voorstel: "others skip it on enemies that
  will die soon (it costs mana)".
- Kat is niet als enige het sterkst: raptor doet even veel (B T8).
- "Do not sell the quiver or pouch you start with" is als vaste regel te streng (B T7).
- Geen dier boven je eigen level temmen ontbreekt (B T5).
- Slaapzak (Cozy Sleeping Bag): laatste stap aan de Hillsbrad-kant van Thoradin's Wall; één bron noemt twee tassen (B T9).
- "see Your pet" op tabblad Levels verwijst naar tabblad Your keys (A T7): a) tekst "(on the Your keys tab)"; b) de
  sectie naar het eerste tabblad.
- Munitie wordt rood onder 200 (één stapel), dus na het eerste schot al (B T6, deel 2). Niet aangepast.
Warlock (één helper):
- ✅ Greshka (npc 12807, Stonard, "Demon Master") TOEGEVOEGD (Sparring: vaste ja) in Find en de Warlock-tekst.
  Clientnamen GEMETEN 1 dec (Wowhead per locale + AreaTable 75/8, controle Turak/Thunder Bluff): ru Грешка; Stonard =
  de Stonard, fr Pierrêche, es/mx Rocal, pt Pedregal, ru Каменор; Swamp of Sorrows = de Sümpfe des Elends, fr Marais
  des Chagrins, es/mx Pantano de las Penas, pt Pântano das Mágoas, ru Болото Печали. Harruk ru = Харрук (gezet).
- "No stone in your bags yet: [toets] makes one" kan een gewone Healthstone-itemknop noemen die niets maakt (A F4, code).
- Na 20 blijft het demon-icoon "Alone: the Voidwalker" zeggen; gidsen: Succubus/Incubus tankt ook (A T8).
- "Soul bags fit too" (FWIW_BAGS_B) als feit; alleen gidsen (A T9). Voorstel: "(the guides say soul bags fit too…)".
- Felsteed gedaan, rijden toch niet "bekend": Do this now-regel kan blijven staan (A T6, spelersmeldingen); `/run`
  in rapport A om te meten. Ook: ziet `Knows(5784)` een Felsteed als verzamel-mount? (B T5).
- ✅ COMMON First Aid-recepten: gerepareerd (Warlock B T4 + Paladin B T6).
Paladin (één helper):
- Charger-keten: kosten (350 goud + spullen + 3 dungeons) staan er niet bij (A T1).
- Seal of the Crusader: wat doe je na de Judgement? Voorstel A T3 (kost een extra knop per gevecht).
- Voorraadregel kleurt Symbol of Divinity (30+) / Symbol of Kings (52+) rood/oranje, terwijl de tekst zegt dat je ze
  bij het levelen niet nodig hebt (A T4). Advies: die twee niet rood maken.
- Plate Mail "bij de trainer" vs What is what "als hij niet vanzelf komt" (A T5) — Rob kan meten op 40.
- Holy/Prot-teksten noemen paard en Charger niet, Ret wel (A T7).
- Welkomstkaart punt 4: Resurrection Sickness pas vanaf ~10 (B T5).
- What is what "Riding": Paladin-paard en Journeyman-terugweg ontbreken (B T7).
- Rob kan meten: Paladin 40 na class quest: rijdt het Warhorse zonder Apprentice Riding, en staat die in het spellbook?
Mage:
- ✅ GEBOUWD (Sparring: "ja"): Light Feather 17056 in de voorraadregel zodra je Slow Fall 130 kent (MADE_SUPPLIES
  MAGE, zonder klik); teleport- en portal-levels in de Mage-regel (20/30, 40/50).
- "In a group, Shift-X casts it" (Arcane Brilliance) klopt niet op 12x4: daar is Shift-X Fire Ward (A F2, code).
- Teleports/portals tellen in Overzicht/Do this now nog als "bij je class trainer leren" (A T1, code van vóór 5.14.0).
- Tekst raadt Mage Armor aan, paneel zegt "Keep on: Ice Armor" (A T2).
- Mage Armor "half of your mana keeps coming back" leest als "helft terug" (B T4).
- "Stap weg vóór je cast" niet in de regels voor meer vijanden (A T8).
- "Learning to Ride" geeft zelf geen mount; de mount-verkoper geeft een vervolgquest (B T8). Ook Priest B T2 zegt dit
  (twee losse B-helpers): ✅ FWIW_RIDING_B en FCITY_SUB_RIDING bijgesteld (Sparring: ja).
Priest:
- A en B ONEENS over de levelgrens zonder Resurrection Sickness: B GlobalStrings 20435 "below level 10" (en dan ook
  geen durability), A volgt MH's dood-venster "below 11" (durability wel). Nu zonder getal ("at low levels less or
  none"). Meten in het spel: sterf met een character van level 10 en lees de Spirit Healer-vraag. Na die meting ook
  FWIW_DURABILITY_B ("Spirit Healer costs 25% extra", vast getal) gelijktrekken.
- "Channel" bij Mind Control niet uitgelegd (A T3); "Weakened Soul" vóór de uitleg (A T4); de "first mount is free"-tip
  verdwijnt zodra je Apprentice Riding hebt, net als je hem nodig hebt (A T5).
Warrior:
- ✅ GEBOUWD (Sparring: "ja"): Warrior/Rogue-munitie rood pas bij 0, oranje onder 20, zonder "one stack"-hint; ook de
  oude ammo-tip pas onder 20 (ForeverClassVendors). Hunter blijft 200 (keuze Rob).
- "A miss or a dodge gives no Rage": wiens dodge? Voorstel "A swing of yours that misses, or that the enemy dodges or
  parries" (A T4).
- ✅ Skyborne/Genn en "him": gerepareerd (zie Rogue).
Shaman:
- ✅ GEBOUWD (Sparring: "optie a", "oranje bij 1"): Fish Oil/Scales tooltip-hint FDONOW_SUP_LOOT_HINT; klik alleen naar
  verkopers van een rode/oranje regel mét winkel (SupClickKey, ForeverDoNow); Ankh oranje bij 1, rood bij 0.
- Reincarnation zonder Ankh kan je laten vastzitten tot je opnieuw inlogt (spelers 20/29 nov) (A T7 + B T4, optioneel).
- FWIW_REAGENTS_B zegt dat de Ankh met de perk niet meer nodig is; spelers melden van wel (B buiten scope).
- esES/esMX Warrior/Paladin "Peto de malla" / "Malla de placas" (Plate Mail) niet als clientnaam gemeten (writer zag
  het; SpellName 750 Plate Mail es/mx meten).
Rogue (één helper):
- Blinding Powder: recept bij de trainer op 34, Poisons 150 (gidsen), Fadeleaf is een kruid (A T3).
- Horde: Poisons leer je pas aan het eind bij Serge Hinott (quest 2480) (A T1).
- "most guides say" bij Stealth: gidsen 4/5 tegen 3 (A zegt "most" mag, B twijfelt).
- Pick Pocket "locked box" pas vanaf ~20 (B T3); Blinding Powder rood zonder uitleg in de voorraadregel (B T7);
  welkomstkaart "walk back: that is free" (B T8: doodgaan zelf kost in Classic 10% durability; Forever niet gemeten).
- MEET (Rob, Warrior 8): Heroic Strike rank 2 kopen, niets slepen: toont je eigen knop nu rank 2?


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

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
