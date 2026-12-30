# Changelog

All notable changes to this project are documented in this file.

## 6.3.0

📌 **KLAARGEZET op 2026-12-30, NOG NIET GETAGD.** Rob via Sparring 30-12, letterlijk: *"Maak de release sowieso maar klaar."* Dat is klaarmaken, geen
go voor de tag; die vraagt Sparring apart. Minor-bump: nieuwe functies in beide spellen. Vóór de tag nog: Robs go, zijn `/reload` in Forever, dan
`build_gather_seed`. In-game: CHANGELOG_630_1 t/m _11. `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.3.0.md` (byte-gelijk). Nieuwe bestanden
(herstart in beide spellen): Modules/SettingsBackup.lua (Midnight); ForeverFoodXP, ForeverHardcore, ForeverHardcoreTexts, ForeverLootRoll,
ForeverProcProbe (Forever).

- **Forever Do this now**: korte versie (3d66711), met de quests om in te leveren waar je bent; eettip (f377557).
- **Forever bufficoon**: eten (bf50e61), scrolls van de Mage (f5ea38e).
- **Forever loot**: oordeel naast het dobbelvenster (7bc4411, f5fa018, 2b44ab9); uitleg raidbuit (d8c450d).
- **Forever MH Smart Buff**: juiste rank, Druid terug in de vorm (efae9b5, 787dc48, 3e06366, 112cd31).
- **Forever class-teksten**: Druid (b047adf, 0d2ebca, 99bb3b6, cc74f84), Mage (98345a4, bf50e61), Rogue-opener per richting (d400ae3 en deze commit).
- **Forever Hardcore en Self-Found**: 118cbf8, 9178b64, b6dfeee.
- **Forever klein**: trainerpagina en macrovenster (37aeea3), wapen-tooltip (515b838), naam en plaatje in het toetsenblok (929ea7c), procent per
  character (2ad4862).
- **Midnight**: reservekopie van toetsen en macro's (b638872, a2c9893, 2c1af05); kaart Season 3 (e330eb7); kortere Season 2-kaart (a74d831).
- Intern (niet in de spelersnotities): proc-meting `/mh proctest`, standaard uit (12dde5c); wachters, regie, handoff.

## 6.2.0

📌 **2026-12-28, RELEASE (Rob via Sparring 28-12, letterlijk: "ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release"; gewone release, geen beta).** Minor-bump: nieuwe
functies in Forever. Het nummer 6.2.0 en "iedereen" komen uit de vraag van Sparring, niet uit Robs zin. Gather-seed opnieuw: 179 plekken op
10 kaarten, gelijk aan 6.1.0. Commits v6.1.0..HEAD. In-game: CHANGELOG_620_1 t/m _10, plus de vertaalde groet
CHANGELOG_GREET_2027. `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.2.0.md` (byte-gelijk). Nieuw bestand (alleen Forever herstarten):
Modules/ForeverDungeonQuestsOwn.lua (Camelot.toc).

- **Beide spellen**: winterlook stopt na 26 december (eafb4a6); vuurwerkgeluid bij nieuwjaar (a9635ce).
- **Forever talenten**: pagina Talents en kaartje bij een nieuw level (3597da5, 83dbb02); volgordes (1c2e95b, a39a531, 9c427e3), acht
  van Classic WoW Forever, CC BY 4.0, en Demonology weg (de0e7f2); gouden rand (8170575) ook in CharacterScape (e5baa19).
- **Forever dungeons**: questlijsten Alcaz Prison, Blackmaw Hold, The Shaper's Terrace (f08fb1e); sleutel City of Dalaran (26e4a4f).
- **Forever**: schakelaar Do this now in Quiet helpers (8170575); tip bij een onzichtbare "!" (73a9de9); plekken hersteld (9aa80d2, 4f81e0f);
  twee rares (10b1edd); stad in de zoekbalk (53adefe); Winter Veil-cadeaus bij naam (1f542d6); Twinmap-iconen (1086147).
- **Forever class-teksten**: tankstats Druid en Warrior (e41c6c4), gear Protection Warrior (766a971), Druid-buffs vanuit een vorm in How you
  play (a9635ce). Releasepoort: class_check schoon en elke tekst door een controleronde.
- Intern (niet in de spelersnotities): meting `/mh week` voor In Demand (10b1edd), testersnamen uit de teksten (0aa453c, 54d128d),
  wachters, regie, handoff.

## 6.1.0

📌 **2026-12-24, RELEASE (Rob via Sparring 24-12, letterlijk: "reload gedaan en wat mij betreft go !!"; gewone release, geen
beta).** Minor-bump: nieuwe functies in beide spellen. Gather-seed opnieuw: 179 plekken op 10 kaarten.
Commits v6.0.0..HEAD. In-game: CHANGELOG_610_1 t/m _11, plus de vertaalde groet CHANGELOG_GREET_2026 (veld `greet` in
Modules/Changelog.lua). `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.1.0.md` (byte-gelijk). Nieuwe bestanden (herstart, beide
spellen): SettingsWindow, InfoBar, EnchantName; Forever ook ForeverTwinmap, ForeverBossLoot, ForeverDungeonEntrance.

- **Beide spellen**: nieuw instellingenvenster (9f816e7); infobalk (dbaeebd, 5f8a851, 03115c8); verzamelde cosmetics vallen
  weg (b5fe7f5); openbare spullen (20a3578) en enchantnamen (2e62d94) in de taal van de client.
- **Forever**: Twinmap-feed, pijldoel en panelen (373f144, 3496f09, 75763d9, a88d829); beste stats per rol (d437346); Druid-buffs
  vanuit een vorm (09e7ea6); trainer-geldplan (ed4167e); quests bij de ingang + dropteller (ff6b69b); kratten (2e54308); infobalk-tekst
  en rang-knop (c8326fc); overzichtspagina's in de nieuwe stijl (66c7d6b, a0fb4db).
- **Forever bazengids**: tips verbeterd (4f2d6f6, a168676, d7c15ac, 7bf3b4e).
- **Midnight**: boodschappenlijst in de clienttaal en bank telt mee (ed3d168, 20a3578); delves in elke taal (c86db68, 52197dc,
  7f17d1e); doodskaart (43a4962); tierset, Dundun en vault (b5fe7f5). 24 dec: tooltips op de enchantregels in de Gear
  check; het level gaat op max level van de infobalk (alleen Midnight).
- Intern (niet in de spelersnotities): `/mh formbuff`, `/mh order why`, `/mh twinmap`, wachters, regie, handoff.

## 6.0.0 — Role Call

📌 **2026-12-21, RELEASE (Rob via Sparring 21-12, letterlijk: "1 en 2 oke, 3 kan ik nog niet doen\n\nDaarna go"; gewone
release, geen beta).** Major-bump op Robs naam 6.0 "Role Call" (*"2 jouw advies"*). Gather-seed opnieuw: 164 plekken
op 9 kaarten. Commits v5.21.1..HEAD. In-game:
CHANGELOG_600_1 t/m _7. `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.0.0.md` (byte-gelijk). Nieuw bestand (Forever
herstarten): Modules/ForeverBarsProbe.lua (Camelot.toc).

- **Forever bazengids v2**: tab per wing, elke baas een kaart die vouwt (9eec808); rolkeuze gedeeld met What to press
  (1e7afbb); rol-tips SM-pilot (ef52261) en porties 1-12, 523 tips op 28 dungeons + 3 raids (876580e … 26ac342).
- **Klein baaskaartje**: rol-regel (2ee7293), zoektreffer op een baas = kaartje (9042b87), rolknoppen (473c7d2).
- **Beide spellen**: schakelaar "Damage numbers over enemies" (05bfdf5); `/mh camera` zegt MIXED (cf4976f).
- **Forever**: slaapzak klaar in Do this now (501ce26); Winter Veil Horde-Operator Durotar + Powderfuse Port (91982e7);
  Barrow Deeps Winterspring-ingang + Fallen Warden in het doodsvenster (bdc0880); elixir-duur na hotfix 11 dec (d364c8c,
  alleen data); UnitFullName-guard voor 1.60.2 (1225a06).
- Intern (niet in de spelersnotities): metingen escort/laagwissel (`/mh layer`) en balken na spec-wissel (`/mh barspec`,
  91982e7); wachters, regie, handoff.
- Open bij de release: Barrow Deeps ghost-test (Rob: "3 kan ik nog niet doen"); "Fallen Warden" per taal niet gemeten.

## 5.21.1

📌 **2026-12-20, RELEASE (Rob via Sparring 20-12, letterlijk: "Nee, is goed zo. Doe maar een go."; na kerstronde 3 in
Forever; gewone release, geen beta).** Patch-bump. Gather-seed opnieuw: 158 plekken op 9 kaarten. Commits v5.21.0..HEAD.
In-game: CHANGELOG_5211_1 en _2. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.21.1.md` (byte-gelijk). Nieuwe bestanden
(herstart, beide spellen): Modules/WinterTheme.lua, Media/Winter/*.tga.

- **Kerstthema** (809b6e2, 2a0e4af, d28ef25): winterjasje 15 dec - 2 jan (hulst in elk MH-venster via DialogPopup
  AttachScaling, effen randlijn goud/koper, muts op minimapknop/Midnight-titel/QuickBar, sneeuw op knoppen) en aftellen
  naar oud en nieuw (pc-klok, vuurwerk via WhenCalm tot 0:15). Schakelaars WINTER_SW / NEWYEAR_SW. `/mh xmas` (+ test).
- Notes: de plek van de Winter Veil-regels rechtgezet ("This week in Forever" + knop op de "This week"-kaart).
- Intern: logo_hat_*.tga weg (9e766e6); controles site-chat (Blackrocktiefen klopt).

## 5.21.0

📌 **2026-12-20, RELEASE (Rob via Sparring 20-12, letterlijk: "voor nu GO voor 5.21.0"; over de nieuwe bazengids na zijn
/reload: "Dit ziet er veel beter uit, maar kan beter 🙂 maar dat doen we na de release"; gewone release, geen beta).**
Gather-seed opnieuw gebouwd: 157 plekken op 9 kaarten. Klaargezet eerder die dag (Rob: *"ben met je eens dat we klaar
zijn voor de release maar toch wil ik een betere layout in deze release voor de boss guide"*). Minor-bump: nieuwe
functies (Forever Winter Veil-gids, nieuwe bazengids-opmaak, Midnight Winter Veil-kaart). Commits v5.20.0..HEAD.
In-game: CHANGELOG_5210_1 t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.21.0.md` (byte-gelijk). Nieuw bestand
(Forever herstarten): Modules/ForeverWinterVeil.lua (Camelot.toc).

- **Forever Winter Veil-gids** `/mh winterveil` (90050b8, 8b82ad5, 6eb691e, e960d13, 1a9ea07), vindbaar (01f921a).
- **Midnight Winter Veil-kaart** in het Codex (83a0b95, b946e4b), `/mh winterveil` opent op de kaart (39f3fd2).
- **Forever bazengids**: nieuwe opmaak (50330f5); controleronde R7 B-R12 (4f575c8, c2bb699, b15bf1b, 9daca64, 5e88e4d,
  48d769f); wachtlijst 9 en 12-15 (547fbf1).
- **Forever na Blizzards hotfixes** 15/17/18 dec: Camping, gratis Apprentice Riding (4c55dca, 8dc7d36), class-tuning
  Riptide/Power Infusion/Soul Warding (c093fdb; class_check + controleronde schoon).
- **Forever** Disenchant next bewaart set-items en niet verzamelde looks (f50d554); rare-venster Target-knop (5738ec0);
  slaapzak-pijl via de passages (25df120); hoofdletter in de route (1cc3f1b).
- **Beide spellen**: zoekbalk met spelerswoorden voor elk venster (ed72fd9).
- Intern (niet in de spelersnotities): disenchant-onderbouwing (64707f2), wachters, regie, handoff.

## 5.20.0

📌 **2026-12-16, KLAARGEZET, NOG NIET GETAGD** (Sparring 16-12; Rob: *"ik wil vanavond een update uitbrengen omdat ik
een paar dagen weg ben :)"* — dat is nog geen go). Minor-bump: nieuwe functies (Forever-rondleiding, afstandsband,
groepspaneel, tank-alarm, schild-balk, Legacy-klik). Commits v5.19.0..HEAD. In-game: CHANGELOG_5200_1 t/m _6.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_5.20.0.md`, met Robs persoonlijke regel (Londen, Winter Veil). Nieuwe bestanden
(herstart): o.a. ForeverTour.lua, ForeverRange.lua, ForeverShield.lua, ForeverPartyPanel.lua. Intern (niet in de
spelersnotities): dungeon-controleronde R1-R6 (DGCHECK_*), raidgids-spellnamen per taal, colorprobe, tankprobe.

## 5.19.0

📌 **2026-12-12, RELEASE (Rob via Sparring 12-12, letterlijk: "Ik heb een reload gedaan. Ik krijg geen rode
foutmelding, en Wit met helpen gaat normaal open, dus hier komt hij aan, letterlijk go."; gewone release, geen beta).**
Minor-bump (5.19.0 i.p.v. 5.18.6): veel nieuwe functies. Gather-seed opnieuw gebouwd: 134 plekken op 6 kaarten. Commits
v5.18.5..HEAD + deze release-commit. In-game: CHANGELOG_5190_1 t/m _8. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.19.0.md`.
Nieuwe bestanden (herstart): Faq.lua, ForeverPull.lua, ForeverRaidGuideData.lua, ForeverStuck.lua, ForeverThreat.lua,
ForeverTime.lua, ForeverWelcomeBack.lua.

- **Rust in dungeons** (70dbfa8): PickupUpgrade, NewChoices, Changelog-boot en Openables via ns.WhenCalm; `/mh calm`.
- **FAQ-tab "Questions"** (85a03d7), **checkup** blokken S/M/F/K (9ff61b6, 011ed88, a6222ba, faa0f34, 64be398):
  resetknop, Venstergrootte, `/mh help`, Vault-herinnering standaard popup + minimap, Edit Mode-back-ups kleiner.
- **Forever raidgids** Onyxia, Barrow Deeps, Hyjal (a9b6e3e, 9f99311, 9da3042); zoekbalk vindt bazen/raids/items (6f2895b).
- **Forever threat meter** (a2e44f3); **pull-lampje** (f23bd7d, b4bd4ca), standaard UIT + New choices-kaart (2277b11).
- **Forever "Stuck on a quest?"** (46a2a06, 2fc3ad8, 19bcdf4, bc34502, d112d3d); **"I have some time"** (f71f82d,
  ef2f571, 4a04699); **welkom terug** (efeef49); **richting uit talenten** (ee6cd61); verzamelroute houdt zijn plek (ab8fab8).
- **Forever class-controlerondes** na de tuning van 7 dec: Hunter, Rogue, Warrior, Mage, Warlock, Paladin, Shaman
  (07059b7, 5753346, 1e44b24, 771084a, df3b4c4, 7ea9ff6, b3ebd6a, ede634f). Druid/Priest-ronde NIET in deze release.
- **Forever wapenvaardigheden** alleen wat bij je richting past, geen ongemeten prijs (a26564a, 2279fc1); aspect-knop
  "last fighting aspect" + diagnose; mana-drankje op Ctrl-Z (8a6f51e, f414a1e); Nu-pagina ververst (c7a5b78).

## 5.18.5

📌 **2026-12-10, RELEASE (Rob via Sparring 10-12, letterlijk: "ok release", na zijn /reload-check; eerder "doe er nu
maar in, daarna een release"; gewone release, geen beta).** Gather-seed opnieuw gebouwd: 131 plekken op 5 kaarten. Commits
v5.18.4..HEAD + deze release-commit. In-game: CHANGELOG_5185_1 t/m _5. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.5.md`
(byte-gelijk). Nieuwe bestanden ForeverPet.lua + ForeverPetData.lua (Camelot.toc) en Media/Icons/forever_wear_*.tga →
herstart in Forever.

- **Forever upgrade-venster** (939c933): venster / korte melding / uit; `/mh pickup [window|notice|off|test]`.
- **Forever pet in Do this now** (5afbceb, 79f7e81, 4f877b3): level, XP, vrije punten, wat nu aan te leren is of de
  volgende stap; geen "Train all" onder Beast Training. **Dode pet → Revive Pet** (fb9f05f; zonder gevechtslog sinds
  fa5864e, ADDON_ACTION_FORBIDDEN). Venster-onderkant (4be0833).
- **Forever toetsenblok:** beste potion/manapotion/healthstone/bandage vanzelf op de toets (538c6a9); tooltipregel voor
  MH-macro's zonder naam (c3a9778); na de trainer ook vragen over spells buiten het blok (0d6d940).
- **Forever class quests:** "Get a new one" + de weg terug (5a4288b, 10dfbd4, 2ba2339); de pijl springt niet meer
  vanzelf naar een extra (183c0bc).
- **Forever teksten:** writs na Blizzards hotfix van 8 dec (4febff6, ee80252), raidreset per regio (5b78313), koker
  alleen met boog/kruisboog (9ecba85), twee npc-namen (87f3802), enkelvoud bij 1 (9d4b467, d3152b8), wear-icoon (fe88434).
- Dev: nachtcontrole via GitHub Actions (705360d, 57f7d67); `/mh pet`, `/mh buffs`, `/mh block potion`.

## 5.18.4

📌 **2026-12-08, RELEASE (Rob via Sparring 08-12, letterlijk: "Go voor 5.18.4."; gewone release, geen beta).** Commits
v5.18.3..HEAD + deze release-commit. In-game: CHANGELOG_5184_1 t/m _3. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.4.md`
(byte-gelijk). Nieuw bestand Modules/ErrorLog.lua in beide toc's → herstart in beide spellen. Eerste release door het
nieuwe slot in release.yml (lint, versie = toc's, notes = archief) en met de packager vast op v2.7.0.

- **Toetsenblok na Blizzards terugzet van toetsen (9/10 dec)** (07eadcc): login-vraag "bloktoetsen terugzetten?",
  `/mh block check [test]`, ongedaan maken (toetsenblok en `/mh apply`) verandert alleen nog toetsen die MH zette.
  Getest door Rob 8 dec.
- **Eigen foutenlog** (1b1852c): laatste 20 MH-fouten in SavedVariables, `/mh errors [test|clear]`, `/mh report` met
  de laatste 3 fouten en de andere addons. Getest door Rob 8 dec in Forever.
- **Forever class-quest-kaartje "Quest N of M"** (fe0df61). Getest door Rob 8 dec.
- Gather-seed opnieuw gebouwd (120 plekken op 5 kaarten).
- Dev: release.yml-slot + vaste packager (f35b79c); `/mh errors`, `/mh block check`.

## 5.18.3

📌 **2026-12-07, RELEASE (Rob via Sparring 07-12, letterlijk: "Go voor 5.18.3. Vermeld ook duidelijk bij de changelog
dat we nu een tabblad Extra's hebben voor de extra dingen die we zoveel mogelijk gaan vullen in de komende tijd.
Zoiets."; gewone release, geen beta).** Commits v5.18.2..HEAD + deze release-commit. In-game: CHANGELOG_5183_1 t/m _5.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.3.md` (byte-gelijk). Nieuw bestand Calm.lua in beide toc's → herstart in
beide spellen. class_check vóór de tag: 0 FOUT (Forever build 1.60.1.71309).

- **Forever Extras-tab** (2de8cf4): Cozy Sleeping Bag (5b340e6, 14b535c, dd1d4be, 0c5752c, 00d17db), drie tassen +
  gratis eerste mount (8dfa324), Tauren + één mount-quest per character (dad2a10). Kaartje met beloning bovenaan.
- **Rust bij level-up** in gevecht/dungeon, Forever + Midnight (bbb74bf, Calm.lua). Thanks to Samtat for the ideas on
  our Discord!
- **Forever class-quest-kaartje** alleen bij een nieuwe stap (4143259).
- **Forever Shaman** Flame Shock in de rij, Earth Shock om te onderbreken (3afbcb5).
- **Forever gear-tip** grijze regel "net niet beter door je enchant", eerlijker `/mh wear why`, enchants overal als
  stats in clientwoorden (eb42488, b203c0e, 750927c).
- **Fixes:** verborgen talenten tellen niet mee + Hemorrhage zonder percentage (1dbd5bf); vlieg-/bootzinnen en
  Knapsack-rol (798fa47).
- Gather-seed opnieuw gebouwd (119 plekken op 5 kaarten).
- Dev: `/mh calm`, `/mh classquest`, `/mh wear why` uitgebreid.

## 5.18.2

📌 **2026-12-06, RELEASE (Rob via Sparring 06-12, letterlijk: "Testronje voor Midnight Forever is goed gegaan. Je hebt
een go voor 5.18.2."; gewone release, geen beta).** Commits v5.18.1..HEAD + deze release-commit. In-game:
CHANGELOG_5182_1 t/m _4. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.2.md` (byte-gelijk). Nieuwe bestanden in beide
toc's (FlightTrips.lua; retail ook FlightTripsMidnight.lua + ForeverFlightTimer.lua) → herstart in beide spellen.
Geen class-teksten in de delta (alleen doneAfter-logica); class_check 0 FOUT.

- **Midnight vliegklok + gedeelde kern** FlightTrips.lua; vroeg landen telt niet (1b7545b).
- **Geen "doe iets"-meldingen als dood/geest** (a601b38).
- **Forever post:** envelop in Doe dit nu, klik = pijl naar de dichtstbijzijnde bus (ac48059); 38 dorpsbussen (42535f3).
- **Forever class quests:** zij-keten klaar na de hoofdketen (doneAfter; Kor Gem, Verigan) (cb3d202). Thanks to
  Samtat for reporting this on our Discord!
- Gather-seed opnieuw gebouwd (116 plekken op 5 kaarten).
- Dev: `/mh mail [test|stop]`, `/mh flighttimer` in Midnight; Discord-bot leest ook #suggestions en #support (buiten
  de repo).

## 5.18.1

📌 **2026-12-06, RELEASE (Rob via Sparring 06-12, letterlijk: "go voor 5.18.1"; gewone release, geen beta).** Commits
v5.18.0..HEAD + deze release-commit. In-game: CHANGELOG_5181_1 t/m _5. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.1.md`
(byte-gelijk). Forever-toc kreeg nieuwe bestanden (ForeverZoneLevelData, ForeverZoneTip, ForeverFlightTimer) → herstart;
Midnight-toc alleen het versienummer → /reload. Controleronde A + B op de delta van 6 dec (CONTROLERONDE_A/B_2026-12-06,
fouten gerepareerd in b856300 en 7fe1823); class_check 0 FOUT.

- **Forever vluchten:** aftelklok, vliegtijd in de vliegpunt-tooltip, netter leren; stil als FlightGames geladen is
  (57e71be, dd4da20).
- **Forever gebied-tip** in Doe dit nu + knop "Next zone" (f07728e, controleronde-reparaties b856300/7fe1823).
- **Forever gear-tip:** Agility/Stamina/Armor tellen mee voor Shaman en Paladin, Prot Paladin weegt Armor, Hunter
  stamTie (f07728e, 7dd8a61, 4f5d67e).
- **Forever How you play:** spellnamen tonen de tooltip van het spel (9e30bc6).
- **Forever rare-venster:** Target-knop zonder macrotext (geen ADDON_ACTION_FORBIDDEN meer); Hearthstone op je eigen
  kaart bij 3+ min winst (053a34d).
- **Secret spell-id in tooltips** (Discord-melding): ForeverProfGuide, ForeverToolGuard, LootUpgrade, DelveBossShowcase;
  lint-regel [35] (1f08d48). Thanks to Samtat for reporting this on our Discord! (Rob via Sparring 06-12: bedanken.)
- Gather-seed opnieuw gebouwd (115 plekken op 5 kaarten).
- Dev: `/mh queststeps` meting gebouwd en weer weggehaald; `/mh flighttimer` diagnose; Discord-bot buiten de repo.

## 5.18.0

📌 **2026-12-05, RELEASE (Rob via Sparring 05-12, letterlijk: "Go"; gewone release, geen beta).** Commits
v5.17.1..HEAD + deze release-commit. In-game: CHANGELOG_5180_1 t/m _4. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.0.md`
(byte-gelijk). Toc gewijzigd (106 Forever-bestanden alleen nog in `MidnightHelper_Camelot.toc`) → herstart nodig.
Controleronde: ronde A (mh-research-a, Sonnet) vond de 3 hotfix-teksten goed in alle 7 talen, GEMETEN tegen Blizzards
hotfix-pagina en wago DB2 build 71309. Ronde B (Opus) is NIET afgerond (gestopt); Rob gaf daarna toch zijn go. Vlak vóór
de tag: Strider Kick "cooldown 8 seconds" weg in alle talen (niet meer te meten na de hotfix).

- **Forever toetsblok:** leeg vakje op een toets die in je vorm niets doet (409d734).
- **Forever Doe dit nu:** blijft staan in een gevecht, instelling standaard aan (209e915).
- **Forever teksten na de hotfix van 4 dec:** Lone Wolf 15%, Strider Kick deelt cooldown met Aimed Shot/Multi-Shot,
  Elder Bloodmane-regel weg (1be9a22).
- **Code-doorlichting 5 dec (149a876, ad4e9ee, 081276a):** Escape in een gevecht zonder fout bij reisvensters; lichter
  laden (throttles, minder UNIT_AURA, C1: Forever-bestanden alleen in de Forever-toc, lint [34]); chatregel als het
  opslaan van toetsen/macro's mislukt; veiligere schema-migraties.
- Gather-seed opnieuw gebouwd (110 plekken op 4 kaarten).

## 5.17.1

📌 **2026-12-04, RELEASE (Rob via Sparring 04-12, letterlijk: "Ja, go voor 5.17.1" en "Nu een go voor de 5.17.1."; gewone
release, geen beta).** Commits v5.17.0..HEAD + deze release-commit. In-game: CHANGELOG_5171_1 t/m _4. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.17.1.md` (byte-gelijk, cmp). Geen nieuwe bestanden (GEMETEN, git diff --diff-filter=A leeg): /reload.
Vóór de tag: mini-controleronde A (mh-research-a, Sonnet) + B (mh-research, Opus) op alle spelersteksten sinds 5.17.0
(NEXT_SESSION 3d), reparatie in 4dc5981; C-plaatje met muis-over b8d4171 (getest door Rob: *"het plaatje is nu goed na
de reload"*).

- **Forever What to press:** rol-knoppen (Druid, Priest, Paladin, Shaman) als iconen; schakelaar op Keys & macros.
- **Forever Order now:** Backstab vlak vóór Sinister Strike (alleen met dolk), Shred vóór Claw; situatie-spells (Scorch,
  Rupture, Ferocious Bite, Cone of Cold met Ice Lance-talent, …) als regel onder de rij; Mage onder 10, Ice Lance, Holy
  Priest alleen.
- **Forever wapens:** geen "Upgrade" voor een wapen buiten je richting dat spells uitzet die je kent; ranged niet meer
  "past niet".
- **Forever talent reset:** prijs "vanaf 1 gold, gaat omhoog".
- **Forever Druid C:** in Bear/Cat in een gevecht Rejuvenation, de volgende C terug in die vorm (secure knop); buiten
  een vorm Healing Touch; plaatje ook met muis-over.

## 5.17.0

📌 **2026-12-03, RELEASE (Rob via Sparring 03-12, letterlijk: "go"; tekst = het voorstel dat hij zag; gewone release,
geen beta).** Commits v5.16.0..HEAD + deze release-commit. In-game: CHANGELOG_5170_1 t/m _4. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.17.0.md` (byte-gelijk; met één herstart-zin erbij). NIEUW bestand (GEMETEN, git diff
--diff-filter=A): Modules/MidnightOverview.lua → herstart nodig. Vóór de tag: controleronde A+B (mh-research, Opus) op
alle spelersteksten sinds 5.16.0 (`Tools\verhuizing\controleronde-0312-*`), reparaties in e0f1276; prijs per stuk
nagemeten (3113d7c, code klopte al).

- **Midnight Overview:** nieuwe eerste pagina met vijf kaarten (week, Great Vault, nieuws, gear, Delves); vinkje "open op
  This Week zoals vroeger"; Vault telt alleen Raid/Dungeons/World.
- **In the game now:** december-events (Delves Bonus, Midnight Dungeon Event, Winter Veil), Talebound-uitleg en
  backup-waarschuwing met uitklapregel.
- **Forever:** "Which weapon?" nieuwe-wapensoort-regel voor alle classes; stapel d "When needed" + Dampen Magic, Cold
  Snap, Seal of Wisdom, Curse of the Elements, eigen cleansing-totemregels; Skill up kosten per ingrediënt en totaal.

## 5.16.0

📌 **2026-12-02, RELEASE (Rob via Sparring 02-12, letterlijk: "doe de controle ronde en go voor een release, zeg jij
maar welk nr die moet krijgen"; tekst: "oke"; gewone release, geen beta).** Commits v5.15.0..HEAD (3917e35..49c9794 +
deze release-commit). In-game: CHANGELOG_5160_1 t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.16.0.md` (byte-gelijk;
met de excuus- en "who we are"-alinea op Robs verzoek). Geen nieuwe bestanden (GEMETEN, git diff --diff-filter=A) →
/reload genoeg. Vóór de tag: controleronde A+B (beide Opus) op de class-teksten en vertalingen sinds 5.15.0
(`Tools\verhuizing\controle-5160-*`): A 7 F / B 9 F, 1 ernstig (wapen-enchant), gerepareerd in 1b2a2b3; Keep on in een
gevecht (86fb891, getest door Rob met Battle Shout). ForeverGatherSeed opnieuw: 59 plekken op 3 kaarten.

- **Forever dekking:** elke spell die een class kan leren is uitgelegd (Mage, Hunter, Shaman, Priest, Warlock, Paladin,
  Druid, Rogue); Paladin Greater Blessings duren 1 uur (was "langer").
- **What to press:** noodknoppen + dispels (29) en crowd control + rest van stapel a (13) als When needed-regels; situ-opties
  `group` en `liveD`; Keep on: Moonkin Form, Divine Spirit, Instant Poison (item); Keep on alleen wat je mist (KeepIsOn),
  kopjes inklapbaar (ook op slot).
- **Overig Forever:** alt-recept-tooltip op GUID-servernummer, "none of your characters has", Bags full en writs volgen je
  tassen, Healing potion-macro voor niet-Warlocks, First Aid 1 silver.
- **Tools:** forever_coverage telt KEEP_NOTE-ids en negeert Lua-commentaar (CODE_PANEL), dekking 207 → 174.

## 5.15.0

📌 **2026-12-02, RELEASE (Rob via Sparring 02-12, letterlijk: "Dan gaan we nu voor een go voor een release."; gewone
release, geen beta).** Commits v5.14.0..HEAD (df8a266..6fe7398 + deze release-commit). In-game: CHANGELOG_5150_1 t/m _8.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_5.15.0.md` (byte-gelijk; zonder beta-zin zoals 5.10-5.14). NIEUWE bestanden
(GEMETEN, toc-diff): ForeverGatherSeed.lua, ForeverGatherSpots.lua (beide toc's), PetTauntProbe.lua (Camelot-toc) →
herstart nodig. ForeverGatherSeed opnieuw gevuld uit Robs Forever-SV (55 plekken, 3 kaarten). Getest door Rob in het spel:
Coreway-blok/teller/kaartje/Show the way, Folio-route + waypoint, Troll-rasregels (Forever), macro-opruimen, Druid-labels.

- **Midnight 12.1.7:** Coreway Advance boven "Also handy" met startplek, Show the way, teller n/14, eenmalig kaartje per
  character; Omnium Folio 7 stappen + 2 runen, route stap 6 op de Folio-tab; es/esMX "Ciudad de Lunargenta".
- **Forever:** verzamelplekken (kaart + minimap, eigen + meegeleverde), Skill up voor verzamelberoepen; What is what
  beginners-onderwerpen + klassefilter; "5 things"-kaartje; pet-taunt-melding; ras-spells in What to press; healer alleen;
  toetsenblok: oude macro's opruimen, geen "MH"-label/"?"; controleronde alle klassen; Find: pet/demon/portal-trainers.
- Diagnose (niet voor spelers): forever_coverage + lint [32], `/mh macros clean`, `/mh pet test`.

## 5.14.0

📌 **2026-11-30, RELEASE (Rob via Sparring 30-11, letterlijk: "Go", op de vraag "Zeg 'go', dan zet de bouwchat de release
5.14.0 in gang"; geen beta).** Commits v5.13.0..HEAD (aa08df3..3e9d30c + deze release-commit). In-game: CHANGELOG_5140_1
t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.14.0.md` (byte-gelijk; zonder beta-zin zoals 5.10-5.13). Geen nieuwe
bestanden (GEMETEN: `git diff --name-status aa08df3` alleen M in Modules) → `/reload` genoeg. Controlerondes A+B per
klasse (alle 9), twee Fable-releasechecks (code + teksten, ronde 1 en 2), alle bewezen fouten gerepareerd. Getest door Rob
in het spel: Druid heal-toets C als Bear (castsequence). NIET in het spel getest (offline wel: klasse-dumps, macrotest,
planner-test): de rest.

- **Forever:** What to press per klasse nagelopen (situatie-regels, AoE-rij, Keep on, class-quest-regels, interrupts,
  standaardrichting); per klasse Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Warlock/Mage/Druid; trainer-melding na een
  nieuw geleerde req-spell; Train all tweede klik; reisplanner geen teleport naar de kaart waar je staat; class-quest-pijl
  volgt de keten; beroepen-gereedschap één keer; Enchanting-kaart; Druid C in een gevecht terug naar je vorm.
- Diagnose (niet voor spelers): `/mh travel` (reden "already on its landing map"), class_check-uitbreidingen.

## 5.13.0

📌 **2026-11-29, RELEASE (Rob via Sparring 29-11, letterlijk: "Oké, als die zo meteen klaar is, dan krijg je bij deze een
go voor de release. ... Dus gauw die klaar is, doe dan de controller onder een Fable en ga go voor een release. Go voor een
release."; geen beta).** Commits v5.12.1..HEAD, laatste functie ac12d95, Fable-fixes e23deec. In-game: CHANGELOG_5130_1
t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.13.0.md` (byte-gelijk, sha256 04c3f62f…; zonder beta-zin zoals 5.10-5.12).
Nieuwe bestanden (ForeverWrits.lua, ForeverWritData.lua) → herstart. Fable-controleronde (2 helpers, alleen lezen): 4
codefouten + tekstfouten in 7 talen gerepareerd (e23deec). Getest door Rob in het spel: What to press met icoontjes,
het Druid 18 Bear-schermpje (Growl F, Swipe 4), What is what (16 oude onderwerpen, Show me). NIET in het spel getest
(offline wel): writs, Back-knop, 15+3 nieuwe onderwerpen, [?], Cat/stances, Taunt-regel, rare-lijst, Druid C/X, Enrage,
drink-knop.

- **Forever:** Craftsman's Writs-hulp (venster, Do this now, Find *Writ customers*; data AllTheThings MIT); What is what
  (34 onderwerpen, Show me, Back, zoeken, [?] in Do this now, knop op Now); What to press met icoontjes, vorm-rollen,
  Swipe 3+, Taunt/Growl, tooltip op slot, knop op How you play; Druid C = heal-knop (formHeal), Ferocious Bite X, Enrage
  stap 1; drink-macro; rare-lijst 394; reputatie-regel handelsgroep.
- Diagnose (niet voor spelers): `/mh order hp`, `/mh writs`, `/mh writs test`.

## 5.12.1

📌 **2026-11-28, HOTFIX (Rob via Sparring 28-11, letterlijk: "Ik had wel helemaal afgesloten en toen opnieuw opgestart. En
ik volg ook hier uiteraard weer je advies.", op het advies "5.12.1 met alleen de reparatie van het lege schermpje … ja, nu
doen"; geen beta).** Commits v5.12.0..HEAD: b3ae7d3 + 331fe1b (leeg volgorde-schermpje na een verse start: meten, daarna
blind font + tekst opnieuw op 0,5-120 s), e0d6396 (esMX Blade Flurry "Aluvión de acero"), d8769c5 (CF-beschrijving),
docs. In-game: CHANGELOG_5121_1 en _2. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.12.1.md` (byte-gelijk). Geen nieuwe
bestanden. Getest door Rob in het spel: het schermpje na een volledige herstart gevuld (331fe1b). Geen Writ-code.

## 5.12.0

📌 **2026-11-28, RELEASE (Rob via Sparring 28-11, letterlijk: "Go", op de vraag "Zodra jij go zegt, maakt de bouwchat het
versienummer, de release-tekst (alleen dingen voor spelers) en de tag"; geen beta).** Commits v5.11.0..974fcd3. In-game:
CHANGELOG_5120_1 t/m _7. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.12.0.md` (byte-gelijk, zonder beta-zin zoals 5.10/5.11).
Nieuwe bestanden (WindowStack.lua, ForeverClassVendors.lua, ForeverClassVendorData.lua, ForeverSkillRouteData.lua) →
herstart. Getest door Rob in het spel: levend blok (hunter, priest, warlock, warrior + Learn now/geld), toetswissel
hunter, het volgorde-schermpje (hunter 7: pijltjes, slepen + /reload, Shift+scroll, gevecht, /mh order lock, kruisje),
"lvl" overal gezien. NIET in het spel getest (offline wel): het slotje, Fable-fixes van 28 nov avond (scroll houden,
Paladin Seal, Hunter <4, Frost op het oude blok), Mage/Rogue/Shaman-wissel, Druid/Rogue/Warrior-toetsen, Skill up-route,
reagents/munitie + melding, tassen, één venster tegelijk, Venomstones, Cenarion-tip.

- **Forever:** How you play levend blok (Now / Order now / Next / Learn now + geld / situatieregels), "lvl" bij elk level,
  LiveKeys ook voor het oude blok; volgorde-schermpje (`/mh order`, slotje, schakelaars); toetswissel (Hunter's Mark,
  Arcane Blast, Frostbolt Frost, Mutilate/Hemorrhage, Stormstrike); Druid form guard, Swipe 4, Ferocious Bite C; Rogue
  Stealth guard, Death Mark in Stealth; Warrior Sunder 4; Skill up route 1-300 + balk + Enchanting 1-5; class reagents en
  munitie + opraak-melding; tassen; "about equal"; Dual Spec-waarschuwing; Cenarion-tip; Lacerate-talent; Prayer of
  Fortitude-rangen; alle munitie.
- **Beide games:** één venster tegelijk met Back/Home (Settings: Keep several windows open).
- **Midnight:** Codex Venomstone-aantallen.
- **Fix:** gedeelde account-macro's (Forever) — elk character eigen MH-macro's.
- **Alleen voor ons (niet in de spelerstekst):** /mh order why, /mh windows (rapport), de offline tests.

## 5.11.0

📌 **2026-11-26, RELEASE (Rob via Sparring 26-11, letterlijk: "release 5.11.0 en duidelijk maken als mensen de eerste
keer opstarten wat er verandert is :)"; geen beta).** Tag v5.11.0 op ce0ad85; CF-bestanden 9833686 (Midnight) en 9833709
(Forever). Voorbereid op "Zet maar vast klaar dan test ik midnight vanavond na het diner". In-game: CHANGELOG_5110_1 t/m _8.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_5.11.0.md` (zonder beta-zin, zoals 5.10.0). Commits v5.10.0..HEAD (26 nov). Nieuwe
bestanden (ClickCard.lua, ForeverClickCast.lua, ForeverClassQuestAreas.lua) → herstart.
Getest door Rob in het spel: klikkaart (lagen, tooltips, Shift+scroll), klik-heals op Alt, print via /keyblock/, castbalken
slepen, "The way there: walk", rare in 3D, na-je-dood-venster + pijl, Earthroot-tooltip, zalf rood bij te weinig. NIET in
het spel getest (offline wel): vluchten/boten in de planner, routepaneel m:ss, gear-% in Do this now, "upstairs, inside",
klassequest-gebieden, rare-loot, bedanken na gevecht, druid Rebirth/Innervate/Wild Growth, volledige naam, Midnight-kant.

- **Beide games:** klikkaart + print (toetsblok-code met K-regels); Move Done-balk + castbalken; bedanken na een gevecht;
  toetsblok undo/restore/voorvertoning.
- **Forever:** klik-heals op DandersFrames; reisplanner met flight paths, boten, teleports, routepaneel en ring; trainerpijl
  op reistijd; class-quest-gebieden, item-tooltip met alts, zalf; rare-venster, 3D, eigen loot; na-je-dood-venster en
  lijk-pijl; gear-% in de voet; Your race; Gear check legs + live; Oath of Light 1 uur; Quiet helpers +6; Midnight-commando's
  verborgen; volledige naam en macro-spells in de toetsblok-code.
- **Fix:** Move-fout op een secret alpha (Forever).
- **Alleen voor ons (niet in de spelerstekst):** /mh travel per-stap-bronnen, /mh block slots|look|restore, /mh ghost,
  /mh rares why, /mh walkrec, /mh clickheal why, /mh thanks-regels.

## 5.10.0

📌 **2026-11-25, RELEASE (Rob via Sparring 25-11, letterlijk: "breng 5.10.0 maar uit 🙂 , mee eens ?"; geen beta).**
In-game: CHANGELOG_5100_1 t/m _7. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.10.0.md` (zonder de beta-zin: geen betas meer
sinds 4.14.0-beta2). Commits v5.9.1..55ba32a. Nieuwe bestanden (AltProfTip.lua, ForeverEnchantCheck.lua) → herstart.
Getest door Rob: Which weapon? (Druid), How you play-tabbladen, recept- en materiaal-tooltip, post naar de andere factie,
Gear check + armor kits, taunt-mouseover. NIET in het spel getest (offline wel): de gear-regel met het bank-vinkje,
"you can make this yourself", de spell/healing-vergelijking en de Warlock-stats.

- **Beide games:** andere characters in tooltips (recept, materiaal, gear met item level), bank-characters, Forever
  alleen eigen realm + andere factie apart.
- **Forever:** Which weapon? voor alle 9 classes (Fable-controle verwerkt), stats-zin met lead; How you play in
  tabbladen; Gear check enchants; gear-vergelijking met gedragen enchant, spell power, healing, scholen, mp5;
  Warlock-stats keuze (a); taunts op mouseover.
- **Fix:** toetsenblok-intro als het blok al staat.
- **Alleen voor ons (niet in de spelerstekst):** /mh howtotabs, /mh questhint check, /mh geartip, wachter-sectie wapenadvies.

## 5.9.1

📌 **2026-11-25, RELEASE (Rob via Sparring 25-11, letterlijk: "release 5.9.1"; geen beta).**
In-game: CHANGELOG_591_1 t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.9.1.md`. Commits v5.9.0..main (24 en 25 nov).
Wat Rob testte en wat niet: TESTLIJST 24 en 25 nov. NIET in het spel getest: de twee buff-fixes (hogere rank /
sterkere groepsbuff van een ander; offline 12/12 en 18/18) en het trainervenster met toetsen + vorm.

- **Midnight 12 × 4** (rol-naar-toets-tabel, 76 uitzonderingen + healer-regels, Ctrl-rij, 5/Shift+Spatie, uitlegblad).
- **Knop Layout** in het toetsenblok (oud ⇄ 12 × 4, undo + opnieuw neerzetten).
- **Trinket-plekken** tonen alleen een trinket met Use:, tooltip noemt de gedragen trinket.
- **Forever:** Ctrl+Shift+klik = Disenchant (Blizzard-tassen + Baganator); buff-knop op jezelf; geen "runs out soon" bij
  een hogere rank of sterkere groepsbuff van een ander (COVER_EQUIV gemeten in DB2); blokmacro-iconen volgen de vorm;
  herschrijven op SPELLS_CHANGED; trainervenster met toetsen van de gekozen indeling.
- **Fixes:** nlNL "Doe dit nu"; zelfde icoon-patroon in ForeverMacros en InterruptMacros ("MH+", Midnight; daar niet
  gezien, alleen afgeleid, dus niet in de spelerstekst).
- **Alleen voor ons (niet in de spelerstekst):** /mh disenchant (diagnose-regel), /mh buffs (reden), event-snapshot.

## 5.9.0

📌 **2026-11-24, RELEASE (Rob via Sparring 24-11, letterlijk: "release 5.9.0"; geen beta).** Na de checks Midnight-/reload
zonder rode fout en Forever Druid na 1b8a696.
In-game: CHANGELOG_590_1 t/m _8. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.9.0.md`. Commits v5.8.0..main (23 en 24 nov).
Wat Rob testte en wat niet: TESTLIJST 23 en 24 nov (groepsbord in een groep: later, op een hoger level).

- **Toetsenblok 12 × 4** (Forever, schakelaar, oud blok standaard): keys12 per class (onderzoek + tweede controle),
  Ctrl-balk met vaste items, uitlegblad "Why these keys?", één indeling per account met login-waarschuwing en Fix it now,
  oude toetsen losmaken, pet-commando's met eigen label, terugval bij lage levels, "Later" per toets + spell.
- **Extra toetsen**: 5 = Interact With Target, Shift+Spatie = snelste mount (ForeverKeyExtras + ForeverMountData uit DB2).
- **How you play** toont de toetsen van de gekozen indeling.
- **Do this now**: upgrades bovenaan (Wear it / Not this one), knop How you play, vrije tasplekken, voortgang class quest.
- **Groepsbord** (buffs + consumables), opent bij een ready check.
- **QuestieDB** live waar MH geen plek heeft; "or"-paren één rij; "inside"-gevers.
- **Fixes**: trainerpijl (cap = eigen level is geen bewijs), Warrior toets 3 zonder Mortal Strike, Priest-gids Chastise,
  popup-knoppen in de taal van de speler, wees-macro na harde uitval, gereserveerde toetsen bij Update, groepsbord-titel.
- **Alleen voor ons (niet in de spelerstekst):** /mh layer + stille layer-meting, /mh questiedb, /mh wear why, /mh block
  extras (diagnose), /mh readycheck.
- **Midnight:** voorbereiding 12.1.7 (patchkaart, Omnium Folio 7 stappen) werkt pas op een 12.1.7-client; niet in de
  spelerstekst.

## 5.8.0

📌 **2026-11-22, RELEASE (Rob via sparring, letterlijk: "crates zwijgen en go voor 5.8.0"; geen beta).** Waylaid Crates en
de mage Study-tip blijven uit de spelerstekst.
In-game: CHANGELOG_580_1 t/m _9. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.8.0.md`. Commits v5.7.0..main (21 en 22 nov).
Wat Rob testte en wat niet: TESTLIJST 21 en 22 nov.

- **Class quests:** kaartje, briefjes van level 1 (56 combinaties), `gate` op de Earth Totem-ketens, plekken van Zygor
  met HandyNotes: Class Trainers live (`LivePlace`).
- **Dungeons:** quests per dungeon (520 rijen, 471 id's, 32 dungeons/vleugels).
- **Beroepen:** herkomst van 1102 recepten (206 met pijl, 247 "Classic data") en 194 ingrediënten; bekende recepten per
  character gerepareerd (met kopie).
- **Talenten:** 15 richtingen over 9 classes; geen Talents-knop meer (taint).
- **Tassen:** bewaarlijst, bijna vol, reservetas, grijs zonder waarde.
- **Verder:** XP per uur; /mh rest gerepareerd; vensters in stijl A.
- **Midnight:** Platynator-pagina weg uit Addons, met profiel, link en plaatjes (Rob: *"platy die mag weg"*).
- **Alleen voor ons (niet in de spelerstekst):** /mh arrow ziet Zygor in Forever, /mh classquest noemt de bron van de
  plek, /mh skillup probe, /mh rest xp, /mh dungeons quests check, /mh talent.
- **Bronnen:** Polestar Recorder sessions (CC BY 4.0), AllTheThings (MIT), Spoken / Efficient Games (CC BY 4.0), Zygor
  (id's, plekken, volgorde), Wowhead Forever, DB2.

## 5.7.0

📌 **2026-11-21, RELEASE (Rob via sparring, letterlijk: "reload gedaan, tekst staat goed, go voor 5.7.0"; geen beta).**
Releaseplan Rob: *"De talententip in Do This Now en de MI Smart Buff. Als die gebouwd zijn, dan gaan we releasen."*
In-game: CHANGELOG_570_1 t/m _13. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.7.0.md`. Commits v5.6.0..HEAD (20 en 21 nov).
Getest door Rob: zie TESTLIJST 20 en 21 nov (o.a. Which city?, Skill up, Bags full + Destroy, charkey, erts/kruiden-gloed
rood bij te lage skill, Comprehend-melding weg, zoek-sprong, ondertitel).

- **Forever, overzicht:** layout D (tabs rechts, schakelaar terug), Which city?, alle herbergen, Hearthstone/teleports in
  de route, zeppelin-platform per meester, zoektreffer springt naar de schakelaar, ondertitel "for WoW Forever",
  Dungeons-routetekst niet meer onder de knoppen.
- **Forever, talenten en tanken:** volgend talentpunt in Do this now (`ForeverTalentNext.lua`, Paladin Ret + Prot),
  level-en-tank-plan Paladin/Warrior/Druid + "Talents: reset and Dual Spec" in How you play, Wolfsbane-tip, Dual Spec-tip,
  tankstats Paladin Stamina > Intellect.
- **Forever, verder:** Skill up (+ itemkleuren, eerst-maken), Bags full (Destroy, Pick up the loot, sell junk), Repair &
  sell, worn gear, Rested XP, questitems glinsteren, erts/kruiden (icoon + gloed), Smart Bless op muis/doelwit via
  EditMacro, Smart Buff (Mage/Priest/Druid), eigen instellingen per character (`ForeverCharKey.lua`), Comprehend-rangfix.
- **In de zip maar niet in de spelerstekst (nog niet door Rob getest):** Waylaid Crates, mage Study-tip.
- **Beide spellen:** buff-bedankje voor vreemden. **Midnight:** renown-regel in het alt-overzicht.
- **Alleen voor ons (niet in de spelerstekst):** `/mh talent`, `/mh smartbuff`, `/mh charkey`, `/mh renown`,
  `/mh crates test`, `/mh sparkle` (node-diagnose), `/mh donow check` (202/63644).

## 5.6.0

📌 **2026-11-19, RELEASE (Rob via sparring, letterlijk: "Go voor release."; geen beta).** Klaargezet op *"Ja, de
bouwchat mag alles klaarzetten."*; Midnight-check: *"Ik krijg geen fouten in WoW Midnight."* Later toegevoegd en mee:
het class-quest-venster, het Forever-kaartje in Midnight, "na elkaar" (toetsenblok/lijstje). In-game: CHANGELOG_560_1 t/m _7. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.6.0.md` (uit het concept `docs/CURSEFORGE_DRAFT_volgende.md` + alles van 18 nov nacht en 19 nov).
Commits v5.5.0..HEAD (18 en 19 nov). Getest door Rob: zie TESTLIJST 18 en 19 nov (o.a. trainer-pijl, Comprehension-rij,
Recipes-regel, rares, blauwe namen + goud, "You just learned", loot-tooltips, baasmodel, lange namen).

- **Forever, bazengids:** alle 28 dungeons (`ForeverDungeonGuide.lua`, naamplaatje-namen), 3D-model bij de muis, klein
  baaskaartje bij het targeten (`FDG_CARD_SW`), lange namen passen (`FitLabel`), loot-tooltips.
- **Forever, vinden:** zoekbalk (stap 1+2), Find → Travel, Rares (stap A+B, je eigen gebied eerst), inklapbare koppen;
  de trainer-pijl slaat trainers met een te korte lijst over (`cap`, `foreverTrainerCap`; startgebied = tot level 6).
- **Forever, tooltips:** spell-tooltips in Do this now, trainer-pagina, Coming up, class quests; items, gereedschap,
  wapens, verkopers; `S.LINK` lichtblauw.
- **Forever, verder:** "You just learned" (`ForeverRanks.lua`), rank-keuze vindbaar, class-quest-voorwaarden, wapenquests
  (warrior/warlock/shaman, Windshaper), wapenvergelijking met DPS (optie A) + richting-regel, buff "runs out soon",
  goud in Do this now, macro-chips/Copy/melding, Simple order "not learned yet", Comprehension-kaart, slimme zegen-knop,
  Cozy Sleeping Bag, disenchant, Open-box button, Reputation & currency, geld in munten, 3D-portret (standaard uit),
  standaard-aan-schakelaars weer uit te zetten.
- **Beide spellen:** "Used for" noemt de eerste twee recepten (`forever_reagents.py`, `ReagentUse.lua`).
- **Midnight:** tooltip op de reisknop (`TravelRoute.lua`); aura's van andere spelers weer "afwezig" leesbaar; twee
  standaard-aan-schakelaars weer uit te zetten.
- **Alleen voor ons (niet in de spelerstekst):** `/mh bosses check`, `/mh buffs time`, `/mh ranks watch`, `/mh repprobe`,
  `/mh camp`, `/mh disenchant`, `/mh trainer check` (short lists), `/mh usedfor`-diagnose, lint [29], FutureSpell-filter.

## 5.5.0

📌 **KLAARGEZET 17 nov 2026, wacht op Robs go (geen tag).** In-game: CHANGELOG_550_1 t/m _6. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.5.0.md`. Commits sinds v5.4.0 (16 nov avond t/m 17 nov). Alleen Forever; Midnight onveranderd
(Rob: *"Midnight zelf werkt helemaal goed."*). Het meeste NIET in het spel gezien (zie TESTLIJST 17 nov).

- **Forever, overzicht:** `/mh overview` (`ForeverOverview.lua`, stijlkit `ForeverStyle.lua`, fonts in `Media/Fonts/`,
  OFL) is de voordeur (`ns:ToggleMainEntry`: `/mh`, Alt+M, minimap, compartiment, snelbalk). Zeven tabs: Now (met
  trainer-pagina en This week) · Your class (How you play, Class quests, Camping) · Find · Professions · Dungeons &
  group · Keys & macros · Characters (Your characters, Legacy, This week). Tandwiel: Quiet helpers (19 schakelaars) ·
  Tools · All commands (zoekvak). Oude venster en Dock-knop weg in Forever; `/mh settings` → Blizzard-instellingen.
  Losse vensters in dezelfde stijl (`S.SkinWindow`/`S.SkinOnShow`). Oude ingangen landen op de juiste tab.
- **Forever, Find "In town":** bank, veilinghuis, brievenbus, herberg (`ForeverCitySpots.lua`, 116 plekken), neutrale
  AH's gemarkeerd (15% i.p.v. 5%).
- **Forever, verder:** class-quests voor alle 9 classes (`ForeverClassQuests.lua`); How you play per rol voor alle 9;
  tien handige macro's + hoogste bekende rang (`TopKnown`); Free key / Undo freed keys; kamperen stap 1
  (`FCAMP_SIT_FMT`); Legacy Points stap 1 (`FLEGACY_UNUSED_FMT`); zegen-tip in de tooltip (`ForeverBlessTip.lua`,
  standaard uit); opzij voor de Forever Leveling Guide (`SET_ARROWGUIDE_*`); Hall of Thanes voor Horde
  (`FDUNG_IN_ENEMY_FMT`).
- **Alleen voor ons (niet in de spelerstekst):** `/mh partytest`, `/mh macros keys` (meting) en
  `foreverMacroKeysProbe`, `/mh blesstip` (hook-diagnose) en `foreverBlessTipProbe`, `foreverFontProbe`,
  `foreverNameProbe`, `/mh camp` en `/mh legacy` (wat MH kan lezen), offline proeven (find_check, tr_check, fcq_check,
  htp_check), lint.

## 5.4.0

📌 **2026-11-16, RELEASE (Rob via Sparring 16-11, letterlijk: "go"; tag pas na zijn ok op de spelerstekst; geen beta).**
In-game: CHANGELOG_540_1 t/m _6. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.4.0.md`. Commits v5.3.0..56ab593.

- **Beide spellen:** vuurwerk bij level-up (`LevelUpFireworks.lua`, zonder geluid); "Camera further away"
  (`CameraZoom.lua`, oude waarde altijd onthouden); Self Cast Key-waarschuwing in ForeverMacros/RetailTopMacros
  (`ns.SelfCastMacroWarning`); speltermen per client (groepen 1-4, menu-namen, Mythic+).
- **Midnight:** "You are 90"-venster (`MaxLevelWelcome.lua`); 12.1.7-voorbereiding (Edit Mode-kopieën met versie,
  `_1217`-teksten, Aqir-artikel met maxInterface).
- **Forever:** beste stats per rol (`ns.ForeverStatDef`, tooltip + questhint dezelfde tabel); stenen/oils/poisons op de
  buffknop; nieuwe spell op geen balk; tooltipregels "nooit voor jouw class" en "nodig voor je quest"
  (`ForeverItemTips.lua`); dungeonlijst per zone + kaartje + geen-XP-waarschuwing; mouseover voor blessings/Brilliance;
  rank-zin met knopplek; Horde/Alliance-embleem; 63 nutteloze opties verborgen + pickup-schakelaar; Screens opgeschoond;
  vragenlijst-uitnodiging.
- **Fixes:** toetsenblok-knop vs Dock, doorschijnend gids-paneel.
- **Alleen voor ons (niet in de spelerstekst):** `/mh fireworks`, `/mh camera`, `/mh maxlevel`, `/mh donow check`
  (stats/nieuwe spells), `/mh buffs` (wapen-items), `/mh usedfor` (class/quest-regels), `/mh pickup` (laatste 10),
  lint [18] `_1217`.

## 5.3.0

📌 **2026-11-14, RELEASE (Rob, rechtstreeks in de bouwchat: "go en dan 5.3.0 , denk ook aan de site en evt
description"; geen beta).** Tag `v5.3.0`; twee bestanden (Retail + `-forever`). In-game: CHANGELOG_530_1 t/m _4.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_5.3.0.md`. Getest door Rob: nieuw Forever-character (Welcome → Yes → reload →
toetsenblok, filmpje 14 nov), bestaand Forever-character (schermpjes één keer, zelf gesloten; GEMETEN in SV), nieuw
Midnight-character (6 kaartjes, Show me, daarna weg; GEMETEN in SV), geen BugSack-fout na d6c0d31 (GEMETEN).

- **Beide spellen:** keuzevenster = enig venster bij de login (`NewChoices.lua`): Welcome-titel voor nieuwe
  characters, "New in this version" na een update; richting en bar layout als kaartjes in Forever
  (`ForeverDirection.lua`, `ForeverLayoutCarry.lua`); schermpjes-kaartjes (quick bar, Fast Mark, buff-icoon, minimap,
  Party targets / groepspaneel / Do this now) één keer; "gezien" pas als de speler het venster zelf sluit; dicht na
  kiezen; schuifbalk; klikwacht (`DialogPopup.lua`); terugzet-chatregel na Yes.
- **Fixes:** deDE Eisenschmiede in FWEAP_ROUTE_*, frFR "Ton bloc de touches", titels vrij van "Dock to window",
  Lua-fout bij de eerste opbouw van het venster (alleen op main geweest).
- **Alleen voor ons (niet in de spelerstekst):** `/mh new check` (reparaties, laatste 3 openingen), `newChoicesShowLog`,
  `foreverBarYesLog`, `/mh direction check`, `/mh mylayout check`.

## 5.2.0

📌 **2026-11-13, RELEASE (Rob via sparring: "je krijgt nu een go voor een release voor alles"; geen beta).** Tag
`v5.2.0`; twee bestanden (Retail + `-forever`). In-game: CHANGELOG_520_1 t/m _10. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.2.0.md`. Rob: *"ik heb tot nutoe alles bekeken"*; proef `Bindings_Camelot.xml` geslaagd (4 regels in
Forever, screenshot via sparring).

- **Forever:** Do this now (`ForeverDoNow.lua`, tandwiel voor de stand); richting kiezen + wat die nodig heeft
  (`ForeverDirection.lua`, groen + in `/mh weapons`); Your characters (`ForeverChars.lua`, tegel + toets); kaartje per
  beroep (`ForeverProfGuide.lua`); gereedschap vergeten → verkoper; oranje rand bij oude rank (`ForeverRanks.lua`);
  groepspaneel (`ForeverPartyPanel.lua`); eigen toetsenlijst (`Bindings_Camelot.xml`) + drankjes-toetsnamen; Paladin-
  macro's Hammer of Justice + Purify; Stormstrike-macro vanaf 25; Priest-tip Confounding Flash.
- **Beide spellen:** "Used for" in de tooltip; alle ontbrekende buffs; één Move-schakelaar (`MoveMode.lua`);
  keuzevenster na een update (`NewChoices.lua`); knoppen zo breed als hun tekst (lint [28]).
- **Midnight:** Party targets rechtsklik = interrupt zonder purge.
- **Alleen voor ons (niet in de spelerstekst):** `/mh partytest`, `dispelTryLog`/`dispelSelfLog`, `/mh prompt test`,
  lint [27] en [28], `/mh new check`, `/mh alts check`.

## 5.1.0

📌 **2026-11-11, RELEASE (Rob: "je krijgt een go om het live te zetten … Zowel voor forever als voor midnight"; geen
beta: "Beta mensen reageren nooit. Zeker niet in de forever versie").** Tag `v5.1.0`; twee bestanden (Retail +
`-forever`). In-game: CHANGELOG_510_1 t/m _12. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.1.0.md`. Door Rob in het spel
gezien: trainerpijl Aramis + geleerde plek, buff-zin (Forever, buiten gevecht), verkoopwaarschuwing (beide kanten),
`/mh selftest` (beide spellen schoon), reispijl Horde eerste stap. NIET in het spel gezien (sparring-chat adviseerde
eerst een testronde; Rob koos release): upgrade-melding bij oppakken, groene tooltipregel, buff-zin in Midnight/gevecht,
"(loading...)"-fix. Elk heeft een schakelaar.

- **Forever:** reispijl met boten/zeppelins/tram/portalen + geen-Hearthstone-waarschuwing; trainer/verkoper-plek leren
  (`ForeverSeenPlaces.lua`) + "You're there"; beroepstrainers (pijl + venster); wapentrainers (`/mh weapons`); "Where do I
  buy this?"; Handy macros; class-quest-spells + Judgement-seal-uitleg; groene tooltipregel (`/mh geartip`); This week in
  Forever; vishengel-waarschuwing; oude ranks op je balk.
- **Beide spellen:** upgrade-melding bij oppakken (`PickupUpgrade.lua`, `/mh pickup`); buff-zin (`MissingBuffSentence`);
  `/mh selftest` (`Selftest.lua` + gegenereerde `SelftestData.lua`); `/mh prompt` schaalbaar; vensterregel lint [25].
- **Midnight:** 20 speelkaarten, top 5 macro's per spec + Make-knop, clientnamen (C4) in 6 talen.
- **Fixes:** verkoopwaarschuwing op de koop-lijst, Greater Blessings, "(loading...)", `/mh travel` in Forever.

## 5.0.2

📌 **2026-11-08, RELEASE (Rob: "Ja, breng versie 5.0.2 maar uit. Overleg met de chat-site. Jullie krijgen overal akkoord
voor tot het er compleet op staat").** Tag `v5.0.2`; twee bestanden (Retail + `-forever`). In-game: CHANGELOG_502_1 t/m
_10. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.0.2.md`. Door Rob in het spel gezien: Train all, gereedschap-wacht, kruis
boven de trainer, buff-knop, tasmelding, mana-regel, kleurenkaart (Forever). Niet in het spel gezien: leven-regel,
versie-melding, toetsenblok-spelertoetsen, tip-kaart zonder MF, Forever-regel op de Midnight-startpagina.

- **Forever:** Train all (`ForeverTrainAll.lua`); totem-regel in het trainervenster; gereedschap-wacht
  (`ForeverToolGuard.lua`); kruis boven de trainer + pijl tot 5 yd + stopt bij `TRAINER_SHOW` + één plek per trainer
  (`OnePerTrainer`); buff-knop (`ForeverBuffs.lua` + `MissingBuff.lua` in de Camelot-TOC); tassen- en mana/leven-melding
  (`ForeverWarnings.lua`, mana/leven via kleurcurve omdat ze secret zijn); startpagina-lijstje bijgewerkt.
- **Beide spellen:** kleurenkaart MF Nameplates + tip-kaart zonder MF (`NameplateColors.lua`); versie-melding
  (`VersionNotice.lua`); toetsenblok noemt overgenomen spel-toetsen; `/mh trainer here` niet meer vertaald in 5 talen.
- **Midnight:** vaste regel over Forever onderaan de startpagina.

## 5.0.1

📌 **2026-11-07, RELEASE (Rob: "Ja, tag maar" + "Ja, push maar").** Tag `v5.0.1` (Retail-helft OK, Forever-stap faalde
op de toc-controle) + herstel-tag `v5.0.1-forever` op `0daad62` (Forever-bestand OK). Kleine Forever-ronde na 5.0.0;
voor Midnight verandert niets. Eerste tag met **twee bestanden** (`release.yml`: `-g retail` en `-g forever` → `…-forever.zip`), zodat
CurseForge de Forever-downloads apart telt. In-game: CHANGELOG_501_1 t/m _3. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_5.0.1.md`.

- **Forever, trainervenster:** spell-tooltip op elke spellregel (één font string per regel + hover-knop,
  `GameTooltip:SetSpellByID`); de dichtstbijzijnde trainer als draaiend 3D-model rechts (`PlayerModel:SetCreature`,
  npc-id uit MH-lijst / HandyNotes / `/mh trainer here`). Beide door Rob in het spel bevestigd ("mooi, beide werken").
- **Forever, toetsenblok:** "New for your key block" noemt de spell i.p.v. "macro" + grijze regel waarom het een macro is
  (`KEYBLOCK_NEW_MACRO_NOTE`, 6 talen, rank-woord = clientwoord). Niet in het spel getest.

## 5.0.0

📌 **2026-11-07, RELEASE (Rob: 5.0.0, meteen Release, "groots adverteren"; go: "Als alles klaar is, ook voor de site
chat, dan krijg je bij deze een go." + "Nee, tag maar").** Tag `v5.0.0` (annotated) op `817daf0`. GEMETEN in de
release-log (run 42373267211): "multi-version", game versions 12.1.7, 12.1.5, 12.1.0, 12.0.7, **1.60.1**; CurseForge,
Wago en GitHub "Success!". Eerste release die ook WoW Forever ondersteunt: `MidnightHelper_Camelot.toc` zit in git en in
de zip. In-game: CHANGELOG_500_0 t/m _9. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.0.0.md`. Niet door Rob in het spel
getest vóór de tag (zijn keuze); niet getest op een niet-Engelse Forever-client.

- **Forever:** eigen startscherm (trainer, geld, pijl, knoppen), "New at your trainer" (`ForeverTrainer.lua`, 1356 spells,
  218 trainers, HandyNotes tijdens het spelen), How you play voor 9 classes (`ForeverHowToPlay.lua` + per taal
  `Locales/ForeverHowToPlay_<code>.lua`), toetsenblok voor 9 classes, balken-vraag op nieuwe characters
  (`ForeverLayoutCarry.lua`), questbeloning-tip (`ForeverQuestHint.lua`), Tools-kaarten.
- **Midnight:** "What fits in 20 minutes?" (`TimePlan.lua`), TomTom 4.4.0 ArrowTargetChanged, pin alleen wissen als hij
  van ons is, toetsenblok stap 2 zet balken aan, Forever-kaart + eenmalige chatregel op retail.
- **Klein:** zoekveld noemt instellingen, QM-knoppen en stadspins in clientwoorden, Serpent's Bite 2, Epu/Nema,
  Vastplakken-knop.

## 4.15.0

📌 **2026-11-03, RELEASE (Rob: "Ja, go 4.15.0", en "je mag helemaal plaatsen").** Tag `v4.15.0`, direct als release (geen
beta; Rob testte alles zelf). In-game: CHANGELOG_4150_0 (beta-uitnodiging) t/m _7. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_4.15.0.md`. GEMETEN door Rob in het spel: zoekstappen 1-6, de zoekrondes van 3 nov (stadspins, top 4,
rest), "Show me" + situaties, Ctrl+klik, sectie-knop, key block-regel + instelling, keuze-zin in de boodschappenlijst,
AH-pin, rare-route ("ging helemaal goed"). NIET gezien: Szarith zelf (nooit gedood), de stadsnamen in de/fr/es/pt/it.

- **Zoekbalk** (`Modules/NavSearch.lua`): elke instelling, tikfouten, synoniemen per taal, pijltjes/Tab; stadspins
  (`ns.RouteSMCPin`), speelkaarten, world bosses, Showdowns, Trading Post, curios, Mount run, schatten zonder plek.
- **All settings** (`Modules/SettingsPage.lua`, `SettingsDefs.lua`): vergrootglas (PREVIEW), autoPreview, situaties,
  Ctrl+klik, "Back to recommended" per sectie, PARENT-dimmen, voetregel; `mh_keyBlockNewMode`.
- **Key block:** `/mh block why` toont de schakelaar en de wachtende spells.
- **Rares:** route houdt de rare vast, geen terugspringen bij een deur, Szarith als laatste met waarschuwing.
- **Klein:** RAIDSHOP_GEAR_TIP alleen bij een keuze (ook onder item-tooltips), AH-pin 51.35/75.81 (Zygor), "SMC" →
  clientnaam in 5 talen, Sporefall/Rotmire → bazenvenster.

## 4.14.0

📌 **2026-10-30, RELEASE (Rob: "we gaan voor een release" → "Ja, breng uit").** Tag `v4.14.0`, inhoud = beta1 + beta2 +
onderstaande. In-game: CHANGELOG_4140_0 (uitnodiging beta's) en _14 herschreven, _15 en _16 nieuw.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_4.14.0.md`, met bovenaan de beta-alinea en "You asked, we built it" (Robs boodschap
over delve-routes). GEMETEN door Rob: vensterplek, kamerkaartje blijft open, splitsvenster A gaat vanzelf open, tijden.
NIET gezien in het spel: vinkje per character, coach-knop op de goede baas, inhoud venster A, Delve Log na een echte
delve, AH-punten.

- **Vensters:** plek onthouden (`ns.RememberMidnightWindowPosition`); schakelaar per character (`mh_windowsPerChar`,
  standaard uit; `/mh windows perchar`). Hoofdvenster, bazenvenster en delve coach bewaren hun plek apart en blijven gedeeld.
- **Kamer-/baaskaartje:** blijft open bij "Open the Delve Coach"; de coach opent op de baas van het kaartje (`bossIndex`).

## 4.14.0 (beta2)

📌 **2026-10-29, BETA 2 (Rob: "Nu beta2").** Tag `v4.14.0-beta2`, TOC blijft 4.14.0. In-game: CHANGELOG_4140_13 (Delve
Log + melding) en _14 (reparaties sinds beta1), _1 bijgewerkt (splitsvenster). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.14.0.md`
(byte-identiek, GEMETEN sha1 b70490d9; 75 regels), met bovenaan "New in beta 2".
GEMETEN door Rob in het spel (29 okt, screenshots): venster "Labyrinth best times", het nieuwe Delve Log (vakjes,
kolommen, openklappen), `/mh scorecard test`-melding; BugSack leeg na een herstart. NIET gezien: venster na een echte
Labyrinth-run, melding na een echte delve, de kortere notities, de reparaties van 27 okt laat, alle nieuwe vertalingen.

- **Splitsvenster** (`Modules/LabyrinthSplitsWindow.lua`): A na de run, B = `/mh labsplits`; datum per record, lastRun.
- **Delve Log** (`Modules/DelveHistory.lua`): records per Tier (`lifetime.bestByTier`), nieuw tabblad; melding na een
  delve en per-Tier "fastest yet!" (`Modules/RunScorecard.lua`, schakelaar mh_delveRecordNotice).
- **Reparaties:** Tier uit het bordje (niet de gok bij binnenkomst) + `/mh labsplits move`; geen "0 new record(s)";
  scorekaart-delta als tijd.
- **Codex:** Labyrinth-kaart noemt de Great Vault-hotfix van 27 okt (9 taalversies).

## 4.14.0 (beta1)

📌 **2026-10-27, BETA (Rob: "we kunnen wel een beta nu doen toch ?" → "ja en go").** Tag `v4.14.0-beta1`. In-game:
CHANGELOG_4140_0..12 (enUS; 0 = beta-notitie; het oude blok "4.13.1" = CHANGELOG_4131_1..12, hernummerd, nieuwste
bovenaan). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.14.0.md` (byte-identiek, GEMETEN sha1).
GEMETEN door Rob in het spel: schouders rood + op de boodschappenlijst, knoppen-taal na /reload, Symbiotic Relationship
3600 s. NIET gezien: Labyrinth-splits, tabblad Solo, aantal in het koopscherm, wachtmelding tijdens kopen, de
Instellingen-knop, versleepbare melding, Hexmask 3/3 + platform, rare-route via de portal, Valeera-regel in /mh curios,
delve-verhalen (alleen in een Lua-proef gemeten), alle vertalingen (eigen werk).

- **Labyrinth-splits** (`Modules/LabyrinthSplits.lua`, `/mh labsplits`, schakelaar mh_labSplits).
- **Tabblad Solo** voor alle 7 healers (`Modules/HealerSoloGuide.lua`); Valeera-rol voor healers in `/mh curios`.
- **Boodschappenlijst/AH:** aantal in Blizzards koopscherm (SetPendingBuy + SelectBrowseResult-hook, schakelaar
  mh_ahPresetQty); niet zoeken zolang de BuyDialog open is (RAIDSHOP_WAIT_BUY); schouders zonder enchant = ontbreekt;
  tabs volgen de taal (OnShow); /shopping/-link.
- **Klein:** Hexmask 3/3 stil + platform 2648; korte meldingen versleepbaar; rare-route in de gekozen zone; delve-
  verhalen in elke clienttaal (DelveStoryData); clientnamen-rondes van 25-26 okt.

## 4.13.0

📌 **2026-10-25, RELEASE (Rob: "Go voor de 4.13.0 … Je mag doorgaan").** Geen beta (Rob testte zelf). In-game:
CHANGELOG_4130_1..4 (enUS). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.13.0.md` (byte-identiek, GEMETEN sha1).
CURSEFORGE_DESCRIPTION.md: zin over de stap-voor-stap-uitleg (Rob plakt die zelf). Inhoud:
- **"How do I buy this?"** (Modules/ShoppingGuide.lua): 9 stappen van veilinghuis tot spullen, zilver/goud (mh-research
  25 okt, wago 70575), enchant, gem, weapon oil; knop boven de boodschappenlijst en regel in het Gear check-paneel.
  GEZIEN Rob ("ziet er zeker goed uit"). NIET gemeten: het tier-icoontje achter enchants/gems in het AH.
- **Labyrinth:** clientnamen ronde 2 in alle 7 talen; de Hexmask-kamerhint matcht nu ook op C_Map.GetAreaInfo (niet-
  Engelse clients). Niet in het spel gezien.
- **Paladin Stay alive:** Blessing of Dawn-regel (GEMETEN Rob, Holy). **Klikken:** Nature's Swiftness-uitleg (Shaman),
  site-link opent #clicks. Klikken GEMETEN op Paladin, Priest, Shaman, Mistweaver (level 11); Preservation niet.

## 4.12.0

📌 **2026-10-24, RELEASE (Rob: "Toch wil ik naar de echte release gaan … we gaan nu naar een release"; geen beta, omdat
niemand de beta's test en Rob het op meerdere characters zelf testte).** In-game: CHANGELOG_4120_1..4 (enUS).
`RELEASE_NOTES.md` = `docs/CURSEFORGE_4.12.0.md`. CURSEFORGE_DESCRIPTION.md: zin over het tabblad Clicks (Rob plakt die
zelf). Inhoud:
- **Tabblad Klikken** voor alle 7 healers (Modules/ClickCast.lua): knop naar DandersFrames (GEMETEN Rob: aanzetten,
  klikken, Undo, opnieuw drukken, zonder DF) en naar Blizzards eigen Click Casting (GEMETEN Rob na de 3/12/48-reparatie).
  NIET gezien: Mistweaver, Preservation, Resto Shaman, rechter Shift-toets.
- **Labyrinth:** kortere route naar Kindo'jan na de eerste keer (GEMETEN Rob + Carola, tier 11); kamernamen en Den'zara
  in de baastip met clientnamen (wago 70575); ru Киндо'джан.
- **Codex Labyrinth:** conduit-buff alleen voor jou; gemiste Wah'du-weken inhalen (beide GEMETEN Rob).

## 4.11.2

📌 **2026-10-23, RELEASE (Rob: "Go voor 4.11.2, met het blok over de website.").** Tag `v4.11.2` op 0260858; run
39942914708 = success (CurseForge, Wago, GitHub). In-game: CHANGELOG_4112_0..4 (enUS;
_0 = het website-blok + beta-uitnodiging). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.11.2.md` (byte-identiek, GEMETEN met
een script). CURSEFORGE_DESCRIPTION.md: zin over de nieuwe "Your talents"-tab (Rob plakt die zelf). Inhoud:
- **Website-blok** (eis van Rob): "Your talents"-tab voor DPS/tanks/healers, feiten van de site-chat (alles live).
- **Venomstones-teller** in het karaktervenster + maxed-zin gerepareerd (GEMETEN Rob: teller, Hero-kandidaat, filter 974).
- **Labyrinth:** Kinduru-uitweg (niet gezien), ijsmuur alleen vuur (GEMETEN Rob).
- **Kaarten:** Crimson Tempest Shift+3, Fire Flamestrike 1254851 + CHOICE_TWINS, Affliction Shadow Bolt eerst, kleine
  fixes 1467/103/62; Forbearance 20 sec met Holy Reprieve (GEMETEN Rob).
- **Clientnamen** in 7 talen (gemeten op wago 70529). Niet in het spel gezien: de vertalingen, Crimson Tempest, Fire/
  Affliction-kaarten.

## 4.11.1

📌 **2026-10-22 (avond), RELEASE (Rob: "Go voor nu").** Patch na een dag testen. Tag `v4.11.1` op a562ba4; run
39850143193 = success (CurseForge, Wago, GitHub). In-game:
CHANGELOG_4111_0..4 (enUS). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.11.1.md`. CURSEFORGE_DESCRIPTION.md bijgewerkt voor
4.11 (Rob plakt die zelf). GEMETEN door Rob in het spel: Codex-gloed, enchant-venster + "Buy what's missing", scrollen,
Mastery groen, `/mh play` op de kaart, tabs passen, quiz één gat, Holy Armaments, Rite of Adjuration, knopteksten.
NIET gezien: clientnamen, Guardian Spirit/Atonement/Guardian-tekst, de drie eigen Stay-alive-zinnen.

## 4.11.0

📌 **2026-10-22, RELEASE (Rob: "Maak maar af en doe een 4.11 release... evt andere dingen kunnen in een .1 release").**
Tag `v4.11.0` op e622c04; run 39771120402 = success (CurseForge, Wago, GitHub). In-game: CHANGELOG_4110_0 (nu de gewone beta-uitnodiging) + _8.._11. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_4.11.0.md` (byte-identiek, GEMETEN). Sinds beta 2 erbij, NIET in het spel gezien tenzij genoemd:
- **Labyrinth:** touw-uitweg bij 0 levens, 1 sleutel per coffer (GEMETEN Rob), Gilded Stash telt het Labyrinth
  (GEMETEN Rob, 1/4).
- **Codex:** dichte achtergrond + gifts weer herkend (GEMETEN Rob), situatie aanklikken = gifts lichten op, souls-stuk.
- **Karaktervenster:** kleur per enchant-slot (GEMETEN Rob op Frost: werkt; gelijkspel-fix daarna), `Modules/EnchantIds.lua`.
- **How you play:** scrollen + vaste tabs (GEMETEN Rob), opnieuw opbouwen na schalen (GEMETEN Rob), controledatum;
  workflow `playcard-finish`: healer-kaarten + 71 onzekere punten beslist, 49 sleutels; eigen Stay-alive-zinnen
  (Demon Spikes, Deep Breath, Survival of the Fittest); Disc Power Infusion, Holy Apotheosis, Holy fight-alone.
- **Vensters tot 0,5**, enkelvoud "1 slot is maxed", clientnamen (Undercoin enz.).

## 4.11.0 (beta2)

📌 **2026-10-21 (avond), BETA 2 (Rob: "Ja, maak er 4.11.0-beta2 van, go voor de tag, en seint de site-chat.").** Tag
`v4.11.0-beta2`. In-game: CHANGELOG_4110_7 erbij. Release notes: sectie "New in beta 2: every play card checked".
NIET in het spel gezien: alles van de spec-audit (rondes 1 + 2), PLAYCARD_BUILD_NOTE, de Blijf-leven-wijzigingen.

- **Spec-audit** (workflows playcard-audit + playcard-rewrite): 35 specs, 2 routes + reconcile; 13 harde fouten
  (6774a52) en 110 herschreven regels + build-note + Blijf-leven/dispel-code (7506adc). Rapporten in de side-session-notes
  `playcard_audit\`.

## 4.11.0 (beta1)

📌 **2026-10-21, BETA (Rob: "Is het idee om er alvast een beta te releasen?" → "ja je krijgt de GO, vertel je het ook de
site chat").** Zodat Carola vanavond het Labyrinth-werk kan proberen. Tag `v4.11.0-beta1`. In-game: CHANGELOG_4110_0..6
(enUS). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.11.0.md` (begint met "This is a beta").
GEMETEN door Rob in het spel (21 okt): kamerkaart opent vanzelf, boekje op de markeerbalk, `/mh coach labyrinth`, de
Claws-regel in de coach, "Your keys" (venster, knoppen, More/Less, `/mh mykeys`), de echte toets licht op, zoekbalk op
één regel, News-knop/banner (20 okt), Flooded Chamber-ingang (20 okt). NIET gezien: Kindo'jan-venster vanzelf, de
solo-stand + "Also handy" + "Later", tellen standaard aan op een nieuw character, de Loa-conduits-tekst, de healer-
correcties, alle vertalingen (eigen werk).

- **Labyrinth:** kamerkaarten (21 taken, clientnamen), bazenkaarten + lijst (`/mh bosscard`), boekje op de markeerbalk,
  Kindo'jan-venster op "Enemy/Soul of the Labyrinth", Claws of the Empire, Mojo bij de rand maar niet bij hem, Loa-Spirit
  Conduits + hotfix 20 okt, Flooded Chamber-ingang in de kistroute.
- **Your keys** (`Modules/KeysHub.lua`, `/mh mykeys`), tellen standaard aan, klik op spell = echte toets licht op, Layout
  "More".
- **This Week:** solo-schakelaar bovenaan + sterkere solo-stand, "Also handy", "Later" ingeklapt, nieuwsbanner + News-knop,
  Vaeli.
- **Healers** 65/105/256/257/264: speluitleg + dispels via talent (IsPlayerSpell).
- **Klein:** `/mh coach <naam>`, zoekregels op één regel, clientnamen rondes 2-5.

## 4.10.2

📌 **2026-10-20, RELEASE (Rob: "Okay, 4.10.2 versie doen" — dictated as "fourth one, punt 2 versie doen" — and "Doe ze
alle drie maar").** Patch. Tag `v4.10.2` op 76e53e8; run 39386733253 = success (CurseForge, Wago, GitHub).
In-game: CHANGELOG_4102_0..4 (enUS). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.10.2.md`.
NIET in het spel gezien: alle teksten hieronder (Codex, tips, vertalingen) en de SimcExport-regel.

- **Fabled Kindo'jan** (64039): oranje regel in CODEX_LABYRINTH_BODY + DELVE_TIP_LABYRINTH_BOSS (8 talen + esMX, client-
  namen gemeten). Weghalen na 28 okt.
- **CODEX_CORRPOWER_BODY**: twee soorten gif, Valeera-claim weg, Mephitic neutraal, "Blizzard says 8".
- **Labyrinth-tips** uit `docs/labyrinth_run_2026-10-19/` (taaknamen, Drilling Charge, Grukk 4 s, Trollbunal, Den'zara,
  Shadow of Halazzi, Hexmasks in de baaskamer gezien).
- **CODEX_VOIDCORE_BODY**: tijdelijke regel over de "Current Season Maximum"-bug (Drahtz 15 okt). Weghalen na de fix.
- **SimcExport.lua:410**: `(node.currentRank or node.ranksPurchased)` (simc-addon 12.1.5-02).
- **Namen per client** (wago 12.1.5.70448): it Avventuriero; ru Защитник / Легенда; de Mythos; esMX Mito; de
  Codex-gaven "Gabe/Gaben", "Ätzender Kodex" (Corrosive Soul blijft Engels volgens CLAUDE.md).

## 4.10.1

📌 **2026-10-19, RELEASE (Rob: "Ja, maak er 4.10.1 van. Go voor de tag, en seint de site-chat.").** Patch, kleine
verbeteringen aan 4.10.0. Tag `v4.10.1` op 338065b; run 39321621172 = success (CurseForge, Wago, GitHub).
In-game: CHANGELOG_4101_0..3 (enUS). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.10.1.md`.
GEMETEN door Rob in het spel (19 okt): blauwe "Get these crests from"-regels; geleerde NPC-prijs (lastNPCRead: 10,
discounted); prijs vooraf = Blizzard (Cosmic Bell 2/6→6/6 = 40, Hex Loop 2/6→5/6 = 30, telkens 10 per stap); venster
past zich vanzelf aan na uitgeven; Mount run-mount zoeken ("Black Drake" werkt). NIET gezien: een gratis stap (regel uit
Blizzard Support/Wowhead), vertalingen (zelfgemaakt).

- **Mijn gear:** prijs per stap (`TRACK_ILVL` + `C_ItemUpgrade.GetHighWatermarkForItem` + "… of the Mist"), geleerde
  NPC-prijs wint; "Get these crests from" per soort; `lastNPCRead` voor diagnose; "1 step" enkelvoud (site-chat zag
  "1 steps" op Robs screenshot).
- **Zoeken:** Mount run-mounts (`ns.GetMountRunSearchIndex`, `ns.MH_ShowMountRunAt`).
- **Feiten:** `docs/GEARING_FACTS_2026-10-19.md` (20 per stap in DB2, Warband-helft gemeten).

## 4.10.0

📌 **2026-10-19, RELEASE (Rob: "maak er maar een complete release van, goed overleggen met de chat site") — gewone
release, géén beta**, op Robs uitdrukkelijke keuze. Tag `v4.10.0` (annotated) op dc7b2e1; run 39289138251 = success
(CurseForge en Wago "Success!", GitHub Release bestaat). Minor, want nieuw gedrag. `RELEASE_NOTES.md` =
`docs/CURSEFORGE_4.10.0.md`, beta-alinea bovenaan. In-game: CHANGELOG_4100_0..7 (enUS).
GEMETEN door Rob in het spel (19 okt): `/mh gear` opent zonder fouten (ilvl 285, 4 soorten, slots, groene "can do now"),
Codex-kaart staat in Start Here (na verplaatsing). NIET getest: Codex-advieskaartje na de "have"-reparatie,
Hexmask-hint en `/mh hexmask`, kistroute Flooded Chamber + skip-stop, kamerbaas-knop "Rooms/Boss bovenaan", Valeera
poison-regel, "1 empty socket", vertalingen (zelfgemaakt).

- **Gear voor beginners:** `Modules/GearLadder.lua` (`/mh gear`, zijpaneel-regel) en Codex-kaart `gear_baby_steps`;
  feiten in `docs/GEARING_FACTS_2026-10-19.md`.
- **Corrosive Codex:** `Modules/CodexAdvicePanel.lua` (PlayerChoice 1076, knoppen 13–24), `/mh gifts`, schakelaar.
- **Labyrinth:** `Modules/LabyrinthHexmask.lua`, Flooded Chamber achteraan + uitleg, Kindo'jan ~90 s-timer, kamerbaas-knop
  (`final`), skip-lus weg. Analyse van Robs opgenomen run: `docs/labyrinth_run_2026-10-19/`.
- **Klein:** Valeera-poison "Guides:"-regel, enkelvoud socket/enchant, it/de-spelnamen.

## 4.9.0

📌 **2026-10-19, RELEASE (Rob: "ja we gaan een release doen nu"; go: "Go voor de tag v4.9.0.").** Tag `v4.9.0`
(annotated) op 7e2b6f6; GitHub Actions run 39206835868 "Release to CurseForge, Wago and GitHub" = success, in het log
"Success!" voor CurseForge (12.1.7/12.1.5/12.1.0/12.0.7) en Wago (12.1.5/12.1.0/12.0.7; "No Wago game version match for
12.1.7" = PTR, normaal) en "GitHub Release v4.9.0 exists". Site-chat geseind (in de wachtrij, chat was offline). Minor, want nieuw gedrag
(zoekbalk-plekken en -deuren, routezoeker, vluchtmeester-schakelaar). `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.9.0.md`,
beta-alinea bovenaan. In-game: CHANGELOG_490_0..8 (enUS).
GEMETEN door Rob in het spel (17-19 okt): plekken zoeken (Dalaran, twee hops), deuren zoeken (laby, maisara, voidspire),
pijl naar de Labyrinth-ingang, 41 Mislaid-plekken + klik, vluchtmeester loslaten (log, incl. rare-omweg) + schakelaar,
ritual site op nummer (/run 2437 8614 + Void & Rituals "Broken Throne"), curio-sterren op rang 5 + paneel, Delve Log 2 runs
(9 + 8 kamers), routezoeker Algeth'ar/Hyjal/Valdrakken→Midnight, geen FPS-daling, `/mh plan` Pit of Saron (na reparatie),
Codex-kaarten. NIET getest: Kindo'jan-tip en Sha'Kuro-stun tegen het gevecht, deur-plekken ter plaatse, Delve Log bij een
nieuwe run, benedenverdieping, klik op een deur-zoekregel, vluchtmeester eerst aanvliegen (150 yd-marge), weekly-gevers
na de GUID-wijziging, vertalingen (zelfgemaakt).

- **Zoekbalk:** "take me there" voor plekken (portaalbestemmingen) en voor elke delve-, dungeon- en raid-ingang.
- **Reizen:** routezoeker (`Modules/Travel/TravelGraph.lua`, patch van de cloud-chat + cache en Midnight-vluchtmeesters
  van de bouwchat) voor doelen buiten Midnight; `/mh plan` met schatting en naar het einddoel van een lopende route;
  vluchtmeester loslaten als je erlangs vliegt; instelling "Routes without flight masters"; pijl naar een plek binnen de
  Labyrinth begint bij de ingang.
- **Curios:** ster per curio (alle rangen), Utility per situatie (Dreamcatcher / Dundun's Favor), notities bij Viperwind
  Idol en Dusty Loa Totem, "Guides:"-regels.
- **Labyrinth:** Kindo'jan-tip herschreven (70%, opstelling, Valeera-melding), Sha'Kuro-stun, Delve Log één run per
  Labyrinth-run (+ eenmalige samenvoeging), 41 Mislaid-plekken, Locked Door (5 plekken).
- **Codex:** rang 5-curios, Corrosive Codex (tweede vak, Kindo'jan-duo, wat telt als Poisoned).
- **12.1.7 / taal:** ritual site via areaPoiID (8614/8615), GUID-patronen ruim (ResetRoutine, DelveChestData,
  EncounterCapture, SpotLog).

## 4.8.0

📌 **2026-10-16, RELEASE (Rob: "ik kom eigenlijk niks breaking tegen en denk dat we zoveel stappen hebben gemaakt dat we
een release kunnen doen"; go: "De 3D-animatie in de Mount run werkt na /reload. Go voor de tag v4.8.0.") — gewone
release, géén beta.** Tag `v4.8.0` op c3cc0f5; GitHub Actions run 38941390649 "Release to CurseForge, Wago and
GitHub" = success, in het log "Success!" voor CurseForge (12.1.7/12.1.5/12.1.0/12.0.7), Wago en GitHub.
⚠️ Wijkt af van "beta eerst": bewuste keuze van Rob, omdat de ~500 release-downloaders eerder iets
melden dan de 11 beta-testers. Vóór de tag nog: Mount run-tegel in de Tools-kamer, TomTom-doodpunt bij de bron
(MH_TomTomClearAll), clientnamen in alle packs (tabellen in docs/CLIENT_NAMES_*), baasnamen + weekcontrole via de
Dungeon Journal (docs/MOUNTRUN_ENCOUNTER_IDS_2026-10-16.md), hover met 3D-model in de Mount run.
`RELEASE_NOTES.md` = `docs/CURSEFORGE_4.8.0.md`, beta-alinea bovenaan. In-game: CHANGELOG_480_0..8.
GEMETEN door Rob op live (16 okt): Mount run naar Throne of Thunder (questportaal, boot), Hyjal/Nerub-ar, Silvermoon-
portalen (Horde 52.24/65.28, Alliance 52.71/64.61, deur 53.30/66.24), mage-teleports, Coiled Isle deur + orb, delve-
kistenroute via de route runner, rare-route wacht op de kill, Find Nearest, /mh clear, Dalaran-popup; 12.1.7-PTR laadt
zonder fouten, Mount run-tegel in Tools, 3D-hover, baasnamen uit de Journal (Engelse client), TomTom-vangnet op Coiled
Isle. NIET getest: weekcontrole/baasnamen op een niet-Engelse client, de oorzaak-fix in MH_TomTomClearAll,
"HS on Cooldown!" in de popup zonder hearthstone, test 3 (rare-omweg), vertalingen (zelfgemaakt).

- **Nieuw: Mount run** (`/mh mountrun`, tegel in Tools, knop bovenaan Mounts): 40+ oude raids/dungeons, lockouts deze
  week, tabbladen per blok (per character onthouden), stap-voor-stap-pijl (portalen, boten, zeppelins, trams,
  unlock-quest), hearthstone-knop (secure), boarding-watcher.
- **Reizen:** centrale module `Modules/Travel/` (TravelGeo, TravelData, TravelPlanner, TravelRoute): één weg naar huis
  voor elke route en de popup (hearthstone, 19 hearth-toys, mage-teleports 3567/3561/1259190), één route runner voor de
  zes beheerde routes, `/mh travel`-controle.
- **Routes:** Coiled Isle-deur vóór de orb, TomTom houdt de pijl, geen overname na TomTom's aankomst, rares nooit
  wisselen midden in een gevecht.
- **Data:** Hexed Vilefeather Eagle, Codex-kaart verborgen schatten, Keystone Myth zes dungeons, Labyrinth 44 kisten,
  HandyNotes 158/159 (Serrasa, Pterrock, Szarith, Mislaid Treasures).
- **12.1.7:** Interface 120107, Vyranoth-tekst. Taalpakketten: alleen de clienttaal wordt opgebouwd.

## 4.7.7

📌 **2026-10-15, RELEASE (Rob: "ik vind het toch een release waard" — gewone release i.p.v. beta2), tag `v4.7.7` (60b544c)
na akkoord site-chat; GitHub Actions run 38714502388 "Release to CurseForge, Wago and GitHub" = success.** `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.7.7.md` (byte-gelijk,
3418 bytes), beta-alinea bovenaan. In-game: CHANGELOG_477_0 (intro) + 477_8..13 nieuw; 477_2 zonder "20 chests".
⚠️ Wijkt af van "beta eerst" — bewuste keuze van Rob. GEMETEN door Rob op 15 okt: lampje, kamerbaas-knop (Grukk, Cynthra,
Sha'Kuro via encounter id), achlist-groepen, 20/20 kist-quests, zegels (Akil'zon open bij zijn rang), "The Catacombs".
NIET in het spel getest: Chests-overslaan-klik, kamer-route na de "The"-fix, Swarmer-reputatiebalk, consumables-fix,
vertalingen (zelfgemaakt).

- **Labyrinth:** kistenroute 39 kisten (zegels per Journey-rang, kamer-eerst, overslaan), quest-ID's 98603/98635/98636,
  coach-tips uit Robs combat log (Grukk, Cynthra, Sha'Kuro, ritualisten, Kindo'jan-tijdschema), The Wandering,
  levens op = toch schatkamer.
- **Nieuw:** combat log-lampje (CombatLogLamp.lua, `/mh combatlog`, setting).
- **12.1.5:** 5 mount-rijen (Swarmer via friendship 2838), Promise of Tomorrow, achlist-groepen, J'imothy, Aqir-beloningen.
- **Codex:** Journey-kaart (kistpunten, Falco Strikes 280563), Wah'du-verkoper.
- **Fix:** consumables-bord bouwt geen secure knoppen meer in combat.
- **Tool:** `tools/combatlog_guide.py` (log → per gevecht vijand-spells, schade, doden).

📌 **2026-10-14 avond, BETA 1 (Rob: "je krijgt een go voor de beta-release"), tag `v4.7.7-beta1` (d8fa274) na akkoord
site-chat; CF/Wago/GitHub "Success!" (run 38628192804).**
`RELEASE_NOTES.md` = `docs/CURSEFORGE_4.7.7.md` (byte-gelijk, kop "beta 1"). In-game changelog CHANGELOG_477_1..7.
GEMETEN door Rob op EU-live 14 okt: kamerbaas-knop verscheen (Sha'Kuro, via encounter-naam), delve-lijst 8+8, Journey-
regel 1900/2100, Dispel-toets (Soothe), Kith'ix Route + Map, routelabels, Windcaller → Underbelly-doorgang, Kith'ix-
coach opende vanzelf in LFR, fluisteren, party-targets-streepjes weg. NIET getest: coach opent op de juiste kamerbaas
(fix bc0be8f/6d9f459), encounter-id-match op een niet-Engelse client, deur-hand-off in de gang, Windcaller-hop naar The
Venomous Abyss, FastMark-fixes, questdiff bij een kist, de nieuwe Codex-teksten in andere talen (zelf vertaald).

- **Labyrinth:** kamerbaas-knop (B) + instelling (C), encounter-id's (12/12, DB2 = DBM), aanvallen per kamerbaas
  (wago 70391), Jo'din/Taltrois, 20 kisten, 3 launch-day-regels.
- **Labyrinth Journey** (faction 2836): rang op de Delves-pagina + Codex-kaart (9 rangen, Favors, Battle Arts),
  Warband-breed (GEMETEN); **Wah'du** (264886) weekly Myth-questlijn + pijl (2647 44.36/79.57, GEMETEN).
- **Kith'ix:** bij de raids van nu (pageSeason), entrance 2613 73.29/8.03 (GEMETEN), journalInstanceID 1324 (GEMETEN),
  trash-tips; "not yet seen" weg.
- **Routes:** opnieuw plannen op elke nieuwe kaart, deur-hand-off, Windcaller-optie op de pijl, Windcaller-hop binnen de
  Vaults, stapnamen via ns.TravelStepName (geen PLAN_STEP_DOOR meer).
- **Codex:** Voidcore-grens per weekreset (GEMETEN), Keystone Myth 3600 live, conduits vanaf rang 6.
- **Fixes:** Dispel-tab-toetsen, delve-lijst 8+8, PartyTargets-scheidingslijn, FastMark (secret boolean + slepen in combat),
  questdiff ook bij loot.

## 4.7.6

📌 **2026-10-13 avond, RELEASE KLAARGEZET (Rob: "we gaan voor de echte release" — 11 betatesters, geen meldingen).**
NOG NIET GETAGD: wacht op Robs go. `RELEASE_NOTES.md` = `docs/CURSEFORGE_4.7.6.md` (byte-gelijk), met de beta-alinea
bovenaan (vaste regel bij een gewone release). In-game changelog: CHANGELOG_476_0 = release-intro, 476_28..35 nieuw.
⚠️ Wijkt af van de regel "grotere wijzigingen eerst als beta" — bewuste keuze van Rob. NIET in het spel getest: het
Labyrinth-bossvak (17 bazen, NPC-ids uit Zygor), de coach-teksten in andere talen (zelf vertaald), de C_Item-plekken.

- **12.1.5-API:** `C_Item.GetItemGem` / `GetItemQualityColor` / `IsUsableItem` eerst (GearEnchantCheck, GearExport,
  PlayCardWindow, DelveItemsPopup); oude globals GEMETEN weg op 12.1.5.70340.
- **Labyrinth of Kindo'jan:** delve-lijst + route (9035, 2395 62.90/72.00), Codex "De eerste keer", Delve Coach (alle
  opdrachten, Kindo'jan), bossvak met 17 bazen (target-detectie, noStory/noFinalBossPrompt), 3 kisten (2 met quest-ID).
- **Boss-tactiek fluisteren**, **Nek'zali → 1295397**, **Leveling (10-90)**, **mana potion**, **doodskaart-tip per soort
  dood**, **spell-presses**, **toetsenblok vs "Place it"**, **clientwoorden** (items/plaatsen/instances/achievements/spells),
  **website-links**, **smal-venster-fixes**, **Combat Safety** (kop past; secret-fout in combat), **vliegroute alleen als
  korter**, **geen Darkway in de Labyrinth**.

📌 **2026-10-11 avond, BETA 3 (Rob: "Go"), tag `v4.7.6-beta3` na akkoord site-chat.** Notitie `docs/CURSEFORGE_4.7.6.md`
= `RELEASE_NOTES.md` (kop "beta 3"). GEMETEN door Rob: Frost Mage + Elemental Shaman waarom-regels en quiz. NIET in het
spel getest: de andere 38 kaarten (offline 40/40 OK), ruRU en esMX (geen client), NavSearch-ULower (offline OK),
vertalingen (zelfgemaakt, geen moedertaalspreker).

- **Waarom-regels + "Goed om te weten" + quiz voor alle 40 specs** (PlayCards.lua, PlayCardWindow.lua); 39 kaarten
  gecontroleerd voor 12.1.5 (`why.interface` 120105), Devourer blijft 120100 tot HERO1 nagekeken is.
- **ruRU-pack** (Locales/ruRU.lua, 5193 keys, woordenlijst uit Blizzard-data) + taalmenu/`/mh lang ru`.
- **esMX-laag** (Locales/esMX.lua, 510 regels) + esES opgeschoond (coger/vosotros/usted, 198 regels).
- **Clientwoorden** in de/fr/es/pt/it: Delve, Bountiful, Delver's Call, gem-namen.
- **NavSearch**: ULower (Latin-1 + Cyrillisch), trefwoord "delves".
- **Death card** 20 s + schuif 5-60 s, "killed instantly"; **key block** onder level 10 = eerste spec van de klasse.
- **Tekstfouten** (7, GEMETEN): Evoker mail, catch-up, Crafting Details, /say-test, Eversong Diamond, loot-menu,
  `/mh lang`; DelveTips es/pt naar seizoen 2; DelveBossShowcase kent de lokale Delver's Call-questnaam.

📌 **2026-10-10 avond, BETA 2 (Rob: "go beta2"), tag `v4.7.6-beta2` na akkoord site-chat.** Notitie opnieuw
`docs/CURSEFORGE_4.7.6.md` = `RELEASE_NOTES.md` (kop "beta 2"). GEMETEN door Rob: vriendenmarkering via Battle.net
(Dobby kreeg het rondje), export-velden 16-20 + level (Earthshammy/Theexodus/Warlockie), Trading Post-checks, Felguard,
geen schild meer voor de Warlock, C_DeathRecap leesbaar buiten een instance, regio 3 = eu. NIET getest: Death Recap-les
in een dungeon/delve, spec-audit-reparaties (DB2, niet in het spel), Frost Mage-quiz, weeklijst-quest-ids (Wowhead),
beroepen-tab/"nog dicht", vertalingen (zelfgemaakt).

- **Death Recap-les** (Retrospective.lua): `C_DeathRecap` → meeste schade + bron + aantal + laatste klap + tip; val;
  terugval op het oude kaartje; `OpenDeathRecapUI()` eerst.
- **Vriendenmarkering** (FriendMarks.lua + FastMark.lua): eigen icoon via MH, Battle.net-koppeling (nu ook op
  charactername), raid zonder lead/assist = grijs + uitleg.
- **Spec-audit** (docs/SPEC_AUDIT_2026-10-10/): ~25 WRONG-punten (Felguard/stance/gif, nieuwe spell-ids, dode macro's,
  interrupts Devourer/Holy, Beacon of Virtue, Greater Purge, Flametongue off-hand, Avenging Crusader-toets).
- **Weeklijst** (docs/WEEKLY_CHECK_2026-10-10.md): Orin, Abdumati, Vereesa-tekst, Ritual Sites via Liadrin, Halduron-pool,
  3 Special Assignments.
- **Frost Mage waarom + quiz** (PlayCards.lua, PlayCardWindow.lua; branch ccr-68f9c8bf gereviewd en samengevoegd).
- **Export** (GearExport.lua): realm/region/level, velden 12 "a" .. 20, tas-filter (klasse, rode eis).
- **Trading Post** transmog/toy/set/appearance; **beroepen** tab + "nog dicht" + duidelijke advies-tekst;
  **healers** Celestial Conduit, Tip the Scales, GetTopRaidCooldown; **VaultAdvisor** set-id (16e return).

📌 **2026-10-10, als BETA (Rob: "go beta, na overleg met de site chat"), tag `v4.7.6-beta1` na akkoord site-chat.**
Notitie `docs/CURSEFORGE_4.7.6.md` = `RELEASE_NOTES.md`. Rob testte 10 okt: presses-venster (Hunter, Priest, Warlock
leeg), ruilen + terugdraaien (1 en alles), heals/interrupts eruit, `/mh playkeys` "Blizzard 24, Bartender4 0, ElvUI 0",
tank/healer markeren (ook follower dungeon), Midnight-achievement 42045 true. NIET getest: 0x-ruilplekken, Bartender/
ElvUI met die addons (alleen code gelezen), toetsenblok "Alle personages" in het spel, de 5 instellingen, het nieuwe
schild-icoon, SimC ras 95/96 (geen personage), de vertalingen (zelfgemaakt, mh-writer).

- **`/mh presses`-venster** (KeyPresses.lua): rijen + ruil-tips met knop "Ruil" (DoSwap: zelfde ruil als BarEightKeys,
  daarna teruggelezen), stapel `bucket.swaps` (max 20) met terugdraaien 1 / alles; `KeepEasy` (interrupt, heal_*,
  survival) nooit in een ruil; `NeverPressed` (0x-spells als ruilplek vanaf 5 gevechten, `ns.LiveKeysAll`);
  `PRESSES_NONE_ON`; knoppen groeien mee.
- **LiveKeys:** `LabSlots` leest LibActionButton-knoppen (Bartender4, ElvUI-fork) via GetBindingAction + `_state_action`;
  `/mh playkeys` toont bronnen.
- **SimcExport:** race 95/96 → skyborne_alliance/horde (SimC 12.1.0-alpha-06).
- **KeyBlock:** `ns.db.keyBlockCodes` + "Alle personages" (`ShowShareCopyDialog` kreeg `opts.extra` + `opts.hintText`).
- **FastMark:** tank/healer-knop (`/tm [@unit] 6/4` uit UnitGroupRolesAssigned, buiten combat bijgewerkt).
- **SettingsDefs:** toasts, bounty-toast, openables-geluid, delve-popup auto, muisknoppen 0-6.
- **Codex MIDSTART:** quest kwijt + skip vraagt achievement 42045.
- **tools/build_site.py:** minInterface-artikelen pas vanaf de patchdatum (PATCH_LIVE), alleen de tabel-body.

## 4.7.5

📌 **2026-10-09 (avond), als RELEASE (Rob: "ga maar voor een release, presses komt later wel in een beta" → presses
gaat mee, alleen Bartender/ElvUI later in een beta), tag `v4.7.5` wacht op Robs tweede go.** Rob koos release
i.p.v. de beta-eerst-regel van 5 okt. Rob testte die avond op retail: veilinghuis-knop (zichtbaar, klik, uitzetten;
getal na aankoop — 3 reparaties), `/mh presses` (BM Hunter; Auto Shot telde mee → gerepareerd, hertest OK),
healer-cd's (Resto Druid, Holy Priest, Holy Paladin), Barkskin "(1 min)", Earth Elemental met Primordial Bond,
schakelaars in Geavanceerd, Kith'ix onzichtbaar op live, Academy-stappenlijst (liep over elkaar → gerepareerd,
hertest OK). NIET getest: schat-stappen (Gift al gedaan; Brine-Crusted te ver), Discovery-regel in het spel, Beroep-
telling na de naam-reparatie, alles op de PTR (12.1.5 build 70077 start niet: ERROR #8, Blizzard-bug), de vertalingen
(zelfgemaakt, Discovery-regels door mh-writer).

- **Heal-tags:** `instant` / `fast` (= Short cast) / `filler`; Holy Word: Serenity (2050); WoG onder Holy Shock.
- **Blijf leven:** SURVIVAL_STEP_BIG zonder immuniteitszin; `survivalWhen` (Guardian Spirit, Cold Snap);
  Forbearance-noten op BoP Holy/Ret + Spellwarding.
- **Academy:** HEALTOOLKIT_DEF_DESC_IMMUNE alleen bij `d.immune`; TRIAGE noemt [Instant]/[Short cast]; nlNL "spell";
  RenderStepPlan hangt checkbox-tekst TOPLEFT (liep over elkaar).
- **12.1.5:** Codex Keystone Myth (minInterface 120105); Aqir 1× in upcoming (POI + eindtijd); Labyrinth "Headhunters
  appear".
- **frFR:** Blijf leven helemaal "tu".
- **`/mh presses`** (KeyPresses.lua, opt-in, `ns.db.keyPresses`): eigen casts tellen, top 8 met echte toets + bereik +
  ruil-tips; balk 8 = duim alleen met `padKeyHome`; Auto Shot (75) / Auto Attack (6603) tellen niet.
  Bartender/ElvUI: onderzocht (`docs/BAR_ADDONS_LIVEKEYS_2026-10-09.md`), komt in een latere beta.
- **Healer-cd's:** + Avenging Crusader, Innervate, Restoral, Zephyr; − Holy Word: Salvation.
- **Schat-stappen:** Gift of the Cycle 93146/93145/93130 + items, Brine-Crusted 96001 + item 271815, `orderedPrereqs`.
- **This Week** vertaald in TOUR_HOME_* en ACCOUNT_WEEKLY_SCOPE_NOTE (de/fr/es/pt/it).
- **Kith'ix:** `raid_kithix` in RaidCoachData (minInterface 120105, noteKey RAID_KITHIX_NOTE, geen journalInstanceID/
  ingang tot `/mh ej save`); tips 7 talen; 1303257/1304046/1304040 zonder link (DBM kent ze alleen als aura).
- **Veilinghuis-knop** (AuctionShopButton.lua, mh_ahShopButton in Venster): telt RaidShopMissingCount +
  CraftShopToBuyCount (alleen rode "Koop": niet Pluk/Maak/Handelaar, zonder itemnaam nodig); telt opnieuw bij aankoop
  (`ns.RefreshAhShopButton` uit NoteOnWay); tooltip "Raid: X · Beroep: Y"; probe `ns.db.ahShopProbe`.
- **Discovery-recepten** (CraftShoppingList.lua `DISCOVERY_HOW`): algemene regel + Flask of the Magisters (1230876);
  feiten uit 12.0.x-bronnen.
- **Schakelaars:** mh_sbaForce, mh_mouseOverflow (Geavanceerd). **Barkskin** Resto 60 s; **Earth Elemental**
  `survivalRequires = 1279819`.

## 4.7.4

📌 **2026-10-07 (avond), als RELEASE (Rob: "go"), tag `v4.7.4` wacht op Robs tweede go.** ~73 commits na beta 2. Rob
testte die avond live: Hearthstone-knop (Grudge Pit, Collegiate Calamity, Coiled Isle), Shift+scroll (alle vensters),
"+N op alts", kwaliteitsregel zilver/goud, raid-herinnering, keypad-commando's, Academy als Prot Paladin (AoE, één hamer,
klein/groot), Venomfall 1×, consumables-bord sluit, Infusion of Light. NIET getest: Brewmaster Shift+2 (geen Monk),
Aqir-naam op de PTR, de vertalingen (zelfgemaakt). Notitie opent met de beta-alinea (regel van 6 okt).

- **Role Academy** (`/mh academy`): stappenplan, taunt/interrupt/stun/AoE met eigen toets, klein/groot, 6 rondes met
  mh-research + mh-writer, herlezing 6: tank 10/10, heal 9/10 (daarna nog de laatste heal-punten).
- **Boodschappen:** "+N op alts", kwaliteit zilver/goud (variant b), Raid | Beroep-tabs, Alles naar Auctionator.
- **Reizen:** Hearthstone → Silvermoon → portaal; "in Silvermoon" = de stad (was: heel Quel'Thalas).
- **Raid-herinnering**, **keypad-commando's**, **Shift+scroll op elk venster** (`SCALABLE_WINDOWS`).
- **Fixes:** consumables-bord klik-knoppen sluiten mee; Venomfall Deeps `pinOnly`; HotR 53595; Sentinel klein;
  Brewmaster `noBindKeyFor`; Eternal Flame op kaart 65; esMX laadt esES; "Great Vault Advisor" overal; Labyrinth tier 9-11.
- **12.1.5:** 4 Codex-kaartjes met `minInterface` (verschijnen op patchdag).

📌 **2026-10-06 (avond), beta 2 (Rob: "go voor de beta"), tag `v4.7.4-beta2`.** Erbij sinds beta 1: healers "Zo vecht je
alleen" (`HealerSolo.lua`, speelkaart + rode rand op het blok; Rob gezien op Resto Druid en Resto Shaman); recept-tooltip
"wie kent dit al" (`CraftShopRecipeItems.lua`, 314 items uit DB2; NIET getest); Moxie alle 11 beroepen door de client
benoemd (Config.lua) → Professions-tab (Rob gezien: 25 / 460) en onder elk beroep in de Account snapshot (Rob: "vallen
direct op"); Academy-Moxie-tekst; vertaalronde 3. Notitie kreeg "New in beta 2".

📌 **2026-10-06, klaargezet als beta (Rob: "Ga je gang"), tag `v4.7.4-beta1` wacht op Robs go.** Notitie in
`docs/CURSEFORGE_4.7.4.md` (identiek aan `RELEASE_NOTES.md`). Rob getest 6 okt: paneel + toevoegen, Auctionator-lijst,
rode bron-regel, groene farm-regels, "+ Make" van begin tot eind, "Pick N", live bijwerken. NIET getest: aftellen bij
craften, Wijs de weg (trainer, handelaar, 39 plekken), de regeltjes van de tweede onderzoeksronde, de vertalingen,
Holy Paladin blok D.

- **Boodschappen voor je beroep** (`/mh craftshop`, Cisca's wens): paneel naast het beroepsvenster, "hoe vaak", eigen
  venster per personage, heb/nodig over alle rangen, bank/post, AH-klik, Auctionator-lijst "MH craft - <naam>".
- **v2:** recept-bron (GetRecipeSourceText) + Wijs de weg (trainer-pins, handelaar, `CraftShopPlaces.lua`: 39 plekken,
  266 recepten uit wago SourceInfo); handelaar-spul; farm-regels + Pluk/Delf/Vil/Verzamel/Prospect/Disenchant N;
  "+ Maken N×" voor tussenproducten; aftellen bij craften; meting `/mh craftshop probe`.
- **Holy Paladin:** Hand of Reckoning + Shield of the Righteous `onlyD`.
- **nlNL:** "spreuk(en)" → "spells" overal.
- **Vertalingen:** CRAFTSHOP_* (83 keys) in de/fr/es/pt/it.

## 4.7.3

📌 **2026-10-06, als RELEASE (Rob: "go, breng 4.7.3 maar uit"), tag `v4.7.3`.** Meteen na beta 2, zonder beta-reacties:
Robs keuze, vanwege de blok-D-fix uit 4.7.2. Notitie zegt dat eerlijk en blijft om reacties vragen. Niet getest: elke
schakelaar afzonderlijk, de vertalingen in een de/fr-client, het blok op Mage/Monk/Warrior/Evoker na de fix.

📌 **2026-10-06, beta 2 (Rob: "doe maar een beta2"), tag `v4.7.3-beta2`.** Erbij sinds beta 1: knoppen i.p.v.
commando's (All settings-schakelaars, 5 Pop-out-kaarten, Settings-knoppen, route-/vluchtmeesterknop op de snelbalk),
de Pop-out-pagina scrollt, 5 commando-reparaties, Help translate als kopieervenster, vertaalronde 3. Rob getest.

📌 **2026-10-06, eerst als beta (Rob: "eerst vertalen, dan go voor 4.7.3 beta"), tag `v4.7.3-beta1`.** Notitie in
`docs/CURSEFORGE_4.7.3.md` (identiek aan `RELEASE_NOTES.md`), met een vriendelijke oproep om te reageren, ook als alles
werkt. Rob getest 6 okt: Paladin blok D, Hunter-popup, `/mh ready` (klikken, Auctionator per personage, post/bank, gear,
onderweg). NIET getest: de nieuwe knoppen in Tools → Pop-out windows, de vertalingen.

- **Fix:** onbekende spreuken kregen het id van een andere spreuk (namen gesorteerd, ids niet) — sinds 4.7.2 op blok D.
- **Toetsenblok:** override van een blok-knop telt als aanwezig (Primal Rage-popup); Primal Rage = Command Pet 272651;
  auras en Overload-herbs zonder toets; id-ronde van de site-chat (26 plekken, 5 entries weg).
- **`/mh ready`:** klik = AH-zoeken of kopieervakje, shift-klik = link, "To Auctionator" (lijst per personage), post-
  en bank-telling met "Pick it up", "Je gear" (enchants/sockets), aankopen tellen meteen ("onderweg").
- **Knoppen** in Tools → Pop-out windows voor `/mh ready` en `/mh block`.
- **Vertalingen:** RAIDSHOP_*, KEYBLOCK_UNKNOWN_FMT, KEYBLOCK_BTN_LAYOUT_UNDO_SHARED_FMT, CMDLIST_READY en de nieuwe keys.

## 4.7.2

📌 **2026-10-05 (nacht), als release (Rob: "Go"), tag `v4.7.2` op 310822c.** Notitie in `docs/CURSEFORGE_4.7.2.md` (identiek aan
`RELEASE_NOTES.md`). Rob getest 5 okt: Guardian/Resto Druid, Reddish (BM), Warlockie (Demo, eigen layout). NIET getest:
andere klassen na de gatenronde, het `/mh ready`-venster.

- **Gatenronde alle klassen** (4 × mh-research, wago 12.1.0.69933; `docs/id_round_2026-10-05/`): ~100 toevoegingen,
  ~20 entries weg/smaller; drie voor/na-vergelijkingen van alle 40 blokken.
- **Blok D:** leftovers en onbekende spreuken naar een vrije Alt-plek; `blockAs[spec].onlyD`; probe `keyBlockLeftoverProbe`.
- **Rode regel** zonder General-tab, SBA en bewust-zonder-toets (`NO_KEY_ON_PURPOSE`).
- **Gedeelde layout:** stap 2 nooit "klaar" op een preset/accountlayout; knop zegt "(alle personages)".
- **`/mh ready`** = venster "Klaar voor de raid?" (leren/farm, `docs/RAID_CONSUMABLES_2026-10-05.md`); Fleeting + Demonic
  Healthstone tellen mee.
- **Speelkaart-toetsen:** blok vóór balk 1, naamterugval (4.7.1-commits ná de tag).

## 4.7.1

📌 **2026-10-05 avond, als release (Rob: "bring die maar uit dan, want dit is best belangrijk").** Notitie in
`docs/CURSEFORGE_4.7.1.md` (identiek aan `RELEASE_NOTES.md`). ⚠️ Rob koos uitbrengen vóór zijn eigen test van de
mount-fix; de reparaties zijn alleen statisch gecontroleerd (lint/syntax). Testlijst 5 okt avond.

- **Toetsenblok:** alles mag opzij (`Movable`), niet alleen spell/item/macro — Carola's mounts op balk 7 hielden 7
  blok-C-plekken bezet (GEMETEN, screenshot). Mountnamen in de dry run.
- **Speelkaart-toetsen (`LiveKeys`):** met het blok neergezet wint het blok van balk 1; laatste terugval = zelfde
  spreuknaam (Balance Wrath stond op 1, kaart zei "geen toets", GEMETEN via `/mh playkeys`).
- **Id-ronde:** 361 `id`'s in `KeybindRoles_*` (wago 12.1.0.69933 + Wowhead, 3 × mh-research); `KeybindAutoMap` zoekt
  nu naam eerst, dan id. Site-data 1019/1064 plekken met id.

## 4.7.0

📌 **2026-10-05, als release (Rob: "een hele dikke go"), tag `v4.7.0` op 45fd060.** Rob koos "release eerst, spell-ids daarna".
Rob: de release draait om het toetsenblok, en dat moet in changelog en notitie vooraan staan. Notitie in
`docs/CURSEFORGE_4.7.0.md` (identiek aan `RELEASE_NOTES.md`). Getest door Rob 5 okt (TESTLIJST).

- **Toetsenblok `/mh block` (stap 2):** neerzetten op balk 5/6/7 + blok D (balk 4), Edit Mode-layout als blok (eigen
  kopie voor Modern/Classic/gedeelde layout, per spec), Undo per personage + spec, stappenplan, herlaad-venster en
  heropenen, nieuwe spreuken (vraag/vanzelf/nooit, AutoPush uit), skyriding/voertuig/petbattle via balk 1, healer-blok,
  muistoetsen balk 8 (3×2), spiekbrief `MH-KEYBLOCK 1`, trinkets met Use:, pet-spreuken via flyouts, geen dubbelen op D.
- **Speelkaart:** [toets] achter elke spreuk (blok gaat vóór de geparkeerde kopie op D), "Zo heal je" voor healers.
- **Stay alive:** Flash Heal (Protective Light), Bear Form (Balance/Feral/Resto), Regrowth (Feral), Deep Breath
  (Stretch Time).
- **Vertalingen:** spelbegrippen in de/fr/es/pt/it zoals de client ze toont (738 keys); toetsenblok-teksten in alle talen.
- **Fix:** BUFF ALLY bleef staan met Beacon op een Delve-companion (geheime aura-id = onbekend).
- **`/mh export`:** veld 15 = item-id + bonus-ids (Wowhead-tooltips op de Armory).

## 4.6.0

📌 **2026-10-05, als release (Rob: "beide goed, go").** Klaargezet 4 okt, aangevuld 5 okt. Notitie in
`docs/CURSEFORGE_4.6.0.md` (identiek aan `RELEASE_NOTES.md`). Getest door Rob 5 okt (TESTLIJST 5 okt).

- **NEW: Group tab** op de speelkaart (`Modules/GroupPlan.lua`, `/mh group`): 34 van 40 specs, 65 notes, 7 talen.
- **Speelkaarten:** alle 40 nagelopen (naloop #7 + E-ronde), Prot Paladin stap 5 Hand of Reckoning, Arcane stap 5
  Prismatic Bolt, link naar `midnighthelper.com/play/<slug>/` onder de bron (`ns.PlayCardSiteURL`); rij 10 toont "10"
  i.p.v. "…".
- **Stay alive (naloop #13):** 6 fouten + 5 ontbrekers gerepareerd; `survivalOverride` (Warlock Command Demon),
  `survivalRequires` (Mirror Image ↔ Refractive Images). 4 okt: alle 136 rijen een expliciete `id` (of `survivalId`
  voor Blink/Roll/Dash), voor de site — ids uit de mh-research-ronde van 3 okt en wago SpellName 12.1.5.70077.
- **This Week:** to-dos eerst, "Done this week" ingeklapt, alts naar Account snapshot; Liadrin-fout (geleerde
  verhaalquest 92916), Lor'themar weg, Zerella + Talon Commander Zela erbij, Showdown-S2-gate weg.
- **NEW: `/mh aggro`** + Codex-hoofdstuk over de eigen aggro-waarschuwingen van het spel.
- **Delve Coach:** vinkje "Open the Delve Coach by itself" (`mh_delveCoachAuto`).
- Naloop #1/#2/#5/#6/#8/#9/#11/#12: valuta, Vault, Ritual Sites, Codex, beroepencursus (Dundun = currency 3376),
  achievements, consumables/gear (vertaalde tracknamen terug), wereld. Franse consumable-notes.
- Intern: spec-API via één deur (`ns.GetSpecialization`), SimC-export lege regio, profession skill via
  `GetProfessionInfo`.
- **5 okt erbij (Rob koos "eerst bouwen, dan samen releasen"):** `/mh achlist` (Midnight-achievements die je mist,
  10 groepen, gemeten met `/mh ach cats`), `/mh block` (toetsenblok, alleen het plaatje; Q = `blockQ` per spec,
  Zenith-entry), tank-rotatieknoppen op Stay alive (Consecration, Marrowrend, Blackout Kick, Keg Smash, Thrash, Soul
  Cleave), 15 consumables-wissels na een drie-bronnencheck + JSON weer bron, Coiled Isle-achievements (meta-rijen,
  Venomfang, Coiled to Strike), `/mh shots` ruimt per scène op. Getest door Rob 5 okt (TESTLIJST).

## 4.5.0

📌 **2026-10-02, als release (Rob: "daarna een cf release", versie 4.5.0 gekozen).** Notitie in
`docs/CURSEFORGE_4.5.0.md` (identiek aan `RELEASE_NOTES.md`). Nog NIET in het spel getest: zie TESTLIJST 2 okt.

- **Raid tips, second pass (2 Oct 2026).** All 17 raid bosses re-checked one by one (extra-high effort helpers,
  DBM on disk + live guides): 10 short-tip lines were wrong and 42 missed what a beginner needs most, usually how to
  see an attack coming. 37 keys rewritten in all seven languages (`Locales/RaidTips.lua`); drift marked.
- **Long raid tips:** 29 `_STEPS`/role texts corrected where a source proved them wrong; 16 unsure points left
  unchanged and put on the TESTLIJST.
- **All 8 Season 2 Mythic+ dungeons** re-checked (23 short tips, `Locales/DungeonTips.lua`, 7 languages).
- **NEW: "Mythic+, from your first key"** — Codex chapter (Dungeons & M+, first), `/mh mplus` points to it at 0 runs,
  button names read from the client (`{UI:NAME}`, `/mh uinames`), site guide `/guides/mythic-plus/`.
  `MPLUS_CMD_GEAR_HINT` corrected (end chest stops at Hero; only the Vault gives Myth from +10).
- **Delves:** 14 delves + Valeera/delve system re-checked on Opus xhigh; 54 texts corrected (Coffer Keys, Delver's
  Call once per character, Great Vault article, Myth Mistcrest, new 12.1 stories). "Speed Grade" removed from the
  delve tooltip (it was quest id modulo 6, never a measurement).
- **NEW: "I mostly play solo"** (Settings → Window): hides the Mythic+ and Raids blocks on Home, with a grey line
  saying so.
- Survey invitation now says eight questions (the website survey got a free "anything else?" box).

## 4.4.0

📌 **2026-10-01, als release (Rob: "go, zet 4.4.0 maar live").** Notitie in `docs/CURSEFORGE_4.4.0.md` (identiek aan
`RELEASE_NOTES.md`). Alles hieronder door Rob in het spel getest (TESTLIJST, 1 okt).

- **Twin Fangs-tip** (`Locales/RaidTips.lua`, 1 okt 2026; Rob vroeg het tijdens een Normal-raid): de snelle tip kreeg
  een regel over de tussenfase — de slang in het midden draait een gifstraal rond, de draaiende bolletjes rond haar kop
  tonen de richting; loop ertegenin en steek vroeg over. Bron: Method (geschreven gids + video), Wowhead, drie andere
  gidsen; één video zei dat de straal wél helemaal rondgaat — Rob zag in Normal dat hij dat níét doet (GEMETEN). Spreuknaam bewust weggelaten (heet
  anders in de/fr-clients; geen geverifieerd spell-id). 7 talen.

- **TOC `## Interface: 120007, 120100, 120105`** (1 okt 2026): 12.1.5 (live 13/14 okt) draagt TOC 120105; zonder dat
  nummer heet de addon "verouderd". Zie `docs/PATCH_12_1_5_CHECKLIST.md` (A1).

- **Karakteroverzicht als kolommen** (`Modules/AltBoardView.lua`, 1 okt 2026; idee uit Allemano AltBoard, geen code):
  characters naast elkaar, gegevens als rijen onder inklapbare kopjes (Overzicht: level/XP, spec, ilvl, goud, rested XP,
  laatst gezien · Deze week: Vault wereld/dungeons/raid, shards · Valuta (zelfde lijst als het Currencies-blok) ·
  Beroepen met skill). Klik op een naam: kaart met de gedragen gear (icoon, naam, ilvl, tooltip) en de Vault. Knop
  *Rijen/Kolommen* in de knoppenbalk (onthouden; standaard Kolommen). Bij veel characters bladeren met < >. Snapshot krijgt
  `class`, `specID`, `gold`, `restXP`, `xp`, `xpMax`, `gear`, `profs`, `seen` (alleen toegevoegd). 7 talen.

- **Vragenlijst-uitnodiging** (`Modules/SurveyInvite.lua`, 1 okt 2026): Rob wil weten wat spelers gebruiken, nooit
  gebruiken en wat irriteert. Kaartje op This Week + vaste regel in de instellingen (nudge-framework) en één keer een
  pop-up bij het inloggen ("Toon de link" / "Later" / "Nee, bedankt"), pas nadat de addon de speler iets heeft opgeleverd
  (milestone, zelfde regel als de Discord-uitnodiging). `/mh survey` toont altijd de link naar
  midnighthelper.com/<taal>/survey/. 7 talen.

## 4.3.1

📌 **2026-10-01, als release (Rob: "Go").** Notitie in `docs/CURSEFORGE_4.3.1.md` (identiek aan `RELEASE_NOTES.md`).

- **Geen "Debug: Found profession (none)" meer in de chat** (`Modules/Profession.lua`, 1 okt 2026): een vergeten
  debug-print die bij elke login verscheen op een character zonder beroepen (CurseForge-reactie van MrsBoojiePanda).

## 4.3.0

📌 **2026-09-30, als release (Rob: "go, zet 4.3.0 maar live").** Notitie in `docs/CURSEFORGE_4.3.0.md` (identiek aan
`RELEASE_NOTES.md`). In detail:

- **`/mh export`** (`Modules/GearExport.lua`, 28 sep 2026): uitgeruste gear + uitrustbare items in de tassen als
  tekst voor de Midnight Helper Armory-website, in het vaste formaat `MH-EXPORT 1` (contract met de site). Kopieer-
  venster = het gedeelde `ns.ShowShareCopyDialog`; niet-gecachte items worden geteld en de tekst bouwt zichzelf
  opnieuw na `GET_ITEM_INFO_RECEIVED`. In de commandolijst (Gear) en via NavSearch vindbaar.
  Tas-items die je niet kunt gebruiken (ander pantsertype, andermans hoofdstat) blijven weg, en de hoofdstat-kolom
  is die van je spec in plaats van Strength + Agility + Intellect opgeteld. Het venster en de chatregels zijn vertaald
  in het Duits, Frans, Spaans, Portugees en Italiaans.
- **Codex → Crests** (29 sep 2026): de regel over de cap zei dat hij telt hoeveel je kunt *hebben*; hij telt wat je
  deze season hebt *verdiend* en stijgt elke week (zoals de crest-teller in MH al liet zien). Alle zeven talen.
- **`/mh raidbots`** (`Modules/SimcExport.lua`, 30 sep 2026): je karakter, talenten, uitrusting, tas-items en Great
  Vault-keuzes als SimulationCraft-tekst, om op Raidbots Top Gear te plakken (echte simulatie: trinket-effecten en sets
  tellen mee). Formaat gevolgd naar de SimulationCraft-addon (publiek domein, release 12.1.0-04). Zeven talen.
  **Testfase, op eigen risico** — dat staat bovenaan het venster. Het venster toont de stappen; knop op het
  karakterscherm (MH-paneel: *Best set from your bags: Raidbots (test)*); uitleg op midnighthelper.com/raidbots.
- **Armory-export** (`/mh export`): wapens krijgen `hands` (twee- of eenhandig), ringen/trinkets `unique` en `effect`
  uit de tooltip; de site kiest wapens als paar, respecteert Unique-Equipped en wisselt nooit een effect-item.
- **Paneel battle res & Hero** (`Modules/GroupRezLust.lua`, 30 sep 2026): in groepen in dungeons, delves en raids
  een klein paneel met de gedeelde battle res-ladingen (in een key en tijdens een raidbaas; LFR = geen echte grens),
  of Hero klaar is (met aftellen), en wie in je groep kan brezzen of Hero geven, met de naam van hun spreuk. Beweeg erover voor uitleg. Een regel blijft weg waar
  EllesmereUI hetzelfde icoon al toont. Aan/uit in de instellingen (Dungeon-hulp); `/mh lust` en `/mh lust test`.
  Toont ook je eigen battle res, Bloodlust en gewone res met de toets waar ze op staan. Verschijnt in elke groep in
  een dungeon, delve of raid; een schakelaar beperkt het tot Mythic+-keys en raids.
  Een kruisje sluit het paneel tot de volgende instance.
- **Armory of Raidbots kiezen** (30 sep 2026): naast het karakterscherm nu ook de knop *Quick advice: Armory website*
  (opent `/mh export`), boven de Raidbots-knop. Het export-venster noemt nu het adres (midnighthelper.com/<taal>/armory)
  in plaats van "de website", en beide vensters wijzen naar elkaar: snel antwoord = Armory, precies = Raidbots. 7 talen.
- **Macro's** (`Modules/TeamMacrosData.lua`, 30 sep 2026): *Bubble Cancel* staat nu ook bij Protection Paladin. De
  acht cancel-macro's (bubble, Ice Block, Turtle, Hover) waarschuwen voor Blizzards instelling *Press and Hold
  Casting*: die laat zo'n macro twee keer vuren, zodat je bubble meteen weer weg is (Rob, in het spel gemeten).

## 4.2.0

📌 **2026-09-27, als release (Rob: "go, maak 4.2.0 maar klaar en alle delves hebben nu de map werkend").**
Notitie in `docs/CURSEFORGE_4.2.0.md` (identiek aan `RELEASE_NOTES.md`). Kort:
- **Kaartvenster** (`InstanceMap.lua`): plattegronden van raids, dungeons en delves uit de eigen kaarten van de
  client, verdiepingsknoppen, bazen (EJ) met klik naar de tips, overgangen (map links) met klik naar die
  verdieping; knop Map onder de bewegende bazen, kaart-icoon per delve, `/mh map` binnen een instance.
- **How you play:** echte toets per icoon (`LiveKeys.lua`, standaard Blizzard-balken), tabbladen Consumables en
  Dispel (met Blizzard-instellingen in de client-taal).
- **Slijtage-waarschuwing** (`DurabilityWarn.lua`): groot, met geluid, grens instelbaar.
- Party targets: DISPEL bij de naam; na-gevecht dispel-check naar `ns.db.dispelSelfLog` (meten).
- Diagnose: `/mh groupmap`, `/mh whatis`, `/mh mapprobe`, `/mh playkeys`, `/mh partytest`, `/mh durability`.

## 4.1.0

📌 **2026-09-25, als release (Rob: "go, maak maar 4.1.0 klaar, maar dit moet echt duidelijk vermeld worden").**
Notitie in `docs/CURSEFORGE_4.1.0.md` (identiek aan `RELEASE_NOTES.md`). Kort:
- **"How you play"-kaarten voor alle 40 specs** in een eigen venster: idee, knoppen op volgorde met icoon,
  meer vijanden, grootste fout, hero-regels, bron met datum; tooltip op elke spreuknaam; tab "Stay alive";
  spec-iconen om andere specs te bekijken; versleepbaar en onthouden. In 7 talen.
- **Gouden "How you play"-knop** in de zoekbalk op elk tabblad (pulseert tot de eerste klik); `/mh play` in de
  commandolijst; Academy-knop voor iedereen (schakelaar `/mh playcards` weg, is nu een alias).
- Vertalingen: de laatste Engelse UI-regels in de/fr/es/pt/it (160 regels).
- Shadow Enclave-chattekst noemt Infiltrate and Ameliorate.

## 4.0.2

📌 **2026-09-24, direct als release (Rob: "doe maar wel een release ipv een beta").** Notitie in
`docs/CURSEFORGE_4.0.2.md` (identiek aan `RELEASE_NOTES.md`). Kort:
- Markeerbalk: werkt op elke clienttaal (slash-commando's uit de client), alles wissen hersteld, één klik =
  één actie, gouden ring op liggende vlaggen, ready check/rollen-check/aftelklok, `/mh mark check`.
- Toetsadvies: kale Z/X/C altijd een defensive of leeg.
- Interrupt-kaart: Disrupting Shout (nu met toets), Sigil of Misery, Void Nova; geen Chaos Nova op Devourer.
- Curse Surge: lopende surge niet meer als "komt eraan", baasnaam + route, `/mh surge`.
- Boss-venster-knop alleen na een baas; Guillotine 3 man; Arcane Orb geen burst.
- "Zo speel je"-kaarten verborgen (4 van 40 specs), aan te zetten met `/mh playcards`.

## 4.0.1

📌 **2026-09-17: eerst als beta (`v4.0.1-beta1`), dezelfde commit wordt daarna de release.** De
releasenotitie staat in `docs/CURSEFORGE_4.0.1.md` (identiek aan `RELEASE_NOTES.md`). Kort:
- "Stay alive"-kaart voor alle 13 klassen opnieuw gebouwd uit expliciete tags per spell
  (`docs/audit_2026-09-17/`); cooldownlijsten opgeschoond; tank-/healerlijsten gefilterd; Devourer
  eigen lijst.
- Delves via de zoekbalk en een boekje per rij; boss-knop opent in een delve de Delve Coach.
- Negen nieuwe rares, elite-tags, Heroic Slugger; alle instellingen in MH; boss-venster- en
  Codex-kamerfixes.

## 4.0.0

📌 **Released 2026-09-16.** De volledige releasenotitie zoals hij op CurseForge staat:

Same addon, new coat of paint. Everything you used in 3.x is still there. It looks different, and you
now decide more of what you see and where it sits.

## Rooms with cards

Click **Me**, **Codex** or **Tools** on the left and you get a card for every screen in that room:
its icon, its name and, where the addon already knows it, one line of status — *weekly things done*,
*Great Vault 2 / 9*, *Missing enchants: 7*. Click a card to open the screen.

The long list of tabs under the rooms is gone; the cards replace it, and the window opens on your
**Me** cards. The **Codex** room shows every chapter of the handbook as its own card, so the choice
you used to get at the top of the Codex in 3.x is the room itself now.

## An icon for every screen

Every screen has its own icon, shown in a strip at the top with one line on what the screen is for.
The window has new colours as well: deep twilight violet with warm gold. The pop-up cards, like
*Rare nearby*, follow the new look too, and the rare's 3D model in them now moves instead of standing
still. So does the Rares page: flat rows, a rare that is up in green, one you killed this week muted
and marked done instead of green as well, and the distance to every open rare in its row.

## Your screens, your order

- **Hide what you never use:** right-click a card and pick *Hide this screen*. A line under the cards
  counts what you hid and brings it back.
- **Put them in your order:** drag a card to where you want it. Every room remembers its own order,
  and right-click → *Reset the order* puts it back.
- **The favourite buttons under the search bar** drag the same way.
- **All screens in one list:** Settings → *Choose your screens*. The same list is in Blizzard's
  settings under Midnight Helper → Screens.

Hiding only takes a screen out of the lists. Search and links still open it, and its alerts keep
working. **This Week** and **Settings** always stay.

## Prefer the old look?

In Blizzard's settings for Midnight Helper, tick **Classic look (as in 3.x)**. Every screen goes back
exactly as it was, with the long tab list. Untick it for the new look again. The **Classic** / **Modern**
button at the top right of the window does the same in one click.

## Raids: The Tidebound Grotto, and a route to every door

The Raids page now lists **The Tidebound Grotto** as well, below the four raids. Open a raid and a
*Route to ...* button sets a waypoint to its entrance, the same button the Dungeons page already had.

## Silvermoon City: Dungeons & Raids

The Silvermoon City screen, where the portals are, has a new **Dungeons & Raids** block: The Dreamrift,
The Voidspire, March on Quel'Danas, The Venomous Abyss, The Tidebound Grotto and the Midnight dungeons,
each one click away from a route to its entrance.

## Silvermoon City in cards

In the new look the Silvermoon City screen shows its places as cards, with new icons for portals, flight
masters, M+ teleports, the bank, the auction house, the inn, item upgrades, the mailbox, transmog, the
Creation Catalyst, crests, the weekly quest givers, the PvP hub, every profession and gathering trainer
the training dummies, crafting orders, the specialization reset, the Prey hub and Magister Astalor. The
Classic look keeps the buttons from 3.x.

## Raid tips, rewritten

We checked every boss tip against DBM's current encounter mods and the current guides. The spell
links were right, but the advice often was not: several tips said the opposite of what the fight
needs. All 17 raid bosses are rewritten: The Venomous Abyss, The Dreamrift, The Voidspire and March
on Quel'Danas. Normal comes first, the Heroic and Mythic rules are marked, and tanks, healers and
damage dealers get their own lines.

The eight Season 2 Mythic+ dungeons got the same treatment. The 17 bosses of Altar of Fangs, Murder
Row, Den of Nalorakk, The Blinding Vale and Voidscar Arena are rewritten, and Kings' Rest, Temple of
Sethraliss and Ruby Life Pools, which had no tips at all, now have them for all 11 bosses.
Rotmire in Sporefall and the Ritual Site bosses were checked too: Rotmire is rewritten around Fungal
Bloom, and the Ritual Site tips now say plainly what no source describes yet instead of promising it.
The eight Season 1 dungeons followed, all 29 bosses, and several of them had it backwards: at Vordaza
you make the phantoms collide instead of killing them, and at Nysarra you stand in the light of her
wound instead of dodging it.

Every raid boss also has a short version: three plain lines, plus one for your own role. The boss
window shows it by default, **Show all tips** brings back everything, and Settings → *Short tips in the
boss window* turns it off. The Raids page shows the short block above the full tips, and puts this
season's raid first, with the Season 1 raids below under their own heading. The dungeon bosses have
the same short version, and the Dungeons page shows it the same way. Three role icons next to **Show
all tips** let you read another role's line, and inside a dungeon or raid the window leaves out the
lines meant for harder difficulties than yours, with a line at the bottom that says so. Settings →
*Only tips for my difficulty* turns that off.

Every raid and dungeon on those two pages now shows its bosses as moving 3D models. Click one and the
tips window opens on that boss.

**Chat** and **Share** in the boss window now send what you are reading: the short block plus your own
role's line when that is what is on screen, everything when it is not. The role icons stay visible in
both views, because your role also decides what those two buttons send, and a **Difficulty** button
sits next to them: *All*, *Auto*, *Normal*, *Heroic*, *Mythic*. *Auto* is what the window has always
done — read the instance you are standing in — and the other three let you read another difficulty from
anywhere. It is greyed out while you read the short tips, because those hold on every difficulty.

The Delve Coach got the same check for Season 2, held against Blizzard's own scenario data. The new
stories now end at the right boss: Abominable Blunder in The Shadow Enclave, Replicating Venomborne
in Twilight Crypts, the Disciple of Vashnik in Atal'Aman and Shadowguard Point, and Academic Antitoxin
in Collegiate Calamity has no boss at all. Each of them, and Caustic Crush in Parhelion Plaza, has its
route, and Basilisk Blitz no longer says it has no notes yet. Gnarldor Isle and The Ring of Glory get
trash and boss sections for Gralka Snake-Eater, Osseous Amalgamation, Drakta and Gnok. Several lines
that claimed one boss ends every story are fixed, and so is the Azta'rec intermission: on ?? the Echo
has to die.

## The quick bar comes with you

The little bar with *Reload* and *Leave group* now grows two buttons when they are of use. **In a
group** a consumables button opens the Consumable Ready Board, so you can check everyone's food and
flasks between pulls. **Inside a dungeon, raid or delve** a dungeon button opens the boss window with
the tactics for the boss you are on. Both disappear again when they no longer apply, and the bar
shrinks back.

## Your week

- **Lor'themar Theron** is part of the weekly routine: his *World Tour* quest is where this season's
  Spark half comes from, and the routine now says so instead of leaving you to find it.
- **The Timewalking dungeon quest** is in the routine too. It only shows up in a Timewalking week, and
  it ships with the addon now instead of depending on having picked it up once before.
- **`/mh weeklies`** answers in a few lines instead of filling your chat; add `full` when you want
  everything.
- **Curse Surge** tells you how long a surge lasts by asking the game, so the addon follows Blizzard's
  hotfix of 15 September (45 minutes → 30) without us guessing. It says nothing when the game will not
  say.

## Fixes

- **Two Inscription treasures in Harandar showed each other's state.** *Intrepid Explorer's Marker*
  and *Leftover Sanguithorn Pigment* had swapped quest IDs, so picking up one ticked the other. Found
  because TwelveInchy picked up the Marker and the addon still showed a red cross; the Pigment was then
  still lying in the world. All 88 profession treasures were checked; these two were the only pair.
- **No more "That area starts at level 82" in Harandar at level 81.** The level for a zone came from
  a levelling guide. It now comes from the game itself: Eversong Woods, Zul'Aman, Harandar and
  Voidstorm all scale from 80 to 90, and only the Coiled Isle starts at 90. The warning also says
  *above your level* instead of *well above you*.
- **The feast for three tanks.** The feast advice for **Vengeance**, **Guardian** and **Brewmaster** now
  points at *Hearty Silvermoon Parade*, matching the Season 2 class guides.
- **The Recommended button leaves your own choices alone.** It used to put Classic, compact mode, text size,
  the minimap icon, the quick bar and the arrow and boss window sizes back as well, showed every achievement
  you had hidden again, and switched the big boss model on although that is off by default. Now it only sets
  the features, as it always said it would.
- **The Sporefall boss window opens by itself on every client language.** It matched Rotmire by an
  id the game never sends, so outside English clients it stayed shut.
- **The Settings page scrolls**, so no button sticks out below a small window.
- **The old beta checkboxes** for Codex, Guide, Macros and Role Academy are now part of the screen
  list. If you had one switched off, that screen is hidden, and one click brings it back.

## Translations

The new texts are in German, French, Spanish, Portuguese and Italian. We wrote them ourselves and no
native speaker has checked them yet, so corrections are very welcome.

## About the icons

The icons were generated locally with an open image model (Z-Image Turbo) from text prompts,
then picked and cropped by us. No Blizzard artwork was used as input for the icons.

## What we are working on next

No dates, and nothing here is a promise:

- **All settings inside the addon**, in the new look.
- **Weekly ticks for quest givers whose quests rotate**, like Lady Liadrin.
- **A count of the weekly Knowledge drops per profession**, once we have measured how the game keeps
  track of them.

If something in the addon is wrong on your screen, saying so is the fastest way it gets fixed —
half of this release started as exactly that.

## 3.11.1

📌 **A patch with the first day's fixes after 3.11.0.** Rob asked for a route in combat and did a
clean `/reload` before the tag (12 Sep 2026): no errors.

### Fixed

- **Routes to sub-maps** (`Delves.lua` `MapWithAncestors` / `ns.MHIsSelfOrAncestor`, `TravelPlan.lua`,
  `DelveTipMarkup.lua`): the planner used its own INSIDE table; it now reads the client's
  `parentMapID` chain, like the travel popup. Measured against the UiMap DB2: 10 of the 20 Midnight
  map ids MH routes to are sub-maps (Slayer's Rise, Val, Naigtal, Atal'Aman, Silvermoon City, the
  Vaults and its micro-maps). The capital fallback only runs outside Midnight. Seen working in the
  game on Slayer's Rise; the other maps are derived from the code.
- `targetX` was an undefined global in both travel-assistant copies; `GetBaseZoneName` called
  Eversong (2395) "Zul'Aman".
- **Route in combat** (`Delves.lua` `AddSmartTomTomWay` / `ShowTravelAssistFor`, `Profession.lua`):
  no more `ADDON_ACTION_BLOCKED` on `MidnightHelperHSClick:ClearAllPoints()`; the layout returns
  early under `InCombatLockdown()`. Tested by Rob.
- Generate Route Treasures without TomTom advances through the list instead of stopping at the first
  pin (not yet seen in the game).
- **Trovehunter's Bounty:** the Season 2 buff 1293799 is measured from the buff tooltip; "active in
  delve" became "active — Hidden Trove after your next Tier 4+ delve" in seven languages.

### Added

- Delve Coach: Replicating Venomborne (creature 269179, confirmed by eye) for Fungal Pharmacon (Grudge
  Pit) and Eggsplosive Growth (Darkway). Spell ids 1311500 / 1303316 / 1289224 are chosen by tooltip
  text (DBM has no module; listed in `tools/tip_baseline.json`). The coach no longer takes
  "(Optional) Exit Delve…" as the story, and shows every line while the story is unknown.
- Tips from Blizzard's 10 Sep hotfix post: Mor'zahi's Final Ascension (`RaidTips.lua`) and the
  Loosed Loa objects (`DelveTips.lua`), in seven languages.

### Removed

- `/mh texturetest` (`TextureProbe.lua`): its question is answered (PNG, a 144×144 non-power-of-two
  PNG and a 629×342 TGA all load on 12.1; Rob, 12 Sep), and its test images were never in git.

## 3.11.0

📌 **A minor with two new screens' worth of work.** Spec 38 (the Account snapshot made readable)
and Spec 39 (currencies across characters), the Season 2 Trovehunter map, the Spec 33 macros, the
Curse Surge clean-up, and a housekeeping pass on SavedVariables.

🔴 **The theme is what sits behind a number.** A total read as your own balance (Rob, on the first
draft of the currency block: *"Ik dacht dat ik 914 coffer key shards had. Op dit karakter."*), a
weekly tick that could never have been anything but green (all thirteen Liadrin flags "completed"
on an unplayed reset morning), and a delve popup that waited for the Season 1 map.

### Added — Your characters (Spec 39, `CurrencyAccount.lua`)

- One row per useful currency on the Currencies tab: **You** and **Total**, one "what it is for"
  line, orange only at a cap the client reports (`maxQuantity`, season caps via
  `useTotalEarnedForMaxQty`, Manaflux's 8 confirmed by the client). Per-character tooltip; a record
  saved before this build reads "not seen yet", never 0. Transferable currencies say so.
- Snapshot records gained a `cur` table (only added, never renamed). `/mh curscan` prints and saves
  the raw fields; measured on a level 80 and a max-level character (caps can differ by level).

### Changed — the Account snapshot (Spec 38 §3, option A, option B points 4 and 6)

- One-line cells (the "201 (354/600)" wrap was the overlap), real columns with the game's own
  currency icons (the "Under / Mana" header was a mistranslated preposition in four packs), a
  Level · ilvl column, "1/9" vault count, Week with a tick, dimmed relog rows with a clock, hover-only
  delete, levelling characters folded under one line (max level from the client: the spec's
  "no vault" test folded nobody), "Still open this week" at the top of the row tooltip, a legend,
  and what / why / resets in every column hint. Eleven locale keys it made unused are removed.

### Fixed

- **Trovehunter's Bounty:** every module read 252415, the Season 1 map. 274374 is Season 2
  (measured with `/mh item`). The Season 2 buff id 1293799 is still a candidate; the popup also
  matches by name and the tracker by the item's own spell.
- **Edit Mode backups:** a "login" copy was stored every session, changed or not, so three reloads
  pushed out the backup from before a change. Unchanged layouts are no longer stored (numbers equal
  within 0.01 — SavedVariables rounds float remainders away), and duplicate logins fold.
- The last line of "This week" is stacked on its real text height instead of a fixed slot.

### Added — smaller

- Spec 33 macros (Hunter, Guardian Druid, Shadow Priest; removed/renamed spells replaced),
  `/mh macros`, per-macro search hits, `/mh macrocheck`.
- Curse Surge bosses moved from Rares to the Turn the Surge card; card kinds; Mix Master gates on
  hover with live Renown; cauldron waypoint; the Dundun macro sets a moon raid marker.
- Weekly screens: no congratulation above "8 of 13"; Vereesa's Spark weekly; scope notes on both
  weekly screens; an observed gossip offer outranks a stale flag; the rare toast carries "open the
  chest"; Valeera's heal tip only with the talent taken.
- Eight key bindings to open screens (Stream Deck), none bound by default.
- `/mh cleanup`: a fixed, checked list of 47 probe keys; shows sizes first, clears on "yes", turns
  off recorders left on; a login line when the dumps pass 1 MB.

### Measuring, not yet used

- A per-character turn-in log next to the weekly quest flags (`ResetRoutine.lua`, shown in
  `/mh weeklies`). The Liadrin tick switches only after a reset morning confirms the flags do not
  clear.

## 3.10.0

📌 **A minor, and this time volume and behaviour agree.** 79 commits, three new commands
(`/mh pet`, `/mh souls`, `/mh profguide`), a warning that did not exist, and a level gate that
now covers a map it silently ignored.

🔴 **The theme is the gap between a screen looking right and a screen answering the question.**
A route pointing seven kilometres backwards is obvious. A search result that opens the correct
window on the wrong page is not — and from where the reader sits, those are the same thing.
Four separate places had it, and the last two were only found because Rob asked *"kan dat op
alles?"* rather than accepting the first fix.

### Added — your pet is taunting and you are not the tank

- Growl is on by default, so in a group your pet pulls things off the person meant to hold them
  and nothing says so. One warning, centred, with a sound, and **only when somebody is actually
  tanking**. It counts **people rather than party slots**, so a delve with Valeera in it no longer
  reads as a group. Turning Growl off retracts the warning by itself.
- Measured on real pets: **Growl** (hunter) and **Suffering** (Voidwalker). ⚠️ **Sacrifice was in
  that list and is not a taunt** — its own row carried a label saying so while still arming the
  warning. Removed.
- `/mh pet` prints what the addon can see and why it did or did not warn.

### Fixed — the portal to the Coiled Isle

Four faults in one route, and each hid the next:

- the arrow never let go when a **portal** route ended (only when a target was cleared)
- 🔴 **Silvermoon City has no world coordinates at all** — `GetWorldPosFromMapPos` returns nil —
  so a distance in yards is impossible there. The door step asks **three** ways and says which
  one it used
- standing in the room, the route sent you back out to the door you had already passed
- the map pins outlived the route that made them; clearing now hangs on the one signal every
  ending shares

### Fixed — the Coiled Isle wants level 90

- The isle is tuned ten levels above the region. The gate knew the region floor and applied it to
  the isle as well, so a character who could do nothing there was told nothing.
- 📌 Measuring that corrected the **Midnight entry level to 80**, not the 78 we had recorded.
  Confirmed three independent ways, one of them the game refusing to let a level-79 character
  pick a flower.

### Fixed — a search result lands on the answer

- The click path cleared the search box and then called `go()` **with no argument**, so the word
  you typed could not survive the click and no destination could use it.
- **Profession guide**: opened on the step you stand on. Right for levelling, wrong for a lookup.
- **Codex article**: opened its category page, scrolled to the top.
- **Codex article, second round**: then landed **short**, because the page is still growing when
  you arrive. It now keeps landing while the text settles.
- **Professions course**: silently showed a different chapter when you asked for one this
  character cannot see. It now names the chapter you asked for and why it is not here.
  ⚠️ The search entry stays: someone choosing a profession wants that chapter **before** taking it.

### Added — the Corrosive Codex, and the soul ledger

- **Which gift first?** All twelve cost exactly 8 souls, so the first pick is about what you need,
  never what you can afford. One idea explains the set: it is a **poison loop**, so every good
  pair is one gift that poisons plus one that pays off on poison.
- **`/mh souls`** shows the ledger the addon has kept since August. Bag count is **this
  character**; the ledger is the **whole account**; and it counts only what it watched, so the
  real total can be higher. All three said out loud, because two scopes on one screen invite a
  subtraction that means nothing.

### Added — where do I pick Azeroot?

- The answer is better than a route: **it does not matter.** All five Midnight herbs grow in all
  four zones, and all three ores appear in all four.
- The guided advisor had one button, no slash command and no search entry. `/mh profguide` opens
  it, and its own step text is now the search index — so a material becomes findable the moment
  it is written.

### Fixed — Paladin

- **Blessed Hammer** could never be classified: it overrides Crusader Strike, so the spellbook
  reports Crusader Strike's id, which belongs to another spec. The lookup picked its winner
  **before** testing the spec. It now takes the first candidate that also passes.
- **Retribution** got *Hand of Reckoning* back; **Holy Bulwark** and **Rite of Sanctification**
  added for Protection.

### Changed — Codex

- Two new articles: the **first hour of the expansion**, and **the Corrosive powers**.
- 🔴 Three removed. **Turbulent Timeways V** still carried its 30 Jun – 11 Aug window and told you
  in the present tense to run four dungeons a week; it ended the day 12.1 launched. It was on the
  shelf twice, and so was the Omnium Folio.
- **Dundun** takes a third shape: as well as the two trees, he can be a flamingo.
- The Inscription chapter claimed the weekly Treatise is +2 Knowledge **and that no other
  profession has that**. The +2 has three sources; the exclusivity had none.

## 3.9.0

📌 **A minor, and the deciding factor was new behaviour rather than volume.** Most of the 57
commits are corrections, which on its own would argue for a patch. But Dundun now *decides* which
case it is looking at, `/mh binds` reports something it never reported, and two commands were
added. New behaviour is a minor — the same line 3.2.0 was argued on.

🔴 **Four of the five headline items were SILENT failures.** In every one the screen looked
complete, nothing threw an error, and nothing could be reported by a player, because there was
nothing to see. That is why they are grouped rather than listed by size: the shape is the point.

### Fixed — the rares tab read the wrong flag, and it cost loot

- **Every Midnight rare carries two quest ids** — one for "your account did this this week", one
  for "this character did" — and **the Coffer Key Shards follow the second**. We read the first.
  An alt that had never been to the Coiled Isle saw eleven rares greyed out as done; the route
  skipped them and the scanner stayed silent while all of them still paid out. Measured: a rare
  our own panel called finished handed over **50 Coffer Key Shards**.
- Twelve rows switched to the per-character band. ⚠️ **Only the Coiled Isle was wrong** — an audit
  against Zygor showed 58 of 68 comparable rares already carried the right id. That zone was added
  on 13 Aug, during the mistaken reading this release withdraws, which is exactly why it hid.
- **Four Coiled Isle rares could never tick themselves off** and had been hung on an *achievement*
  as a workaround. An achievement never resets: one kill marked them done forever and they left
  the route permanently. Their real weekly ids are in, one of them found by watching it flip
  during a kill.
- The rare tooltip no longer claims a kill was "done on this character" when it was not.

### Changed — Dundun answers instead of reciting

- The first Dundun of the week **on a character** adds a second Bountiful Coffer, which can cost a
  second Restored Coffer Key; every visit after gives a reward choice that lands in an **Abundant
  Spoils**, with no coffer and no key. Measured by Rob across two characters.
- The addon used to state that rule because it could not tell which case you were in. It now reads
  the gossip **by option id rather than by sentence**, so it names the actual case in all seven
  languages. If it recognises nothing it says nothing.

### Fixed — three classes with an empty key and no warning

- **Shadow Priest**: `Void Eruption` was renamed to `Voidform` in 12.0.0, id unchanged. Our table
  matched on name, so F1 never filled and **Power Infusion silently took the anchor** — the screen
  looked right while the spec's biggest burst button had no key at all.
- **Beast Mastery Hunter**: `Multi-Shot` was replaced by `Wild Thrash`, leaving Shift+1 empty.
- **Guardian Druid**: `Lunar Beam` — the first line of its own priority list — was never in the
  data, along with four others.
- Twelve abilities added across the three, **every id read from a real spellbook**, never from a
  website. `Cantrips` and `Raze` were deliberately left out: nobody could say what the first does
  in 12.1, and the second is not in any client we can read.

### Added — the count that would have caught all three

- **`/mh binds` now names any ability we have no place for yet.** That number was the only signal
  distinguishing the three cases above from a healthy layout, and it lived in a diagnostic nobody
  runs without already suspecting something.
- ⚠️ Noise is filtered **by spell id, not by name** — a name filter would exclude nothing on a
  German client and inflate the count right back. It stays silent at zero, and prints the names
  rather than only a number.
- New lint check **[20]**: any keybind entry that writes a spell id in its own comment without
  carrying it as a field. First run found **200 across 11 files**. An id survives a rename; the
  Priest case had the right number sitting on the same line as the broken name key.

### Fixed — the first Discord bug report

- The curio advice panel's closing line overlapped the text above it at small window sizes,
  **reported by Yberamos**. Chasing it turned up a second panel with the same fault. The foot now
  scrolls with the content instead of occupying reserved space, and the panel follows the addon's
  own text-size slider.

### Added — two instruments

- **`/mh questsnap`** — snapshot completed quests, kill a rare, diff. Finds the id by watching the
  world change rather than by looking it up.
- **`/mh sniff`** — which event carries a message we can see but cannot name. It answered the
  Dundun question and is deliberately generic; `/mh sniff quiet` keeps it out of your chat.

### Internal

- All diagnostic chat output is English. It ships, so a Spanish player typing `/mh sniff` was
  getting Dutch — 35 lines across 12 files.
- `C_Item.GetItemCooldown` is confirmed to exist on 12.1.0, closing a caveat left in the code when
  12.1.5 was announced to remove the bare global.

## 3.8.0

📌 **A minor, and this one is not a close call.** 3.7.3 was a correction release and took a patch
number on Rob's judgement. This has genuinely new content (Dundun, the level gate, the public
Codex), a source change that rewrites four bosses' worth of advice, and a routing overhaul.

### Changed — the boss advice now has a source that must be right

- **Every spell ID in the raid, dungeon, delve and ritual tips was held against DBM's own boss
  mods.** 21 named abilities DBM never warns on; those bullets are **deleted, not reworded** —
  a tip about a spell that does not fire is worse than no tip. The Venomous Abyss, Rotmire,
  Taz'Rah and Nalorakk rewritten from DBM's warning lists; four thin raid tips refilled.
- **Lint check [19]** holds every tip ID against DBM, with a baseline rather than a wall, so the
  33 known gaps stay visible as gaps instead of being carried quietly.
  ⚠️ The check needs DBM present on the runner; when it was absent it reported all 412 ids as
  missing and mailed Rob about a crisis that did not exist. A positive control now guards it.
- **13 role gaps filled, 91 lines**, found by reading Zygor's dungeon guides beside our own.
  Deliberately kept OUT of `tip_audit`: a second source is for deciding what to look at, not for
  automatically overwriting the first.

### Added

- **Dundun, the Shrine of Abundance** in Bountiful delves — when he is worth finding, and what
  the extra chest costs. 🔴 He is not always a fake tree; a tester found him as a pole, so the
  text names the tell (built rather than grown) instead of one silhouette.
- **The level gate.** A toast with a sound plus a chat line when a route leads into a zone built
  well above you, a red bar across the window below level 78, and a setting for players who want
  the route refused outright (off by default).
  ✅ **MEASURED: the game does not physically stop you** — a level 70 took the Orgrimmar portal
  and walked into Silvermoon. Open since 3 Sep, and it is why the wording says "built for" and
  never "you cannot go there".
- **`/mh report`, `/mh zonegate`, `/mh travelwhy`**, and a "who set this route" line in
  `/mh arrow`. All four exist because a quiet addon and a broken one look identical from outside.
- **The Codex on the web**, generated from the text the addon already ships.

### Fixed — routing, most of it failing silently

- **The Harandar portal advice pointed at open water.** The coordinate was inherited from a bulk
  import on 15 May and never measured; the portals are inside The Den, on a different map.
- **A portal on a rare or treasure route left TomTom with no arrow at all.** Those routes clear
  `ns.lastTarget` by design and the restore only knew about that field — so for every TomTom user
  the route ended at the door.
- **An arrow was drawn pointing straight up when there was no direction.** Three textures make
  that arrow and only one was being hidden.
- **No answer at all to "how do I get to Midnight" from outside it.** Now names the player's own
  capital — no per-capital coordinates, so nothing to re-measure when a portal moves.
- **A portal route did not end when you went through the portal**, so the addon turned you around
  and planned the journey home.
- 🔴 **Canvas 2576 carries Silvermoon, Voidstorm and Harandar side by side, and six places read it
  without the x** — answering "Silvermoon" while the player stood in Harandar. The worst decided
  which rare list to watch: on two thirds of that map, nearby rares matched nothing, with no alert
  and no error. Found by sweeping every use of that map id after the fourth separate report.

### Fixed — smaller

- `GetItemCooldown` is removed in 12.1.5 and was called bare three times; guarded, with a fallback
  that is now actually reachable (it sat *below* the line that would have thrown).
- The CI mailed Rob about 378 findings that did not exist, and the first fix triggered no run at
  all because the workflow did not watch the file it had just changed.
- The level warning's upper bound is gone: "80-88" is the levelling band, and a player at 90 is
  still there every week.

## 3.7.3

📌 **A patch, not a minor — Rob's call again, 31 aug 2026.** I put the choice to him as 3.7.3
versus 3.8.0 and he picked the patch. It is the right read: one piece of genuinely new content
(the three enchant families) against a list that is otherwise entirely "it did not do what it
promised". ⚠️ Worth noting the precedent cuts both ways — 3.3.0 was also a correction release
and took a minor. This is a convention, not a rule, and it is Rob's to set.

### Fixed

- **The profession advisor was silent for entire professions.** Twelve route steps across five
  professions named a node as though it were a tab; Blizzard's API calls a node a *path* and
  reaches tabs another way, so those steps matched nothing — and one unreadable step abandoned
  every step after it. All eleven professions verified against a real client
  (`tools/audit_routes_vs_client.py`, 0 mismatches), captured over four characters.
  🔴 `Lasting Leather` is a **tab** in Leatherworking and a **node** in Skinning, which is why
  no amount of reading guides could have found this.
- **The advisor silently picked one branch at a fork** and it read as the answer. It names every
  option now. Enchanting gained a section on the three enchant families; Mining's chapter gained
  its own missing first step.
- **deDE, frFR, esES and ptBR delve tips were machine-translated** and rewritten from the English
  by language experts. Measured faults included inverted wipe-risk advice in two languages, a
  boss name rendered as "my power", and *delve* appearing as five different words in one file.
  Zone names now follow the player's own client.
- **ptBR called the companion Valeera**; she is **Valira Sanguinar** there. Measured in DB2 with
  a positive control. de/fr/es/it were checked too and correctly keep Valeera.
- **Five spell placeholders had no IDs** and printed as bare lowercase text. Each new ID is tied
  to the boss that casts it — two of the three IDs Icy Veins publishes are the wrong caster.
- **One English sentence was ambiguous enough that two translators read it oppositely.** Settled
  from scenario data: the Galvanic Rifle is a weapon, not a verb.
- Overlapping text at the bottom of Professions → Overview; *Deathholme* → **Deatholme**.

### Added

- `.github/ISSUE_TEMPLATE/bug_report.yml` and `config.yml` — reporting a fault gave you a blank
  box before, which fits nul issues in four months exactly.
- Lint check [17]: GitHub issue templates must parse. It caught a bug in itself on its first run.

## 3.7.2

⚠️ **v3.7.1 EXISTS AS A TAG AND WAS NEVER RELEASED.** It reached CurseForge and sat unapproved
while Rob walked into a Timewalking dungeon and hit the combat-log error below — twenty-three
sessions old, fixed and confirmed within the hour. Nobody had 3.7.1 yet, so pulling it cost
nothing and saved everyone a second update. The tag is left where it is: moving a pushed tag
means nobody can tell later which code v3.7.1 held, and the packager may or may not re-fire on
it. Counting forward is cheaper than being clever.

📌 **A patch, not a minor — Rob's call, 29 aug 2026.** I had this as 3.8.0 on the grounds that
the Tier Sets page visibly changes: it gained the five piece names, swapped bonus links for
bonus text, and grew an empty state. His answer was "er is niet iets groots bij", and he is
right about the shape of it: not one new feature ships here. Every line below is either a
thing we had told players wrong, or a sentence moved to where it can be read.

- 🔴 **`TierSetData.lua`'s two tables are DELETED, not refilled.** `TIER_SET_BY_CLASS` (13 names) and `TIER_SPEC_BONUS` (~38 spec entries) came from a Wowhead 12.0.7-PTR datamine researched 16 June — Season 1 — and were still being shown as this season's truth on 28 aug, a week into Season 2. Rob and Carola could not make sense of the page; the reason was that we named the wrong set. A table keyed to a season rots every season, and this one had rotted three times unnoticed. Rob's call: remove it rather than refill it.
- **`ReadWornTierSet` reads the whole thing off the player's gear**: set name, count, all five piece names and both bonus texts, already translated by the client. Measured on his Shaman before a line was written. ⚠️ The trap it caught: at 3/5 the EARNED 2-set bonus renders with its `(2)` prefix simply absent while the unearned 4-set keeps its own, so a parser matching `^%(2%)` silently finds nothing and hides the active bonus forever. Bonuses are matched on `Set:` and which is live comes from the count.
- ⚠️ **What that deliberately no longer answers:** worn gear tells you which set you are WEARING, not which set is yours this season — Rob's Shaman wears last season's tier, so his gear says "Mantle of the Primal Core". There is no client source for the other question. Written into `TierSetData.lua` along with the instruction not to reintroduce a table to close the gap.
- 🔴 **`fill()` was undoing the "do not translate proper nouns" rule on every load, and following the rule could not stop it.** It replaces any value identical to enUS, because the packs copy every English string at load and an `is it nil` test could never fire — that test rescued ~400 real translations per language and has to stay. It also cannot tell a placeholder from a key left English ON PURPOSE: `itIT.lua:1012` correctly kept "Veteran of the Dawn" and `Translations2026.lua:7376` turned it into "Veterano dell'Alba".
- **So intent became data.** `Locales/KeepEnglish.lua` holds keys Blizzard owns in every language, plus a per-language half for answers that differ; both fill files consult it and **lint check [15]** fails when a pack carries a different value. Verified by breaking one value and watching the check fire, then restoring byte-for-byte — a check that reports zero proves nothing.
- **Crest ranks are English in `nlNL`, and that is a rule rather than a preference.** Carola went looking for "Kampioen crest" and found nothing: there is no Dutch WoW client, so a Dutch player always reads *Champion Crest*. ⚠️ Explicitly NOT decided for esES/ptBR/itIT, which translate it today while deDE/frFR do not — that needs someone running those clients. To #translations.
- **`DAWNCREST_TIER_ADVENTURER` split into a name and a hint.** "Adventurer (green)" was a name Blizzard owns plus a clarifier of ours, and the guard compares whole strings, so listing it fired on the CORRECT Dutch value. Loosening the check to a substring test would have let "Avonturier (groen)" through everywhere. Packs were cut mechanically at the parenthesis — nothing translated, only moved.
- **The "other continent" sentence moved from the arrow's label to chat** (`NativeArrow.lua`), announced once per target and never from inside an instance. It named the flight point to head for and lived on a label that is hidden whenever TomTom draws, so no TomTom user has ever read it — the same rule CLAUDE.md added on 19 aug for the rare arrival hints, third instance. ⚠️ **Unverified in the wild:** Rob routed to The Coiled Isle and the travel plan solved it first, publishing the portal on his own map as the target. It is a fallback, not a main path.
- **`translation_todo.py` was blind to 901 keys** — it read `Locales/enUS.lua` with a leading-tab pattern, so eleven merge files were invisible and `--prefix DELVE_STORY` answered "no strings found" while there were 48. It asks the loader now (the same `--dump` the drift checker uses) and `--since` diffs the whole `Locales/` directory. It also stopped counting deliberate English as debt.
- 📌 **"Two counts for the same number" settled.** The loader sees 3501 enUS keys and the files spell out 3498: nine `LOCALE_NAME_*` keys are built at runtime and no static parser can ever see them, and four keys sit in packs, never reach enUS and are requested nowhere. Those four are left in place — `PGUIDE_BTN_WOWHEAD` carries four translations and discarding those is not a cleanup decision. ~16 of the linter's own gap remains unexplained and is recorded as such.
- 🔴 **An SMC pin told Rob "you cannot use this yet" about a portal he was walking through — and the API was never the problem.** The lock is `C_QuestLog.IsQuestFlaggedCompleted(96004)`, computed in `BuildSMCCityGuidePanel` and stored on the point; that panel builds ONCE per session (`_mhSmlBuilt`), so a read taken before the quest data loaded stood until logout. ⚠️ I was one edit away from swapping in `IsQuestFlaggedCompletedOnAccount` on a warbound theory. `/mh questgate` settled it on his client instead: per-character **true**, account-wide **true**, id correct. A right function, cached at the wrong moment. `SMCPinLocked` now asks at hover time, `SMCApplyPinLock` keeps styling and tooltip from drifting apart, and `MH_RefreshSMCPinLocks` re-applies on refresh. ⚠️ nil/false/errored all mean "do not claim it is locked": telling someone they cannot do a thing is the expensive mistake.
- 🔴 **The death recap no longer asks for the combat log on a build that has never said yes.** Rob's twenty-third session of `ADDON_ACTION_FORBIDDEN`, this time in Timewalking. Remembering refusals per difficulty had stopped the repeats for difficulties already met and still charged one visible error for every new one. ⚠️ **The per-difficulty model was not clumsy, it was wrong:** `/mh death` shows refusals at difficulty 24 (Timewalking), 17 (LFR) **and 1 — Windrunner Spire, an ordinary Normal dungeon**, while `cleuAllowed` was empty for build 120100. It is not a property of certain content; the log is shut. `CLEUProvenClosedThisBuild()` now stands down before `RegisterEvent` is ever called. Confirmed in the wild: the next Timewalking dungeon was silent.
- ⚠️ **`cleuAllowed` had to become build-scoped for that gate to be trustworthy.** It was keyed by difficulty with no build, so a success recorded on 12.0.7 would have claimed "it works here" on 12.1 and kept us trying forever — failing in the one direction nobody would notice. Both tables reset on a patch, and the FIRST refusal on a new build still costs one attempt, because without it we could never learn the door had reopened.
- **TomTom v4.3.9 (29 aug) checked against our integration:** `AddWaypoint`, `ClearAllWaypoints` and the `TomTomCrazyArrow` frame all unchanged, and the new arrow themes create textures on the same button rather than replacing it, so the stand-down still works. Their embedded HereBeDragons update passes us by entirely — we removed that dependency on purpose.

## 3.7.0

- 🔴 **The right-click dispel never worked, and 3.6.0 shipped it announcing that it might not.** The button carried the spell ID; for a spell a spec replaces — Purify on a Holy Priest — the base ID resolves to nothing, so the click cast nothing and reported nothing. `CastableForm` now passes the NAME, as HexBreak does (`Core.lua:1731`). ⚠️ This is a deliberate exception to this repo's own "cast by ID, never by name" rule, which stays everywhere else: a renamed pet breaks a name, and a spec-replaced base ID breaks an ID. Different failures, both real. Rob confirmed dispel *and* purge in a live dungeon.
- 🔴 **What actually found it was elimination, not thinking harder.** Four clicks — left/right × red row/plain row × in/out of combat — killed three standing theories in ten minutes: the glow eats nothing, combat is not the cause, and the star-prefixed attribute form resolves fine. Everything before that was explaining behaviour nobody had bounded. **And the answer had been in HexBreak the whole time**; that file was opened three times, once per question, and line 1731 was there on all three visits.
- **Range fading** (`PartyTargets.lua`): a row dims when your dispel cannot reach that unit. Measured with the dispel itself rather than a stand-in spell, so it inherits the real range including talents. Method is DandersFrames' `Features/Range.lua`, which is Grid2's — phased first, then `C_Spell.IsSpellInRange` (normal booleans, not secret values), then `CheckInteractDistance` with the out-of-combat leniency both of them gate the same way. Every unknown resolves to full brightness: a wrongly dimmed row says "do not bother" about someone you could have saved.
- **A row for the player**, gated on actually having a dispel. Rob asked whether it could appear only when something is dispellable; detecting that is possible (your own auras stay readable), showing it is not — a secure frame cannot be shown or hidden in combat, so the row would arrive after the fight. Having a dispel at all changes only on a spec or loadout swap, neither of which happens in combat, so that gate is safe. ⚠️ `UNIT_AURA` was registered for party1-4 and not for `player`; without that the new row's indicator would only have updated when somebody *else* gained an aura.
- 🔴 **And that row shipped broken to Rob within the hour: it drew BELOW the panel.** The panel is exactly as tall as it has visible rows, which works because absent members sink to the bottom and the visible ones stay packed. Pinning the player to index 5 broke that promise for a party of two. It takes the first free index now. Built and tested against four followers, where index 5 is accidentally correct; two people knocked it over immediately.
- **A click no longer waits for you to stand still** (`Delves.lua`): a full refresh is deferred while `GetUnitSpeed("player") > 0`, which is right for currency/quest/POI bursts and wrong for something the player just pressed — and on a flight path you never stop, so the Delves sections stayed shut until landing. Clicks carry a `userAction` flag that skips the move-defer and keeps the 0.8s throttle. Set before the `pending` early-return, or a click landing on an already-queued run is swallowed silently.
- **The Tier Sets page says its data is Season 1's**, because it is: `TierSetData.lua` names and bonus IDs come from a 12.0.7 datamine researched on 16 June. The footer used to hedge ("may still be last season's"), which was honest before anyone checked and too soft afterwards.
- 🔴 **Season 2 DOES have tier sets — that conclusion was one step from being recorded backwards.** Three measurements all said no set pieces in the raid: none in the journal loot table, no set entry under Ula'tek, identical lists per armour type. All three are what a token system looks like from outside. Bosses drop tokens; Kirana next to the Catalyst trades them (official patch notes). **The tokens were in our own capture** — Venomwoven/Venomcured/Venomcast/Venomforged, five each plus the omni `Slumbering Coil Curio` (270909) — and the analysis discarded all fifty slotless items because a token has no slot.
- 🔴 **`ReadItemSetLine` was declared broken on a control that was not one.** The 25 Aug run read 115 journal items, saw no set line on any, and concluded the reader was blind — with The Voidspire as the positive control, "a Season 1 raid that certainly had tier sets". Midnight's sets are token goods, so neither season's set items are in journal loot at all: those 115 were never set pieces and every "no" was correct. `/mh setline` now runs a real positive *and* negative control; measured 28 Aug, the reader works.
- **New diagnostics:** `/mh setline` (above), `/mh tierscan` (raid loot per class, since clearing the class filter is what hid the tokens — with a printed item count per class so an ignored filter is visible instead of believed), and `/mh range` (what the fade decided and why).

## 3.6.0

- 🔴 **Valeera: kills feed her, and we said they did not.** Rob measured +104 standing from a run with no qualifying loot at all. The popup said "picked up", full stop, so anyone who followed us skipped packs for nothing. `LogLootWindow` now records `ambiguous` when a window holds more than one candidate, because a gain that cannot be attributed must not be attributed.
- 🔴 **The Catalyst inherits your stats since 12.1, which inverts the old advice.** Blue post (18 jun) and the `Venomblight Manaflux` tooltip (currency 3465) both say so. It used to stamp fixed stats on whatever you fed it, so converting a badly rolled leftover was the clever play; now a bad piece comes back bad, permanently. The tier guide leads with the CHANGE rather than the current rule — someone told only what is true today learns a rule, someone told it changed re-examines what they already do. ⚠️ Blizzard writes "certain special cantrip effects"; the hedge is kept. `TierSet.lua` itself was never the gap — the text lives in the locale, which is why a grep of the module reported one.
- **Manaflux is per character, cap 8** (`VENOMBLIGHT_MANAFLUX = 3465`). Assumed account-wide from a single data point; Rob's own tooltip disproved it. Stored as `nil` rather than `0` when unknown, so "no data" and "none left" stay distinguishable. The counter went into a row tooltip first and he could not find it — it is in the account summary block now.
- **`/mh stats`** (new, `Modules/StatCoach.lua`): the curated per-spec order from `vault_stat_priorities.json` had been driving the Vault advisor for months and the only thing a player ever saw of it was one line of jargon. Mastery text comes from the client, per spec, already translated — forty descriptions we would otherwise have to maintain. Measured on live: `C_SpecializationInfo.GetMasterySpells` does not exist, `GetSpecializationMasterySpells` does; the loser is deleted rather than kept "just in case". Equal weights share a rank, because a number is a claim and haste = crit for Elemental.
- **Party targets dispel and purge** (`PartyTargets.lua`): the row is split into two secure buttons — left half the member (right-click dispels him), right half his target (right-click purges it). Rob's own observation: the screen was already in two halves, only the click areas were not. Blizzard draws the red via a `CustomAuraContainerTemplate` on `HARMFUL|RAID`; we never read the aura, which is what makes it legal in 12.1.
- 🔴 **And the artwork took four attempts, all the same mistake.** Icon-sized, then hung on a zero-sized slot, then raised eight frame levels — each moved the art while leaving it anchored to a frame Blizzard controls, and each drew a 2px line. The measurement that ended it: at paint time everything is already right (`slot 0x0 -> 362x22`, level 9 against panel 1, no swallowed error), so the container shrinks *afterwards* and `SetAllPoints` follows it down. The art now takes its rectangle from our own panel and only its PARENT stays the slot. **When geometry is correct as you set it and wrong when drawn, remove the dependency instead of moving the art again.**
- 🔴 **Sizing the slot to the row kills every click**, twice discovered. It covers the secure button and `SetMouseClickEnabled(false)` does not survive the engine showing it. The art sits on a mouse-disabled canvas parented to the slot; the slot keeps whatever size Blizzard gives it.
- **`/mh glow test` and `/mh dispeltest`**: three failed builds cost a `/reload` each *plus* a boss that might not cast anything relevant, while the answer was visible standing still. Both say out loud what they do NOT cover — the glow test cannot make Blizzard show a slot, and `dispeltest` cannot manufacture a secret value, so it says so instead of faking one.
- **A ritual site is a group with nobody in it, and a scenario that is not a delve.** Three modules asked a question whose usual answer is right everywhere else: `IsInGroup()` returns true there (measured: `allyPresent=false, IsInGroup=true`), so BUFF ALLY appeared with no one to buff; rituals are scenarios, so Valeera's window stayed open saying "This delve"; and the route arrow hung in the air at 248m. The arrow is now HIDDEN inside instances, never released — clearing a route on a zone change is the bug `NativeArrow` was rewritten to stop.
- **Season stats printed two of five counters** and the missing three read as "not tracked" rather than "zero". All five print, in words rather than variable names. The command list also pointed "Season stats for this character" at the developer diagnostic; it names `/mh season stats` now.
- **Windows honour their own settings** (thanks **AndyMM22**, PRs #1 and #2): the boss window ignored its off switch outside dungeons, and a group member's request opened the consumable board regardless of the receiver's choice. Four panels stopped working while hidden: 0.060 → 0.003 ms per frame idle.
- **Every dialog can dock to the main window**, with a button to release, and drag-to-release because a window that follows the cursor while still counted as docked snaps back later. The share/copy dialog predated `DialogPopup` and had never registered, so it had been missing Shift+scroll scaling all along — one line, five windows.
- 🔴 **Four EditBoxes could keep the keyboard after closing.** Found by reading WoWNext's 2.0.3 hotfix, whose own note is the useful half: *"No WoWNext key binding to A was found; the issue was caused by retained EditBox focus."* All twenty of our boxes call `SetAutoFocus(false)`, which stops them TAKING focus and does nothing about giving it back. Rob has never lost a key to it; it was latent.
- **`|c%x+` is greedy and A-F are hex digits**, so the colour-strip in `CurioExplain` ate the start of the highlighted word. Proven outside the game: `Blood Shield` → `lood Shield`, `deflect` → `lect`. Exactly eight digits now, as `DelvePartyShare` already did.
- **48 delve story variants** (`DelveStoryData.lua`, from DB2), where Collegiate Calamity alone had three and the client already knew four. ⚠️ Our hand-written list was never the source — the delve POI carries `Story Variant: <name>` and Rob's SavedVariables held eleven measured ones.
- **Translation drift is measurable** (`tools/check_drift.py`): `ns:L` falls back to enUS when a key is MISSING, never when it is present, so correcting an English sentence leaves five packs answering the old question. Seven keys were loose, `VALEERA_RUN_FMT` among them — still carrying the claim withdrawn on 20 aug. ⚠️ The checker does not read Lua: a static parser was wrong three times while it was being built, and `locale_probe.lua` contradicted it every time. Four wrong `SET_CONSREADY_TOGGLE_TITLE` translations were DELETED rather than left standing; a missing key falls back to the corrected English.
- 🔴 **`UNIT_SPELLCAST_INTERRUPTED` was measured, and 18 aug still stands.** CastBreaker builds an interrupt history on it, so the closed question was reopened rather than defended. 658 events on live: your own interrupted casts are readable (`Smite`, `Holy Fire`), every enemy's is `SECRET` on nameplate, party and targettarget, and `interruptedBy` is nil in all 658. Their history cannot work on this client.
- **Secret-value guards** in `GroupBuffs` and `CombatSafety`, prompted by CastBreaker throwing `attempt to compare local 'matches' (a secret boolean value)` 145 times on Rob's screen. `pcall` is not the guard — calling is allowed, comparing throws. An unreadable "is he dead" now counts as alive, because dropping a member we cannot read would turn "3 of 5 buffed" into a confident "3 of 3".
- ⚠️ **Left open deliberately:** one clean right-click on a RED row, with no other key pressed, has never been done. The cast log records every spell from any source, so a run of `Dispel Magic (528)` during a boss fight proved nothing about which button was clicked — a conclusion drawn from it, and retracted.

## 3.5.0

- **All five packs completed**, ~30k characters each: the professions course, the Codex, dungeon and delve guidance, the academy, the commands and the achievement text. Split across per-language commits so a single language can be reverted without touching the other four. ⚠️ The linter's parity line reads 89–91% and that is not the gap it looks like: 311 of the ~300 remaining keys per pack are `CHANGELOG_*`, English by design. Measuring sentences instead (≥4 real words) leaves **zero** in all five — the last one was `WAY_PORTAL_HINT`, written the same evening and translated before the tag. The rest are stat names, `DPS`, `Flask` and format strings.
- **Game terms checked against Blizzard's DB2** (`wago.tools/db2/<Table>/csv?build=<build>&locale=<code>` — build-pinned, no rate limit, and harder than Wowhead because it is the client's own table). Four were wrong: itIT called Deftness `Destrezza` where the Italian client says `Velocità`, and `Crafting Details`, `Patron` and `Recipe Difficulty` sat in English inside translated frFR/esES/ptBR sentences.
- ⚠️ **A present key does not fall back, so correcting enUS silently leaves five packs wrong.** Seven strings were stale, including the work orders chapter still claiming four public orders *per day* in five languages — the exact error 3.4.0 announced fixing — and the Alchemy and Herbalism chapters still describing the routes 3.4.0 replaced. This is the failure mode to watch after every content correction: `fill()` in `Translations2026.lua` is fill-only by design and cannot repair it.
- **`tools/translation_todo.py` now asks the resolver, not the file.** It runs `locale_probe.lua` and reads what `ns:L` returns per language. It also gained `--prefix`, to finish an *area* rather than a release — the `--since` question is blind to strings older than the tag, which is how 46 professions strings sat untranslated behind a report of "complete". And a `SETTLED` table records which strings are English on purpose with the reason for each, because a verbatim English copy and a missing translation are indistinguishable from the resolver's side: that ambiguity produced a "400 characters remaining" report where all 18 keys were already correct.
- **`Modules/ValeeraProgress.lua`** (new): delve-only popup on `C_GossipInfo.GetFriendshipReputation(2744)`, name-checked against "valeera" rather than trusting the ID alone. Reports bountiful XP measured from the player's own last 8 runs — kept as recent samples rather than a running average, so a changed rate shows up instead of being diluted.
- 🔴 **The run estimate was CUT before release, and the premise was false.** It said "only Bountiful delves add to it (measured 2026-08-20)" and turned the remainder into a number of bountiful runs. Rob disproved it from in-game: a level 3 delve, not bountiful, gained Valeera reputation — less than a bountiful run, but not nothing. The 20 aug check had confirmed that bountiful delves DO feed her and concluded the others do not: absence inferred without a positive control, the project's most-repeated mistake, shipped in six languages. His second point retired the feature rather than the sentence — he does not believe the per-delve gain is reliably measurable, and predicting from a quantity that cannot be pinned down is false precision. `BountifulStats`, `bountifulGains`, `enterSnapshot`/`OnLeftDelve` and the `IsDelveBountiful` hookup are all deleted rather than patched; dead bookkeeping nobody reads is how this rots. One true sentence remains: every delve adds to it, bountiful ones add more. ⚠️ Do not rebuild the estimate without a real measurement: same tier, bountiful and not, several runs, gains written down.
- **The X is a real off switch.** It set `_userDismissed`, which reset on leaving, so anyone who did not want the popup had to close it every single delve — the same "always on screen" complaint the feature was built to answer. It now persists in `ns.db.valeera.off`, `ns.ToggleValeeraPopup` clears it, and closing prints how to get it back, because a setting nobody can find is the same as no setting. The entry snapshot is still taken while hidden, so turning it back on finds a real measurement waiting.
- ⚠️ The reworded strings went into each language's OWN section of `Translations2026.lua`, not a fresh block at the top: `fill()` is fill-only, so an earlier copy wins and silently kills the checked one below (the linter caught it, 10 HARD). It also matters per language — German says `Tiefen`, French `Gouffres`, the rest keep `delve`; one block written in a single sitting would have flattened all three.
- **Travel advice knows about portals.** `ReportTravelHintForWaypoint` asks `ns.BuildTravelPlan` before speaking, so a portal is reported as the first step. `RouteFirstToFlightPoint`'s stand-down re-points the waypoint instead of leaving nothing leading, and `StartLegWatcher()` was extracted so the portal leg arms the same hand-off the flight leg already had. ⚠️ Its `pendingLeg` has no `toName` — that field is the flight-arrival test, and setting it would make the portal leg wait for an arrival that never fires.
- **Two promises to players retired.** `CONSREADY_FOOTER` said bag sharing was "coming in Phase 2" — it shipped in **1.8.3** (`ConsumableReadyComms.lua`, `MHCons` prefix, `CHANGELOG_183_9` announced it). The footer told every player the opposite of what the addon does, in seven packs. And `RITUAL_BOSS_MINDBREAKER_STEPS` promised detail "in the next Midnight Helper update" across 3.2.0, 3.3.0, 3.4.0 and 3.5.0; it now states the actual position and asks for a report. ⚠️ A promise in a locale string has no expiry and nothing checks it — when writing one, prefer a description of the current state over a schedule.
- **Valeera's popup counts what feeds her, measured on 24 aug.** Chunks of Companion Experience (14 ids confirmed in the client via `/mh chunks`; rarity read from the item's own `quality`, never a copied table), Boons, and a 26,000-XP tier of find (`Insect Shedding`, `Rootlight Lamppost`). ⚠️ Extras are counted **by effect**: a loot event containing no chunk that still raised her standing. A name match on "Boon of" would work for one locale and fail silently in five, and an id list goes stale on the next patch. Only unambiguous events count — an event with a chunk in it cannot be attributed, which is the error the first per-item log made (19 chunks and 19 "other sources" with identical amounts, one gain counted twice).
- **The course is one surface.** `ProfessionAcademy` no longer renders chapters; the tick, task and waypoint moved to `ProfessionCourseWindow` via `ns.MH_SetChapterDone` / `ns.MH_RouteChapterWaypoint`. Panel −248 lines; rail, row builder, chapter-position map, seven locals and `PROFACAD_CONTENTS_SHOW/_HIDE` deleted with it. The window's rail now takes 36% of the width (floor 172, ceiling 320) and updates in `OnSizeChanged`.
- 🔴 **`CanSpendKnowledge` had one reader.** The 21 aug fix landed in `ProfessionNextStep` only, so `BuildAdviceLine` still named a root on a fully padlocked profession. Exported as `ns.MH_CanSpendKnowledge`; the node list is suppressed while locked too. **Fourth bug this week from two places answering one question.**
- 🔴 **`ConsumableReadyBoard`: secure buttons were parented to the board.** `ADDON_ACTION_FORBIDDEN` on `CastSpellByName`, latent since 1.8.4 and intermittent because taint depends on what happened to the board before the click. Both button sets moved to `UIParent` and *positioned* from its screen rect (`PlaceSecure`/`PlaceAllSecure`), never anchored — `MissingBuff.lua:606` carries the same warning after paying for it once. ⚠️ Placement runs after `Show()`: an unshown frame has no `GetLeft()`.
- **The Ring of Glory measured end to end** (Tier 11, solo): Crushfoot → Bluegill Brothers (Lurgle + Smurgle + Tagteam) → Brinebeater → Guth'kar the Bound → 3× Arena champion → Drakta. Tip rewritten in 7 languages around "the series varies". Crushfoot CC = measured; the blue-orb towers = three independent player reports, labelled as such. ⚠️ `Soul Cleave` and the pillars are now measured; the Death Grip "break line of sight" line is **removed** as unfollowable solo.
- **Venomfall Deeps shipped** (`8779`, maps 2512 and 2437). The 14 aug note recorded measured absence and named the re-test; Season 2 opened, `/mh atal` was re-run, the client returned it. Both maps carried — the roster is keyed by map.
- **PartyTargets rows are people.** Left targets `party<i>`, right `party<i>target`, both via `unit`/`unit2` on one scriptless button. ⚠️ Rebound together on re-sort. First build had it reversed; Rob tested it in a delve within the hour and the platform convention won.
- `PLAN_ALREADY_THERE` said "close enough that a plan would be silly" when it meant "no travel steps were generated" — 405 yd across Silvermoon is not close. 7 languages.
- ⚠️ **OPEN, unproven:** `OneContainsTheOther` (via `GetMapInfo().parentMapID`) was meant to stop "other continent" firing for Silvermoon City → Eversong Woods. It did not change the message and is currently **inert**. `/mh arrow` now prints both maps, both continent ids and both parent chains so one screenshot names the culprit. ⚠️ Which direction was tested is unknown — from Harandar "travel back" is *correct* and measures nothing.
- **`tools/bash_guard.py`** (new, dev-only): a PreToolUse hook refusing shell commands containing `&&`, `||`, `;`, pipes, heredocs or `python -c` — shapes no permission rule can match, which is why 86% of Bash calls prompted regardless of how many rules existed. Quoted text is stripped before matching so a commit message may contain `&&`. Registered in `AddOns/.claude/settings.json`, which sits above this repo and is therefore not version-controlled.

## 3.4.0

- **Professions 101 became a real beginner course.** Six chapters new or rewritten from the beginner copy in `docs/COPY_*_BEGINNER.md`: quality, the six profession stats, Concentration, work orders, patron orders (split out of work orders — it is the largest weekly Knowledge source, sits at a different place, and carries a timing trap), and making gold. The gold chapter introduces `datedKey`: its perishable half lives in `PROFACAD_CH_GOLD_DATED_202608`, so a re-measurement replaces one string instead of seven language packs. ⚠️ On re-measurement write a NEW dated key and repoint the chapter — editing in place discards the only signal of how old the advice is.
- **Contents rail + a window of its own.** Measured first: 14 chapters, ~32k characters, ~355 rendered lines, roughly thirteen screens. The rail is off by default (`ns.db.profAcadContents`); the window is `/mh course` and a Pop-out windows card. The window renders but does not own — chapter list, ticks, selection and text all come from `ProfessionAcademy`, and `ComposeChapterBody` was extracted out of the refresh loop so both surfaces build the text from one implementation.
- **All ten remaining advisor routes corrected** (Spec 28, on Spec 24 + gamedata build 12.1.0.69382). New schema fields, backwards compatible: `points` (a hint, with the in-game tooltip named as the authority — sources disagreed at every profession, sometimes by a factor of two), `points = 0` (open the branch, invest nothing; satisfied the moment it is unlocked), and `goals`, which shows BOTH branches rather than resolving to one. The old `anyOf` hid the gold-versus-self choice; picking for the player would only replace a coin flip with a guess. `Craftsmithing` removed from Blacksmithing — added in July with a citation that did not cover it. Enchanting's order reversed: disenchanting reads raw Skill and ignores every craft stat, so the first ~50 points we recommended did nothing (Wowhead's own boilerplate table contradicts its own prose — do not restore it). Inscription's double spelling retired: gamedata settles it at trait 109660 `Perfected Products`; the "Perfect …" names belong to its sub-branches.
- **Stopped advising unspendable Knowledge.** `CanSpendKnowledge` in `Profession.lua`: any tab unlockable **or** any root at `activeRank >= 1`. ⚠️ `ShouldShowPointsReminderForSkillLine` is the WRONG function — measured across six professions it returned true where nothing was unlockable and false where four tabs were. And the lock is invisible on the node: a padlocked tab reported `canPurchaseRank`, `isAvailable` and `meetsEdgeRequirements` all true. Found by enumerating `C_ProfSpecs` rather than guessing an API name.
- Corrected: the work orders chapter claimed four public orders **per day** (it is four held, one returning daily) and described one order table where there are two counters — you order at the table, you craft at your own workbench. The node list under the advice line no longer calls itself "your open choices" (they are nodes inside trees, not alternatives, and availability is never checked) and reports `4 of N` instead of truncating in silence.
- New: `/mh fp` and a city-guide button point the arrow at the nearest flight master from wherever you stand. Compares in world yards rather than raw map coordinates, because map units are not square — the shared `GetNearestFlightPoint` comparison is left alone for its six other callers. Silvermoon's two flight masters added to the city guide, built by reading `ns.FLIGHT_POINTS` rather than copying coordinates into a second place.
- **Five language packs had stale copies of seven corrected strings.** A pack that carries a key does not fall back, so German, French, Spanish, Portuguese and Italian kept showing the old wording — including "four per day", and Alchemy/Herbalism chapter text that contradicted the corrected routes beside it (route data has no language). The stale entries are deleted so they fall back to the corrected English. Wrong text in your own language is worse than correct text in a language you can read.

## 3.3.0

- **Corrected: "Knowledge Points are permanent, there is no way to refund or respec them"** in `PROFACAD_CH_TREES_BODY`, all seven languages. Untrue since 11 Aug 2026 — one reset per profession, from Theremis in Silvermoon City, and it also takes back the recipes those points taught. Deliberately rewritten rather than deleted: dropping the sentence swings the text from too strict to too loose, and too loose is the more dangerous error, since a beginner who believes they can experiment freely burns their single reset. The reassurance that survives is that points cannot be wasted, only misordered. A route button to Theremis and a search entry shipped alongside it.
- **Corrected: `advisorRoutes[202]` (Engineering) had Recycling last.** In Midnight recycling is the recipe-discovery engine and stays switched off until points go into it, so our route sent players to a dead end and let them conclude the feature was broken. Moved to the front.
- **Corrected: Leatherworking contradicted itself on one screen** — the route said armour tree first, `PROFACAD_CH_LEATHERWORKING_BODY` said "Learned Leatherworker first". The route was deliberately flipped on 24 Jul and the prose was not, so the prose was the stale half; corrected in all seven languages rather than reverting the route.
- **Three gear slots could never reach a recommendation, and it was the data model rather than a missing row.** Rings and weapons were keyed by secondary stat, which put Eyes of the Eagle (1236059) and the primary-stat weapon proc (1236095) permanently out of reach; the weapon slot is now role-aware via `ns.GetPlayerRoleKey()`. Shoulders gained the Speed / Leech / Avoidance trio head and feet already had (243963 / 244021 / 243991), brute-forced with `/mh item save` over an id range because no readable source carried them. Head completed with Empowered Hex of Leeching. Legs show both kits and both spellthreads and assert no rule about choosing between them — the Agi-versus-Str split some sources publish is not an axis the item tooltips recognise.
- Seventeen flask and combat-potion picks refreshed against the guide already cited, plus seven the checker could not resolve by name. New `tools/check_consumables.py` compares our picks to that guide and reports where ours is not named, so this can go stale loudly instead of quietly. Both vault-stat generators now write atomically.
- Ritual tier item levels restored and measured at the obelisk (T1 215 · T2 231 · T3 244 · T4 259 · T5 268 · T6 275); tier 6 exists and needs six challenges. We had been printing wrong numbers and separately contradicting ourselves about how many tiers there are.
- Withdrawn or corrected: two Codex crest claims that outlived their season, the Field Accolade vendor tracks and their prices, a promised Spark of Radiance (item 232875, ExpansionID 11 — The War Within; Midnight's is Spark of Tides 274476), a weekly the reset routine still sent everyone to after it stopped being offered, and hand-maintained raid boss names, now read from the journal.
- Season 2 delve questline surfaced, which the addon knew about and had never said. Rare arrival hints moved off the arrow label into chat. Balance Druid split by hero talent; Shadow Priest deliberately not split. Stat priorities refreshed for 12.1.

## 3.2.0

- **Corrected, and it was our own claim from 3.1.0**: `DELVE_REWARDS_CAP_AT_8` said tiers 9-11 give exactly what tier 8 gives. True of the gear, false of the crests. Measured on Rob's client with `/mh crest`: a Tier 8 Bountiful run paid **Champion Mistcrest +11**, a Tier 11 run paid **Hero Mistcrest +10**, neither with a Gilded Stash. The in-game currency tooltips agree independently (Champion lists "Delves (Tiers 7 to 10)", Hero lists "Delves (Tier 11)"). The original error was a measurement of the entrance window — which describes gear — quietly widening into a statement about "the rewards".
- New: `/mh crest` — snapshots every currency and diffs them after a run, filed under the tier you name. Deliberately without a name filter: a filter can only ever find the crests you already believe in, and goes blind the moment a patch renames one.
- **Fixed: the consumables check reported "no health potion" to players holding a better one.** Season 2 shipped Concentrated Silvermoon Health Potion (271883/271884) and its recipe *consumes 25* of the old Silvermoon Health Potion, so everyone who upgraded failed the bag check at every dungeon door and silently lost their potion keybind. Both ids of each adjacent pair now count, on both sides — every Midnight flask and potion appears to exist under two neighbouring ids sharing one name, and we had only ever stored one.
- Fixed: `Locales/StartHere.lua` told new players in seven languages that delves come "with **Brann** at your side". Midnight's companion is Valeera, and `CurioExplain.lua` has said so for months. It sat in the first paragraph a new player reads.
- New: the Coiled Isle portal is findable from both ends. A pin in the City Guide's Travel category for the way in, on the measured coordinate (2393, 56.74/67.30, captured standing at Astalor with his npc id 246231) rather than the 55.00/63.40 the Codex published — nearly four points out, which in a city is a different street. A clickable waypoint in the Prey article for the way back (2512, 58.12/48.48). The addon already knew both portals and offered them ahead of flying; it just never showed anyone where to walk.
- **Settled**: the portal is gated on the **quest**, not on renown. An alt at Preyhunter's Journey **renown 0** with the chain completed can use it. The plan recorded in `Delves.lua` was to convert the row to `requiresRenown = { faction = 2808, level = 1 }` on the strength of a guide sentence; that would have hidden the portal from exactly the players it serves. Which quest is the gate is now labelled as still open rather than assumed.
- **Settled**: quest **96466** exists — the client named it "Prey: Anguish Island" three times. Open for three days because two guides had it and our server check denied it. Also found: **92926** "Prey: Astalor's Initiative", in no guide we read.
- New: a button on the Enchants tab that opens the socket window for the slot with the empty socket, and only when there is one. Cisca did not know how to get a gem in, and "socket 1x Eversong Diamond" is a verb you have to already know. `/mh socket` measured first — it reports whether `ItemSocketingFrame` is actually on screen afterwards, because a pcall that does not error proves nothing about a protected call.
- New: rares with a quirk say it in chat when you come within 80 yards — Coin-Eye Skully swims, Farthik appears only after you open the chest. Built twice wrong first: on our arrow's label, which stands down whenever TomTom's arrow is up, and then behind `_mhRouteOwner`, a runtime flag a `/reload` clears. It is a fact about a place, not about a route you started. `/mh rarehint` reports why it is or is not speaking.
- Fixed: the consumables board opened itself in raids, where its five rows can only show five of forty — an arbitrary slice that need not include you, presented as a group overview. Manual opening still works.
- Fixed: from inside a delve the route arrow announced "(other continent — travel back)". A delve's map has no continent relationship to anything outdoors, so an unreachable target there means "you are indoors", not "you are far away". It now says to leave first, and the flight hint stays for the part after.
- Fixed: `BuildTravelPlan` called `GetNearestFlightPoint` without a position, which returns the first stop the faction may use — list order, not distance. Chat and arrow gave two different answers for the same delve. Every plan falling back to flight was naming an arbitrary stop.
- Fixed: the flight-leg decision was made once, when the route was set. Rob set his inside a delve, where there is no flight point to find, so it correctly declined and never reconsidered. It now asks again on leaving an instance.
- New: `/mh portals` — which portals this character may use and why, because withholding one on an unreadable quest flag looks identical to a bug from outside. Uses the game's ready-check textures; Unicode ticks render as empty boxes in the WoW font, which this addon already knew and I forgot.
- New: The Ring of Glory warns that the higher tiers send **three** loose golems, pullable one at a time — two together is two uninterruptible slams. Gnok rising again is now measured rather than borrowed from Method and Icy Veins; Drakta keeps the hedge. Seven languages, including the danger text that had never been translated at all.
- New: the About window credits EXBoss and EXBossData, HandyNotes_Midnight, GTFO and RareScanner, and states plainly that ids and numbers are confirmed against the client before shipping and that no code is used. EXBoss asked publicly to be credited and was the one source we had leaned on without naming.
- Fixed: `Openables.lua` now rescans on `SKILL_LINES_CHANGED` and `TRADE_SKILL_LIST_UPDATE` — a tailoring study book stayed hidden until a reload.

## 3.1.0

- New: a Delve Coach entry for **Venomfall Deeps**, the only delve that had none. Built from Rob's own death rather than from a guide: `1288126` Wrath of Ula'tek killed him from 100% health, his death recap named it Nature damage and marked it Avoidable, and instance **3079** wrote itself into `ns.db.hazardZones` as "Venomfall Deeps" — closing a candidate open since 17 aug on nothing but an ability-name match. The fixed rotation (Noxious Bile, Void Toxin, Soul Extinction, Venom Storm) and the intermission rules come from a community guide and the text says so where a player reads it.
- New: `DELVE_LOOT_TABLE_S2` filled — eleven tiers of end-chest and Trovehunter's Bounty item levels with their upgrade tracks, every one read off the delve entrance window. `C_DelvesUI.GetDelveEntranceTiers()` returns a per-tier `context`, and tiers 8-11 share it; hovering tier 8 confirmed the inference by reading 295/305 exactly as tier 11 had. The tooltip now says outright that tiers 9-11 add nothing.
- New: `ns.LearnVaultIlvlByTier` — the Great Vault column nobody could measure now learns itself from `GetVaultProgress`, which was already reading an example reward's item level and never using it. Stored as a maximum seen, because the vault takes the lowest of your best two activities, and shown with a star.
- Fixed (shipped in 3.0.0): **362** doubled backslashes before `\n` and **116** before `\"` across deDE, esES, frFR and ptBR — raw escape characters on screen, almost all of them in the Role Academy. enUS, nlNL and itIT were correct, which made it one generation run rather than a convention. The first repair attempt assumed two backslashes where there are three and broke all four packs; they were reverted and fixed from the bytes.
- Fixed: esES shipped `ALT_UPDATED_MINUTES` as `__TKHace 0__m` — an unfinished translation marker with the `%d` replaced by a literal zero. Found by lint check `[13]` on its first run.
- New: lint check `[13]` — format specifiers, colour markup and escape sequences in every translated string, checked against enUS. Three distinct classes of breakage found in the two hours after it existed, none of them about language.
- New: deDE gained the entire DPS Academy track, five missing heal chapters and 49 dungeon boss tips (80.2% → 83.0%). Also corrected `Verspottungsschlüssel` — a Schlüssel opens a door; a keyboard key is a Taste.
- Fixed: the i18n audit dropped deliberately-English keys from the numerator but not the denominator, so every pack read better than it was. nlNL is at 100% of translatable keys and was already.
- New: sixteen hazard ids from GTFO 6.8, and `/mh hazards check` — every id in the file put to the client with a positive control that must resolve and an impossible id that must not. All 189 came back named.
- Fixed: `HealerInGroup` called `UnitGroupRolesAssigned` bare and compared the result inside an `if`. 12.1 can return a secret there, and comparing a secret in a conditional throws. Flagged by the API watcher, guarded like its sister module.
- New: `/mh quest` and `/mh npc <id>` — read a quest id from the open window, and ask the client what an npc id is called. Both exist because a guide's id that nobody can check is what quest 96466 has been for three days.
- New: `/mh here` now records the target's npc id, and still inspects the target inside delves that refuse to give a position. `ns.POSITION_BLOCKED` carries 3079: Blizzard blocks coordinates in Venomfall Deeps, measured on the spot, and a silent route arrow there is not a broken one.
- Fixed: the Codex category labelled "Void & Rituals" is now "World content" (`CODEX_CAT_WORLD`, all seven packs, plus a Dutch label). Half of what it holds is neither void nor ritual — Prey hunts, rares, Showdowns and Turbulent Timeways sit there too. Rob went looking for the Prey article, read the button row and walked past it; the same class of fault as the twelve type-only commands on 18 aug and the unsearchable Coiled Isle treasures.
- New: the Coiled Isle portal is explained in the Codex Prey article, with a waypoint to Astalor. Zygor's walked route shows the portal used as an objective of the quest handed out the moment 96004 is turned in, which supports our gate over their travel graph's later one.
- Measured: `C_DelvesUI.GetCurrentDelvesSeasonNumber()` exists and returned 2 with our own season gate independently agreeing — the third correction to that gate, and the first time it was checked against the client. Added as a refusal only, never a grant, for the same reason the M+ season id is.
- Measured: HandyNotes_Midnight 154 against our Coiled Isle data — 22 treasures, 11 glyphs and 10 lore nodes match to the decimal; nine of eleven rares agree within 0.13. Coin-Eye Skully sits 4.4 away and is flagged rather than changed, since their file still ships a memorial coordinate Rob proved wrong in July.

## 3.0.0

- New: `Modules/TravelPlan.lua` / `/mh plan` — the whole way to a target as clickable steps, and `Modules/NativeArrow.lua` now walks it: it steers to the first step on the player's own map, rebuilds the plan on every update so progress needs no tracking, and reports "you are standing on this step" instead of drawing an arrow at someone's feet. All three Amani Windcaller landing spots measured in game (`ns.AMANI_HUBS`), so `ChooseHub` is arithmetic; the hop is skipped when the door is nearer than the NPC.
- Fixed: `BuildTravelPlan` wrote the chosen Windcaller back into its own module-level `LINKS` table, so the first plan any character built stamped that NPC into the data permanently and every later plan on every character inherited it. Found because Rob was standing at the eastern Windcaller and the plan named it for a northern door.
- Fixed: `MapContinent` returning nil was read as "a different continent", and `MHSameZoneOrSub` cut a two-leg journey short at both the start and the end of a leg — the second one let a leg declare itself arrived 1.5 seconds in.
- New: the Coiled Isle's Mysterious Mix Master — ten offerings with three ingredients each in `ns.MIX_MASTER_RECIPES`, verified machine-side (every row sums to three, every column totals ten). One shared Route button in the card header replaced ten identical ones pointing at the same cauldron.
- Fixed: every Coiled Isle treasure was invisible to the search box. `NavSearch` indexed `node.name`, and those hunts deliberately have none; it now reads `ns.AchievementNodeName`, which is the client's own localized name. Seventh instance of that same fault.
- Fixed: the command list itself was unsearchable, and was missing nine features that had shipped months earlier. The five measurement probes moved into a labelled group rather than being deleted.
- New: a red `danger` section in the Delve Coach, used once — The Ring of Glory, where the golem's slam cannot be interrupted and lands underneath you.
- Measured, and it killed a feature: 12.1 gives an addon nothing readable about an enemy cast. The spell id from `UNIT_SPELLCAST_START` was secret 13 times out of 13; sampling all twelve returns of `UnitCastingInfo` over six casts gave name, text, icon, castID, `notInterruptible`, spellID **and both timestamps** as secret, leaving only `castBarID` (a counter) and `isTradeSkill`. With the start and end times secret, even a cast's duration is not a fingerprint. A delve target's GUID has been secret since 16 aug. So `Modules/BracePrompt.lua`, built and measured the same day, was removed rather than shipped as a prompt that could not name what it warned about — the knowledge went into the Delve Coach instead.
- Fixed: `/mh here` threw on a secret string because `type(x) == "string"` is true for one. Root cause was six file-local copies of `IsSecretValue`, none exported; `ns.IsSecretValue` and `ns.CanAccessText` now live in `Core.lua`.
- Fixed: a slash command whose router whitelisted two literal spellings while the handler had learned four arguments, so half of them answered "Unknown command".
- New: two `/mh shots` scenes (Achievements on an expanded card, the Delve Coach on The Ring of Glory). A scene may now omit `tab` and may name a different window as its subject. `/mh keys` and `/mh plan` were on the list and are not shootable: both print to chat, and the rig hides UIParent.

## 2.18.0

- New: `Modules/HazardData.lua` + `Modules/Hazards.lua` — 173 avoidable-damage spell ids across 20 instances, harvested from GTFO 6.7.2 per entry rather than per section header. Every id was put to the client twice with two controls holding (an impossible id stayed empty, our own six DBM ids all resolved) and all 173 came back named. Shown in the Delve Coach and via `/mh hazards`.
- New: hazards are keyed on the instance id the client itself reports, so no zone name is ever typed. Asked what instance 1592 is called, `C_Map` answered "Ny'alotha" — a Battle for Azeroth raid — because GTFO's field is not a uiMapID. Sixteen of seventeen returned nothing and the one that answered was the wrong one, which is the whole argument for `ns.db.hazardZones` learning names on entry. Gnarldor Isle (3038) named itself on Rob's first run.
- Fixed: `IsSeasonLive()` used one timestamp for every region, so Season 2 would have opened about a day early across Europe. It now asks `GetSecondsUntilWeeklyReset` — already regional, already right — and requires a reset on or after the season date. Third correction to this gate: six days early in June, five in August, one day in the EU now.
- Fixed: the same wrong day was written into `RAID_BOSS_NYMRISSA_STEPS` in five languages. Fixing the gate and leaving the sentence would have been worse, since players read the sentence.
- New: `ns.ACHIEVEMENT_HUNTS` gains Soft Underbelly (62601) and Oppose the Foes (63601). Left out on 15 Aug because HandyNotes gave several nodes 10.00/10.00; that was not broken data but a way of saying "no fixed spot" — three of Soft Underbelly's five only exist during the Underbelly Temple Strike, and Ancient Foes spawn where the incursion ends. Every criteria id read from the client and confirmed twice (HandyNotes pairs the same criterion with the same NPC id; Method's eight names match).
- New: `ns.AchievementNodeRoutable` — added before the first coordinate-less node existed, because `NodeWorldPos` reads `(node.x or 0)` and would have pointed the arrow at 0,0 with full confidence.
- New: `/mh keys` and `Modules/CorrosiveCodexHunts.lua` — the four Altar of Corrosion choice nodes behind a treasure hunt, with the item→node pairing, item ids and quest names Method supplies, all attributed. Two sources agreeing (Feather of Tok'jara at 2509 48.46/25.80, now four independent reads) is marked differently from one source claiming.
- Fixed: three multi-return calls guarded as `f and f()`, which yields a single value. The dispel icon had therefore never appeared, the flight banner had never named its destination, and the world-boss fallback ran on every call. Lint check `[12]` now fails the build on the pattern.
- Fixed: `/mh ach id` read `GetAchievementCriteriaInfo` only as far as totalQuantity, so it printed criteria names and never criteria ids — the one number needed to add a hunt. It now captures `criteriaID` (10th return) and `assetID` (8th) separately and writes to `ns.db.achDump`.
- Measured: quest 96466 from Method's portal guide does not exist. Settled not by waiting for the season but by a rival id for the same content — Method's own Prey guide names the follow-up 96528, which resolves ("Prey: Anguish from Beyond"), so "not live yet" cannot explain 96466's silence. The portal gate itself was always on 96004 and never moved.
- Also: `/mh mech` (client-side name check with two controls), `/mh keys` in seven languages, and the Corrosive Codex / Altar of Corrosion split recorded — two systems with two currencies that this addon had been treating as one.

## 2.17.0

- New: `Modules/CurioExplain.lua` — `/mh curios` prints what each Valeera delve curio does, with nothing hardcoded. Ids are resolved through the trait tree (`C_Traits.GetConfigIDByTreeID` → `GetTreeNodes` → `GetEntryInfo` → `GetDefinitionInfo`) and the text comes from `GetSpellDescription` on the player's own ranks. No ranking is offered: which curio wins depends on spec and delve, and nobody measured that.
- Fixed the same async bug twice in one day and wrote down why: `GetSpellDescription` reads a cache, so the first pass printed "(no description)" for eight options. `C_Spell.RequestLoadSpellData` plus a one-second deferred read turns silence into an answer. I had copied that call from my own morning fix without the reason for it.
- New: seven Coiled Isle treasures carry `prereqs` in `ns.ACHIEVEMENT_HUNTS` — the step that unlocks them, with its own coordinates on a clickable button rather than in the sentence. A locked chest with no explanation reads as a wrong coordinate.
- New: `Modules/FlightMapHint.lua` now glows the pin as well as naming it, found through `FlightMapFrame.dataProviders` → the provider owning `AddFlightNode` → `slotIndexToPin`, matching on `taxiNodeData.name`. Matching is by prefix: a node name carries its zone ("Anathos, Silvermoon City"), which is why equality found nothing. Two guesses preceded this — a template name and a lookup route — while a working reference sat on disk.
- New: `/mh mount <text>` asks `C_MountJournal` the way `/mh ach` asks the achievement API, plus Auriferous Venomfang with every id measured on Rob's client.
- New: the Coiled Isle portal pair in `MIDNIGHT_PORTALS`, gated on quest 96004 (title verified against the client, character for character). `PortalUsable` returns false when the flag is unreadable — deliberately the opposite default to the delve chests, because hiding a portal costs a walk and inventing one costs trust in the arrow.
- Measured: quest 96466 from the same guide paragraph does not resolve on this client. Recorded as undecided, not refuted — Method may have tested on the PTR, and a Season 2 quest that has not activated looks identical from here. Re-measure after the reset.
- Fixed: `ns.AchievementNodeName` existed but was called in two of six places, so 22 criteria showed `?` and Route crashed on a nameless node. A helper that is not used everywhere is worse than no helper — it makes the bug look fixed.
- Fixed: the share row's buttons ran past the frame edge. The row never asked how wide it was, and the fix I nearly made — dropping a button — would have been wrong: the Dutch labels are roughly three times the English width, which is why only Carola saw it.
- Fixed: a delve boss GUID is a secret value in 12.x. `type(guid) == "string"` is true for one, so checking `issecretvalue` and then indexing anyway still threw. The flag has to gate the read.
- Also: the delve boss prompt hides after five seconds, and the copy dialog has a size.

## 2.16.0

- New: a chest route inside delves — `ns.DELVE_CHESTS`, 36 Sturdy Chests across 13 maps, extracted from HandyNotes_Midnight and cross-checked against the six coordinates we already shipped in our own tip text (exact to the decimal). A Chests button in the delve coach points the arrow at the nearest one still open and re-points on the quest flag, not on distance. Measured first: `/mh zone` inside Gnarldor Isle reports the user waypoint as refused while world coordinates resolve, which is why our own arrow works there and Blizzard's pin cannot.
- New: `ns.IsDelveChestDone` is three-state. An unreadable quest flag returns nil, never false, so a wrong id costs a chest walked to twice rather than a chest silently hidden — the quest ids come from one addon whose Coiled Isle band was wrong on 13 Aug.
- New: chests are learned from `LOOT_OPENED` on maps we ship nothing for, filtered to GameObject GUIDs so a looted corpse is not recorded as a chest, keeping the objectID. Learned lists announce themselves and never overrule the shipped table.
- New: two-leg travel. `ns.RouteFirstToFlightPoint` sends the arrow to a walkable flight master first and hands over to the destination the moment `UnitOnTaxi` is true — boarding ends leg one, not landing. Narrow by design: different map, a faction-usable flight point where you stand, and not the same stop.
- New: `Modules/FlightMapHint.lua` names the stop to take on `FlightMapFrame` itself, checked against `C_TaxiMap` rather than trusting our own table, with separate lines for undiscovered and unreachable. It only draws; no node is ever selected.
- New: flight points 23 → 649 across 154 maps, joined from Zygor's LibTaxi through LibRover's own name→uiMapID table rather than by matching zone names. One block that did not resolve is reported and dropped. Faction is now stored and filtered; unknown faction still counts as usable.
- New: `/mh binds` exports the player's real bindings — a third source beside the schema and the auto-map, read from the client and never written. Multi-key commands print every key, a key on an empty slot is shown and counted, macros are named via `GetActionText` when `GetMacroInfo` fails, and the Assisted Combat slot is named for what it is (two runs a minute apart reported Frozen Orb and then Flurry).
- New: `Modules/BriefNotice.lua` — a five-second on-screen notice that fades itself and takes no mouse input, for feedback that answers "did my click work".
- Fixed: the Layout tab laid its cards out across `HOST_W` (the keyboard's width) while the host is a scroll child of a narrower panel, so the third column's right-aligned keycaps fell off the edge. `UIPanelScrollFrameTemplate` scrolls vertically only, so nothing could bring them back — and a missing key reads as "unbound", not as broken.
- Fixed: the delve boss prompt hides itself after five seconds instead of sitting over the fight it asks about.
- Also: `/mh ach check` holds every achievement hunt against the client and separates a wrong criterion id from an incomplete node list; it found Showdown Slugger: Naigtal shipping 8 nodes for 10 criteria, closed via `assetID` after the client returned "Slaipaan" for three different criteria.
- Also: the Coiled Isle gains its glyph (63395) and lore (63662) hunts. 62601 and 63601 were deliberately left out — their HandyNotes coordinates are 10.00/10.00 placeholders, and an arrow that points somewhere gets believed.
- Tools: `tools/delve_chests.py`, `tools/flight_points.py` and `tools/keybind_mine.py` all diff against what we ship before printing, and none of them writes to the addon.

## 2.15.0

- New: the two 12.1 delves, for real. Gnarldor Isle and The Ring of Glory in the Delves panel, coach and picker — enumerated from the player's own client via `C_AreaPoiInfo.GetDelvesForMap` after two POI sweeps proved `GetAreaPOIForMap` never returns delves at all (our own eleven were the positive control). Routes with the three Sturdy Chests as clickable waypoints, bosses as multi-source candidates (Drakta confirmed by an actual run), showcase models that fail soft on a wrong id.
- New: Venomous Abyss raid coach filled in — beginner steps for all eight bosses built from DBM's hand-written encounter modules plus the journal, with `{SPELL:id}` links so the client renders names in the player's language and a wrong id shows as a broken link. Where sources disagree the text says so (Blink Nova: run vs stack). A pre-release note sits above the raid until the tips are verified live.
- New: a strip of 3D boss models on the raid page — display ids shipped as client-DB2 candidates and verified the same evening against the player's own `/mh ej save` capture, eight for eight.
- New: Coiled Isle category in the Codex; the Vaults article split into three at its bullet boundaries without rewriting a word, in all seven languages. Every coordinate is a clickable `{WAY:}` link (105 on map 2509, and Szarith on his own map 2613), and the Honored Dead article carries a Follow the route button into the existing Achievements hunt.
- New: the Codex body renders hyperlinks — converted from FontString to the read-only EditBox the other panels use, with the stale-first-measure defence carried over.
- New: coordinate clicks route through `AddSmartTomTomWay` — TomTom when present, else Blizzard pin + SuperTrack, plus the Travel Assistant's portal/hearth advice.
- New: crest bundles that cannot open say why before the click — tooltip shows the season total and explains that spending does not lower it (the cap counts earned; it rises at reset). Fully blocked bundles leave the Openables button; blocked ones sort below usable ones. Cap check asks the game's own `PlayerHasMaxQuantity` OR our earned-vs-max arithmetic — measured to disagree, both run.
- New: Openables reads `hasLoot` from the client as a second net behind the tooltip patterns (the approach every bag addon on disk uses; none ships a list).
- Fixed: the delve coach picker was hardcoded for eleven delves and The Ring of Glory overflowed the frame; height follows the list now.
- Fixed: the Codex intro called itself a "Season 1 handbook" in seven languages, three of which translate the word — one anchor found half of them, the sweep found the rest.
- Fixed: unrecognised delve runs were silently dropped by DelveHistory at the exact moment the client named them; the name is kept in SavedVariables now.
- Corrected: the entrance note that claimed Zygor was ~4 units off — Zygor's coordinate was on map 2509 (inside the Vaults), never a claim about the island. The three real entrances (measured via `GetMapLinksForMap`) stand.

## 2.14.0

- New: `/mh setup`. Laying out your bars was a set of commands run from memory, in the right order, on the right character. Rob cleaned his Hunter while that Hunter was still on account-wide bindings - he had switched his Druid - and his Mage lost eight keys, with nothing on screen naming the set he was on. The panel shows character, class, layout size and binding set first, and every destructive action arms on the first press and acts on the second.
- New: the setup nudge. Opening Midnight Helper on a character whose bars have never been set up shows a card offering to do it, with the wizard one click away. It answers a question Rob asked directly: if he tells a beginner the addon can lay out her spells, where does she go? The condition is measured against our own per-character record of slots we placed, not inferred from bound keys - Blizzard binds 1 through = on a brand-new character, so the first version would have stayed silent for exactly the person it was built for.
- New: the recommended bar layout as an applicable Edit Mode string, with `/mh editmode restore` and a button beside it to undo. Bars 1-8 only, so pet, stance and macro bars are never moved. Refuses when a competing bar addon is loaded, and names the patch a string was exported on - 12.1 verified byte-identical to the 12.0.7 export, so no second copy was needed.
- New: thumb-pad keys 6 7 8 9 0 - onto action bar 8 from the setup panel. The button keeps each key on the button it already occupied rather than repacking the bar; three earlier versions renumbered them and each looked tidier while moving something the player's hands already knew.
- New: a Quick Keybind Mode button, so Blizzard's own hover-and-press binding is next to ours instead of three menus away.
- New: `/mh bar`, a small quick bar, off by default - Midnight Helper, reload, setup, and leaving a party, instance or delve. Leaving a delve needed `C_PartyInfo.DelveTeleportOut`: solo in a delve is a scenario with a group of zero, so there was never a party to leave.
- New: healing potion and healthstone as bindable actions through `CLICK` in Bindings.xml, so they cost a keybind instead of an action bar slot. Nothing bound by default.
- New: `/mh fps`, read-only, using Blizzard's own global strings as labels so they are translated in every language. It distinguishes a setting deliberately raised for raids from one still on its default, because the two look identical and only one is worth mentioning.
- New: a Details! damage meter page on the Platynator pattern - it copies a profile string for you to paste and never imports anything itself.
- New: shift+scroll resizes every Midnight Helper dialog, remembered per window.
- Fixed for 12.1: `C_TaskQuest.GetQuestsForPlayerByMapID` was removed. The call sat behind a `pcall` on a nil field, so it failed silently and the world boss page fell back to a stale cache rather than erroring.
- Fixed: task POI coordinates are expressed in whichever map you queried, not in `poi.mapID`. Pairing the two put waypoints nowhere, invisible until the Coiled Isle became the first zone where the ids differ. A POI belonging to another map is also clamped to the border, so each map is now asked for the bosses that live on it before any border pin is accepted.
- Fixed for 12.1: in combat the client hides some of your own buffs and `GetPlayerAuraBySpellID` answers with nothing rather than refusing - three of five, measured on live. `Aura.HasPlayerAura` returns nil instead of false unless the read can be trusted, so a hidden buff can no longer become a confident "you do not have it".
- Fixed: the Season 2 gate opened on patch day. Its self-learning fallback read "any M+ season newer than Season 1", and that number increments with the patch, not the season - the Currencies page showed five zeroes for Mistcrest while hiding the Dawncrests the player was carrying. It now requires the season start date as well.
- Fixed: the search box never indexed the Addons pages, so searching for the tools they cover returned nothing on pages we built ourselves. Commands are indexed by what they do rather than only by name, and read from the single command list instead of a second private copy.
- Fixed: `/mh apply clean` removed a second binding on a filled slot. A second key on a slot that holds something is a choice, not cruft.
- Fixed: a button's answer went only to chat. The setup panel now shows the result of the last action, including the Edit Mode preset refusals, which previously left the panel looking like a button that did nothing.
- Fixed: the About window credited the wrong authors, in all seven languages.

## 2.13.0

- New: every command the addon has, listed inside it. The Tools page shows all forty in groups with a line each. Most of this addon was reachable only by typing something you already had to know; the linter now fails the build when a listed command is not routed, so the page cannot drift from the code.
- Announced at last: the action prompt (`/mh prompt`). A large icon when your interrupt applies to what your target is casting, and when your target carries something you can strip. It shipped unannounced in 2.12.0 under the rule that nothing gets announced until somebody has watched it work; Rob has now seen both halves fire.
- New: `/mh prompt sound` - spoken, chime or off, for the purge half. Interrupts stay silent by necessity, not choice: `notInterruptible` is a secret value, the icon works only because SetAlphaFromBoolean lets the engine read it, and there is no PlaySoundFromBoolean.
- Fixed: the prompt only re-resolved your interrupt and purge on a spec change, but every purge here is a talent and so are most interrupts - a loadout swap inside one spec left it offering a spell you had just talented away until the next reload. It now also listens to `TRAIT_CONFIG_UPDATED`.
- Fixed: the purge prompt printed "PURGE" over every class's icon. That is the shaman's name for it and our own shorthand for the category - a mage saw it, went looking for a button called Purge, and has Spellsteal. It resolves the real spell name from the id it already had. The ownership check also failed OPEN when `IsPlayerSpell` was missing or errored, claiming the spell for the whole class on the strength of not knowing; it fails closed now.
- Fixed: the purge prompt appeared on friendly players, who always carry dispellable auras, so pressing it answered "Invalid target". It now requires an enemy (`UnitIsEnemy`, not `UnitCanAttack` - a neutral quest giver is attackable too).
- Fixed: only Priest and Mage had an offensive purge listed, so nine classes could never see that half at all. Shaman (Purge 370) and Hunter (Tranquilizing Shot 19801) added, each confirmed by two independent installed addons. Druid Soothe, Warlock Devour Magic and DH Consume Magic stay out, each for a stated reason.
- Fixed: four places split a unit GUID behind a bare `type()` check, which cannot tell a secret string from an ordinary one - two of them shipped, in `RaidCoachData` and `SporefallCoach` on `UnitGUID("boss1")`. Against a boss whose GUID the client hides, that throws mid-fight.
- New: `/mh goto 47.0 62.2 [name]` points the arrow at any spot in your current zone, naming it from our own data when something of ours stands there.
- Fixed: the zone rail in the Rares tab built its buttons once from a snapshot, so a zone registered later listed its rares above a rail with no button for it. It now fills its own gaps on every refresh.
- Removed: `/mh kicks who`. It answered "ON" and could never do anything - Midnight refuses combat log registration to every addon, DBM included (`DBM-Core.lua:1680`). The interrupt card also still advertised it after the command was taken out.
- Ready for 12.1: the Coiled Isle with nine rares - names, npcIDs, coordinates and seven kill-quest ids all measured on the PTR - and Altar of Fangs with beginner steps for all three bosses, written from the mechanics in DBM's own mods. Both behind the patch gate, so nothing appears before the content exists.

## 2.12.0

- New: Party targets, a panel showing every group member and what they are attacking, with their role, class colour and the raid marker on their target. Clicking a line takes that target, in combat too. Draggable, and resizable by width. Off by default - `/mh partytargets` or the Settings page. An enemy target's name is a secret value in 12.x, so the panel shows names it is not allowed to read: no sorting by target, no "three of us are on yours", no highlighting the row that matches you.
- Fixed: the route arrow never appeared for anyone who also had WaypointUI installed. Deliberate once, on the grounds of one guide per screen, but it silently cancelled an advertised feature - and a pin on the ground and an arrow with a distance are not the same answer. The arrow now draws alongside it; `/mh arrow yield` restores the old behaviour.
- Fixed: the route arrow was nearly invisible against dark ground. Its halo was black, which only ever helped on bright backgrounds. A pale glow now sits outside the dark edge, so it reads on both.
- New: `/mh arrow` reports who is guiding you, whether a route ever published a target, and which addon is standing in the way. Standing down on purpose and being broken looked identical from outside.
- New: Stay alive, at the top of the Role Academy's DPS track - your own buttons in the order a fight needs them. Assembled from the keybind role data, so it covers every class, and resolved against your live spellbook, so a spell replaced by a talent shows the name on your bars rather than the one in our table.
- Present but unannounced, because none of the three has been seen working: `/mh prompt` (your interrupt and your purge shown when they apply), the dispel indicator beside a party member, and `/mh kicks who` (naming whoever landed an interrupt). All three are off or silent by default and fail without a sound. They will be announced in the release where somebody has watched them do their job.
- Fixed: the welcome popup promised Alt+M opens the addon. That binding is only applied while the key is free, so for some players the first sentence the addon spoke was untrue. It now points at `/mh` and offers the keybind as something you set.
- Fixed: two Dutch labels said something other than what they meant - the missing-buff marker read "MIST", which is the Dutch word for fog.

## 2.11.1

- Fixed: the crest pages claimed a weekly cap of roughly 100 per colour. There is no such cap - the game reports no weekly limit on any tier, measured 22 July - and the claim had already been removed from the English and Dutch guide text that day. It was still present in the Codex in all seven languages and in the crest guide in deDE, frFR, esES, ptBR and itIT. Removed everywhere.

## 2.11.0

- New: the Season 1 closing checklist tracks what actually expires and ticks itself off - Delver's Journey, the five "of the Dawn" achievements, the three Nullaeus nemesis achievements (61797/61798/61799) and the Prey capstone Preying For Midnight (62351). All four nemesis entries turned out to be hidden Feats of Strength, invisible to a normal achievement walk.
- New: Codex article "When a season ends" under Start Here - gear, currencies and progress tracks at a rollover, written free of item levels and dates so it survives the next flip. It also separates a season change from a stat squish, which belongs to an expansion pre-patch.
- New: measurement tools - /mh ej (boss roster from the Encounter Journal), /mh ach (find an achievement id, including hidden ones, and read its criteria), /mh delvescan, /mh poisons, /mh valeera save, /mh trail.
- New: Valeera's Poisons slot is shown with each poison's own description read from the client. No recommendation yet, because the effect data available to us was tied to spell ids the client does not have.
- Changed: the big 3D boss model in the boss window defaults to off; an explicit opt-in is preserved.
- Changed: Codex articles can carry search keywords, so an article is findable by topic and not only by the words in its title.
- Changed: long diagnostics write to SavedVariables instead of flooding chat.
- Fixed: patch 12.1 no longer errors during delve fights - the combat warning's glow border used a Backdrop whose geometry is a secret value on 12.1. Confirmed on the test realm.
- Fixed: Season 2 data corrected against the client - 14 missing journal encounterIDs filled in, and The Venomous Abyss was listed in DBM numbering rather than fight order.
- Fixed: the death recap remembers a refusal per client build instead of reporting it every session; an accessibility alert could be covered by a toast; the Delver's Journey claimed a finished track was unfinished; a milestone card vanished before it could be read.

## 2.10.0

- New: profession advice on This Week and beside the Blizzard profession window - names the tree to fill, then the exact node once the recommended trees are done, with every open choice listed and what it does (read live from the game, all eleven professions, localized). Build order verified against current guides per profession; corrected Blacksmithing, Leatherworking, Engineering (had no recipe tree) and Inscription.
- New: /mh kp (what weekly Knowledge is readable), /mh nodes (dumps the spec-tree nodes to SavedVariables), /mh crests (crest sources straight from the game).
- New: the Professions course opens each chapter with a plain-language intro and tells you where to click to spend points (Specializations tab); "academy" now finds the course in search.
- New: personal milestones, a Codex tip of the day on This Week, and season counters (groundwork for a look-back).
- New: findability - search results scroll, side panels and the profession course are searchable, and clickable rows in side panels highlight on hover.
- Fixed: the route arrow returns to the route you interrupted after a rare detour - on kill, on someone else's kill, or when the rare is already gone on arrival; it stays on a rare that is still alive.
- Fixed: Veteran crest count was a hundred too high (took the wrong currency id); the weekly essence line no longer poses as progress it cannot read; a non-existent weekly cap claim was removed; three dead "Advice goal" buttons were removed; Jennara Sunglow's location was wrong in seven languages.

## 2.9.0

- New: side panels beside Blizzard's own windows - character sheet (enchants, sockets, tier set, upgrade ceiling), Mythic+ (Great Vault dungeon row), Adventure Guide (tips for the selected boss) and mount collection (wishlist). Draggable, position remembered, /mh panelreset restores them.
- New: /mh tracks - which slots are at their upgrade-track ceiling, and the two routes onward (Great Vault, crafting), including that top crests are earnable solo via high Bountiful Delves and Tier 6 Ritual Sites.
- New Codex entry 'Getting gear crafted' - sparks, crests, missives, placing an order, and the trap that the crafter cannot supply your sparks or crests.
- New: DPS tips for all 43 bosses that have tips (previously tank and healer only).
- Fixed: weekly list now recognises all of Lady Liadrin's twelve pool quests (knew four); Showdown weekly from Riftblade Maella added; single "take me there" arrows clear on arrival.
- Fixed: Mythic+ vault breakdown called runs 'keys' and could print 'Slot 1: 5/1 done'; the dungeon row counts heroic and timewalking runs too.

## 2.8.4

- Fixed: Omnium Folio button opened a Covenant Sanctum when the minimap button was stuck on an old expansion (SetBestLandingPageMode repair on press); and it identified the rune page by its English name, breaking every non-English client.
- Fixed: profession panel showed wrong currency balances and compared them against recipe costs - all fourteen unverified Artisan's Moxie / Unalloyed Abundance ids removed.
- Fixed: crash when opening the profession panel; ADDON_ACTION_FORBIDDEN burst from the death recap in dungeons.
- New: dispel reference for tank and DPS specs; Role Academy DPS content (was absent, and hid a crash); copy button for ritual routes.
- Ritual Sites read as tiers 1-6; Season 2 gates on the season opening, not the patch; M+ interrupt notes name dungeons with no data; consumable board reports what it cannot see.
- Translations: heal-lens, dispel reference, consumable board and Mythic+ commands now in de/fr/es/pt/it.

## 2.8.3

- Fixed: Omnium Folio button could open a Covenant Sanctum instead of the rune window (it read the landing-page frame, which reports Midnight even when the minimap button is on another expansion; now asks the button itself).
- Fixed: Ritual Sites text said tiers 1-5; Tier 6 has been live for a while.
- Translations: heal-lens, dispel toolkit, consumable ready board and Mythic+ commands now in de/fr/es/pt/it instead of falling back to English.

## 2.8.2

- Fixed: profession panel showed wrong currency balances — every unverified Artisan's Moxie / Unalloyed Abundance id removed (three resolved to other professions' currencies, one to a hidden delve tracker).
- Fixed: crash when opening the profession panel; burst of ADDON_ACTION_FORBIDDEN errors from the death recap in dungeons.
- Fixed: Omnium Folio "Open rune window" recognised the page by its English name, breaking every non-English client; no longer reports success when no window opened.
- New: dispel reference for tank and DPS specs; Role Academy DPS content (was absent, and hid a crash).
- New: healer boss tips in Magisters' Terrace and The Blinding Vale, distinguishing cleanse / purge-the-boss / heal-to-full.
- New: copy button for sharing ritual routes.
- Season 2 content gates on the season opening, not the patch landing; M+ interrupt notes name dungeons with no data; consumable ready board reports what it cannot see.

## 2.8.1

- Boss guide opens on the boss you are fighting at the pull, and a button brings it back when combat hides it.
- New: mount wishlist (star mounts in the Mounts tab; "This Week" tracks your picks).
- New: `/mh groupbuffs` (missing raid-wide buffs, honest when auras are hidden) and `/mh pawn` (stat weights as a Pawn scale).
- New: Codex entry explaining gear upgrade tracks; Discord invite in Settings and on "This Week".
- Fixed: phantom "Trovehunter Bounty detected!" popup outside delves; addon icon and minimap button were never drawn; crash when opening the window in delves/follower dungeons; crash in `/mh pawn`; "50%%" in the Dawncrest guide; dungeon lost when changing floors; delve popups in follower dungeons.

## [2.8.0] - 2026-07-16

Know your role — and see how it went. What to press, when to press it, and an honest look at how the run actually went. Plus everything for Season 2, dormant until 12.1.

### Added

- **A toolkit for every role** — the Role Academy now has a spec-aware toolkit for **healer, tank and DPS**, showing the buttons *your* spec has. Healers: healing cooldowns labelled with what each is *for*, a deepened beginner course, and a "what can I dispel?" reference. Tanks: active mitigation + personal defensives. DPS: damage cooldowns + personal defensives. Spell tooltips on hover; the list is filtered to what you actually have (Berserk *or* Incarnation, never both).
- **Death recap** (`Modules/Retrospective.lua`) — in dungeons/raids it names the killing blow plus a lesson, on a readable card. In delves/rituals/follower dungeons — where 12.x forbids addons from reading the combat log — it opens **Blizzard's own Death Recap** (`DeathRecapFrame:OpenRecap`, which does work there), asks once, and is toggleable in Settings or via `/mh death auto`.
- **Tank pull summary** (`Modules/TankPullSummary.lua`) — active-mitigation uptime %, defensive cooldowns used, a nudge when none were, Brewmaster Stagger. `/mh pullsummary` + `boss` / `popup` / `status`. Pulls under 12s are skipped; where auras are secret it says "hidden" instead of a false 0%.
- **Interrupt scorecard** (`Modules/InterruptScore.lua`) — landed vs wasted kicks, with an optional local-only nudge on a wasted kick. `/mh kicks`.
- **Mythic+ gain advisor** — per-dungeon season best and where another key adds the most rating, plus an honest gear pointer (keystone tooltip / Great Vault). `/mh mplus`.
- **Openables** — recognises "Use: Collect N …" reward/currency packs and uncollected cosmetic appearances; hides items whose requirement you don't meet.
- **Keybind coach: stop-toolkit cross-listing** — the interrupt card also lists abilities that stop a cast (stun/silence), tagged with why, while they keep their own key. Blinding Light deliberately excluded (won't reliably stop a cast). Druid forms pinned to the same keys in every spec: Travel `R`, Cat/Bear/Moonkin `Shift+R/T/X`.
- **Season 2 / patch 12.1 content**, season-gated (invisible until interface >= 120100): the raid *The Venomous Abyss*, the lair *The Tidebound Grotto*, the dungeon *Altar of Fangs*, and the full S2 Mythic+ rotation (5 Midnight-native + Kings' Rest / Temple of Sethraliss / Ruby Life Pools). All ids verified against the installed DBM mods and confirmed on the 12.1 PTR.
- **NavSearch `@category` filters + a `/mh` command palette**; translations now route to a GitHub issue form.

### Fixed

- The main window's auto-grow didn't reserve the favourites row, so the sidebar's last tab hung off the bottom edge.
- Codex entries overlapped the next entry's title (block height was measured before the text wrapped).
- **Omnium Folio**: the open button could open another expansion's landing page; it now verifies it's the Midnight Folio, level-gates levelling alts (the unlock quests are account-wide, so an alt looked "unlocked"), and reports through the addon's own toast.
- **Death recap**: no more `ADDON_ACTION_FORBIDDEN` spam in delves/rituals (zone-event bursts are debounced so the instance info settles first), and the restricted card no longer fires on PvP deaths.
- **Interrupt scorecard**: focus/mouseover kicks counted as whiffs (only the target's GUID was stored); the whiff TTS was silently mute (bad argument order). The party-chat shout was dropped — a kick pressed with nothing casting is a wasted global, not a missed interrupt.
- **Keybind coach**: ~13 verified core abilities were missing (JustAC cross-check), and the DPS toolkit listed *Dark Ascension* under Unholy Death Knight — it is a Shadow Priest talent.
- Tank pull-summary popups could swallow a back-to-back second summary (toast id dedupe).

### Changed

- **Lighter, honest data throughout**: every DPS spec's damage cooldowns re-verified against the installed JustAC data (build 12.1.0.68301); ambiguous spell ids (Warbreaker, Convoke, Wake of Ashes, …) are left out rather than guessed.

## [2.7.0] - 2026-07-12

Everyday decisions, made easier — *"is this an upgrade?"* and *"how did that run go?"* — plus a calm on-ramp to the next season and a route arrow that finally guides every route.

### Added

- **Loot upgrade tips** — hover any gear and Midnight Helper says whether it's an **Upgrade**, **Sidegrade** or **Lower** for your spec, with the exact item-level change (same stat weights as the Great Vault advisor). Upgrades also get a green arrow on the bag item. Toggle with `/mh loot`.
- **Season transition checklist** — as a new season approaches, *This Week* shows what to wrap up now and, once the patch is live, how to get ready for the next one. Signal-driven from the client build + M+ season, so it only appears when relevant and never shows a made-up "done". `/mh season`.
- **Post-run scorecard** — one friendly line after a Midnight delve or ritual: your time (with a nudge vs your own average / a record) and deaths. `/mh scorecard`, plus `/mh scorecard detail` for the exact numbers.
- **Season 2 in the Codex** — a reassuring "what a new season means" explainer and a Season 2 glossary (crest, upgrade track, tier set, Catalyst, Bountiful, Nemesis, Lair, start-of-season rescale).

### Changed

- **Route arrow** — Midnight Helper's own on-screen arrow now guides delves, world bosses, the Trading Post, Silvermoon City and more (not just rares/treasures) even without TomTom, and releases on arrival. It's **brighter with a dark outline** so it reads on any background.
- **Find nearest bountiful delve** now measures distance and picks the actually-closest one (it used to return the first in roster order).
- **Lighter at login** — only your active language pack is built instead of all seven, for lower memory use.

### Fixed

- An error could repeatedly appear inside delves, dungeons and Mythic+ (the game hides some aura details in that content, which the accessibility/ritual debuff scans tripped over — *"cannot be indexed with secret keys"*). Now handled quietly.

## [2.6.0] - 2026-07-10

Two new pages — a **Collectible mounts** tab and a **Raids** page — and a beginner-focused pass over the whole window, so Midnight Helper answers *"what should I do right now?"* before it answers anything else.

### Added

- **Collectible mounts tab** (*Me → Collectible mounts*) — a checklist of the 17 new Midnight mounts. A green tick for the ones you own, a red cross for the rest; each shows live progress (renown level, meta-achievement steps, item counts), how to get it, and a floating **3D preview** when you hover its name. Hover a Voidlight Marl line for your balance across every character. Mounts that are pure RNG — a rare drop, a puzzle, a hidden chain — honestly show no progress bar rather than a made-up one.
- **Raids page** (*Codex → Raids*) — boss steps for all three Season 1 raids and their nine bosses, with tank/healer/dps lines and clickable spell links. Boss names come from the Encounter Journal, so they follow your game language. The Raid Coach still opens by itself on a boss pull; this page is for preparing beforehand.
- **"Next up" headline on Home** — the single most useful thing to do right now, with a **Take me there** button and a tally of your weekly progress.
- **Bosses in search** — type a boss name to open its coach steps directly (52 bosses across dungeons and raids).

### Changed

- **Search index** — the *Collectible mounts*, *Raids* and *Pop-out windows* tabs were missing from it entirely; typing "mount" found nothing. Fixed.
- **First run** now opens the Start Here roadmap instead of a tour of the window's buttons, and Start Here leads with its six-step plan (the walkthrough sits below it, collapsed).
- **Home** opens with fewer sections unfolded and packs the folded ones into a tidy two-column grid. Everything is one click away and your choice is remembered. Existing choices are reset once so the new defaults apply.
- **Sidebar** — the Character list is grouped into *Collections*, *Gear*, *Resources* and *Alts & history*.
- **Names** — Home → **This Week**, SMC City Guide → **Silvermoon City**, Launchpad → **Pop-out windows**.
- **Colours** — one shared palette: "done" is the same green and "do this" the same amber on every page.
- **Translations** — everything above is available in German, French, Spanish, Portuguese and Italian.

### Fixed

- Ritual Sites and Void Assaults offered a "pick it up" step at any level, so a levelling character could have been sent at endgame content as the headline action. They are now gated behind max level for that purpose; they still appear in the checklist below it.

## [2.5.0] - 2026-07-09

Adds support for the new **Devourer** Demon Hunter specialization, refreshes consumables for 12.0.7, and folds in the July distribution / onboarding / polish batch.

### Added

- **Devourer Demon Hunter support** — the new Midnight 12.0.7 Void DPS spec (specID **1480**, verified via wago.tools `ChrSpecialization` + an in-game dump):
  - The **keybind coach** maps the Devourer rotation, cooldowns and **Void Metamorphosis** onto your layout. Roles are derived from ClassCodex/JustAC data, keyed by spell ID and scoped to the spec; baseline Demon Hunter abilities apply automatically.
  - The **consumables bar** recommends the correct flask, potion, oil, augment rune and feast for Devourer.
- **Minimap-button toggle** — hide Midnight Helper's minimap icon for a clean minimap; the addon stays reachable from the game's **AddOns compartment**. Open the window any time with **Alt+M**.
- **Auto-release pipeline** — a BigWigs packager (`.pkgmeta` + GitHub Action) builds and publishes the CurseForge zip automatically on a version tag.
- **LuaLS groundwork** — `.luarc.json` + type annotations for editor diagnostics.
- **Guided professions mode** — an opt-in "take you by the hand" wizard (Professions 101 → *Guided mode*) that walks a beginner through learning and levelling any of the 11 professions **one step at a time**, with trainer / Work Order waypoints and a profession switcher. Steps auto-tick from live game state (profession learned, window opened, tool equipped, skill-rank milestones); anything we can't read is a manual *Done*. Step data is derived from the verified `PROFGUIDE_LVL_*` routes; text in English + Dutch (other languages fall back to English).

### Changed

- **Consumables refreshed for patch 12.0.7** — flasks, combat/healing potions, weapon oil, augment rune and feasts re-checked against the current guides (cross-verified across ClassCodex, Icy Veins and Wowhead/Method).
- **Complete addon metadata** in the `.toc` (author, category, website, license, six-language notes) plus an AddonCompartment entry.
- **Leveling tips (80→90) fully translated** into German, French, Spanish, Portuguese and Italian; the delve-count tip is decoupled from a hard-coded number.
- **README** refreshed for interface `120007` and the current feature set.

### Fixed

- Opening **Settings while in combat** (e.g. inside a Delve) no longer throws `ADDON_ACTION_BLOCKED` — guarded with `InCombatLockdown()` plus a message.
- A **Delve crash** from comparing a "secret" `GetUnitSpeed("player")` value on patch 12.x — now guarded with `issecretvalue`.
- A **keyboard-layout tooltip crash** (a `SetText` alpha-argument misuse) on the spell-strip card headers.
- **Beta / Leveling tab toggles** now update the open window live, without a `/reload`.
- Rare/zone data: the Eruundi map-ID conflict and the Asha name were corrected.
- **Delve boss-coach prompt** no longer mis-fires on trash/critters and no longer misses the real boss: it now triggers on the final scenario stage (the boss room) via `C_ScenarioInfo`, with `ENCOUNTER_START` as confirmation.
- **Delve consumables popup** no longer re-appears after the last boss (kept the "already used" state across the `IsDelveInProgress` flicker) and can't show at an open-world boss (`IsInInstance()` gate).
- **Consumable Ready-check** board no longer pops solo in open-world scenarios (allow-list of real Ritual Sites) and no longer re-appears at ritual/delve completion.
- **Ritual Site buttons** always set a waypoint now — an unroutable live quest objective (a scenario/instance map) used to leave the active-site button doing nothing; `AddSmartQuestRoute` now falls back to the target coords, which protects every caller.

## [2.4.1] - 2026-07-05

Moves all settings into the native Blizzard Settings window, expands the achievement metas, and fixes two 12.x "secret value" regressions. Released as a Beta.

### Changed

- **Settings now live in the native Blizzard Settings window** (Game Menu → Options → AddOns → Midnight Helper): searchable, a tooltip on every option, sub-categories, and your **language selector right at the top**. The in-addon Settings tab becomes a **launcher** (eyecatcher + "Open settings" + the Test/Preview/Reset quick actions), since native action buttons assert on client 12.0. Blizzard's own **Defaults** button doubles as "recommended". Per-achievement visibility gets its own subsection. `/mh settings` opens the native panel.

### Added

- **Achievement zone-meta drill-down.** The four zone metas that feed *Light Up the Night* (Forever Song, Making an Amani Out of You, That's All Folks!, Yelling into the Voidstorm) are now expandable (+/−) to show their component sub-achievements with live progress — read straight from the game's criteria API.

### Fixed

- **Missing Buff is back in the open world.** It was wrongly hidden across *all* Midnight zones: the reminder used "is player health a secret value?" as a fallback signal for "are auras unreliable", but health reads as secret in open-world Midnight zones while auras are perfectly readable there. It now trusts Blizzard's authoritative `C_Secrets.ShouldAurasBeSecret()` and only uses the health fallback if that API is absent — so it shows in open content again and still stays quiet in delves/rituals. (Regression from 2.4.0.) `/mh mbuff` now also prints the enabled / auras-secret / health-secret signals for diagnosis.
- **Delve boss-coach prompt no longer over-fires.** It popped when you targeted a neutral quest giver (they're "attackable" too) and re-popped on every random enemy. It now only offers on a genuinely hostile (`UnitIsEnemy`) target, and at most **once per delve**.

## [2.4.0] - 2026-07-05

Adds the Combat Safety cast warning and a delve boss-coach prompt, plus several patch 12.x "secret value" fixes. Released as a Beta.

### Added

- **Combat Safety — dangerous cast warning.** When an enemy casts a spell that targets **you**, a movable red icon with a countdown appears (so you can move or interrupt). Optional **cast bars** show several incoming casts at once, and an optional **voice** speaks the cast's name. All of it is 12.x "secret value" safe (visibility is driven by Blizzard's own boolean/duration APIs, never by reading protected values). Enable and tune it in **Settings → Notifications**; an "only important casts" toggle narrows it, and a Preview button lets you position the icon/bars. Default on (icon); bars and voice are opt-in.
- **Delve Coach boss prompt.** Targeting an enemy in a delve (out of combat) now shows a small **"open the Delve Coach?"** button, mirroring the dungeon boss window — so you can pull up boss tips without opening menus. It hides once you're in combat and doesn't fire for trivial critters.

### Fixed

- **No more `ADDON_ACTION_FORBIDDEN`/taint errors on the reset route.** Accepting a quest from a giver no longer throws a Lua error when the NPC's GUID or name is a 12.x "secret value" (the giver-learn falls back safely and never guesses).
- **Missing Buff no longer spams in delves/rituals.** In content where 12.x hides auras, the reminder could keep telling you to re-apply a buff (e.g. a Shaman shield) it couldn't actually see. It now detects that auras are secret and stays quiet there; it works normally in open content.

## [2.3.1] - 2026-07-04

Hotfix for a combat error introduced in 2.3.0.

### Fixed

- **Missing Buff reminder no longer throws a blocked-action error in combat.** When a maintainable buff dropped or was reapplied mid-fight (for example on entering a ritual), the reminder tried to hide/show its icon while that icon was treated as "protected" — producing an `ADDON_ACTION_BLOCKED` error (and repeated spam). The click-to-cast button is now positioned independently of the reminder icon instead of being anchored to it, so the icon is never protected and can hide/show freely during combat. Click-to-cast (out of combat) still works exactly as before.

## [2.3.0] - 2026-07-04

The biggest release yet: a completely rebuilt Leveling/Layout tab, three new on-screen tools (Missing Buff, Openables, Fast Mark), and full localization of it all.

### Added

- **Leveling tab completely rebuilt around a live keyboard layout.** The old per-class/spec guide (~6,900 lines plus a 5,152-key advisor and duplicate consumables data) is gone. In its place: an ISO keyboard that reads your **actual spellbook** (`C_SpellBook`) and lays out every ability by role, following a single universal keybind standard (**v6**: E=interrupt, Q=movement, Z=minor defensive, C=major defensive, V=dispel/CC, F1=burst; overflow Shift→Ctrl→Alt; AoE as the Shift-twin of its single-target key; F2/F3/F4 self-heal anchors). Coverage is **all 13 classes and 39 specs** via a name→role classifier (~490 entries) built and cross-checked against installed rotation/interrupt/defensive addons. Hand-tuned maps ship for a few specs (Frost Mage, Elemental/Enhancement Shaman, Hunter, Paladin) and act as overrides; every other spec is generated live from what you can currently cast — no wrong or missing spell IDs, and it re-draws on level-up, talent/loadout swap and spec change.
- **Spell-strip category cards** under the keyboard group your abilities (builder, spender, AoE, interrupt, movement, utility, defensive, dispel/CC, cooldowns, self-heals) with real in-game tooltips on each row. Healers get a dedicated **"Single-target heals (mouseover)"** card (click-cast), while raid heals stay on keys.
- **"Consumables & extras" bar** on the Layout tab: a full-width strip of flasks, food, weapon oils/runes, augment runes and other non-keybind essentials with live ready/missing status, plus an "extras only" filter.
- **Missing Buff reminder** (replaces the standalone MissingClassBuff addon). A movable, resizable on-screen icon appears when you can cast a maintainable class buff you don't have active — raid buff, form, shield, weapon imbue, poison, stance, pet, ally buff or Paladin aura. **Click it to cast** (out of combat). Own, Wowhead-12.0.7-verified data across all 13 classes; toggle in Settings.
- **Openables tracker.** A movable button (with count badge and expandable list) for openable bag items — caches, lockboxes, satchels, quest containers. Left-click opens the next one; items you can't open yet at your level are hidden, and a sound plays when a new openable drops. Toggle in Settings.
- **Fast Mark bar.** Quickly mark your target (the eight raid icons + clear), drop world markers on the ground (left-click set, right-click clear, clear-all) and run a ready check. Secure buttons (post-12.0 `/tm` + `worldmarker`), a draggable gold-bordered bar that appears only while you're in a party/raid. Enable in Settings or with `/mh mark`.

### Changed

- **Route arrow shows per-content icon and colour** — rare (red), treasure (gold), achievement (yellow), reset route (blue) — with the target name and distance in the matching colour. If **WaypointUI** is installed, Midnight Helper hands the route to its in-world pin and stands its own arrow down (single guide); with TomTom it stays out of the way as before; with neither, its own arrow guides you.
- **Guides are out of Beta.** The Codex, Guide, Leveling, Macros and Role Academy tabs are promoted to full features (Beta badges removed).
- **Full localization.** All new strings (Missing Buff, Openables, Fast Mark and their settings) are translated into German, French, Spanish, Portuguese, Italian and Dutch.

### Fixed

- **Ritual consumable checks trigger on every ritual site**, not just one hardcoded scenario — so Daggerspine and the other sites now prompt correctly.
- **Treasure toast no longer vanishes** when you move away from a treasure it's already showing.
- **Dungeon boss info opens when you target the boss** (instead of on encounter-start).
- **Route clearing is more reliable across all route types** — internal clears no longer stop a route the player didn't clear themselves.

## [2.2.0] - 2026-07-01

Standalone route guidance — the arrow no longer depends on TomTom.

### Fixed

- **Route arrow works without TomTom.** The whole "arrow survives arrival / advances to the next stop" behaviour was previously TomTom-only; without TomTom you got a single Blizzard waypoint with no keepalive, so it vanished on arrival and never advanced. A new module (`Modules/NativeArrow.lua`) now draws **our own on-screen direction arrow** (rotates toward the target, shows live distance, drag to reposition) and drives Blizzard's native user waypoint + SuperTrack, following the active route lead (`ns.lastTarget`), re-asserting it when the game clears it on arrival, and advancing it to the next open stop — for every route type (Achievements, Rares, Professions/Treasures, Reset routine).
- **Safety net when TomTom's crazy arrow drops.** If TomTom is installed but its arrow is hidden (e.g. an outdated TomTom/HereBeDragons that can't re-point across zones), the native waypoint takes over so you keep a direction. While TomTom's arrow is actually showing, the native layer stays completely idle (no change for working TomTom setups).
- **Rare hunts advance automatically on the native path.** During a Generate Route rare hunt without TomTom, the arrow flows to the nearest still-open rare after each kill, and — like TomTom's cleardistance — when you reach a rare that isn't spawned (no vignette) and aren't in combat, it automatically moves on to the next one and returns to that rare later once it spawns. `/mh skip` (or the Skip keybind) is still there as a manual override. Distance on the arrow can be shown in meters (Settings > General).
- **Weekly/reset route tours every stop instead of sticking.** The route arrow now moves on from any stop (vault, quest givers, ritual/void hub, profession trainers, work-order station) once you accept a quest there or stand on it for a few seconds — so it no longer gets stuck on things it can't auto-verify (Halduron's rotating weekly, a ritual intro you skip, an empty trainer). Every stop is shown honestly in the checklist with its real status; this only affects where the arrow points.
- **Quest givers now track their rotating weeklies automatically.** Midnight Helper learns which quest each giver (Liadrin, Halduron, Aethas) hands out the moment you accept it, so a rotating dungeon-of-the-week no longer shows as "not picked up" — no manual updates needed, and it self-heals every week for everyone.
- **No more arrow flicker on arrival.** When TomTom briefly blanks its arrow as you reach a waypoint, Midnight Helper no longer flashes its own arrow for a moment — it only steps in for a sustained drop.
- **Main window sits above the action bars.** The window now uses a higher frame strata, so your keybind/action-bar buttons no longer bleed through the bottom of it.
- **Clear the active route/arrow any time.** Right-click the arrow, use `/mh clear` (aliases `clearroute` / `stop`), or bind a key (Esc → Key Bindings → Midnight Helper → Clear active route). Fully stops whichever route is running (achievement, rare, treasure or reset) and removes the arrow, TomTom and native waypoints.
- **No more borrowed HereBeDragons dependency.** The Achievements cross-zone re-point (`ForceArrowToLead`) now translates coordinates via the game's own `C_Map` world coordinates instead of a `HereBeDragons-2.0` instance lent by TomTom/HandyNotes — so cross-map routing behaves identically whether or not those addons are present, and can't break on an old library version.

## [2.1.1] - 2026-07-01

Fixes and polish for the Achievements tab.

### Fixed

- **The route arrow no longer disappears** — not on arrival, not when you kill a rare on the way, and not when you cross between sub-zones (e.g. into Slayer's Rise while routing in Voidstorm). Midnight Helper keeps the crazy arrow pinned to your next open treasure/rare itself, translating it onto whatever map you're standing on (via HereBeDragons), so it keeps flowing even without TomTom's "set closest waypoint" option. It also re-points proactively on each map change and on combat-end, and leaves the arrow alone when you're parked on an un-spawned stop (use `/mh skip`).
- The "you're nearly there" rare alert now fires only when you're actually on a rare route, not when you pass a previously-routed rare while heading to a treasure.

### Added

- **Skip the current route target** with `/mh skip` (or `/mh next`) or a new keybind (Esc → Key Bindings → Midnight Helper). Useful when a rare isn't spawned — the arrow moves to the next open one and you cycle back to skipped stops later.
- **Per-card type tags** (Treasure / Telescope / Lore / Rare), an **Elite** flag on the tougher rares (cross-referenced from HandyNotes), and a tooltip hint on the achievements that count toward **Light Up the Night** (Brilliant Petalwing mount).
- **Live Light Up the Night breakdown** under the tab summary: the four zone metas it requires (Forever Song, Making an Amani Out of You, That's Aln Folks!, Yelling into the Voidstorm), each with its own progress, read live from the achievement criteria. Hover a row for an accurate per-criterion checklist (real done/missing status), Shift-click to link, Ctrl-click to open Blizzard's panel, and click the header to preview the **Brilliant Petalwing** mount.
- **Full localization** of the route how-to notes, step labels and chat/popup messages into all seven languages. Treasure/rare/item names stay in your game-client language to match the world.
- **Checklist readability:** zebra striping and a hover highlight make it clear which Waypoint button belongs to which stop. Plus `/mh arrowdebug`, an optional diagnostics log for routing support.

## [2.1.0] - 2026-06-30

A new Achievements tab for Midnight's collectible hunts.

### Added

- **Achievements tab** (Me room): track the Treasures, The Highest Peaks (telescopes), Midnight Lore Hunter and the zone rare-hunter achievements across Eversong Woods, Zul'Aman, Harandar and Voidstorm, with live per-node progress and one-click TomTom routing to whatever you still miss. The arrow auto-advances as you loot or kill, and survives crossing zones, sub-areas and portals.
- **Rare hunters:** every zone's rares (A Bloody Song, Tallest Tree in the Forest, Leaf None Behind, The Ultimate Predator) as a routable checklist — cross-referenced from HandyNotes and verified against the in-game achievement criteria.
- **Per-card renown and collectible.** Each card shows the faction renown the achievement feeds (with your current renown level) and its completion reward — Sootpaw (pet), Pango Plating and the Interdimensional Parcel Signal (toys) and the Vivacious Chloroceros (mount) — with a collected check read live from your journals.
- **Expandable checklists** with a Waypoint button and a how-to tooltip per treasure, plus a step-by-step hint toast for the multi-step ones (urns, orbs, altars, the Peculiar Cauldron grind, …).
- **Tab summary** showing achievements done, collectibles owned, and live progress on the **Light Up the Night** meta toward the **Brilliant Petalwing** mount.
- **Route nearest open** button — sends the arrow to the closest treasure you still need across all tracked achievements.
- **Sorting and hiding:** open achievements sort to the top, completed ones to the bottom; hide finished or unwanted ones from Settings > Tabs or the "all done — hide it?" prompt.
- **Shift-click** a card to link the achievement in chat; **Ctrl-click** to open Blizzard's achievement panel.

### Fixed

- Removed a taint vector (reassigning the `StaticPopupDialogs` global) that could block Blizzard's spellbook from opening on lower-level alts.

## [2.0.0] - 2026-06-25

A major redesign of how you navigate Midnight Helper, plus full localization.

### Added

- **Four-room navigation.** The sidebar is reorganised into four rooms — Me, Codex, Tools and Settings — that filter the tabs to what fits the room you're in.
- **Global search bar** at the top of the window: type a tab, tool or Codex topic and jump straight to it, with a favourites row (the **+**) for one-click returns.
- **Breadcrumb** in the title bar showing your current location, and a **"Read in Codex"** button on tabs that have a matching Codex article.
- **Tools Launchpad:** a single Tools-room page to open every floating helper window (Delve Coach, consumable board, dungeon boss window, curios advisor, ritual boss coach).
- **Adjustable content text size** (A- / A+) in Settings.
- **Gem advisor** alongside the enchant checker: flags empty sockets and suggests stat-matched gems for your spec.
- **Full localization:** the entire addon is now translated into German, French, Spanish, Portuguese, Italian and Dutch (alongside English), including a first-run onboarding tour for the new layout and a Warband Bank explainer in the Codex.

### Changed

- **One settings home.** Every option now lives in the in-addon Settings tab, with Vault and Tabs as their own categories. Right-click the minimap icon or `/mh settings` opens it; the old Blizzard interface panel and the quick-settings popup are retired.
- **The "after the reset" route auto-advances:** the TomTom arrow moves to the next open stop as you claim the Great Vault and pick up your weeklies.

### Fixed

- The Info button now reflects the tab that's actually open.
- More rares show a 3D model preview.
- The profession trainer-weekly hint no longer mentions Enchanting on every profession (the skill-25 note shows only for Enchanting).
- The Profession treasure arrow now survives crossing continents.
- The Tools Launchpad now follows your chosen language (it previously stayed English).

## [1.8.6] - 2026-06-22

### Added

- **Leader can re-open the consumable board for the whole group.** The party/raid leader (or an assistant) can run `/mh boardall` to pop everyone's consumable board at once, so the whole group can re-check flasks, runes, food and buffs on demand before a pull.
- **"Final boss — open coach?" prompt in delves.** If you closed the Delve Coach earlier in a run, a small button now reappears when a boss encounter starts, letting you re-open the coach for the final fight with one click.

## [1.8.5] - 2026-06-21

### Fixed

- **World boss "Warband: defeated this week" now shows on every character** once any one of your characters kills it, using the account-wide quest flag (the same approach that fixed the Omnium Folio alt counter). Previously alts that hadn't looted still showed "not defeated yet". The completing character's name is now remembered account-wide so alts can show "defeated by …" too.
- **Weekly Coffer Shard cap popup now appears only once per character per week.** Previously it could re-appear on every login because the "seen this week" mark was only set when the toast finished displaying; it's now set the moment the cap is detected. (After updating you may see it one more time, then it stays off until the next reset.)

### Added

- **Professions 101 — skill-leveling routes & Work Orders.** Each profession chapter can now show a concise "Skill leveling 1-100" route (Alchemy & Herbalism first, more to follow) with trainer, shopping list and step-by-step skill ranges. Plus a new **"Work Orders explained"** chapter covering all four order types and how to both order items and craft for others.
- **Setting to hide the weekly Coffer Shard cap popup** (Settings → Dungeon). First community request (gadrinonturalyon on CurseForge) — the shard-cap toast can now be turned off.
- **Setting to show/hide the 3D boss model** in the floating boss window (Settings → Dungeon). Turning it off hides the model; takes effect immediately while the window is open.
- **Italian language (itIT).** Full interface and guide translation. Auto-selects on an Italian WoW client (since patch 5.0.4), or choose it manually with `/mh lang it`. Older changelog entries intentionally remain in English (as with the other added languages).

## [1.8.4] - 2026-06-21

### Added

- **Consumable board redesigned to an icon view.** Each cell is now a real item or spell icon with a status badge (green = ready/active, amber = in your bags but not used, red = missing, grey = unknown), stack counts, and buff timers above your own row. Your own consumables are **clickable to use** straight from the board.
- **Raid & class buffs on the board.** Shows Arcane Intellect (Mage), Battle Shout (Warrior), Power Word: Fortitude (Priest), Mark of the Wild (Druid) and Skyfury (Shaman) — only when a provider class is in the group. **Hover a buff to see exactly who has it and who's missing** (the whole group, read directly so it works cross-faction and with multiple of the same class). Your own class buff is **clickable to cast**.
- **Smarter, gap-free columns.** Healthstone only appears when a Warlock is in the group; weapon oil only for specs that use it.
- **Wider trigger + quick access.** The consumable check now also appears when you enter a **ritual or delve** (not just dungeons), and you can reopen the board with a **middle-click on the minimap button** (also `/mh board`).
- **"Not in your bags" tooltip:** hovering a slot you're missing shows the recommended item.

### Changed

- **Food (Well Fed) detection now covers every food** via its shared buff icon, instead of a fixed spell list.

### Fixed

- **Omnium Folio unlock counter is now account-wide** — alts no longer show 0/5 when the rows are already unlocked on your account (also fixes the Folio weekly reminder).
- **Delve/Ritual death counter no longer resets to 0 after a `/reload`** (deaths are now stored on the persistent run).
- **Lua error from 12.x "secret" aura values** when checking buffs is resolved (the lookup is inverted to a secret-safe path).
- **The Catalyst is now correctly named the Matrix Catalyst** (was "Creation Catalyst"), with how to unlock it (Eldara Dawnrunner) and the Dawnlight Manaflux currency; the renown vendors Rae'ana and Sergeant Vornin are clickable waypoints.

## [1.8.3] - 2026-06-20

### Added

- **Consumable ready-check.** When you enter a dungeon, Midnight Helper checks your own **flask, augment rune, combat & healing potions, food and healthstone** (from your bags) and shows the **group's buff status** — all with Blizzard ready-check icons. Run it any time with `/mh readycheck`, mute it with `/mh readytoggle` or the new **settings toggle** (Dungeon Coach). Never-lie: when a slot genuinely can't be read it shows a **"?"** rather than a false "missing".
- **Consumable ready board.** A floating board appears automatically on dungeon entry showing each group member's ready-check icons. It's draggable, **SHIFT+scroll to zoom**, and hides itself when you pull (or after 25s). Open it any time with `/mh readyboard`.
- **Group bag sharing.** Group members running Midnight Helper share their bag status, so you see their **flask/rune/potions/food/healthstone** instead of "bag unknown" (the API can't read other players' bags directly).
- **Daggerspine Point boss window** now opens automatically at each boss stage (Mindbreaker, Selen'vjar), the same as the other Midnight dungeons.
- **Ritual Sites Renown Codex article.** A new world Codex entry explains the **8-rank "Journeys" track**: what each rank unlocks (regeneration orbs, treasures, housing decor, shrines, pets, and the Void-Touched Hawkstrider mount) and why a higher-rank site yields more spoils.
- **Vendor waypoints for the Ritual Sites renown vendors:** **Rae'ana** (housing decor, Dark Obelisk) and **Sergeant Vornin** (pets, Void-Touched Hawkstrider) in Silvermoon are now clickable waypoints anywhere their names appear.

### Changed

- **Consumable check: food added + spec-matched flask/rune.** Food/feast is now part of the check, and your flask and augment rune show **green for the spec-recommended best** and **amber for an alternate**.
- **Omnium Folio tab — "Open rune window" button.** Opens the Folio directly via the expansion landing page, so you can reach it even when your UI hides the minimap expansion button (e.g. Ellesmere UI). Falls back to a hint if it can't open (e.g. in combat).
- **Folio weekly reminder now tells you what this week's Mote needs** — e.g. "collect 8 Ritualized Arcana from Ritual Site elites" — instead of just a generic do-it reminder.

### Fixed

- Consumable ready-check derives each item's buff via the item's own spell, so a missing buff is never reported falsely when the item is on cooldown or the aura name differs.
- **Omnium Folio unlock counter** (and the Folio weekly reminder) now count **account-wide** unlocks. Previously an alt that hadn't personally done the questline showed 0/5 even though the rows were already unlocked on the account; it now reads the account-wide quest state with the per-character flag as a fallback.

## [1.8.2] - 2026-06-17

### Added

- **Omnium Folio tab:** the full patch 12.0.7 rune tree — all five rows and thirteen runes as clickable spell links (hover for the live tooltip), each with a short effect note. A **content-type selector (Mythic+ / Raid / PvP / World)** highlights the recommended pick per row, plus the unlock walkthrough with a **clickable waypoint** to where the questline starts, and a live **"x/5 rows unlocked"** counter from your Folio quest progress. Recommendations are general baselines, not per-spec BiS; the tab appears on clients 12.0.7 and later.
- **Folio weekly reminder:** the Account snapshot weekly checklist now shows an account-wide line to do this week's Omnium Folio Mote, tracked across the weekly reset, and disappears once your Folio is fully unlocked (5/5).

### Changed

- **Floating boss window — closing now only dismisses that one boss.** Pressing the X keeps just that boss away; the next boss brings a fresh window (a new pull, a ritual stage, or simply targeting the boss). A new **"Open automatically" toggle** (Dungeon Coach settings) is the permanent opt-out; the window still opens on `/mh bosswin`.
- **Targeting a dungeon boss reopens the boss window** and jumps to that boss (uses the boss's creature ID; falls back to a boss-classification check where the target's ID is hidden).
- **Great Vault advisor — threshold-aware tier note.** Instead of a generic "this is tier" line, the advisor now tells you whether taking a vault tier piece *completes* your 2- or 4-set bonus (take it!) or is just another piece with no new bonus yet (a stat upgrade may win the week).

### Fixed

- Lua error in ritual scenarios on 12.x: boss unit IDs are now "secret" values and could taint and error when read; they are now skipped safely.
- Showdown world boss data: Imperator Pertinax now uses the correct creature ID (261072) and kill quest (96473), cross-checked against external addon data.

## [1.8.1] - 2026-06-16

### Added

- **Tier Sets tab** (Character): your class set, your 2- and 4-piece set bonuses as clickable links (hover for the live, localized tooltip), and a live counter of how many tier pieces you have equipped. Explains what tier sets are and how to get them (raid tokens, Great Vault, the Creation Catalyst — itself a clickable waypoint).
- **Currencies tab** (Guides): a "where do I earn it, where do I spend it" map for every Midnight currency with your **live balances**, plus a waypoint to each Renown Quartermaster.
- **Clickable vendor names → waypoints:** known vendor/NPC names anywhere in the addon are now clickable to set a TomTom (or Blizzard) waypoint.
- **Rare skull:** route to a rare from its alert and a skull marks it on its nameplate as you arrive, so it's easy to spot among other mobs (taint-safe; works solo and in groups).
- **Simple view:** a toggle at the top of the menu hides everything but the core tabs — calmer for new players. Set once; remembered account-wide. (Full view is the default.)
- **Val & Naigtal Showdown rares** added to the Rares tab.

### Changed

- **A calmer, more cohesive look:** one unified gold accent across every tab and all six languages; boss role lines now use role **icons** instead of three competing colours; softer link colours and desaturated status colours; the Silvermoon City guide no longer looks "boxed in"; and **tooltips now appear at your cursor** everywhere.
- The **Enchants** panel now updates the moment you apply an enchant, and each suggestion is clickable to copy its name for the Auction House.

### Fixed

- World-boss "defeated this week" line is now correct across your whole warband (and names who did it first).
- Veteran Dawncrest balance reads correctly; the in-game changelog popup is no longer stuck on old versions (it was showing up to 1.5.5).
- Removed duplicate ability names that repeated next to their own clickable spell link in boss steps.

## [1.8.0] - 2026-06-15

### Added

- **Events tab** — a new sidebar tab listing all of Midnight's world events in one place: what's firing **now** and what's **coming up** over the next day, with live countdowns. Live events are **clickable to set a route** (TomTom or Blizzard waypoint + travel advice), and **hovering** any event explains what it is and what it rewards. **Shift-click** an event to spin its rewards as full 3D models. `/mh eventspy` dumps the live scheduler for diagnostics.
- **Full raid coaches** — beginner boss steps for all three Midnight raids: **The Dreamrift** (Chimaerus), **The Voidspire** (6 bosses) and **March on Quel'Danas** (Belo'ren, L'ura, the Crown). Each boss lists its key casts as clickable spell links with the action to take (dodge / interrupt / move / defensive), and the boss window opens automatically when you pull. The **Sporefall raid (Rotmire)** and **Daggerspine Point ritual** are in too.
- **Mythic+ tab** — affix ladder, Xal'atath's Bargain variants, the full Season 1 dungeon pool, and **must-interrupt lists per dungeon** (clickable spell links where confirmed). Includes a **Beginner mode** with a plain-language glossary so the jargon doesn't bury you.
- **Helper alerts (opt-in, accessibility)** — turn it on in the Mythic+ tab's Beginner mode and you get one big, calm on-screen warning (with sound) when **you** get a dangerous debuff to react to. Starts with Devouring Rift; more are added as they're confirmed. (Enemy-cast interrupt alerts aren't possible this patch — that data is protected by the game — so this watches your own debuffs instead.)
- **Enchants tab** — a quick check of your equipped gear: which enchantable slots are missing an enchant, with a stat-matched Midnight suggestion for your spec. Every suggestion is a **clickable, hoverable link** (real tooltip), and clicking one drops its name into a copy box for an **Auction House** search. Head and feet show the Speed / Leech / Avoidance choice; legs show the armor-kit (Agi/Str) and spellthread (Int) options.
- **Currencies tab** — a "where do I earn it, where do I spend it" map for every Midnight currency (Voidlight Marl, Field Accolade, Dawncrests, PvP), with your **live balance** beside each and a **waypoint button per Renown Quartermaster**. Currency names are clickable.
- **Gear & Currency Vendors** added to the Silvermoon City guide — Maren Silverwing (Field Accolade gear caches) and Triam Dawnsetter (cosmetic transmog caches), as routable waypoints.
- **Delve & Ritual Log** — your ritual-scenario runs are now logged alongside delves (site, time, deaths, completion) with totals.
- **More weekly-checklist coverage** — additional weeklies tracked (e.g. Building the Voidforge).

### Changed

- All of the above is **fully translated** into English, Nederlands, Deutsch, Français, Español and Português.
- **Faithbreaker Ger'lok** steps now name the real abilities (interrupt Shadowbolt Volley, line-of-sight Shadow Blast); the **Broken Throne dragonhawk** mechanic is corrected (soak the red pools); a note explains that destroying the Dark Obelisks weakens the ritual bosses.

### Fixed

- **World boss "Warband" line** now correctly shows the boss as defeated this week on **every** character once **any** of your characters has killed it (it used to read "not defeated yet" on alts that hadn't personally looted), and names the character who did it first.
- **Veteran Dawncrest** currency now reads the correct id (with a fallback so the balance shows regardless).
- Delve Log recent-runs entries now expand correctly.

### Notes

- Event and currency reading is fully taint-safe under the 12.x protected-data model (scheduler/widget reads happen in an isolated ticker; the UI only reads plain values).
- Boss and Mythic+ data is written against DBM / Wowhead and is being verified in-game — corrections welcome.

## [1.7.1] - 2026-06-12

### Added

- **Floating Boss Window** (`/mh bosswin`): a compact, movable companion window with the current boss's steps — clickable spell links, a full-body **3D model side panel** (close it per dungeon; the portrait button brings it back), boss pager that **auto-advances when a boss dies**, Chat and Share buttons, resize grip, and **Shift+scroll to scale** the whole window (great for high resolutions). Opens automatically at every boss pull; closing it keeps it away for that dungeon only.
- **Boss steps now in all six languages** — the final localization gap is closed: every dungeon guide reads natively in English, Nederlands, Deutsch, Français, Español and Português (spell names were already client-localized via the links).

### Fixed

- **Windrunner Spire boss order:** Emberdawn is boss 1 (was listed after Derelict Duo) — affects the Coach tab, boss window pager and live coach.
- Boss window model could render empty on first show (async model loading) — it now reloads itself an instant later.

## [1.7.0] - 2026-06-11

### Added

- **Dungeons tab** — your new dungeon companion (sidebar → Dungeons):
  - **This week:** Spark weekly, Halduron's dungeon of the week, Cracked Keystone and your Great Vault Dungeons row, tracked live.
  - **Dungeons 101:** a six-chapter beginner course from your first queue to your first Heroic, with per-character progress — in all six languages.
  - **Dungeon Coach:** boss steps for **all 12 dungeons (43 bosses)** — what to dodge, what to kick, what your role does — in plain beginner language. Every ability is a **clickable spell link**: hover for the real tooltip, and the spell names show in your client's language. Collapsible per dungeon, with a route button to every entrance (TomTom + travel advice, including the legacy portals).
  - **Live coach:** the steps for a boss appear in your chat the moment you pull it (once per boss per session; `/mh livetips` toggles). `/mh bossshare` shares the last boss's steps with your group — used mid-fight, the share is queued and sent automatically the moment combat ends (Blizzard blocks addon chat in combat).
  - Boss steps are written against DBM data and Wowhead spell tooltips; in-game verification is ongoing — corrections welcome!
- **Rare alert, supercharged:** the toast now shows the actual **3D model** of the rare at double size, is **draggable** (position saved for all toasts), and knows when you're already flying to your routed target ("you're nearly there!" instead of "click to add a waypoint"). New option: only alert during an active rare hunt (starts when you route a rare, ends when the route is done). False positives from treasures/events are gone (kill-vignette filter + npcID matching).
- **Weekly shard cap alert:** one clear popup (with its own ready-check sound) the moment a character hits 600/600 Coffer Shards for the week — stop farming, go do something fun. `/mh shardtest` previews it.
- **"After the reset" routine on Home** now understands low-level characters: quest givers show "available from level 90" instead of sending you to an NPC with nothing to offer, Halduron's leveling weekly is tracked, and profession weeklies respect your skill level.

### Fixed

- **Ritual Sites intro hint is step-aware:** it now shows exactly which of the five intro steps is next (robust against Blizzard's out-of-order quest flags) instead of always pointing at Lilatha.
- **Vordaza (Maisara Caverns):** corrected dangerous advice — kill the Unstable Phantoms before they reach anyone; do not touch them.
- **Herbalism/Mining 101:** corrected the Overload mechanic description (12h cooldown reduced by gathering, not a 30-minute cooldown).
- **Delves guidance:** Start Here and the weekly hints now mention that Delves are capped at Tier 3 below level 90.
- **Dungeons 101 chapter 3:** arrow glyph no longer renders as a box.
- **Shard cap alert:** the once-per-week marker is only set when the popup actually shows (a /reload could previously swallow it).

## [1.6.0] - 2026-06-10

### Fixed

- **Ritual Sites:** Daggerspine Point Curious Obelisk waypoint **37.59, 65.20** (was 34.9, 65.4).
- **Main window:** programmatic resize (Delves min-height, saved size apply) no longer sets `mainWindowUserSized`, so auto-sizing still works until you drag the grip.
- **Account snapshot:** vault progress is not overwritten with zeros on login before `C_WeeklyRewards.GetActivities` loads; previous vault values and `ts` are kept until a real refresh.
- **Vault Advisor:** no Lua error on low-level / spec-less characters (title falls back to `?`).
- **Travel Assistant:** Hearthstone secure button uses `/use item:6948` so it works on non-English clients.
- **Delve bounty toast / Vault Advisor:** forward-declaration fixes for `GetItemIcon` and `GetItemIDFromLink` (avoids nil global calls on 12.x).
- **Weekly reset timing:** Account snapshot and Vault Reminder use `C_DateAndTime.GetSecondsUntilWeeklyReset` via `ns.MhGetWeeklyResetAnchorTs()` (region-correct; US Tuesday / EU Wednesday at server reset) instead of hardcoded local Wednesday 08:00.
- **Toasts:** hide timer uses `C_Timer.NewTimer` so dismissing one toast early no longer fades out the next queued toast.
- **Main window:** opening the Delves tab no longer forces height to 800px on every switch; content scrolls in the existing Delves ScrollFrame.
- **Search bar:** Codex topic search (`vault`, `weekly`, `delve`, `dawncrest`, etc.) runs before Guide/SMC routing — the old `MH_RunSearchQuery` wrap in Midnight Codex was overwritten by Guide.lua at load time and never ran. Typo-tolerant second pass for longer keywords (e.g. `dawncreast` → Dawncrest).
- **Vault Reminder:** after claiming vault rewards, the reminder button clears immediately for the logged-in character (live `C_WeeklyRewards.HasAvailableRewards` is authoritative; stale snapshot no longer keeps "ready").
- **Alt Overview:** characters without a vault snapshot timestamp (`ts == 0`) no longer show a false "likely claim" status.
- **Consumables:** fixed mistranslated spec-cycle hint in German, French, Spanish, and Brazilian Portuguese (`CONS_SPEC_HINT`; German had literally "bicycle specifications").
- **Toolbox — Professions — Generate Route Treasures/Books:** dynamic TomTom arrow to the nearest remaining pin with auto-advance, region gate, and hearthstone/portal travel advice via the shared travel assistant.
- **Void & Rituals — Ritual Coach:** removed misleading per-run unlock tags (obelisk learn/unlearn is selection, not permanent unlock).

### Improved

- **Midnight Codex:** four **12.0.7** articles (Showdowns, Sporefall, Omnium Folio, Turbulent Timeways) in all six locale packs (`CODEX_127_*`).
- **12.0.7 prep:** `ShowdownsData.lua` — PTR-verified Naigtal ids (uiMapID 2600, weekly 96717, Riftstalker's Cache 275690); Val placeholders until next rotation. See `docs/PTR_12.0.7_DATA.md`.
- **12.0.7 prep:** PTR-verified Silvermoon Showdown portal (**2393, 47.93, 48.09**); two more Naigtal rare NPC ids in `docs/PTR_12.0.7_DATA.md` (Warbringer Thal'kuur, Auredar's Chassis).
- **12.0.7 prep:** `docs/PTR_12.0.7_DATA.md` §3b — instructions for collecting rare coords and kill-quest IDs before adding Showdown rares to `Rares.lua`.
- **Account weekly checklist:** Showdown weekly line for the current character on 12.0.7+ clients (build-gated; hidden when zone weekly ID is unknown).
- **World tab — Showdowns (12.0.7):** new section under Void Assaults (active rotation, weekly progress, world boss, Heroic World Tier in-zone, Maella waypoint). Hidden on clients below interface 120007; portal button stays hidden until Voidstorm map ID is verified.
- **Professions tab:** BAG_UPDATE / QUEST_LOG_UPDATE refreshes are debounced (max one panel refresh per 0.2s) so looting or quest hand-ins do not trigger a burst of redraws.
- **Professions tab:** Enchanting characters see weekly disenchant material bag counts (Swirling Arcane Essence 0–5, Brimming Mana Shard 0–1) in the currency summary.
- **Midnight Codex:** article blocks are pooled and reused on refresh (AcquireRow-style pattern), so Currencies live updates no longer create new frames on every `CURRENCY_DISPLAY_UPDATE`.
- **Sidebar:** Home is listed first in the This Week section (matches the default tab).
- **Layout:** shared `ns.UI_METRICS` insets for Home and Codex panels (prep for tab consolidation).
- **Main window:** resize cap scales up on large displays (up to 1400×1200, bounded by screen size); verified at 1400px width on UI scale 1.35.
- **Toolbox — Consumables:** click an item row to copy its name for the Auction House (repeated clicks cycle alternates); tooltip hint on item hover.
- **Travel Assistant:** Mage **Teleport: Silvermoon City** and **Portal: Silvermoon City** buttons in the travel popup; `ShowTravelAssistFor` is reusable for treasure routes and other waypoints.
- **Toolbox — Professions:** treasure/book tracker grouped by zone; generate buttons renamed and localized (`Generate Route Treasures` / `Generate Route Books`).

### Changed

- **TOC:** `## Interface: 120005, 120007` for live + 12.0.7 PTR; drop `120005` from the TOC once 12.0.7 is live (see `RELEASE_CHECKLIST.md`).
- **Sidebar (13 tabs):** **Toolbox** merges Macros, Consumables, and Role Academy (sub-tabs under Guides). Legacy tab ids (`macros` / `consumables` / `academy`) still route via `SelectTab` for Guide and Codex navigation. Beta Settings checkboxes gate the Macros and Academy sub-tabs.
- **Sidebar (12 tabs):** **Reference** is now a **Midnight Codex** category (embedded Reference guide with Dawncrest / Professions sub-tabs). `SelectTab("reference")` still works via alias. Reference beta checkbox gates the category button.
- **Keybinding:** internal binding id is now `MIDNIGHTHELPER_TOGGLEMAIN` (was generic `TOGGLEMAIN`, collision-prone across addons). Default **Alt+M** is unchanged; if you set a **custom** key for Toggle main window, re-bind it once under **Keybindings → Midnight Helper**.
- **Interrupt macros:** replaced the old focus-swap macro with **Focus** and **Mouseover** variants (one spell table, generated per spec). If you copied the old macro into your action bars, copy the new text from **Toolbox → Macros → Interrupt**.
- **Professions panel:** moved from the sidebar into **Toolbox** (legacy `SelectTab("professions")` and search still route there).
- **Toolbox — Professions:** one hub sub-tab with **Overview**, **Treasures & Books**, and **Course (101)** inner tabs (legacy `professions` / `profacademy` ids still route to the matching inner tab).
- **Professions panel — Generate Treasures/Books:** TomTom waypoints now follow a shortest-hop route per zone (greedy chain from your position or the first pin), grouped by map.

### Added

- **Home — "After the reset" routine:** ordered per-character to-do list at the top of Home (claim the Great Vault, weekly quest givers next to the vault, Ritual/Void weeklies at the Bazaar hub, profession trainer weeklies) with live status colors (to do / picked up / done / locked) and a one-click **TomTom route along the open stops** (vault → quest givers → hub → trainer).
- **Weekly quest givers tracked:** Lady Liadrin's Spark weekly (choice of four), Halduron Brightwing's dungeon-of-the-week, and Aethas Sunreaver's event weeklies show real per-NPC pickup/done status.
- **Profession trainer weeklies — all 11 professions:** the Professions Hub "This week" block and the reset routine now track every profession's weekly trainer/service quest (including rotating variants for Enchanting and the gathering professions).
- **Account snapshot — per-slot vault detail:** hover a character's vault column to see, per World/Dungeon/Raid slot, the **item level of the reward currently locked in** (Blizzard's own example reward) and the registered tier — so on an alt you instantly know whether higher delves or rituals are still worth running this week.
- **Void & Rituals — two views:** "This week" (currencies, active sites, weekly status with live progress %, route buttons, compact challenge list) and "Ritual Coach" (full reference: scenario notes, how-it-works, challenge mechanics and unlocks, party share). Your choice is remembered.
- **Void & Rituals — live weekly progress:** the Void Assaults zone weekly shows its "Strikes disrupted" percentage live; same for the Ritual weekly when it exposes a progress bar.
- **Ritual weekly intro hint:** characters that have not finished the per-character intro questline ("Ranger Captain's Summons" chain) see exactly that, instead of a misleading "pick it up at the hub".
- **Ritual Coach — site intel completed:** Broken Throne scenario ("A Corrupted Path" — Faithbreaker Ger'lok), Dark Obelisk locations for **both** sites, verified Tainted Bone Pile spots, and recommended item levels per tier (T1 215 → T5 264).
- **Home — World boss route button:** one click sets a TomTom waypoint to the active world boss.
- **Localization:** Ritual Coach, Start Here, the route buttons and all new strings above are fully translated in all six languages (English, Nederlands, Deutsch, Français, Español, Português).
- **Delve party share v2:** receivers with a different chat locale get tips re-rendered locally via addon message (`MHDelve` prefix); plain chat text remains the universal fallback. Solo test mode whispers the descriptor to yourself.

### Added (verify on second PC before CurseForge release notes)

- **PTR sync:** `Sync-MidnightHelper-PTR.bat` copies the working tree to `_ptr_` / `_xptr_` installs (excluded from CurseForge zip).
- **Keybinding (1.5.5):** **Keybindings → Midnight Helper → Toggle main window** — same as `/mh`; default **Alt+M**; Stream Deck hotkey OK. *Not in CF changelog until confirmed.*
- **Toolbox — Professions 101:** beginner profession course (seven chapters, per-character progress, class-based profession advice, Enchanting/Alchemy starter chapters when owned, KP tree summary when spec data is available). Work Order station waypoint at Captain Flaresworn.
- **Toolbox — Professions 101:** starter chapters for all eleven Midnight professions with trees (Tailoring through Skinning); only chapters for professions you have are shown.
- **Toolbox — Professions 101:** Tree Advisor shows live next-root advice per owned profession (purchased ranks, repeated under the choosing-trees chapter).
- **Toolbox — Professions 101:** new **Gear up** chapter (tools, stations, Midnight tier, first recipes) with auto-detect when profession tools are equipped (slots 20/23).
- **Toolbox — Professions Hub:** **This week** block on Overview (trainer weekly quest flag per known profession, Enchanting disenchant mat bag counts).
- **Toolbox — Professions Hub:** Tree Advisor v2 — per-character advice goal (Allround / Gold / Self-sufficient) with goal-specific routes and hover tooltips on the goal buttons.
- **Toolbox — Professions Hub:** trainer weekly unlock hint when not yet available; optional accessory-slot tip on Overview (slots 21/22/24/25).
- **Void & Rituals — Ritual Coach:** scenario tips and challenge picker (sorted by Spoils) with party share (`MHRitual` cross-locale sync) and ritual weekly hints (locked / pickup / in-progress).
- **Start Here:** new-player roadmap tab with weekly progress ticks and navigation into existing tabs.

### Fixed

- **Combat lockdown:** rare-spotted toast no longer triggers `ADDON_ACTION_BLOCKED` (`SetPropagateMouseClicks`) when your first toast of the session fires mid-combat — the toast frame is now created at load time.
- **Vault reminder popup:** closes itself after you click the waypoint button (the arrow takes over).
- **SMC city guide — World boss button:** shows the boss name whenever it is known (live, cache, or kill data); only a pure rotation guess gets an "open map to confirm" suffix.
- **Font rendering sweep:** characters the game fonts can't render (checkmark in the Dawncrest done-line, unguarded arrow glyphs, invisible zero-width spaces from old machine translations) replaced or removed across all six languages; a handful of garbled machine-translated strings rewritten.
- **Keybindings:** appear under **Midnight Helper** (not Other); binding uses `SlashCmdList` (not Other / broken direct call).
- **Keybindings:** `Bindings.xml` not listed in `.toc` (avoids Unrecognized XML warnings).

## [1.5.3] - 2026-06-03

### Fixed

- **World boss weekly status** no longer shows last week's kill as done after reset (only the active boss this week; clears stale SavedVariables; uses Blizzard weekly reset time).
- **World boss** login error fixed (`attempt to call a nil value` in cache cleanup).
- **Packaging:** CurseForge zip excludes dev files (`Sync-MidnightHelper.bat`, scripts); build fails if any slip through.

## [1.5.2] - 2026-06-02

### Fixed

- **Delve story tooltip hook** no longer registers on every tooltip type (e.g. **UnitAura** from nameplate addons). Fixes `secret number` compare errors in delves when addons such as **Platynator** show aura tooltips.
- **POI ID** handling uses `canaccessvalue` / safe tonumber before matching delve map POIs.

## [1.5.1] - 2026-05-30

### Added

- **Midnight Codex** (beta sidebar tab): handbook with **Start Here**, weekly loop, currencies, delves, dungeons, raid, world content, and professions — each article links to the relevant addon tab. Toggle in **Esc → AddOns → Midnight Helper** (beta tabs).
- **Live currency balances** in Codex (with snapshot fallback) and **Blizzard tooltips** on currency titles and icons.
- Global search keywords (`codex`, `wiki`, `start here`, `currency`, …) open the Codex.
- **Delve weekly trackers** on Home: Trovehunter's Bounty, Gilded Stash (T11+ bountiful), and Special Assignments with account alt rollup.

### Changed

- Codex moved into the **beta** sidebar block (between Professions and Consumables) with its own settings checkbox.
- Codex **Open** buttons use correct destinations (e.g. Dawncrests → **Basics**, Great Vault → **Delves & Vault** section).

### Fixed

- **Trovehunter's Bounty** on Home / Account: no longer shows “looted — use it!” unless the map is actually in your bags.
- **Delve Coach**: auto-select active boss in multi-boss delves; session-only carousel browse without sticking preview state; live delve **boss 3D preview** and story-variant detection (map tooltip, Grudge Pit / Arena Champion fallbacks).

## [1.5.0] - 2026-05-29

### Added — Home "This Week" dashboard

- New **Home** tab that opens by default: weekly reset countdown, account-wide Great Vault status, world boss this week, weekly chores (SMC, keys, shards), and a quick shortcut to Rares.

### Added — Rares tab

- **Rares** tab with per-character weekly tracking. Pick the nearest incomplete rare or build a full **route** (nearest-neighbour ordering).
- Distances use **world coordinates (yards)** so the route truly starts at the closest rare and works across maps.
- **TomTom** integration: the "crazy arrow" stays locked on the nearest waypoint instead of jumping to the last one added.

### Added — Live rare-nearby alerts

- Audible alert + on-screen toast when a tracked rare is detected near you, **even with the main window closed** (uses `C_VignetteInfo`).
- Distance-gated (~500 yds) so you are not pinged for rares across the zone; a far rare still alerts once you get close.
- Clicking the toast adds the rare as an **extra** TomTom waypoint (arrow points to it) **without clearing** a route you are already following.
- Toggle in **Esc → AddOns → Midnight Helper**.

### Changed

- Sidebar tabs grouped into labelled sections; **Reference** tab renamed to **Basics**.
- Main window enforces a dynamic minimum height so the new tabs never overlap the About button.

## [1.4.3] - 2026-05-27

### Changed — World boss

- Moved from SMC City Guide to **Delves & Vault** tab (top of panel).
- Warband kill stored in SavedVariables so alts show done without re-opening the map.
- Compact single line when warband already finished (~18px, no empty gap).

### Fixed

- TomTom button uses fresh state (no stale “open map” after UI already shows the boss).
- Alt shows “warband done (CharacterName)” when another character completed the boss.

## [1.4.2] - 2026-05-27

### Fixed — World boss (SMC City Guide)

- TomTom button always re-checks live/cache state (no stale “open map” after UI already shows the boss).
- Compact one-line row when the warband already completed this week's boss (shows character name).
- Account-wide week cache: once any character finds the boss, alts use it without opening the map.
- Background scan on login scans zone map data automatically.

## [1.4.1] - 2026-05-27

### Added

- **SMC City Guide — World boss this week:** shows the active Midnight Season 1 boss (Lu'ashal, Cragpine, Thorm'belan, or Predaxas), warband kill status, and a **TomTom** button with Travel Assistant for cross-zone routing.

## [1.4.0] - 2026-05-27

*First CurseForge upload after **1.3.2**.*

### Added — Great Vault Advisor

- **Great Vault Advisor** side panel on Blizzard’s Great Vault loot screen: ranks vault choices vs. your equipped gear (item level, guide stat weights, tier sets).
- **Auto / Raid / M+** stat profiles (Auto picks raid vs. M+ weights from vault slot type).
- Optional **Pawn** integration when installed.
- Advisor strings and settings in **Esc → AddOns → Midnight Helper** (all six UI languages).
- Hero-talent-specific stat weights for supported specs (Icy Veins–sourced catalog).

### Added — Beta sidebar tabs

- **Beta** tab group in the sidebar (between Professions and Consumables): **Guide** (reference), **Leveling Guides**, **Macros**, **Role Academy** — each with a Beta badge and tooltip.
- Per-tab and master toggles in addon settings (`Show beta tabs in sidebar`).

### Added — Vault reminders (settings)

- Great Vault reminder options in addon settings: chat summary, minimap ping, login popup (localized).

### Changed

- Sidebar layout: beta block separated; macros no longer duplicated at the bottom of the tab list.
- Vault Advisor panel layout and Blizzard vault UI hook polish; duplicate advisor on Delves tab removed.

### Fixed

- Beta tab settings checkboxes no longer cause Lua errors (`RefreshBetaTabVisibility` nil `self`).
- Vault Advisor Blizzard banner / claim UI edge cases from earlier 1.4.0 dev builds.

## [1.3.2] - 2026-05-23

*First CurseForge upload after **1.3.0** — bundles everything that landed on `main` since then (including work that was tagged 1.3.1 in git only).*

### Added — Localization

- **Six UI languages:** English, **Deutsch**, **Français**, **Español**, **Português (BR)**, and **Nederlands** (NL is addon-only — use `/mh lang nl`).
- **`/mh lang auto`** follows your WoW client when a pack exists (`de`, `fr`, `es`, `pt`, `en`; `esMX` → Spanish pack).
- Translated **Delve Coach** tips, **Leveling Guides** advisor + gear notes, consumable notes, and guide groups for DE / FR / ES / PT / NL (not only EN/NL anymore).
- Minimap broker language picker updated for all packs.

### Added — Features

- **Valeera curio advisor** on the Delves tab and popup at repair / gossip NPCs.
- **Delve consumables:** per-delve session tracking, “active” state, `/mh items mark` and `/mh items reset`; secure item-click buttons.
- **Bounty toast** reminder when Trovehunter's Bounty is available in a delve.
- **Leveling Guides — In groups** tab: interrupt priority, defensives, and party tips by role (level brackets 10 / 30 / 60 / 80).
- Leveling Guides **Layout** sub-tab: ISO keyboard prototype (Midnight key highlights).
- **SMC City Guide** weekly/hub checklist; waypoint buttons tint green when quests are done (configure IDs in `Modules/SMCChecklistData.lua`).

### Changed

- Delve consumable minimap icons and popup behaviour polished for Midnight secure rules.
- Delves panel layout and localized delve names improved.

### Fixed

- Delve consumables popup: no Lua errors on use or `/mh items mark`; no forbidden `COMBAT_LOG_EVENT_UNFILTERED` registration on Midnight.
- Delve party chat fallbacks where needed for client font/locale edge cases.

## [1.3.1] - 2026-05-24

*Git-only tag between CF 1.3.0 and 1.3.2 — not published separately on CurseForge.*

### Added

- Valeera curio advisor; delve consumables session tracking; bounty toast (see **1.3.2** notes above).

## [1.3.0] - 2026-05-19

### Added

- **Delve Party Share:** send Delve Coach tips to party, raid, or instance chat (brief, boss, sections, copy dialog). Recipients do not need this addon. **Test (/say)** on Delve Coach for solo testing.
- **Delve items popup:** quick-use panel for **RAID-R Mini** (244193) and **Trovehunter's Bounty** (252415) when you carry them in a delve.
- **Minimap launchers** for those items (left-click opens popup, right-click uses item) — visible **only during an active delve**.
- **Delve Coach:** Shift + mouse wheel scales the whole panel (like the main Midnight Helper window). Resize via corner grip, bottom bar, or right edge; mouse wheel scrolls tip text.
- Party-share chat lines with **spell hyperlinks** (EN/NL).

### Changed

- Delve items UI auto-shows when entering a delve (retries until `IsDelveInProgress` is true). Closing the popup suppresses auto-show until the next delve.
- Boss spotlight: more reliable first-load preview, loading text no longer hidden behind the model, saved zoom per boss.

### Fixed

- Party share only sends when you are in a real group (avoids Blizzard “You aren't in a party” spam when solo).
- Delve Coach “More” share menu, share API wiring, and assorted open/layout edge cases from 1.2.6 testing.

### Note

- Major feature release for CurseForge. Small follow-up patches may use the **Valeera** codename in release notes.

## [1.2.6] - 2026-05-21

### Added

- **Delve Coach:** floating in-delve tips panel for all **11 Midnight Season 1 delves** (Overview, Route, Trash, Boss).
- **English and Dutch** tip text (`/mh lang en` / `/mh lang nl`); locale validation for every delve section.
- **Boss spotlight:** 3D creature preview with prev/next; **mouse-wheel zoom** per boss (saved per character).
- **Blue spell hyperlinks** in tips (hover/click for spell tooltips where IDs are known).
- **Preview** from Delves tab (“Delve Coach (preview tips)”) and `/mh coach`; auto-show when entering a delve (optional).
- Resizable, draggable coach window with minimize.

### Fixed

- Boss model camera framing and `SetLight` crash on `PlayerModel`.
- GameTooltip `SetText` signature on boss zoom hint (retail API).

## [1.2.5] - 2026-05-20

### Added

- **Role Academy** tab: tank and heal tracks (mindset, prep, triage, anxiety ladder from delves → dungeons/raids).
- Quick links to Macros, Consumables, Leveling Guides, and Delves from the academy panel.
- Search routes keywords such as `tank`, `heal`, `academy`, and `mentor` to Role Academy.

## [1.2.4] - 2026-05-20

### Added

- **Great Vault reset reminders:** chat on login, minimap tooltip lines, pulsing minimap icon (toggle in minimap quick settings).
- **Blizzard map waypoint fallback** when TomTom is not installed (delves, profession pins, bountiful finder, portal step).
- **Account snapshot:** profession weekly currencies in row tooltip (Abundance, Dundun shards, Moxie summary).

### Changed

- Account snapshot: sort/filter toolbar, level/ilvl, stale-since-Wednesday badge, Untainted Mana-Crystals column.
- Guide search routes consumable keywords to the Consumables tab; multi-word queries improved.

## [1.2.3] - 2026-05-19

### Fixed

- **Travel Assistant (Delves):** no longer suggests Hearthstone when you are already near a delve entrance or after you enter the delve; zone changes no longer re-open the travel popup.
- **Bountiful delve routing:** fixed a Lua error when calculating distance to the waypoint (`GetWorldPosFromMapPos` return value).

### Added

- **Consumables** sidebar tab (Wowhead-backed lists per spec, with guide search preview).

### Changed

- Clearer **TomTom** guidance (EN/NL): TomTom is recommended for the map arrow; Travel Assistant (Hearthstone / hub portals) works without TomTom. Info drawer, tooltips, travel popup hint, and chat messages updated.

### Note

- Minor drop-in update — safe to install over 1.2.2.

## [1.2.2] - 2026-05-16

### Added

- **Macros** tab: per-spec team interrupt macro plus utility macros (cursor / mouseover / focus), EN and NL descriptions.
- Guide search **preview** drives keyboard layout and macros for another class/spec without relogging.
- Guide search chat and strings respect `/mh lang en` or `nl`.

### Changed

- Midnight key layout roles (interrupt on E, overflow Alt / Shift / Ctrl).

### Note

- Addon is still actively evolving; expect ongoing tweaks and improvements.

## [1.2.1] - 2026-04-30

### Fixed

- Main window gold dialog frame: inner layout stays inside the border art so corners no longer look clipped; removed the transparent gutter along the bottom and right edges (resize grip still works and draws on top).

### Changed

- Info and About buttons restored to standard `UIPanelButtonTemplate` styling with the same chrome tint as the search row, matching other sidebar controls.

## [1.2.0] - 2026-04-29

### Changed

- Leveling guide consumables use Midnight Wowhead-backed item ID priority lists (feasts, food, flasks, potions, oil where relevant, runes); Death Knight keeps Runeforging (no weapon oil).
- Guide gear tips aligned with Stat priority where wording conflicted (including Beast Mastery Hunter and several other specs).
- Shadow Priest / Elemental Shaman guide data fixes (gear keys).

## [1.1.0] - 2026-04-29

### Added

- Delves and Great Vault dashboard improvements.
- Alt overview with per-character currencies (keys, shards, undercoins).
- Localization support for English and Dutch text flow.
