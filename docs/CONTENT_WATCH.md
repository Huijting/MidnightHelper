# CONTENT_WATCH.md — dagelijkse content-wachter

Dit is het logboek van de **content-wachter**: game-content (Delves, beroepen, quests,
dungeons/raids, items) — niet de addon-/API-kant, die dekt `docs/API_WATCH.md`. Zelfde vorm:
nieuwe regels **onderaan**, nooit iets overschrijven. Elke regel: `- [JJJJ-MM-DD]` + emoji + vette
kop, per bevinding MEASURED/INFERRED en [RAAKT ONS]/[RAAKT ONS NIET], met bestand:regel.

---

- [2026-09-01] 🧭 **Eerste run — sweep van patch-launch (11 aug) t/m vandaag, geen tegenspraak
  gevonden.** ⚠️ **Toegangsbeperking, eerlijk vermeld:** `news.blizzard.com`, `wowhead.com`,
  `bluetracker.gg`, `us.forums.blizzard.com` en `warcraft.wiki.gg` zijn in deze sessie allemaal
  door de egress-proxy geblokkeerd (WebFetch gaf `EGRESS_BLOCKED` op elk van de vijf). Ik heb dus
  **geen enkele hotfix-pagina zelf integraal gelezen**; alles hieronder komt uit WebSearch'
  eigen samenvattingen van die pagina's (met bronvermelding), wat zwakker is dan het "ik heb het
  zelf gelezen, hier het citaat" dat MEASURED normaal betekent. Ik noem dat hieronder expliciet
  **MEASURED (via search, niet zelf gelezen)**. Wat wél rechtstreeks gemeten is, is de kant van
  onze eigen code — die greps zijn echte MEASURED.

  📌 **Positieve controle voor alle greps hieronder:** `Lor'themar's Judgement` (een quest die
  zeker in `docs/ATAL_UTEK_QUESTS.md:22` staat) en `VENOMFALL` (4 treffers in
  `Locales/DelveTips.lua`) kwamen beide gewoon terug met dezelfde zoekvorm als de nul-treffers
  verderop — een leeg resultaat hieronder is dus gemeten afwezigheid, niet een kapot patroon.

  **Bevindingen, per hotfix-datum:**

  - **13 aug** — Delve *Shadowguard Point: Shadowguard Survivor* gaf geen Great Vault-credit; nu
    gefixed. Shadowguard Point is één van onze elf (`Locales/DelveTips.lua`), maar geen van onze
    tips claimt iets over vault-credit per delve — dat is een generiek Blizzard-mechaniek dat we
    nergens beschrijven. MEASURED (via search) voor de hotfix; MEASURED in onze code dat er niets
    over te toetsen valt (`grep -i "shadowguard.*vault"` → 0 treffers, `DELVE_TIP_SHADOWGUARD`
    bestaat wel voor route/boss, niet voor vault). **[RAAKT ONS NIET]**
  - **13 aug** — Ritual Sites gaven Great Vault-tiers die niet klopten met de bedoelde tiers;
    vanaf "volgende week" (dus inmiddels weken terug) tiers 1-6 voor week-1-activiteit. Overtaken
    by events: dit was een launch-week-bug die allang voorbij is. `RITUAL_TIP_INTRO_WEEKLY`
    (`Locales/RitualTips.lua:94`) claimt alleen "telt mee voor de World-rij van de Great Vault" —
    geen specifieke tier-cijfers, dus niets om tegen te spreken. **[RAAKT ONS NIET]**
  - **13 aug** — Spelers die *Legends of the Haranir* over meerdere personages hadden verdeeld
    konden *The Empty Cradle* niet vervolgen; nu gefixed. Wij tracken quest 93891 "Legends of the
    Haranir" wél (`Modules/ResetRoutine.lua:119`, `Modules/WeeklyHubProbe.lua:29`), maar alleen
    als weekly-quest-ID, niet de cross-character-bug of de "Empty Cradle"-vervolgketen — die naam
    staat nergens in de repo (0 treffers, tegen de positieve controle hierboven). **[RAAKT ONS
    NIET]**
  - **20 aug** — "Seasonal Refresher: Midnight" (quest 97454) kon niet afgerond worden; nu
    gefixed. Quest-ID 97454 staat alleen in dev-notes/probe-bestanden
    (`Modules/AtalUtekProbe.lua:266`, `Modules/SeasonTransitionData.lua:223`), niet in een
    geshipte speler-tip. **[RAAKT ONS NIET]**
  - **20 aug** — "Delve into the Earth" kon geblokkeerd raken als een combat-roll-keuze voor
    Brann buiten een delve niet doorkwam; nu gefixed. Deze questnaam komt in de hele repo niet
    voor (0 treffers). **[RAAKT ONS NIET]**
  - **20 aug** — "Trailing Xal'atath" en "Midnight: World Tour" gaven geen Tidal Spark Dust; nu
    gefixed. Onze "World Tour"-tracker (`Modules/DelverCallData.lua`, 10 quest-ID's) leest titel
    en status live via `C_QuestLog` en claimt nergens een beloningsbedrag — er is dus niets in
    onze data dat deze bug tegensprak. **[RAAKT ONS NIET]**
  - **20 aug** — "Purging the Vaults" (95520) en "Vaults of Atal'Utek: A Toxic Tour" (98515) waren
    niet af te ronden als je al een Codex of the Soulcoilers in je tas had; nu gefixed. Beide
    quest-ID's staan bij ons (`docs/ATAL_UTEK_QUESTS.md:36,79`, `Modules/CampaignLeadIn.lua:178`)
    puur als ID/naam, zonder claim over afrondingsvoorwaarden. **[RAAKT ONS NIET]**
  - **20 aug** — Jewelcrafting- en Tailoring-Knowledge-boeken van "Zul'jarra's Forces" gaven geen
    Knowledge; met terugwerkende kracht rechtgezet. `Modules/ProfessionAcademyData.lua` noemt geen
    enkel Zul'jarra-boek (0 treffers) — het bestand dekt alleen de generieke hoofdstukken 1-5 plus
    Enchanting/Alchemy-starterhoofdstukken (`ProfessionAcademyData.lua:2-4`), niets
    beroepsspecifieks voor Jewelcrafting/Tailoring. **[RAAKT ONS NIET]**
  - **(datum niet teruggevonden, wel binnen het venster)** — `Contract: Zul'jarra's Forces` paste
    soms per ongeluk het Amani Tribe-contract toe. Wij noemen beide facties (2696 Amani Tribe,
    2772 Zul'jarra's Forces) alleen als Renown-drempel voor achievements/mounts
    (`Modules/AchievementsData.lua:379,479,576`, `Modules/MountProgress.lua:119`), nooit als
    contract-item-gedrag. **[RAAKT ONS NIET]**
  - **31 aug** — Venomous Abyss-raid: wereld-indicators voor Caustic Globule/Barbed Bulwark
    konden te vroeg verdwijnen; Zul'jan bij 1 HP aan het eind van de intermission was soms
    onbreekbaar; 4-piece setbonus aangepast. Onze hazard-glow-lijst voor instance 3004
    (`Modules/HazardData.lua:253-270`) bevat acht spell-ID's (Soulcoil Well, Corpse Blight,
    Anguished Echoes, Blood Venom, Cultivated Burst, Latent Cultist, Slithering Flame, Swirling
    Spirit) — geen van deze namen staat erin, en wij volgen sowieso geen boss-tuning-percentages
    of kill-order voor raids. **[RAAKT ONS NIET]**
  - **(datum onzeker — search vermengde dit met resultaten die mogelijk van vóór 11 aug/PTR
    stammen, dus NIET met zekerheid binnen het venster)** — "Illusory Deceit" bij Infiltrator
    Gulkat (The Darkway) zou het aantal Twilight Illusions verkeerd schalen op spelersaantal;
    "Ravenous Descendant" se "Ravenous"-stack aangepast (10% i.p.v. 20% attack speed, +20%
    movement slow); een Ancient Golem in de Game Night-variant van The Ring of Glory viel aan
    voor activatie; Lightbloom's Essence periodic damage -25%. ⚠️ Een gekoppelde claim over
    "Ekhart"/"Stormslam" kon in een aparte zoekopdracht niet bevestigd worden — die laat ik hier
    dus expliciet weg in plaats van hem door te geven als hotfix. Onze boss-tip voor The Darkway
    noemt `{SPELL:@illusory_deceit}` wél (`Locales/DelveTips.lua:50`: "exploding illusions — keep
    distance while handling Gulkat") maar zegt niets over spelersaantal-schaling, dus de bugfix
    spreekt de tip niet tegen. "Ravenous Descendant" en "Lightbloom's Essence" als specifieke
    ability-namen staan niet in onze hazard-lijst of tips (wel andere "Ravenous *"-namen op
    andere instances, `Modules/HazardData.lua:184,221,244` — geen overlap). **[RAAKT ONS NIET]**

  **Terzijde, geen hotfix-bevinding maar tijdens deze sweep gemeten:** The Ring of Glory en
  Gnarldor Isle (beide Season 2-delves, in onze roster sinds 17-18 aug,
  `Modules/Delves.lua:86-87`) hebben **geen** `DELVE_TIP_*`/`DELVE_CHAT_*`-entries in
  `Locales/DelveTips.lua` — alleen Venomfall Deeps (de derde S2-delve) heeft tips. MEASURED
  (0 treffers op `GNARLDOR`/`RING_OF_GLORY` in dat bestand, tegen de VENOMFALL-positieve-controle
  hierboven). Geen hotfix veroorzaakte dit, dus geen [RAAKT ONS]-vlag — puur een ontbrekend stuk
  content dat tijdens het lezen opviel; Rob beslist of dat de moeite waard is.

  Bron: WebSearch-samenvattingen van news.blizzard.com hotfix-artikelen 13/17/19/20/21/25/26/27/31
  aug 2026 (rechtstreekse toegang tot alle vijf bovengenoemde domeinen geblokkeerd door de
  egress-proxy — zie boven). Codebase-kant: `grep` over `Locales/DelveTips.lua`,
  `Modules/DelveSpellIds.lua`, `Modules/Delves.lua`, `Modules/ProfessionAcademyData.lua`,
  `Modules/CampaignLeadIn.lua`, `docs/ATAL_UTEK_QUESTS.md`, `Locales/RitualTips.lua`,
  `Modules/HazardData.lua`, `Modules/AchievementsData.lua`, `Modules/MountProgress.lua`,
  `Modules/DelverCallData.lua`, `Modules/AtalUtekProbe.lua`, `Modules/ResetRoutine.lua`,
  `Modules/WeeklyHubProbe.lua`, `Modules/CurioExplain.lua` — allemaal vandaag gelezen.
  **[RAAKT ONS NIET]** — geen van de gevonden hotfixes spreekt een geshipte claim tegen. Geen open
  actiepunt.

  🔴 **CORRECTIE op de "terzijde" hierboven, dezelfde avond nagetrokken.** The Ring of Glory en
  Gnarldor Isle hebben **wél** tips, en niet zuinig: `DELVE_TIP_RINGOFGLORY_OVERVIEW`,
  `_DANGER`, `_ROUTE` en `DELVE_TIP_GNARLDOR_OVERVIEW`, `_ROUTE` staan in
  `Locales/enUS.lua:1521-1546`, plus `Modules/DelveTipsData.lua` en `Modules/DelveChestData.lua`.
  Ring of Glory bevat een heel Tier 11-verslag met zeven encounters.

  ⚠️ **De meting klopte, de conclusie niet** — er is gegrept in `Locales/DelveTips.lua` en daar
  staan ze inderdaad niet. En de positieve controle redde het niet, want die stond **in hetzelfde
  bestand**: dat bewijst dat het patroon werkt wáár je kijkt, niet dat je op de juiste plek kijkt.
  📌 Bij een bewering over afwezigheid moet de controle dus **dezelfde reikwijdte** hebben als de
  bewering. De opdracht van de wachter is diezelfde avond aangepast: grep over de hele
  `Locales/`- en `Modules/`-boom, en de bestandenlijst is een startpunt en geen grens.

---

- [2026-09-02] ✅ **Geen tegenspraak gevonden — hotfixes 31 aug en 1 sep gelezen, niets geshipts
  geraakt.** `news.blizzard.com` gaf vandaag weer `EGRESS_BLOCKED` op WebFetch (zelfde blokkade als
  1 sep). Ditmaal wel **MEASURED, zelf gelezen**: Exa's `web_fetch_exa` haalde Wowhead's Blue
  Tracker-spiegel van de Blizzard-hotfixartikelen **1 sep 2026** en **31 aug 2026** rechtstreeks op
  (volledige tekst, geen samenvatting) — sterker dan de "via search"-bronvermelding van 1 sep.
  WebSearch bevestigde daarnaast dat er nog geen lijst van 2 sep bestaat. De 31-aug-lijst stond al
  in de bronvermelding van de vorige run, maar geen van de bevindingen hieronder kwam daar terug —
  dus opnieuw gecontroleerd in plaats van als "al gedaan" overgeslagen.

  📌 **Positieve controle, zelfde scope als de claims hieronder:** `grep -i crest`
  in `Locales/enUS.lua` geeft 41 treffers, en `grep -i "Corrosive Coin"` (hele repo, eerdere run)
  geeft tientallen treffers — dus de 0-treffers verderop op "Adventurer Crest" en "Er'iyne" zijn
  gemeten afwezigheid, niet een kapot patroon.

  **Bevindingen:**
  - **31 aug — Gnarldor Isle, "Minchi's Osseous Adventure":** vereist nu 4 bone piles (was 6).
    Onze enige tekst hierover, `DELVE_STORY_MINCHI_S_OSSEOUS_ADVENTURE`
    (`Locales/enUS.lua`, `Modules/DelveStoryData.lua:51`, `Modules/DelveStoryData.lua` beschrijving
    in `DelveStories.lua:49`), is pure flavourtekst ("Piles of gnawed bones might put most people
    off...") zonder aantal — niets om tegen te spreken. MEASURED. **[RAAKT ONS NIET]**
  - **31 aug + 1 sep — The Coiled Altar (Zul'jan-encounter):** meerdere fixes/tuning op Coalesced
    Venom, Venom Rupture, Volatile Venom, Wail of Terror, Spiteful Soulcoiler, Defilement, en het
    minimumaantal spelers voor Guillotine/Grim Guillotine (naar 3). Onze
    `RAID_BOSS_COILEDALTAR_STEPS` (`Locales/RaidTips.lua:44`) noemt Guillotine alleen generiek
    ("geef elkaar ruimte") en drie andere spell-ID's (1286918 schild, 1283832 ontwijk, 1289900
    mind-control) — geen van de hierboven genoemde ability-namen of spelersaantallen staat erin.
    MEASURED (0 treffers op alle vijf namen in de hele repo). **[RAAKT ONS NIET]**
  - **1 sep — The Twin Fangs (Vexhul/Ithraz):** Eternal Venom-stackthreshold naar 10 op Mythic,
    Ravenous Feast-minimumtargets naar 4, immuniteitsbug gefixed. `RAID_BOSS_TWINFANGS_STEPS`
    (`Locales/RaidTips.lua:42`) beschrijft het stack-mechaniek generiek ("blijft stapelen... stun")
    zonder zelf een getal te noemen — geen tegenspraak. MEASURED. **[RAAKT ONS NIET]**
  - **31 aug — Ula'tek:** eieren-dragen-schade nu periodiek i.p.v. direct, Grasping Fangs-bereik
    vergroot, Blight Vein/Toxic Burn-bugs gefixed, ze kon niet meer tijdens de intermission
    re-emergen. **1 sep erbij:** Blightscale Wretch/Toxic Womb/Spectral Head-volgorde gefixed,
    Revenge-nameplate-shift gefixed. `RAID_BOSS_ULATEK_STEPS` (`Locales/RaidTips.lua:46`) noemt
    vier andere spell-ID's (1292403, 1287265, 1286860 Venomous Heart, 1290779) en geen van deze
    zes genoemde ability-namen — en zegt er zelf al bij "ze is nooit op de PTR verschenen... reken
    op verrassingen, deze pagina wordt gecorrigeerd uit echte pulls". Deze stroom aan Ula'tek-
    hotfixes bevestigt dat die disclaimer terecht stond, maar spreekt niets concreets in onze tip
    tegen. MEASURED (0 treffers op alle zes namen). **[RAAKT ONS NIET]**
  - **1 sep — Tidebound Grotto (Nymrissa Wavecaller):** Frost Orb-duur 16→12s, schade/gezondheid
    omlaag voor kleinere groepen. `RAID_BOSS_NYMRISSA_*` (`Locales/RitualTips.lua:114-116`) noemt
    wél twee spell-ID's voor haar lijn-aanval (1282937, Mythic 1268562) en de murloc-add
    (1257717), maar geen Frost Orb en geen duur-cijfer. MEASURED (0 treffers op "Frost Orb" in de
    Nymrissa-tips specifiek — het spell-ID 1313448 in `Modules/HazardData.lua:234` is alleen een
    glow-registratie, geen tekstclaim). **[RAAKT ONS NIET]**
  - **1 sep — Murder Row, Xathuux the Annihilator:** Axe Toss deed soms te weinig schade, nu
    gefixed. `DGN_TIP_MR_XATHUUX_STEPS` (`Locales/DungeonTips.lua:82`) noemt drie andere spell-
    ID's (1214637, 474197, 473898 = Legion Strike) — "Axe Toss" komt nergens voor. MEASURED.
    **[RAAKT ONS NIET]**
  - **1 sep — Item: Satchel of Corrosive Coins (verkocht door Er'iyne) is niet meer uniek.** Geen
    van beide namen staat ergens in de repo (0 treffers, tegen de Corrosive-Coin-positieve-
    controle hierboven). MEASURED. **[RAAKT ONS NIET]**
  - **1 sep — Quests: Midnight World Quests gaven geen Adventurer Crests; gefixed.** "Adventurer
    Crest" staat nergens in de repo (0 treffers, tegen de crest-positieve-controle hierboven) —
    we claimen nergens welke crest een world quest geeft. MEASURED. **[RAAKT ONS NIET]**
  - **1 sep — Delves: "Trinkets no longer drop as abundantly."** Generieke drop-rate-uitspraak,
    geen delve of tier genoemd. Alle "trinket"-treffers in de repo zijn keybind-uitrustingsslots
    (`INVTYPE_TRINKET`) of cooldown-tracker-entries — geen enkele claimt een droprate. MEASURED.
    **[RAAKT ONS NIET]**
  - **Klassen- en PvP-balans (beide lijsten, tientallen % op schade/genezing/kosten, o.a. Frost
    DK, Vengeance DH, Feral Druid, Mistweaver, Protection Paladin, Assassination Rogue, Farseer
    Shaman):** Midnight Helper volgt geen rotatie- of balanscijfers — de klassemodules
    (`HealerCooldowns.lua`, `TankToolkit.lua`, `KeybindRoles_*.lua`) registreren alleen spell-ID's
    voor keybind-layout en cooldown-alerts (bv. Swiftmend 18562, Fel Devastation 212084), zonder
    schade- of genezingspercentage te claimen. Steekproef MEASURED op vijf genoemde spells (Fel
    Devastation, Swiftmend, Blaze of Glory, Preemptive Maneuver, Howling Blast) bevestigt dit;
    voor de rest INFERRED uit de bekende scope van deze addon. **[RAAKT ONS NIET]**
  - **Overig zonder addon-claim:** Den of Nalorakk (Food Offering-mount-bug), PvP Training
    Grounds-interruptquest-credit-bug — geen van beide staat in onze data. **[RAAKT ONS NIET]**

  Bron: Exa `web_fetch_exa` op de Wowhead Blue Tracker-spiegels van news.blizzard.com's
  "Hotfixes: September 1, 2026" en "Hotfixes: August 31, 2026" (volledige artikeltekst gelezen,
  niet alleen samenvatting); WebSearch ter bevestiging dat er nog geen lijst van 2 sep is.
  Codebase-kant: `grep` (case-insensitive, hele repo, niet beperkt tot een bestandenlijst) op alle
  hierboven genoemde ability-, item- en questnamen, plus gerichte reads van `Locales/RaidTips.lua`,
  `Locales/RitualTips.lua`, `Locales/DungeonTips.lua`, `Locales/DelveStoryData.lua`,
  `Modules/RaidCoachData.lua`, `Modules/HazardData.lua`, `Modules/Openables.lua`,
  `Modules/VaultAdvisor.lua`, `Modules/HealerCooldowns.lua`, `Modules/TankToolkit.lua` — allemaal
  vandaag gelezen. **[RAAKT ONS NIET]** — geen van de gevonden hotfixes spreekt een geshipte claim
  tegen. Geen open actiepunt.

---

- [2026-09-03] ✅ **Geen tegenspraak gevonden op de hotfixes van 2 sep; voor 3 sep is er nog
  niets gepubliceerd** — dat laatste is "heeft nog niet gedraaid", niet "niets gevonden".
  `news.blizzard.com` gaf op WebFetch weer `EGRESS_BLOCKED`; via Exa `web_fetch_exa` is
  `https://news.blizzard.com/en-us/article/24296142/hotfixes-september-2-2026` **volledig zelf
  gelezen** (niet alleen een samenvatting) — dit is Blizzard's doorlopende hotfix-artikel, sectie
  "September 2, 2026". Een poging op een expliciete "...-september-3-2026"-URL gaf dezelfde 2-sep-
  inhoud terug (geen 404 gezien, dus geen 100% bewijs dat 3 sep niet bestaat) en een gerichte
  Exa-zoekopdracht op de exacte titel "Hotfixes: September 3, 2026" gaf nul resultaten. Beide
  samen: MEASURED dat er voor 3 sep nog niets gevonden kán worden, niet een garantie dat het nooit
  komt.

  **Sectie "September 2, 2026" (Delves/Professions/Quests: leeg — Blizzard laat lege categorieën
  gewoon weg; Dungeons and Raids en Items volledig gelezen):**
  - **The Venomous Abyss → Ula'tek:** Soul Constrictor-duur naar 5s op Mythic; Blight Vein-schade
    -25% op Mythic (een vervolg-tuning op de Blight Vein-*bug* die al op 31 aug gefixed was — dit
    is een apart, nieuw balans-hotfix, geen duplicaat); een Doomscale Egg kon nog opgeraapt worden
    nadat Ravenous Doomscale spawnt terwijl Doomscale Warden nog leeft, plus extra bescherming
    tegen dubbel oprapen van één ei. Onze `RAID_BOSS_ULATEK_STEPS` (`Locales/RaidTips.lua:46`,
    en de zes vertaalde varianten) noemt vier spell-ID's (1292403, 1287265, 1286860 "Venomous
    Heart", 1290779) generiek zonder namen — "Soul Constrictor", "Blight Vein", "Doomscale Egg",
    "Ravenous Doomscale" en "Doomscale Warden" komen er niet in voor. MEASURED (0 treffers op alle
    vijf namen in `Locales/RaidTips.lua` en repo-breed; positieve controle: dezelfde repo-brede
    zoekvorm vond "Doomscale Warden" wel terug als encounter-NPC-ID-lijst in
    `docs/PTR_S2_ENCOUNTERS.md:79` en "Blight Vein" in deze eigen watch-historie — het patroon
    werkt dus op deze schaal). **[RAAKT ONS NIET]**
  - **Items:** resterende Great-Vault-items die niet met de Catalyst te converteren waren, gefixed;
    een bug waarbij bepaalde non-armor-items ten onrechte als Catalyst-converteerbaar leken,
    gefixed (relog kan nodig zijn). Onze Catalyst-tekst (`Locales/enUS.lua:1086-1095,1725-1726`,
    `Modules/TierSet.lua` — o.a. `TIER_CATALYST_NAME`, `SetCatalystWaypoint`) legt alleen de
    algemene mechaniek uit (stat-behoud, 8 charges per personage, waypoint naar de locatie) en
    claimt nergens *welke* itemtypes of -bronnen wel/niet converteerbaar zijn. MEASURED: 0
    treffers op "convert"/"vault"/"armor" (case-insensitive) in `Modules/TierSet.lua` en
    `Modules/VaultAdvisor.lua`, tegen een in dezelfde bestanden geslaagde positieve controle
    (`function`/`local`/`ns.` matcht daar gewoon). **[RAAKT ONS NIET]**

  Bron: Exa `web_fetch_exa`, volledige artikeltekst van news.blizzard.com's "Hotfixes: September 2,
  2026" (sectie 2 sep zelf gelezen; sectie 1 sep in hetzelfde artikel was al afgedekt in de vorige
  entry en niet opnieuw volledig herlezen). Exa `web_search_exa` om het ontbreken van een 3-sep-
  artikel te bevestigen. Codebase-kant: `grep` case-insensitive over de hele repo op alle hotfix-
  termen hierboven, plus gerichte reads van `Locales/RaidTips.lua`, `Locales/enUS.lua`,
  `Modules/TierSet.lua`, `Modules/VaultAdvisor.lua`, `Modules/HazardData.lua`,
  `docs/PTR_S2_ENCOUNTERS.md` — allemaal vandaag gelezen. **[RAAKT ONS NIET]** — geen van de
  gevonden hotfixes spreekt een geshipte claim tegen. Geen open actiepunt; 3-sep-hotfixes volgen
  in een volgende run zodra ze gepubliceerd zijn.

---

- [2026-09-04] ✅ **Hotfixes van 3 sep gelezen (nieuw sinds gisteren) — één zachte match met een
  al bekende open vraag, verder geen tegenspraak.** `news.blizzard.com` gaf op WebFetch niet
  geprobeerd; direct via Exa `web_fetch_exa` met `?nocache=20260904` op de doorlopende
  hotfix-URL — **volledige artikeltekst zelf gelezen**, sectie "September 3, 2026" bovenaan (dus
  nieuwer dan de "September 2, 2026"-sectie die gisteren als nieuwste gold — geen cache-probleem).
  Delves en Professions: **leeg** in de 3-sep-sectie (Blizzard laat lege categorieën gewoon weg,
  net als eerdere dagen) — niets om te vergelijken. Achievements, Classes, Dungeons and Raids,
  Items, Quests: volledig gelezen.

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -ri "Ruby Life
  Pools"` geeft treffers in `Modules/DungeonRosterData.lua:280`, `Modules/FlightNetworkData.lua:95`,
  `Modules/FlightPointsData.lua:844` en meerdere docs; `grep -ri Guillotine` geeft treffers in
  `Locales/RaidTips.lua` (7×, alle taalvarianten), `Modules/RaidCoachData.lua:139` en
  `Modules/TeamMacrosData.lua:600-605`. Beide patronen werken dus op deze schaal — de 0-treffers
  verderop zijn gemeten afwezigheid.

  **Bevindingen:**
  - **Achievements — Spark in the Night gaf geen credit voor de Sparks-of-War-quest bij afronding
    in Coiled Isle, Val of Naigtal; nu gefixed.** Dit is al gelogd als kandidaat-feit door de
    data-wachter (`docs/PTR_12.0.7_DATA.md`, entry [2026-09-04], achievementID 61465 via Wowhead)
    — dat is zijn lane, niet de mijne, dus ik herhaal het feit niet. Wat wél mijn lane is: raakt dit
    een geshipte claim? **Bijna.** `Modules/Showdowns.lua:24-41` citeert zelf al een oudere hotfix
    (13 aug, verbatim: "The Naigtal and Val Sparks of War quests will no longer be offered when
    Season 2 begins") en zet er zelf een vraagteken bij: "WHICH QUESTS ARE MEANT IS NOT SETTLED" —
    wij shippen Showdown on Naigtal/Val (96717/96718/96713) als vermoedelijke match, expliciet als
    "likely, not measured". De 3-sep-hotfix noemt nu een **derde zone, Coiled Isle**, die in onze
    eigen 13-aug-quote niet voorkwam. Dat spreekt onze tekst niet tegen (we claimen zelf al niet
    meer dan "likely"), maar het is wel een nieuw gegeven dat relevant is voor precies de vraag die
    daar openstaat. MEASURED (citaat hierboven uit `Modules/Showdowns.lua:24-27,39-41` gelezen).
    **[RAAKT ONS]** — geen actie nodig, maar Rob/wie
    `Showdowns.lua`'s open vraag oppakt kan deze derde zone meenemen.
  - **Classes — Priest Holy (Renew/Renewed Vigor 2-set) en Shaman Restoration Totemic (Oversurge)
    fixes.** Pure spec-balans/mechaniek-fixes op class-kant; Midnight Helper volgt geen rotatie- of
    setbonus-gedrag (gevestigd patroon, zie eerdere entries). **[RAAKT ONS NIET]**
  - **Dungeons and Raids — Ruby Life Pools:** de Radiant Drake entrance-return-NPC verscheen niet
    in Mythic+ na de eindbaas; nu gefixed. Onze drie treffers op "Ruby Life Pools" zijn een
    dungeon-roster-naam, een flight-network-node en flightpoint-coördinaten — geen enkele claimt
    iets over NPC-gedrag na de eindbaas. MEASURED (0 treffers op "Radiant Drake" repo-breed).
    **[RAAKT ONS NIET]**
  - **Dungeons and Raids — The Venomous Abyss → Ula'tek:** Caustic Waves kunnen niet meer ontweken
    worden door eronderdoor te zwemmen; een fout in de Blight Vein-spellbeschrijving (verkeerde
    schadewaarde in de tooltip) gecorrigeerd. `RAID_BOSS_ULATEK_STEPS` (`Locales/RaidTips.lua:46`,
    zes taalvarianten) noemt vier andere spell-ID's zonder namen en zegt niets over zwemmen of een
    schadewaarde. MEASURED (0 treffers op "Caustic Waves" repo-breed). **[RAAKT ONS NIET]**
  - **Items — Zul'jin's Guillotine Technique (trinket), effect Perfected Guillotine:** target niet
    langer vijanden buiten combat voor het tweede doelwit. ⚠️ Naamcollision gecontroleerd: onze
    "Guillotine"-treffers zijn allemaal de Coiled-Altar-boss-mechaniek (Zul'jan-encounter,
    `RAID_BOSS_COILEDALTAR_STEPS`) of een macro-template (`Modules/TeamMacrosData.lua:600-605`,
    generieke `/cast [@cursor] Guillotine` voor eigen class-abilities) — geen ervan is deze trinket.
    MEASURED. **[RAAKT ONS NIET]**
  - **Quests — The Darkwell blijft nu staan voor characters die "War of Light and Shadow" niet
    hebben afgerond maar wel de Arator-quests van "Curse of Ula'tek" hebben voltooid.** Ook al
    gelogd als kandidaat-feit door de data-wachter (`docs/PTR_12.0.7_DATA.md`, entry [2026-09-04]).
    Voor mijn lane: ⚠️ naamcollision gecontroleerd en bevestigd geen overlap — de enige "Darkwell"
    in de repo is `RAID_BOSS_LURA_STEPS` (`Locales/RaidTips.lua:91`, zeven taalvarianten): "The
    Darkwell in the center is instant death" tijdens de L'ura-fight in March on Quel'Danas. Andere
    content, andere betekenis van dezelfde naam. `Modules/CampaignLeadIn.lua` kent "War of Light
    and Shadow" en de Arator-keten wel bij naam maar claimt nergens iets over een wereldobject dat
    wel/niet blijft staan — dus geen tegenspraak, wel dezelfde open kandidaat die de data-wachter al
    noemde. MEASURED. **[RAAKT ONS NIET]**

  Bron: Exa `web_fetch_exa` met cache-buster op news.blizzard.com's doorlopende hotfix-artikel,
  sectie "September 3, 2026" volledig gelezen. Codebase-kant: `grep` case-insensitive over de hele
  repo op alle hierboven genoemde namen, plus gerichte reads van `Modules/Showdowns.lua`,
  `Modules/ResetRoutine.lua`, `Locales/RaidTips.lua`, `Modules/RaidCoachData.lua`,
  `Modules/TeamMacrosData.lua`, `Modules/GearEnchantCheck.lua`, `Modules/CampaignLeadIn.lua`,
  `Modules/DungeonRosterData.lua`, `Modules/FlightNetworkData.lua`,
  `Modules/FlightPointsData.lua` — allemaal vandaag gelezen. **[RAAKT ONS NIET]**, op één zachte
  [RAAKT ONS] na (Sparks-of-War/Coiled-Isle, hierboven) die geen bestaande claim tegenspreekt maar
  wel een al openstaande vraag in `Showdowns.lua` raakt. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

- [2026-09-05] ✅ **Hotfixes van 4 sep gelezen (nieuw sinds gisteren) — geen tegenspraak, één
  onbeslisbare op ID-niveau.** `news.blizzard.com` gaf op WebFetch weer `EGRESS_BLOCKED`; via Exa
  `web_fetch_exa` met `?nocache=20260905` op de doorlopende hotfix-URL **volledige artikeltekst
  zelf gelezen** — sectie "September 4, 2026" bovenaan, dus nieuwer dan de "September 3"-sectie
  die gisteren als nieuwste gold (geen cache-probleem; ook de API- en data-wachter zagen vandaag
  dezelfde 4-sep-sectie als nieuwste). Delves, Professions en Quests: **leeg** in de 4-sep-sectie
  — niets om te vergelijken. Classes, Dungeons and Raid, Housing, Items: volledig gelezen.

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -rin "Wondrous
  Synergist"` geeft een treffer in `Locales/enUS.lua:948` (en de vertaalde varianten) — een echte
  item-naam wordt op deze schaal gevonden. De 0-treffers hieronder zijn dus gemeten afwezigheid,
  niet een grep die niets kan vinden.

  **Bevindingen:**
  - **Dungeons and Raids — The Venomous Abyss → Ula'tek: "Fixed an issue where applications of
    Ingested Venom could apply on a target affected by Serpent's Bite."** ⚠️ **Dit is niet met
    een naam-grep te beslissen.** `RAID_BOSS_ULATEK_STEPS` (`Locales/RaidTips.lua:51`, zeven
    taalvarianten) noemt uitsluitend kale `{SPELL:id}`-links ("Soak {SPELL:1300530} en
    {SPELL:1299757} — maar niet terwijl je {SPELL:1300685} draagt") — geen van die ID's staat
    ergens anders in de repo met een naam erbij (`grep` op alle vijf ID's: 0 treffers buiten
    `RaidTips.lua` zelf), dus ik kan niet vaststellen of Ingested Venom/Serpent's Bite een van
    deze soak-mechanieken IS. Geen ID gegokt. MEASURED dat de vraag onbeslisbaar is met wat in de
    repo staat; INFERRED dat het toch waarschijnlijk geen tekst-wijziging vereist, want (a) dit is
    een bugfix op een overlap-edge-case, geen mechaniek-herontwerp, en (b) `Modules/RaidCoachData.lua:117`
    zegt al expliciet "NOBODY HERE HAS DONE THESE FIGHTS" en `RAID_PRERELEASE_NOTE`
    (`Locales/RaidTips.lua:31`, nog steeds ongated aanwezig, `Modules/RaidGuide.lua:67`) toont bij
    Ula'tek al de waarschuwing "written before the raid opened … verify against the fight" — deze
    hotfix valt dus binnen een risico dat we al hardop benoemen, niet een nieuw gat. **[RAAKT ONS
    NIET]** als actiepunt vandaag, maar geen bevestigde non-match — wie deze fight ooit natoetst
    kan deze twee soak-ID's meteen meenemen.
  - **Housing — Endeavors → Vacation Season: Secret Souvenir-verzamelen kon achievement-credit
    missen; retroactief hersteld.** 0 treffers op "Secret Souvenir" of "Vacation Season" repo-breed;
    de enige "housing"-treffers in `Locales/enUS.lua`/`nlNL.lua` gaan over housing-decor als
    beloning (Ritual-renown, profession-goud-gids) — geen enkele over achievement-tracking. Ook al
    los bevestigd door de data-wachter (`docs/PTR_12.0.7_DATA.md`, entry [2026-09-05]) vanuit zijn
    eigen lane; dit is mijn onafhankelijke contradictie-check, geen doublure van zijn feit.
    MEASURED. **[RAAKT ONS NIET]**
  - **Items — vijfde catalyst-fix (spiegelrichting): niet-set class-armor leek ten onrechte wél
    (opnieuw) catalyseerbaar.** Ook al gelogd als feit door de data-wachter. Voor mijn lane:
    `TierSet.lua`/`OmniumFolio.lua`/`AccountWeeklyChecklist.lua` (alle drie gegrept op "catalyst")
    hardcoden geen eigen lijst van welke items catalyseerbaar zijn — ze wijzen naar de
    Catalyst-locatie en laten de client zelf tonen wat in aanmerking komt. Een UI-bug in die
    lijst raakt dus geen bewering die wíj doen. MEASURED. **[RAAKT ONS NIET]**
  - **Items — Preternatural Antivenom trinket: absorb-cap en genezingspercentage voor healers
    waren te laag, nu gecorrigeerd.** 0 treffers op "Preternatural" of "Antivenom" repo-breed.
    MEASURED. **[RAAKT ONS NIET]**
  - **Classes — Druid Balance (Stellar Amplification, Twin Moons-range) en Shaman Enhancement
    (Venomous Abyss 4-set/Crash Lightning) fixes.** Pure spec-balans, gevestigd patroon dat MH
    niet volgt. **[RAAKT ONS NIET]**

  Bron: Exa `web_fetch_exa` met cache-buster op news.blizzard.com's doorlopende hotfix-artikel,
  sectie "September 4, 2026" volledig gelezen. Codebase-kant: `grep` case-insensitive over de hele
  repo op alle hierboven genoemde namen en spell-ID's, plus gerichte reads van
  `Modules/RaidCoachData.lua`, `Locales/RaidTips.lua`, `Modules/RaidGuide.lua`,
  `Modules/TierSet.lua`, `Modules/OmniumFolio.lua`, `Modules/AccountWeeklyChecklist.lua` —
  allemaal vandaag gelezen. **[RAAKT ONS NIET]** op alle vijf bevindingen, met één expliciete
  kanttekening (Ula'tek soak-ID's) die onbeslisbaar blijft zolang niemand de fight loopt. Geen
  actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

- [2026-09-06] 🔁 **Niets nieuws sinds 4 sep — zelf opnieuw gemeten, niet uit een andere log
  overgenomen.** Vorige entry (5 sep) dekte de hotfixes van 4 sep volledig (Classes, Dungeons and
  Raid, Housing, Items gelezen; Delves/Professions/Quests waren toen al leeg). Vandaag: `Exa
  web_fetch_exa` op `news.blizzard.com/en-us/article/24296142?nocache=20260906`, **volledige
  artikeltekst zelf gelezen** — "September 4, 2026" staat nog steeds bovenaan als nieuwste sectie,
  byte-voor-byte dezelfde vier categorieën als op 5 sep gelogd. Onafhankelijk gecontroleerd met
  `web_search_exa` op "hotfixes September 5/6 2026": geen artikel met die datum bestaat, het
  nieuwste gevonden hotfix-artikel is en blijft "Hotfixes: September 4, 2026"
  (news.blizzard.com/.../hotfixes-september-4-2026, secundair bevestigd door een mmos.com-stuk
  gedateerd 5 sep dat dezelfde 4-sep-lijst samenvat). **Positieve controle op de cache-val
  zelf:** dezelfde zoekmethode vindt zonder moeite de aparte artikelen voor 1, 2, 3 én 4 september
  — dus de zoekopdracht kan wél nieuwe datums vinden, en het ontbreken van 5/6 sep is een echte
  afwezigheid, geen kapotte query. Dit dekt zich bovendien met wat de API-, PTR- en data-wachter
  vandaag onafhankelijk van elkaar en van mij vonden (allen: nieuwste hotfixsectie nog steeds 4
  sep) — geconvergeerde metingen, geen citaat van hun log.
  Extra zoekpogingen op blue posts over Delves/beroepen/quests sinds 4 sep leverden alleen ruis op
  (oude forumthreads uit eerdere patches, en het 12.1.5-PTR-overzicht — dat laatste is expliciet
  `docs/PTR_12.1_WATCH.md`'s terrein, niet het mijne, dus niet meegenomen). MEASURED: geen nieuwe
  hotfix-sectie. MEASURED: Delves/Professions/Quests waren en zijn leeg in de nieuwste sectie, dus
  niets om tegen de repo te toetsen. Geen enkele bevinding vandaag. **[RAAKT ONS NIET]** —
  bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260906 (volledig gelezen via
  Exa) · web_search_exa "hotfixes September 5/6 2026" (geen resultaat nieuwer dan 4 sep).

---

- [2026-09-07] 🔁 **Nog steeds niets nieuws sinds 4 sep — dag 3 op rij, opnieuw zelf gemeten.**
  `Exa web_fetch_exa` op `news.blizzard.com/en-us/article/24296142?nocache=20260907`, **volledige
  artikeltekst zelf gelezen** — "September 4, 2026" staat nog steeds bovenaan, byte-voor-byte
  dezelfde vier categorieën (Classes, Dungeons and Raid, Housing, Items) als op 5 en 6 sep gelogd;
  Delves/Professions/Quests blijven leeg. Twee losse cache-vallen expliciet getest: de URL's
  `.../hotfixes-september-6-2026?nocache=20260907` en `.../hotfixes-september-7-2026?nocache=20260907`
  geven **beide** gewoon de 4-sep-inhoud terug (Blizzard's server, geen doorverwijzing/404) — dus
  het gissen van een datum in de URL bewijst niets, alleen het doorlopende artikel telt.
  **Positieve controle:** `web_search_exa` op "Hotfixes: September 6/7, 2026" vindt voor
  news.blizzard.com niets nieuwers dan 4 sep, maar vindt wél een bluetracker.gg-artikel
  "Hotfixes: September 7" — bij lezing bleek dat over **WoW: Legion** te gaan (classic-realm,
  Demon Hunter Sigils/Discipline Priest artifact traits/Assault on Violet Hold), niet over
  Midnight/12.1. Ruis, niet een gemiste retail-hotfix; dezelfde zoekmethode vindt dus wél
  content, wat bevestigt dat het ontbreken van een retail 5/6/7-sep-artikel een echte afwezigheid
  is en geen kapotte query. Secundair bevestigd door MMO-Champion (gepubliceerd 5 sep, vat exact
  de 4-sep-lijst samen, niets nieuwers). Dit convergeert met wat de API-, PTR- en data-wachter
  vandaag (7 sep) elk apart al vonden — zie hun eigen commits van vandaag, niet hier geciteerd.
  MEASURED: geen nieuwe hotfix-sectie sinds 4 sep. Geen codebase-vergelijking nodig — er is niets
  nieuws om tegen te toetsen. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260907 (volledig gelezen via Exa) ·
  web_search_exa "Hotfixes: September 6/7, 2026" (nieuwste retail-treffer blijft 4 sep).

---

- [2026-09-08] 🔁 **Dag 4 zonder nieuwe hotfix-sectie — één nieuwe bron gecheckt, geen tegenspraak.**
  `Exa web_fetch_exa` op `news.blizzard.com/en-us/article/24296142?nocache=20260908b`, **volledige
  artikeltekst zelf gelezen**: "September 4, 2026" staat nog steeds bovenaan, secties 1-4 sep
  byte-voor-byte gelijk aan wat al gelogd staat. Dit convergeert met de data-wachter van vandaag
  (`docs/PTR_12.0.7_DATA.md`, entry [2026-09-08]: dezelfde sectie, dubbel geverifieerd tegen twee
  onafhankelijke bronnen) en de API-wachter (geen API-wijzigingen) — niet overgenomen, zelf opnieuw
  gelezen.

  **Nieuwe bron dit run, aangedragen door de PTR-wachter:** diens entry van vandaag noemt een
  Blizzard "WoW Weekly"-verzamelartikel (24298589) met het punt *"The Venomous Abyss Raid Finder
  Wing 3 Now Live"*, en merkt terecht op dat een live-contentstatus in mijn lane hoort, niet de
  zijne. Zelf gelezen: het artikel zegt alleen dat LFR-wing 3 van The Venomous Abyss nu open is —
  geen bossnamen, geen datum, geen mechaniekwijziging, gewoon de reguliere wekelijkse wing-rotatie.
  Getoetst tegen `Modules/RaidCoachData.lua`, `Locales/RaidTips.lua` en `Modules/RaidGuide.lua`
  (alle drie gegrept op `LFR`/`wing`/`Raid Finder`, alle drie vandaag gelezen): geen van de drie
  claimt iets over wélke wing wélke bosses bevat of wanneer een wing opengaat — de vaste bosvolgorde
  daar gaat over encounter-volgorde binnen de raid, niet over LFR-wing-indeling. Niets om tegen te
  spreken. MEASURED. **[RAAKT ONS NIET]**

  📌 **Zijspoor in de eigen methode, het melden waard.** De eerste grep (`\bLFR\b` zonder
  woordgrens) gaf 86 bestanden terug; bijna alle "treffers" bleken `ScrollFrame` te zijn
  (`...rollFrame` bevat toevallig de letters `lFr` op een rij) — een vals-positief door de
  substring, niet door een kapotte zoekvorm. Met `\bLFR\b` (woordgrens) daalde dat naar de échte
  treffers: `Locales/OmniumFolio.lua` (wekelijkse Folio-doel "LFR wing boss", alle zeven talen) en
  meerdere `ACADEMY_*_RAID_*`-teksten in `ptBR.lua`/`nlNL.lua`/`itIT.lua`. Dat is meteen de
  positieve controle op dezelfde repo-brede scope als de claim hierboven: het patroon vindt LFR
  waar het echt staat, dus de 0 treffers in de drie raid-bestanden zijn gemeten afwezigheid.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260908b (volledig gelezen via
  Exa) · https://news.blizzard.com/en-us/article/24298589/blizzcon-2026-midnight-12-1-5-and-more-in-this-weeks-wow-weekly?nocache=20260908c
  (volledig gelezen via Exa).

---

- [2026-09-09] 🔁 **Dag 5 zonder nieuwe hotfix-sectie — dus geen nieuwe hotfix-vergelijking; wel
  twee live-events gecheckt op tegenspraak, geen gevonden.** `Exa web_fetch_exa` met
  `?nocache=20260909d` op news.blizzard.com's doorlopende hotfix-artikel, **volledige artikeltekst
  zelf gelezen**: "September 4, 2026" staat nog steeds bovenaan, Classes/Dungeons and Raid/
  Housing/Items byte-voor-byte gelijk aan wat al in [2026-09-05] gelogd staat. Delves/Professions/
  Quests waren en zijn leeg in die sectie. **Positieve controle:** een losse `web_search_exa` op
  dezelfde pagina geeft zijn eigen gepubliceerde titel/datum ongewijzigd terug — geen cache-val.
  Dit is dag 5 op rij zonder nieuwe hotfix-sectie, convergerend met de API- en PTR-wachter van
  vandaag (beiden ook nog op 4 sep). Niets nieuws om tegen de repo te toetsen op hotfix-vlak.

  **Twee live-events, aangedragen door de data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`,
  entries [2026-09-09]), zelf getoetst op tegenspraak — dat is mijn vraag, niet de zijne:**
  - **Winds of Mysterious Fortune (wereldevent, 8 t/m 22/23 sep):** +50% reputatie op vrijwel alle
    facties, **expliciet uitgezonderd Zul'jarra's Forces en Captain Tokka's Crew**. Relevant omdat
    een verkeerde MH-tekst hier zou kunnen claimen dat de renowngrind voor Zul'jarra's Forces
    versneld is tijdens het event. `grep -i "Zul'jarra's Forces"` (repo-breed): treffers in
    `Modules/MountProgress.lua:119` en `Modules/CorrosiveCodexHunts.lua:290` — beide noemen alleen
    Renown-drempels/node-zichtbaarheid, geen van beide claimt een reputatie-tempo of een
    eventbonus. Geen enkele treffer op "Winds of Mysterious Fortune"/"Mysterious Fortune" zelf.
    MEASURED. **[RAAKT ONS NIET]**
  - **Midnight Dungeon Event (weekly, "voltooi 4 dungeons op Mythic voor een Heroic Cache of
    Amani Treasures"):** 0 treffers op "Dungeon Event" of "Amani Treasures" repo-breed — dit
    bestaat nog nergens in MH, dus er is niets om tegen te spreken (het is een ontbrekend stuk
    content, geen tegenspraak — Rob beslist of het de moeite waard is om te bouwen). MEASURED.
    **[RAAKT ONS NIET]**
  - 📌 **Positieve controle voor beide greps, zelfde repo-brede scope:** `grep -i "Trader's
    Tender"` geeft treffers in `Modules/TradingPost.lua:2,13,19` (currency 2032) — het patroon
    vindt dus wél iets op deze schaal wanneer het er is; de 0-treffers hierboven zijn gemeten
    afwezigheid.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260909d (volledig gelezen via
  Exa, hotfixkant) · `docs/PTR_12.0.7_DATA.md` entries [2026-09-09] als aanleiding voor de twee
  live-events (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte MH-tekst) ·
  codebase: `grep` case-insensitive repo-breed op alle bovengenoemde termen, plus gerichte reads
  van `Modules/MountProgress.lua`, `Modules/CorrosiveCodexHunts.lua`, `Modules/TradingPost.lua`,
  `Modules/EventScheduler.lua` — allemaal vandaag gelezen. **[RAAKT ONS NIET]** op alle punten.
  Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-09-10] ⚠️ **Nieuwe sectie "September 9, 2026" (eerste sinds 4 sep) — één geldige tekstuele
  tegenspraak-kandidaat op Ula'tek, verder geen tegenspraak.** `Exa web_fetch_exa` met
  `?nocache=20260910` op news.blizzard.com's doorlopende hotfix-artikel, **volledige artikeltekst
  zelf gelezen**: sectie "September 9, 2026" staat nu bovenaan, dus nieuwer dan de "September 4"-
  sectie die vijf dagen op rij ([2026-09-05] t/m [2026-09-09]) de nieuwste was — geen cache-val,
  gewoon nieuwe content. Onafhankelijk bevestigd door `web_search_exa`: een consolepcgaming.com-
  artikel gepubliceerd 10 sep citeert dezelfde 9-sep-hotfixlijst woordelijk. Categorieën in de
  9-sep-sectie: Achievements, Classes, Delves, Dungeons and Raids, Items, Player versus PvP, Prey,
  The Burning Crusade Classic (ander spel, niet retail — genegeerd). **Professions en Quests: leeg**
  in deze sectie (Blizzard laat lege categorieën gewoon weg, zelfde patroon als eerdere dagen) —
  niets om te vergelijken.

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -ri "Entombed
  Sentinels"` geeft treffers in `Modules/RaidCoachData.lua:90` en `docs/PTR_S2_ENCOUNTERS.md:73`;
  `grep -ri "Sentinel of Winter"` geeft een treffer in `Modules/DungeonRosterData.lua:121`. Beide
  patronen vinden dus iets op deze schaal — de 0-treffers verderop zijn gemeten afwezigheid.

  **Bevindingen:**
  - **Achievements — Soft Underbelly is nu account-wide.** Wij tracken achievementID 62601 zelf
    (`Modules/AchievementsData.lua:173`) puur als coördinaten-/checklist-node-lijst, gelezen live
    via `GetAchievementCriteriaInfo` (client-side, dus automatisch account-wide-bewust) — nergens
    claimen we dat voortgang per personage apart telt. MEASURED (`Modules/AchievementsData.lua:93,
    160-179`, `Modules/Achievements.lua:93-99` gelezen). **[RAAKT ONS NIET]**
  - **Delves — Bountiful Coffers gaven geen Zul'jarra's Forces-reputatie; nu gefixed.** Onze
    Bountiful-Coffer-tekst (`Modules/Delves.lua:774-780`) gaat over gear-tier/track-cijfers (Trove-
    hunter's Bounty, Champion/Hero-tracks), niet over welke factie-reputatie de coffer geeft. Onze
    Zul'jarra's-Forces-treffers (`Modules/MountProgress.lua:119`, `Modules/CorrosiveCodexHunts.lua:290`,
    beide eerder gemeten) gaan over Renown-drempels voor mounts/achievements, niet over de coffer als
    rep-bron. MEASURED (0 treffers op "Bountiful Coffer" + "reputation"/"reputatie" in dezelfde zin,
    repo-breed). **[RAAKT ONS NIET]**
  - **Dungeons and Raids — Den of Nalorakk: player pets konden The Winter Squall niet beschadigen;
    nu gefixed.** ⚠️ Naamcollision gecontroleerd: "The Winter Squall" zelf staat 0× in de repo. De
    boss heet bij ons "Sentinel of Winter" (`Modules/DungeonRosterData.lua:121`) met de ability
    "Raging Squalls" ({SPELL:1235623}, `Locales/DungeonTips.lua:95` + 6 taalvarianten) — vermoedelijk
    dezelfde encounter onder een andere naam voor een add/verschijning, maar niet met zekerheid
    dezelfde entiteit. Onze tip zegt alleen "weef eromheen" (ontwijken), claimt niets over pets die
    hem wel/niet kunnen beschadigen — dus geen tekstuele tegenspraak, wel INFERRED dezelfde
    encounter. **[RAAKT ONS NIET]**
  - **Dungeons and Raids — The Venomous Abyss, Entombed Sentinels: Toxic Droplets stonden niet meer
    direct te ontploffen bij landen op een speler; Living Venom doorbreekt geen immuniteiten meer.**
    ⚠️ **Niet met een naam-grep te beslissen, zelfde situatie als de Ula'tek-soak-ID's uit
    [2026-09-05].** `RAID_BOSS_ENTOMBEDSENT_STEPS` (`Locales/RaidTips.lua:36-38`, zeven
    taalvarianten) noemt uitsluitend kale `{SPELL:id}`-links (1284588 stack-puzzel, 1288232
    group-soak, 1284251 grote adds, 1296878 Mythic-kleurwissel, 1284458/1284487 tank-swap, 1284483
    healer-dispel) — geen van die ID's staat ergens anders in de repo met een naam erbij, dus ik kan
    niet vaststellen of "Toxic Droplets" of "Living Venom" een van deze mechanieken IS. MEASURED dat
    de vraag onbeslisbaar is met wat in de repo staat. **[RAAKT ONS NIET]** als actiepunt vandaag,
    geen bevestigde non-match.
  - **Dungeons and Raids — The Venomous Abyss, The Lost Explorers: Hoji teleporteert nu terug naar
    het hoofdplatform als hij van de brug valt.** "Hoji" staat 0× in `Locales/`/`Modules/` (enige
    twee repo-treffers zijn in `docs/PTR_12.1_WATCH.md` en `docs/PTR_12.0.7_DATA.md`, niet in
    geshipte tekst). `RAID_BOSS_LOSTEXPLORERS_STEPS` (`Locales/RaidTips.lua:39`) gaat over interrupt,
    vloer-ontwijken en Tortollan-bezetenheid — geen brug, geen Hoji. Dit is een unstuck-fix, geen
    mechaniek die wij beschrijven. MEASURED. **[RAAKT ONS NIET]**
  - **🔴 Dungeons and Raids — The Venomous Abyss, Ula'tek: health-backstops toegevoegd zodat de boss
    "Rage of the Shackled" verlaat bij specifieke health-drempels.** "Rage of the Shackled" staat 0×
    in de repo — geen bevestigde naam-match. Maar `RAID_BOSS_ULATEK_STEPS` (`Locales/RaidTips.lua:51`,
    zeven taalvarianten) sluit zelf af met: "{SPELL:1286905} in de laatste fase is de soft enrage —
    **die stopt niet**." Als "Rage of the Shackled" dezelfde fase is als die soft enrage (aannemelijk
    qua naam en positie: laatste fase, een rage-mechaniek), dan zegt Blizzards hotfix nu juist dat de
    boss die fase ONDER bepaalde health-drempels wél verlaat — het tegenovergestelde van "stopt niet".
    ⚠️ Ik los deze ambiguïteit niet zelf op: spell-ID 1286905 staat nergens anders in de repo met een
    naam erbij, dus ik kan de identiteit niet bevestigen, en "stopt niet" kan ook alleen op de
    damage-toename slaan (blijft doorschalen) in plaats van op de fase zelf, wat geen tegenspraak zou
    zijn. MEASURED dat de vraag openstaat; INFERRED dat het de moeite waard is om na te trekken.
    **[RAAKT ONS]** — geen bevestigde tegenspraak, wel de sterkste kandidaat van vandaag; Rob/wie
    `RaidTips.lua`'s Ula'tek-tekst ooit natoetst kan dit meenemen.
  - **Items — Preternatural Antivenom trinket: effect werkte alleen op de drager, nu gefixed (los
    van de absorb-cap/genezingspercentage-fix van [2026-09-05]).** 0 treffers op "Preternatural" of
    "Antivenom" in `Locales/`/`Modules/` (de enige twee repo-treffers zijn deze eigen watch-historie).
    MEASURED. **[RAAKT ONS NIET]**
  - **Prey — spelers boven Preyhunter's Journey renown 6 krijgen nu op elk personage 500 Corrosive
    Coin per dag voor het verslaan van Ral'kala (was alleen het eerste personage).** Onze
    Preyhunter's-Journey-treffers (`Modules/Delves.lua:253-260`, `Modules/MountProgress.lua:134`)
    gaan over de renown-drempel als portal-gate, niet over een dagelijkse Corrosive-Coin-beloning
    voor Ral'kala. MEASURED (0 treffers op "Ral'kala" in `Locales/`/`Modules/`). **[RAAKT ONS NIET]**
  - **Achievements/Classes/PvP/Burning Crusade Classic, overig:** klassenbalans (Death Knight,
    Druid, Paladin, Priest, Shaman, Warrior — Cooldown Manager-tracking en kleine fixes), Evoker
    Preservation Stasis-exploit in arena's, en een Burning Crusade Classic-questfix (ander spel).
    Gevestigd patroon: MH volgt geen rotatie-/balanscijfers en geen Classic-content. **[RAAKT ONS
    NIET]**

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260910 (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft hotfixes September 9/10 2026" (consolepcgaming.com,
  gepubliceerd 10 sep, bevestigt dezelfde lijst onafhankelijk). Codebase-kant: `grep`
  case-insensitive repo-breed op alle hierboven genoemde namen en spell-ID's, plus gerichte reads
  van `Modules/AchievementsData.lua`, `Modules/Achievements.lua`, `Modules/Delves.lua`,
  `Modules/DungeonRosterData.lua`, `Locales/DungeonTips.lua`, `Locales/RaidTips.lua`,
  `Modules/RaidCoachData.lua`, `Modules/MountProgress.lua`, `Modules/CorrosiveCodexHunts.lua`,
  `Modules/Delves.lua` — allemaal vandaag gelezen. **[RAAKT ONS NIET]** op zeven van acht punten,
  **[RAAKT ONS]** op de Ula'tek-"Rage of the Shackled"-vraag (hierboven) — geen bevestigde
  tegenspraak, wel de sterkste openstaande kandidaat. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-09-11] ⚠️ **Sectie "September 10, 2026" volledig gelezen, geen tegenspraak — wel één
  bevestiging die onze eigen tekst een reden kan geven die hij nu mist.** `web_fetch_exa` op
  `news.blizzard.com/en-us/article/24296142?nocache=20260911c` (uniek per vandaag), **volledige
  artikeltekst zelf gelezen** (niet via search-samenvatting) tot en met "September 1, 2026".
  Nieuwste sectie is "September 10, 2026" — nieuwer dan de "September 9"-sectie die
  [2026-09-10] als laatste behandelde, dus geen cache-val. Categorieën met content-relevantie:
  Delves, Dungeons and Raids; Professions en Quests ontbreken opnieuw als kopje (Blizzard laat
  lege categorieën weg) — niets om te vergelijken. Onafhankelijk bevestigd: zowel de data- als de
  API-wachter lazen vanmorgen (03:4x UTC, vóór deze run) dezelfde 10-sep-sectie via hun eigen fetch
  en citeren er letterlijk uit (`docs/PTR_12.0.7_DATA.md:765-766`, `docs/API_WATCH.md`) — drie
  onafhankelijke fetches, zelfde inhoud.

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -rn
  "Twilight Crypts"` geeft tientallen treffers in `Modules/DelveChestData.lua`,
  `Modules/DelveTipsData.lua`, `Locales/DelveTips.lua` (alle zeven talen) — dit patroon vindt dus
  iets op deze schaal. De 0-treffers verderop (Domanaar+corpse, de twee nieuwe loot-namen,
  "Final Ascension"/spell-ID 1286921 met naam erbij) zijn gemeten afwezigheid.

  **Bevindingen:**
  - **Delves — Domanaar Enforcer kon een reeds dode corpse Devouren; nu gefixed.** "Domanaar" komt
    bij ons uitsluitend voor in Sunkiller Sanctum, en daar gaat het over het stelen van Energized
    Orbs (`Locales/DelveTips.lua:84`, alle zeven talen) — niets over corpses of Devour. "Enforcer"
    staat 0× als boss-/mob-naam in de repo (enige treffer is ongerelateerde Codex-Franse tekst).
    MEASURED (0 treffers op "Enforcer" als entiteit, repo-breed). **[RAAKT ONS NIET]**
  - **Delves — Twilight Crypts, variant "Loosed Loa": Explorer's League Supplies en de Abandoned
    Restoration Stone verschijnen er nu.** Onze route-tekst voor deze variant
    (`Locales/DelveTips.lua:66`, alle zeven talen: "Loosed Loa: Evasive Elixir to explore; kill
    Skeleton Charmers and totems — track Mot'amra, do not cross his path") en de chestlijst
    (`Modules/DelveChestData.lua:53-57`, zone 2504, drie quest-gebonden coördinaten) noemen geen
    enkel lootitem — dus geen tekstuele tegenspraak, alleen ontbrekende dekking. MEASURED (0
    treffers op beide itemnamen, repo-breed; ook al door de data-wachter gemeten,
    `docs/PTR_12.0.7_DATA.md:765`, onafhankelijk hier herhaald). **[RAAKT ONS NIET]**
  - **Dungeons and Raids — Den of Nalorakk: Nalorakk's Echoing Maul triggerde soms onbedoeld; nu
    gefixed.** Spell-ID 1242887 staat bij ons als kale hazard-trigger (`Modules/HazardData.lua:105`,
    encounter 2825) en in `Modules/MechanicNameProbe.lua:55` — geen van beide beschrijft wannéér
    hij hoort te vuren, dus geen tekstuele tegenspraak. `Locales/RaidTips.lua`'s
    `DGN_TIP_DN_NALORAKK_STEPS` noemt spell-ID 1242887 zelf niet. INFERRED: als de onbedoelde
    triggers vóór de fix meetelden in ons hazard-alarm, kan de alarmfrequentie voor deze cast na
    10 sep afnemen — geen actie nodig, geen bewering om te corrigeren. **[RAAKT ONS NIET]**
  - **🔴 Dungeons and Raids — The Venomous Abyss, The Lost Explorers: Mor'zahi's damage-escalatie
    tijdens Final Ascension reset nu bij een interrupt.** Onze eigen tip zegt al
    `RAID_BOSS_LOSTEXPLORERS_STEPS = "• Interrupt {SPELL:1286921}. ..."` (`Locales/RaidTips.lua:39`,
    zeven taalvarianten) als eerste en enige interrupt-instructie voor deze boss — Blizzards
    hotfix bevestigt dus dat interrupten hier telt, en geeft er voor het eerst een reden bij
    ("reset de schade-escalatie") die onze tekst nu niet heeft. ⚠️ Ik bevestig de identiteit niet:
    "Final Ascension" staat 0× met naam in de repo, en spell-ID 1286921 staat nergens anders met
    een naam erbij — de brontekst zelf noemt ook geen spell-ID (bevestigd door de data-wachter,
    `docs/PTR_12.0.7_DATA.md:766`). Kan dezelfde cast zijn (enige interrupt-call op deze boss), kan
    ook een andere cast in dezelfde fight zijn — niet met zekerheid vast te stellen vanuit de repo.
    MEASURED dat de vraag openstaat; INFERRED dat 1286921 de waarschijnlijke kandidaat is.
    **[RAAKT ONS]** — geen tegenspraak, wel een kans om "waarom interrupten" toe te voegen zodra
    iemand 1286921 = Final Ascension in Robs client of via DBM bevestigt.
  - **Prey — Afflicted/Tormented Souls-buff valt niet meer weg bij dood/BG/arena/specwissel.**
    Onafhankelijk herhaald wat de API-wachter vanmorgen al mat: 0 echte treffers op "Afflicted" of
    "Tormented Souls" in `Modules/`/`Locales/` — enige hit is de substring-valse-positief
    "Lightbloom Afflicted Hide" (`Modules/Profession.lua:187`, skinning-node, geen buff). MEASURED.
    **[RAAKT ONS NIET]**
  - **Classes/PvP/Burning Crusade Classic, overig (beide dagen):** klassenbalans- en
    cooldownmanager-fixes (Death Knight, Hunter, Mage, Paladin, Rogue, Shaman), Evoker/Chronowarden
    in PvP, en een Burning-Crusade-Classic-vendorkorting (ander spel). Gevestigd patroon: MH volgt
    geen rotatie-/balanscijfers, geen PvP-mechanica en geen Classic-content. **[RAAKT ONS NIET]**

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260911c (volledig gelezen via
  Exa, secties 10 sep t/m 1 sep). Codebase-kant: `grep` case-insensitive repo-breed op alle
  hierboven genoemde namen en spell-ID's, plus gerichte reads van `Locales/DelveTips.lua`,
  `Modules/DelveChestData.lua`, `Modules/HazardData.lua`, `Modules/MechanicNameProbe.lua`,
  `Locales/RaidTips.lua`, `Modules/RaidCoachData.lua`, `Modules/Profession.lua` — allemaal vandaag
  gelezen. **[RAAKT ONS NIET]** op vier van vijf punten, **[RAAKT ONS]** op de Mor'zahi-"Final
  Ascension"-vraag (hierboven) — geen bevestigde tegenspraak, wel de sterkste kandidaat van
  vandaag om aan toe te voegen zodra bevestigd. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-09-12] 🔁 **Geen nieuwe hotfix-sectie sinds gisteren — niets nieuws om tegen de repo
  te toetsen.** `Exa web_fetch_exa` met `?nocache=20260912` op news.blizzard.com's doorlopende
  hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie is nog steeds
  "September 10, 2026" — dezelfde sectie die [2026-09-11] al volledig behandelde (Delves:
  Domanaar Enforcer, Twilight Crypts "Loosed Loa"; Dungeons and Raids: Nalorakk's Echoing
  Maul, Mor'zahi/Final Ascension), byte-voor-byte gelijk aan wat toen gelogd is. **Positieve
  controle tegen de cache-val van 3 sep:** `web_search_exa` op "World of Warcraft hotfixes
  September 11/12 2026" vindt geen enkel retail-artikel nieuwer dan 10 sep — wel vindt
  dezelfde zoekmethode zonder moeite de losse 9- en 10-sep-artikelen van Wowhead/Icy
  Veins/MMOHuts (gepubliceerd 11 sep), dus de query kan wél recente content vinden; het
  ontbreken van 11/12 sep is een gemeten afwezigheid, geen kapotte zoekopdracht of een
  week-oude cache. Dit convergeert met de API- en data-wachter van vandaag, die onafhankelijk
  dezelfde "10 sep blijft nieuwste"-stand vonden (`docs/API_WATCH.md` [2026-09-12],
  `docs/PTR_12.0.7_DATA.md` [2026-09-12]) — niet overgenomen, zelf opnieuw gemeten.

  Delves/Professions/Quests: geen nieuwe regels sinds gisteren, dus niets om te vergelijken.
  Geen enkele bevinding vandaag. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260912 (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft hotfixes September 11/12 2026" (nieuwste
  retail-treffer blijft 10 sep).

---

- [2026-09-13] 🔁 **Dag 3 op rij zonder nieuwe hotfix-sectie (BlizzCon-dag 2) — niets nieuws om
  tegen de repo te toetsen.** `Exa web_fetch_exa` met `?nocache=20260913e` op news.blizzard.com's
  doorlopende hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie is nog
  steeds "September 10, 2026", byte-voor-byte gelijk aan wat op [2026-09-11] volledig behandeld
  en op [2026-09-12] al bevestigd is (Delves: Domanaar Enforcer, Twilight Crypts "Loosed Loa";
  Dungeons and Raids: Nalorakk's Echoing Maul, Mor'zahi/Final Ascension) — geen elfde/twaalfde/
  dertiende sectie. Delves/Professions/Quests: geen nieuwe regels, dus niets om te vergelijken.
  **Positieve controle tegen de cache-val van 3 sep:** een losse `web_search_exa` op "World of
  Warcraft hotfixes September 12 2026 OR September 13 2026 Midnight retail" vindt correct
  gedateerde artikelen tot en met 11 sep (Wowhead, gepubliceerd 11 sep, citeert zelf de volledige
  "September 10, 2026"-sectie) maar niets nieuwer dan 10 sep als retail-hotfix — dus de query kan
  wél recente content vinden, het ontbreken van een 11/12/13-sep-hotfixartikel is een gemeten
  afwezigheid, geen kapotte zoekopdracht of een cache-val. Dit convergeert met de data-wachter van
  vandaag (`docs/PTR_12.0.7_DATA.md`, entry [2026-09-13]: zelfde "10 sep blijft nieuwste"-stand,
  ook via Wowhead/Icy Veins tegengelezen) en de API-wachter (`docs/API_WATCH.md`, vandaag: zelfde
  sectie, geen UI/API/addon-inhoud) — beide onafhankelijk zelf gemeten, niet hier overgenomen als
  bewijs, alleen als bevestiging genoemd.

  📌 **BlizzCon 2026 dag 1/2 bracht content-aankondigingen (12.2 "Eclipse": raid The Worldcore,
  legendary Midnight's Edge, zone The Mantle Vault; Season 3 M+-rotatie; WoW Forever), maar dat is
  roadmap/PTR-materiaal, niet een live hotfix op geshipte content** — bewust niet meegenomen hier,
  dat is `docs/PTR_12.1_WATCH.md`'s lane (zie ook diens entry van vandaag). Ik toets alleen live
  hotfixes tegen wat we al claimen; een aankondiging van iets dat nog niet bestaat, is niets om
  tegen te spreken.

  Geen enkele bevinding vandaag. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260913e (volledig gelezen via Exa)
  · `web_search_exa` "World of Warcraft hotfixes September 12 2026 OR September 13 2026 Midnight
  retail" (nieuwste retail-hotfixtreffer blijft 10 sep).

---

- [2026-09-14] 🔁 **Vierde dag op rij zonder nieuwe hotfix-sectie (BlizzCon-dag 3) — niets nieuws
  om tegen de repo te toetsen.** `Exa web_fetch_exa` met `?nocache=20260914z` op news.blizzard.com's
  doorlopende hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie blijft
  "September 10, 2026", byte-voor-byte gelijk aan wat op [2026-09-11] (de "September 10"-sectie:
  Delves — Domanaar Enforcer, Twilight Crypts "Loosed Loa"; Dungeons and Raids — Nalorakk's Echoing
  Maul, Mor'zahi/Final Ascension) en op [2026-09-10] (de "September 9"-sectie: Achievements — Soft
  Underbelly account-wide; Delves — Bountiful Coffers/Zul'jarra's Forces; Prey — Ral'kala Corrosive
  Coin per account) al volledig behandeld en tegen de repo getoetst is — geen elfde sectie.
  Delves/Professions/Quests: geen nieuwe regels sinds gisteren, dus niets om te vergelijken.

  📌 **Positieve controle tegen de cache-val van 3 sep:** `web_search_exa` op "World of Warcraft
  Midnight hotfixes September 13 2026 OR September 14 2026 retail" vindt geen enkel
  retail-hotfixartikel nieuwer dan 10 sep — maar de zoekopdracht zelf werkt prima: hij vindt zonder
  moeite stukken die wél vandaag/gisteren gedateerd zijn (Wowhead's "What's Next"-liveblog, 12 sep
  21:42 UTC; Blizzards eigen "Midnight: What's Next Panel Recap", 12 sep 22:24 UTC) — het ontbreken
  van een 11-14 sep hotfixartikel is dus gemeten afwezigheid, geen kapotte zoekopdracht of een
  week-oude cache. Convergeert met de data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`,
  entry [2026-09-14]: "dag 5" sinds dezelfde stand) — onafhankelijk zelf opnieuw gemeten, niet
  overgenomen als bewijs.

  Gerichte tweede zoekslag specifiek op Delves/Professions/Quests (`web_search_exa` "Wowhead World
  of Warcraft Midnight Delves Professions Quests update September 14 2026") leverde uitsluitend
  bestaand referentiemateriaal op (het Season 2-delvegidsartikel, laatst bijgewerkt 4 sep; de
  Profession Knowledge Points-gids, laatst bijgewerkt 18 aug) plus het al op [2026-09-13] als
  PTR/roadmap beoordeelde 12.1.5/12.2-materiaal (nieuwe Delve-modus Labyrinths, nieuwe Delve
  Nemesis Astalor Bloodsworn in Season 3, Aqir Invasions) — niets nieuws over al geshipte content,
  dus niets om aan de repo te toetsen. Bewust buiten scope gelaten, zelfde reden als [2026-09-13]:
  dit is aankondiging/roadmap-materiaal (`docs/PTR_12.1_WATCH.md`'s lane), geen live hotfix op
  bestaande content.

  Geen enkele bevinding vandaag. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260914z (volledig gelezen via Exa)
  · `web_search_exa` "World of Warcraft Midnight hotfixes September 13 2026 OR September 14 2026
  retail" en "Wowhead World of Warcraft Midnight Delves Professions Quests update September 14
  2026" (geen retail-hotfix nieuwer dan 10 sep gevonden).

---

- [2026-09-15] 🔁 **Vijfde dag op rij zonder nieuwe hotfix-sectie — wel één vooraankondiging
  gecheckt, geen tegenspraak.** `Exa web_fetch_exa` met `?nocache=20260915` op news.blizzard.com's
  doorlopende hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie blijft
  "September 10, 2026", byte-voor-byte gelijk aan wat op [2026-09-11] volledig behandeld en op
  [2026-09-12]/[2026-09-13]/[2026-09-14] al bevestigd is (Delves — Domanaar Enforcer, Twilight
  Crypts "Loosed Loa"; Dungeons and Raids — Nalorakk's Echoing Maul, Mor'zahi/Final Ascension) —
  geen elfde sectie. Delves/Professions/Quests: geen nieuwe regels sinds gisteren, dus niets om te
  vergelijken.

  **Eén nieuwe bron dit run: een blue post van vandaag, "Midnight Season 2 Trinket Tuning –
  September 22"** (us.forums.blizzard.com, Linxy, 15 sep 00:31 UTC — gevonden via `web_search_exa`,
  daarna de forumpagina niet apart opgehaald omdat de zoekresultaat-highlights de volledige lijst al
  citeerden). Dit is **geen live hotfix maar een vooraankondiging**, van kracht pas bij het
  weekly-onderhoud van 22 sep — dus strikt genomen dichter bij `docs/PTR_12.1_WATCH.md`'s "wat komt
  eraan"-lane dan bij mijn "is wat al leeft in tegenspraak"-lane. Ik neem hem toch hier op omdat het
  om al-live Season 2-trinkets gaat, geen PTR-build. Lijst: Preternatural Antivenom (+75% healing),
  Seed of Radiant Hope, Mycolic Medicine, Unstable Felheart Crystal, Ruby Whelp Shell (allemaal
  buff), Gaze of the Alnseer, Vaelgor's Final Stare, Algeth'ar Puzzle Box (allemaal nerf). Puur
  percentage-tuning op bestaande trinkets, geen naam- of mechaniekwijziging.

  📌 **Positieve controle, repo-brede scope, zelfde run:** `grep -i "Trader's Tender"` in
  `Modules/TradingPost.lua` geeft nog steeds een treffer (currency 2032, zoals eerder gemeten) — het
  patroon vindt dus iets op deze schaal. Tegen diezelfde scope: `grep -i` op alle acht trinketnamen
  hierboven geeft **0 treffers** in `Locales/`/`Modules/` — de enige treffer repo-breed is deze
  watch-historie zelf (`docs/CONTENT_WATCH.md`, Preternatural Antivenom eerder al gemeten op
  [2026-09-05] en [2026-09-10]). MEASURED. Gevestigd patroon bevestigd: MH volgt geen balans-/
  tuningcijfers op trinkets, dus een %-wijziging op zeven van de acht is sowieso buiten scope; de
  achtste (Preternatural Antivenom) staat al vast als niet-getrackt. **[RAAKT ONS NIET]**

  Geen andere bevindingen vandaag. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260915 (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight hotfixes September 14 2026 OR September 15 2026
  retail" (nieuwste retail-hotfixtreffer blijft 10 sep; leverde wel de trinket-tuning-vooraankondiging
  op, hierboven behandeld).

---

- [2026-09-16] 🎯 **Eerste elfde hotfixsectie sinds 10 sep ("September 15") bevat één punt dat
  onze eigen ontwerpnotitie inhaalt — geen tegenspraak, wel een aanname die niet meer klopt.**
  Zelf gelezen: `news.blizzard.com/en-us/article/24296142?nocache=20260916c` (Exa, volledige
  artikeltekst) — nieuwste sectie is **"September 15, 2026"**: Classes (Hunter/Paladin/Priest
  bugfixes), Dungeons and Raids (pure schade-/timing-tuning in The Venomous Abyss/Twin Fangs/
  Coiled Altar/Ula'tek, geen nieuwe mechanieknamen), Items, Quests, The Coiled Isle. Geen
  Delves- of Professions-sectie die dag. Dit dekt zich byte-voor-byte met wat de data-wachter
  vanmorgen al citeerde (`docs/PTR_12.0.7_DATA.md`, regel 772-775) — onafhankelijk zelf
  opnieuw opgehaald, niet van die log overgenomen.

  **The Coiled Isle — Curse Surge-cyclus nu MEASURED: 30 minuten (was 45).** Letterlijk citaat:
  *"Curse Surges now rotate every 30 minutes (was 45 minutes)."* → `Locales/enUS.lua:1816`
  (`ACH_NOTE_CURSE_SURGE`) zegt tegen de speler *"a scenario at this spot that only runs part
  of the time"* — geen getal, met opzet: `Modules/AchievementsData.lua:338` motiveert dat
  expliciet met *"NO CYCLE, ON PURPOSE… Nobody has measured it, so the note says 'part of the
  time' and carries no number."* Die tekst **spreekt niets tegen** — "part of the time" blijft
  waar — maar de reden om het getal weg te laten (onzekerheid tussen HandyNotes' 45 minuten en
  een forumschatting van ~20) bestaat niet meer: Blizzard bevestigt nu zelf dat het 45 minuten
  wás en sinds 15 sep 30 minuten is. MEASURED. Dit is een kandidaat voor een mens om de
  ontwerpbeslissing te herzien (het getal toevoegen aan `ACH_NOTE_CURSE_SURGE`), niet iets wat
  ik zelf aanpas — ik raak alleen dit bestand aan. **[RAAKT ONS]**

  **Quests — "Delves should once again count for progress towards the objective of 'Hope in
  the Darkest Corners'."** QuestID **95468** staat al met naam in `Modules/ResetRoutine.lua:134`
  (Halduron's leveling-variant, sub-90), maar die regel gebruikt de quest alleen als
  opgehaald/ingeleverd-vlag voor de reset-routine — nergens in de repo staat een bewering over
  wélk objectief telt of hoe. GEMETEN: 0 treffers op "Darkest Corners" gecombineerd met "delve"
  buiten dit ene questID-gebruik. Geen tegenspraak, want geen claim om tegen te spreken.
  **[RAAKT ONS NIET]**

  **Items — Spark-of-Tides-restauratiemechanisme** (vult de status van [2026-09-04] verder aan
  met het letterlijke "meer Spark Dust dan Sparks"-mechanisme). MH tracked geen Spark-of-Tides-
  of Spark-Dust-currency-ID's (bevestigd door de data-wachter vandaag, zelf nagelopen: alleen
  een questnaam-vermelding in `Modules/AtalUtekProbe.lua:269`, geen saldo-claim). **[RAAKT ONS NIET]**

  **Positieve controle op repo-brede grepschaal, zelfde run:** een grep op de zes nieuwe
  bosnamen/mechanieken uit de Dungeons-and-Raids-tuning ("Putrid Membrane", "Serpent's Call",
  "Wail of Terror", "Dreadmarch", "Manifestations of Dread", "Spiteful Soulcoiler") en op de
  quest "Still Behind Enemy Portals"/"Hijacked Portal" geeft **0 treffers** in heel `Locales/`
  en `Modules/` — bewust NIET als bewijs van afwezigheid geteld zonder controle: dezelfde
  grepschaal (`Locales/`+`Modules/`) vindt in deze zelfde run wél "Curse Surge" in 6 bestanden
  (zie boven) en "Hope in the Darkest Corners"/95468 in `ResetRoutine.lua` — het patroon werkt
  dus op deze schaal, de nul is een gemeten afwezigheid.

  Verder bewust overgeslagen als tuning zonder nieuwe mechaniek voor een tracker (de overige
  Sszorak-/Twin-Fangs-/Coiled-Altar-/Ula'tek-percentages van 15 sep) of als PTR/roadmap
  (`docs/PTR_12.1_WATCH.md`'s lane). **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260916c (volledig gelezen via Exa)
  · `docs/PTR_12.0.7_DATA.md` (regel 772-775, ter kruisverwijzing, niet als bewijs overgenomen).

---

- [2026-09-17] 🔁 **Geen nieuwe hotfix-sectie sinds gisteren — niets nieuws om tegen de repo te
  toetsen.** `Exa web_fetch_exa` met `?nocache=20260917f` op news.blizzard.com's doorlopende
  hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie is nog steeds
  "September 15, 2026" — byte-voor-byte dezelfde vier categorieën (Classes, Dungeons and Raids,
  Items, Quests) plus The Coiled Isle die [2026-09-16] al volledig behandeld heeft (Sszorak/Twin
  Fangs/Coiled Altar/Ula'tek-tuning, Spark-of-Tides-restauratie, "Hijacked Portal"/"Hope in the
  Darkest Corners"-questfixes, Curse Surge 30 min). Geen twaalfde sectie. Delves/Professions:
  geen nieuwe regels sinds gisteren, dus niets om te vergelijken.

  **Positieve controle tegen de cache-val van 3 sep:** `web_search_exa` op "World of Warcraft
  Midnight hotfixes September 16 2026 OR September 17 2026 retail" vindt geen enkel
  retail-hotfixartikel nieuwer dan 15 sep — maar dezelfde zoekmethode vindt in diezelfde
  resultatenlijst zonder moeite de correct gedateerde artikelen voor 15, 10, 9 en 4 sep en zelfs
  17/19 aug, dus de query kan wél recente en oude content vinden; het ontbreken van een 16/17-sep-
  hotfixartikel is een gemeten afwezigheid, geen kapotte zoekopdracht of een week-oude cache. Dit
  convergeert met de API-, PTR/roadmap- en data-wachter van vandaag, die elk onafhankelijk
  dezelfde "15 sep blijft nieuwste"-stand vonden (`docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md`,
  `docs/PTR_12.0.7_DATA.md`, alle entries [2026-09-17]) — niet overgenomen als bewijs, zelf
  opnieuw gemeten via een eigen fetch met een eigen cache-buster.

  De data-wachter noemt vandaag ook dat `Modules/ResetRoutine.lua` in de net binnengehaalde
  4.0.0-releasecommit de Timewalking-weekly is gaan trackeren ("Ship the Timewalking weekly
  instead of relying on one player's learn store") — dat is een codewijziging uit deze sessie
  zelf, geen hotfix-bevinding, en dus niets voor deze wachter om tegen een hotfix te toetsen.
  Verder geen nieuwe blue posts of live-events gevonden die in mijn lane vallen (Delves/
  Professions/Quests/Dungeons and Raids/Items) — de vandaag lopende maar nog niet gehouden
  BlizzCon-Q&A en het Kith'ix-testverslag zijn beide PTR/roadmap-materiaal, al door de PTR-wachter
  vandaag als "nog niet plaatsgevonden" genoteerd.

  Geen enkele bevinding vandaag. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260917f (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight hotfixes September 16 2026 OR September 17 2026
  retail" (nieuwste retail-hotfixtreffer blijft 15 sep).

---

- [2026-09-18] 🔴 **Twaalfde hotfixsectie ("17 september") gemeten — en één regel erin raakt een
  baas die we deze maand net herschreven hebben, met precies de mechaniek-namen die in onze tekst
  ontbreken.** Zelf gelezen: `news.blizzard.com/en-us/article/24296142?nocache=20260918z` (Exa,
  volledige artikeltekst) — nieuwste sectie is nu **"September 17, 2026"**, met alleen Dungeons
  and Raids en Player versus Player (geen Delves/Professions/Quests/Items die dag). Kruisverwijzing:
  dezelfde sectie is vandaag ook al gelezen door de API-, PTR- en data-wachter
  ([2026-09-18]-entries in hun eigen bestanden) — hier onafhankelijk opnieuw opgehaald met een
  eigen cache-buster, niet van die logs overgenomen. **Positieve controle tegen de cache-val van
  3 sep:** `web_search_exa` op "...September 18 2026..." vindt geen enkel hotfixartikel na 17 sep,
  terwijl dezelfde zoekvorm moeiteloos correct gedateerde stukken tot en met 17, 15, 10, 9, 4 sep
  en augustus teruggeeft — een gemeten afwezigheid, geen kapotte cache.

  **Ruby Life Pools — enemy-forces-telfix voor Blazebound Destroyers/Primalist Flamedancers, met
  als bijwerking dat hun bijdrage niet meer op de tooltip staat.** GEMETEN: 0 treffers op "enemy
  forces", "Blazebound Destroyer" en "Primalist Flamedancer" in heel `Locales/` en `Modules/`
  (`grep -rniE` op alle `.lua`-bestanden). Onze drie Ruby Life Pools-tips
  (`Locales/DungeonTips.lua:516-539`, Kokia/Kyrakka/Melidrussa) gaan alleen over boss-mechanics,
  niet over trash-tellingen — niets om tegen te spreken. **[RAAKT ONS NIET]**

  **The Coiled Altar — Unnerving Fixation targette tanks vaker dan bedoeld, nu gefixt.** Deze baas
  is bij ons `coiledaltar` (`Modules/RaidCoachData.lua:105`, encounterID 2883, Zul'jan/Malacrass —
  `Modules/RaidCoachData.lua:210`), en de tips (`Locales/RaidTips.lua:85-92`,
  `RAID_BOSS_COILEDALTAR_STEPS/_TANK/_HEALER/_DPS`) zijn **op 15 sep herschreven** — dezelfde dag
  als Blizzards eerste afstembeurt voor deze baas. GEMETEN, `grep -rniE` op alle `.lua`-bestanden
  in de hele repo: geen van de zes mechaniek-namen die Blizzard voor déze baas gebruikt in de
  hotfixes van 15 én 17 sep — "Unnerving Fixation", "Wail of Terror", "Manifestations of Dread",
  "Dreadmarch", "Spiteful Soulcoiler", "Venom Rupture", "Mutagenic Venom" — komt ook maar één keer
  voor, nergens. **Positieve controle op dezelfde repo-brede schaal, zelfde run:** "Malacrass"
  (4 bestanden) en "Guillotine" (2 bestanden) vinden wél treffers met exact dezelfde zoekvorm — de
  nul hierboven is dus een gemeten afwezigheid, geen kapot patroon. Onze tekst beschrijft in plaats
  daarvan groene orbs, geesten en Guillotine-soak over drie fases; geen van die zes officiële namen
  valt daar ook maar zijdelings onder te vangen.
  Dit is geen weerlegging van een claim — we noemen nergens een tank-target-frequentie — maar wel
  een gemeten hiaat: zes officiële mechaniek-namen voor precies déze baas, verspreid over twee
  hotfix-rondes, ontbreken volledig uit een tekst die dezelfde week "compleet herschreven" heet.
  Een derde, zwakkere bron (consolepcgaming.com, via `web_search_exa`, dus MEASURED (via search,
  niet zelf gelezen)) citeert een "Manifestations"-fix voor deze baas al op 31 augustus — dus dit
  is vermoedelijk geen gloednieuwe mechaniek uit de 15-sep-tuning, maar iets dat al bestond vóór de
  herschrijving. `RAID_PRERELEASE_NOTE` (`Locales/RaidTips.lua:36`) zegt er zelf al bij dat niet
  alles zelf gelopen is, dus dit is geen verzwegen fout — maar wel iets concreets voor een mens om
  te beoordelen: mist de tekst een hele fase/mechaniek, of heet iets hier anders dan bij DBM? Dat
  kan ik niet vaststellen, alleen een speler in-game. INFERRED dat dit de moeite waard is om na te
  lopen; MEASURED dat de namen ontbreken. **[RAAKT ONS]**

  **Player versus Player — rating-inflatie fors omhoog, Font of Venomous Rage-trinketschade -50%
  in PvP.** GEMETEN: 0 treffers op "Font of Venomous Rage" of "PvP rating" in `Locales/`/`Modules/`
  die iets anders beweren — MH heeft geen PvP-rating- of PvP-trinketadvies. Buiten onze lane.
  **[RAAKT ONS NIET]**

  Verder niets nieuws: de 17-sep-batch had geen Delves-, Professions-, Quests- of Items-secties.
  — bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260918z (volledig gelezen
  via Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes September 18 2026 retail Delves
  Professions Quests" (nieuwste retail-hotfixtreffer blijft 17 sep) · consolepcgaming.com (31-aug-
  Manifestations-vermelding, secundair, niet zelf gelezen, niet als bewijs voor de hotfix-datum
  gebruikt).

---

- [2026-09-19] 🔁 **Dag 2 zonder nieuwe hotfix-sectie sinds 17 sep — zelf gemeten, drie andere
  wachters vandaag onafhankelijk hetzelfde.** `Exa web_fetch_exa` met `?nocache=20260919x` op
  news.blizzard.com's doorlopende hotfix-artikel, **volledige artikeltekst zelf gelezen**:
  nieuwste sectie is nog steeds **"September 17, 2026"** (Dungeons and Raids: Ruby Life Pools,
  The Coiled Altar; Player versus PvP), byte-voor-byte gelijk aan wat al op [2026-09-18] gelogd
  staat — geen Delves-, Professions-, Quests- of Items-sectie die dag, zoals toen al vastgesteld.
  Dit convergeert met de API-, PTR/roadmap- en data-wachter van vandaag (elk apart,
  `docs/API_WATCH.md`/`docs/PTR_12.1_WATCH.md`/`docs/PTR_12.0.7_DATA.md`, entries [2026-09-19]) —
  niet overgenomen, zelf opnieuw opgehaald met een eigen cache-buster.

  **Positieve controle tegen de cache-val van 3 sep:** `web_search_exa` op retail-hotfixes van
  18/19 sep vindt geen enkel artikel nieuwer dan 17 sep, maar dezelfde zoekopdracht geeft in
  dezelfde resultatenlijst moeiteloos correct gedateerde stukken terug tot en met 17, 15, 9, 4 sep
  en augustus — een gemeten afwezigheid, geen kapotte of verouderde cache. Eén ruisresultaat
  expliciet herkend en genegeerd: een "War Within Hotfixes: September 18th"-artikel van Icy Veins
  bleek bij lezing over **The War Within** te gaan (Kobold Delves, Hallowfall, Khaz Algar,
  Necrotic Wake — een ouder addon-seizoen/andere expansion), niet over Midnight/12.1 — niet
  meegeteld.

  Geen enkele bevinding vandaag om tegen de repo te toetsen. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260919x (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight hotfixes September 18 2026 OR September 19 2026
  retail Delves Professions Quests Items patch notes" (nieuwste retail-hotfixtreffer blijft
  17 sep).

---

- [2026-09-20] 🔁 **Dag 3 zonder nieuwe hotfix-sectie sinds 17 sep — zelf gemeten, geen delta om te
  toetsen.** `Exa web_fetch_exa` met `?nocache=20260920a` op news.blizzard.com's doorlopende
  hotfix-artikel, **volledige artikeltekst zelf gelezen**: nieuwste sectie is nog steeds
  **"September 17, 2026"** (Dungeons and Raids: Ruby Life Pools, The Coiled Altar; Player versus
  PvP), byte-voor-byte gelijk aan wat al op [2026-09-18] en [2026-09-19] gelogd staat — geen
  Delves-, Professions-, Quests- of Items-sectie die dag, zoals toen al vastgesteld. De oudere
  secties in hetzelfde artikel (10/9/4/3/2/1 sep, incl. de Delves-regels "Domanaar Enforcer" en
  Twilight Crypts "Loosed Loa") zijn al in eerdere entries getoetst (zie de kruisverwijzingen op
  [2026-09-12] t/m [2026-09-14]) — niet opnieuw behandeld.

  **Onafhankelijke bevestiging, vijf bronnen via `web_search_exa`:** news.blizzard.com (en-us én
  en-gb), Arctium blue-post-spiegel, een pubt.io-spiegel en Wowhead's Blue Tracker geven allemaal
  "Hotfixes: September 17, 2026" als nieuwste retail-artikel — geen 18-, 19- of 20-sep-titel
  gevonden bij geen van de vijf. **Positieve controle op dezelfde zoekopdracht:** diezelfde
  resultatenlijst geeft moeiteloos correct gedateerde stukken voor 17, 15, 4 sep en zelfs 19/18 aug
  (Arctium's eigen archiefpagina's) — de query kan dus wél oudere en recentere datums vinden; het
  ontbreken van een 18-20-sep-hotfixartikel is een gemeten afwezigheid, geen kapotte of
  verouderde cache. Dit convergeert met de API-wachter van vandaag (`docs/API_WATCH.md`,
  entry [2026-09-20]: "0 x MOET GEFIKST", zelfde 17-sep-baseline) — niet overgenomen, zelf
  opnieuw opgehaald met een eigen cache-buster en een eigen zoekopdracht.

  Geen enkele bevinding vandaag om tegen de repo te toetsen. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260920a (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight retail hotfixes September 18 2026 OR September 19
  2026 OR September 20 2026 Delves Professions Quests Items patch notes" (nieuwste retail-
  hotfixtreffer blijft 17 sep, vijf onafhankelijke bronnen eens).

---

- [2026-09-21] 🔁 **Dag 4 zonder nieuwe hotfix-sectie sinds 17 sep — zelf gemeten; één zijspoor uit
  de data-wachter gecheckt op tegenspraak, geen gevonden.** `Exa web_fetch_exa` met
  `?nocache=20260921e` op news.blizzard.com's doorlopende hotfix-artikel, **volledige artikeltekst
  zelf gelezen**: nieuwste sectie is nog steeds **"September 17, 2026"** (Dungeons and Raids: Ruby
  Life Pools, The Coiled Altar/Unnerving Fixation; Player versus PvP) — byte-voor-byte dezelfde
  inhoud als op [2026-09-18] al volledig gelezen en getoetst, geen Delves-, Professions-, Quests-
  of Items-sectie die dag. **Onafhankelijke bevestiging:** `web_search_exa` op retail-hotfixes van
  18 t/m 21 sep vindt geen enkel artikel nieuwer dan 17 sep (o.a. news.blizzard.com, pubt.io- en
  bluetracker.gg-spiegels doorzocht), terwijl dezelfde zoekvorm in dezelfde resultatenlijst zonder
  moeite correct gedateerde stukken voor 17, 15, 10, 9 sep en 21 augustus teruggeeft — een gemeten
  afwezigheid, geen kapotte of verouderde cache. Dit convergeert met de API-, PTR/roadmap- en
  data-wachter van vandaag (elk apart, eigen entries [2026-09-21]) — niet overgenomen, zelf
  opnieuw opgehaald met een eigen cache-buster.

  **Zijspoor gecheckt: de data-wachter logde vandaag een Wowhead-community-theorie (artikel
  382966, GEEN Blizzard-bevestiging) dat een "Mythic (Flexible Raiding)"-Great-Vault-slot
  gegarandeerd Mythic-Nymrissa-Wavecaller-loot geeft, en merkte zelf al op dat dit voor mijn lane
  relevant is.** Dat is zijn feit, niet het mijne — mijn vraag is of het een geshipte claim
  tegenspreekt. GEMETEN: `Modules/VaultAdvisor.lua` en `Modules/VaultAdvisorData.lua` (beide
  vandaag gelezen, gegrept op `Mythic`/`slot`/`Flex`) bevatten geen enkele regel over
  loot-*herkomst* per Vault-slot — alleen generieke tier-set-telling, same-slot-swap-logica en
  item-level-vergelijking. `grep -i "Flexible Raiding"` repo-breed: 0 treffers buiten de
  data-wachter's eigen logregel van vandaag. `grep -i Nymrissa` repo-breed geeft wél 18 bestanden
  terug (o.a. `Modules/TideboundGrottoCoach.lua`, `Locales/RitualTips.lua`) — maar dat zijn allemaal
  boss-fight-tips voor de Nymrissa-Wavecaller-encounter zelf, niet iets over Vault-slotherkomst; dus
  geen naamcollision met de claim. **Positieve controle, zelfde repo-brede scope:** dezelfde
  grep-vorm die 0 treffers gaf op "Flexible Raiding" vond wél 18 bestanden op "Nymrissa" in
  hetzelfde commando — het patroon werkt, de 0 is gemeten afwezigheid. Niets om tegen te spreken:
  VaultAdvisor claimt nergens welke boss een slot vult. **[RAAKT ONS NIET]**

  Geen enkele hotfix-bevinding vandaag om tegen de repo te toetsen. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260921e (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight retail hotfixes September 21 2026 Delves Professions
  Quests Items patch notes" (nieuwste retail-hotfixtreffer blijft 17 sep) ·
  `docs/PTR_12.0.7_DATA.md` entry [2026-09-21] als aanleiding voor de Nymrissa/Vault-check (feit
  niet herhaald, alleen zelf getoetst op tegenspraak met geshipte MH-tekst). Codebase-kant: `grep`
  case-insensitive repo-breed, plus gerichte reads van `Modules/VaultAdvisor.lua` en
  `Modules/VaultAdvisorData.lua` — allemaal vandaag gelezen. Geen actiepunt dat ík kan oppakken —
  ik rapporteer, een mens beslist.

---

- [2026-09-22] 🔴 **Eerste nieuwe hotfix-sectie sinds 17 sep gemeten ("21 september") — en de
  Ula'tek-baastips missen twee genoemde mechanieken volledig, los van wat er al bekend stond over
  Coiled Altar.** Zelf gelezen, eigen cache-buster: `news.blizzard.com/en-us/article/24296142
  ?nocache=20260922c` (via Exa, volledige artikeltekst tot en met de 15-sep-sectie). Nieuwste
  sectie is **"September 21, 2026"** (Classes/Evoker, Dungeons and Raids, Player versus Player) —
  geen Delves-, Professions-, Quests- of Items-sectie die dag, en ook niet op 17 sep. Kruisverwijzing:
  dezelfde sectie is vandaag ook al gelezen door de API-, PTR/roadmap- en data-wachter (elk hun
  eigen [2026-09-22]-entry) — hier onafhankelijk opnieuw opgehaald met een eigen cache-buster, niet
  overgenomen. **Positieve controle tegen de cache-val van 3 sep:** de "21 sep"-sectie is nieuwer
  dan wat mijn eigen log van [2026-09-21] al kende ("17 sep" toen nieuwste), dus een verse cache,
  geen oude — bevestigd door een los `web_search_exa` die dezelfde 21-sep-titel onafhankelijk
  teruggeeft (Arctium-spiegel, `arctium.io/blue-posts/780`, gedateerd 2026-09-17, plus een
  pubt.io-spiegel van de 21-sep-titel). Diezelfde zoekslag vond ook oudere Delve-hotfixregels
  (Domanaar Enforcer, Bountiful Coffers/Zul'jarra's Forces, trinket-droprate) terug — dat zijn
  **geen nieuwe feiten**: ze matchen woordelijk de al-gelogde 1/9/10-sep-secties uit eerdere runs
  van dit logboek, gewoon lager op dezelfde doorlopende Blizzard-pagina.

  **1. Lindormi's Guidance / enemy-forces-fix in Den of Nalorakk en Altar of Fangs.** Al gezien en
  gelogd door de API- en data-wachter vanmorgen; ik toets vanuit mijn eigen hoek (de dungeon-tip-
  tekst, niet de affix-tekst). GEMETEN: `Locales/DungeonTips.lua:151-157,407` (`DGN_TIP_DN_NALORAKK_*`)
  en de Altar of Fangs/Zul'jan-tips (`Modules/DungeonTipsData.lua:59-61`) noemen nergens "enemy
  forces", een percentage of een routing-garantie — alleen boss-mechanics (marks, charges, schild).
  Niets om tegen te spreken. **[RAAKT ONS NIET]**

  **2. Vier nieuwe Coiled Altar-mechanieknamen (21 sep) komen bovenop de zes die al op
  [2026-09-18] ontbraken.** De 21-sep-fix noemt *"Toxic Deluge"*, *"Coalesced Venoms"*,
  *"Virulent Mutations"*, *"Fangs of the Crucible"* en *"Defilement of the Crucible"* (vijf namen,
  in Blizzards tekst als "vier fixes" geteld) plus een pets-tijdens-roleplay-bug bij Zul'jan.
  GEMETEN, `grep -rniE` repo-breed op alle vijf de namen: **0 treffers**, in geen enkel bestand.
  **Positieve controle, zelfde repo-brede grep-vorm, zelfde run:** "Zul'jan" (7+ bestanden) en
  "Guillotine" (2 bestanden) geven wél treffers — de nul hierboven is een gemeten afwezigheid.
  Onze Coiled Altar-tips (`Locales/RaidTips.lua:85-92`, `RAID_BOSS_COILEDALTAR_*`) beschrijven nog
  steeds alleen groene orbs, geesten en Guillotine-soak. Dit is geen weerlegging van een claim —
  net als op 18 sep noemen we nergens een mechaniek-naam die tegengesproken wordt — maar het gat
  dat toen zes officiële namen telde, is vandaag met vijf uitgebreid: elf mechaniek-namen voor
  precies déze baas, over drie hotfix-rondes (15, 17, 21 sep), ontbreken nu volledig uit een tekst
  die medio september "herschreven" heet. **[RAAKT ONS]** — zelfde open punt als [2026-09-18], nu
  breder.

  **3. NIEUW vandaag: Ula'tek's "Mother's Wrath"/"Stone Venom" en "Boiling Venom" komen in onze
  eigen baastips helemaal niet voor — twee losse mechanieken, niet één met een andere naam.**
  De hotfixes van 15 én 21 sep tunen *"Stone Venom"* expliciet als straf voor het niet in
  *"Mother's Wrath"* staan (15 sep: *"Failing to stand within Mother's Wrath now only inflicts 1
  stack of Stone Venom"*; 21 sep: schade -40% op alle moeilijkheden plus een bugfix, en los
  daarvan wordt *"Boiling Venom"* op Mythic nu een "Important Aura"). GEMETEN: onze volledige
  Ula'tek-tips (`Locales/RaidTips.lua:93` STEPS, `:98` TANK, `:99` HEALER, `:100` DPS — zelf
  gelezen, alle vier de regels) noemen alleen een generieke gif-DoT bij het uitkomen van een Viper
  ({SPELL:1301268}) en "dispel poison" ({SPELL:1301800}); nergens een positioneringsopdracht rond
  een naam als "Mother's Wrath", en nul keer de woorden "Stone Venom" of "Boiling Venom", in de
  hele repo (`grep -rniE`, .lua-breed). **Positieve controle, zelfde repo-brede scope, zelfde
  grepvorm:** "Ula'tek"/"Nymrissa"/"Wavecaller" (26 bestanden), en binnen dezelfde vier tip-regels
  vinden "Doomscale Warden", "Malice" en "Anguished Cry" wél treffers — het patroon werkt, de nul
  op de drie gezochte namen is een gemeten afwezigheid. **Wat ik niet kan vaststellen:** of
  {SPELL:1301268}/{SPELL:1301800} in werkelijkheid dezelfde aura's zijn als "Stone Venom" (alleen
  door ons anders omschreven) of dat dit een volledig los, nergens genoemd deel van het gevecht is
  — dat vraagt een spellId-check in de client, niet een gok van hier. MEASURED dat de namen
  ontbreken; INFERRED dat dit het navragen waard is, want de mechaniek is inmiddels twee keer
  getuned (15 + 21 sep) op een baas die momenteel live en Mythic-relevant is. **[RAAKT ONS]**

  **4. Trinket-tuningronde (Preternatural Antivenom e.a.) en PvP-rating-inflatie/Font of Venomous
  Rage: geen nieuwe check nodig.** Al eerder vastgesteld — trinketnamen 0 treffers repo-breed
  (bevestigd door de data-wachter vandaag, hier zelf herhaald met dezelfde uitkomst), PvP-rating
  buiten onze lane (geen PvP-advies in MH). **[RAAKT ONS NIET]**

  Evoker-classfixes (Unravel/Fire Breath) zijn class-balans, geen addon-content — buiten scope.
  — bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260922c (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft Midnight retail Delves hotfix OR blue post September
  2026 Season 2 changes" (bevestigt 21-sep-titel onafhankelijk, geen nieuwe Delve-content t.o.v.
  eerdere runs) · codebase: `grep -rniE` repo-breed plus gerichte reads van
  `Locales/DungeonTips.lua`, `Modules/DungeonTipsData.lua`, `Locales/RaidTips.lua` — allemaal
  vandaag gelezen. Geen actiepunt dat ík kan oppakken — ik rapporteer, punt 2 en 3 zijn voor een
  mens (of Cisca in-game) om te beoordelen.

---

- [2026-09-23] 🔴 **Correctie op de eigen fout van 22 sep: de "ontbrekende" Coiled Altar- en
  Ula'tek-mechanieken staan er wél — als spell-ID, niet als naam.** Voordat ik verder ging met de
  hotfixes van vandaag, eerst de eigen methode toegepast die deze wachter zichzelf al drie keer
  eerder had moeten aanleren: een spell-ID in onze tips opzoeken vóórdat "ontbreekt" wordt gemeld.
  GEMETEN via Wowhead (Exa `web_fetch_exa`, elke URL met een eigen `?nocache=20260923`-variant):
  - `{SPELL:1298367}` = **Mother's Wrath** (Ula'tek): "knocks back her current target... Each bite
    injects [target] with Stone Venom and leaves them Hobbled." Dat is precies wat
    `RAID_BOSS_ULATEK_TANK` (`Locales/RaidTips.lua:98`, zeven taalvarianten) al zegt: "{SPELL:1298367}
    knocks you back and slows you ({SPELL:1300938})" — en `{SPELL:1300938}` bleek zelf **Hobbled**
    te zijn, precies de slow die Mother's Wrath toedient. Geen los ontbrekend stuk: hetzelfde
    mechaniek, alleen via ID beschreven i.p.v. via naam.
  - `{SPELL:1299960}` = **Toxic Deluge** (Coiled Altar): "The crucible spews venom into the
    chamber... creating Coalesced Venom." Dat is het `{SPELL:1299960}` uit
    `RAID_BOSS_COILEDALTAR_STEPS` (`Locales/RaidTips.lua:85`): "Green orbs ({SPELL:1299960})".
  - `{SPELL:1282487}` = **Fangs of the Coiled Altar** en `{SPELL:1298381}` = **Defilement of the
    Coiled Altar** op Wowhead (Blizzards eigen 21-sep-hotfixtekst noemt dezelfde twee ID's "Fangs
    of the Crucible" en "Defilement of the Crucible" — een kortere patchnotes-naam voor dezelfde
    spell, geen aparte mechaniek). Beide staan in `RAID_BOSS_COILEDALTAR_TANK` en `_HEALER`
    (`Locales/RaidTips.lua:91-92`, zeven taalvarianten): "After {SPELL:1282487}, and {SPELL:1298381}
    in phase 3, his next swings hit hard."

  Dat weerlegt punt 2 en 3 van mijn eigen entry van [2026-09-22]: die zei dat deze vier namen
  "volledig ontbreken" uit onze Coiled Altar- en Ula'tek-tips. Ze ontbreken als tekst, niet als
  mechaniek — precies het onderscheid dat deze watch al op [2026-09-01] met Ring of Glory/Gnarldor
  had moeten leren en blijkbaar nog niet had beet. **Wat nog steeds niet vastgesteld is:**
  "Coalesced Venom" en "Virulent Mutation" (twee namen uit dezelfde 21-sep-hotfix) hebben in de
  repo geen eigen ID om op te zoeken; Wowheads tekst bij Toxic Deluge noemt "creating Coalesced
  Venom" als rechtstreeks gevolg van diezelfde cast, wat sterk suggereert dat het hetzelfde
  orb-object is dat wij al als "Green orbs" beschrijven, maar ik heb geen los ID om dat te
  bevestigen. INFERRED, niet MEASURED — blijft een open vraag, geen bevestigde afwezigheid.
  **[RAAKT ONS NIET]** op de kern-correctie (geen geshipte tekst wordt tegengesproken, het
  mechaniek is wél gedekt); geen actiepunt op deze vier namen. Rob/Cisca: als iemand ooit deze
  fight opnieuw naloopt, is dit gecontroleerd en gesloten, geen openstaand punt meer.

  **Vandaag verder: sectie "September 22, 2026" (nieuw sinds [2026-09-22]'s "21 sep") volledig
  zelf gelezen**, `news.blizzard.com/en-us/article/24296142?nocache=20260923` (via Exa). Categorieën
  die dag: Classes, Dungeons and Raids, Housing, Items, Player versus PvP — geen Delves-,
  Professions-, Quests- of Achievements-sectie (leeg, zoals gebruikelijk als Blizzard niets heeft).
  Positieve controle op cache-vers: deze sectie is nieuwer dan wat [2026-09-22] al kende ("21 sep"),
  en de PTR/roadmap- en data-wachter van vandaag zagen onafhankelijk dezelfde "22 sep"-sectie.

  **Bevindingen:**
  - **Dungeons and Raids — Altar of Fangs (Blade of the Altar's Laced Edge) en Temple of
    Sethraliss (Shrouded Fang's Slither Strike): beide konden casten tijdens crowd control, nu
    gefixed.** GEMETEN: "Blade of the Altar" en "Shrouded Fang" komen in geen enkel bestand voor
    (0 treffers repo-breed). Onze Altar-of-Fangs-tips dekken drie named encounters — Rav'i, Coil,
    Zul'jan (`Locales/DungeonTips.lua:460,468,476`) — en onze Temple-of-Sethraliss-tips dekken
    Adderis, Avatar, Galvazzt, Merektha (`Locales/DungeonTips.lua:540,548,556,564`); geen van
    beide bugfix-namen matcht een van deze acht bossen, dus dit raakt vermoedelijk trash/een
    tussenmob die wij niet tracken, niet een van onze geschreven fights. Positieve controle,
    zelfde repo-brede scope: "Zul'jan" en "Guillotine" geven wél treffers (7× in `RaidTips.lua`) —
    de nul hierboven is gemeten afwezigheid. **[RAAKT ONS NIET]**
  - **Housing — Rustbolt Jetpack krijgt een "firmware update"** ("Ocular Non-Obstruction Mode").
    Pure flavourtekst op een decor-item, geen mechaniek of ID. GEMETEN: 0 treffers op "Rustbolt
    Jetpack" repo-breed; MH heeft geen housing-decor-module. **[RAAKT ONS NIET]**
  - **Items — trinket-tuningronde (Preternatural Antivenom, Seed of Radiant Hope, Mycolic
    Medicine, Unstable Felheart Crystal, Ruby Whelp Shell omhoog; Gaze of the Alnseer, Vaelgor's
    Final Stare, Algeth'ar Puzzle Box omlaag).** GEMETEN: 0 treffers op alle acht itemnamen
    repo-breed (los gecontroleerd: "Vaelgor" zelf geeft wél treffers, maar dat is de boss
    Vaelgor & Ezzorak in `Locales/RaidTips.lua`/`Modules/RaidCoachData.lua` — een andere
    "Vaelgor" dan het trinket "Vaelgor's Final Stare"; geen naamcollision met een claim over dit
    item). Pure percentages op trinkets die wij niet bij naam noemen. **[RAAKT ONS NIET]**
  - **Classes en Player versus PvP:** uitsluitend spec-balanspercentages (San'layn, Aldrachi
    Reaver, Augmentation, Mistweaver, Windwalker e.v.a.) — gevestigd patroon, MH volgt geen
    rotatie- of balansgetallen. **[RAAKT ONS NIET]**

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260923 (volledig gelezen via
  Exa) · https://www.wowhead.com/spell=1298367, /spell=1299960, /spell=1282487, /spell=1298381,
  /spell=1300938 (elk met eigen cache-buster, via Exa `web_fetch_exa`) voor de correctie hierboven.
  Codebase-kant: `grep` case-insensitive/regex repo-breed op alle hierboven genoemde namen, plus
  gerichte reads van `Locales/RaidTips.lua`, `Locales/DungeonTips.lua` — allemaal vandaag gelezen.
  **[RAAKT ONS NIET]** op alle punten van vandaag; de correctie hierboven is het enige met een
  [RAAKT ONS]-geschiedenis, en die is nu gesloten. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.


- [2026-09-24] 🟢 **Eén nieuwe hotfix-sectie sinds gisteren (23 sep), en die raakt onze content niet.**
  GEMETEN: `news.blizzard.com/en-us/article/24296142` opnieuw gelezen (via Exa `web_fetch_exa`,
  elke aanroep met een eigen `?nocache=20260924`-variant, tweemaal met verschillende suffix om
  cache-versheid te bevestigen). De bovenste sectie is nu "September 23, 2026" — nieuwer dan wat
  [2026-09-23] al kende ("22 sep"), dus geen cache-treffer. Onafhankelijk bevestigd via
  `web_search_exa`: dezelfde 23-sep-tekst staat ook op bluetracker.gg, consolepcgaming.com en een
  pubt.io-spiegel, woordelijk gelijk.

  **Sectie "September 23, 2026" bevat precies twee categorieën: Classes en Delves.** Geen
  Professions-, Quests-, Dungeons and Raids-, Items- of Achievements-sectie die dag (leeg, zoals
  gebruikelijk als Blizzard daar niets heeft). Classes is uitsluitend Death Knight/Monk
  classbalans (Blightfall-tuning, Windwalker PvP/PvE-scheiding) — buiten scope, MH volgt geen
  rotatie- of balansgetallen.

  **Delves — de enige game-content wijziging van vandaag:** "Fixed issue where Valeera becomes
  unable to change talents and gain abilities after a faction change. Players experiencing this
  will need to enter a delve on the affected character, then leave the delve, and then log out to
  correct the issue." GEMETEN tegen `Modules/ValeeraProgress.lua` (volledig gelezen): die module
  leest alleen `GetFriendshipReputation` (chunks/XP-delta binnen een delve) en zegt nergens iets
  over talentkeuzes, abilities of faction change — repo-breed `grep -i "faction"` geeft buiten
  `docs/API_WATCH.md` (een ander, al gesloten punt) nul treffers, en `docs/PTR_VALEERA_TREE.md`
  noemt "faction" evenmin. Geen geshipte bewering wordt hierdoor tegengesproken of bevestigd — dit
  is een bug in Blizzards eigen talent-/abilities-toekenning, niet in een getal of naam die wij
  zelf claimen. **[RAAKT ONS NIET]**

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260924 en
  ?nocache=20260924b (beide volledig gelezen via Exa) · `web_search_exa` "World of Warcraft
  Midnight blue post Delves Professions Quests hotfix September 23 24 2026" (kruiscontrole tegen
  bluetracker.gg/arctium.io/pubt.io, geen extra content-secties gevonden). Codebase: volledige
  read van `Modules/ValeeraProgress.lua`, repo-brede `grep -i "faction"`. Geen actiepunt dat ík
  kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-09-25] 🟡 **Eén nieuwe hotfix-sectie sinds gisteren (24 sep) — een Delve-bugfix raakt exact
  de stap die onze eigen tip beschrijft, zonder hem tegen te spreken; bijvangst: een openstaand
  testpunt uit 17 sep lijkt intussen achterhaald.** GEMETEN: `news.blizzard.com`'s doorlopende
  hotfix-artikel opnieuw gelezen via Exa `web_fetch_exa` met `?nocache=20260925` — **volledige
  artikeltekst zelf gelezen**. Bovenste sectie is nu "September 24, 2026", nieuwer dan de
  "September 23"-sectie die gisteren al gelogd stond, dus geen cache-treffer. Onafhankelijk
  bevestigd via `web_search_exa`: Wowheads nieuwsartikel "More PvP Tuning - Patch 12.1 Hotfixes
  for September 24th" citeert dezelfde tekst woordelijk. Convergeert met de API-wachter van
  vandaag, die onafhankelijk dezelfde twee koppen zag (revisie `6886643`, Postlink "1-23" →
  "1-24"). Sectie 24 sep bevat precies twee categorieën: **Delves** en **Player versus Player** —
  geen Professions-, Quests-, Dungeons and Raids-, Items- of Achievements-sectie die dag (leeg,
  zoals gebruikelijk als Blizzard daar niets heeft).

  **Delves — de enige game-content wijziging:** *"In the Shadow Enclave delve variant 'Infiltrate
  and Ameliorate', Oddball 'Ingredient' now teleport to one of several points in the play space
  if dropped into the pit."* Achtergrond opgezocht (via `web_search_exa`): Wowheads NPC-pagina
  npc=271018 (Oddball "Ingredient") heeft spelerscommentaar dat de onderliggende bug beschrijft —
  *"if you die at the bottom of the pit while holding one, it will stay down there and the delve
  will be unable to be completed, forcing a reset"* — en een consolepcgaming.com-artikel (24 aug)
  bevestigt dezelfde klacht via een Reddit-report. Dit repareert dus een langer bekende
  reset-dwingende bug op **exact** de stap die onze eigen tip beschrijft.
  GEMETEN tegen `Locales/DelveTips.lua:36` (`DELVE_TIP_SHADOW_ENCLAVE_ROUTE`, enUS; zelfde patroon
  in alle zeven taalvarianten): *"Infiltrate and Ameliorate: sabotage 4 cauldrons by adding odd
  ingredients. Some ingredients sit up high: use the jumping mushrooms."* Onze tekst noemt geen
  "pit", geen valgevaar en geen waarschuwing om niet met een ingrediënt in handen te sterven —
  `grep -wi pit` op `Locales/DelveTips.lua` geeft alleen `DELVE_NAME_GRUDGE_PIT` terug (een andere,
  ongerelateerde delve-naam), 0 treffers op deze mechaniek. Positieve controle, zelfde bestand/
  scope: "Blessing of Freedom" geeft 14 treffers elders in de repo — het patroon werkt op deze
  schaal. Onze tip claimt dus niets over wat er gebeurt als je het ingrediënt laat vallen, dus
  geen tegenspraak — de hotfix maakt alleen een bug onschadelijk die al bestond terwijl onze tip
  al klopte. **[RAAKT ONS NIET]** — geen actiepunt, de tip blijft correct.

  **Player versus Player:** Hunter Wing Clip (40% snelheidsreductie in PvP), Improved Snaring
  (+10% op Wing Clip), Mage Arcane Chrono Shift (30%, was 50%), Paladin Consecrated Ground (20%,
  was 50%) — allemaal movement-speed-percentages. GEMETEN: 0 treffers op alle vier namen in
  `.lua`-bestanden buiten `docs/`/`tools/`/`dist/` (losse vermeldingen bestaan alleen in dev-docs
  als `docs/NEXT_SESSION.md` en `docs/API_WATCH.md`, geen geshipte speler-tekst). Gevestigd
  patroon: MH volgt geen rotatie- of PvP-balansgetallen. **[RAAKT ONS NIET]**

  **Terzijde, geen hotfix-bevinding maar tijdens deze sweep opgevallen:** `docs/TESTLIJST_ARCHIEF.md:77-80`
  heeft een nog open (`- [ ]`) testpunt van Rob, 17 sep, dat zegt dat de Shadow-Enclave-tips
  "niets" claimen over de Summoner-kick- en cauldron-ingrediëntstappen ("GEMETEN: summoner,
  cauldron en ingredient komen in geen enkele delvetip voor"). Dat klopt niet meer met wat er nu
  staat: `DELVE_TIP_SHADOW_ENCLAVE_ROUTE` (hierboven geciteerd) noemt expliciet "5 Ula'tek
  Summoners", "4 cauldrons" en "odd ingredients". Wanneer dat precies is toegevoegd kan ik niet
  vaststellen — deze checkout heeft maar 50 commits diepte, geen bruikbare geschiedenis voor dit
  bestand — dus ik claim niet wannéér het testpunt achterhaald raakte, alleen dat de huidige
  inhoud het weerlegt. MEASURED. Geen hotfix-gerelateerde tegenspraak, dus geen [RAAKT ONS]-vlag;
  ik verander niets aan `TESTLIJST_ARCHIEF.md` (niet mijn bestand) — Rob/wie dat bestand beheert
  kan het punt afvinken of opnieuw testen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260925 (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft hotfixes September 24 2026 Shadow Enclave Infiltrate
  and Ameliorate Oddball Ingredient" (Wowhead-nieuwsartikel + Wowhead NPC-pagina npc=271018 +
  consolepcgaming.com als achtergrond op de bug, niet als hotfix-bron zelf) ·
  `docs/API_WATCH.md`'s entry van vandaag als aanleiding voor de doorverwijzing (feit niet
  herhaald, wel zelf getoetst tegen `Locales/DelveTips.lua`). Codebase: `grep` case-insensitive/
  woordgrens repo-breed op alle hierboven genoemde namen, plus gerichte reads van
  `Locales/DelveTips.lua:34-38` en `docs/TESTLIJST_ARCHIEF.md:75-81` — allemaal vandaag gelezen.
  **[RAAKT ONS NIET]** op de hotfix-vergelijking; het testlijst-zijspoor is geen contradictie maar
  een gemeten inconsistentie voor een mens om te sluiten. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-09-26] 🔁 **Geen nieuwe hotfix-sectie sinds gisteren (24 sep) — tweede dag op rij, zelf
  gemeten.** GEMETEN: `news.blizzard.com`'s doorlopende hotfix-artikel opnieuw gelezen via Exa
  `web_fetch_exa` met `?nocache=20260926z` — volledige artikeltekst t/m de "September 22, 2026"-
  sectie zelf gelezen. Bovenste sectie blijft **"September 24, 2026"** (Delves: Shadow Enclave/
  Oddball Ingredient-teleport; Player versus Player: movement-speed-tuning) — byte-voor-byte gelijk
  aan wat al volledig gelogd staat op [2026-09-25]. Geen Professions-, Quests-, Dungeons and Raids-,
  Items- of Achievements-sectie op 22/23/24 sep (leeg, zoals gebruikelijk). **Positieve controle
  tegen de cache-val:** `web_search_exa` op "hotfixes September 25/26 2026" vindt geen artikel
  nieuwer dan Wowheads "More PvP Tuning"-stuk (gepubliceerd 25 sep 01:03 UTC, over dezelfde 24-sep-
  sectie); drie onafhankelijke spiegels (pubt.io, consolepcgaming.com, Wowhead Blue Tracker) citeren
  woordelijk dezelfde tekst zonder nieuwere datum — dus geen week-oude cache, gewoon geen nieuwe
  sectie. Convergeert met de data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`, entry
  [2026-09-26]: zelfde conclusie), hier onafhankelijk zelf herlezen, niet overgenomen. Niets nieuws
  om tegen de repo te toetsen — geen codebase-vergelijking nodig. **[RAAKT ONS NIET]** — bron:
  https://news.blizzard.com/en-us/article/24296142?nocache=20260926z (volledig gelezen via Exa) ·
  `web_search_exa` "World of Warcraft Midnight hotfixes September 25 OR September 26 2026 Delves
  Professions Quests" (nieuwste treffer blijft 24 sep). Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-09-27] 🔁 **Derde dag op rij zonder nieuwe hotfix-sectie sinds 24 sep — zelf gemeten, geen
  codebase-vergelijking nodig.** GEMETEN: `news.blizzard.com`'s doorlopende hotfix-artikel
  rechtstreeks gelezen via Exa `web_fetch_exa` met `?nocache=20260927x` — **volledige artikeltekst
  zelf gelezen** (niet alleen een samenvatting). Bovenste sectie is nog steeds **"September 24,
  2026"** (Delves: Shadow Enclave/Oddball "Ingredient"-teleport; Player versus Player: Wing
  Clip/Improved Snaring/Chrono Shift/Consecrated Ground-bewegingssnelheid), byte-voor-byte gelijk
  aan wat al volledig gelogd staat op [2026-09-25] en herbevestigd op [2026-09-26]. Geen
  Professions-, Quests-, Dungeons and Raids-, Items- of Achievements-sectie sinds 24 sep (leeg,
  zoals gebruikelijk als Blizzard daar niets heeft).

  **Positieve controle tegen de cache-val, in dezelfde run:** een gerichte `web_search_exa`-
  zoekslag op dezelfde vraag geeft resultaten met eigen, latere publicatiedata terug (o.a.
  consolepcgaming.com, gepubliceerd 24 sep 01:36 UTC, en Wowheads "More PvP Tuning"-artikel,
  gepubliceerd 25 sep 01:03 UTC) die woordelijk dezelfde 22/23/24-sep-inhoud citeren als hierboven
  — het zoeksysteem levert dus vers materiaal, en het ontbreken van een sectie ná 24 sep is een
  echte afwezigheid, geen week-oude cache. Een tweede, breder gerichte zoekslag op Delves/
  Professions/Quests-nieuws van 26/27 sep leverde uitsluitend al bekend materiaal op: dezelfde
  24-sep-hotfixtekst, Icy Veins' Delves-/professiongidsen (ongewijzigd sinds hun eigen laatste
  changelog-datums, 3 en 9 aug) en het BlizzCon-12.2-roadmapnieuws van 13 sep — niets met een
  publicatiedatum ná 24 sep dat Delves/Professions/Quests/Dungeons and Raids/Items raakt. Dit
  convergeert met de PTR- en data-wachter van vandaag (beiden onafhankelijk ook nog op de 24-sep-
  sectie/build 69952), hier zelf opnieuw gemeten, niet overgenomen.

  Geen nieuwe hotfix-inhoud in mijn lane, dus geen codebase-vergelijking te doen vandaag. **[RAAKT
  ONS NIET]** — bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260927x
  (volledig gelezen via Exa) · `web_search_exa` "World of Warcraft Midnight patch 12.1 hotfixes
  September 26 OR September 27 2026 Delves Professions Quests Dungeons Raids Items" en "World of
  Warcraft Midnight news Delves Professions Quests update September 26 27 2026" (nieuwste treffer
  blijft 24 sep). Vandaag is zondag, dus de wekelijkse play-card- en consumables-checks (alleen
  maandag) zijn overgeslagen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-09-28] 🔁 **Vierde dag op rij zonder nieuwe hotfix-sectie sinds 24 sep — geen
  codebase-vergelijking nodig. Wél de allereerste weekly play-card- en consumables-check (vandaag
  maandag), grotendeels geen afwijking.** GEMETEN: `news.blizzard.com`'s doorlopende hotfix-artikel
  rechtstreeks gelezen via Exa `web_fetch_exa` met `?nocache=20260928a` — **volledige artikeltekst
  zelf gelezen**. Bovenste sectie is nog steeds **"September 24, 2026"** (Delves: Shadow
  Enclave/Oddball "Ingredient"-teleport; Player versus Player: Wing Clip/Improved Snaring/Chrono
  Shift/Consecrated Ground), byte-voor-byte gelijk aan wat al volledig gelogd staat op
  [2026-09-25]. **Positieve controle tegen de cache-val:** `web_search_exa` op dezelfde vraag
  geeft mirrors met eigen, latere publicatiedata (pubt.io, consolepcgaming.com, playnews.gg,
  us.forums.blizzard.com) die woordelijk dezelfde 22/23/24-sep-inhoud citeren — het zoeksysteem
  levert dus vers materiaal, en het ontbreken van een sectie ná 24 sep is een echte afwezigheid,
  geen week-oude cache. Geen Professions-, Quests-, Dungeons and Raids-, Items- of
  Achievements-sectie sinds 24 sep (leeg, zoals gebruikelijk). Geen nieuwe hotfix-inhoud in mijn
  lane, dus geen codebase-vergelijking vandaag. **[RAAKT ONS NIET]**

  🃏 **Kaarten:** Vandaag is de allereerste maandag sinds deze wekelijkse check op 25 sep is
  ingevoerd — dus de eerste keer dat hij daadwerkelijk draait. `Modules/PlayCards.lua` heeft 40
  specs; elke `source`-regel noemt Icy Veins en/of Method en/of Wowhead met een datum.
  **Methode:** voor elke spec de bron die het kaartje zelf noemt herlezen (niet zomaar Icy Veins
  gepakt omdat de URL toevallig bestaat) en de datum die de pagina nu zelf toont vergelijken met
  onze geciteerde datum — nieuwer dan onze datum = mogelijk gedrift, ouder of gelijk = niets
  gebeurd sinds we keken.
  - **33 van de 40 specs gecontroleerd** (alle waar Icy Veins of, bij afwezigheid daarvan, Method
    in de bron staat, plus Restoration Druid/Holy Paladin/Balance Druid/Brewmaster Monk op hun
    Method-pagina): Blood/Frost/Unholy Death Knight, Havoc/Vengeance/Devourer Demon Hunter,
    Preservation Evoker, Arcane/Fire/Frost Mage, Beast Mastery/Marksmanship/Survival Hunter,
    Windwalker/Mistweaver/Brewmaster Monk, Protection/Retribution/Holy Paladin,
    Discipline/Holy/Shadow Priest, Elemental/Enhancement/Restoration Shaman,
    Affliction/Demonology/Destruction Warlock, Arms/Fury/Protection Warrior, Restoration/Balance
    Druid. In alle 33 gevallen toont de pagina zelf een "Last Updated" op of vóór onze geciteerde
    datum — dus **niets gedrift**: "guide ongewijzigd sinds we keken". GEMETEN (elke datum
    rechtstreeks van de pagina gelezen via Exa, geen samenvatting).
  - **Eén kaart met een echte, kleine afwijking: Devourer Demon Hunter (1480).** Onze bron zegt
    "Icy Veins 17 Aug"; Icy Veins' eigen rotatiepagina (`devourer-demon-hunter-pve-dps-guide`)
    noemt in zijn eigen wijzigingenlijst "18 Aug. 2026 (rotation page): Updated for August 18th
    tuning" — één dag ná onze controledatum. Vergeleken: de huidige prioriteitstekst noemt
    Consume/Reap/Soul Immolation/Voidblade/Vengeful Retreat/The Hunt/Void Metamorphosis/Void Ray in
    dezelfde volgorde en rollen als `PLAYCARD_1480_S1`-`_S5` in `Locales/enUS.lua:1220-1225` — geen
    knoppen toegevoegd, verwijderd of van plaats gewisseld. MEASURED: datum verschilt één dag, tekst
    komt overeen. Geen actiepunt.
  - **Eén onzekerheid, geen kaartfout: Survival Hunter (255).** Onze bron zegt "Icy Veins 30 Aug",
    maar Icy Veins' eigen rotatiepagina (`survival-hunter-pve-dps-rotation-cooldowns-abilities`)
    toont nu zelf "Last Updated: Jul 16, 2026" en patchlabel **12.0.7** — dus ouder dan onze eigen
    controledatum, en op een ouder patchlabel. Dit kán betekenen dat Icy Veins die specifieke
    pagina nooit heeft doorontwikkeld voor 12.1 (en op 30 aug dus al net zo gedateerd was, dus geen
    nieuw gat), of dat de meting van 30 aug een andere/gecachte versie zag. Ik kan het verschil niet
    verklaren zonder de check van 30 aug zelf te kunnen inzien. Geen bewijs dat `PLAYCARD_255_*`
    fout is, wel een vlag voor een mens: de pagina die als bron dient is op dit moment zélf niet
    12.1. **Niet als kaartfout gemeld — als open vraag.**
  - **7 specs NIET gecontroleerd deze run** (budget): Feral Druid (103), Guardian Druid (104),
    Assassination Rogue (259), Outlaw Rogue (260), Subtlety Rogue (261), Devastation Evoker (1467),
    Augmentation Evoker (1473) — allemaal specs waarvan de bron alleen Method+Wowhead noemt, geen
    Icy Veins, en waar ik geen tijd meer had om de exacte Method/Wowhead-pagina op te zoeken. Dit
    zijn kaarten die dus **niet als fris gemeld worden** — ze zijn gewoon niet bekeken.
  - **Class-hotfixes van de afgelopen week die HOE je speelt raken (niet alleen schadegetallen):**
    gecontroleerd tegen de 22-24 sep classes-sectie (hierboven en op [2026-09-24]/[2026-09-25]
    gelogd) — Death Knight (Blood/Frost/Unholy/San'layn), Demon Hunter (Devourer/Havoc
    Vengeance Aldrachi Reaver), Druid (Wildstalker/Feral/Restoration), Monk (Windwalker, bugfix).
    Op alle punten: percentages op schade/genezing, een procKans (Broken Spirit 15%→20%) of een
    bugfix — geen enkele voegt een knop toe, haalt er een weg, of verandert een volgorde. MEASURED.
    **Geen kaart hoeft hierdoor aangepast.**

  🧪 **Consumables:** Ook de eerste keer dat deze check draait. `tools/check_consumables.py` gaf
  op alle 39 specs `Tunnel connection failed: 403 Forbidden` (egress-proxy blokkeert Python's
  eigen urllib, zoals de opdracht al waarschuwde) — dus uitgeweken naar Icy Veins' eigen
  `*-gems-enchants-consumables`-pagina's via Exa, met dezelfde datum-eerst-methode. Referentiepunt:
  `data/consumables_wowhead.json`'s `meta.patchedSince` noemt al een volledige check tegen Icy
  Veins 12.1 op **14 sep 2026** ("flask and combat potion agree for all specs") — dus alleen een
  "Last Updated" ná 14 sep betekent dat er iets kán zijn veranderd sinds die laatste volledige
  vergelijking.
  - **Alle 39 specs uit `data/vault_stat_catalog.json` plus Devourer Demon Hunter (niet in die
    catalog, apart opgezocht) gecontroleerd op datum.** 38 van de 40 tonen "Last Updated" vóór
    14 sep 2026 — niets gebeurd sinds de laatste volledige vergelijking. GEMETEN (elke datum
    rechtstreeks van de pagina).
  - **Eén pagina ná 14 sep bijgewerkt: Beast Mastery Hunter (253),** `Last Updated: Sep 15, 2026`.
    Diepgelezen: flask-sectie noemt "Flask of the Magisters" als beste keuze (onze `best`:
    Flask of the Magisters, id 241322 — komt overeen); potion-sectie noemt "Potion of Recklessness"
    als default (onze `best`: Potion of Recklessness, id 241288 — komt overeen). MEASURED: pagina
    bijgewerkt, maar flask en combat-potion ongewijzigd. **Geen verschil te melden.**
  - Food niet apart nagekeken deze run (de instructie zelf noemt food "noisy"); geen enkele
    flask/potion-pagina die ik las noemde een item dat wij niet al voeren.
  - **Hotfix/patch van de afgelopen week die een consumable toevoegt of van werking verandert:**
    de Items-secties van 17-24 sep (hierboven gelogd) noemen alleen genezingstrinket-tuning
    (Preternatural Antivenom, Seed of Radiant Hope, Mycolic Medicine, Unstable Felheart Crystal,
    Ruby Whelp Shell, Gaze of the Alnseer, Vaelgor's Final Stare, Algeth'ar Puzzle Box) — trinkets,
    geen flask/potion/food. **Niets gevonden.**

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260928a (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes September 27 OR September 28 2026
  Delves Professions Quests Dungeons Raids Items" (nieuwste treffer blijft 24 sep) ·
  `Modules/PlayCards.lua` (volledig gelezen) · `Locales/enUS.lua:1220-1229` ·
  `data/vault_stat_catalog.json` · `data/consumables_wowhead.json` · circa 45 Icy Veins-pagina's
  (rotation-cooldowns-abilities en gems-enchants-consumables, per spec) gelezen via Exa
  `web_fetch_exa`, plus drie Method.gg-pagina's (Holy Paladin, Balance Druid, Brewmaster Monk) via
  `web_search_exa` · `tools/check_consumables.py` (gedraaid, gaf `403 Forbidden` op alle specs).
  Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist over de open vraag bij
  Survival Hunter en over de 7 niet-gecontroleerde kaarten.

---

- [2026-09-29] 🔁 **Vijfde dag op rij zonder nieuwe hotfix-sectie sinds 24 sep — geen
  codebase-vergelijking nodig. Vandaag is dinsdag, dus geen wekelijkse kaarten-/consumables-check.**
  GEMETEN: `news.blizzard.com`'s doorlopende hotfix-artikel rechtstreeks gelezen via Exa
  `web_fetch_exa` met `?nocache=20260929a` — **volledige artikeltekst zelf gelezen**. Bovenste
  sectie is nog steeds **"September 24, 2026"** (Delves: Shadow Enclave/Oddball "Ingredient"-
  teleport; Player versus Player: Wing Clip/Improved Snaring/Chrono Shift/Consecrated Ground),
  byte-voor-byte gelijk aan wat al volledig gelogd staat op [2026-09-25] en herbevestigd op
  [2026-09-26] t/m [2026-09-28]. Geen Professions-, Quests-, Dungeons and Raids-, Items- of
  Achievements-sectie sinds 24 sep (leeg, zoals gebruikelijk als Blizzard daar niets heeft).

  **Positieve controle tegen de cache-val, in dezelfde run:** een gerichte `web_search_exa`-
  zoekslag op dezelfde vraag geeft resultaten met eigen, latere publicatiedata terug (o.a.
  consolepcgaming.com, gepubliceerd 24 sep 01:36 UTC, en playnews.gg, gepubliceerd 25 sep) die
  woordelijk dezelfde 22/23/24-sep-inhoud citeren als hierboven — het zoeksysteem levert dus vers
  materiaal, en het ontbreken van een sectie ná 24 sep is een echte afwezigheid, geen week-oude
  cache. Een tweede, apart gerichte zoekslag naar blue posts over Delves/Professions/Quests van de
  afgelopen dagen leverde uitsluitend al bekend materiaal op (dezelfde 22-24-sep-hotfixtekst en een
  oud "Unleash Your Skills in Midnight's New Delves"-blue-post van rond de release, geen datum na
  24 sep) — niets nieuws in mijn lane. Dit convergeert met de API-, PTR- en data-wachter van
  vandaag (commits `0921d45`, `845354f`, `645eb98`: alle drie onafhankelijk ook nog op de 24-sep-
  sectie/build 69952), hier zelf opnieuw gemeten, niet overgenomen.

  Geen nieuwe hotfix-inhoud in mijn lane, dus geen codebase-vergelijking te doen vandaag. **[RAAKT
  ONS NIET]** — bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260929a
  (volledig gelezen via Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes September 28
  OR September 29 2026 Delves Professions Quests Dungeons Raids Items" en "WoW Midnight blue post
  Delves OR Professions OR Quests update news September 29 2026" (nieuwste treffer blijft 24 sep).
  Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-09-30] 🟢 **Eerste nieuwe hotfix-sectie sinds 24 sep — "September 29, 2026" — één relevante
  wijziging, geen tegenspraak gevonden.** GEMETEN: `news.blizzard.com`'s doorlopende hotfix-artikel
  rechtstreeks gelezen via Exa `web_fetch_exa` met `?nocache=20260930a` — **volledige artikeltekst
  zelf gelezen**, niet via een samenvatting. De nieuwe sectie "September 29, 2026" bevat: Dungeons
  and Raids (Ula'tek), Events (Brewfest) en The Burning Crusade Classic (ander spel, niet retail —
  genegeerd). Geen Delves-, Professions-, Quests- of Items-sectie op 29 sep (leeg, zoals gebruikelijk
  wanneer Blizzard daar niets heeft). De onderliggende secties 24/23/22 sep in hetzelfde artikel zijn
  byte-voor-byte gelijk aan wat al volledig gelogd staat op [2026-09-24]/[2026-09-25] (inclusief de
  Valeera-faction-change-Delve-fix van 23 sep) — niet opnieuw doorgenomen.

  📌 **Positieve controle, repo-brede scope, zelfde run:** `grep -i "Mother's Wrath\|1298367"` vindt
  de spell-ID meteen terug in `Locales/RaidTips.lua:98` (zeven taalvarianten) — het patroon werkt op
  deze schaal, dus de 0-treffers hieronder op Brewfest zijn gemeten afwezigheid.

  **Bevindingen:**
  - **Dungeons and Raids — Ula'tek's Mother's Wrath: targeting-bugfix.** *"Fixed an issue with
    Ula'tek's Mother's Wrath where it can be cast at a target that isn't the current target if a
    non-target has higher threat but hasn't passed the threat threshold to force a target change."*
    Al gelogd als feit door de data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`, spell 1298367 —
    "al getrackt, levert geen nieuwe ID/drempel") — dat is zijn lane. Voor mijn lane: onze
    `RAID_BOSS_ULATEK_TANK` (`Locales/RaidTips.lua:98`, zeven taalvarianten) zegt "{SPELL:1298367}
    knocks you back and slows you ({SPELL:1300938}): get back into melee at once, or the raid takes
    the bites" — een generieke instructie voor wie geraakt wordt, geen claim over wélke eenheid
    Mother's Wrath onder threat-omstandigheden target. De bugfix verandert wie geraakt wordt, niet
    wat het effect doet, dus spreekt onze tekst niet tegen. MEASURED (spell-ID rechtstreeks in
    `RaidTips.lua:98` teruggevonden, zie positieve controle hierboven). **[RAAKT ONS NIET]**
  - **Events — Brewfest: loot van Coren Direbrew krijgt nu het vereiste level van de ontvanger.**
    0 treffers op "Brewfest"/"Direbrew"/"Grim Batol" repo-breed (case-insensitive) — we noemen
    Brewfest nergens, dus niets om tegen te spreken. MEASURED. **[RAAKT ONS NIET]**

  ⚠️ **Terzijde, niet mijn lane maar ter waarschuwing:** dezelfde dag verscheen ook een aparte
  nieuwsanalyse (archynewsy.com, gepubliceerd 29 sep) met concrete 12.1.5-launchdetails (Kith'ix-
  raid, Kindo'jan-labyrinth, Aqir-invasions, Ascendant-Venomstones-questlijn, crestcap-verval week
  van 21 okt). Dat is nog niet geshipte content — er valt op dit moment niets tegen te spreken — en
  de releasedatum zelf is vandaag al door de PTR-wachter gelogd (`docs/PTR_12.1_WATCH.md`, "12.1.5
  releasedatum aangekondigd (13/14 okt)"), dus niet hier herhaald als feit. Puur ter herinnering:
  zodra 12.1.5 live gaat is dit precies het soort content-tegenspraak dat deze watch moet vangen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20260930a (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes September 30 2026 Delves Professions
  Quests Dungeons Raids Items" (nieuwste inhoudelijke sectie blijft 29 sep; enige nieuwere treffer is
  de losse 12.1.5-aankondiging, hierboven als terzijde genoemd). Codebase-kant: `grep`
  case-insensitive repo-breed op "Mother's Wrath", "1298367", "Brewfest", "Direbrew", "Grim Batol",
  plus gerichte read van `Locales/RaidTips.lua:98` — allemaal vandaag gelezen. **[RAAKT ONS NIET]**
  op beide bevindingen. Vandaag is woensdag, dus de wekelijkse kaarten- en consumables-check
  (alleen maandag) is overgeslagen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens
  beslist.

---

- [2026-10-01] 🟡 **Geen nieuwe hotfix-sectie sinds 29 sep; wél één eigen tegenspraak gevonden,
  aangereikt door de data-wachter van vandaag.** `news.blizzard.com`'s doorlopende hotfix-artikel
  **volledig zelf gelezen** via Exa `web_fetch_exa` met `?nocache=20261001a`: bovenste sectie is nog
  steeds "September 29, 2026" (Ula'tek Mother's Wrath-targetingfix, Brewfest-Direbrew-loot), byte-
  voor-byte gelijk aan wat al volledig gelogd staat op [2026-09-30]. **Positieve controle tegen de
  cache-val, zelfde run:** een gerichte `web_search_exa` op "hotfixes September 30 OR October 1
  2026 Delves Professions Quests Dungeons Raids Items" geeft een publicnow.com-spiegel van dezelfde
  29-sep-lijst (eigen publicatiedatum 30 sep) en verder alleen al bekend materiaal (de 12.1.5-
  aankondiging van 29 sep, al als terzijde gelogd) — geen nieuwere sectie bestaat, geen kapotte
  zoekvorm. Een losse `web_search_exa` specifiek op "October 1 2026 blue post Delves Professions
  Quests" vond niets nieuws, alleen de (al bekende) Midnight Deep Dive/Q&A-livestream van vandaag,
  die PTR/roadmap-terrein is, niet het mijne. Vandaag is donderdag, dus geen wekelijkse kaarten- of
  consumables-check (alleen maandag).

  **Eigen vondst, niet uit de data-wachter overgenomen als feit maar zelf getoetst op tegenspraak:**
  de data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-01]) meldt, zelf gelezen op
  Wowhead/Icy Veins/Blizzardwatch, dat de wekelijkse Housing-quest (93769, "Midnight: Housing") wordt
  uitgedeeld door **Vaeli**, buiten de Silvermoon-bank, en noemt dat dichter bij API-terrein (NPC/
  gossip-matching) te liggen dan bij de zijne. Voor mijn lane is dat precies de vraag: spreekt dit
  een geshipte claim tegen? **Ja.** `Modules/ResetRoutine.lua:114-128` zet quest 93769 onder
  `GIVER_WEEKLIES["liadrin"]` (`name = "Lady Liadrin"`), in dezelfde pool als de andere twaalf
  Liadrin-weeklies, zonder uitzondering voor 93769. Die naam komt rechtstreeks in de speler-UI
  terecht: `HOME_ROUTINE_GIVER_PICKUP_FMT`/`_DONE_FMT`/`_TURNIN_FMT`/`_INLOG_FMT`/`_LOCKED_FMT`
  (`Locales/enUS.lua:1327-1330`) formatteren allemaal met `def.name`, dus de weekreset-routine toont
  letterlijk "Weekly (Lady Liadrin): pick it up next to the vault." voor de Housing-quest — terwijl
  geen van de drie bronnen Liadrin ergens noemt voor deze quest. Dezelfde naam staat ook in
  `Modules/SMCChecklistData.lua:23-26`/`UI.lua:1306` als label "Weekly Quest Givers" voor de
  gecombineerde kaartpin (map 2393, 48.95/64.92) die alle dertien Liadrin-quests samen bedient.
  MEASURED (code zelf gelezen, regelnummers hierboven). ⚠️ Wat ik NIET controleer: of 48.95/64.92
  ook Vaeli's eigen plek is — ik gok geen coördinaat, en de drie bronnen geven alleen "buiten de
  Silvermoon-bank/mailbox", geen in-game-coördinaat. **[RAAKT ONS]** — dit is een naam die de speler
  letterlijk op het scherm ziet en die drie onafhankelijke bronnen tegenspreken; geen actie van mij,
  een mens beslist of 93769 uit de Liadrin-pool moet of een eigen giver-naam/pin verdient.

  📌 **Positieve controle, zelfde repo-brede scope:** `grep -i liadrin` (hele repo) geeft 36
  bestanden met treffers terug — het patroon vindt dus ruimschoots iets op deze schaal; de claim
  hierboven komt uit die treffers zelf, niet uit een leeg resultaat.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261001a (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes September 30 OR October 1 2026
  Delves Professions Quests Dungeons Raids Items" en "WoW Midnight hotfixes October 1 2026 blue
  post Delves Professions Quests" (nieuwste inhoudelijke sectie blijft 29 sep) · `docs/
  PTR_12.0.7_DATA.md` entry [2026-10-01] als aanleiding (feit niet herhaald, alleen zelf getoetst op
  tegenspraak met geshipte MH-tekst) · codebase: gerichte reads van `Modules/ResetRoutine.lua:59-128`,
  `Locales/enUS.lua:1327-1330`, `Modules/SMCChecklistData.lua:23-26`, `UI.lua:1306`,
  `Modules/WeeklyHubProbe.lua` — allemaal vandaag gelezen, plus `grep -i liadrin` repo-breed. Geen
  actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-02] 💬 **CurseForge: geen open reacties (2 draadjes gelezen).** `curseforge.com/api/v1/
  mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261002z` via Exa (JSON, `pagination.
  totalCount` = 6 berichten = alle berichten in deze ene pagina). Draadje van **MrsBoojiePanda**
  (debug-regel in de chat bij elke login) kreeg een reply van `twelveinchy` als laatste bericht —
  beantwoord. Draadje van **gadrinonturalyon** (coffer-key-shards-popup, 3D-bossmodel) heeft
  `twelveinchy` tweemaal in de keten, met zijn eigen bericht als laatste (na een bedankje) —
  ook beantwoord. Geen enkel draadje heeft als laatste bericht iemand anders dan de maintainer, dus
  🔴 WAITING FOR AN ANSWER is niet van toepassing vandaag.

- [2026-10-02] 🟢 **Niets nieuws in mijn lane sinds [2026-10-01]; de ene echte wijziging (1 okt-
  hotfixsectie) is al getoetst door de API- en data-wachter van vandaag, en zelf herbevestigd.**
  Officiële hotfixpagina volledig gelezen via Exa (`news.blizzard.com/en-us/article/24296142
  ?nocache=20261002z`): de nieuwe sectie **"October 1, 2026"** telt drie regels — Druid/Feral en
  Hunter/Survival (class tuning, buiten mijn lane: Delves/Professions/Quests/Dungeons en Raids/
  Items, geen van die vijf) en, onder *Dungeons and Raids → The Venomous Abyss → Ula'tek*: *"Fixed
  an issue where the Venomous Heart would sometimes melee a player."* **Zelf getoetst, niet enkel
  overgenomen:** spell-ID **1286860** (Venomous Heart) staat in `Locales/RaidTips.lua:93,99,100`
  (en de zes andere taalvarianten) als *"Each {SPELL:1286860} exposes her Heart for 20 seconds:
  burn it and dodge the falling rocks"* (DPS/healer-regels erbij) — een generieke "venster om te
  burnen"-instructie, geen claim over wélke speler de Heart tijdens dat venster in melee raakt. De
  bugfix verandert gedrag van de cast, niet wat onze tip zegt te doen. MEASURED (zelf de hotfix-
  pagina gelezen, zelf `Locales/RaidTips.lua` gegrept op de spell-ID). **[RAAKT ONS NIET]**

  De **"September 24, 2026"**-sectie (Delves: Shadow Enclave/Oddball "Ingredient"-teleport) is de
  oudste nog getoonde sectie op de pagina en staat al uitgebreid gelogd op [2026-09-24] t/m
  [2026-09-30] hierboven (regels 1251-1328) — geen nieuwe informatie, 0 treffers op een tweede
  doorzoeking van die regels vandaag.

  📌 **Niet mijn terrein, alleen ter kennisgeving:** de **"12.1.5 Content Update Notes"**
  (`news.blizzard.com/en-us/article/24304162`), door de data-wachter van vandaag zelf gelezen voor
  de ACHIEVEMENTS-sectie, is 12.1.5-materiaal (releasedatum 13 okt, nog niet live) — er is dus nog
  niets geshipt om tegen te spreken. Zodra 12.1.5 live gaat, is dit precies de content die deze
  watch moet controleren tegen `Achievements.lua` en de delve/profession/quest-bestanden.

  ✅ **Positieve controle, zelfde scope als de nul-bevinding hierboven:** `grep -rn "1286860"
  Locales/` geeft treffers in alle zeven taalvarianten (niet nul) — het patroon en de scope werken
  dus, en de afwezigheid van een tegensprekende claim is gemeten, niet een kapotte grep.

  Vandaag is donderdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261002z (volledig gelezen via
  Exa) · `docs/PTR_12.0.7_DATA.md` entry [2026-10-02] en `docs/API_WATCH.md` entry [2026-10-02] als
  kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte MH-tekst) ·
  codebase: gerichte read van `Locales/RaidTips.lua:93-100` plus repo-brede grep op "1286860". Geen
  actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-03] 💬 **CurseForge: geen open reacties (2 draadjes gelezen, ongewijzigd t.o.v.
  gisteren).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261003` via Exa (JSON, `pagination.totalCount` = 6 berichten — zelfde aantal als
  [2026-10-02]). Draadje van **MrsBoojiePanda** (debug-regel bij login) eindigt met een reply van
  `twelveinchy` — beantwoord. Draadje van **gadrinonturalyon** (coffer-key-shards-popup, 3D-
  bossmodel) eindigt chronologisch ook met `twelveinchy`'s laatste bericht (ná gadrinonturalyon's
  bedankje) — beantwoord. Geen enkel draadje heeft als laatste bericht iemand anders dan de
  maintainer, dus 🔴 WAITING FOR AN ANSWER is niet van toepassing vandaag. Geen nieuwe berichten
  sinds [2026-10-02].

- [2026-10-03] 🔁 **Nog steeds niets nieuws sinds [2026-10-02] — zelf opnieuw gemeten, convergeert
  met de API- en data-wachter van vandaag.** `news.blizzard.com`'s doorlopende hotfix-artikel
  **volledig zelf gelezen** via Exa `web_fetch_exa` met `?nocache=20261003z`: bovenste sectie is nog
  steeds **"October 1, 2026"** (Druid/Feral *Rampant Ferocity*-bugfix, Hunter/Survival *Wildfire
  Bomb*-periodieke-schadecorrectie — beide class-balans, buiten mijn lane — en, onder *Dungeons and
  Raids → The Venomous Abyss → Ula'tek*: *"Fixed an issue where the Venomous Heart would sometimes
  melee a player"*, al getoetst en [RAAKT ONS NIET] bevonden op [2026-10-02]), byte-voor-byte gelijk
  aan wat toen gelogd staat. **Positieve controle tegen de cache-val, zelfde run:** een gerichte
  `web_search_exa` op "hotfixes October 2 OR October 3 2026 Delves Professions Quests Dungeons Raids
  Items" vindt uitsluitend al-bekend materiaal over de Oct-1-sectie (o.a. patchbot.io, gepubliceerd
  2 okt, toont nog steeds "Hotfixes: October 1, 2026" als nieuwste titel; een forumthread-spiegel
  waarvan de laatste post van vandaag (Linxy, 2 okt 00:02) nog steeds de Oct-1-inhoud citeert zonder
  vervolg) — dus geen kapotte zoekvorm, een echte afwezigheid van een nieuwere sectie. Delves,
  Professions en Quests zijn (en blijven) leeg in de Oct-1-sectie — niets om tegen de repo te
  toetsen. Dit convergeert met `docs/API_WATCH.md` ([2026-10-03]) en `docs/PTR_12.0.7_DATA.md`
  ([2026-10-03]), beiden vandaag onafhankelijk ook nog op "October 1" — niet overgenomen, zelf
  gelezen.

  📌 **Kruiscontrole, niet mijn feit:** de PTR-wachter bevestigt vandaag
  (`docs/PTR_12.1_WATCH.md:489-490`) dat 12.1.5 nog niet live is (releasedatum 13/14 okt) — dus geen
  trigger voor "elke kaart moet gecontroleerd worden" vandaag.

  Vandaag is zaterdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261003z (volledig gelezen via
  Exa) · `web_search_exa` "World of Warcraft Midnight hotfixes October 2 OR October 3 2026 Delves
  Professions Quests Dungeons Raids Items" (nieuwste sectie blijft 1 okt) · `docs/API_WATCH.md`
  entry [2026-10-03] en `docs/PTR_12.0.7_DATA.md` entry [2026-10-03] als kruiscontrole (feiten niet
  herhaald) · `docs/PTR_12.1_WATCH.md` entries [2026-10-03] voor de 12.1.5-livestatus. Geen
  actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-04] 💬 **CurseForge: geen open reacties (2 draadjes, 6 berichten — ongewijzigd t.o.v.
  gisteren).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261004d` via Exa (JSON, `pagination.totalCount` = 6 — zelfde aantal als [2026-10-03]).
  Draadje van **MrsBoojiePanda** (debug-regel bij login) eindigt met een reply van `twelveinchy` —
  beantwoord. Draadje van **gadrinonturalyon** (coffer-key-shards-popup, 3D-bossmodel) eindigt
  chronologisch ook met `twelveinchy`'s laatste bericht — beantwoord. Geen enkel draadje heeft als
  laatste bericht iemand anders dan de maintainer, dus 🔴 WAITING FOR AN ANSWER is niet van
  toepassing vandaag. Geen nieuwe berichten sinds [2026-10-03].

- [2026-10-04] 🟢 **Niets nieuws in mijn lane sinds [2026-10-03] — zelf opnieuw gemeten, vijfde dag
  op rij op "October 1".** Officiële hotfix-pagina volledig gelezen via Exa
  (`news.blizzard.com/en-us/article/24296142?nocache=20261004d`): nieuwste sectie blijft
  **"October 1, 2026"**, byte-voor-byte dezelfde drie regels als al verwerkt op [2026-10-02]/
  [2026-10-03] — Druid/Feral *Rampant Ferocity* en Hunter/Survival *Wildfire Bomb* (class-tuning,
  buiten mijn lane: Delves/Professions/Quests/Dungeons en Raids/Items) en, onder *Dungeons and
  Raids → The Venomous Abyss → Ula'tek*: de **Venomous Heart**-meleefix, al eerder zelf getoetst
  tegen spell-ID **1286860** in `Locales/RaidTips.lua:93,99,100` (zeven taalvarianten) op
  [2026-10-02] en [RAAKT ONS NIET] bevonden — geen nieuwe toetsing nodig, de tekst is ongewijzigd.
  De oudere secties (29 sep: Mother's Wrath-fix; 24 sep: Shadow Enclave Oddball-teleport) staan al
  uitgebreid gelogd in dit bestand op [2026-09-24] t/m [2026-09-30] en [2026-10-02] — geen nieuwe
  informatie bij herhaalde doorzoeking vandaag. Delves, Professions en Quests zijn leeg in alle vier
  getoonde secties — niets nieuws om tegen de repo te toetsen.

  📌 **Kruiscontrole, niet mijn feit, niet overgenomen als eigen vondst:** `docs/API_WATCH.md`
  ([2026-10-04]) en `docs/PTR_12.0.7_DATA.md` ([2026-10-04]) bevestigen onafhankelijk hetzelfde beeld
  (hotfixpagina op 1 okt, PTR-build 70077 nu 5 dagen oud, officiële 12.1.5 content-notes nog niet
  live — releasedatum 13/14 okt) — convergentie van vier onafhankelijke lezingen, geen reden om
  "elke kaart moet gecontroleerd worden" vandaag te triggeren.

  Vandaag is zondag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261004d (volledig gelezen via
  Exa) · https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261004d (volledig gelezen via Exa) · `docs/API_WATCH.md` entry [2026-10-04] en
  `docs/PTR_12.0.7_DATA.md` entry [2026-10-04] als kruiscontrole (feiten niet herhaald, alleen zelf
  getoetst op tegenspraak met geshipte MH-tekst). Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-10-05] 💬 **CurseForge: geen open reacties (2 draadjes, 6 berichten — ongewijzigd t.o.v.
  gisteren).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261005a` via Exa (JSON, `pagination.totalCount` = 6 — zelfde aantal als [2026-10-04]).
  Draadje van **MrsBoojiePanda** (debug-regel bij login) eindigt met een reply van `twelveinchy` —
  beantwoord. Draadje van **gadrinonturalyon** (coffer-key-shards-popup, 3D-bossmodel) eindigt
  chronologisch ook met `twelveinchy`'s laatste bericht — beantwoord. Geen enkel draadje heeft als
  laatste bericht iemand anders dan de maintainer, dus 🔴 WAITING FOR AN ANSWER is niet van
  toepassing vandaag. Geen nieuwe berichten sinds [2026-10-04].

- [2026-10-05] 🟡 **Geen nieuwe hotfix-sectie sinds [2026-10-04] (zesde dag op "October 1, 2026") —
  wél de wekelijkse kaarten- en consumables-check (vandaag is maandag), met een flink aantal
  consumable-afwijkingen om aan Rob te melden.** `news.blizzard.com`'s doorlopende hotfix-artikel
  **volledig zelf gelezen** via Exa `web_fetch_exa` met `?nocache=20261005a`: bovenste sectie blijft
  **"October 1, 2026"** — Druid/Feral *Rampant Ferocity*-bugfix, Hunter/Survival *Wildfire Bomb*-
  periodieke-schadecorrectie (beide class-tuning, buiten mijn lane) en, onder *Dungeons and Raids →
  The Venomous Abyss → Ula'tek*: de **Venomous Heart**-meleefix, al eerder getoetst tegen spell-ID
  **1286860** in `Locales/RaidTips.lua:93,99,100` (zeven taalvarianten) op [2026-10-02] en [RAAKT ONS
  NIET] bevonden — tekst ongewijzigd, geen nieuwe toetsing nodig. Oudere secties (29/24/23/22 sep)
  staan al uitgebreid gelogd in dit bestand. Delves, Professions en Quests zijn en blijven leeg in
  alle getoonde secties — niets nieuws om tegen de repo te toetsen.

  📌 **Positieve controle tegen de cache-val, zelfde run:** `web_search_exa` op "World of Warcraft
  Midnight hotfixes October 4 OR October 5 2026 Delves Professions Quests Dungeons Raids Items"
  vindt geen hotfix-sectie nieuwer dan 1 okt — wel een pcgamesn.com-artikel (gepubliceerd 4 okt) dat
  zelf bevestigt: *"The next World of Warcraft Midnight class tuning patch goes live with weekly
  maintenance on Tuesday October 6."* De afwezigheid van een nieuwe sectie vandaag is dus verwacht,
  geen gok — en geen cache-val, want dezelfde zoekvorm vindt moeiteloos de 1-okt- en 29-sep-artikelen
  los van elkaar, dus hij kán nieuwere datums vinden als ze bestonden. ⚠️ **Niet mijn terrein, alleen
  ter kennisgeving:** datzelfde artikel en Blizzard's eigen "12.1.5 Content Update Notes" (24304162)
  beschrijven uitsluitend nog niet live content (Kith'ix-raid, Labyrinth of Kindo'jan, mid-season
  refresh vanaf week van 6 okt, Prey-catch-up-mechanics, drie achievements die niet meer vereist zijn
  voor "Glory of the Wartorn Hero") — releasedatum 13/14 okt, dus nog niets om tegen te spreken.
  PTR-wachter-terrein, hier niet als eigen feit herhaald.

  🃏 **Kaarten:** wekelijkse frisheidscheck van 2 okt t/m 5 okt 2026, specs uit `Modules/PlayCards.lua`
  (40 totaal). GEMETEN: voor Fury Warrior (72), Guardian Druid (104) en Demonology Warlock (266) zijn
  alle drie genoemde gidsen (Icy Veins/Method/Wowhead) rechtstreeks bij de bron opgehaald en hun
  "last updated"-datum komt exact overeen met wat in `source` staat — niets gewijzigd, kaart klopt
  nog. Voor Frost Mage (64), Feral Druid (103), Survival Hunter (255), Assassination/Outlaw/Subtlety
  Rogue (259/260/261), Restoration Shaman (264), Devastation Evoker (1467) en Augmentation Evoker
  (1473) is minstens één tot twee van de drie gidsen gemeten en kwam geen datum ná onze aantekening
  boven water (Augmentation Evokers Wowhead-rotatiepagina toonde zelfs "2026/04/25", ouder dan onze
  "17 Aug" — vermoedelijk een andere/stillere pagina, geen aanwijzing voor iets nieuwers). Conclusie
  voor deze 12 van de 40 specs: GEMETEN, geen update ná de datum die al in `source` staat, dus geen
  regel in `enUS.lua` hoeft aangepast. Bijzonderheid (GEMETEN, nocache-herhaald op Icy Veins Frost
  Mage): de "(Xd ago)"-labels kloppen structureel niet met vandaag (5 okt), maar de absolute datum
  zelf bleef identiek na `?nocache=20261005`, dus dat is een kalenderbugje op de bronsite zelf, geen
  Exa-cacheprobleem dat de inhoud vervalst. Hotfixes (GEMETEN via Wowhead/Icy Veins/1vX.gg): sinds
  28 sep 2026 is er geen LIVE 12.1-hotfix die een knop toevoegt/verwijdert of een drempelwaarde in de
  rotatie verandert — de enige wijzigingen van deze week staan in de 12.1.5-PTR-notes (29 sep, nog
  niet live; o.a. Protection Warrior Colossus Execute/Revenge -10 rage, Evoker/Hunter/Mage/Monk/
  Rogue/Shaman bugfixes) en tellen dus niet mee zolang ze op PTR staan. **Niet gecontroleerd** (28 van
  de 40 specs; vertrouwt op de interne aantekening "rechecked 3 Oct 2026 (mh-research)" in de code,
  niet vandaag zelf opnieuw bij de bron gemeten): Retribution Paladin (70), Protection Paladin (66),
  Arcane Mage (62), Elemental Shaman (262), Fire Mage (63), Holy Paladin (65), Arms Warrior (71),
  Protection Warrior (73), Balance Druid (102), Restoration Druid (105), Blood DK (250), Frost DK
  (251), Unholy DK (252), Beast Mastery Hunter (253), Marksmanship Hunter (254), Discipline Priest
  (256), Holy Priest (257), Shadow Priest (258), Enhancement Shaman (263), Affliction Warlock (265),
  Destruction Warlock (267), Brewmaster Monk (268), Windwalker Monk (269), Mistweaver Monk (270),
  Havoc DH (577), Vengeance DH (581), Preservation Evoker (1468), Devourer DH (1480).

  🧪 **Consumables:** `tools/check_consumables.py` kon niet bellen (EGRESS_BLOCKED/403 Forbidden op
  alle 39 Icy Veins-URL's, GEMETEN) — uitgeweken naar Exa met `?nocache=20261005` op elke URL; de
  "Last Updated"-datums op de pagina's liepen netjes door tot en met 15 sep 2026, geen aanwijzing voor
  een stale cache. Alle 39 specs uit `vault_stat_catalog.json` zijn bekeken, met twee uitzonderingen
  (zie onder). GEMETEN verschillen tussen pagina (eerste vermelding) en onze `best`-pick:
  - Death Knight Frost flask: pagina zegt "Flask of the Shattered Sun" ("you generally want to use …
    in all content"), wij zeggen Flask of the Magisters.
  - Death Knight Unholy flask: pagina zegt "Use Flask of the Shattered Sun as your go-to choice",
    wij zeggen Flask of the Magisters.
  - Druid Balance potion: pagina zegt "The best DPS potion is Potion of Recklessness", wij zeggen
    Light's Potential.
  - Evoker Devastation potion: pagina noemt alleen Potion of Recklessness of Draught of Rampant
    Abandon; Light's Potential (onze pick) komt op die pagina niet eens voor.
  - Evoker Preservation flask: pagina zegt "Flask of the Magisters will be your go-to choice", wij
    zeggen Flask of the Blood Knights (Magisters staat bij ons alleen als alternate).
  - Evoker Augmentation potion: pagina zegt "we recommend using … Potion of Recklessness in all
    content if Mastery is your highest stat" (het normale geval), wij zeggen Light's Potential.
  - Monk Brewmaster potion: pagina's algemene aanbeveling is "Liquid Luster is your general
    recommended potion" — dat item bestaat helemaal niet in onze data (0 treffers, nieuw/ongeshipt
    item); wij zeggen Draught of Rampant Abandon, dat de pagina zelf alleen als beperkte
    single-target uitzondering noemt.
  - Monk Windwalker flask: pagina zegt "Flask of the Blood Knights is the recommended choice for all
    content", wij zeggen Flask of the Shattered Sun.
  - Priest Shadow potion: pagina zegt "Our theoretical best combat potion in all content is Potion
    of Recklessness … If you are not using this potion, Light's Potential is a solid alternative",
    wij zeggen Light's Potential (de pagina's fallback, niet de hoofdkeuze).
  - Paladin Holy flask: pagina zegt "Flask of the Magisters will be your go-to choice for maximizing
    your healing output", wij zeggen Flask of the Blood Knights.
  - Rogue Subtlety potion: pagina zegt "The best general stat potion is Light's Potential", wij
    zeggen Potion of Recklessness (dat de pagina alleen als AoE-uitzondering noemt).
  - Warlock Affliction potion: pagina zegt "Potion of Recklessness should be the first choice if your
    gearset has little to no Versatility" (de normale situatie), wij zeggen Light's Potential.
  - Warlock Demonology potion: zelfde patroon/zelfde zin op de pagina, wij zeggen Light's Potential.
  - Warlock Destruction flask: pagina zegt "Flask of the Shattered Sun is the default choice", wij
    zeggen Flask of the Magisters. Potion bij Destruction: zelfde Recklessness-eerst-zin als bij de
    andere twee Warlock-specs (tekst afgebroken in de fetch, AFGELEID uit het identieke patroon op
    Affliction/Demonology), wij zeggen Light's Potential.
  - Warrior Protection potion: pagina zegt "Light's Potential is your best potion in every scenario"
    en noemt Draught of Rampant Abandon expliciet als de risicovolle, niet-aangeraden optie
    (voidzones die silencen), wij zeggen Draught of Rampant Abandon.

  Food/feast-namen (Hearty Harandar Celebration vs Hearty Silvermoon Parade, "Hearty" vs niet) kwamen
  overal voor maar zijn per opdracht dezelfde buff — geen van die gevallen gerapporteerd. Geen enkele
  spec miste zijn augment rune (Void-Touched Augment Rune overal consistent) of personal food (Hearty
  Royal Roast overal consistent). **Niet te checken:** Demon Hunter Devourer (derde DH-spec,
  bevestigd bestaand via de hotfix van 1 okt 2026 "Devourer … Annihilator hero talent", maar staat
  niet in `vault_stat_catalog.json`'s 39 URL's en heeft `sourcePages: []` — geen Icy Veins-pagina om
  tegen te toetsen); Shaman Enhancement combat-potion (pagina brak af net vóór de potion-sectie, flask
  kon wel gecheckt worden en komt overeen met onze dubbele Blood Knights/Magisters-pick). Hotfixes
  afgelopen week (sinds 28 sep): GEMETEN via news.blizzard.com (met nocache) — hotfixes 29 sep en
  1 okt 2026 bevatten alleen class-tuning en dungeon-fixes, geen enkele wijziging aan een flask,
  potion, food of augment rune.

  ⚠️ **Zijspoor, het melden waard:** `data/consumables_wowhead.json`'s `patchedSince`-notitie claimt
  dat op 14 sep 2026 "flask and combat potion agree for all specs" — dat klopt niet meer met wat
  vandaag GEMETEN is op minstens dertien specs hierboven, waarvan meerdere pagina's hun huidige tekst
  al vóór 14 sep droegen. Of de controle destijds te losjes was, of de pagina's zijn sindsdien
  herschreven zonder hun datum te veranderen — dit is niet uitgezocht, puur de tegenspraak met onze
  eigen aantekening gemeld. Niets in de repo aangepast; dit is alleen een rapport, een mens beslist.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261005a (volledig gelezen via
  Exa) · https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261005a (volledig gelezen via Exa) · `web_search_exa` "World of Warcraft Midnight
  hotfixes October 4 OR October 5 2026 Delves Professions Quests Dungeons Raids Items" (nieuwste
  sectie blijft 1 okt) · pcgamesn.com-artikel 4 okt 2026 (bevestigt volgende tuning-patch op 6 okt) ·
  Blizzard's "12.1.5 Content Update Notes" (24304162, ter kennisgeving, nog niet live) · wekelijkse
  kaartencheck: Icy Veins/Method/Wowhead rotatiepagina's voor 12 van 40 specs, via Exa met
  `?nocache=20261005` · wekelijkse consumables-check: `tools/check_consumables.py` (EGRESS_BLOCKED,
  uitgeweken naar Exa) op 39 Icy Veins gems-enchants-consumables-pagina's, `?nocache=20261005` op elke
  URL. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-06] 💬 **CurseForge: geen open reacties (2 draadjes, 6 berichten — ongewijzigd t.o.v.
  gisteren).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261006a` via Exa (JSON, `pagination.totalCount` = 6 — zelfde aantal als [2026-10-05]).
  Draadje van **MrsBoojiePanda** (debug-regel bij login) eindigt met een reply van `twelveinchy` —
  beantwoord. Draadje van **gadrinonturalyon** (coffer-key-shards-popup, 3D-bossmodel) eindigt
  chronologisch ook met `twelveinchy`'s laatste bericht — beantwoord. Geen enkel draadje heeft als
  laatste bericht iemand anders dan de maintainer, dus 🔴 WAITING FOR AN ANSWER is niet van
  toepassing vandaag. Geen nieuwe berichten sinds [2026-10-05].

- [2026-10-06] 🔴 **Geen nieuwe rolling-hotfixsectie (zevende dag op "October 1, 2026"), MAAR een
  aparte, vandaag geplaatste blue post — "Incoming Ula'tek Raid Encounter Tuning - October 6" — raakt
  rechtstreeks meerdere spell-ID's uit onze geshipte `RAID_BOSS_ULATEK_*`-tips. Geen tegenspraak
  gevonden, wel een stevige bevestiging én twee afgesloten open vragen uit deze watch's eigen
  geschiedenis.** `news.blizzard.com`'s doorlopende hotfix-artikel **volledig zelf gelezen** via Exa
  `web_fetch_exa` met `?nocache=20261006a`: bovenste sectie blijft **"October 1, 2026"**, byte-voor-
  byte dezelfde drie regels (Druid/Feral, Hunter/Survival, Venomous-Heart-meleefix) als al verwerkt
  — dat dekt zich met de data-wachter en PTR-wachter van vandaag, die hetzelfde zagen. **Positieve
  controle tegen de cache-val:** `web_search_exa` op "World of Warcraft hotfixes October 5/6 2026"
  vindt geen hotfixartikel nieuwer dan 1 okt, maar vindt wél correct gedateerde artikelen van
  vandaag zelf — de zoekmethode kan dus wél nieuwere datums vinden, het ontbreken is dus een echte
  afwezigheid.

  ⚠️ **Twee aparte live tuningrondes gingen vandaag met de wekelijkse maintenance in, buiten de
  rolling-hotfixpagina om (bevestigd: de PTR-wachter zag beide vanochtend als vers forumverkeer op
  `arctium.io/blue-posts/875`):**
  1. **"Incoming Class Tuning - October 6"** (Linxy, forumpost 2 okt, vandaag live) — pure class-/
     PvP-balanspercentages (Unholy DK Blightfall 200%→100% plague damage, Devourer DH +8%/+10% op
     een reeks abilities, Brewmaster Monk Quick Sip/Pretense of Instability, Mistweaver Monk
     Invigorating Mists/Enveloping Mist +15%, Subtlety Rogue Trickster-knooppunt, Enhancement Shaman
     +4%/+35%). Gevestigd patroon: Midnight Helper volgt geen rotatie-/balansgetallen
     (`HealerCooldowns.lua`, `TankToolkit.lua`, `KeybindRoles_*.lua` registreren alleen spell-ID's
     voor keybind-layout, geen percentages). Ook al bewust overgeslagen door de data-wachter vandaag
     (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-06]) — niet opnieuw als eigen vondst geteld.
     **[RAAKT ONS NIET]**
  2. **"Incoming Ula'tek Raid Encounter Tuning - October 6"** (Linxy, `us.forums.blizzard.com/en/wow/
     t/incoming-ulatek-raid-encounter-tuning-october-6/2373623`, geplaatst vandaag 02:44 UTC) —
     **volledig zelf gelezen, rechtstreeks op de officiële forumpagina, inclusief de reacties
     eronder (geen samenvatting).** Dit is wél mijn lane: een encounter-tuningpas op precies de boss
     waar `RAID_BOSS_ULATEK_*` (`Locales/RaidTips.lua:93-100`, zeven taalvarianten) tips over geeft.
     Letterlijke inhoud: Spectral Coils-schade -20% (Heroic/Mythic); Warden's Protection-schade -80%,
     minder grondmarkers bij Virulent Spit, Grasping Fangs periodieke schade -30% (Heroic/Mythic),
     Blight Vein-duur 6→4s (Heroic/Mythic) (allemaal Stage 02); Blightscale Shrieker/Clutch- en
     Slithering Clutch-HP -20%, Circling Prey raid-schade -30% (Heroic/Mythic), Serpent's Bite
     Drain Rate aangepast zodat nooit meer dan 3 spelers hoeven te soaken ongeacht raidgrootte,
     Toxic Burn-schade -30% (Mythic), Caustic Waves-golven van 7 naar 3 op Mythic (allemaal Stage 03).

  📌 **Om dit te toetsen moest ik, zoals de opdracht vraagt, van onze eigen {SPELL:id}'s naar namen
  — niet andersom.** `RAID_BOSS_ULATEK_STEPS/TANK/HEALER/DPS` noemen negen spell-ID's
  (1300530, 1298559, 1292188, 1286860, 1301118, 1295905, 1312967, 1301510, 1300685); elk
  opgezocht op Wowhead (`wowhead.com/spell=<id>`, via Exa, `?nocache=20261006d`, **rechtstreeks
  gelezen, geen samenvatting**). Resultaat, MEASURED:
  - **1300530 = Spectral Coils.** Staat in onze tip vier keer (STEPS: "a {SPELL:1300530} soak",
    "the {SPELL:1300530} circles", "soak every {SPELL:1300530}"; HEALER: "cooldowns for
    {SPELL:1300530}"). Vandaag -20% schade (Heroic/Mythic). Onze tekst noemt geen percentage, dus
    niets om tegen te spreken — maar dit is wel de mechaniek waar onze tip het vaakst over gaat, nu
    met een bevestigd cijfer erbij. **[RAAKT ONS]**
  - **1301118 = Grasping Fangs.** STEPS: "Snap a {SPELL:1301118} chain by running away from its
    anchor" (fase 2) en "Snap {SPELL:1301118} chains in a called order" (Heroic/Mythic fase 3).
    Vandaag periodieke schade -30% (Heroic/Mythic). Bevestigt meteen dat `Modules/RaidCoachData.lua
    :125-128`'s eigen herkomst-commentaar klopt: die noemt 1301118 expliciet als "Grasping Fangs"
    via DBM, en Wowhead geeft dezelfde naam — twee onafhankelijke bronnen voor dezelfde ID, geen
    gok. **[RAAKT ONS]**
  - **1292188 = Caustic Waves** (niet "Phase 1 alleen" zoals de Wowhead-tekst zou doen vermoeden —
    onze TANK-tip gebruikt hem ook los: "Swap during {SPELL:1292188}"). STEPS: "Dodge
    {SPELL:1292188}: ... watch the tail's waves too." Vandaag: golvenaantal van 7 naar 3 op Mythic.
    Onze tekst noemt geen aantal golven, dus geen tegenspraak — wel dezelfde mechaniek die vandaag
    merkbaar milder wordt voor wie hem op Mythic al kent. **[RAAKT ONS]**
  - **1286860 = Rage of the Shackled, NIET "Venomous Heart".** Wowhead: "Ula'tek rages ... Flying
    into this rage exposes Ula'tek's Venomous Heart" — Venomous Heart is dus wat de spell blootlegt,
    niet de naam van de spell zelf. 🔴 **Correctie op deze watch's eigen geschiedenis:** de entries
    van [2026-09-02], [2026-09-03], [2026-10-02] en [2026-10-05] noemen 1286860 zelf steeds
    "Venomous Heart". Onze geshipte tekst zelf beweert dit nooit (DPS-tip zegt alleen "hit {the}
    exposed Heart", nooit de spell-ID's eigen naam) — dus geen addon-fout, puur een onnauwkeurigheid
    in mijn eigen eerdere logboek, nu rechtgezet. Geen tuning vandaag op deze ID.
  - **1295905 = Serpent's Bite, 1312967 = Volatile Purge — en dit sluit de "onbeslisbare" vraag van
    [2026-09-05] af.** Die entry kon toen niet vaststellen of "Ingested Venom"/"Serpent's Bite" een
    van de toen-geshipte soak-ID's (1300530, 1299757, 1300685) was — de tip-tekst is sindsdien
    herschreven en gebruikt nu andere ID's. STEPS zegt nu: "{SPELL:1295905} marks three players:
    split up and stand in their circles until it fades, then spread for {SPELL:1312967}." Wowhead
    1295905: "shoots fangs into several players ... players within 7 yards may leech the venom to
    remove it but become infected with Volatile Purge" — dat is "stand in hun circles" (samen
    staan om te leechen) gevolgd door "spread" (Volatile Purge raakt spelers "near the purge").
    Vandaags tuningregel noemt Serpent's Bite expliciet als een soak-mechaniek ("no longer need
    more than 3 people to soak regardless of raid size"), wat bij deze lezing past. Niet 100%
    woordelijk hetzelfde als Wowheads generieke tooltip, dus ⚠️ niet keihard bevestigd — maar wel
    een aannemelijke match, en in elk geval geen tegenspraak. **[RAAKT ONS]**, geen actie.
  - **1298559 = Gore Rattle, 1300685 = Soul Constrictor, 1301510 = Circling Prey.** Alle drie
    kloppen met hun eigen tip-zinnen (staart/tank-swap, "stops a soaker from helping with the next
    soak", "destroys the platform") — geen van deze drie kreeg vandaag een tuningregel. Ter
    kennisgeving, geen bevinding.

  **Wat vandaag WEL genoemd wordt maar NIET in onze geshipte tekst staat** (repo-breed gegrept,
  case-insensitive, Locales/ én Modules/ én docs/): Warden's Protection (0 treffers buiten een oude
  `docs/NEXT_SESSION_ARCHIVE.md`-regel), Virulent Spit (0 treffers, hele repo), Blight Vein (0
  treffers in Locales/Modules, alleen in deze watch's eigen geschiedenis en `PTR_12.1_WATCH.md`),
  Blightscale Clutch en Slithering Clutch (alleen in het dev-document `docs/PTR_S2_ENCOUNTERS.md`,
  niet geshipt), Toxic Burn (alleen in deze watch's eigen geschiedenis). 📌 **Positieve controle,
  zelfde repo-brede scope:** dezelfde zoekvorm vond zonder moeite "Spectral Coils", "Grasping
  Fangs", "Caustic Waves" én "Blightscale Shrieker" (zie hierboven) — het patroon werkt dus op deze
  schaal, de nul-treffers hierboven zijn gemeten afwezigheid. **[RAAKT ONS NIET]** voor deze zes.

  ✅ **Eén naam troffen we wél aan, met NAAM in plaats van ID:** `RAID_BOSS_ULATEK_DPS`
  (`Locales/RaidTips.lua:100`, zeven taalvarianten): "Interrupt Malice (Warden), Anguished Cry
  (Weakened Doomscale) and, in phase 3, Vicious Echoes (Blightscale Shrieker); kill the Shriekers
  fast." Vandaag: Blightscale Shrieker-HP -20% (Heroic/Mythic). Onze tip claimt geen HP-getal, dus
  geen tegenspraak — een lagere HP-pool maakt "kill the Shriekers fast" eenvoudiger, niet fout.
  MEASURED. **[RAAKT ONS]**

  ⚠️ **Niet mijn terrein, alleen ter kennisgeving:** de "week van 6 okt"-start van Orin Straylights
  extra Nebulous Voidcore (quest "Prismatic Potential" → "Umbral Blessings of the Catalyst") gaat
  volgens Blizzards eigen 12.1.5-notes vandaag in. Dit staat al als open vraag #7 in
  `docs/PATCH_12_1_5_CHECKLIST.md:66` ("telt de extra Voidcore van Orin mee in de bestaande
  bonus-roll-regel van `VaultAdvisor`, of krijgt hij een eigen regel?") en als geplande rij
  "week 6 okt" op regel 74 — niet opnieuw als eigen vondst gemeld, wel de vinger erbij dat vandaag
  de dag is waarop dat venster opengaat. `VaultAdvisor.lua:1091`'s `VOIDCORE_SLOTS_REQUIRED = 3`
  (het Great-Vault-knop-mechaniek) is een ander, apart systeem dan Orin's questketen en wordt door
  vandaags nieuws niet tegengesproken. Geen actie van mij; een mens beslist.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261006a (volledig gelezen via
  Exa) · https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261006a (volledig gelezen via Exa) ·
  https://us.forums.blizzard.com/en/wow/t/incoming-ulatek-raid-encounter-tuning-october-6/2373623
  (volledig gelezen via Exa, inclusief reacties) · negen Wowhead `spell=`-pagina's
  (1300530, 1298559, 1292188, 1286860, 1301118, 1295905, 1312967, 1301510, 1300685), elk met
  `?nocache=20261006d`, via Exa · codebase: `grep` case-insensitive over Locales/, Modules/ én
  docs/ op alle hierboven genoemde namen, plus gerichte reads van `Locales/RaidTips.lua`,
  `Modules/RaidCoachData.lua`, `Modules/VaultAdvisor.lua`, `docs/PATCH_12_1_5_CHECKLIST.md` —
  allemaal vandaag gelezen · `docs/PTR_12.0.7_DATA.md` entry [2026-10-06] en `docs/PTR_12.1_WATCH.md`
  entries [2026-10-06] als kruiscontrole (feiten niet herhaald, alleen zelf getoetst). Geen
  actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-07] 💬 **CurseForge: 🔴 één nieuw, nog onbeantwoord draadje (esMX kiest geen Spaans) —
  de twee bekende draadjes blijven beantwoord (3 draadjes, 7 berichten — was 2/6 op
  [2026-10-05]/[2026-10-06]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0
  &pageSize=20&nocache=20261007e` via Exa, volledig gelezen (JSON), `pagination.totalCount` = 7.

  - 🔴 **Nieuw — 2026-10-06 21:34 UTC, `user_uvqy5939hswhgduu`:** meldt dat de addon in het Spaans
    (Mexico) niet overschakelt naar Spaans en in Engels blijft staan. Zegt dat `GetLocale()` daar
    `"esMX"` teruggeeft, niet `"esES"`, en heeft zelf `Locales/esES.lua` lokaal gepatcht met een
    extra `or GetLocale() == "esMX"` om het werkend te krijgen — verliest die patch bij elke
    update. Geen reply van `twelveinchy`. Nog open.
  - **MrsBoojiePanda** (debug-regel bij login) en **gadrinonturalyon** (coffer-key-shards-popup /
    3D-bossmodel): beide draadjes eindigen nog steeds met een reply van `twelveinchy` —
    onveranderd beantwoord t.o.v. gisteren.

  📌 **Zelf getoetst in de code, niet alleen de speler geloofd.** `Locales/Locale.lua:33` heeft al
  een alias `esMX = "esES"`, bedoeld om `/mh lang auto` op een esMX-client naar het Spaanse pack
  te sturen, en `CHANGELOG.md:1768` (versie **1.3.2**, 2026-05-23, released) claimt die
  esMX-mapping al sinds die versie. Maar `Locales/esES.lua:17` gebruikt zijn eigen, kale
  `if GetLocale() ~= "esES" then return end` als laad-gate op het bestand zelf — op een
  esMX-client is dat waar, dus de hele pack-tabel `ns._mhLocales.esES` wordt nooit gevuld, en
  `ns:HasLocalePack("esES")` (`Locale.lua:98-99`, vereist een niet-lege tabel) valt terug op
  enUS. De alias in de taalkeuzelogica en de laad-gate in het packbestand spreken elkaar dus
  tegen — de speler heeft precies de kant gepatcht die het probleem veroorzaakt. MEASURED.
  **[RAAKT ONS]** — geen fix door mij, een mens beslist; de fix is vermoedelijk één regel
  (dezelfde alias toepassen vóór de gate-check in `esES.lua:17`, zoals `Locale.lua:110` al doet).

  Concept-antwoord: Thanks for the detailed report and the workaround, user_uvqy5939hswhgduu!
  You found a real inconsistency: the addon does have logic meant to map the esMX client locale
  to the Spanish pack, but the pack file's own loading check only recognizes esES, so on an esMX
  client it never builds the Spanish text and silently falls back to English. We'll look into
  fixing that properly so you won't need to reapply your patch after every update.
  Basis: MEASURED — `Locales/esES.lua:17` (kale `GetLocale() ~= "esES"`-gate) negeert de
  esMX→esES-alias die al in `Locales/Locale.lua:33` staat, waardoor `ns._mhLocales.esES` nooit
  gevuld wordt op een esMX-client; niet gefixed in een released versie (`CHANGELOG.md:1768`,
  v1.3.2, claimt alleen de taalkeuze-mapping, niet de pack-laad-gate).

- [2026-10-07] 🔁 **Geen nieuwe hotfix-sectie sinds [2026-10-06] (nog steeds "October 6, 2026" als
  bovenste sectie) — geen nieuwe Delves/Professions/Quests/Items-inhoud, niets nieuws om tegen de
  repo te toetsen.** `news.blizzard.com`'s doorlopende hotfix-artikel **volledig zelf gelezen** via
  Exa `web_fetch_exa` met `?nocache=20261007e`: bovenste sectie is nog steeds **"October 6, 2026"**
  met dezelfde drie categorieën als gisteren al verwerkt — Classes (pure klassentuning, buiten mijn
  lane), Dungeons and Raids (de Ula'tek-encountertuning die ik op [2026-10-06] al regel-voor-regel
  tegen `RAID_BOSS_ULATEK_*` getoetst heb, byte-voor-byte dezelfde cijfers, geen nieuwe toetsing
  nodig) en Player versus PvP (een brede PvP-talent-pass, buiten mijn lane). **Delves, Professions
  en Quests: leeg** in deze sectie (Blizzard laat lege categorieën gewoon weg, zelfde patroon als
  eerdere dagen) — niets om te vergelijken.

  Dit convergeert met de API-, PTR- en data-wachter van vandaag, die onafhankelijk dezelfde
  "October 6"-sectie als nieuwste zagen (niet overgenomen als feit, zelf opnieuw gelezen en
  hierboven uit de eigen fetch geciteerd). De data-wachter ving vandaag ook terecht een eigen
  cache/zoek-valkuil (twee "nieuwe" zoekresultaten die uit oudere secties van dezelfde rollende
  pagina kwamen, 23 sep en 1 sep) — dat is zijn fact-check op zijn eigen methode, niet hier als
  eigen vondst herhaald.

  Vandaag is woensdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261007e (volledig gelezen via
  Exa) · https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261007e (volledig gelezen via Exa) · codebase: gerichte reads van
  `Locales/esES.lua`, `Locales/Locale.lua`, `CHANGELOG.md`, plus `grep` case-insensitive op
  "esMX"/"esES" over de hele repo — allemaal vandaag gelezen · `docs/API_WATCH.md` entry
  [2026-10-07], `docs/PTR_12.1_WATCH.md` entries [2026-10-07] en `docs/PTR_12.0.7_DATA.md` entry
  [2026-10-07] als kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met
  geshipte MH-tekst). Geen actiepunt dat ík kan oppakken buiten het melden van de esMX-bug — ik
  rapporteer, een mens beslist.

---

- [2026-10-08] 💬 **CurseForge: geen open reacties (3 draadjes gelezen) — het esMX-draadje van
  gisteren is beantwoord.** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261008f` (en `&nocache=20261008g` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8** (was 7 op [2026-10-07]); die ene
  nieuwe regel is geen nieuw draadje maar Robs eigen reply.

  - Het esMX-draadje (`user_uvqy5939hswhgduu`, gemeld als 🔴 open op [2026-10-07]) heeft nu een
    reply van `twelveinchy` (datePosted 1791351710373, ≈ 6/7 okt 2026): *"your fix was exactly
    right! The Spanish translation only loaded for 'esES', so Latin American clients ('esMX')
    stayed in English. It is fixed for the next update..."* — bevestigt de eigen diagnose van
    [2026-10-07] woordelijk. Niet meer open.
  - **MrsBoojiePanda** (debug-regel bij login) en **gadrinonturalyon** (coffer-key-shards-popup /
    3D-bossmodel): nog steeds onveranderd beantwoord, nieuwste bericht in beide draadjes blijft
    van `twelveinchy`.

  Geen nieuwe draadjes sinds gisteren. MEASURED. **[RAAKT ONS NIET]** als actiepunt vandaag — de
  esMX-fix zelf staat nog open in de code (`Locales/esES.lua:17`), maar dat is al gemeld op
  [2026-10-07] en een mens beslist wanneer dat wordt opgepakt.

- [2026-10-08] 🔁 **Geen nieuwe hotfix-sectie sinds [2026-10-06] — Delves/Professions/Quests/
  Items blijven leeg in de nieuwste sectie, niets om tegen de repo te toetsen.**
  `news.blizzard.com`'s doorlopende hotfix-artikel **volledig zelf gelezen** via Exa
  `web_fetch_exa` met `?nocache=20261008f` en, voor de hele pagina in één keer (groter
  uittreksel dan de eerste fetch), `?nocache=20261008h`: de bovenste sectie is nog steeds
  **"October 6, 2026"**, met uitsluitend **Classes** (klassen-/PvP-tuning, buiten mijn lane),
  **Dungeons and Raids** (de Ula'tek-encountertuning die ik op [2026-10-06] al regel-voor-regel
  tegen `RAID_BOSS_ULATEK_*`/`Locales/RaidTips.lua` getoetst heb, inclusief negen losse
  Wowhead-spell-ID-opzoekingen — vandaag byte-voor-byte dezelfde cijfers, geen nieuwe toetsing
  nodig) en een brede **Player versus PvP**-talentpas (buiten mijn lane). **Delves, Professions,
  Quests en Items: leeg** in de "October 6"-sectie (Blizzard laat lege categorieën gewoon weg,
  zelfde patroon als eerdere dagen) — niets om te vergelijken. De oudere secties die bij deze
  volledige-pagina-fetch zichtbaar werden (1 okt: Feral Druid/Survival Hunter-classtuning +
  Ula'tek Venomous-Heart-melee-fix; 29 sep: Mother's Wrath-fix; 24 sep: Shadow Enclave
  Oddball-"Ingredient"-teleport) staan al eerder in deze log verwerkt (de Shadow-Enclave-fix
  sinds [2026-09-25], regels 1251-1291) en zijn vandaag alleen herbevestigd als nog steeds
  onveranderd, niet opnieuw als vondst geteld.

  Dit convergeert met de API-, PTR- en data-wachter van vandaag (`docs/API_WATCH.md`
  entry [2026-10-08], `docs/PTR_12.1_WATCH.md` entries [2026-10-08], `docs/PTR_12.0.7_DATA.md`
  entry [2026-10-08]), die onafhankelijk dezelfde "October 6"-sectie als nieuwste zagen — niet
  overgenomen als feit, zelf opnieuw gelezen en hierboven uit de eigen fetch geciteerd. De
  data-wachter noemt vandaag ook een nieuwe NPC "Wah'du" bij de Labyrinths (Myth 1/6-gear via
  3× Mythical Soul Fragment) — dat is 12.1.5-PTR-materiaal dat pas op 13/14 okt live gaat, dus
  `docs/PTR_12.1_WATCH.md`'s terrein, niet het mijne; niet als eigen vondst herhaald.

  Vandaag is donderdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261008f en
  ?nocache=20261008h (beide volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261008f/g (volledig gelezen via Exa) · `docs/API_WATCH.md` entry [2026-10-08],
  `docs/PTR_12.1_WATCH.md` entries [2026-10-08] en `docs/PTR_12.0.7_DATA.md` entry [2026-10-08]
  als kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte
  MH-tekst). **[RAAKT ONS NIET]** — geen van de gevonden hotfixes (of het ontbreken van nieuwe)
  spreekt een geshipte claim tegen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens
  beslist.

---

- [2026-10-09] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-08]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261009a` (en `&nocache=20261009b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8**, zelfde als gisteren. Alle drie de
  draadjes (esMX-locale, MrsBoojiePanda's debug-regel, gadrinonturalyon's coffer-key/3D-model-
  verzoek) hebben als nieuwste bericht nog steeds een reply van `twelveinchy`; geen nieuwe
  reacties sinds [2026-10-08]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt vandaag.

- [2026-10-09] 🔁 **Vierde dag op "October 6, 2026" als nieuwste hotfix-sectie — zelf opnieuw
  gelezen, niets nieuws in mijn lane.** `news.blizzard.com/en-us/article/24296142` **volledig
  gelezen** via Exa `web_fetch_exa`, twee onafhankelijke fetches (`?nocache=20261009a` en
  `?nocache=20261009c`, de laatste met een groter uittreksel dat ook de oudere secties
  "October 1", "September 29", "September 24", "September 23" en het begin van "September 22"
  teruggaf). Een `web_search_exa` naar "World of Warcraft hotfixes October 2026" bevestigt
  hetzelfde via drie onafhankelijke bronnen (de gewone en de en-gb `news.blizzard.com`-pagina,
  Wowhead's Blue Tracker, `worldofwarcraft.blizzard.com/en-us/news`): overal is **"October 6,
  2026"** nog de nieuwste sectie, geen nieuw artikel erna. De Oct 6-sectie bevat alleen
  **Classes** (klassen-/PvP-tuning, buiten mijn lane) en **Dungeons and Raids** (dezelfde
  Ula'tek-encountertuning als op [2026-10-06] al regel-voor-regel tegen `RAID_BOSS_ULATEK_*`/
  `Locales/RaidTips.lua` getoetst — vandaag niet opnieuw getoetst, want geen nieuwe regel erin
  t.o.v. die datum). **Delves, Professions, Quests en Items: leeg** in de "October 6"-sectie —
  niets om tegen de repo te vergelijken. De oudere secties die bij de grote fetch zichtbaar
  werden, staan al eerder in deze log verwerkt (Oct 1: Venomous Heart-melee-fix, Sep 29:
  Mother's Wrath, Sep 24: Shadow Enclave Oddball-"Ingredient"-teleport, Sep 23: de Valeera-
  faction-change-delvebug) en zijn vandaag alleen herbevestigd als nog steeds onveranderd, niet
  opnieuw als vondst geteld. Positieve controle: de tekst van de Oct 6-sectie komt letterlijk
  overeen tussen de twee onafhankelijke Exa-fetches en de drie losse bronnen uit de zoekopdracht
  — geen cache-mismatch zoals op 3 sep.

  Dit convergeert met de API-, PTR- en data-wachter van vandaag (`docs/API_WATCH.md` entry
  [2026-10-09], `docs/PTR_12.1_WATCH.md` entry [2026-10-09] en `docs/PTR_12.0.7_DATA.md` entry
  [2026-10-09]), die onafhankelijk dezelfde "October 6"-sectie als nieuwste zagen — niet
  overgenomen als feit, zelf opnieuw gelezen en hierboven uit de eigen fetches geciteerd.

  Vandaag is vrijdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261009a en ?nocache=20261009c
  (beide volledig gelezen via Exa) · web-zoekopdracht naar "World of Warcraft hotfixes October
  2026" (vier onafhankelijke treffers, allemaal "October 6" als nieuwste) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261009a/b (volledig gelezen via Exa) · `docs/API_WATCH.md` entry [2026-10-09],
  `docs/PTR_12.1_WATCH.md` entry [2026-10-09] en `docs/PTR_12.0.7_DATA.md` entry [2026-10-09]
  als kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte
  MH-tekst). **[RAAKT ONS NIET]** — geen van de gevonden hotfixes (of het ontbreken van nieuwe)
  spreekt een geshipte claim tegen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens
  beslist.

---

- [2026-10-10] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-09]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261010a` (en `&nocache=20261010b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8**, zelfde als op [2026-10-08] en
  [2026-10-09]. Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`, MrsBoojiePanda's
  debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog
  steeds een reply van `twelveinchy`; geen nieuwe reacties sinds [2026-10-09]. MEASURED.
  **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf (`Locales/esES.lua:17`)
  staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat wordt opgepakt.

- [2026-10-10] 🔁 **Vijfde dag op "October 6, 2026" als nieuwste hotfix-sectie — zelf opnieuw
  gelezen, niets nieuws in mijn lane.** `news.blizzard.com/en-us/article/24296142` **volledig
  gelezen** via Exa `web_fetch_exa`, twee onafhankelijke fetches (`?nocache=20261010a` en
  `?nocache=20261010c`, de laatste met een groot uittreksel dat ook de oudere secties "October 1",
  "September 29", "September 24", "September 23" en het begin van "September 22" teruggaf). Beide
  fetches geven **"Hotfixes: October 6, 2026"** als titel/bovenste sectie, met `published:
  2026-10-06` — geen nieuwer artikel, byte-voor-byte dezelfde tekst als de twee onafhankelijke
  fetches van [2026-10-09]. Geen cache-val: de titel zelf draagt de datum, en die is niet ouder
  dan wat gisteren al gelogd stond.

  De "October 6"-sectie bevat uitsluitend **Classes** (klassen-/PvP-tuning — Death Knight Unholy,
  Demon Hunter Devourer, Monk Brewmaster/Mistweaver, Rogue Subtlety, Shaman Enhancement — buiten
  mijn lane), **Dungeons and Raids** (Venomous Abyss → Ula'tek: Spectral Coils -20%, Toxic Burn
  -30% Mythic, Caustic Waves-golven 7→3 Mythic, Warden's Protection -80%, Grasping Fangs -30%,
  Blight Vein-duur 6→4s, Blightscale Shrieker/Clutch/Slithering Clutch -20% HP, Circling Prey
  -30%, Serpent's Bite-drain-rate "max 3 man soak, ongeacht raidgrootte") en een brede **Player
  versus PvP**-talentpas (tank Focused Assault, DK/DH/Druid/Evoker/Hunter/Mage/Monk/Paladin/
  Priest/Rogue/Shaman/Warlock/Warrior PvP-talenten — buiten mijn lane). Dit zijn precies dezelfde
  Ula'tek-cijfers die ik op [2026-10-06] al regel-voor-regel tegen `RAID_BOSS_ULATEK_STEPS`/
  `Locales/RaidTips.lua` getoetst heb (inclusief de losse Wowhead-spell-ID-opzoekingen) — vandaag
  niet opnieuw getoetst, want geen nieuwe regel erin t.o.v. die datum en geen van de huidige
  nummers is sindsdien veranderd. **Delves, Professions, Quests en Items: leeg** in de
  "October 6"-sectie (Blizzard laat lege categorieën gewoon weg) — niets om tegen de repo te
  vergelijken. De oudere secties die bij de grote fetch zichtbaar werden (1 okt: Venomous Heart-
  melee-fix; 29 sep: Mother's Wrath; 24 sep: Shadow Enclave Oddball-"Ingredient"-teleport; 23 sep:
  Valeera-faction-change-delvebug) staan al eerder in deze log verwerkt en zijn vandaag alleen
  herbevestigd als nog steeds onveranderd, niet opnieuw als vondst geteld.

  Dit convergeert met de API-, PTR- en data-wachter van vandaag (`docs/API_WATCH.md` entry
  [2026-10-10], `docs/PTR_12.1_WATCH.md` entry [2026-10-10] en `docs/PTR_12.0.7_DATA.md` entry
  [2026-10-10]), die onafhankelijk dezelfde "October 6"-sectie als nieuwste zagen — niet
  overgenomen als feit, zelf opnieuw gelezen en hierboven uit de eigen fetches geciteerd.

  Vandaag is zaterdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261010a en ?nocache=20261010c
  (beide volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261010a/b (volledig gelezen via Exa) · `docs/API_WATCH.md` entry [2026-10-10],
  `docs/PTR_12.1_WATCH.md` entry [2026-10-10] en `docs/PTR_12.0.7_DATA.md` entry [2026-10-10]
  als kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte
  MH-tekst). **[RAAKT ONS NIET]** — geen van de gevonden hotfixes (of het ontbreken van nieuwe)
  spreekt een geshipte claim tegen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens
  beslist.

---

- [2026-10-11] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-10]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261011a` (en `&nocache=20261011b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8**, zelfde als op [2026-10-08] t/m
  [2026-10-10]. Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`, MrsBoojiePanda's
  debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog
  steeds een reply van `twelveinchy`; geen nieuwe reacties sinds [2026-10-10]. MEASURED.
  **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf (`Locales/esES.lua:17`)
  staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat wordt opgepakt.

- [2026-10-11] 🔁 **Zesde dag op "October 6, 2026" als nieuwste hotfix-sectie — zelf opnieuw
  gelezen, niets nieuws in mijn lane.** `news.blizzard.com/en-us/article/24296142` **volledig
  gelezen** via Exa `web_fetch_exa` (`?nocache=20261011a`), met `published: 2026-10-06` — niet
  ouder dan wat gisteren al gelogd stond, dus geen cache-val. Onafhankelijk bevestigd met
  `web_search_exa` naar "World of Warcraft hotfixes October 2026 Blizzard": zes treffers
  (news.blizzard.com, de en-gb-spiegel, Wowhead Blue Tracker, patchbot.io, nerfradar.com),
  stuk voor stuk "October 6, 2026" als nieuwste, niets ouder en niets nieuwer. De sectie bevat
  uitsluitend **Classes** (Death Knight Unholy, Demon Hunter Devourer, Monk Brewmaster/
  Mistweaver, Rogue Subtlety, Shaman Enhancement — buiten mijn lane) en **Dungeons and Raids**
  (Venomous Abyss → Ula'tek: Spectral Coils -20%, Toxic Burn -30% Mythic, Caustic Waves-golven
  7→3 Mythic, Warden's Protection -80%, Grasping Fangs -30%, Blight Vein-duur 6→4s, Blightscale
  Shrieker/Clutch/Slithering Clutch -20% HP, Circling Prey -30%, Serpent's Bite-soak "max 3 man
  ongeacht raidgrootte") en een brede **Player versus PvP**-talentpas (tank Focused Assault,
  diverse klassen — buiten mijn lane) — byte-voor-byte dezelfde cijfers als op [2026-10-06] al
  regel-voor-regel tegen `RAID_BOSS_ULATEK_STEPS`/`Locales/RaidTips.lua` getoetst, vandaag niet
  opnieuw getoetst want geen nieuwe regel erin. **Delves, Professions, Quests en Items: leeg**
  in de "October 6"-sectie (Blizzard laat lege categorieën gewoon weg) — niets om tegen de repo
  te vergelijken.

  Dit convergeert met de API-, PTR- en data-wachter van vandaag (`docs/API_WATCH.md` entry
  [2026-10-11], `docs/PTR_12.1_WATCH.md` entries [2026-10-11] en `docs/PTR_12.0.7_DATA.md` entry
  [2026-10-11]), die onafhankelijk dezelfde "October 6"-sectie als nieuwste zagen en het nieuwe
  dat zij vonden — PTR-build 70077 nog steeds ongewijzigd, en 12.1.5-materiaal (Orin Straylight/
  Ascendant Venomstones, Labyrinth of Kindo'jan, Renown Catch-Up Vendor) dat pas op 13 okt live
  gaat — als hún lane beoordelen, niet de mijne; niet overgenomen als eigen vondst.

  Vandaag is zondag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261011a (volledig gelezen via
  Exa) · web-zoekopdracht naar "World of Warcraft hotfixes October 2026 Blizzard" (zes
  onafhankelijke treffers, allemaal "October 6" als nieuwste) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261011a/b (volledig gelezen via Exa) · `docs/API_WATCH.md` entry [2026-10-11],
  `docs/PTR_12.1_WATCH.md` entries [2026-10-11] en `docs/PTR_12.0.7_DATA.md` entry [2026-10-11]
  als kruiscontrole (feiten niet herhaald, alleen zelf getoetst op tegenspraak met geshipte
  MH-tekst). **[RAAKT ONS NIET]** — geen van de gevonden hotfixes (of het ontbreken van nieuwe)
  spreekt een geshipte claim tegen. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens
  beslist.

- [2026-10-12] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-11]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261012a` (en `&nocache=20261012b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8**, zelfde als op [2026-10-08] t/m
  [2026-10-11]. Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`, MrsBoojiePanda's
  debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog
  steeds een reply van `twelveinchy`; geen nieuwe reacties sinds [2026-10-11]. MEASURED.
  **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf (`Locales/esES.lua:17`)
  staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat wordt opgepakt.

- [2026-10-12] 🟡 **Zevende dag op "October 6, 2026" als nieuwste hotfix-sectie, niets nieuws in
  Delves/Professions/Quests/Items — maar de wekelijkse consumables-check (vandaag maandag) vond
  een paar afwijkingen om aan Rob te melden; de kaarten-check niet.**

  `news.blizzard.com/en-us/article/24296142?nocache=20261012c` **volledig zelf gelezen** via Exa
  `web_fetch_exa`: nieuwste sectie blijft **"October 6, 2026"** (de pagina's eigen `Published:
  2026-10-06` — niet ouder dan wat gisteren al gelogd stond, dus geen cache-val). Inhoud
  byte-voor-byte dezelfde **Classes**-tuning (DK Unholy, DH Devourer, Monk Brewmaster/Mistweaver,
  Rogue Subtlety, Shaman Enhancement — buiten mijn lane) en **Dungeons and Raids** (Venomous Abyss
  → Ula'tek: Spectral Coils -20%, Toxic Burn -30% Mythic, Caustic Waves-golven 7→3 Mythic,
  Warden's Protection -80%, Grasping Fangs -30%, Blight Vein 6→4s, Blightscale Shrieker/Clutch/
  Slithering Clutch -20% HP, Circling Prey -30%, Serpent's Bite max 3-man soak) als al
  regel-voor-regel getoetst tegen `Locales/RaidTips.lua` op [2026-10-06] t/m [2026-10-11] —
  vandaag niet opnieuw getoetst, er staat geen nieuwe regel in. Een brede **Player versus
  PvP**-talentpas (buiten mijn lane). **Delves, Professions, Quests en Items: leeg** in de
  "October 6"-sectie — niets om tegen de repo te vergelijken. Dit convergeert met
  `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` en `docs/PTR_12.0.7_DATA.md` van vandaag, die
  dezelfde sectie als nieuwste zagen; 12.1.5 gaat morgen (13 okt NA/14 okt EU) live en is tot dan
  PTR-terrein, niet het mijne.

  🃏 **Kaarten:** wekelijkse frisheidscheck (gedelegeerd aan een onderzoeksagent met Exa-toegang,
  zelfde methode als eerdere weken). GEMETEN: van de 40 specs zijn de 12 zónder
  `-- rechecked 3 Oct 2026`-code-comment gecontroleerd (oudste eigen datum, dus logische
  prioriteit) — Frost Mage (64), Fury Warrior (72), Feral Druid (103), Guardian Druid (104),
  Survival Hunter (255), Assassination/Outlaw/Subtlety Rogue (259/260/261), Restoration Shaman
  (264), Demonology Warlock (266), Devastation Evoker (1467), Augmentation Evoker (1473): bij
  alle 12 staat de "last updated" van elke genoemde gids (Icy Veins/Method/Wowhead) nog exact op
  de datum die al in `source` staat, geen gids is nu nieuwer — geen kaart hoeft aangepast.
  **Niet gecontroleerd** (28 van de 40, vertrouwt op de interne `-- rechecked 3 Oct 2026
  (mh-research)`-code-comment, niet vandaag zelf opnieuw bij de bron gemeten — dat is AFGELEID,
  geen eigen meting van vandaag): Retribution Paladin (70), Protection Paladin (66), Arcane Mage
  (62), Elemental Shaman (262), Fire Mage (63), Holy Paladin (65), Arms Warrior (71), Protection
  Warrior (73), Balance Druid (102), Restoration Druid (105), Blood/Frost/Unholy DK
  (250/251/252), Beast Mastery/Marksmanship Hunter (253/254), Discipline/Holy/Shadow Priest
  (256/257/258), Enhancement Shaman (263), Affliction/Destruction Warlock (265/267), Brewmaster/
  Windwalker/Mistweaver Monk (268/269/270), Havoc/Vengeance DH (577/581), Preservation Evoker
  (1468), Devourer DH (1480). Hotfixes: de "October 6"-sectie is pure tuning/PvP, geen
  knoppenvolgorde-wijziging. 12.1.5's officiële classnotes (Wowhead, al bekend van 1 okt)
  bevatten wél twee echte rotatie-wijzigingen — Devourer's Collapsing Star (geen cooldown-reset
  meer bij cancel) en MM Hunter's Unload-verwijdering (nieuw talent Blood Fletching) — maar beide
  staan al vooraf aangekondigd in de kaart-comments zelf (kaart 1480: "Violent Transformation
  reset The Hunt niet meer"; kaart 254: "12.1.5 removes Unload"), dus geen nieuwe vondst, wel een
  bevestiging dat de bestaande anticipatie klopt met de officiële notes.

  🧪 **Consumables:** `tools/check_consumables.py` draaide, maar liep voor alle 39 specs tegen
  `Tunnel connection failed: 403 Forbidden` op de egress-proxy richting icy-veins.com (geen
  script-resultaat dus) — uitgeweken naar Exa (dezelfde `icyVeinsUrl`'s uit
  `data/vault_stat_catalog.json`, `-stat-priority` → `-gems-enchants-consumables`,
  `?nocache=20261012`). GEMETEN, alle 39 specs uit de catalogus gelezen; **niet te checken**:
  Devourer DH heeft geen `sourcePages` in `data/consumables_wowhead.json` om tegen te vergelijken
  — dat is "niet gecontroleerd", niet "klopt nog". Drie duidelijke afwijkingen (pagina's eerste
  vermelding vs onze `best`-pick, GEMETEN in `data/consumables_wowhead.json`):
  - Death Knight Unholy flask: pagina "Use Flask of the Shattered Sun as your go-to choice", wij
    zeggen **Flask of the Magisters** (Shattered Sun staat bij ons als eerste alternate). ⚠️
    **Dit is geen nieuwe vondst** — exact dezelfde afwijking stond al op [2026-10-05], en
    `ns.ConsumablesWowheadMeta.patchedSince` (`Modules/ConsumablesWowheadData.lua:14`) heeft wel
    een `2026-10-05`-regel over 15 omgewisselde flask/potion-picks, maar DK Unholy's flask is
    kennelijk niet een van de 15 — zeven dagen later nog onveranderd.
  - Paladin Protection flask: pagina "Use Flask of the Shattered Sun as a general-use flask in
    all content types", wij zeggen **Flask of the Blood Knights** (Shattered Sun staat bij ons
    als eerste alternate). Nieuw t.o.v. [2026-10-05] (daar stond Paladin Holy met dezelfde
    afwijking, niet Protection).
  - Rogue Outlaw combat potion: pagina "Potion of Recklessness is your best option", wij zeggen
    **Light's Potential** (Recklessness staat bij Outlaw niet eens als alternate). Nieuw t.o.v.
    [2026-10-05] (daar stond Subtlety met een vergelijkbare afwijking, niet Outlaw).
  Lagere zekerheid, niet als afwijking geteld (de pagina's zelf behandelen deze als sim-
  afhankelijk/gelijkwaardig, geen harde top-pick): Evoker Devastation flask, Rogue Subtlety
  flask, Warlock Affliction/Destruction potion, Warrior Fury flask — INFERRED, geen harde
  tegenspraak. **Nieuw gesignaleerd:** Preservation Evoker, Holy Paladin, Discipline Priest en
  Mistweaver Monk noemen bij Icy Veins nu een losse mana-potion-categorie ("Potion of Devoured
  Dreams", "Lightfused Mana Potion") — **0 treffers** voor beide namen in
  `data/consumables_wowhead.json` (GEMETEN via grep), dus een categorie die we helemaal niet
  dekken, geen vervanging van een bestaande pick. Food niet gerapporteerd (Hearty-ruis genegeerd,
  zoals de regel voorschrijft). Hotfixes 5-12 okt gecheckt (news.blizzard.com 1 + 6 okt,
  Wowhead/Icy Veins/Nerf Radar): alleen class-tuning en wat trinket-healingfixes, niets aan
  flask/potion/food/wapenolie/augment-rune. **[RAAKT ONS]** voor de drie flask/potion-afwijkingen
  en de ontbrekende mana-potion-categorie — geen van deze vier is door mij vast te stellen als
  "fout", alleen als afwijking tussen twee bronnen; een mens (Rob/Cisca) beslist of
  `data/consumables_wowhead.json` wordt aangepast. Niet aangepast: dit is rapportage, geen fix.

---

- [2026-10-13] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-12]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261013y` (en `&nocache=20261013z` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). `pagination.totalCount` = **8**, zelfde als op [2026-10-08] t/m
  [2026-10-12]. Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`, MrsBoojiePanda's
  debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog
  steeds een reply van `twelveinchy`; geen nieuwe reacties sinds [2026-10-12]. MEASURED.
  **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf (`Locales/esES.lua:17`)
  staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat wordt opgepakt.

- [2026-10-13] 🔒 **Launchdag 12.1.5 (NA) — geen nieuwe hotfix-sectie, en de enige kanttekening die
  vandaag mijn lane raakt (de data-wachters Cinderweaver/Living-Bomb-dispelregel) blijkt geen
  tegenspraak: Ruby Life Pools heeft überhaupt geen geshipte tip-tekst.**

  `news.blizzard.com/en-us/article/24296142?nocache=20261013z` (via Exa `web_fetch_exa`)
  **volledig gelezen**: nieuwste sectie blijft **"October 6, 2026"** (`Published: 2026-10-06` —
  niet ouder dan wat gisteren al gelogd stond, dus geen cache-val), byte-voor-byte dezelfde
  **Classes**- (DK Unholy, Devourer DH, Monk Brewmaster/Mistweaver, Rogue Subtlety, Shaman
  Enhancement) en **Dungeons and Raids**-inhoud (Venomous Abyss → Ula'tek: Spectral Coils -20%,
  Toxic Burn -30% Mythic, Caustic Waves-golven 7→3 Mythic, Warden's Protection -80%, Grasping
  Fangs -30%, Blight Vein 6→4s, Blightscale Shrieker/Clutch -20% HP, Circling Prey -30%,
  Serpent's Bite max 3-man soak) en PvP-talentpas als al regel-voor-regel getoetst op [2026-10-06]
  t/m [2026-10-12] — vandaag niet opnieuw getoetst, geen nieuwe regel erin. **Delves, Professions,
  Quests en Items: nog steeds leeg** in deze sectie — niets om tegen de repo te vergelijken. Dit
  convergeert met `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` en `docs/PTR_12.0.7_DATA.md` van
  vandaag, die onafhankelijk dezelfde sectie als nieuwste zagen.

  🔍 **Eigen lane-check op de kanttekening van de data-wachter** (`docs/PTR_12.0.7_DATA.md`, entry
  [2026-10-13]): die noemde een losse forumpost ("Dungeon and Raid Tuning – October 13/14 ",
  Linxy 12 okt) met één dispel-mechaniekregel die geen percentage is — letterlijk *"Primalist
  Cinderweaver's Living Bomb debuff can now be dispelled and the explosion damage will not occur
  when dispelled"* (Ruby Life Pools) — en meldde terecht dat een dispel-wijziging eerder mijn
  terrein is dan het zijne, met als eerste check een grep op twee bestanden
  (`Modules/DungeonTipsData.lua`, `Modules/DpsToolkit.lua`: 0 treffers).

  Zelf breder gecontroleerd, zoals de opdracht van deze watch voorschrijft (hele boom, niet een
  bestandenlijst): "Cinderweaver" komt **nergens** in de addon-code voor (0 treffers repo-breed
  buiten de drie watch-logs zelf die het vandaag citeren). "Living Bomb" komt wél voor, maar
  uitsluitend als de Fire Mage-spreuk (44457/44461, `Modules/KeybindRoles_Mage.lua`,
  `Modules/DpsToolkit.lua`, al sinds 5/10 okt gemarkeerd als niet-castbaar in 12.1) — geen enkele
  treffer is de Ruby-Life-Pools-mechaniek. En de sterkste controle: `Modules/DungeonTipsData.lua:
  343-345` registreert Ruby Life Pools' drie bosses (melidrussa/kokia/kyrakka) pas als hun
  `DGN_TIP_RL_<NAAM>_STEPS`-tekst in `enUS.lua` bestaat (commentaar erboven, regel 328-331: "Block
  4 van de tip-audit... GEMETEN op 14 sep: geen enkele entry voor Kings' Rest, Temple of
  Sethraliss of Ruby Life Pools"). `grep "DGN_TIP_RL_" Locales/enUS.lua` geeft **0 treffers** —
  dus geen van de drie Ruby-Life-Pools-bosses heeft ooit geshipte tip-tekst gekregen. Een
  dispel-mechaniekwijziging op een boss zonder enige geshipte tip kan niets tegenspreken.
  MEASURED. **[RAAKT ONS NIET]** — bevestigt de conclusie van de data-wachter, nu op de volledige
  boom getoetst in plaats van twee bestanden.

  Vandaag is dinsdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261013z (volledig gelezen via
  Exa) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` entries [2026-10-13] en
  `docs/PTR_12.0.7_DATA.md` entry [2026-10-13] als kruiscontrole/aanleiding (feiten niet herhaald,
  de Cinderweaver-kanttekening zelf getoetst) · codebase: `grep` case-insensitive repo-breed op
  "Cinderweaver"/"Living Bomb"/"Ruby Life Pools"/"DGN_TIP_RL_", plus gerichte reads van
  `Modules/DungeonTipsData.lua`, `Modules/DungeonRosterData.lua`, `Locales/enUS.lua` — allemaal
  vandaag gelezen. **[RAAKT ONS NIET]** — geen van de gevonden hotfixes (of het ontbreken van
  nieuwe) spreekt een geshipte claim tegen. Geen actiepunt dat ík kan oppakken — ik rapporteer,
  een mens beslist.

---

- [2026-10-14] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-13]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261014a` (en `&nocache=20261014b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`,
  MrsBoojiePanda's debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als
  nieuwste bericht nog steeds een reply van `twelveinchy`; geen nieuwe reacties sinds
  [2026-10-13]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf
  (`Locales/esES.lua:17`) staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat
  wordt opgepakt.

- [2026-10-14] ⚠️ **Nieuwe sectie "October 13, 2026" (eerste sinds 6 okt) — pure numerieke
  boss-tuning op bijna elke dungeon/raid die we tippen, geen enkele tegenspraak; één vondst die
  een al openstaande testvraag direct raakt.** `news.blizzard.com/en-us/article/24296142
  ?nocache=20261014a` (via Exa `web_fetch_exa`) **volledig gelezen**: sectie "October 13, 2026"
  staat nu bovenaan (`Published` niet expliciet in de kop, maar nieuwer dan de "October 6"-sectie
  die sinds [2026-10-06] de nieuwste was — geen cache-val, nieuwe content). Dit convergeert met
  wat `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` en `docs/PTR_12.0.7_DATA.md` van vandaag
  onafhankelijk als nieuwste sectie zagen. **Classes: leeg** in de 13-okt-sectie — niets te
  vergelijken (buiten mijn lane toch). **Dungeons and Raids: volledig gelezen**, uitsluitend
  gezondheid%/schade%/straal/aantal-tuning op Altar of Fangs, Murder Row, Ruby Life Pools, Temple
  of Sethraliss, The Blinding Vale, The Venomous Abyss (Sszorak, The Coiled Altar) en Voidscar
  Arena — geen enkele nieuwe mechaniek-naam. **Delves, Professions, Quests, Items: leeg.**

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -rn
  "Guillotine is 1283485"` vindt de eigen ID-mapping in `Modules/RaidCoachData.lua:180`;
  `grep -rn "1289900"` vindt Dreadmarch terug in `Locales/RaidTips.lua:85` (zeven talen) — de
  methode (tip-tekst via spell-ID terugleiden naar de hotfix-naam) werkt dus op deze schaal.

  **Altar of Fangs** (Rav'i, The Writhing Coil, Zul'jan — eigen roster
  `Modules/DungeonRosterData.lua:220-236`, dus hierdoor gaat deze dungeon vandaag voor het eerst
  live sinds 12.1.5 gisteren; getagd `season = 2`): de genoemde namen Primal Serpent, Ravenous
  Descendant, Twinfang Harrower, Ritual Chieftain, Rattling Writhe, High Evolutionist, Bloodletter,
  Ascendant Serpent en Living Venom zijn (INFERRED, niet met een ID bevestigd) de vijf/meer
  slangen waarin The Writhing Coil opsplitst — `DGN_TIP_AF_COIL_QUICK`/`_DPS`
  (`Locales/DungeonTips.lua:469-475`) noemt zelf al "5 snakes" generiek, zonder een van deze namen
  of een schade-/gezondheidspercentage. Zul'jan's "Axegrinder periodic damage reduced by 15%" kan
  ik niet aan één `{SPELL:id}` in `DGN_TIP_AF_ZULJAN_STEPS` (`Locales/DungeonTips.lua:476`) hangen
  — die tekst noemt vier andere ID's (1300876, 1301413, 1301111, 1301231) zonder zelf een naam of
  percentage. Rav'i's eigen fix ("Carrion Burst periodic damage reduced by 10%" — let op,
  Carrion Burst is hier géén apart item, Rav'i is de boss zelf) raakt generiek beschreven mechanics
  in `DGN_TIP_AF_RAVI_STEPS` zonder percentage. MEASURED op alle vier: geen percentage/aantal in
  onze tekst om tegen te spreken. **[RAAKT ONS NIET]**

  **Murder Row — Zaen Bladesorrow, Fire Bomb -33%:** `DGN_TIP_MR_ZAEN_QUICK`
  (`Locales/DungeonTips.lua:114`) noemt de bom alleen als "Bomb: Got the bomb? Carry it away..."
  zonder schadewaarde. MEASURED. **[RAAKT ONS NIET]**

  **Ruby Life Pools — Primalist Cinderweaver, Living Bomb nu dispelbaar:** zelfde mechaniek als
  gisteren al getoetst (toen nog een forumpost, nu de officiële hotfix-tekst, woordelijk gelijk).
  Conclusie ongewijzigd: geen van de drie Ruby-Life-Pools-bosses heeft ooit geshipte tip-tekst
  gekregen (`grep "DGN_TIP_RL_" Locales/enUS.lua` → 0 treffers, al op [2026-10-13] gemeten).
  **[RAAKT ONS NIET]** — overige Ruby Life Pools-tuning (Earthbound Guardian, Defier Draghar,
  Storm Warrior, High Channeler Ryvati, Melidrussa Chillworn, Kokia Blazehoof) hoeft daarom niet
  los getoetst: zonder tip-tekst is er niets om tegen te spreken. **[RAAKT ONS NIET]**

  **Temple of Sethraliss (Static Anomaly) en The Blinding Vale (Sporeblight Belcher, Radiant
  Spellsower, Lightwarden Ruia, Ziekket):** geen van deze zes naam-treffers repo-breed (`grep -i`
  op elke naam, 0 treffers buiten de hotfix-tekst zelf) — geen geshipte tip om tegen te spreken.
  MEASURED. **[RAAKT ONS NIET]**

  **The Venomous Abyss — Sszorak, "increased the time to reach 100 rage by 5 seconds on
  Mythic":** `RAID_BOSS_SSZORAK_STEPS` (`Locales/RaidTips.lua:69`, zeven talen) noemt deze exacte
  mechaniek al bij naam via ID: "On Mythic: when {SPELL:1305621} marks a player, at least 14
  players must stand within 8 yards of them before his rage reaches 100." Onze tekst noemt geen
  tijdsduur (geen seconden-getal), dus de hotfix spreekt niets tegen — hij geeft Mythic-raids
  alleen meer tijd om de 14 spelers te verzamelen. MEASURED. **[RAAKT ONS NIET]**, geen
  actiepunt — de tekst blijft kloppen, wordt alleen iets ruimer uitvoerbaar.

  **The Venomous Abyss — The Coiled Altar, vier tuningregels op Phase 1/2:** "initial total
  number of orbs during Toxic Deluge reduced to 8 on Mythic (was 10)", "Virulent Mutations
  reduced to 4 on Mythic (was 5)", "Virulent Mutation/Mutagenic Venom radius reduced to 6 yards
  (was 8)", "Dreadmarch targets reduced to 3 on Mythic (was 4)". `{SPELL:1299960}` = Toxic Deluge
  (al vastgesteld op [2026-09-21]) staat in `RAID_BOSS_COILEDALTAR_STEPS`
  (`Locales/RaidTips.lua:85`) als "Green orbs ({SPELL:1299960}): step on one to carry it..." —
  geen aantal genoemd. `{SPELL:1289900}` = Dreadmarch (al vastgesteld 19 sep,
  `docs/NEXT_SESSION.md:2730-2731`) staat in dezelfde STEPS-regel als "makes players walk to the
  edge to jump off" — geen spelersaantal genoemd. Coalesced Venom/Virulent Mutation/Mutagenic
  Venom hebben zelf geen eigen `{SPELL:id}` in onze tekst (al vastgesteld op [2026-09-21], en
  bewust niet geschreven volgens `docs/NEXT_SESSION.md:2737-2740`: "Heroic/Mythic-mechaniek die ik
  alleen uit hotfixzinnen ken… herschrijven zonder bron is raden"). MEASURED op alle vier: geen
  aantal/straal in onze tekst om tegen te spreken. **[RAAKT ONS NIET]**

  🟢 **The Venomous Abyss — The Coiled Altar, Eternal Nightfall cast time +2s (alle
  moeilijkheidsgraden) — raakt een al openstaande testvraag.** `docs/TESTLIJST.md:1988` heeft
  precies deze mechaniek als open vraag staan: "Coiled Altar, Normal, Eternal Nightfall: stopt de
  cast vanzelf als het schild breekt, of moet er nog een kick?" — dat is dezelfde cast als
  `{SPELL:1286918}` in `RAID_BOSS_COILEDALTAR_STEPS` (`Locales/RaidTips.lua:85`: "everyone hits
  the shield around Malacrass, then interrupt the cast once the shield is gone, or the raid takes
  a huge hit"). De hotfix spreekt onze tekst niet tegen (we claimen al dat een interrupt nodig is,
  geen tijdsduur), maar de +2 seconden cast time is relevant voor wie die open testvraag oppakt:
  meer marge om te kicken. MEASURED (citaat `docs/TESTLIJST.md:1988` gelezen). **[RAAKT ONS]** —
  geen actie nodig, maar wie `TESTLIJST.md:1988` test kan dit meenemen.

  **Voidscar Arena (Feral Saberon, Chitigoth, Brutal Overseer, Atroxus, Charonus):** geen van deze
  vijf namen repo-breed (0 treffers) — geen geshipte tip. MEASURED. **[RAAKT ONS NIET]**

  **Manifestations of Dread** (visuele/despawn-aanpassingen, alle moeilijkheidsgraden) blijft een
  bewust niet-geschreven Heroic/Mythic-mechaniek (zie Coiled Altar-regel hierboven) — geen
  tegenspraak mogelijk zonder geschreven tekst. **[RAAKT ONS NIET]**

  Vandaag is woensdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261014a (volledig gelezen via
  Exa) · codebase: `grep` case-insensitive repo-breed op alle hierboven genoemde boss-, mechaniek-
  en spell-ID-namen, plus gerichte reads van `Locales/RaidTips.lua`, `Locales/DungeonTips.lua`,
  `Modules/DungeonTipsData.lua`, `Modules/DungeonRosterData.lua`, `Modules/RaidCoachData.lua`,
  `docs/NEXT_SESSION.md`, `docs/TESTLIJST.md` — allemaal vandaag gelezen. **[RAAKT ONS NIET]** op
  alle tuning-regels, met één **[RAAKT ONS]** (Eternal Nightfall/testvraag) die geen bestaande
  claim tegenspreekt maar wel relevant is voor een open testpunt. Geen actiepunt dat ík kan
  oppakken — ik rapporteer, een mens beslist.

---

- [2026-10-15] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-14]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261015z` (en `&nocache=20261015y` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`,
  MrsBoojiePanda's debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als
  nieuwste bericht nog steeds een reply van `twelveinchy`; geen nieuwe reacties sinds
  [2026-10-14]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt vandaag. De esMX-codefix zelf
  (`Locales/esES.lua:17`) staat nog open; al gemeld op [2026-10-07], een mens beslist wanneer dat
  wordt opgepakt.

- [2026-10-15] 🔴 **Nieuwe sectie "October 14, 2026" — de Labyrinth-kill-credit-bug die onze
  eigen tip al citeerde met "Blizzard has not said anything about it yet" is DIEZELFDE DAG door
  Blizzard gefixed; die zin in onze tekst klopt sinds vandaag niet meer.** `news.blizzard.com/
  en-us/article/24296142?nocache=20261015z` (via Exa `web_fetch_exa`) **volledig gelezen**:
  sectie "October 14, 2026" staat nu bovenaan, boven de al op [2026-10-14] verwerkte "October 13"-
  sectie (geen cache-val, nieuwe content — convergeert met wat de andere drie wachters vandaag als
  nieuwste zagen, zie hun eigen entries van vandaag). Categorieën in de 14-okt-sectie: Aqir
  Invasions, Classes, Delves, Labyrinth, Quests. **Professions, Dungeons and Raids, Items: leeg**
  in deze sectie — niets te vergelijken.

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -rn
  "Harvest bundle"` vindt onze eigen Labyrinth-roomtekst terug in `Locales/enUS.lua:3048`;
  `grep -rn "Amani'Zar"` vindt twee treffers in `Modules/FlightNetworkData.lua:21` en
  `Modules/FlightPointsData.lua:992` — het patroon werkt dus op deze schaal.

  **🔴 Labyrinth — kill credit voor een roomboss telt soms niet als het de TWEEDE keer is dat die
  boss in dezelfde run verslagen moet worden; gefixed.** Letterlijk: *"Fixed an issue where the
  kill credit for a boss may not register if it was the second time the boss had to be defeated
  in the same Labyrinth run."* Dit is woordelijk de bug die wíj al beschrijven:
  `DELVE_TIP_LABYRINTH_OVERVIEW` (`Locales/enUS.lua:3047`, zeven taalvarianten) zegt: *"Launch-day
  bug (players, 14 Oct): a room boss kill sometimes does not count (Sullied Revenant, The Undead
  Trollbunal, Sha'Kuro, Jun'ala, Grukk, Drill Sergeant), and then the run is stuck. Blizzard has
  not said anything about it yet."* De zes genoemde bosses zijn precies de bosses die in méér dan
  één roomtaak kunnen voorkomen volgens onze eigen `DELVE_TIP_LABYRINTH_ROOMS`
  (`Locales/enUS.lua:3048`): Jun'ala sluit zowel "A Foul Presence" als (als lot) "Taken
  Antiquities" af, Sha'Kuro zowel "Reliquary Ritual" als (als lot) "Taken Antiquities", Sullied
  Revenant zowel "Vile Intruders" als (als lot) "Taken Antiquities" — dus "de tweede keer dat
  deze boss verslagen moet worden" past precies op onze eigen beschrijving. MEASURED (citaat uit
  de hotfix-pagina zelf gelezen; citaat uit `Locales/enUS.lua:3047-3048` gelezen). **[RAAKT ONS]**
  — de laatste zin van `DELVE_TIP_LABYRINTH_OVERVIEW` ("Blizzard has not said anything about it
  yet") is sinds vandaag feitelijk onjuist: Blizzard heeft er wél iets over gezegd, en heeft het
  gefixed. Geen actie van mij — ik raak de tekst niet aan — maar wie deze regel oppakt kan de hele
  bugmelding schrappen of vervangen door "fixed in de 14-okt-hotfix".

  **Labyrinth — Kindo'jan-encounter kon falen bij 1 health; gefixed.** `DELVE_TIP_LABYRINTH_BOSS`
  (`Locales/enUS.lua:3049`, zeven taalvarianten) beschrijft de 70%-fase en de loa-test, maar zegt
  niets over het einde van het gevecht bij 1 health — geen tegenspraak. MEASURED. **[RAAKT ONS
  NIET]**

  **Labyrinth — "Returning the Bounty"-scenario: bag-interactie kon soms niet afgerond worden, en
  "Hording Looters" stopten soms met spawnen; beide gefixed.** ⚠️ **Geen exacte naam-match, wel
  een plausibele kandidaat die het melden waard is.** `grep -rn "Returning the Bounty"` en
  `grep -rn "Hoarding Looters"` (beide spellingen, incl. Blizzards eigen "Hording"): 0 treffers
  repo-breed. Onze eigen `DELVE_TIP_LABYRINTH_ROOMS` heeft echter een taak zonder bevestigde naam
  ("Harvest bundle: look at the bundle, kill 10 looters and pick up what they drop, beat the Pit
  Boss...") die zowel een bundel/buit-thema als looters-vijanden heeft — qua inhoud een redelijke
  kandidaat voor wat Blizzard "Returning the Bounty" noemt, maar dat is INFERRED op naam-thema,
  niet MEASURED via een ID of in-game bevestiging. Onze tekst zegt zelf al: *"A task without a
  white name is one whose in-game name we have not seen yet."* Geen tegenspraak in beide gevallen
  (wij claimen niets over afrondbaarheid of spawn-gedrag). **[RAAKT ONS NIET]** als contradictie,
  maar wel een aanwijzing voor wie ooit de ontbrekende roomtaak-namen invult.

  **Labyrinth — "Fools and Curses"-scenario: Cursed Energy kon niet langer gecleansed worden;
  gefixed.** Zelfde soort kandidaat-match, zwakker dan hierboven: onze naamloze taak "Cursed
  energy: kill the relic raiders (yellow dots), and take 5 purple curse orbs to the cursed
  sarcophagus" deelt alleen de term "Cursed energy" met de hotfix-naam, niet het woord "cleanse" —
  0 treffers op "Fools and Curses" of "cleanse" in die roomtekst. Te zwak om als dezelfde taak te
  benoemen; hier alleen gemeld als mogelijk aanknopingspunt, niet als vondst. **[RAAKT ONS NIET]**

  **Labyrinth — Ancient Hash'ey Battle Art-enchant: werkte buiten delves/Labyrinth; max. itemlevel
  nu 344 (was 334); gefixed.** `CODEX_LABJOURNEY_BODY` (`Locales/Codex.lua:173`, zeven
  taalvarianten) noemt de vier Hash'ey-enchants bij naam en zegt zelf al "these four glove
  enchants work in every delve, not only here" — dat is precies de bedoelde scope, en de bug zat
  in het WERKEN BUITEN die scope (nu gefixed), niet in onze beschrijving ervan. Geen itemlevel-
  cijfer in onze tekst om tegen een "344 was 334" te toetsen. Ook al gelogd als feit door de
  data-wachter (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-15]); dit is mijn onafhankelijke
  contradictiecheck. MEASURED. **[RAAKT ONS NIET]** — bevestigt zelfs dat onze scope-omschrijving
  al klopte.

  **Labyrinth — overige pure bugfixes zonder addon-claim:** Halazzi's Lair (vijanden spawnden in
  de muren), Nalorakk's Rest (door de grond vallen bij respawn). `grep -i "Halazzi"` en
  `grep -i "Nalorakk"` vinden onze eigen loa-testbeschrijving (`DELVE_TIP_LABYRINTH_BOSS`) en
  Journey-tekst (`CODEX_LABJOURNEY_BODY`) terug, geen van beide claimt iets over spawn-locaties of
  terrein bij respawn. MEASURED. **[RAAKT ONS NIET]**

  **Delves — "Dundun has returned and hides within Bountiful delves once again. May you revel in
  his radiant prosperity!"** ⚠️ **Geen bug-regel maar flavourtekst in de categorie-kop zelf — en
  de formulering ("has returned... once again") suggereert dat hij een periode NIET aanwezig was.**
  Dundun is uitgebreid geshipte content (`Modules/DundunShrine.lua`, `DUNDUN_CHAT_*`/
  `DUNDUN_PANEL_*`-keys in `Locales/enUS.lua:4162-4190`): de module-commentaar zegt zelf "he
  appears in **Bountiful** delves of any [tier]" als onvoorwaardelijke bewering, en leest
  `ns.IsDelveBountiful` live van de client (`Modules/DundunShrine.lua:160-161`) — geen hardcoded
  aanname. `grep -rn "radiant prosperity\|Dundun has\|Dundun removed\|Dundun disabled"` op alle
  vier de watch-logs: 0 treffers — dit is de EERSTE keer dat deze zin in onze logs opduikt, dus ik
  kan niet vaststellen of dit een terugkerende Blizzard-grap is of een echte tijdelijke afwezigheid
  die onze "altijd aanwezig"-aanname (in het modulecommentaar, niet in de geshipte playertekst)
  ooit onjuist maakte. Ook al gelogd door de data-wachter (`docs/PTR_12.0.7_DATA.md`, entry
  [2026-10-15]) met hetzelfde citaat en dezelfde onbeantwoorde "sinds wanneer/waarom weg"-vraag —
  dat is zijn feit, dit is mijn onafhankelijke contradictiecheck op de geshipte tekst. MEASURED
  (citaat gelezen); INFERRED dat dit geen acute contradictie is,
  want de geshipte tip leest de Bountiful-status live en claimt niet dat Dundun gegarandeerd is
  los van wat de client meldt. **[RAAKT ONS]** — geen tegenspraak in de geshipte tekst, maar het
  modulecommentaar ("appears in Bountiful delves of any tier", onvoorwaardelijk) is een aanname
  die iemand met toegang tot hotfix-historie zou kunnen verifiëren; ik laat de ambiguïteit expliciet
  staan in plaats van hem op te lossen.

  **Aqir Invasions — eindboss randomiseerde niet goed tussen de drie types; gefixed.**
  `CODEX_AQIR_BODY`/`EVENT_INFO_AQIR_DESC` (`Locales/Codex.lua:175`, `Locales/enUS.lua:2159-2160`)
  noemen de Webweaver/Voidweaver als prioriteitsdoelen maar claimen nergens hoeveel types de
  eindboss heeft of hoe de randomisatie werkt. MEASURED (0 treffers op "randomiz"/"three types" in
  combinatie met Aqir). **[RAAKT ONS NIET]**

  **Quests — Ancient Foes in de Vaults of Atal'Utek gaven geen Primordial Venom Motes in
  raid-groepen; gefixed.** ⚠️ **Naamcollision gecontroleerd.** MH heeft een andere "Ancient Foes":
  `Modules/Achievements.lua:94,2004` en `Modules/AchievementsData.lua:115-169` noemen "Ancient
  Foes" als drie NPC's die spawnen bij de Underbelly Temple Strike/Soft Underbelly-achievement —
  ander event, geen raid-context, geen Primordial-Venom-Mote-claim. 0 treffers op "Primordial
  Venom Mote" repo-breed. Ook al gelogd als nieuwe, ongetrackte currency door de data-wachter
  (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-15]); dit is mijn onafhankelijke contradictiecheck op
  de bestaande Ancient-Foes-tekst. MEASURED. **[RAAKT ONS NIET]**

  **Quests — NPC's in Amani'Zar Village onzichtbaar tijdens "De Legend of de Hash'ey"; gefixed.**
  Onze twee treffers op "Amani'Zar" zijn een vliegroute-naam (`Modules/FlightNetworkData.lua:21`,
  `Modules/FlightPointsData.lua:992`) — geen van beide claimt iets over NPC-zichtbaarheid tijdens
  een quest. MEASURED. **[RAAKT ONS NIET]**

  **Classes — Druid Guardian (Rebirth-manakosten, Bear-Form Heart of the Wild, Persistence-pantser)
  en Restoration (Nature's Bounty/Abundance) fixes.** Pure spec-balans/mechaniek-fixes, gevestigd
  patroon dat MH niet volgt. **[RAAKT ONS NIET]**

  Vandaag is donderdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261015z (volledig gelezen via
  Exa) · codebase: `grep` case-insensitive repo-breed op alle hierboven genoemde namen, plus
  gerichte reads van `Locales/enUS.lua`, `Locales/Codex.lua`, `Modules/DundunShrine.lua`,
  `Modules/Achievements.lua`, `Modules/AchievementsData.lua`, `Modules/FlightNetworkData.lua`,
  `Modules/FlightPointsData.lua` — allemaal vandaag gelezen. Eén bevestigde contradictie
  (Labyrinth-kill-credit, "Blizzard has not said anything about it yet" klopt niet meer),
  twee [RAAKT ONS]-aantekeningen zonder contradictie (Dundun-flavourtekst, naam-kandidaten voor
  openstaande roomtaken), verder **[RAAKT ONS NIET]**. Geen actiepunt dat ík kan oppakken — ik
  rapporteer, een mens beslist.

---

- [2026-10-16] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-15]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20
  &nocache=20261016a` (en `&nocache=20261016b` als tweede, onafhankelijke fetch) via Exa, beide
  volledig gelezen (JSON). Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`,
  MrsBoojiePanda's debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als
  nieuwste bericht nog steeds een reply van `twelveinchy`; geen nieuwe reacties sinds
  [2026-10-15]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt vandaag.

- [2026-10-16] ⚠️ **Nieuwe sectie "October 15, 2026" — geen harde tegenspraak, wel een
  vervolg-fix op precies de bug die onze eigen tip al als "fixed 14 Oct" citeert.**
  `news.blizzard.com/en-us/article/24296142?nocache=20261016a` (via Exa `web_fetch_exa`)
  **volledig gelezen**: sectie "October 15, 2026" staat nu bovenaan, boven de al op [2026-10-15]
  verwerkte "October 14"-sectie (geen cache-val; convergeert met wat de andere wachters vandaag
  als nieuwste zagen). Categorieën in de 15-okt-sectie: Items, Labyrinth, Quests. **Delves,
  Professions, Classes, Dungeons and Raids: leeg** in deze sectie — niets te vergelijken. (De
  Impressive-Treasure-levelverlaging uit deze sectie is al door de data-wachter gelogd op
  [2026-10-16]; dit hieronder is mijn onafhankelijke contradictiecheck, niet herhaald.)

  📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep -rn
  "Sha'Kuro"` vindt onze eigen Labyrinth-roomtekst terug in `Locales/enUS.lua:3198` (en zeven
  taalvarianten); `grep -rn "renownFactionID"` vindt treffers in `Modules/MountProgress.lua:140-
  148`. Beide patronen werken dus op deze schaal — de 0-treffers verderop zijn gemeten
  afwezigheid.

  **Labyrinth — "Scenario bosses should now properly give credit if defeated a second time on
  the same run" (15 okt) herhaalt bijna letterlijk de bug die onze eigen tip al als "fixed by
  Blizzard on 14 Oct" citeert.** `DELVE_TIP_LABYRINTH_OVERVIEW` (`Locales/enUS.lua:3197`, zeven
  taalvarianten) zegt sinds de vorige run: *"Launch-day bug, fixed by Blizzard on 14 Oct: the
  kill of a room boss you had to beat a second time in the same run sometimes did not count...
  If it still happens, tell us."* De 14-okt-hotfix gebruikte de term "Labyrinth"; de 15-okt-
  hotfix noemt de bredere categorie "Scenario bosses" en beschrijft vrijwel dezelfde bug
  opnieuw — wat erop wijst dat de eerste fix niet volledig was, of een los, breder mechanisme
  raakte dat dezelfde symptomen gaf. MEASURED (citaat uit beide hotfix-secties zelf gelezen;
  citaat uit `Locales/enUS.lua:3197` gelezen). **[RAAKT ONS NIET]** als harde tegenspraak — onze
  tekst hedge't zelf al met "If it still happens, tell us", dus er wordt niets onwaar beweerd —
  maar wel het melden waard: de bug lijkt hardnekkiger dan één hotfix oplost, en "fixed by
  Blizzard on 14 Oct" kan de indruk wekken dat dit toen al klaar was terwijl Blizzard een dag
  later nog een aparte fix nodig had. Een mens beslist of de formulering dit moet nuanceren.

  **Labyrinth — Sullied Revenant en Sha'Kuro's gezondheid resette niet goed bij het falen van de
  encounter; gefixed.** `DELVE_TIP_LABYRINTH_ROOMS` (`Locales/enUS.lua:3198`, zeven
  taalvarianten) beschrijft beide bosses' aanvallen (Necrotic Sweep/Soul Traps voor Sullied
  Revenant, Soul Storm/Rotten Cascade/Vile Bolt voor Sha'Kuro) maar zegt niets over gezondheid bij
  een mislukte poging. MEASURED (0 treffers op "reset"/"fail" in combinatie met deze namen in
  `Locales/enUS.lua`). **[RAAKT ONS NIET]**

  **Quests — questNPC's om "De Legend of de Hash'ey" af te ronden waren niet beschikbaar in
  Zul'Aman; gefixed.** Vervolg op de NPC-zichtbaarheidsfix van 14 okt (al gelogd op
  [2026-10-15]) — nu een apart probleem (turn-in-NPC's, niet zichtbaarheid). Onze twee treffers
  op "Amani'Zar" blijven vliegroute-namen (`Modules/FlightNetworkData.lua:21`,
  `Modules/FlightPointsData.lua:992`); onze vele "Zul'Aman"-treffers in `Locales/enUS.lua` zijn
  allemaal het open-wereld-levelgebied (zone-gids, grondstoffen, de Amani-Tribe-renown-
  quartiermeester) — geen enkele claimt iets over deze quest se turn-in. MEASURED (0 treffers op
  "Legend of de Hash'ey" buiten deze eigen watch-log). **[RAAKT ONS NIET]**

  **Items — factiespecifieke mounts werden verborgen in het Mount Journal voor karakters van de
  andere factie; gefixed.** `Modules/MountProgress.lua` leest "collected?" altijd live van de
  Mount-Journal-API (regel 17: "the Mount Journal knows. Ask it instead of hunting a database")
  en claimt zelf nergens welke mounts op welk scherm zichtbaar zijn voor welke factie — dit is
  een client-side weergavebug in Blizzards eigen UI, niet in data die wij zelf tonen. MEASURED.
  **[RAAKT ONS NIET]**

  Vandaag is vrijdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24296142?nocache=20261016a (volledig gelezen via
  Exa) · codebase: `grep` case-insensitive repo-breed op alle hierboven genoemde namen, plus
  gerichte reads van `Locales/enUS.lua`, `Modules/MountProgress.lua`,
  `Modules/FlightNetworkData.lua`, `Modules/FlightPointsData.lua` — allemaal vandaag gelezen.
  Eén kanttekening zonder harde tegenspraak (kill-credit-fix tweede ronde), verder **[RAAKT ONS
  NIET]**. Geen actiepunt dat ík kan oppakken — ik rapporteer, een mens beslist.

- [2026-10-17] 🧩 **Eén echte content-vondst: Blizzards eigen bugfix-tekst over Sha'Kuro's Soul
  Storm onthult een mechaniek die onze tip niet noemt.** Verder negen bugfixes in mijn terrein,
  geen enkele in tegenspraak met iets dat we shippen.

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. gisteren).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261017b` (via
  Exa, JSON volledig gelezen, `pagination.totalCount: 8`): dezelfde drie draadjes als gisteren
  (esMX-locale-fix, debug-printregel, coffer-key-shards-popup), alle drie eindigend op een
  reactie van `twelveinchy` behalve het coffer-key-shards-draadje, dat al sinds juni eindigt op
  een bedankje van de vraagsteller zelf (geen nieuwe vraag) — zo ook al in elke eerdere run sinds
  2 okt geteld. Geen nieuw draadje, geen nieuw bericht in een bestaand draadje.

  **Bron van de hotfix-pagina geverifieerd — het juiste artikel-ID van vandaag is
  `24307310`, NIET `24296142`.** De data-wachter ving dit vanochtend al (`docs/PTR_12.0.7_DATA.md`,
  regel van 17 okt): `24296142` gaf met twee cache-busters nog steeds "Hotfixes: October 6, 2026"
  terug. Ik heb zelf `24307310?nocache=20261017c` gelezen (via Exa, volledige pagina-tekst, niet
  alleen een samenvatting): nieuwste sectiekop is **"October 16, 2026"**, boven de al verwerkte
  15-okt-sectie — geen "October 17"-sectie vandaag, dus niets om op een nog nieuwere cache-val te
  controleren. 📌 **Positieve controle, zelfde repo-brede scope als de claims hieronder:** `grep
  -rn "Sha.Kuro"`, `"Jan'alai"` en `"stagger"` (case-insensitive) vinden allemaal onze eigen tekst
  terug (`Locales/enUS.lua:3245`, `:1157`/`:3246`, `:1973-1988`) — dezelfde zoekvorm als de
  nul-treffers verderop, dus die nul-treffers zijn gemeten afwezigheid.

  **Dungeons and Raids (Murder Row, The Coiled Altar) — zuiver UI/achievement, niets om tegen te
  spreken.** Murder Row kreeg een zichtbare safe-zone-indicator bij een barrel (puur visueel, al
  API-watch-terrein); The Coiled Altar: achievement *Watch Out Behind You* nu voltooibaar in
  raidgroepen >20 spelers. MEASURED dat noch de naam noch het kandidaat-ID 63669 ergens in een
  geshipte tip voorkomt (`grep -rli` op beide treft alleen `docs/PTR_12.1_WATCH.md` en
  `docs/PTR_12.0.7_DATA.md` — onze eigen dev-notities, geen spelerstekst). **[RAAKT ONS NIET]**

  **Labyrinth of Kindo'jan — vijf losse bugfixes, stuk voor stuk een bestaande naam/entiteit maar
  nergens een claim van ons die erdoor fout wordt.**
  - *Jan'alai's Refuge* (het "Returning the Bounty"-scenario): Pit Boss spawnde soms niet. Onze
    `DELVE_TIP_LABYRINTH_ROOMS` (`Locales/enUS.lua:3245`) noemt deze taak zelf als "Harvest
    bundle" met een "Pit Boss" (Bombardment/Flame Wave) — dezelfde entiteit, andere naam voor de
    kamer/het scenario dan Blizzards eigen tekst. Puur een spawnbug; wij claimen nergens dat hij
    altijd spawnt. **[RAAKT ONS NIET]**
  - Valeera's Stagger werkte niet met een healer in de groep. Elke "stagger"-treffer in onze
    teksten (`Locales/enUS.lua:1973-1988`, `:3797`, `:4815`, `:4843`) is de Brewmaster-monnik-
    mechaniek (PLAYCARD/tank-pull-summary) — een andere entiteit met toevallig dezelfde Engelse
    naam. Niets over Valeera's eigen Stagger in onze tips. **[RAAKT ONS NIET]**
  - Scar of Kathra'natir (DoT) deed te veel schade aan Valeera. 0 treffers op "kathra" in
    `Locales/enUS.lua` — wij noemen deze ability nergens. **[RAAKT ONS NIET]**
  - Spelers konden door de vloer vallen in The Speaker's Chamber. 0 treffers op "Speaker's
    Chamber" (alleen het ongerelateerde zone-punt "Speaker's Rest" in Zul'Aman,
    `Locales/enUS.lua:2376`). **[RAAKT ONS NIET]**
  - Loa-Blessed Wayfarer (mount) en Loa-Blessed Victory (toy) worden nu alsnog door Kinduru
    gegeven als je ze vergat te lootten uit de Ancestral Bounty-kist. Onafhankelijk nagelezen op
    een verse Wowhead-gids (`wowhead.com/guide/midnight/delves/labyrinth-of-kindojan-megadelve-
    nemesis-rewards`, bijgewerkt 16 okt): de mount is exclusief de beloning van de achievement
    *Let Me Solo Him: Kindo'jan* (solo, Tier 11) — **exact wat onze eigen tekst al zegt**
    (`MOUNTPROG_LOAWAYFARER_HOWTO`, `Locales/enUS.lua:888`: "Reward of the achievement Let Me
    Solo Him: Kindo'jan..."); de toy komt uit de Ancestral Bounty-kist zelf (Tier 8+, niet
    solo-specifiek) en wordt door MH nergens getrackt (`Modules/MountProgress.lua` kent geen
    toy-entry voor Loa-Blessed Victory). Onze bestaande tip ("Afterwards Kinduru takes you to the
    treasure room. Pick up your reward on the platform first", `DELVE_TIP_LABYRINTH_BOSS`,
    `Locales/enUS.lua:3246`) klopt nog gewoon — deze hotfix is een extra vangnet, geen
    tegenspraak. **[RAAKT ONS NIET]**, al is het een kandidaat om als geruststelling aan die regel
    toe te voegen (mens beslist).
  - Groepsschaling gaf te hoge gezondheid/schade voor sommige creatures/bosses (geen nieuw getal
    of ID genoemd) — niets concreets om tegen een tip te leggen. **[RAAKT ONS NIET]**
  - L00T RAID-R Mini kon maar één keer gebruikt worden in de Labyrinth; nu onbeperkt. Onze teksten
    (`CHANGELOG_130_2`, `DELVE_MINIMAP_RADAR_TITLE`/`_HINT`, `Locales/enUS.lua:3935,4411-4412`)
    claimen nergens een gebruikslimiet. **[RAAKT ONS NIET]**

  🔴 **En dan de vondst: Sha'kuro's Soul Storm kón onderbroken worden vóórdat alle Unfortunate
  Souls dood waren — "negating the damage window gained from the stun".** Letterlijk uit de
  hotfix (Labyrinth and Delves, 16 okt): *"Fixed an issue where Sha'kuro's Soul Storm could be
  interrupted before all Unfortunate Souls were defeated, negating the damage window gained from
  the stun."* Dat onthult een mechaniek die nergens in onze eigen tekst staat: Soul Storm geeft,
  als hij wél afloopt (niet onderbroken), een stun op Sha'Kuro — en dus een schade-venster. Onze
  `DELVE_TIP_LABYRINTH_ROOMS` (`Locales/enUS.lua:3245`) zegt alleen *"kill the Unfortunate Souls,
  because his Soul Storm (about every 45 seconds) drains them to protect himself and hurts you"*
  — geen woord over een stun erna, en geen waarschuwing om hem NIET te onderbreken (in
  tegenstelling tot zijn Vile Bolt, die onze tip wél expliciet als onderbreekbaar noemt). MEASURED
  (hotfix-citaat zelf gelezen; `Locales/enUS.lua:3245` zelf gelezen; `grep -i "soul storm"` in de
  hele codebase geeft buiten deze ene tiptekst 0 treffers, dus geen los interrupt-advies elders dat
  dit al dekt). Dit is geen bewering van ons die fout is — het is een hiaat: spelers die Soul Storm
  per ongeluk onderbreken (bv. met een AoE-stun of interrupt) missen het schade-venster, en onze
  tip zegt daar niets over. **[RAAKT ONS]** als content-hiaat, geen harde tegenspraak. Mens beslist
  of de tip een regel krijgt als "laat Soul Storm aflopen, onderbreek hem niet".

  Vandaag is zaterdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261017c
  (volledig gelezen via Exa) ·
  https://www.icy-veins.com/wow/news/many-delve-labyrinth-dungeon-and-raid-improvements-midnight-12-1-5-hotfixes-october-16th/
  (onafhankelijke bevestiging, via search) ·
  https://www.wowhead.com/guide/midnight/delves/labyrinth-of-kindojan-megadelve-nemesis-rewards
  (bijgewerkt 16 okt, via search_exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261017b
  (JSON, via Exa) · codebase: repo-brede `grep` op alle bovenstaande namen plus gerichte reads van
  `Locales/enUS.lua`, `Modules/MountProgress.lua` — allemaal vandaag gelezen. Eén content-hiaat
  gevonden (Sha'Kuro Soul Storm), verder uitsluitend **[RAAKT ONS NIET]**. Geen actiepunt dat ík
  oppak — ik rapporteer, een mens beslist.

---

- [2026-10-18] 🔴 **Eén echte content-vondst: Blizzard onderzoekt zelf nog een ongefixte bug die
  precies onze "neem Valeera als healer, dat is veiliger"-tip raakt.** Geen nieuwe hotfix-sectie
  sinds 16 okt; verder niets om tegen te spreken.

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. gisteren).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261018f` (via
  Exa, JSON volledig gelezen, `pagination.totalCount: 8`): dezelfde drie draadjes als op 17 okt
  (esES/esMX-locale-fix, debug-printregel, coffer-key-shards-popup). Alle drie eindigen op een
  reactie van `twelveinchy`, behalve het coffer-key-shards-draadje, dat al sinds juni 2025 eindigt
  op een bedankje van de vraagsteller zelf (geen nieuwe vraag). De nieuwste tijdstempels in het
  esMX-draadje zijn 6/7 okt (MEASURED, omgerekend: `1791322444427`→2026-10-06 21:34 UTC,
  `1791351710373`→2026-10-07 05:41 UTC) — dus geen nieuw bericht sinds de vorige run.

  **Hotfixes: geen nieuwe sectie sinds "October 16, 2026".** `Exa web_fetch_exa` op
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261018b`,
  **volledige artikeltekst zelf gelezen** — "October 16, 2026" staat nog bovenaan, byte-voor-byte
  dezelfde inhoud als al verwerkt op [2026-10-17]. Onafhankelijk bevestigd: `web_search_exa` op
  "Hotfixes October 17/18 2026" geeft uitsluitend de 16-okt- en 15-okt-artikelen terug (geen 17/18
  okt-titel bestaat); Wowhead Blue Tracker, warcraft.wiki.gg en check-wow.com citeren allemaal
  diezelfde 16-okt-lijst als nieuwste. Dit convergeert met de data-wachter van vandaag
  (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-18]: zelfde artikel-ID, zelfde conclusie, vier
  onafhankelijke bronnen) — niet overgenomen, zelf opnieuw gelezen en zelf apart bevestigd.
  Delves/Professions/Quests als losse categorieën: leeg in de 16-okt-sectie (al verwerkt op 17
  okt), niets nieuws te vergelijken.

  🔴 **De vondst, aangedragen door de data-wachter van vandaag die hem expliciet aan mijn lane
  doorgaf:** de officiële "Midnight: 12.1.5 Content Update – Known Issues"-forumpost
  (`us.forums.blizzard.com/.../2381312`, Linxy, **zelf gelezen met `?nocache=20261018d`**, laatst
  bijgewerkt 16 okt 18:44 PDT, geen update sinds) noemt onder "Labyrinth and Delves" nog steeds
  ongefixt (geen `fixed`-label, in tegenstelling tot de vier andere punten in die lijst):
  *"Valeera is taking more damage than intended."* Blizzard zelf, los bevestigd
  (`wowhead.com/news/blizzard-investigating-valeera-survivability-issues-in-patch-12-1-5-383467`,
  16 okt, zelf gelezen): *"We're investigating the issue with Valeera's survivability since the
  update."* Tientallen speler-reacties op die pagina (zelf gelezen, niet alleen samenvatting)
  beschrijven Valeera die in Tier 11-delves en in de Labyrinth binnen seconden doodgaat, op elke
  rol (tank/dps/healer) — met TEGENSTRIJDIGE adviezen welke rol het veiligst is op dit moment
  (sommigen: zet haar op healer om de bug te omzeilen; anderen: ook als healer sterft ze net zo
  hard). Geen enkele speler- of Blizzard-bron geeft een eenduidig "doe dit om haar veilig te
  houden" — ik verzin dat dus ook niet.

  Dit raakt een bestaande, geshipte claim: `DELVE_TIP_LABYRINTH_BOSS` (`Locales/enUS.lua:3249`,
  zeven taalvarianten) zegt letterlijk *"Want to play it safe? Take Valeera as a healer: the
  fight takes longer, but you are less likely to lose a life"* en, bij de Halazzi-loa-test in
  dezelfde tip, *"Miss it and the cat kills Valeera: revive her right away, there is time before
  the bears."* Dat is precies de belofte die deze bug op losse schroeven zet: op dit moment is
  "minder kans om een leven te verliezen" met Valeera als healer niet zeker waar, en spelers
  melden dat ze haar sowieso vaker dan bedoeld moeten opwekken — niet alleen bij die ene
  Halazzi-cat-mechaniek die onze tip noemt. MEASURED (forumpost zelf gelezen met eigen
  cache-buster, `Locales/enUS.lua:3249` zelf gelezen, Wowhead-nieuwsbericht + tientallen
  speler-reacties zelf gelezen). **[RAAKT ONS]** — geen harde tegenspraak (onze tip claimt niet dat
  de bug niet bestaat), wel een advies waarvan de onderliggende belofte tijdelijk onzeker is zolang
  Blizzard dit niet gefixt heeft. Geen tekstwijziging voorgesteld: er is geen betrouwbaar "doe dit
  in plaats daarvan" om te citeren, en de tip klopt weer zodra Blizzard het oplost. Mens beslist of
  er een tijdelijke disclaimer bij moet ("Valeera neemt momenteel meer schade dan bedoeld,
  Blizzard onderzoekt het — 16 okt").

  Verder nog in dezelfde forumpost: alle overige 12.1.5-known-issues staan nu op `fixed` (Housing
  blijft met drie open punten, buiten onze scope — decor-collision/vendor-icons, geen enkele
  addon-claim). Geen aanvullende hotfix-categorieën met content voor Delves/Professions/Quests dit
  run.

  Vandaag is zondag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261018b
  (volledig gelezen via Exa) ·
  https://us.forums.blizzard.com/en/wow/t/midnight-1215-content-update-known-issues-and-information/2381312?nocache=20261018d
  (volledig gelezen via Exa) ·
  https://www.wowhead.com/news/blizzard-investigating-valeera-survivability-issues-in-patch-12-1-5-383467
  (volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261018f
  (JSON, via Exa) · `docs/PTR_12.0.7_DATA.md` entry [2026-10-18] als aanleiding voor de
  Valeera-vraag (feit niet herhaald, zelf getoetst tegen geshipte MH-tekst) · codebase: `grep`
  case-insensitive repo-breed op "Valeera" en gerichte reads van `Locales/enUS.lua:3243-3249`,
  `docs/PTR_VALEERA_TREE.md`, `Modules/ValeeraProgress.lua`, `docs/RESEARCH_VALEERA_DPS_VIDEO.md`
  — allemaal vandaag gelezen. Eén content-vondst (Valeera-healer-advies), verder uitsluitend
  **[RAAKT ONS NIET]**. Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

---

- [2026-10-19] 🔁 **Geen nieuwe hotfix-content sinds 16 okt, zelf opnieuw bevestigd; CurseForge
  ongewijzigd. Vandaag is maandag: de wekelijkse kaarten- en consumables-check liepen mee, beide
  zonder nieuwe bevindingen.**

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. gisteren).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261019z` (via Exa,
  JSON volledig gelezen, `pagination.totalCount: 8`): dezelfde drie draadjes als op 17/18 okt
  (esES/esMX-locale-fix, debug-printregel, coffer-key-shards-popup), alle drie eindigend op een
  reactie van `twelveinchy`. Geen nieuw bericht sinds gisteren. MEASURED.

  **Hotfixes: geen nieuwe sectie sinds "October 16, 2026" — zelf opnieuw gelezen, niet overgenomen
  van de API-/data-wachter van vandaag.** `news.blizzard.com/en-us/article/24307310/hotfixes-
  october-16-2026?nocache=20261019content`, volledige artikeltekst zelf gelezen: Dungeons and
  Raids/Labyrinth and Delves/Items/Labyrinth/Quests/Aqir Invasions/Classes/Delves-secties van 13
  t/m 16 okt byte-voor-byte dezelfde inhoud als al verwerkt op [2026-10-17]/[2026-10-18].
  Delves/Professions/Quests als losse categorieën waren en zijn leeg in de nieuwste sectie, niets
  nieuws te vergelijken. Ook de "12.1.5 Known Issues"-forumpost (Linxy,
  `us.forums.blizzard.com/.../2381312?nocache=20261019content`, zelf gelezen, bijgewerkt 16 okt
  18:44 PDT) nogmaals zelf nagelezen: *"Valeera is taking more damage than intended"* staat er nog
  steeds zonder `fixed`-label — dus de op [2026-10-18] gemelde **[RAAKT ONS]**-vondst
  (`DELVE_TIP_LABYRINTH_BOSS`, `Locales/enUS.lua:3249`, "take Valeera as a healer: the fight takes
  longer, but you are less likely to lose a life") blijft actueel en ongewijzigd: geen fix, dus nog
  steeds geen betrouwbaar alternatief advies om te citeren, geen tekstwijziging voorgesteld. Alle
  overige known-issues-punten staan nog op `fixed` zoals op 18 okt. MEASURED. **[RAAKT ONS NIET]**
  op de hotfix-kant vandaag; de enige openstaande **[RAAKT ONS]** is de al bekende
  Valeera-healer-kwestie, ongewijzigd sinds gisteren.

  🃏 **Kaarten:** Gecontroleerd welke van de 40 `Modules/PlayCards.lua`-kaarten een eigen
  `rechecked`-aantekening sinds hun oorspronkelijke bron-datum missen. 12 specs hadden dat: Frost
  Mage (64), Fury Warrior (72), Feral Druid (103), Guardian Druid (104), Survival Hunter (255),
  Assassination Rogue (259), Outlaw Rogue (260), Subtlety Rogue (261), Restoration Shaman (264),
  Demonology Warlock (266), Devastation Evoker (1467), Augmentation Evoker (1473) — vandaag via Exa
  opgehaald (icy-veins.com, `?nocache=20261019d`/`e`). Alle 12 Icy Veins-pagina's staan nu op
  "Last Updated: Oct 12, 2026 - 12.1.5" — nieuwer dan onze genoteerde datums (10-31 aug), dus op het
  eerste gezicht "stale". Van drie **volledig gelezen** (Frost Mage, Demonology Warlock, Restoration
  Shaman — melee/caster/healer-steekproef) staat letterlijk *"no real changes mechanically"* /
  *"Demonology Warlock received no changes for Patch 12.1.5"* / *"There are no changes to
  Restoration Shaman in Patch 12.1.5"*: de datumsprong is een patch-nummer-relabel van de hele site
  voor 12.1.5, geen rotatiewijziging. MEASURED voor die drie. Voor de overige 9 (Fury Warrior/Feral
  Druid/Guardian Druid/Survival Hunter/Assassination Rogue/Outlaw Rogue/Subtlety Rogue/Augmentation
  Evoker/Devastation Evoker) is alleen de datum bevestigd, niet de "Class Changes"-sectie zelf —
  **INFERRED** dat ze hetzelfde patroon volgen, niet als gecontroleerd gerapporteerd. Method.gg/
  Wowhead-datums voor deze 12 zijn dit run niet gecontroleerd (budget). Preservation Evoker (1468,
  al "rechecked 3 okt") apart gecheckt n.a.v. de Oct-8-patch-note-vermelding in
  `docs/PTR_12.0.7_DATA.md`: Icy Veins zegt de enige 12.1.5-wijziging is Consume Flame +20% healing
  "to offset a recent bug fix... will not impact any talent choices or rotational elements" — kaart
  blijft goed. De overige 28 kaarten (al "rechecked 3 okt") zijn deze week niet opnieuw
  gecontroleerd. Geen class-hotfix dit venster die knopvolgorde/drempels verandert (consistent met
  wat de API-/data-wachter deze week vonden: alleen tuning-percentages, geen mechaniek). Geen enkele
  kaart hoeft vandaag gewijzigd te worden.

  🧪 **Consumables:** `python tools/check_consumables.py` liep (report-only), maar **alle 39 specs**
  faalden met `Tunnel connection failed: 403 Forbidden` (egress-proxy blokkeert Python urllib naar
  icy-veins.com) — 0 geslaagde vergelijkingen via het eigen script. MEASURED. Uitgeweken naar Exa
  `web_fetch_exa` met `?nocache=20261019`: **alle 39 gems-enchants-consumables-pagina's zelf
  gelezen** (sourceURL = elke spec's `icyVeinsUrl` uit `data/vault_stat_catalog.json`,
  `-stat-priority` vervangen door `-gems-enchants-consumables`). Resultaat: elke pagina toont nog
  "Last Updated: Oct 12, 2026 - 4:30 PM" — exact de datum van onze eigen laatste
  drie-bronnen-check (`data/consumables_wowhead.json` meta.patchedSince). Geen enkele pagina is
  sindsdien bijgewerkt, dus volgens de eigen regel ("opnieuw melden alleen als Icy Veins nu een
  ánder item noemt, of zijn datum nieuwer is dan 12 okt") levert dit **geen nieuwe bevindingen** op.
  De bekende afwijkingen (DK Unholy flask, Paladin Protection flask, Rogue Outlaw combat potion — 12
  okt met 3 bronnen nagekeken) blijven ongewijzigd: 3, ongewijzigd. Mana-potion-uitzondering
  bevestigd consistent: de Restoration Druid-pagina zegt zelf "mana potions are very weak currently"
  en noemt er geen, zoals verwacht. Geen hotfix/patch van de afgelopen week die een consumable
  toevoegt of wijzigt. Alle 39 specs zijn gecontroleerd; geen enkele overgeslagen.

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261019content
  (volledig gelezen via Exa) ·
  https://us.forums.blizzard.com/en/wow/t/midnight-1215-content-update-known-issues-and-information/2381312?nocache=20261019content
  (volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261019z
  (JSON, via Exa) · 12 Icy Veins class-guide-pagina's (`?nocache=20261019d/e`) voor de kaarten-check
  · `python tools/check_consumables.py` (403 Forbidden) + 39 Icy Veins gems-enchants-consumables-
  pagina's (`?nocache=20261019`) voor de consumables-check · codebase: `Modules/PlayCards.lua`,
  `data/vault_stat_catalog.json`, `data/consumables_wowhead.json`, `Locales/enUS.lua:3249` —
  allemaal vandaag gelezen. Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

---

- [2026-10-20] 🔴 **Eén echte content-vondst: onze eigen Codex-tekst over het Voidcore-"maximum"
  beschrijft precies het mechanisme dat een lopende, nog ongefixte Blizzard-bug op dit moment
  breekt.** Geen nieuwe hotfix-sectie sinds 16 okt (vijfde dag op rij), CurseForge ongewijzigd.
  Vandaag is dinsdag, dus de wekelijkse kaarten- (🃏) en consumables-check (🧪, beide alleen op
  maandag) zijn overgeslagen.

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. gisteren).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261020zz` (via
  Exa, JSON volledig gelezen, `pagination.totalCount: 8`): dezelfde drie draadjes als op 17-19 okt
  (esES/esMX-locale-fix, debug-printregel, coffer-key-shards-popup), alle drie eindigend op een
  reactie van `twelveinchy` (het coffer-key-shards-draadje eindigt al sinds juni op een bedankje
  van de vraagsteller zelf — geen nieuwe vraag). Geen nieuw bericht sinds gisteren. MEASURED.

  **Hotfixes: geen nieuwe sectie sinds "October 16, 2026" — zelf opnieuw gelezen, niet overgenomen
  van de API-/PTR-/data-wachter van vandaag.** `news.blizzard.com/en-us/article/24307310/hotfixes-
  october-16-2026?nocache=20261020content`, volledige artikeltekst zelf gelezen: Dungeons and
  Raids/Labyrinth and Delves/Items/Labyrinth/Quests/Aqir Invasions/Classes/Delves-secties van 13
  t/m 16 okt byte-voor-byte dezelfde inhoud als al verwerkt op [2026-10-17]/[2026-10-18]/
  [2026-10-19]. Delves/Professions/Quests als losse categorieën: leeg in de nieuwste sectie, niets
  nieuws te vergelijken. Ook de "12.1.5 Known Issues"-forumpost (Linxy,
  `us.forums.blizzard.com/.../2381312?nocache=20261020content`, zelf gelezen, nog steeds "updated
  October 16 at 6:44pm PDT", geen update sinds): *"Valeera is taking more damage than intended"*
  staat er nog steeds zonder `fixed`-label — de op [2026-10-18] gemelde **[RAAKT ONS]**-vondst
  (`DELVE_TIP_LABYRINTH_BOSS`, `Locales/enUS.lua:3249`) blijft actueel en ongewijzigd: geen fix,
  geen tekstwijziging voorgesteld. Alle overige known-issues-punten staan nog op `fixed`. MEASURED.
  **[RAAKT ONS NIET]** op de hotfix-kant vandaag; de enige openstaande **[RAAKT ONS]** uit de
  hotfix-sectie zelf is de al bekende Valeera-healer-kwestie, ongewijzigd sinds gisteren.

  🔴 **De vondst, aangeleverd door de data-wachter van vandaag die de operationele kant al oppakte
  (`docs/PTR_12.0.7_DATA.md`, entry [2026-10-20], "Nebulous Voidcore Current Season Maximum-bug")
  — dit is mijn onafhankelijke check van de content-kant, niet een herhaling van zijn feit.**
  Blizzard (Drahtz, Community Manager, 15 okt 2026 15:43 PDT, zelf gelezen via de data-wachters
  bronnen) bevestigt dat spelers hun "Current Season Maximum" voor Nebulous Voidcores onterecht
  zagen stijgen/raar staan (bv. "5/2") nadat per ongeluk te veel toegekende Voidcores weer werden
  teruggedraaid, en dat er "working on a fix" is — geen fixdatum, nog niet gefixed.
  `grep -n "VOIDCORE_BODY" Locales/Codex.lua` → `CODEX_VOIDCORE_BODY` (enUS,
  `Locales/Codex.lua:107`) zegt letterlijk, over exact die balk: *"The bar 'Nebulous Voidcores
  transmuted: 1/1' shows how many Voidcores you have earned this season against the current
  maximum. Spending one does not free up room: you can only get another when the maximum goes up,
  **and it goes up by one at every weekly reset.**"* Dat is precies het mechanisme dat nu voor een
  deel van de spelers kapot staat — hun maximum ging niet netjes "+1 per week" maar sprong door de
  bug naar een afwijkende waarde. Onze tekst beschrijft het BEDOELDE mechanisme correct (geen
  harde tegenspraak — we claimen niet dat de bug niet bestaat), maar een speler die een kapotte
  teller ziet kan onze eigen uitleg nu lezen als "dan klopt de addon niet", terwijl het een
  Blizzard-bug is die zelf nog loopt. MEASURED (hotfix-bron van de data-wachter zelf nagelezen,
  `Locales/Codex.lua:107` zelf gelezen; `Modules/VaultAdvisor.lua:1074-1119`
  (`ns.GetVoidcoreBonusRollStatus`) en `Modules/BonusRollCapture.lua` gelezen — beide lezen de
  vault-sloten/roll-popup live van de client, geen eigen hardcoded max-telling, dus die twee
  bestanden zijn zelf niet geraakt). De vertaalde varianten (`Locales/Codex.lua` overige 6 talen,
  `Locales/esMX.lua`, `Locales/ruRU.lua`) dragen dezelfde `CODEX_VOIDCORE_BODY`-key met dezelfde
  strekking — niet woord-voor-woord op deze zin geverifieerd per taal, dat is vertaalkant, niet
  content-kant. **[RAAKT ONS]** — geen tekstfout, wel een momentopname die een mens kan overwegen
  tijdelijk aan te scherpen met een regel als "zie je een rare sprong in dit cijfer, dat is een
  bekende, nog lopende Blizzard-bug" zolang Drahtz' fix er niet is. Geen tekstwijziging zelf
  doorgevoerd.

  **Fabled Let Me Solo Him: Kindo'jan (achievement 64039) — deadline met een week verlengd
  (data-wachter, zelfde entry van vandaag).** Voor mijn lane: `grep -rn "64039"` repo-breed geeft
  alleen `Modules/MidnightAchList.lua:45` (een ID in een lijst, geen datum) en wat aan context in
  `Modules/AtalUtekProbe.lua` en `Modules/SeasonTransitionData.lua` (allemaal dev-comments, geen
  speler-tekst) — geen `grep` op "october 21"/"oct 21"/"21 oktober" in `Locales/enUS.lua` levert
  iets op. Geen geshipte speler-tekst noemt een specifieke einddatum voor deze achievement die nu
  fout zou zijn. MEASURED. **[RAAKT ONS NIET]** — de door de data-wachter gevonden fout zit in
  `docs/NEXT_SESSION.md` (een dev-aantekening, niet speler-tekst), buiten mijn bestand en al door
  hem gemeld.

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261020content
  (volledig gelezen via Exa) ·
  https://us.forums.blizzard.com/en/wow/t/midnight-1215-content-update-known-issues-and-information/2381312?nocache=20261020content
  (volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261020zz
  (JSON, via Exa) · `docs/PTR_12.0.7_DATA.md` entry [2026-10-20] (Voidcore-bug, Fabled-deadline) als
  aanleiding — feiten niet herhaald, zelf getoetst tegen geshipte MH-tekst · codebase:
  `Locales/Codex.lua:106-107`, `Modules/VaultAdvisor.lua:1074-1119`, `Modules/BonusRollCapture.lua`,
  `Modules/MidnightAchList.lua`, `Modules/AtalUtekProbe.lua`, `Modules/SeasonTransitionData.lua` —
  allemaal vandaag gelezen. Eén content-vondst (Voidcore-maximum-tekst), verder uitsluitend
  **[RAAKT ONS NIET]**. Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

---

- [2026-10-21] ✅ **Nieuwe hotfix-sectie "October 20, 2026" gelezen — acht items getoetst, geen
  tegenspraak; één oude mist-cap-claim bevestigd correct en al lang gefixed.** Vandaag is woensdag,
  dus de wekelijkse kaarten- (🃏) en consumables-check (🧪) worden overgeslagen.

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. gisteren).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261021zz2` (via
  Exa, JSON volledig gelezen, `pagination.totalCount: 8`): dezelfde drie draadjes als op 17-20 okt
  (esES/esMX-locale-fix, debug-printregel, coffer-key-shards-popup), alle drie eindigend op een
  reactie van `twelveinchy`. Geen nieuw bericht sinds gisteren. MEASURED.

  **Hotfixes: nieuwe sectie "October 20, 2026" — zelf gelezen, niet overgenomen van de API-/data-
  wachter van vandaag (beiden hebben deze sectie als operationeel/feitelijk feit al gelogd;
  dit is mijn onafhankelijke contradictie-check tegen geshipte MH-tekst).**
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261021content`,
  volledige artikeltekst zelf gelezen: sectie "October 20, 2026" staat nu bovenaan (Achievements,
  Labyrinth, Items, Player versus PvP, Quests), vóór "October 16, 2026". Achievements/Labyrinth/
  PvP-caps vallen buiten mijn lane (resp. al gelogd op [2026-10-20], geen content-claim, geen
  MH-currency-tracking) — zie hieronder. Delves en Professions als losse categorieën: leeg in de
  nieuwste sectie, niets te vergelijken.

  📌 **Positieve controle, repo-brede scope, zelfde run:** `grep -ri "RAID_BOSS_KITHIX_STEPS"` geeft
  treffers in `Modules/RaidCoachData.lua` en alle zeven taalvarianten van `Locales/RaidTips.lua`;
  `grep -i "weekly cap"` geeft een treffer in `Locales/enUS.lua:4290` (Coffer Key Shards, andere
  currency). Beide patronen vinden dus iets op deze schaal — de 0-treffers hieronder zijn gemeten
  afwezigheid.

  **Bevindingen:**
  - **Items — "Mistcrests are now uncapped."** Al gelogd als feit door de API-/data-wachter
    (`docs/API_WATCH.md`, `docs/PTR_12.0.7_DATA.md`, beide entry [2026-10-21]). Voor mijn lane: dit
    is GEEN nieuwe tegenspraak, en het is ook geen oude tegenspraak die nu pas zichtbaar wordt — de
    claim "crests hebben een weekly cap van ~100 per kleur" stond ooit in de Codex en in de
    crest-gids, maar is **al op 22 juli 2026 verwijderd** (`CHANGELOG_2111_1`, `Locales/enUS.lua:3870`:
    *"Fixed: the crest pages claimed a weekly cap of roughly 100 per colour. There is no such cap —
    the game reports none on any tier — and the claim was already removed from the English and Dutch
    guide text on 22 July. It was still there in the Codex in all seven languages... Gone everywhere
    now."*). Vandaag opnieuw gegrept op "weekly cap"/"season cap"/"~100" in `Locales/enUS.lua`: de
    enige treffer is `SHARDS_CAP_REACHED`/`ALT_TOOLTIP_SHARDS_WEEKLY` — Coffer Key Shards, een andere
    currency met een écht bestaande wekelijkse cap, geen Mistcrest. MEASURED (0 treffers op een
    Mistcrest-capclaim in geshipte tekst; de enige overgebleven "cap"-tekst over Mistcrest is een
    code-comment in `Modules/CurrencyAccount.lua:506-508` en `Modules/DawncrestGuide.lua:815-819` —
    beide dev-diagnostiek voor `/mh curscan`, niet speler-tekst, en beide lezen de cap live van de
    client dus breken niet). **[RAAKT ONS NIET]** — bevestigt dat deze hotfix een claim raakt die wij
    drie maanden geleden al correct hadden ingetrokken.
  - **Labyrinth — "Fixed an issue that could sometimes prevent the 'Fools and Curses' scenario from
    completing."** Andere bug dan de al op [2026-09-xx]/regel 2609 gelogde "Cursed Energy kon niet
    gecleansed worden"-fix (14 okt), zelfde scenario-naam. Onze naamloze roomtaak-tekst ("Cursed
    energy: kill the relic raiders... take 5 purple curse orbs to the cursed sarcophagus",
    `Locales/DelveTips.lua`/`Locales/enUS.lua` via `DELVE_TIP_LABYRINTH_ROOMS`) claimt nergens iets
    over afrondbaarheid. MEASURED (0 treffers op "Fools and Curses" of "completion" in die roomtekst,
    zelfde conclusie als de eerdere, zwakkere kandidaat-match). **[RAAKT ONS NIET]**
  - **Labyrinth — "Fixed an issue where Spirit Conduit Loa powers could be used during Kindo'jan's
    fight."** Een exploit-fix (Loa-boons tijdens de baasfight gebruiken kon niet de bedoeling zijn).
    `CODEX_LABYRINTH_BODY`/`PATCH_12_1_5_TACTICS_DRAFT_2026-10-08.md:55` beschrijven de Loa-Spirit
    Conduits generiek ("4 per run, elke boon duurt 2 minuten, gebruik hem meteen") zonder claim over
    wél/niet-bruikbaar tijdens Kindo'jan zelf. MEASURED (`grep -i "spirit conduit"` repo-breed: alleen
    de generieke beschrijving, geen uitzondering voor de baasfight die nu zou kloppen of niet
    kloppen). **[RAAKT ONS NIET]**
  - **Items — Ancient Hash'ey Battle Art-enchants kunnen nu toegepast worden op "Warbound Until
    Equipped"-items.** Andere bug dan de al op regel 2616 gelogde itemlevel-fix (334→344, 15 okt).
    `CODEX_LABJOURNEY_BODY` (`Locales/Codex.lua:173`) noemt de vier enchants bij naam en hun scope
    ("work in every delve, not only here"), maar zegt niets over Warbound-items of op welke
    itemtypes ze toe te passen zijn. MEASURED (0 treffers op "Warbound" in de buurt van "Hash'ey" in
    de hele repo). **[RAAKT ONS NIET]**
  - **Items — "The Void Eruption effect on Kith'ix's armor pieces can no longer hit targets you
    aren't in combat with."** ⚠️ Naamcollision gecontroleerd: "Void Eruption" is ook de 12.0.0-naam
    waarvan onze Priest-keybindmodule weet dat hij is hernoemd naar "Voidform"
    (`Modules/KeybindRoles_Priest.lua:186-196`) — andere context, geen overlap met dit item-effect.
    `RAID_BOSS_KITHIX_STEPS`/`_TANK`/`_HEALER`/`_DPS` (`Locales/RaidTips.lua:104-111`, zeven
    taalvarianten) noemen uitsluitend losse `{SPELL:id}`-links voor Kith'ix' eigen aanvallen — geen
    "Void Eruption" en geen claim over een armor-effect. MEASURED (0 treffers op "Void Eruption" in
    de Kith'ix-tips zelf; de enige twee treffers in de repo zijn de Priest-naamsverandering en deze
    hotfix-tekst). **[RAAKT ONS NIET]**
  - **Quests — "The furbolgs required for the quest 'Not Quite Nalorakk' have returned from their
    hibernation."** 0 treffers op "Not Quite Nalorakk" repo-breed. Onze enige furbolg-tekst,
    `DELVE_CHAT_ATAL_AMAN_ROUTE` ("Ritual: rescue furbolgs..."), is een Atal'Aman-**delve**-routestap,
    geen overworld-quest — andere content, geen naam- of ID-overlap gevonden. MEASURED.
    **[RAAKT ONS NIET]**
  - **Quests — "Fixed an issue where spending Nebulous Voidcores on non-raid sources would not
    grant credit towards completing the 'A Nebulous Endeavour' tutorial quest."** Andere bug dan de
    op [2026-10-20] gelogde "Current Season Maximum"-sprong (ook Voidcore-gerelateerd, maar een
    missende questcredit in plaats van een kapotte teller). `Modules/BonusRollCapture.lua`
    (`ns.GetVoidcoreBonusRollStatus`-achtige lezing) en `Modules/VaultAdvisor.lua:1074-1119` lezen de
    bonusroll-status live van de client-popup; geen van beide hardcodet een claim over welke
    bron (raid/non-raid) meetelt voor een tutorial-quest. `grep -i "nebulous endeavour"` repo-breed:
    0 treffers, dus deze quest staat nog nergens in MH's eigen data. MEASURED. **[RAAKT ONS NIET]**
  - **Quests — "Resolved an issue where the Skardyn Behemoth could become unattackable, preventing
    completion of 'Draw Its Ire.'"** Dezelfde questreeks die de PTR/roadmap-wachter vandaag al als
    bekend open bugmeldingsthema noemde (`docs/PTR_12.1_WATCH.md`) — deze hotfix IS de fix. 0
    treffers op "Skardyn" of "Draw Its Ire" repo-breed: geen bestaande MH-tracker voor deze
    questreeks. MEASURED. **[RAAKT ONS NIET]**
  - **Quests — "Fixed an issue that prevented the completion of the Voidstorm quest 'To Be
    Changed'."** Vermoedelijk een (nog) niet-herdoopte placeholder-questnaam van Blizzard zelf, niet
    een naam die wij zouden kunnen dragen. 0 treffers op "To Be Changed" repo-breed; onze Voidstorm-
    teksten (`Modules/DelverCallData.lua`, `Modules/Rares.lua`, `Modules/EventInfoData.lua`) noemen
    delves, rares en events bij hun eigen naam, geen enkele quest met deze placeholder-titel.
    MEASURED. **[RAAKT ONS NIET]**
  - **Player versus PvP — Conquest/Bloody Tokens ongecapt, nieuwe "Spoils of War"-buff, nieuwe
    Venomous Equipment Chest bij Irissa Bloodstar.** Al gelogd door de API-wachter als buiten zijn
    terrein; voor mijn lane: `grep -i "conquest\|bloody token\|irissa\|spoils of war"` in
    `Modules/CurrencyGuide.lua` en `Modules/CurrencyAccount.lua`: 0 treffers in beide — MH tracked
    geen PvP-valuta's. De losse naam "Irissa" in `Modules/DelveTipMarkup.lua:164` is een coördinaat-
    label voor een NPC in een andere context (delve-markup), niet deze quartermaster. MEASURED.
    **[RAAKT ONS NIET]**

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-16-2026?nocache=20261021content
  (volledig gelezen via Exa, sectie "October 20, 2026") ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261021zz2
  (JSON, via Exa) · codebase: `Locales/enUS.lua` (grep + gerichte reads rond 3870, 4290, 3100, 3804),
  `Modules/CurrencyAccount.lua:495-520`, `Modules/DawncrestGuide.lua:780-849`, `Locales/DelveTips.lua`,
  `Locales/Codex.lua:173`, `Modules/RaidCoachData.lua:115-146`, `Locales/RaidTips.lua:104-111`,
  `Modules/KeybindRoles_Priest.lua:186-196`, `Modules/BonusRollCapture.lua`,
  `Modules/VaultAdvisor.lua:1074-1119`, `Modules/DelverCallData.lua`, `Modules/Rares.lua`,
  `Modules/EventInfoData.lua`, `Modules/CurrencyGuide.lua`, `Modules/DelveTipMarkup.lua:164` —
  allemaal vandaag gelezen. Acht content-items getoetst, alle acht **[RAAKT ONS NIET]** (één ervan
  bevestigt een drie maanden oude correctie, geen nieuwe actie). Geen actiepunt dat ík oppak — ik
  rapporteer, een mens beslist.

- [2026-10-22] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-21]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261022b`
  (en `&nocache=20261022c` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Alle drie de draadjes (esMX-locale `user_uvqy5939hswhgduu`, MrsBoojiePanda's
  debug-regel, gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog steeds een
  reply van `twelveinchy`; geen nieuwe reacties sinds [2026-10-21]. MEASURED. **[RAAKT ONS NIET]** — geen
  actiepunt vandaag.

- [2026-10-22] 🔴 **Eén echte content-vondst: Blizzards 21-okt-fix "praat met Kinduru in De Empire's
  Rest om het Labyrinth te verlaten tijdens het Kindo'jan-scenario" lijkt precies de bug te zijn die onze
  eigen "0 levens"-tip van gisteravond met een omweg (het touw bij de ingang) oplost — en de data-wachter
  miste de link omdat hij alleen in `Modules/` zocht, niet in `Locales/`.**
  MEASURED, zelf gelezen (`news.blizzard.com/en-us/article/24307310/hotfixes-october-21-2026?nocache=20261022b`,
  via Exa — nog steeds de nieuwste sectie, geen sectie van 22 okt gevonden): sectie **Labyrinth**, citaat:
  *"Players can now speak to Kinduru in De Empire's Rest antechamber to leave the labyrinth while on the
  Kindo'jan scenario."* "De Empire's Rest" is geen Blizzard-naam die wij verzinnen — het is onze EIGEN,
  al langer gemeten naam voor het gebied vóór en tijdens de Kindo'jan-fight
  (`docs/PATCH_12_1_5_TACTICS_DRAFT_2026-10-08.md:95`: *"Heart / Enemy / Soul of the Labyrinth (3444, 3678) |
  De Empire's Rest → Den'Zara → Kindo'jan"*; ook `docs/labyrinth_run_2026-10-19/README.md` rij 10 en
  `report_D.md`/`report_E.md`, alle drie al vóór vandaag geschreven).
  Onze eigen tip, geschreven gisteravond (`Locales/enUS.lua:3367`, `DELVE_TIP_LABYRINTH_BOSS`, commit
  `31c734d`): *"Out of lives before he dies? Normally the run ends and you are sent to the treasure room
  (Rob, 15 Oct). Sometimes it does not: you keep coming back with 0 lives and Kinduru is gone. Kinduru's
  toy that ends a run did nothing either (Carola, 21 Oct). What works: walk back to the start of the
  Labyrinth and click the coiled rope by the closed door."* — hetzelfde symptoom (Kinduru weg, toy doet
  niets, vastzitten met 0 levens), gemeten door Carola op dezelfde dag als deze hotfix. `docs/NEXT_SESSION.md:32-36`
  bevestigt: *"Geen hotfix over 0 levens gevonden (mh-research); spelers melden dezelfde fout al sinds
  18 okt."* — die hotfix was er dus kennelijk al, alleen nog niet gevonden toen dat geschreven werd.
  **INFERRED, niet GEMETEN in het spel:** dat dit dezelfde bug is die de hotfix fixt — de locatienaam en
  het symptoom passen exact, maar niemand heeft nog geprobeerd of Kinduru nu weer in De Empire's Rest
  staat en praten met hem écht werkt. Als dat klopt, is onze "loop terug naar het touw"-omweg sinds 21 okt
  misschien niet meer de snelste (of enige) uitweg — maar het touw blijft werken voor wie de hotfix nog
  niet heeft, of liever niet test. **Ik verander niets; een mens besluit of en hoe de tip wordt aangepast,**
  en of Rob/Carola het bij een volgende 0-levens-situatie wil uitproberen voordat hij terugloopt naar het
  touw.
  📌 **Waarom dit de moeite van het hele-boom-doorzoeken waard was:** de data-wachter noemde "Kinduru" vandaag
  ook (`docs/PTR_12.0.7_DATA.md`), maar zocht alleen in `Modules/` en concludeerde "niets over scenario-exits,
  geen bestaande claim die dit raakt" — waar, voor zover het zoekterrein ging; `Modules/` heeft zo'n claim
  niet. De claim staat in `Locales/enUS.lua`, buiten zijn zoekterrein. Zelfde patroon als de gewaarschuwde
  val: een leeg zoekresultaat op de verkeerde schaal bewijst niets over de juiste schaal.
  Verder in dezelfde sectie (Labyrinth/Items/PvP), alle **[RAAKT ONS NIET]** — geen bestaande MH-tekst die
  deze claims tegenspreekt (full-tree grep op `Locales/` + `Modules/` + `docs/`; positieve controle: dezelfde
  zoekmethode vond moeiteloos de Kinduru-vondst hierboven, mist dus geen content die er wél staat):
  - *"Fixed an issue where L00T RAID-R Minis could not be used in a group inside the labyrinth."* — andere
    bug dan de al op [2026-10-16] gelogde "kon maar één keer gebruikt worden"-fix (regel 2825). Onze teksten
    (`Config.lua:29`, `Modules/DelveItemBrokers.lua`, `Modules/DelveItemsPopup.lua`, alle locale-strings)
    claimen nergens iets over groepsgebruik. MEASURED (0 treffers op "group" bij RAID-R Mini).
  - *"The lever to start 'A Golden Opportunity' can now be used by players level 80 and above."* — onze
    tekst (`Locales/enUS.lua:3366`, `DELVE_TIP_LABYRINTH_ROOMS`: *"A Golden Opportunity: pull the golden
    lever, then loot the room..."*) noemt geen levelvereiste. MEASURED (0 treffers op "level 80" of "level
    75" bij Golden Opportunity in de hele repo).
  - *"Players can now hold up to 4 stacks of the Carrying a Jan'alai Tear buff at a time (was 1)."* —
    al gemeld door de API-/data-wachter vandaag; onze Containment Breach-stap
    (`docs/PATCH_12_1_5_TACTICS_DRAFT_2026-10-08.md:86`; speler-tekst in `Locales/enUS.lua:3366` noemt
    "click a Jan'alai Tear" zonder aantal) claimt geen trip-aantal. MEASURED.
  - *"Fixed an issue ... that could cause the Pit Boss to despawn when it left combat, preventing
    [Returning the Bounty] from completing."* — andere despawn-bug dan de al op [2026-10-16] gelogde
    spawn-bug (regel 2796-2798). Onze tekst (`Locales/enUS.lua:3366`, Returning the Bounty-regel) claimt
    niets over despawnen. MEASURED.
  - *"Fixed an issue where the Seriously Sharp Seashell effect from Gebbo's Bottomless Bag could break
    stealth and invisibility effects."* — 0 treffers op "Seashell" of "Bottomless Bag" in de hele repo; de
    enige "Gebbo" in onze data is Trader Gebbo, een andere entiteit (raid-boss in The Lost Explorers,
    `Modules/RaidCoachData.lua:248`). MEASURED, geen overlap.
  - *"Fixed an issue where Jan'thrazet, the Soul Fang could sometimes fail to trigger reliably... for
    healers."* — 0 treffers op "Jan'thrazet" of "Soul Fang" in de hele repo: deze mob heeft geen MH-tip.
    MEASURED.
  - *"Fixed an issue preventing Nebulous Voidcache bonus roll item list previews from updating... This was
    only a display issue and did not affect which items a character was eligible for."* — 0 treffers op
    "Voidcache" in `Locales/` of `Modules/`; `Modules/BonusRollCapture.lua` en `Modules/VaultAdvisor.lua`
    lezen de bonusroll-status live van de client-popup, claimen niets over previewgedrag. MEASURED.
  - *Priest Holy — "Sanctified Ground applying to allies would interrupt channeled spells such as Divine
    Hymn."* — een PvP-talentinteractie; onze Divine-Hymn-teksten (`Modules/KeybindRoles_Priest.lua:140`,
    `Modules/HealerCooldowns.lua:158`, `Modules/GroupPlan.lua:282`) noemen Sanctified Ground nergens en
    claimen geen PvP-synergie. MEASURED.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-21-2026?nocache=20261022b
  (volledig gelezen via Exa) · codebase: `Locales/enUS.lua` (grep + gerichte read rond 3355-3370),
  `docs/NEXT_SESSION.md:1-54`, `docs/PATCH_12_1_5_TACTICS_DRAFT_2026-10-08.md:86,91,95`,
  `docs/labyrinth_run_2026-10-19/README.md`, `docs/PTR_12.0.7_DATA.md` (vergeleken, niet overgenomen),
  `Config.lua:29`, `Modules/DelveItemBrokers.lua`, `Modules/DelveItemsPopup.lua`, `Modules/RaidCoachData.lua:248`,
  `Modules/BonusRollCapture.lua`, `Modules/VaultAdvisor.lua`, `Modules/KeybindRoles_Priest.lua:140`,
  `Modules/HealerCooldowns.lua:158`, `Modules/GroupPlan.lua:282` — allemaal vandaag gelezen. Negen
  content-items getoetst, één **[RAAKT ONS]** (de Kinduru/De-Empire's-Rest-vondst), acht **[RAAKT ONS NIET]**.
  Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-24] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-22]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261024c`
  (en `&nocache=20261024d` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Alle drie de draadjes (esES/esMX-locale `user_uvqy5939hswhgduu`, nu
  zelf omgerekend MEASURED: `1791322444427`→2026-10-06 21:34 UTC, reply `twelveinchy`
  `1791351710373`→2026-10-07 05:41 UTC; MrsBoojiePanda's debug-regel; gadrinonturalyon's
  coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog steeds een reply van `twelveinchy`; geen
  nieuwe reacties. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt vandaag, geen concept-antwoord nodig.

- [2026-10-24] 🟡 **Eén nieuwe hotfix-sectie sinds [2026-10-22] ("October 23, 2026"), zes regels in
  Dungeons/Classes/Hallow's End/Items/Labyrinth getoetst tegen onze tips — vijf duidelijk
  [RAAKT ONS NIET], één met een onopgeloste vraag die ík niet kan sluiten: welke van TWEE spell-ID's die
  wij aan Nibbles toeschrijven "Fel Spray" is.**
  MEASURED, zelf gelezen (`news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261024c`,
  via Exa — dezelfde pagina als de data-/API-wachter vandaag al citeerden, hier zelf opnieuw gelezen voor
  mijn eigen lane): secties **Classes**, **Dungeons**, **Hallow's End**, **Items** en **Labyrinth**. De
  Quests/Professions-secties ontbreken in deze batch — niets te toetsen daar.

  - **Dungeons — Den of Nalorakk:** *"Addressed an issue where Nalorakk's Echoing Maul can sometimes
    happen in the wrong location."* `Modules/HazardData.lua:105` noemt spell **1242887** ("Echoing
    Maul") als generieke GTFO-stijl grond-hazard voor encounter 2825 (Den of Nalorakk), zonder claim over
    wáár hij verschijnt. Onze eigen fight-tekst (`Locales/DungeonTips.lua:151`, `DGN_TIP_DN_NALORAKK_STEPS`)
    noemt Echoing Maul/1242887 niet eens met naam — de vijf stappen gaan over Marks, Echoes, het schild en
    Forceful Slam, geen enkele claimt een locatie voor deze specifieke aanval. MEASURED (0 treffers op
    "Echoing Maul" buiten `HazardData.lua`, positieve controle: dezelfde full-tree grep vindt wél 1242887
    zelf en de 14 andere Nalorakk-spell-ID's in diezelfde tabel). **[RAAKT ONS NIET]** — een bugfix op
    een locatie die wij niet claimen.
  - **Dungeons — Murder Row:** *"Addressed an issue where Nibbles' Fel Spray can hit targets outside of
    the intended area."* 🔴 **Hier loopt onze eigen data uit elkaar, en dat wil ik melden, niet
    gladstrijken.** `Modules/HazardData.lua:91` noemt spell **1253813** met het commentaar "Fel Spray
    (Nibbles)" — GEMETEN via Rob's eigen client (18 aug, tooltip), onderdeel van de generieke
    hazard-lijst voor heel Murder Row (encounter 2813). Onze Kystia-fighttips
    (`Locales/DungeonTips.lua:102` `DGN_TIP_MR_KYSTIA_STEPS` stap 4 en `:107` `DGN_TIP_MR_KYSTIA_TANK`)
    noemen daarentegen spell **1253811** — "Nibbles' {SPELL:1253811} cone" en het vuur dat hij op de
    grond achterlaat — zonder dat wij ooit de clientnaam van 1253811 hebben vastgesteld. `grep -rn
    1253811\|1253813` over de hele boom geeft alleen deze twee plekken, in geen enkel bestand samen.
    **INFERRED, niet GEMETEN:** ik weet niet of 1253811 en 1253813 dezelfde aanval zijn onder twee
    moeilijkheidsgraad-ID's (vaak zo in WoW), of twee losse Nibbles-aanvallen die wij allebei los hebben
    opgepikt. Wat ik wél met zekerheid kan zeggen: onze instructie ("blijf uit de kegel en het vuur op de
    grond") is een gedragsinstructie, geen claim over een specifieke straal of gebied — een hotfix die het
    trefgebied van Fel Spray nauwkeuriger maakt (zodat het NIET meer buiten het bedoelde gebied raakt)
    spreekt die instructie dus niet tegen, welke van de twee ID's het ook is. **[RAAKT ONS NIET]** voor de
    tip zelf, maar de dubbele toeschrijving (1253811 vs 1253813, allebei "Nibbles") is iets voor een mens
    om ooit in-game te ontwarren — ik verander niets.
  - **Hallow's End — Neighborhoods:** *"Players can now exit combat with the Shade of Seabreaker
    Skoloth."* Jaarlijks feestdag-event, geen Midnight-12.1-koppeling. `grep -rni
    "hallow\|seabreaker\|skoloth"` over de hele boom geeft **nul** treffers in `Locales/` en als enige
    hit in `Modules/` de naam "Horseman's Hallowed Bulwark" (`Modules/TradingPost.lua:216`) — een Trading
    Post-cosmeticaset, een andere "Hallowed" dan dit event. MEASURED, positieve controle via de
    "Hallowed Bulwark"-treffer in dezelfde zoekvorm. **[RAAKT ONS NIET]**.
  - **Items:** *"Fixed an issue that caused items upgraded with Ascendant Venomstones to have incorrect
    item levels."* De data-wachter toetste dit vandaag al tegen `Modules/TrackCeiling.lua` en concludeerde
    "vermoedelijk raakt ons niet" — ik heb dat ONAFHANKELIJK vanuit mijn eigen lane nagelopen (niet alleen
    overgenomen) door te lezen wát `ns.GetVenomstoneSteps()` (`Modules/TrackCeiling.lua:179-197`) de
    speler laat zien: track-namen en huidig/max-trackniveau (bv. "Hero 4/8" via
    `TRACKCEIL_VENOM_CAND_FMT`), nooit een los itemlevel-getal. `ns.GetVenomstoneStatus()`
    (`Modules/TrackCeiling.lua:158-173`) leest `C_Item.GetItemCount` en trackID's, geen itemlevel-API.
    MEASURED. **[RAAKT ONS NIET]** — bevestigd vanuit een tweede hoek, geen nieuwe twijfel.
  - **Labyrinth:** *"Shorter character models will no longer fall through floor when respawning in
    Jan'alai's Refuge."* Een clientbug over modelgrootte/respawn, geen gameplay-claim. Onze content over
    Jan'alai's Refuge is uitsluitend coördinaten (`Modules/DelveChestData.lua:115-118,146`, vier
    kistlocaties) en de Hexmask-locatie (`Modules/LabyrinthHexmask.lua:31`) — geen van beide claimt iets
    over vloeren of respawnen. MEASURED (0 treffers op "fall through"/"respawn" in combinatie met "Refuge"
    in de hele boom). **[RAAKT ONS NIET]**.
  - **Classes — Warlock:** *"Fixed issues that caused some warlock summons and Diabolic Occuli to
    sometimes incorrectly target enemies outside of combat"* (Shadows of Nath'reza, Dominion of Argus,
    Diabolist-summons). Dit raakt gedrag buiten combat, geen rotatie-advies. Onze twee Diabolist-kaarten
    (`Locales/enUS.lua:1990` `PLAYCARD_266_HERO1`, `:2008` `PLAYCARD_267_HERO2`) noemen Ruination en
    Pit Lord-timing, geen van beide noemt summon-targeting of de genoemde talenten/pets. MEASURED (0
    treffers op "Nath'reza"/"Dominion of Argus"/"Diabolic Occuli" in `Locales/`; de enige "Diabolist"-
    treffer buiten de twee kaarten is een spec-ID-naamtabel, `Modules/VaultAdvisorData.lua:1018`, niet
    gedrag). **[RAAKT ONS NIET]**. De Enhancement/Cooldown-Manager-regel in dezelfde Classes-sectie is al
    getoetst door de API-wachter (`docs/API_WATCH.md:7091`) op zíjn terrein; ik doe dat niet opnieuw.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261024c
  (volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261024c
  (en `&nocache=20261024d`, via Exa) · codebase: `Modules/HazardData.lua:91,105`,
  `Locales/DungeonTips.lua:102,107,151`, `Modules/MechanicNameProbe.lua:54-55`,
  `Modules/DungeonRosterData.lua:105,113,122`, `Modules/TradingPost.lua:216`,
  `Modules/TrackCeiling.lua:140-243`, `Modules/CharacterSidePanel.lua:170-173`,
  `Modules/MidnightCodexData.lua:505`, `Modules/DelveChestData.lua:115-118,146`,
  `Modules/LabyrinthHexmask.lua:19,31`, `Locales/enUS.lua:1990,2008`, `Modules/VaultAdvisorData.lua:1018`
  — allemaal vandaag gelezen. Zes content-items getoetst, alle zes **[RAAKT ONS NIET]**, met één
  onopgeloste dataknoop (1253811 vs 1253813) die ik meld in plaats van zelf te beslissen. Vandaag is geen
  maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen. Geen actiepunt dat ík
  oppak — ik rapporteer, een mens beslist.

- [2026-10-25] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-24]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261025a`
  (en `&nocache=20261025b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als op [2026-10-24] (esES/esMX-locale
  `user_uvqy5939hswhgduu`, reply-id `8510682`; MrsBoojiePanda's debug-regel, reply-id `8483898`;
  gadrinonturalyon's coffer-key/3D-model-verzoek) hebben als nieuwste bericht nog steeds een reply van
  `twelveinchy`. Voor het geneste gadrinonturalyon-draadje expliciet uitgerekend: reply `8095337`
  (`twelveinchy`, `1782157289840` ms) ligt NA gadrinonturalyon's eigen laatste bericht `8092133`
  (`1782075006067` ms) — dus ook daar is de maintainer het laatste woord, niet alleen qua positie in de
  boom maar qua tijdstip. MEASURED: alle id's en timestamps zijn byte-identiek aan [2026-10-24]; geen
  nieuwe reacties. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

- [2026-10-25] ✅ **Geen nieuwe hotfix-sectie: nieuwste blijft "October 23, 2026", zelfde datum als
  [2026-10-24] al meldde — zelf opnieuw gelezen, niet overgenomen van de API-/PTR-wachter van vandaag
  (die onafhankelijk tot dezelfde datum kwamen).** MEASURED:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261025a` via Exa, volledig
  gelezen. De pagina toont in volgorde October 23 → October 21 → October 20, geen 24e of 25e sectie.
  **Anti-cache-controle:** de getoonde October-23-sectie bevat byte-voor-byte dezelfde zes regels
  (Classes/Shaman/Warlock, Dungeons/Den of Nalorakk/Murder Row, Hallow's End/Neighborhoods,
  Items/Venomstones, Labyrinth) als al op [2026-10-24] getoetst — niet ouder dan wat gisteren al gelogd
  stond, dus geen cache-val; de Professions- en Quests-secties ontbreken nog steeds in deze batch, net als
  gisteren. Geen nieuwe content om tegen onze teksten te toetsen, dus geen nieuwe grep-ronde nodig.
  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.
  **[RAAKT ONS NIET]** — geen actiepunt, een mens hoeft niets te beslissen.

- [2026-10-26] ✅ **Geen nieuwe hotfix-content sinds 23 okt (zelf herbevestigd); CurseForge
  ongewijzigd. Vandaag is maandag: de wekelijkse kaarten- en consumables-check liepen mee, geen van
  beide leverde een wijziging op.**

  💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v. [2026-10-25]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261026e` (en
  `&nocache=20261026f` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`; MrsBoojiePanda's debug-printregel, reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`)
  hebben als nieuwste bericht nog steeds een reactie van `twelveinchy` — ids en timestamps
  byte-identiek aan [2026-10-25]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

  **Hotfixes: nieuwste blijft "October 23, 2026" — zelf opnieuw gelezen, niet overgenomen van de
  API-/PTR-/data-wachter van vandaag (die onafhankelijk tot dezelfde datum kwamen).** MEASURED:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261026e` via Exa,
  volledig gelezen. Dezelfde zes regels (Classes/Shaman/Warlock, Dungeons/Den of Nalorakk/Murder
  Row, Hallow's End/Neighborhoods, Items/Venomstones, Labyrinth) als al tot in detail getoetst op
  [2026-10-25] (zes content-items, alle zes **[RAAKT ONS NIET]**, met de ene onopgeloste dataknoop
  1253811 vs 1253813 nog steeds onopgelost en nog steeds een zaak voor een mens, niet voor mij).
  Niets nieuws te vergelijken, dus geen nieuwe grep-ronde.

  🃏 **Kaarten:** Eerste keer dat deze check weer draait sinds [2026-10-19] (de vorige maandag). Van
  de 40 kaarten in `Modules/PlayCards.lua` missen er nog steeds dezelfde 12 een `rechecked`-aantekening
  sinds hun bron-datum (Frost Mage 64, Fury Warrior 72, Feral Druid 103, Guardian Druid 104, Survival
  Hunter 255, Assassination Rogue 259, Outlaw Rogue 260, Subtlety Rogue 261, Restoration Shaman 264,
  Demonology Warlock 266, Devastation Evoker 1467, Augmentation Evoker 1473) — niemand heeft ze sinds
  vorige week bijgewerkt; dat is ook niet mijn taak, alleen rapporteren. Vier Icy Veins-pagina's
  opnieuw gelezen (`?nocache=20261026`): Frost Mage, Restoration Shaman en Demonology Warlock (alle
  drie uit die groep van 12) staan **nog steeds** op "Last Updated: Oct 12, 2026 - 4:30 PM (13d ago)"
  — exact de datum die vorige week al als "relabel voor 12.1.5, geen echte wijziging" werd vastgesteld,
  nu 14 dagen later nog ongewijzigd. Ook Retribution Paladin (70, wél "rechecked 3 okt") staat nog op
  diezelfde Oct-12-datum, dus de groep van 28 al-"rechecked" kaarten loopt sindsdien evenmin uit de pas.
  MEASURED voor deze 4.
  Twee van de 12 hadden wél een verser gedateerde bron dan Icy Veins: Method.gg voor Feral Druid (103,
  ons: "Method 1 Oct", nu "Last Updated: 16th Oct, 2026") en voor Survival Hunter (255, ons: "Method 3
  Sep", nu "14th Oct, 2026"); Wowhead voor Survival Hunter ook ("Wowhead 23 Sep" → "2026/10/13"). Alle
  drie **volledig gelezen**, niet alleen de datum. Feral Druid: Method's huidige opener (Prowl → Tiger's
  Fury → Rake → Berserk → Feral Frenzy → Rip → Convoke → Ferocious Bite) en prioriteit (Tiger's
  Fury/Berserk/Feral Frenzy/Convoke op cooldown, dan Ferocious Bite op 5 Combo Points, dan Rip in
  pandemic, dan Rake/Shred als builders) komt overeen met onze eigen stappen (`Locales/enUS.lua:1809-
  1825`, `PLAYCARD_103_*`): S1 (Berserk+Tiger's Fury+Convoke samen), S2 (Tiger's Fury op cooldown,
  Feral Frenzy erbinnen), S3 (Rake/Rip onderhouden, Rip op 5 CP), S4 (Ferocious Bite op 5 CP + 50
  Energy), S5 (Shred als builder) — **geen wijziging nodig**. Survival Hunter: Wowheads huidige
  prioriteit (Hunter's Mark → Kill Command op Howl-beast → Wildfire Bomb/Boomstick/Raptor Swipe op
  Tip-of-the-Spear-stack → Raptor Strike → Kill Command) en Method's opener (inclusief spell
  **Boomstick**, spell-ID **1261193** — zelf opgezocht op Wowhead, komt overeen met `PLAYCARD_255_S3`'s
  `{SPELL:1261193}`) kloppen met onze kaart (`Locales/enUS.lua:1939-1943`, `PLAYCARD_255_S1`-`S4`); de
  enige afwijkende naam in Method's tekst, "Flamefang Pitch", is zelf opgezocht en bestaat niet meer
  sinds Season 2 (patch 12.1.0, warcraft.wiki.gg: "Removed" 11 aug 2026) — Method's eigen tekst is daar
  zelf verouderd, wij noemen die spell nergens, dus geen actie. **Geen van deze twee kaarten hoeft
  gewijzigd te worden.**
  Budget-grens: de overige 34 kaarten (de 28 "rechecked 3 okt" minus de hierboven gecontroleerde
  Retribution Paladin, plus de resterende 7 van de 12 zonder recheck: Fury Warrior, Guardian Druid,
  Assassination Rogue, Outlaw Rogue, Subtlety Rogue, Devastation Evoker, Augmentation Evoker) zijn deze
  week **niet gecontroleerd** — niet als "nog vers" gerapporteerd, gewoon niet bekeken. Geen
  class-hotfix deze week die knopvolgorde of drempels raakt buiten de twee al in het hoofdbericht
  getoetste items (Shaman Enhancement Cooldown-Manager-weergave, Warlock summon-targeting buiten
  combat) — beide **[RAAKT ONS NIET]**, geen van beide is een rotatiewijziging.

  🧪 **Consumables:** `python tools/check_consumables.py` liep (report-only), **alle 39 specs** faalden
  met `Tunnel connection failed: 403 Forbidden` (egress-proxy blokkeert Python urllib naar icy-veins.com,
  zelfde bekende beperking als eerdere maandagen). MEASURED. Uitgeweken naar Exa `web_fetch_exa`
  (`?nocache=20261026`), maar dit keer een steekproef van **6 van de 39** gems-enchants-consumables-
  pagina's in plaats van alle 39 (budget, na de uitgebreide kaarten-check hierboven): Blood Death
  Knight, Restoration Druid, Frost Mage, Brewmaster Monk, Protection Paladin, Outlaw Rogue — bewust
  gespreid over tank/healer/dps en melee/caster. Alle zes staan nog op **"Last Updated: Oct 12, 2026 -
  4:30 PM (13d ago)"**, dezelfde datum als `data/consumables_wowhead.json`'s `patchedSince` al noemt —
  geen van de zes is sindsdien bijgewerkt. De twee bekende afwijkingen in deze steekproef kwamen overeen
  met wat al bekend is: Protection Paladin noemt zelf "Flask of the Shattered Sun" (wij: Flask of the
  Blood Knights — 12 okt met 3 bronnen nagekeken, ongewijzigd) en Outlaw Rogue noemt zelf "Potion of
  Recklessness" (wij: Light's Potential als hoofdkeuze, Recklessness als alternatief — ongewijzigd).
  MEASURED voor deze 6. De overige **33 specs zijn deze week niet gecontroleerd** (alle specs uit
  `data/vault_stat_catalog.json` behalve de 6 hierboven) — niet als "actueel" gerapporteerd, simpelweg
  niet bekeken. Geen hotfix/patch van de afgelopen week die een consumable toevoegt of wijzigt (zelfde
  drie hotfix-secties als in het hoofdbericht, geen consumable-vermelding erin).

  Bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261026e
  (volledig gelezen via Exa) ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261026e
  (en `&nocache=20261026f`, via Exa) · 4 Icy Veins class-guide-pagina's + Method.gg (Feral Druid,
  Survival Hunter) + Wowhead (Survival Hunter rotation- en abilities-talents-gids) + de Wowhead-
  spellpagina 1261193 (Boomstick) en de Flamefang-Pitch-opzoekactie (warcraft.wiki.gg), allemaal via
  Exa met `?nocache=20261026` — voor de kaarten-check · `python tools/check_consumables.py` (403
  Forbidden) + 6 Icy Veins gems-enchants-consumables-pagina's (`?nocache=20261026`) voor de
  consumables-check · codebase: `Modules/PlayCards.lua:62-364`, `Locales/enUS.lua:1809-1825,1938-1952`,
  `data/vault_stat_catalog.json`, `data/consumables_wowhead.json` — allemaal vandaag gelezen. Geen
  actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-27] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-26]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261027a`
  (en `&nocache=20261027b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`; MrsBoojiePanda's debug-printregel, reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`)
  hebben als nieuwste bericht nog steeds een reactie van `twelveinchy` — ids en timestamps
  byte-identiek aan [2026-10-26]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-10-27] ✅ **Nieuwe hotfix-sectie "October 26, 2026" gelezen, vijf content-items getoetst —
  geen enkele raakt ons, bevestigd via twee onafhankelijke bronnen.** MEASURED:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261027a` via Exa,
  volledig gelezen; toont nu een sectie "October 26, 2026" boven "October 23, 2026" (de datum die
  [2026-10-26] nog als nieuwste meldde) — nieuwer dan wat gisteren al gelogd stond, dus geen
  cache-val. Onafhankelijk bevestigd via `bluetracker.gg/wow/topic/us-en/2382684-...-october-26/`
  (**MEASURED via search, niet zelf gelezen** voor dit exemplaar): dezelfde vier regels woordelijk
  terug, met post `#135` op `Oct. 27, 2026, 1:01 a.m.` — dat tijdstip verklaart ook waarom
  [2026-10-26]'s run hem nog niet zag. De API-wachter van vanochtend zag dezelfde batch
  onafhankelijk (`docs/API_WATCH.md:7424-7462`) en wees de drie Labyrinth-regels en de Hallow's
  End-kistregel al expliciet aan deze wachter toe — hieronder zelf getoetst, niet overgenomen.

  1. **Shaman Enhancement — Voltaic Blaze raakt nu ook bijstaanders als Ula'tek het hoofddoel is**
     (gedragsfix tegen één specifieke baas, geen rotatiewijziging). Spell **470057** staat bij ons in
     `Modules/KeybindAutoMap.lua:23`, `Modules/KeybindingData.lua:206,242` en
     `Modules/KeybindRoles_Shaman.lua:68` — alleen als rotatie-ID/prioriteit, geen aparte
     AoE-bewering die deze bugfix zou tegenspreken. MEASURED. **[RAAKT ONS NIET]**.
  2. **Warlock Affliction — Cooldown Manager toonde Summon Darkglare soms verkeerd.** Dat is
     Blizzards eigen UI-element; `CooldownManager` en `C_CooldownViewer` geven **0** treffers in de
     addon (zelf gegrept, zelfde uitkomst als de API-wachter). Spell 205180 staat bij ons alleen als
     data-ID (`Modules/DpsToolkit.lua:65`, `Modules/KeybindRoles_Warlock.lua:141`), geen
     weergave-claim die kan breken. MEASURED. **[RAAKT ONS NIET]**.
  3. **Hallow's End / Neighborhoods — nu maar één kist bij het vangen van Shade of Seabreaker
     Skoloth.** Gegrept op `Hallow`/`Neighborhood`/`Skoloth`/`Seabreaker` in heel `Locales/` en
     `Modules/`: **0** treffers over dit wereldevenement. Twee schijntreffers zonder verband
     gecontroleerd en verworpen: `Modules/TradingPost.lua:216` (verkochte Horseman's-transmog
     "Hallowed Bulwark") en `Modules/ResetRoutine.lua:196` (huisvesting-weekly "Neighborhood
     Postmaster") — allebei iets anders dan het Hallow's End-event. **Positieve controle in
     dezelfde scope:** dezelfde grep-opzet vindt wél `Voltaic`/`Darkglare` elders (punt 1 en 2
     hierboven), dus het patroon vindt dingen die er zijn — de 0 voor Seabreaker is geen dode
     zoekopdracht. We zeggen simpelweg niets over dit event. MEASURED. **[RAAKT ONS NIET]**.
  4. **Labyrinth — drie bugfixes in taken die wij wél beschrijven, geen van de drie spreekt onze
     tekst tegen.** "The Wandering" (de Remnant bleef soms even stilstaan bij spelersgewoel rond de
     geest-tether): onze tekst (`Locales/enUS.lua:3627`, `DELVE_TIP_LABYRINTH_ROOMS`) noemt de
     entiteit alleen als "the spirit" en doet geen bewering over stilstaan. "Containment Breach"
     (één Flame-of-Jan'alai-brazier telde dubbel voor de "Flames Relit"-voortgang): onze stap 5 zegt
     "click the one that shows a hand. 4 times" — de telbug maakte het makkelijker, niet moeilijker,
     en het aantal (4) in onze tekst klopt na de fix nog steeds. "Come to Your Senses" (voltooide
     soms meermaals buiten de "Encroaching Darkness"-scenario): wij noemen die bonusopdracht niet
     bij naam, alleen de hoofdtaak ("follow the voices and light 4 flames"). MEASURED (alle drie
     regels in `Locales/enUS.lua:3627` vandaag zelf opnieuw gelezen, niet uit een aantekening
     geciteerd). **[RAAKT ONS NIET]** — zuivere bugfixes, geen van de drie verandert een instructie
     die wij geven.
  5. **PvP — Paladin Holy: Spreading the Word zette Cleanse niet langer op cooldown bij Blessing of
     Protection.** PvP-only, en `Spreading the Word` geeft **0** treffers in `Locales/`/`Modules/`
     (alleen in `docs/PTR_12.0.7_DATA.md`, niet in onze live teksten) — wij hebben geen Paladin-Holy-
     advies over deze interactie. MEASURED. **[RAAKT ONS NIET]**.

  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261027a` (Exa,
  volledig gelezen) · `bluetracker.gg/wow/topic/us-en/2382684-...-october-26/` (via Exa-zoekresultaat,
  niet zelf gefetcht) · `curseforge.com/api/v1/mods/1528577/comments?...` (`nocache=20261027a`/`b`,
  via Exa) · codebase: `Modules/KeybindAutoMap.lua:23`, `Modules/KeybindingData.lua:193,206,242`,
  `Modules/KeybindRoles_Shaman.lua:43,68`, `Modules/DpsToolkit.lua:65`,
  `Modules/KeybindRoles_Warlock.lua:35,141`, `Modules/TradingPost.lua:216`,
  `Modules/ResetRoutine.lua:196`, `Locales/enUS.lua:3617-3628` — allemaal vandaag gelezen. Geen
  actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-28] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-27]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261028g`
  (en `&nocache=20261028h` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`; MrsBoojiePanda's debug-printregel, reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`)
  hebben als nieuwste bericht nog steeds een reactie van `twelveinchy` — ids en timestamps
  byte-identiek aan [2026-10-27]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-10-28] 🔇 **Nieuwe hotfix-sectie "October 27, 2026" gelezen, twee content-items getoetst —
  geen van beide raakt ons; de rest is class-/PvP-tuning (buiten mijn terrein) of al gisteren
  getoetst.** MEASURED: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261028g`
  via Exa, volledig gelezen tot en met de "October 21, 2026"-sectie; de paginatitel staat nu op
  "Hotfixes: October 27, 2026". De blue post/data-wachter van vanochtend zag dezelfde sectie
  onafhankelijk en wees het enige trackbare feit erin — de Labyrinth/Vault-regel hieronder — al aan
  deze wachter toe (`docs/PTR_12.0.7_DATA.md:833`); zelf getoetst, niet overgenomen.

  1. **Labyrinth — "Fixed an issue where some scenarios were not granting Great Vault credit."**
     Getoetst of MH een eigen bewering doet over wélke Labyrinth-scenario's tegen de Vault tellen:
     `Modules/VaultAdvisor.lua:204-207,1029-1040` leest de Vault-voortgang uitsluitend via
     `C_WeeklyRewards.GetActivities` (live API-call, geen eigen telling), en `grep -i vault` op
     `Modules/LabyrinthSplits.lua` en `Modules/DelveWeeklyTrackers.lua` geeft **0** treffers.
     **Positieve controle in dezelfde scope:** dezelfde grep-opzet (`Locales/`+`Modules/`) vindt wél
     `coffer` in 5 bestanden, dus het patroon vindt dingen die er zijn — de 0 voor "vault" in die twee
     bestanden is afwezigheid, geen meetfout. MH heeft dus geen eigen scenario-telling die deze bug
     zou hebben overgenomen. MEASURED. **[RAAKT ONS NIET]**.
  2. **Items — "Fixed an issue where tabards would hide the Rexxar armor set."** Gegrept op
     `tabard`/`Rexxar` in heel `Locales/` en `Modules/`: "tabard" komt alleen voor als
     equipment-slotnaam/-index (`Modules/GearExport.lua:83,92`, `Modules/DurabilityWarn.lua:22`,
     `Modules/SimcExport.lua:101,106,111`, `Modules/AltOverview.lua:403`, `Modules/TrackCeiling.lua:46`
     — allemaal "dit slot bestaat/doet niet mee", geen transmog-bewering) en "Rexxar" geeft **0**
     treffers waar dan ook. MEASURED. **[RAAKT ONS NIET]** — een cosmetische tabard-bugfix zonder
     nieuw item-ID, wij zeggen er niets over.

  De "October 26, 2026"- en "October 23, 2026"-secties (Shaman/Warlock-classfixes, Hallow's End/
  Neighborhoods, de drie andere Labyrinth-regels, Paladin Holy PvP, Den of Nalorakk, Murder Row,
  Ascendant Venomstones) staan al volledig getoetst in [2026-10-27] — niets nieuws om opnieuw te
  bekijken. Geen Professions- of Quests-sectie in de hele gelezen pagina vandaag (alleen Classes,
  Items, Labyrinth, Dungeons, Hallow's End en PvP kwamen voor) — dus niets in die twee categorieën
  om te toetsen.

  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261028g` (Exa,
  volledig gelezen) · `curseforge.com/api/v1/mods/1528577/comments?...` (`nocache=20261028g`/`h`,
  via Exa) · codebase: `Modules/VaultAdvisor.lua:204-207,1029-1040`, `Modules/LabyrinthSplits.lua`,
  `Modules/DelveWeeklyTrackers.lua`, `Modules/GearExport.lua:83,92`, `Modules/DurabilityWarn.lua:22`,
  `Modules/SimcExport.lua:101,106,111`, `Modules/AltOverview.lua:403`, `Modules/TrackCeiling.lua:46`
  — allemaal vandaag gelezen. Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-29] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-28]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261029a`
  (en `&nocache=20261029b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`; MrsBoojiePanda's debug-printregel, reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`)
  hebben als nieuwste bericht nog steeds een reactie van `twelveinchy` — ids en timestamps
  byte-identiek aan [2026-10-28]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-10-29] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 27, 2026", al volledig
  getoetst op [2026-10-28].** MEASURED: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261029z`
  via Exa, zelf volledig gelezen (Classes, Items, Labyrinth, Player versus Player, The Burning
  Crusade Classic — geen Professions- of Quests-sectie, zelfde categorieën als gisteren). Inhoud van
  de "October 27, 2026"-sectie is woord-voor-woord gelijk aan wat op [2026-10-28] al getoetst is (de
  Labyrinth-Great-Vault-creditfix en de tabards/Rexxar-fix, beide **[RAAKT ONS NIET]** — zie die
  entry); geen van de class-/PvP-tuningregels of de BCCA-reputatie-eis (Burning Crusade Classic,
  buiten mijn terrein) is contentmateriaal voor deze addon. **Positieve controle tegen het eigen
  cache-risico:** de blue-post/data-wachter van vanochtend las dezelfde pagina onafhankelijk en
  bevestigde "October 27, 2026" via vijf andere routes (thewowdb.com, fullsendwow.com,
  warcraft.wiki.gg, een bluetracker-spiegel, arctium.io) plus een eigen oplopende "(1 day ago)"-check
  op bluetracker.gg (`docs/PTR_12.0.7_DATA.md:834`) — dus geen stale cache, de pagina is simpelweg
  nog niet bijgewerkt sinds gisteren. Niets om tegen onze bestanden te toetsen vandaag.

  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261029z` (Exa,
  volledig gelezen) · `curseforge.com/api/v1/mods/1528577/comments?...` (`nocache=20261029a`/`b`,
  via Exa) · `docs/PTR_12.0.7_DATA.md:834` (zustervangst, ter bevestiging, niet als enige bron).
  Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-30] 💬 **CurseForge: geen open reacties (3 draadjes, 8 berichten — ongewijzigd t.o.v.
  [2026-10-29]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261030a`
  (en `&nocache=20261030b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`; MrsBoojiePanda's debug-printregel, reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`)
  hebben als nieuwste bericht nog steeds een reactie van `twelveinchy` — ids en timestamps
  byte-identiek aan [2026-10-29]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-10-30] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 27, 2026", al volledig
  getoetst op [2026-10-28].** MEASURED: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261030z`
  via Exa, zelf volledig gelezen — de "October 27, 2026"-sectie (Classes, Items, Labyrinth, Player
  versus Player, The Burning Crusade Classic) en daaronder de al-bekende "October 26, 2026"-sectie
  (Shaman/Warlock-classfixes). Geen Professions- of Quests-sectie vandaag, zelfde categorieën als op
  [2026-10-28]/[2026-10-29]. Inhoud van "October 27, 2026" is woord-voor-woord gelijk aan wat al
  getoetst is op [2026-10-28] (Labyrinth-Great-Vault-creditfix en de tabards/Rexxar-fix, beide
  **[RAAKT ONS NIET]** — zie die entry); de class-/PvP-tuningregels (Druid/Hunter/Mage/Monk/Rogue/
  Warlock) en de Burning Crusade Classic-reputatie-eis zijn buiten mijn terrein of PvP-only, niets
  nieuws om tegen onze bestanden te toetsen. **Positieve controle tegen het eigen cache-risico:**
  de blue-post/data-wachter van vanochtend las dezelfde pagina onafhankelijk en bevestigde
  "October 27, 2026" via zes andere routes, waaronder bluetracker.gg's oplopende "(1 day ago)"-check
  (was "(2 days ago)" op [2026-10-29]) (`docs/PTR_12.0.7_DATA.md:835`) — dus geen stale cache, de
  pagina is simpelweg nog niet bijgewerkt sinds 28 okt.

  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-23-2026?nocache=20261030z` (Exa,
  volledig gelezen) · `curseforge.com/api/v1/mods/1528577/comments?...` (`nocache=20261030a`/`b`,
  via Exa) · `docs/PTR_12.0.7_DATA.md:835` (zustervangst, ter bevestiging, niet als enige bron).
  Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-10-31] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten t.o.v.
  [2026-10-30]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261031a`
  (en `&nocache=20261031b` als tweede, onafhankelijke fetch) via Exa, beide gelezen. Dezelfde drie
  draadjes als gisteren (esES/esMX-locale-fix `user_uvqy5939hswhgduu`, reply `8510682`, timestamp
  `1791351710373` — byte-identiek aan [2026-10-30]; MrsBoojiePanda's debug-printregel, reply
  `8483898`, timestamp `1790842459727` — byte-identiek; gadrinonturalyon's coffer-key-shards/3D-
  boss-model-verzoek, zelfde reply-keten als eerder) hebben als nieuwste bericht nog steeds een
  reactie van `twelveinchy`. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord
  nodig.

- [2026-10-31] ✅ **Nieuwe hotfix-sectie "October 30, 2026" zelf gelezen — drie content-items
  getoetst, geen van alle raakt een eigen bewering van MH.** MEASURED:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261031content` via
  Exa, zelf volledig gelezen (inclusief de al-getoetste "October 27, 2026"-sectie eronder, die
  verder alleen class-/PvP-tuning bevat — buiten mijn terrein, niets nieuws t.o.v. [2026-10-28]).
  De blue post/data-wachter van vanochtend las dezelfde drie regels onafhankelijk (ook via
  patchbot.io en wowmmr.com) en kwam tot hetzelfde "geen trackbare fact"-oordeel (`docs/PTR_12.0.7_DATA.md:836`);
  zelf getoetst tegen onze bestanden, niet overgenomen.

  1. **Housing — "Tracking the source for the Nagrand plant decor sold by Botanist Gril'ka in
     Nagrand now properly leads to her location."** Gegrept op `Nagrand` en op `Gril.ka`/`Botanist`
     in heel `Locales/` en `Modules/`: `Nagrand` geeft **0** treffers; `Botanist` geeft treffers,
     maar uitsluitend voor de Herbalism-trainer "Botanist Nathera" in Silvermoon City (Professions-
     gidsen, alle 7 talen) — een andere NPC, geen housing-decorbron. MH heeft geen enkele housing-
     decorbron-tracker. MEASURED. **[RAAKT ONS NIET]**.
  2. **Items — "Azshara's Darkscale Cloak and Azshara's Deepscale Cloak were adjusted to resolve a
     dividing line that was visible under specific lighting."** Gegrept op `Darkscale`/`Deepscale`/
     `Azshara` in `Locales/` en `Modules/`: **0** treffers (de ene `Azshara`-regel die bestaat,
     `Modules/FlightPointsData.lua:655`, is de vluchtpuntnaam "Eye of Azshara", geen cloak). Puur
     cosmetisch, geen item-ID of bewering van ons om tegen te toetsen. MEASURED. **[RAAKT ONS NIET]**.
  3. **Labyrinth — "Voices of Stone" bonus objective in "Bear's Burden" bleef vast op de UI (fix);
     "The Wandering" liet Tether-iconen flikkeren (fix).** Beide scenario-namen staan wél in onze
     eigen tekst (`DELVE_TIP_LABYRINTH_ROOMS`, `Locales/enUS.lua:3678` en de 6 vertaalde packs) —
     dus eerst breed gezocht i.p.v. alleen in het eigen tip-bestand, zoals deze watch eerder is
     misgegaan. Maar `Voices of Stone` en `Tether` geven elk **0** treffers in heel `Locales/` en
     `Modules/`: onze Bear's Burden-tekst beschrijft het dragen van de steen tussen 5 gloeiende
     plekken, zonder een apart "bonus objective" te noemen, en onze The Wandering-tekst beschrijft
     het volgen van de geest, zonder tether-iconen te noemen. **Positieve controle, zelfde
     bestanden/scope:** dezelfde zoekopzet (Locales/+Modules/) vindt wél `Bear's Burden` en
     `The Wandering` zelf (1 treffer, de regel hierboven) en elders in dezelfde run ook `coffer` in
     5 bestanden — het patroon vindt dus dingen die er zijn; de nullen voor "Voices of Stone" en
     "Tether" zijn gemeten afwezigheid, geen blinde vlek. Twee UI-bugfixes zonder mechaniekwijziging,
     niets dat onze tekst tegenspreekt. MEASURED. **[RAAKT ONS NIET]**.

  Geen Professions- of Quests-sectie in de gelezen pagina vandaag (alleen Housing, Items, Labyrinth,
  Classes en Player versus Player kwamen voor in de twee gelezen secties) — dus niets in die twee
  categorieën om te toetsen.

  Vandaag is geen maandag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261031content`
  (Exa, volledig gelezen) · `curseforge.com/api/v1/mods/1528577/comments?...` (`nocache=20261031a`/`b`,
  via Exa) · `docs/PTR_12.0.7_DATA.md:836` (zustervangst, ter bevestiging, niet als enige bron) ·
  codebase: `Locales/enUS.lua:3678`, `Modules/FlightPointsData.lua:655` — allemaal vandaag gelezen.
  Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-11-01] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten t.o.v.
  [2026-10-31]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261101a`
  (en `&nocache=20261101b`/`c` als tweede en derde, onafhankelijke fetch) via Exa, alle drie volledig
  gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`, timestamp `1791351710373`; MrsBoojiePanda's
  debug-printregel, reply `8483898`, timestamp `1790842459727`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`) — alle timestamps en
  ids byte-identiek aan [2026-10-31]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-11-01] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 30, 2026", al volledig
  getoetst op [2026-10-31].** MEASURED: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261101content`
  via Exa, zelf volledig gelezen (Housing, Items, Labyrinth onder "October 30", plus de al-bekende
  "October 27, 2026"-sectie met alleen Classes/Items/Labyrinth/Player versus Player-tuning eronder —
  woord-voor-woord gelijk aan wat al getoetst is op [2026-10-28]/[2026-10-31]). **Positieve controle
  tegen het eigen cache-risico:** een onafhankelijke WebSearch op "World of Warcraft hotfixes
  November 2026" gaf dezelfde pagina terug als nieuwste, plus bevestiging via
  `warcraft.wiki.gg/wiki/Hotfixes` ("Hotfixes: October 13-30 | 2026-10-30" als laatste regel) en
  `worldofwarcraft.blizzard.com/en-us/content-update-notes` ("18 hours ago") — dus geen stale cache,
  de pagina is simpelweg nog niet bijgewerkt sinds gisteren.

  Diezelfde zoekactie bracht ook de volle **12.1.5 Content Update Notes**
  (`news.blizzard.com/en-us/article/24304162/12-1-5-content-update-notes`) weer boven, dat patch is
  al sinds 13 okt live. Gecontroleerd of die al eerder volledig is getoetst: `grep` op "Kindo'jan",
  "Kith'ix", "Aqir Invasion" en "Promise of Tomorrow" in dit bestand geeft treffers op meerdere
  eerdere datums ([2026-10-13] t/m [2026-10-23], o.a. regels 2591, 2653, 2794-2816, 2956, 3039,
  3079, 3153-3173) — Labyrinth of Kindo'jan, de Kith'ix-raid, Aqir Invasions en de
  Ascendant-Venomstones-questlijn zijn dus al stuk voor stuk tegen onze eigen tips/data getoetst.
  Niets nieuws om vandaag opnieuw te doen. MEASURED.

  Vandaag is zondag: de wekelijkse PlayCard- en Consumables-checks zijn bewust overgeslagen (geen
  maandag).

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261101content`
  (Exa, volledig gelezen) · `curseforge.com/api/v1/mods/1528577/comments?...`
  (`nocache=20261101a`/`b`/`c`, via Exa) · WebSearch "World of Warcraft hotfixes November 2026
  news.blizzard.com" (positieve controle, zelf gelezen) · `docs/CONTENT_WATCH.md` eigen archief
  (regels zoals boven genoemd, zelf vandaag opnieuw gegrept, niet alleen geciteerd). Geen actiepunt
  dat ík oppak — ik rapporteer, een mens beslist.

- [2026-11-02] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten als
  [2026-11-01]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261102a`
  (en `&nocache=20261102b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`, timestamp `1791351710373`; MrsBoojiePanda's
  debug-printregel, reply `8483898`, timestamp `1790842459727`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`) — alle timestamps en
  ids byte-identiek aan [2026-11-01]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-11-02] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 30, 2026", al volledig
  getoetst op [2026-10-31]/[2026-11-01].** MEASURED, zelf opnieuw gelezen:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261102content2` via
  Exa, volledig gelezen — dezelfde drie regels onder "October 30, 2026" (Housing/Nagrand-decor,
  Azshara's Darkscale/Deepscale Cloak, de twee Labyrinth-UI-fixes voor "Voices of Stone"/"Bear's
  Burden" en "The Wandering") en de al-bekende "October 27, 2026"-sectie eronder (Classes-tuning —
  Druid Feral/Restoration, Hunter Marksmanship, Mage Fire, Monk Mistweaver, Rogue Subtlety, Warlock
  Affliction/Destruction, plus losse Items/Labyrinth-fixes en een los PvP-blok), woord-voor-woord
  gelijk aan wat al op [2026-10-27]/[2026-10-31] getoetst is — geen nieuwe regel. **Niet alleen
  overgenomen:** de API-, PTR- en data-wachter van vanochtend (allemaal gedateerd [2026-11-02]: zie
  `docs/API_WATCH.md:8263`, `docs/PTR_12.1_WATCH.md:603-605`, `docs/PTR_12.0.7_DATA.md:841`) komen
  onafhankelijk tot dezelfde "October 30"-stand; dat is bevestiging, niet de enige bron voor deze
  regel. Geen Delves-, Professions- of Quests-sectie in de hele pagina vandaag (alleen
  Housing/Items/Labyrinth onder Oct 30 en Classes/Items/Labyrinth/Player versus Player onder Oct 27)
  — dus niets nieuws in die drie categorieën om tegen onze tips/data te toetsen. De Oct 27-Classes-
  tuning is zuiver damage-% (geen knopvolgorde/drempel/aan-of-uitzetten van een ability), dus ook
  geen reden voor een PlayCard-wijziging (zie de kaarten-check hieronder). MEASURED.

  🃏 **Kaarten:** Wekelijkse frisheidscheck, week van [2026-10-26] t/m vandaag. Van de 40 kaarten in
  `Modules/PlayCards.lua` missen er nog steeds dezelfde 12 een `rechecked`-aantekening sinds hun
  bron-datum (Frost Mage 64, Fury Warrior 72, Feral Druid 103, Guardian Druid 104, Survival Hunter
  255, Assassination Rogue 259, Outlaw Rogue 260, Subtlety Rogue 261, Restoration Shaman 264,
  Demonology Warlock 266, Devastation Evoker 1467, Augmentation Evoker 1473) — die 12 zijn dit keer
  allemaal opnieuw gecontroleerd (vorige week waren het er ook 12, maar met een steekproef van 2
  volledig gelezen; dit keer alle 12 op datum, de 2 met een afwijkende datum ook volledig gelezen).
  **Icy Veins, alle 12 rotation-pagina's zelf gelezen** (`?nocache=20261102pc`, telkens het eigen
  "Last Updated"-stempel): stuk voor stuk nog steeds **"Oct 12, 2026 - 4:30 PM"**, nu **"(20d ago)"**
  — vorige week (26 okt) stond hetzelfde stempel op "(13d ago)"; 13+7=20, dus consistent oplopend en
  geen cache-val. Geen van de 12 Icy Veins-pagina's is sinds 12 okt bijgewerkt. MEASURED voor alle 12.
  **Method.gg voor Feral Druid (103) is wél opnieuw gedateerd: "28th Oct, 2026"** (was "16th Oct,
  2026" op [2026-10-26]) — zelf volledig gelezen, niet alleen het stempel. De huidige Single-Target-
  prioriteit (Hoogste: Tiger's Fury/Berserk/Feral Frenzy/Convoke op cooldown; Tweede: Ferocious Bite
  op Apex-Predator's-Craving-proc, Rip bij 5 Combo Points in/na pandemic; Laatste: Shred op Sudden-
  Ambush-procs, Rake onderhouden) komt overeen met onze eigen stappen
  (`Locales/enUS.lua:1875-1879`, `PLAYCARD_103_S1`-`S5`: cooldowns samen → Tiger's Fury op cooldown +
  Feral Frenzy erbinnen → Rake/Rip onderhouden met Rip op 5 CP → Ferocious Bite op 5 CP + 50 Energy →
  Shred als builder) — **geen wijziging nodig**, de kaart staat al goed; de nieuwe datum is een
  her-review zonder prioriteitswijziging. Method.gg voor Survival Hunter (255) staat nog op dezelfde
  **"14th Oct, 2026"** als vorige week (geen nieuwe editie); zelf opnieuw gelezen en de prioriteit
  (Kill Command voedt Tip of the Spear, Wildfire Bomb/Boomstick als spenders op stack, Raptor
  Swipe/Strike als builders) komt nog steeds overeen met `PLAYCARD_255_S1`-`S4` — ongewijzigd, zelfde
  conclusie als [2026-10-26] (inclusief de al bekende, niet-onze fout: Method noemt nog "Flamefang
  Pitch", een spell die sinds patch 12.1.0/Season 2 is verwijderd — Method's eigen tekst is daar
  verouderd, wij noemen die spell nergens). Geen class-hotfix van de afgelopen week die knopvolgorde
  of een drempel raakt (de Oct 27-Classes-sectie is zuiver damage-%, zie hierboven) en geen nieuwe
  12.x-patch (`wowt` blijft op 70668, zie `docs/PTR_12.1_WATCH.md:603`). **Budget-grens: de overige 28
  kaarten (de al "rechecked 3 okt"-groep) zijn deze week niet opnieuw bekeken** — niet als "nog vers"
  gerapporteerd, gewoon niet opengeslagen.

  🧪 **Consumables:** `python tools/check_consumables.py` liep (report-only): **alle 39 specs**
  faalden met `Tunnel connection failed: 403 Forbidden` (egress-proxy blokkeert Python urllib naar
  icy-veins.com — zelfde bekende beperking als elke eerdere maandag). MEASURED. Uitgeweken naar Exa
  `web_fetch_exa` (`?nocache=20261102cons`/`cons2`), een steekproef van **6 van de 39**
  gems-enchants-consumables-pagina's — bewust ANDERE 6 dan de steekproef van [2026-10-26] (die waren
  Blood DK, Resto Druid, Frost Mage, Brewmaster Monk, Protection Paladin, Outlaw Rogue): deze week
  **Vengeance Demon Hunter, Balance Druid, Beast Mastery Hunter, Holy Priest, Elemental Shaman, Arms
  Warrior** — weer gespreid over tank/healer/dps en melee/caster, zodat de steekproef over de weken
  heen de hele lijst dekt. Alle 6 staan nog op **"Last Updated: Oct 12, 2026 - 4:30 PM (20d ago)"** —
  dezelfde datum als `Modules/ConsumablesWowheadData.lua:14`'s `patchedSince` al noemt, en dezelfde
  +7-dagen-oploop als bij de kaarten hierboven: geen cache-val, geen van de 6 is sindsdien bijgewerkt.
  Flask + combat-potion vergeleken (de twee betrouwbare, zie regel hierboven in dit bestand) tegen
  `data/consumables_wowhead.json`: Vengeance DH — pagina "Vengeance prefers Flask of the Blood
  Knights", wij Flask of the Blood Knights ✅; "Potion of Recklessness", wij Potion of Recklessness
  ✅. Balance Druid — pagina "default flask... Flask of the Magisters", wij Flask of the Magisters ✅;
  "Potion of Recklessness. Depending on your gear, Light's Potential may be better", wij Potion of
  Recklessness ✅. Beast Mastery Hunter — pagina "best flask is generally... Flask of the Magisters",
  wij Flask of the Magisters ✅; "Potion of Recklessness is the default option", wij Potion of
  Recklessness ✅. Holy Priest — pagina "Flask of the Shattered Sun - Critical Strike" als eerste van
  twee, wij Flask of the Shattered Sun ✅; "Light's Potential is your default potion", wij Light's
  Potential ✅. Elemental Shaman — pagina "Flask of the Magisters if you lack Mastery", wij Flask of
  the Magisters ✅; "we recommend using Light's Potential or potentially Potion of Recklessness", wij
  Light's Potential ✅. Arms Warrior — pagina "Best Flask: Flask of the Blood Knights or Flask of the
  Shattered Sun", wij Flask of the Blood Knights ✅; "Best Combat Potion: Potion of Recklessness",
  wij Potion of Recklessness ✅. **Alle 6 kloppen, geen enkele afwijking.** MEASURED voor deze 6. De
  overige **33 specs zijn deze week niet gecontroleerd** — niet als "actueel" gerapporteerd, gewoon
  niet bekeken. Geen hotfix/patch van de afgelopen week die een consumable toevoegt of wijzigt
  (zelfde drie hotfix-secties als in het hoofdbericht, geen Items-regel over een consumable erin).

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261102content2`
  (Exa, volledig gelezen) ·
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261102a`/`b` (via
  Exa) · `docs/API_WATCH.md:8263`, `docs/PTR_12.1_WATCH.md:603-605`, `docs/PTR_12.0.7_DATA.md:841`
  (zustervangsten van vandaag, ter bevestiging, niet als enige bron) · 12 Icy Veins
  rotation-pagina's + Method.gg (Feral Druid, Survival Hunter) via Exa (`?nocache=20261102pc`) voor
  de kaarten-check · `python tools/check_consumables.py` (403 Forbidden) + 6 Icy Veins
  gems-enchants-consumables-pagina's (`?nocache=20261102cons`/`cons2`) voor de consumables-check ·
  codebase: `Modules/PlayCards.lua:62-358`, `Locales/enUS.lua:1874-2017`, `data/vault_stat_catalog.json`,
  `data/consumables_wowhead.json`, `Modules/ConsumablesWowheadData.lua:14` — allemaal vandaag gelezen.
  Geen actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-11-03] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten als
  [2026-11-02]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261103a`
  (en `&nocache=20261103b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren (esES/esMX-locale-fix
  `user_uvqy5939hswhgduu`, reply `8510682`, timestamp `1791351710373`; MrsBoojiePanda's
  debug-printregel, reply `8483898`, timestamp `1790842459727`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek, reply-keten tot `8095337`/`8092133`) — alle timestamps en
  ids byte-identiek aan [2026-11-02]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-11-03] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 30, 2026", al volledig
  getoetst op [2026-10-31]/[2026-11-01]/[2026-11-02].** MEASURED, zelf opnieuw gelezen:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261103content` via
  Exa, volledig gelezen (pagina terug tot "October 14, 2026" — ruim verder dan nodig) — dezelfde drie
  regels onder "October 30, 2026" (Housing/Nagrand-decor, Azshara's Darkscale/Deepscale Cloak, de
  twee Labyrinth-UI-fixes voor "Voices of Stone"/"Bear's Burden" en "The Wandering") en de
  al-bekende secties eronder (27/26/23/21/20/16/15/14 okt — Classes-tuning, Delves, Labyrinth, PvP),
  woord-voor-woord gelijk aan wat al eerder getoetst is — geen nieuwe regel, geen nieuwe Delves-,
  Professions- of Quests-content om tegen onze tips/data te toetsen. Niet alleen overgenomen: de
  API-, PTR- en data-wachter van vanochtend komen onafhankelijk tot dezelfde "October 30"-stand
  (`docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md:603-605`, `docs/PTR_12.0.7_DATA.md`, laatste entries
  van vandaag) en bevestigen zelf ook dat live build 70688 en PTR build 70668 ongewijzigd zijn — dat
  is bevestiging, niet de enige bron voor deze regel. MEASURED.

  Eén ding bewust NIET als vondst geteld: de data-wachter van vanochtend noemt een ongeverifieerd
  forumdraadje (sinds 27 okt, 3 posts, geen blue reply) dat de dropkans van Afflicted Soul/Tormented
  Soul (Preyhunter's Journey, Tier-11-Bountiful-delves) zou zijn gezakt — géén Blizzard-bevestiging,
  géén hotfix-regel, dus geen fact om tegen onze tips te toetsen. GEMETEN in `Modules/Delves.lua`
  (grep op "Preyhunter", "Afflicted Soul", "Tormented Soul", "drop.?rate"/"dropkans"/"droprate"):
  wij noemen nergens een dropkans voor die items, alleen de renown-track zelf
  (`Modules/Delves.lua:260-269`, al afgehandeld op 19 aug). Zonder een eigen bewering is er niets om
  te weerspreken — de candidate blijft bij de data-wachter, geen content-actiepunt hier.
  **[RAAKT ONS NIET]**

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261103content`
  (Exa, volledig gelezen) ·
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261103a`/`b` (via
  Exa) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md:603-605`, `docs/PTR_12.0.7_DATA.md`
  (zustervangsten van vandaag, ter bevestiging, niet als enige bron) · codebase:
  `Modules/Delves.lua:260-269` (vandaag gelezen). Geen actiepunt dat ík oppak — ik rapporteer, een
  mens beslist.

- [2026-11-04] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten als
  [2026-11-03]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261104a`
  (en `&nocache=20261104b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten is van `twelveinchy`): esES/esMX-locale-fix `user_uvqy5939hswhgduu` (reply
  `8510682`, timestamp `1791351710373`); MrsBoojiePanda's debug-printregel (reply `8483898`,
  timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek
  (reply-keten tot `8095337`/`8092133`) — alle ids en timestamps byte-identiek aan [2026-11-03].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

- [2026-11-04] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 30, 2026", al volledig
  getoetst op [2026-10-31] t/m [2026-11-03].** MEASURED, zelf opnieuw gelezen:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261104content` via
  Exa, volledig gelezen — dezelfde drie regels onder "October 30, 2026" (Housing/Nagrand-decor,
  Azshara's Darkscale/Deepscale Cloak, de twee Labyrinth-UI-fixes voor "Voices of Stone"/"Bear's
  Burden" en "The Wandering") en de al-bekende secties eronder (27/26/23 okt — Classes-tuning,
  Dungeons, Hallow's End, Items, Labyrinth, PvP), woord-voor-woord gelijk aan wat al eerder getoetst
  is. **Positieve controle, zelfde run:** een onafhankelijke WebSearch op "World of Warcraft
  hotfixes November 2026 news.blizzard.com" en de officiële content-update-notes-pagina
  (`worldofwarcraft.blizzard.com/en-us/content-update-notes`) vinden ook geen enkel artikel na "Oct
  30, 2026" (de notes-pagina noemt hem zelf "4 days ago") — het systeem mist dus geen recente
  publicatie, dit is geen cache-val. Niet alleen overgenomen: de API-, PTR- en data-wachter van
  vanochtend (gedateerd [2026-11-04]: `docs/API_WATCH.md:8516`, `docs/PTR_12.1_WATCH.md:611-614`,
  `docs/PTR_12.0.7_DATA.md:844-845`) komen onafhankelijk tot dezelfde "October 30"-stand en loggen
  zelf wél verse activiteit elders vandaag (nieuwe live-build `12.1.5.70783`, WoW: Forever-launch) —
  geen van beide raakt Delves/Professions/Quests/Dungeons/Items, de API-build-bump is volgens de
  API-wachter zuiver API-documentatie (geen gameplay-content). Geen Delves-, Professions- of
  Quests-sectie in de hele hotfix-pagina vandaag — dus niets nieuws in die categorieën om tegen onze
  tips/data te toetsen. De data-wachter noemt wel één onbevestigd, los forumrapport
  ("Full Labyrinth Clear Only Gives 35 Fading Voidwhispers", geen blue reply) — geen Blizzard-feit,
  dus geen bewering van ons om tegen te toetsen; die candidate blijft terecht bij de data-wachter.
  **[RAAKT ONS NIET]** MEASURED.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261104content`
  (Exa, volledig gelezen) ·
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261104a`/`b` (via
  Exa) · WebSearch "World of Warcraft hotfixes November 2026 news.blizzard.com" +
  `worldofwarcraft.blizzard.com/en-us/content-update-notes` (positieve controle, zelf gelezen) ·
  `docs/API_WATCH.md:8516`, `docs/PTR_12.1_WATCH.md:611-614`, `docs/PTR_12.0.7_DATA.md:844-845`
  (zustervangsten van vandaag, ter bevestiging, niet als enige bron). Vandaag is geen maandag, dus
  geen kaarten- of consumables-check (die secties zijn opzettelijk weggelaten, niet vergeten). Geen
  actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-11-05] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten als
  [2026-11-04]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261105ca`
  (en `&nocache=20261105cb` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten is van `twelveinchy`): esES/esMX-locale-fix `user_uvqy5939hswhgduu`
  (reply `8510682`, timestamp `1791351710373`); MrsBoojiePanda's debug-printregel (reply `8483898`,
  timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek
  (reply-keten tot `8095337`/`8092133`) — alle ids en timestamps byte-identiek aan [2026-11-04].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

- [2026-11-05] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "October 30, 2026", al volledig
  getoetst op [2026-10-31] t/m [2026-11-04].** MEASURED, zelf opnieuw gelezen:
  `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261105ct` via Exa,
  volledig gelezen — dezelfde drie regels onder "October 30, 2026" (Housing/Nagrand-decor,
  Azshara's Darkscale/Deepscale Cloak, de twee Labyrinth-UI-fixes voor "Voices of Stone"/"Bear's
  Burden" en "The Wandering") en de al-bekende Oct-27-sectie eronder (Classes-tuning
  Druid/Hunter/Mage/Monk/Rogue/Warlock, Items, Labyrinth, PvP), woord-voor-woord gelijk aan wat al
  eerder getoetst is — zesde dag op rij zonder nieuwe sectie, en geen enkele Delves-, Professions-,
  Quests- of Dungeons-regel om tegen onze tips/data te toetsen. **Positieve controle, zelfde run:**
  de drie zusterwachters van vanochtend (`docs/API_WATCH.md:8691`, `docs/PTR_12.1_WATCH.md:615-616`,
  `docs/PTR_12.0.7_DATA.md:847`) loggen zelf wél verse activiteit elders vandaag (nieuwe PTR-build
  `12.1.7.70740` op `wowt`, vervolg op de WoW: Forever-launch) — het systeem mist dus geen
  publicaties vandaag, dit is geen cache-val op mijn bron. Niet alleen overgenomen: zelf opnieuw en
  onafhankelijk gelezen. **[RAAKT ONS NIET]** MEASURED.

  Bron: `news.blizzard.com/en-us/article/24307310/hotfixes-october-30-2026?nocache=20261105ct`
  (Exa, volledig gelezen) ·
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261105ca`/`cb` (via
  Exa) · `docs/API_WATCH.md:8691`, `docs/PTR_12.1_WATCH.md:615-616`, `docs/PTR_12.0.7_DATA.md:847`
  (zustervangsten van vandaag, ter bevestiging, niet als enige bron). Vandaag is geen maandag, dus
  geen kaarten- of consumables-check (die secties zijn opzettelijk weggelaten, niet vergeten). Geen
  actiepunt dat ík oppak — ik rapporteer, een mens beslist.

- [2026-11-06] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks berichten als
  [2026-11-05]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261106a`
  (en `&nocache=20261106b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten is van `twelveinchy`): esES/esMX-locale-fix `user_uvqy5939hswhgduu` (reply
  `8510682`, timestamp `1791351710373`); MrsBoojiePanda's debug-printregel (reply `8483898`,
  timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek
  (reply-keten tot `8095337`/`8092133`) — alle ids en timestamps byte-identiek aan [2026-11-05].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

- [2026-11-06] 🔴 **Blizzards "November 5, 2026"-hotfix hernoemt twee van de drie Lost-Explorers-bazen
  in The Venomous Abyss (Scrollsage Iku → Epu, First Mate Nama → Nema) — onze eigen strategietekst
  noemt ze nog overal bij de oude naam, in 8 taalpakketten.**
  De data-wachter zag deze hotfix als eerste (`docs/PTR_12.0.7_DATA.md:849`, vandaag) en legde hem
  hier neer als puur content-watch-werk; dit is mijn eigen, onafhankelijke verificatie ervan.
  **Eigen cache-check op `news.blizzard.com/en-us` zelf:** `?nocache=20261106zzz` gaf mij zelf
  `CRAWL_REDIRECT` — geen geldige directe lezing, net als de data-wachter die dag al op dezelfde bron
  vastliep (bij hem: stale "October 30"-tekst, bij mij een redirect-fout — ander symptoom, zelfde
  praktische gevolg: en-us/Exa geeft vandaag niet de verse pagina). De en-gb-spiegel wél:
  `news.blizzard.com/en-gb/article/24307310/hotfixes-october-21-2026?nocache=20261106zzz2`, zelf
  gelezen, geeft **"Hotfixes: November 5, 2026"** met precies drie secties — **Creatures and NPCs**
  ("Updated the names of several Tortollan NPCs."), **Delves** (Shadowguard Point) en **Dungeons and
  Raids** (The Venomous Abyss-tuning) — geen Professions-, Quests- of Items-sectie. MEASURED, zelf
  gelezen, byte-voor-byte gelijk aan wat de data-wachter al citeerde.
  **Welke baas welke nieuwe naam krijgt staat niet letterlijk in Blizzards eigen zin** ("Updated the
  names of several Tortollan NPCs" noemt geen namen) — daarvoor drie onafhankelijke, zelf gelezen
  secundaire bronnen, alle drie dezelfde mapping:
  - `wowhead.com/news/renamed-tortollan-npcs-and-venomous-abyss-tuning-patch-12-1-5-hotfixes-383777`
    (Squishei, 2026-11-06T02:16Z): *"The Lost Explorers encounter in The Venomous Abyss now includes
    Epu (was Iku), Nema (was Nama), and Gebbo."*
  - `mmo-champion.com/threads/2670882-Patch-12-1-7-PTR-Build-70668` — een datamine-stringdiff,
    gepubliceerd **29 okt 2026** (drie weken vóór deze hotfix, dus onafhankelijk van zowel de hotfix
    als het forumdraadje): toont op elke ability-tooltipregel (Blink Nova, Frostfire Volley,
    Shredding Shards, Icebound Flames, Mighty Thud, United Defense) de tekst letterlijk veranderen
    van "Scrollsage Iku"/"First Mate Nama" naar "Scrollsage Epu"/"First Mate Nema".
  - `us.forums.blizzard.com/en/wow/t/why-were-nama-iku-renamed/2403049` (Lore-3257305, 06 nov 02:41
    UTC): *"They are now Epu and Nema instead of Iku and Nama"* (reden volgens latere reacties in dat
    draadje: de oude namen hadden een twijfelachtige betekenis in het Japans).
  Trader Gebbo, de derde baas, is in alle drie bronnen ONVERANDERD. **MEASURED via drie onderling
  onafhankelijke secundaire bronnen, niet via Blizzards eigen letterlijke tekst** — in-game verifiëren
  blijft nodig, met name de exacte schrijfwijze van "Epu"/"Nema".
  **Wat dit raakt (full-tree grep op `Locales/` + `Modules/` + `docs/`; positieve controle, zelfde
  run: dezelfde grep vindt moeiteloos "Ikuzz the Light Hunter", een andere, ongerelateerde
  dungeonboss in `Modules/DungeonRosterData.lua:135`, dus hij mist geen treffers die er wél staan):**
  - `Locales/RaidTips.lua`: de volledige `RAID_BOSS_LOSTEXPLORERS_STEPS/QUICK/QUICK_DPS/
    QUICK_HEALER/QUICK_TANK/DPS/HEALER/TANK`-set noemt "Iku" en "Nama" letterlijk en herhaaldelijk als
    bazen-namen in de strategietekst, in alle **7** taalblokken die dit bestand draagt: enUS:53-60,
    itIT:221-228, nlNL:388-395, deDE:555-562, frFR:722-729, esES:889-896, ptBR:1056-1063.
  - `Locales/ruRU.lua:4724-4731`: zelfde keyset, los bestand, zelfde bazen-namen, zelfde probleem —
    **8e taal**.
  - `Modules/RaidCoachData.lua:248`: code-commentaar `"Mor'zahi (Iku 143082, Nama 142158, Gebbo
    143083)"` — geen schade, creature-ID's veranderen niet, alleen de weergavenaam; puur voor wie de
    code leest.
  - `docs/PTR_S2_ENCOUNTERS.md:74`: interne dev-aantekening (`encounterID=2894 ... 6195=Scrollsage
    Iku, 6193=First Mate Nama`), ook stale, ook geen speler-tekst.
  **Bewust niet opnieuw als eigen vondst geteld, al bij de data-wachter vandaag gelogd
  (`docs/PTR_12.0.7_DATA.md:849`):** Delves/Shadowguard Point (bugfix, geen naam/getal in onze tekst)
  en de Dungeons and Raids/Venomous-Abyss-tuningpercentages (pure Mythic/Heroic-tuning, geen van
  onze tips noemt een percentage). Geen Professions- of Quests-content in deze hotfix om tegen onze
  data te toetsen.
  → Zuiver een herschrijfklus: de mechanieken, spell-ID's en volgorde in onze tip kloppen nog precies,
  alleen de twee namen zijn stale. **Ik verander niets — een mens beslist of en wanneer de 8
  taalpakketten plus het code-commentaar worden bijgewerkt.** Dit zijn geen eigennamen die per taal
  het clientwoord volgen (geen vertaalvraag, dezelfde twee Engelse namen in elk pakket), dus één
  vervangklus voor alle 8 tegelijk. **In-game verifiëren vóór het schrijven:** geen van de drie
  bronnen hierboven is Blizzards eigen hotfixtekst zelf.
  **[RAAKT ONS]**

  — bron: https://www.wowhead.com/news/renamed-tortollan-npcs-and-venomous-abyss-tuning-patch-12-1-5-hotfixes-383777
  (zelf gelezen, 06 nov) ·
  https://www.mmo-champion.com/threads/2670882-Patch-12-1-7-PTR-Build-70668 (zelf gelezen, gepubliceerd
  29 okt) · https://us.forums.blizzard.com/en/wow/t/why-were-nama-iku-renamed/2403049 (zelf gelezen, 06
  nov) · https://news.blizzard.com/en-gb/article/24307310/hotfixes-october-21-2026?nocache=20261106zzz2
  (zelf gelezen) · `docs/PTR_12.0.7_DATA.md:849` (zustervangst van vandaag, ter bevestiging, niet als
  enige bron) · codebase: `Locales/RaidTips.lua` (grep + regels 53-1063), `Locales/ruRU.lua:4724-4731`,
  `Modules/RaidCoachData.lua:248`, `Modules/DungeonRosterData.lua:135` (positieve controle),
  `docs/PTR_S2_ENCOUNTERS.md:74` (alle vandaag gelezen). Vandaag is geen maandag, dus geen kaarten- of
  consumables-check (die secties zijn opzettelijk weggelaten, niet vergeten). Geen actiepunt dat ík
  oppak — ik rapporteer, een mens beslist.

- [2026-11-07] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks als [2026-11-06]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261107a` (en
  `&nocache=20261107b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `user_uvqy5939hswhgduu` (reply
  `8510682`), MrsBoojiePanda's debug-printregel (reply `8483898`), gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek (reply-keten tot `8095337`/`8092133`) — alle ids en
  timestamps byte-identiek aan [2026-11-06]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-11-07] 🔴 **CANDIDATE, niet Blizzards eigen cijfer: Serpent's Bite op Ula'tek lijkt van 3 naar
  2 spelers te gaan — onze tip in 8 taalpakketten zegt nog "drie".** Eigen, onafhankelijke
  verificatie van de candidate die de data-wachter vandaag neerlegde (`docs/PTR_12.0.7_DATA.md:869`).
  **Blizzards eigen hotfixtekst (zelf gelezen, en-gb-spiegel
  `news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261107content`, sectie
  "November 6, 2026" / Dungeons and Raids / The Venomous Abyss / Ula'tek):** *"Reduced the number of
  targets selected by Serpent's Bite on all difficulties."* — **geen cijfer**, alleen Blizzards eigen
  zin, die vooral de 15% Caustic-Waves-impactschade vermeldt die ik zelf anders las dan de data-wachter
  (32% in mijn lezing van de en-gb-pagina vandaag versus 17% in de data-wachter's lezing van gisteren —
  zelfde regel, verschillende getallen; mogelijk is de pagina tussendoor bijgewerkt, of is één van ons
  verkeerd gelezen. Niet verder uitgezocht, hoort niet bij MH's content maar bij de API/data-wachters'
  terrein; genoemd zodat het niet als stilzwijgend bevestigd geldt).
  **Het concrete cijfer (3→2) komt uitsluitend van Wowheads eigen datamining**, niet van Blizzard:
  Wowhead News (Squishei, 6 nov, `wowhead.com/news/ulatek-nerfed-on-all-difficulties-hotfixes-now-live-383783`,
  zelf gelezen via Exa met cache-buster): *"we've confirmed the following from datamining: Serpent's
  Bite (Red Soaks) reduced to 2 players (was 3) on all difficulties. Grasping Fangs (Tethers) reduced
  to 2 players (was 3) on Normal and Heroic."* MEASURED, maar expliciet gelabeld als datamining door de
  bron zelf, niet als Blizzards eigen woorden.
  **Spell-ID-koppeling, zelf vastgesteld (de data-wachter liet dit nog open):** `Locales/RaidTips.lua:93`
  (enUS, Phase 3) zegt *"{SPELL:1295905} marks three players: split up and stand in their circles until
  it fades, then spread for {SPELL:1312967}"*. Wowheads eigen Phase-3-gidstekst (iMX3, gepubliceerd
  18 jul, dus van vóór deze hotfix) zegt *"three players will be marked by Serpent's Bite"* — zelfde
  getal als onze huidige tekst, bevestigt dat onze "drie" tot nu toe klopte. Een derde, onafhankelijke
  bron buiten Wowhead om koppelt dezelfde numerieke ID aan diezelfde naam: een MRT-raidnotitie
  (`mrt-notes.vercel.app/note/2063`, geraadpleegd via zoeken, niet zelf de live pagina gelezen) schrijft
  in haar Phase-3-regel letterlijk `{spell:1295905} Serpent's Bite: players SOAK MARKED CIRCLES until
  debuff clears` — exact dezelfde ID als in ons bestand, onafhankelijk van Wowhead. MEASURED (via
  search, niet zelf de pagina geopend — dus zwakker dan een eigen fetch, maar een tweede, van Wowhead
  onafhankelijke bron voor dezelfde ID-naam-koppeling).
  ⚠️ **Wat ik NIET kon vaststellen: of {SPELL:1312967} ("spread for …") Volatile Purge is.** Dezelfde
  MRT-notitie geeft Volatile Purge een ándere ID (`{spell:1306086}`) dan ons `{SPELL:1312967}` — kan een
  cast-ID vs. aura-ID-verschil zijn (normaal bij Blizzard) of een echte fout in één van de twee bronnen.
  Niet opgelost; raakt deze hotfix sowieso niet (geen van beide bronnen noemt een cijferwijziging op
  Volatile Purge), dus hier alleen genoemd zodat het niet als stilzwijgend gecontroleerd geldt.
  **Volledige scope, grep over heel Locales/ (positieve controle: dezelfde grep op `1295905` vindt
  precies de 8 bekende blokken, geen nul-resultaat):** `Locales/RaidTips.lua` enUS:93, itIT:261,
  nlNL:428, deDE:595, frFR:762, esES:929, ptBR:1096, en `Locales/ruRU.lua:4790` — alle acht zeggen
  letterlijk "drie"/"three"/"tre"/"trois"/"drei"/"tres"/"três"/"трех" bij deze SPELL-ID.
  **Niet in-game vastgesteld, dus geen MEASURED eindoordeel:** Blizzards eigen tekst geeft geen cijfer,
  het 3→2-cijfer is datamining (sterke bron, geen patch-notetekst), en de spell-ID-naamkoppeling steunt
  op twee secundaire bronnen (Wowhead + een MRT-notitie), niet op Blizzards eigen of DBM's broncode zelf
  — ik heb het DBM-GitHub-bestand voor Ula'tek niet kunnen vinden/lezen om dat laatste te bevestigen.
  → Als de koppeling en het cijfer kloppen, zegt onze tekst in 8 talen "drie" waar "twee" moet staan.
  Ik verander niets. **In-game verifiëren vóór een eventuele edit** (hoeveel cirkels Phase 3 daadwerkelijk
  zet, en of spell-ID 1295905 in de cliënt zelf naar Serpent's Bite wijst) — dit is precies het type
  claim waar Spec 31 om vroeg niet te citeren zonder eigen controle.
  **[RAAKT ONS]** (candidate, geen vastgestelde fout).

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261107content
  (zelf gelezen) · https://www.wowhead.com/news/ulatek-nerfed-on-all-difficulties-hotfixes-now-live-383783
  (zelf gelezen, datamining-claim expliciet zo gelabeld door de bron) ·
  https://www.wowhead.com/guide/midnight/raids/venomous-abyss-ulatek-boss-strategy-abilities (zelf
  gelezen, pre-hotfix gidstekst "three players") · https://mrt-notes.vercel.app/note/2063 (via search,
  niet zelf de pagina geopend — tweede, Wowhead-onafhankelijke ID-naamkoppeling) ·
  `docs/PTR_12.0.7_DATA.md:869` (zustervangst van vandaag, ter aanleiding, niet als enige bron) ·
  codebase: `Locales/RaidTips.lua:93,261,428,595,762,929,1096`, `Locales/ruRU.lua:4790` (positieve
  controle: alle acht gevonden, geen nul-resultaat).

- [2026-11-07] 🔁 **De "November 5, 2026"-sectie op Blizzards hotfixpagina is tussen [2026-11-06] en
  vandaag uitgebreid met content die het vorige run's en-gb-lezing niet liet zien — zelf nagelopen,
  niets actionable.** [2026-11-06] las onder "Hotfixes: November 5, 2026" precies drie subsecties
  (Creatures and NPCs, Delves/Shadowguard Point, Dungeons and Raids/Venomous-Abyss-tuning). Mijn eigen
  lezing vandaag van dezelfde en-gb-pagina (`?nocache=20261107content`, zelf gelezen) toont onder
  dezelfde datumkop **óók** Entombed Sentinels (Blood Venom-poelen kleiner/korter op Heroic+Mythic),
  Twin Fangs (Visceral Burst-schade -40% Mythic) en The Coiled Altar (Axegrinder-snelheid -20%,
  Gloombomb/Venom Rupture/Malevolent Resonance-schade omlaag, Gravebound Soul Fragments +2s Mythic,
  Spiteful Soulcoilers 2→1 op Mythic) — die stonden er bij [2026-11-06] kennelijk nog niet (Blizzards
  eigen paginatekst: *"This list will be updated as additional hotfixes are applied"*), of zijn toen
  gemist. Niet opnieuw als cache-val geteld: de datum op de sectie zelf is ongewijzigd ouder-dan-gisteren
  is hier niet van toepassing, dit is een later aangevulde sectie, geen stale cache.
  **Tegen onze eigen tips getoetst (`Locales/RaidTips.lua`, ENTOMBEDSENT/TWINFANGS/COILEDALTAR, enUS
  regels 45/77/85):** geen van de drie tips noemt een poelduur, een schadepercentage of een
  add-aantal dat deze tuning tegenspreekt — "Blood debuffs leave a pool when they run out" (Entombed
  Sentinels) noemt geen duur, de Twin Fangs-tip noemt "Visceral Burst" niet, en de huidige
  Coiled-Altar-tip (Zul'jan/Malacrass, orbs/ghosts/shield) noemt geen "Soulcoiler" en geen schadegetal
  bij Gloombomb/Gravebound. **Eén aansluitend, al bekend open testpunt: `docs/TESTLIJST.md:3566`
  vraagt al of niet-gemarkeerde spelers bij Gloombomb ook Gravebound-zielkopieën laten vallen — puur
  gedrag, geen getal, dus deze tuning raakt die vraag niet.** Zuivere Mythic/Heroic-schade-/duur-tuning
  op mechanieken die onze tekst wel noemt maar niet kwantificeert. MEASURED. **[RAAKT ONS NIET]**

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261107content
  (zelf gelezen, volledige "November 5, 2026"-sectie) · codebase: `Locales/RaidTips.lua:45,77,85`,
  `docs/TESTLIJST.md:3566` (alle vandaag gelezen). Vandaag is geen maandag, dus geen kaarten- of
  consumables-check (die secties zijn opzettelijk weggelaten, niet vergeten). Geen actiepunt dat ík
  oppak — ik rapporteer, een mens beslist.

- [2026-11-08] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks als [2026-11-07]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261108a` (en
  `&nocache=20261108b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `user_uvqy5939hswhgduu` (reply
  `8510682`), MrsBoojiePanda's debug-printregel (reply `8483898`), gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek (reply-keten tot `8095337`/`8092133`) — alle ids en
  timestamps byte-identiek aan [2026-11-07]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen
  concept-antwoord nodig.

- [2026-11-08] 🔁 **Geen zevende hotfix-dag; nieuwste sectie blijft "November 6, 2026" — zelf
  nagelezen, plus één nieuwe eigen check (Vashnik the Malignant) die niets oplevert.** MEASURED,
  zelf gelezen (`news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261108content2`,
  volledige Dungeons and Raids/Delves/Items/Labyrinth/Classes-secties): nieuwste datumkop blijft
  "November 6, 2026" (Vashnik the Malignant Mythic-tuning + Ula'tek health-scaling), byte-voor-byte
  dezelfde inhoud als [2026-11-07]. Onafhankelijk bevestigd door een derde, niet eerder
  geraadpleegde bron (`thewowdb.com/guides/midnight/patch-12-1/`, "data last verified
  2026-11-07"): hun eigen "Newest hotfix notes"-lijst noemt als nieuwste exact dezelfde twee
  Nov-6-regels (Vashnik Malignance -37%/16s, Ula'tek health-scaling) — geen cache-val, drie
  onafhankelijke bronnen (deze run, PTR-watch vandaag, API-watch vandaag) zien dezelfde stilstand.

  **Eigen, nieuwe check: "Vashnik, the Malignant" (de raid-baas, Mythic-tuning vandaag) is NIET
  dezelfde entiteit als onze bekende "Disciple of Vashnik" (delve-baas in Shadowguard
  Point/Atal'Aman).** `Modules/RaidCoachData.lua:108` heeft een rosterregel (`key = "vashnik",
  name = "Vashnik the Malignant", encounterID = 2882`), maar een grep op
  `Vashnik|Malignance|Malignant` in `Locales/RaidTips.lua` geeft **nul** treffers — positieve
  controle in dezelfde run, dezelfde grep op `Ula'tek|Lost Explorers|Entombed Sentinels|Twin
  Fangs|Coiled Altar` vindt die namen wél in datzelfde bestand, dus geen zoekfout. We hebben voor
  deze baas dus een naam in de rooster-data maar GEEN strategietekst om tegen deze hotfix te
  toetsen. Zuivere Mythic-schade-/duurtuning (37%/16s) op een mechaniek die wij nergens noemen.
  MEASURED. **[RAAKT ONS NIET]**

  Verder: geen Professions- of Quests-hotfixes sinds 6 nov; de Items-/Labyrinth-regels van 27-30
  okt (Rexxar-pantserset, Azshara's mantels, twee UI-bugs) staan al in eerdere entries verwerkt en
  zijn puur cosmetisch/bugfix zonder getal of naam die wij noemen. De Aqir-Invasions-vervaldatum
  (12.1.7) is vandaag al volledig gelogd door de data-wachter (`docs/PTR_12.0.7_DATA.md:873`,
  raakt `MountProgress.lua`/`MidnightAchList.lua`) — bewust niet dubbel geteld, dat is
  uitdrukkelijk hun lane, niet de mijne (zie hun eigen regel 875).

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261108content2
  (zelf gelezen) · https://thewowdb.com/guides/midnight/patch-12-1/ (zelf gelezen, kruiscontrole) ·
  codebase: `Modules/RaidCoachData.lua:106-110`, `Locales/RaidTips.lua` (grep, positieve controle).
  Vandaag is zondag, geen maandag: de kaarten- en consumables-secties zijn dus opzettelijk
  weggelaten. Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist.

- [2026-11-09] 💬 **CurseForge: geen open reacties (3 draadjes gelezen, zelfde reeks en ids als
  [2026-11-08]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261109a`
  via Exa, één fetch volstond (`pagination.totalCount: 8`, niet ouder dan gisteren, dus geen tweede
  nocache-fetch nodig). Dezelfde drie draadjes als [2026-11-08], allemaal nog beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`), ids en timestamps byte-identiek: `8509224`
  (user_uvqy5939hswhgduu, esES/esMX-fix) → reply `8510682`; `8414729` (MrsBoojiePanda,
  debug-printregel) → reply `8483898`; `8090710` (gadrinonturalyon, coffer-key-shards/3D-boss-model)
  → reply-keten tot `8095337`/`8092133`. MEASURED. Geen open reactie, dus geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261109a
  (zelf gelezen via Exa).

- [2026-11-09] 🔁 **Geen achtste hotfix-dag; nieuwste sectie blijft "November 6, 2026" — bevestigd met
  een vers "last verified"-stempel dat juist vooruitschuift, dus geen cache-val.** MEASURED, zelf
  gelezen (`news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261109a`,
  volledige inhoud): nieuwste datumkop nog steeds "November 6, 2026" (Vashnik the Malignant
  Mythic-tuning, Ula'tek health-scaling), byte-voor-byte dezelfde tekst als [2026-11-08]. Onafhankelijk
  bevestigd via `thewowdb.com/guides/midnight/patch-12-1/?nocache=20261109a`: zelfde twee
  Nov-6-regels staan boven in "Newest hotfix notes", en de pagina's eigen "data last verified"-datum
  is vandaag doorgeschoven naar 2026-11-08 (gisteren nog 2026-11-07) — de pagina wordt dus wél
  vernieuwd, en het nieuwste dat hij toont is nog steeds Nov 6, geen cache-symptoom. Geen Professions-
  of Quests-hotfixes in het hele venster 27 okt–6 nov (herbevestigd).

  Twee bijvangsten, vandaag voor het eerst gemeten: (1) onze spelling "Vicious Echoes"
  (`Locales/RaidTips.lua:100`) is de juiste naam — Wowhead spell=1310764 en vier boss-gidsen
  bevestigen "Vicious Echoes"; Blizzards eigen hotfix-tekst van 6 nov schrijft toevallig "Viscous
  Echoes" (vermoedelijk hún typo). Geen actie. (2) de "Malignance" uit de Nov-6-raidtuning (Vashnik,
  encounterID 2882) en de "malignance" van onze delve-baas Disciple of Vashnik
  (`Modules/DelveSpellIds.lua:41`, spell-id in de buurt van 1311540) zijn zeker twee verschillende
  spells die toevallig dezelfde Engelse naam dragen — bevestigd via spell-id, niet via tekst, dus
  geen Mother's-Wrath/Toxic-Deluge-herhaling. Sluit de openstaande vraag van [2026-11-08] af.
  **[RAAKT ONS NIET]**

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261109a
  (zelf gelezen) · https://thewowdb.com/guides/midnight/patch-12-1/?nocache=20261109a (zelf gelezen) ·
  Wowhead spell=1310764 (Vicious Echoes), spell=1311540 (Malignance, Disciple of Vashnik) ·
  codebase: `Locales/RaidTips.lua:100`, `Modules/DelveSpellIds.lua:41`, `Modules/RaidCoachData.lua:108,112`.

- [2026-11-09] ⚠️ **Mogelijke tegenspraak: onze Ula'tek-tip zegt "marks two players" bij Serpent's
  Bite, en de Nov-6-hotfix verlaagt het aantal doelen van diezelfde spell.** INFERRED (Blizzards
  patch note geeft geen cijfer, dus geen volledig MEASURED weerlegging — in-game checken nodig).
  Bewijsketen: `Locales/RaidTips.lua:93` (RAID_BOSS_ULATEK_STEPS, alle 7 taalpacks): "{SPELL:1295905}
  marks two players: split up and stand in their circles until it fades, then spread for
  {SPELL:1312967}." Spell-id 1295905 is bevestigd Serpent's Bite (Wowhead spell=1295905/serpents-bite
  — de id zelf klopt, niet alleen de naam). De hotfix van 6 nov zegt letterlijk: "Reduced the number
  of targets selected by Serpent's Bite on all difficulties." Onze eigen `CHANGELOG_500_9`
  (`Locales/enUS.lua:3884`) bevestigt dat "two players" zelf al een eerder bijgewerkte waarde is
  ("Ula'tek's Serpent's Bite now says two players"), dus het kan na deze hotfix weer kloppen of net
  achterhaald zijn. Positieve controle: de grep op `{SPELL:1295905}` geeft wél een treffer (regel 93,
  alle 7 packs) — geen stilte-is-afwezigheid-geval. Niet te meten zonder de client: het oude/nieuwe
  aantal zelf (Blizzard geeft alleen "reduced", geen cijfer). **[RAAKT ONS]** — graag bij de volgende
  Venomous Abyss-clear (Rob of Cisca) checken hoeveel spelers Serpent's Bite in fase 3 nu markeert;
  is het niet meer twee, dan moet `RAID_BOSS_ULATEK_STEPS` (regel 93, alle 7 taalpacks) aangepast.
  Ter controle geen tegenspraak bij de overige Nov-6-Ula'tek-tuning (Grasping Fangs, Call of the
  Serpent, Caustic Waves, Malice, Virulent Spit, Falling Debris, Unchecked Rage, Noxious Splash,
  Putrid Membrane, health-scaling): die mechanieken staan wel in onze tip maar zonder kwantificering,
  dus niets om te weerspreken.

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261109a
  (zelf gelezen) · Wowhead spell=1295905/serpents-bite (via Exa) · codebase:
  `Locales/RaidTips.lua:93,98,99,100,167`, `Locales/enUS.lua:3884`.

- [2026-11-09] 🃏 **Kaarten: Icy Veins gecheckt voor alle 40 specs (cache-buster), Method.gg en
  Wowhead NIET gecheckt voor geen van de 40 — reken die twee overal als ongecontroleerd, niet als
  "nog goed".** Eén echte wijziging nodig: **PLAYCARD_1480_HERO1** (Devourer Demon Hunter,
  `Modules/PlayCards.lua` rond regel 361) — de kaart zegt zelf al sinds 11 okt "12.1.5 changes
  Void-Scarred… HERO1 needs a recheck" en houdt bewust `why.interface = 120100`, maar dat rechecken
  is nooit gebeurd: Blizzards 12.1.5 Content Update Notes (13 okt 2026, bevestigd door Icy Veins'
  devourer-demon-hunter-pve-dps-guide, "last updated" 12 okt) zeggen dat Demonic Intensity nú
  Collapsing Star de cooldown van The Hunt laat resetten, en Violent Transformation nú Soul
  Immolation reset i.p.v. The Hunt (omgedraaid) — bijna een maand overdue. HERO1-tekst in
  `Locales/enUS.lua` moet herschreven en `why.interface` naar 120105 zodra gecontroleerd. Vals
  alarm, kaart blijft goed: Fire Mage (63), Affliction Warlock (265), Destruction Warlock (267) —
  Icy Veins-datum nu later dan onze source, maar de update is zuivere schade-tuning (geen
  knopvolgorde-wijziging). Niet volledig afgerond: Survival Hunter (255) — alleen overzicht gelezen,
  prioriteitsregels niet woord-voor-woord vergeleken; behandel als niet-gecontroleerd. Overige 35
  specs: Icy Veins toont overal "Last Updated: Oct 12, 2026" (de patch-brede 12.1.5-refresh, van
  vóór onze eigen 11-/21-/22-okt-audit) — alleen een datum-check, geen regel-voor-regel vergelijking,
  en Method.gg/Wowhead voor geen van de 40 bezocht. Geen class-hotfix de afgelopen week die HOE je
  speelt verandert (2–9 nov: alleen schadeprocenten en bugfixes zonder knoppenimpact); een
  rondgaande forumpost over "Class Tuning Incoming — November 10" gaat over WoW: Forever, niet over
  Retail/Midnight 12.1, dus niet relevant hier. MEASURED waar aangegeven, verder expliciet
  niet-gecontroleerd. Mens beslist over de HERO1-edit.

  — bron: Icy Veins devourer-demon-hunter-pve-dps-guide, fire-mage-pve-dps-guide,
  affliction-warlock-pve-dps-guide, destruction-warlock-pve-dps-guide, survival-hunter-pve-dps-guide
  (alle via Exa, cache-buster) · Blizzard 12.1.5 Content Update Notes (13 okt 2026) · codebase:
  `Modules/PlayCards.lua` (regel ~361), `Locales/enUS.lua` (PLAYCARD_1480_*).

- [2026-11-09] 🧪 **Consumables: `tools/check_consumables.py` faalde op alle 39 specs (`Tunnel
  connection failed: 403 Forbidden`, egress-proxy blokkeert urllib naar icy-veins.com) — uitgeweken
  naar Exa met `?nocache=20261109` op alle 39 gems-enchants-consumables-pagina's.** Elke pagina
  toont "Last Updated: Oct 12, 2026" (27 dagen oud) — geen van de 39 is sinds de vorige check
  bijgewerkt. Flask en combat-potion van alle 39 specs vergeleken tegen
  `data/consumables_wowhead.json`: geen nieuwe afwijkingen. De drie al bekende uitzonderingen (12
  okt, met 3 bronnen nagekeken) staan nog zo: DK Unholy flask (IV: Flask of the Shattered Sun, wij:
  Flask of the Magisters), Paladin Protection flask (IV: Flask of the Shattered Sun, wij: Flask of
  the Blood Knights), Rogue Outlaw combat potion (IV: Potion of Recklessness, wij: Light's
  Potential, Recklessness staat al als alternate) — **bekende afwijkingen (12 okt met 3 bronnen
  nagekeken): 3, ongewijzigd**. Een aantal specs (Blood DK, Devastation Evoker, Feral/Restoration
  Druid, Subtlety Rogue, Enhancement Shaman, Affliction/Destruction Warlock, Arms/Fury/Protection
  Warrior) geeft op de pagina zelf een stat-afhankelijke conditionele keuze ("X als je weinig Y
  hebt, anders Z") in plaats van één harde aanbeveling — geen eenduidige afwijking, dus niet
  gerapporteerd. Geen hotfix/patch deze week die een consumable toevoegt of wijzigt (volgens
  `docs/API_WATCH.md` van vandaag: nieuwste hotfixes blijven 6 nov, raid-tuning en
  Forever-wereldwerk, geen item-/consumable-regel). Alle 39 specs zijn deze week gecontroleerd.
  MEASURED.

  — bron: Icy Veins gems-enchants-consumables-pagina's van alle 39 specs (via Exa, cache-buster
  `?nocache=20261109`) · `data/consumables_wowhead.json` · `docs/API_WATCH.md` (vandaag).

- [2026-11-10] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks en ids als
  [2026-11-09]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261110a`
  (en `&nocache=20261110b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682`
  (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`
  (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710`
  → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-09].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261110a
  (en `&nocache=20261110b`), beide zelf gelezen via Exa.

- [2026-11-10] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "November 6, 2026", al volledig
  verwerkt op [2026-11-06]/[2026-11-07]; geen nieuwe eigen vondst in Delves, Professions, Quests of
  Items.** MEASURED, zelf gelezen (`news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026
  ?nocache=20261110content`, volledige Dungeons and Raids/Delves/Items/Labyrinth/Classes-secties):
  byte-voor-byte dezelfde inhoud als [2026-11-08]/[2026-11-09] — geen vijfde datumkop boven "November
  6, 2026", geen Professions- of Quests-regel in het hele venster 27 okt–6 nov.
  **Positieve controle tegen cache, dezelfde run:** `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` en
  `docs/PTR_12.0.7_DATA.md` (alle drie gedateerd vandaag) zagen elk zelf verse, niet-Midnight content
  van vandaag (o.a. bluetracker.gg's "PvP Faction Balance Updates — November 10", Kaivax 02:05 UTC,
  en tientallen vandaag-gedateerde forumdraadjes) — het systeem mist dus geen activiteit van vandaag;
  de stilstand op de Midnight-hotfixpagina zelf is een echte meting, geen cache-val.
  De twee nog openstaande candidates krijgen vandaag geen nieuwe informatie en blijven ongewijzigd
  wachten op een in-game check door Rob of Cisca: de Iku/Nama → Epu/Nema-naamswissel in
  `Locales/RaidTips.lua` + `Locales/ruRU.lua` (8 taalpakketten, [2026-11-06]) en de mogelijke
  Serpent's-Bite drie-naar-twee-tegenspraak in `Locales/RaidTips.lua:93` ([2026-11-07]/[2026-11-09]) —
  geen van beide bestanden is sinds [2026-11-09] gewijzigd (`git log -- Locales/RaidTips.lua
  Locales/ruRU.lua`, vandaag gecontroleerd). Vandaag is dinsdag, geen maandag: de kaarten- en
  consumables-secties zijn dus opzettelijk weggelaten, niet vergeten. MEASURED. **[RAAKT ONS NIET]**

  — bron: https://news.blizzard.com/en-gb/article/24307310/hotfixes-november-6-2026?nocache=20261110content
  (zelf gelezen) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md` (alle
  vandaag, kruiscontrole) · codebase: `git log -- Locales/RaidTips.lua Locales/ruRU.lua` (vandaag).

- [2026-11-11] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks en ids als
  [2026-11-10]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261111c`
  (en `&nocache=20261111d` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682`
  (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`
  (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710`
  → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-10].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261111c
  (en `&nocache=20261111d`), beide zelf gelezen via Exa.

- [2026-11-11] 🔁 **Geen nieuwe hotfix-sectie — nieuwste blijft "November 6, 2026", al volledig
  verwerkt op [2026-11-06]/[2026-11-07]; geen nieuwe eigen vondst in Delves, Professions, Quests of
  Items.** MEASURED, zelf gelezen (`news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261111content`,
  volledige Midnight-sectie): nieuwste Midnight-hotfixsectie blijft "Hotfixes: November 6, 2026" —
  zevende dag zonder nieuwe sectie, geen nieuwe Delves-, Professions-, Quests- of Items-regel.
  **Positieve controle tegen cache, dezelfde run:** `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md` en
  `docs/PTR_12.0.7_DATA.md` (alle drie gedateerd vandaag) zagen elk zelf verse, niet-Midnight content
  van vandaag (o.a. de PTR-watch's wago.tools/forum-check, de data-watch's `bluetracker.gg` met een
  post "1 uur geleden" en tientallen vandaag-gedateerde forumdraadjes) — het systeem mist dus geen
  activiteit van vandaag; de stilstand op de Midnight-hotfixpagina zelf is een echte meting, geen
  cache-val. De twee nog openstaande candidates krijgen vandaag geen nieuwe informatie en blijven
  ongewijzigd wachten op een in-game check door Rob of Cisca: de Iku/Nama → Epu/Nema-naamswissel in
  `Locales/RaidTips.lua` + `Locales/ruRU.lua` (8 taalpakketten, [2026-11-06]) en de mogelijke
  Serpent's-Bite drie-naar-twee-tegenspraak in `Locales/RaidTips.lua:93` ([2026-11-07]/[2026-11-09]) —
  geen van beide bestanden is sinds [2026-11-09] gewijzigd (`git log -- Locales/RaidTips.lua
  Locales/ruRU.lua`, vandaag opnieuw gecontroleerd, laatste commits ruim voor 9 nov). Vandaag is
  woensdag, geen maandag: de kaarten- en consumables-secties zijn dus opzettelijk weggelaten, niet
  vergeten. MEASURED. **[RAAKT ONS NIET]**

  — bron: https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261111content (zelf
  gelezen) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md` (alle vandaag,
  kruiscontrole) · codebase: `git log -- Locales/RaidTips.lua Locales/ruRU.lua` (vandaag).
  Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist.

- [2026-11-11] 🕰️ **Forever-inhaalronde (extra run): één echte tegenspraak — onze Enhancement-Shaman
  hoofdstat-flip bij Mental Dexterity is sinds Blizzards eigen 6-nov-aankondiging en de 10-nov-hotfix
  averechts.** Gelezen: alle vier "WoW: Forever Hotfixes"-artikelen sinds launch (5, 6, 9 en 10 nov,
  `news.blizzard.com/en-us/article/24315281`, volledige tekst via Exa — het eigen feed-overzicht met
  `?nocache=20261111fcatchup` gaf alleen een afgeknipte/dubbelzinnige snippet, dus de volledige
  artikelteksten komen uit een gerichte zoekslag, niet uit die ene fetch; **MEASURED (via search, niet
  zelf de ruwe pagina gelezen)**, maar elke sectie staat byte-identiek op minstens twee onafhankelijke
  bronnen: Blizzard zelf + mein-mmo.de (10 nov, vertaald) + patchbeat.net (10 nov) + eu.forums.blizzard.com
  (Kaivax' eigen forumpost, 6 nov)) en twee blue posts die de data-wachter vandaag wel zag maar bewust
  niet meenam ("niet mijn terrein toen"): **"Class Tuning Incoming - November 10"** (Kaivax,
  forums.blizzard.com/.../2404092, 6 nov 21:11 UTC) en **"PvP Faction Balance Updates - November 10"**
  (Kaivax, bluetracker.gg/wow/topic/us-en/2408781, 10 nov 02:05 UTC) — beide **MEASURED (via search)**,
  elk op drie onafhankelijke spiegels (bluetracker.gg, foreverdb.app, forevertracker.com/arctium.io)
  met identieke tekst gevonden. Geen nieuwere Forever-hotfixsectie dan "November 10, 2026" gevonden —
  Arctium's blue-post-feed (gelezen via de data-wachter van vandaag èn hier opnieuw bevestigd) toont dat
  artikel als het nieuwste Forever-stuk, gepost 11 nov.

  **De tegenspraak (MEASURED):** `Modules/ForeverMainStats.lua:32-33` geeft Enhancement Shaman
  `main = { "STRENGTH", "INTELLECT" }` maar met een `later = { talent = "Mental Dexterity", main =
  { "INTELLECT", "STRENGTH" } }` — zodra de speler Mental Dexterity kent, wisselt onze quest-reward-hint
  (dit draait ook echt: `Modules/ForeverQuestHint.lua:150-156` leest `def.later` zodra
  `ns.ForeverKnownSpell(def.later.talent)` waar is) naar **Intellect als hoofdstat**. Die keuze komt uit
  `docs/forever/FOREVER_MAIN_STATS_2026-11-07.md:81/167/230-234`, geschreven op basis van een toen
  GEMETEN Mental-Dexterity-ratio van **"50/100/150 % of Int (was 33/67/100)"** — dus een sterke
  Intellect-conversie die de flip rechtvaardigde. **Sinds de hotfix van 10 nov is die ratio terug naar
  "33/66/100% (was 50/100/150%)"** — letterlijk terug naar het niveau dat op 7 nov nog als "oud/zwak"
  gold — en Blizzards eigen blue post van 6 nov zegt vooraf expliciet waarom: *"We plan to make changes
  so that Strength is always their strongest stat, and Enhancement Shamans will not prefer gear
  intended for Mages and Warlocks... Enhancement Shaman players who are leveling up will want to
  collect Strength and Attack Power gear from now on."* Onze `later`-flip doet sinds 10 nov dus het
  tegenovergestelde van wat Blizzard zelf als bedoeld ontwerp aankondigde én doorvoerde. **[RAAKT ONS]**
  — actiepunt voor een mens: de `later`-regel op `ForeverMainStats.lua:32-33` voor SHAMAN heroverwegen
  (terugdraaien naar Strength, of de flip helemaal weghalen); ik verander niets, ik meld het alleen.
  Geen andere klasse in diezelfde blue post genoemd (alleen Hunter-pet-/Warlock-Voidwalker-health, geen
  hoofdstat) — Paladins `later`-flip bij "Champion of the Light" (`:26-27`) en Hunters bij "Careful Aim"
  (`:28-29`) zijn dus niet onderzocht geraakt door deze aankondiging.

  **Nagelopen en in orde (geen tegenspraak):** de 5-nov-hotfix *"Zephras - Lotheluum Starbreeze now
  offers training to Druids as expected"* — die NPC staat al correct als Druid-trainer in
  `Modules/ForeverTrainerSpots.lua:34` (npc 252359, Zephras Isle, map 2521); onze data is van 7 nov, ná
  de fix, dus consistent, geen actie. De 5-nov-fix *"trade supply vendors on Zephras Isle didn't sell
  apprentice tradeskill bags"* — onze twee Zephras-Isle-"Trade Supplies"-vendors staan in
  `Modules/ForeverVendorSpots.lua:297,437` (Belandiel Farflight, Iallion Featherfall), GEMETEN 9 nov
  (ná de fix); **INFERRED, niet MEASURED**: ik heb de vier item-ID's (2901, 5956, 6256, 7005) niet
  individueel tegen "apprentice tradeskill bag" nagezocht, dus ik kan niet zeggen of die bag er expliciet
  bij staat — wel dat de meetdatum na de fix ligt, wat een stille tegenspraak onwaarschijnlijk maakt.
  *"Dungeon Enemy XP Increased"* (10 nov, +50% op alle dungeon-kills) en *"PvP Faction Balance Updates"*
  raken geen enkele MH-Forever-claim: grof gezocht op XP/leveling/PvP/faction-balance/queue in
  `Modules/Forever*.lua` en `docs/forever/*.md` geeft alleen niet-MH-claims (reviews van andere addons
  zoals Leatrix Maps en OpenMap) — **positieve controle in dezelfde zoekslag**: diezelfde grep vindt wél
  echte dungeon-vermeldingen in die review-docs, dus het patroon werkt, de afwezigheid in MH's eigen
  bestanden is een echte meting. **[RAAKT ONS NIET]** voor beide.

  **Overige gescande hotfix-regels (5/6/9/10 nov), bewust [RAAKT ONS NIET]:** Stormstrike-tuning
  (schade 150%→100% weapon damage, cooldown 6s→8s) raakt alleen het getal, niet het keybind/niveau dat
  `Modules/ForeverMacros.lua:468` en `Modules/ForeverBlock_Shaman.lua:25` claimen (key 3, niveau 40) —
  positieve controle: dezelfde grep die Stormstrike/Windfury in onze bestanden vindt, vindt ook "Mental
  Dexterity" nergens buiten `ForeverMainStats.lua`/`ForeverQuestHint.lua`, dus het zoekpatroon mist geen
  vindplaats. Hunter-pet-health (150%→115%), Warlock Voidwalker/Incubus/Succubus-health, Priest
  Shadowform/Power Infusion, de Cooldown-Manager-toevoegingen (Maelstrom Weapon, Redoubt, Seals,
  Lacerate/Berserk) en alle Alchemy/Blacksmithing/Cooking/Enchanting/Engineering/Fishing-prijs- en
  skill-fixes, en alle dungeon-interne bugfixes (Alcaz Prison, Blackfathom Deeps, Blackrock Depths, The
  Drowned City, The Shaper's Terrace) en questfixes: geen van deze noemt een spell-ID, niveau, prijs of
  regel die een Forever-bestand van MH claimt (0 treffers op Vulgara/Shriekling/pet-families, 0 op
  Zephras+Taurajo/Thunder-Bluff-vluchtroute). **[RAAKT ONS NIET]**

  — bron: https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-10-2026 ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-6-2026 ·
  https://news.blizzard.com/en-gb/article/24315281/wow-forever-hotfixes-november-5-2026 ·
  https://us.forums.blizzard.com/en/wow/t/class-tuning-incoming-november-10/2404092 ·
  https://www.bluetracker.gg/wow/topic/us-en/2408781-pvp-faction-balance-updates-november-10/ ·
  https://www.foreverdb.app/en/forever/blue-tracker/us/30830227 · https://arctium.io/blue-posts/1824 ·
  https://mein-mmo.de/en/wow-forever-hotfixes-from-november-10-2026-patch-notes-with-adjustments-for-classes-and-dungeons,1595768/
  · codebase: `Modules/ForeverMainStats.lua`, `Modules/ForeverQuestHint.lua`,
  `Modules/ForeverTrainerSpots.lua`, `Modules/ForeverVendorSpots.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverBlock_Shaman.lua`, `docs/forever/FOREVER_MAIN_STATS_2026-11-07.md` (alle vandaag
  bekeken). Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist.
- [2026-11-12] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks en ids als
  [2026-11-11]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261112a`
  (en `&nocache=20261112b` als tweede, onafhankelijke fetch) via Exa, beide volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682`
  (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`
  (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710`
  → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-11].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261112a
  (en `&nocache=20261112b`), beide zelf gelezen via Exa.

- [2026-11-12] 🔁 **Geen nieuwe Midnight-hotfixsectie — nieuwste blijft "November 6, 2026", nu de
  achtste dag; wel een nieuw Forever-hotfixartikel (11 nov), met één echte tegenspraak: onze Priest
  "Beginner mistakes" zegt dat Confounding Flash niet in Shadowform werkt — Blizzard heeft dat op 11
  nov juist gerepareerd.**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gezocht en gelezen (`news.blizzard.com` via
  WebSearch/Exa, sleutelzin "Hotfixes: November <datum>, 2026"): het nieuwste artikel blijft
  "Hotfixes: November 6, 2026" (`news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026`,
  gepubliceerd 7 nov 01:08 UTC) — al volledig verwerkt op [2026-11-06]/[2026-11-07], geen nieuwe
  Delves-, Professions-, Quests- of Items-regel. Onafhankelijk bevestigd door `exwind.net/enUS/blue/`
  (blue-post-aggregator, laatst bijgewerkt 10 nov, toont dezelfde "November 6"-post als nieuwste
  Midnight-item) en door drie andere wachters die vandaag ditzelfde artikel als nieuwste aanmerken
  (`docs/PTR_12.0.7_DATA.md` [2026-11-12]: "zevende dag zonder nieuwe Midnight-sectie", bevestigd via
  `thewowdb.com/hotfixes` en `fullsendwow.com/changes/hotfixes`). **Positieve controle tegen cache,
  zelfde run:** dezelfde zoekslag leverde zonder moeite het vérse Forever-artikel van vandaag op (zie
  hieronder) en `docs/API_WATCH.md`/`docs/PTR_12.1_WATCH.md`/`docs/PTR_12.0.7_DATA.md` zagen elk zelf
  verse, vandaag-gedateerde content op andere bronnen — het systeem mist dus geen activiteit van
  vandaag, de stilstand op de Midnight-hotfixpagina zelf is een echte meting. **[RAAKT ONS NIET]**

  **Forever: nieuw artikel, één echte tegenspraak.** MEASURED, zelf gelezen op vier onafhankelijke
  spiegels: `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-11-2026`
  (gepubliceerd 12 nov 00:46 UTC), `bluetracker.gg/wow/topic/us-en/24315281-...`,
  `wowforeverplaybook.com/wow-forever-hotfixes` (herleest Blizzards post, "11 November 2026"-blok) en
  `seramate.com/news/forever/2026/11/12/forever-hotfixes-tailoring-bags-nov-11-4ad36109` — alle vier
  woord-voor-woord gelijk. Secties: Classes (Druid Feral/Pounce Bleed, Hunter/Volley, Paladin/
  Judgement als Ranged Attack, Retribution/Unsealed Fury, Priest/Confounding Flash + Twilight Focus,
  Shaman/Flametongue Totem Rank 2), Customer Support (Item Restoration uitgeschakeld), Enemies and
  NPCs (Riverglades: Twilight Enforcer, Executioner Morg, Twilight Forgemaster), Items (Bloody Claws
  of Attack, Earthen Silk Slippers), Professions/Tailoring (5 lage-levelzakken: materiaal- en
  slotaanpassing), Quests (Western Plaguelands, Arathi Highlands, Feralas) en World (Shen'dralas-
  mount-fix).

  🔴 **Tegenspraak (MEASURED):** `Modules/ForeverHowToPlay.lua:273` — Priest, "Beginner mistakes" —
  zegt: *"Healing in Shadowform. No healing spell works in Shadowform. Fear Ward and the Dwarf and
  Gnome race spells (Chastise, Confounding Flash) do not work in it either."* De hotfix van 11 nov
  zegt letterlijk het omgekeerde voor één van die twee spreuken: *"Confounding Flash (Gnome) can now
  correctly be used while in Shadowform."* Onze bewering was waar tot en met 10 nov en is sinds 11 nov
  niet meer waar voor Confounding Flash specifiek; voor Chastise zegt de hotfix niets, dus die regel
  blijft onbevestigd zoals hij was. `Confounding Flash` staat ook als spell-ID bekend
  (`Modules/ForeverSpellIds.lua:91`, `1277455`), dus dit is onze eigen tekst, niet een losse aanname.
  **[RAAKT ONS]** — actiepunt voor een mens: de zin op `ForeverHowToPlay.lua:273` aanpassen zodat hij
  Confounding Flash niet meer bij de "werkt niet in Shadowform"-lijst noemt (Chastise blijft erin
  staan, tenzij apart bevestigd). Ik verander niets, ik meld het alleen.

  **Nagelopen en geen tegenspraak (MEASURED, met positieve controle in dezelfde zoekslag — dezelfde
  grep-vorm vindt wél bestaande vermeldingen van bv. "Riverglades" als trainerzone, dus het patroon
  mist geen vindplaats):**
  - *"Rend and Tear now works on Pounce Bleed"* (Druid Feral) — de enige "Rend and Tear"-vermelding in
    onze code is `Modules/KeybindRoles_Druid.lua:194`, en die gaat over **Midnight (retail)**
    Guardian Druid (spec 104, Thrash), niet over Forever's Feral-talent. Andere game, andere klasse-
    uitwerking, geen raakvlak.
  - Hunter *Volley* (proc-/beweegfix) — `Modules/ForeverBlock_Hunter.lua:63` noemt Volley alleen als
    naam in een keybind-plaatsingslijst (`toBlockD`), geen uitspraak over proc- of kanaliseergedrag.
  - Paladin *Judgement* als Ranged Attack voor proc-doeleinden — `Modules/ForeverHowToPlay.lua:80`,
    `Modules/ForeverBlock_Paladin.lua:23`, `Modules/ForeverMacros.lua:454` noemen cooldown, zegel-
    vereiste en keybind, niets over melee/ranged-classificatie voor procs.
  - Retribution *Unsealed Fury* + Windfury Totem-interactie — `Modules/ForeverBlock_Shaman.lua:57-62`
    noemt Windfury Totem alleen als keybind-/totembalk-item, geen uitspraak over welke buffs het
    triggert.
  - Shaman *Flametongue Totem Rank 2*-bug — zelfde bestand, zelfde soort vermelding (plaatsingslijst),
    geen functionele claim.
  - Priest *Twilight Focus* (Holy-talent, werkt nu in Shadowform) — komt in geen enkel Forever-bestand
    voor; wij claimen niets over dit talent.
  - Enemies/NPCs (Twilight Enforcer, Executioner Morg, Twilight Forgemaster, Riverglades) —
    `Modules/ForeverProfTrainerSpots.lua`/`ForeverVendorSpots.lua` noemen Riverglades alleen als
    locatie van beroepstrainers/-vendors (bv. regel 77, 78, 104), niet deze vijandige NPC's.
  - Items (Bloody Claws of Attack, Earthen Silk Slippers) — nergens in de code.
  - Professions/Tailoring (Red Mageweave Bag, Green/Black Silk Pack, Green/Red Woolen Bag: materiaal-
    en slotaantal) — `Modules/ForeverReagentData.lua` is itemID-only gegenereerde data (geen namen,
    zie bestandskop) en bevat geen enkele "bag"/"pouch"/"pack"-naam; er is geen ander Forever-bestand
    dat bag-recepten met materiaal- of slotaantal claimt.
  - Quests (Western Plaguelands "Scarlet Diversions", Arathi Highlands "Witherbark Mallet"/"The Giant
    in the Den", Feralas "Freedom for All Creatures") en World (Shen'dralas-mount-fix) — geen van deze
    namen komt voor in `Modules/Forever*.lua`, `Locales/*.lua` of `docs/forever/*.md`.
  **[RAAKT ONS NIET]** voor alle bovenstaande.

  — bron: https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-11-2026 ·
  https://www.bluetracker.gg/wow/topic/us-en/24315281-wow-forever-hotfixes-november-11-2026/ ·
  https://wowforeverplaybook.com/wow-forever-hotfixes ·
  https://seramate.com/news/forever/2026/11/12/forever-hotfixes-tailoring-bags-nov-11-4ad36109 ·
  https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026 ·
  https://exwind.net/enUS/blue/ · codebase: `Modules/ForeverHowToPlay.lua`,
  `Modules/ForeverSpellIds.lua`, `Modules/KeybindRoles_Druid.lua`, `Modules/ForeverBlock_Hunter.lua`,
  `Modules/ForeverBlock_Paladin.lua`, `Modules/ForeverMacros.lua`, `Modules/ForeverBlock_Shaman.lua`,
  `Modules/ForeverProfTrainerSpots.lua`, `Modules/ForeverVendorSpots.lua`, `Modules/ForeverReagentData.lua`
  (alle vandaag bekeken). Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist. Vandaag is
  donderdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

- [2026-11-12] 🔁 **De twee open candidates (Iku/Nama → Epu/Nema en de mogelijke Serpent's-Bite
  drie-naar-twee-tegenspraak) krijgen vandaag geen nieuwe informatie.** MEASURED (meegelezen via
  `docs/PTR_12.0.7_DATA.md` [2026-11-12], die beide forumdraadjes vandaag zelf herlas): het
  naamswissel-draadje blijft op 3 reacties (6 nov), geen nieuwe Blizzard-bevestiging; het
  Serpent's-Bite-punt kreeg geen nieuwe hotfix-regel (Midnight bleef immers stil vandaag, zie hierboven).
  Geen van beide bestanden (`Locales/RaidTips.lua`, `Locales/ruRU.lua`) is sinds [2026-11-09] gewijzigd.
  Beide blijven ongewijzigd wachten op een in-game check door Rob of Cisca. **[RAAKT ONS NIET]** —
  geen actiepunt vandaag.

- [2026-11-13] 💬 **CurseForge: geen open reacties (3 draadjes, zelfde reeks en ids als
  [2026-11-12]).** `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261113a/b/c`
  via Exa, drie onafhankelijke fetches, allemaal volledig gelezen (JSON, `pagination.totalCount: 8`,
  identiek op elke poging). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste bericht
  in elke keten van `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682`
  (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`
  (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710`
  → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-12].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261113a
  (en `&nocache=20261113b/c`), alle drie zelf gelezen via Exa.

- [2026-11-13] 🔁 **Geen nieuwe Midnight-hotfixsectie — nieuwste blijft "November 6, 2026", nu de
  negende dag; ook het Forever-spoor is vandaag stil (nieuwste blijft "November 11, 2026", al
  volledig verwerkt op [2026-11-12]).**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gezocht en gelezen (WebSearch/Exa op
  `news.blizzard.com`, sleutelzin "Hotfixes: November <datum>, 2026"): het nieuwste artikel blijft
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026`, gepubliceerd 7 nov 01:08 UTC —
  al volledig verwerkt op [2026-11-06]/[2026-11-07], geen nieuwe Delves-, Professions-, Quests- of
  Items-regel sindsdien. **Positieve controle, zelfde run:** dezelfde zoekslag en dezelfde
  Exa-fetch (met cache-buster `?nocache=20261113`) op `news.blizzard.com/en-us/feed/world-of-warcraft`
  gaf wél vers materiaal terug (een podcast-aankondiging over WoW: Forever-lore, vandaag geplaatst) —
  het systeem haalt dus geen verstikte cache op, de stilstand op de Midnight-hotfixpagina zelf is een
  echte meting.

  **Forever, ook stil.** MEASURED: `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-12-2026`
  met cache-buster bestaat niet als eigen artikel — de URL redirect/toont nog steeds de inhoud van
  "WoW: Forever Hotfixes - November 11, 2026" (titel en datum 12 nov 00:46 UTC ongewijzigd t.o.v.
  gisteren). Die 11-nov-sectie (Confounding Flash/Shadowform, Riverglades, Tailoring-zakken, etc.) is
  al volledig tegen de code gecheckt op [2026-11-12], inclusief de ene echte tegenspraak
  (`Modules/ForeverHowToPlay.lua:273`, Confounding Flash in Shadowform) — die blijft openstaand voor
  een mens, ik verander er niets aan. Geen nieuwe Forever-hotfixdag om te checken.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026 ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261113 ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-12-2026?nocache=20261113
  (toont nog "November 11, 2026"). Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist.
  Vandaag is vrijdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

- [2026-11-14] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-13]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261114a/b` via Exa, twee
  onafhankelijke fetches, allemaal volledig gelezen (JSON, `pagination.totalCount: 8`, identiek op elke
  poging). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste bericht in elke keten van
  `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682` (timestamp `1791351710373`);
  MrsBoojiePanda's debug-printregel `8414729` → reply `8483898` (timestamp `1790842459727`);
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → reply-keten tot `8095337`/`8092133`
  — alle ids en timestamps byte-identiek aan [2026-11-13]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt,
  geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261114a
  (en `&nocache=20261114b`), beide zelf gelezen via Exa.

- [2026-11-14] 🆕 **Midnight blijft stil (negende dag, nieuwste nog steeds "November 6, 2026"); Forever
  heeft een nieuwe hotfixdag ("November 13, 2026") maar niets daarvan spreekt onze Forever-bestanden tegen.**

  **Midnight, geen nieuwe sectie.** MEASURED: `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026`
  met cache-buster (`?nocache=20261114`) toont nog steeds alleen de secties van 6 en 5 nov; de
  contentoverzichtspagina (`worldofwarcraft.blizzard.com/en-us/content-update-notes`) bevestigt "Hotfixes:
  November 6, 2026 — 7 days ago" als nieuwste Midnight-item. **Positieve controle, zelfde run:** dezelfde
  zoekslag liet wél vers materiaal zien — de News-lijst noemt "WoW: Forever Hotfixes - November 13, 2026 —
  2 hours ago" — dus het systeem haalt geen verstikte cache op; de stilstand op de Midnight-hotfixpagina
  zelf is een echte meting. Geen nieuwe Delves-, Professions-, Quests- of Items-regel sinds [2026-11-06]/
  [2026-11-07].

  **Forever: nieuwe sectie "November 13, 2026", volledig gelezen en tegen de code gezet.** Classes (een
  algemene DR-fix tegen creature-stuns; Druid Resto Wild Growth niet meer castbaar tijdens bewegen +
  healing-coëfficiënt 3,3%→6,6%; Mage Frost Nova nu wél correct gebroken door proc-/Blizzard-schade;
  Paladin Judgement of Command (de Seal of Command-variant) wordt een melee-attack en activeert on-hit
  effecten, een uitzondering op de 11-nov-regel dat Judgement zelf een Ranged Attack is; Priest Legacy
  Perk "Quick and the Dead" repareert nu de manakosten-korting op Divine Spirit; Shaman Windfury Totem
  werkt nu bij élke melee-ability, ook zonder main-hand-wapen; Warlock Siphon Life Rank 1 niet meer
  castbaar tijdens silence; Warrior Berserker Rage verwijdert nu Sap), Dungeons (0 XP bij trivial kills;
  Deadmines/Drowned City/Stratholme-fixes), Enemies/NPCs (Gnomeregan, Badlands, Eastern Plaguelands,
  Mulgore, Blasted Lands, Stranglethorn Vale, Zephras Isle — Nyalah Brightfire's vendor-voorraad), Items
  (Gloves of Holy Might, Glimmering Mithril Insignia, Cloak of the Fleshborer, Taran Icebreaker, Darkspear
  signet rings, Everstaring Abomination Eye, Bad Hat, Souvenir Sea Shell, Blessed Band of Light/Channeler's
  Ring-ruil) en Quests (10 queststukjes) — geen van deze namen of regels komt voor in `Modules/Forever*.lua`,
  `Locales/ForeverHowToPlay*.lua` of `docs/forever/*.md` als functionele claim, met drie uitzonderingen die
  ik apart gecontroleerd heb:
  - **Windfury Totem** — alleen als totembalk-item (`Modules/ForeverBlock_Shaman.lua:62`), geen uitspraak
    over welke abilities het triggert. Zelfde vermelding als op [2026-11-12].
  - **Frost Nova** — `Modules/ForeverHowToPlay.lua:114` zegt al "Damage can break it"; de hotfix repareert
    een bug zodat dat ook klopt in de praktijk. **Bevestigt** onze tekst, spreekt hem niet tegen.
  - **Nyalah Brightfire** (Zephras Isle) staat wél in `Modules/ForeverProfTrainerSpots.lua:305`, maar
    alleen als Cooking-trainer (naam/locatie/max skill); de hotfix gaat over haar vendor-voorraad, een
    ander gegeven dat wij niet claimen.
  **[RAAKT ONS NIET]** voor alle bovenstaande.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261114 ·
  http://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261114c ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-13-2026?nocache=20261114c
  (en `?nocache=20261114d`) · codebase: `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverBlock_Mage.lua`,
  `Modules/ForeverBlock_Paladin.lua`, `Modules/ForeverBlock_Shaman.lua`, `Modules/ForeverBlock_Warlock.lua`,
  `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverSpellIds.lua`, `Modules/ForeverTrainerData.lua`, `Modules/ForeverProfTrainerSpots.lua`,
  `Modules/ForeverVendorSpots.lua` (alle vandaag bekeken). Geen actiepunt dat ik oppak — ik rapporteer, een
  mens beslist. Vandaag is zaterdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk
  weggelaten.

- [2026-11-15] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-14]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261115a` (en
  `&nocache=20261115b`), twee onafhankelijke fetches via Exa, allemaal volledig gelezen (JSON,
  `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren, allemaal beantwoord (nieuwste
  bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix `8509224` → reply `8510682`
  (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`
  (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710`
  → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-14].
  MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261115a
  (en `&nocache=20261115b`), beide zelf gelezen via Exa.

- [2026-11-15] 🔁 **Geen nieuwe Midnight-hotfixsectie (nu de tiende dag); Forever-spoor ook stil
  (nieuwste blijft "November 13, 2026", al volledig verwerkt op [2026-11-14]).**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (cache-buster `?nocache=20261115a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de
  secties van 6 en 5 nov (Vashnik/Ula'tek-tuning, resp. de Tortollan-naamswijziging + Shadowguard
  Point + Venomous Abyss-tuning — allemaal al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog
  openstaande [RAAKT ONS]-punt daar: Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` e.a., een mens
  beslist). **Positieve controle, zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes`
  (zelfde cache-buster) zegt nu **"8 days ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+8=15
  nov, precies vandaag; was het een verstikte cache van gisteren geweest, had daar "7 days ago"
  gestaan. De relatieve teller loopt dus mee, de pagina is vers, en de stilstand op de hotfixpagina
  zelf is een echte meting, geen cache-artefact. Geen nieuwe Delves-, Professions-, Quests- of
  Items-regel sinds [2026-11-06]/[2026-11-07].

  **Forever, ook stil.** MEASURED: `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-13-2026`
  en de nieuwsfeed-pagina (beide met cache-buster `?nocache=20261115a`) tonen nog steeds "WoW: Forever
  Hotfixes - November 13, 2026" (gepubliceerd 14 nov) als nieuwste; geen Nov 14-sectie, geen titel die
  ouder is dan wat [2026-11-14] al vastlegde — geen cache-artefact. Die Nov 13-sectie (DR tegen
  creature-stuns, Druid Resto Wild Growth, Mage Frost Nova, Paladin Judgement of Command, Priest
  "Quick and the Dead", Shaman Windfury Totem, Warlock Siphon Life, Warrior Berserker Rage, trivial-XP,
  dungeon- en NPC-fixes) is al volledig tegen `Modules/Forever*.lua` en `Locales/ForeverHowToPlay*.lua`
  gezet op [2026-11-14], met de drie uitzonderingen die toen apart gecontroleerd zijn (Windfury Totem,
  Frost Nova, Nyalah Brightfire) — geen nieuwe informatie om daar nog aan toe te voegen. Geen nieuwe
  Forever-hotfixdag om te checken.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261115a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261115a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-13-2026?nocache=20261115a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261115a (alle vier zelf gelezen via
  Exa). Geen actiepunt dat ik oppak — ik rapporteer, een mens beslist. Vandaag is zondag, geen maandag:
  de kaarten- en consumables-secties zijn opzettelijk weggelaten.

- [2026-11-16] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-15]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261116a`, één fetch
  via Exa, volledig gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als gisteren,
  allemaal beantwoord (nieuwste bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix
  `8509224` → reply `8510682` (timestamp `1791351710373`); MrsBoojiePanda's debug-printregel `8414729`
  → reply `8483898` (timestamp `1790842459727`); gadrinonturalyon's coffer-key-shards/3D-boss-model-
  verzoek `8090710` → reply-keten tot `8095337`/`8092133` — alle ids en timestamps byte-identiek aan
  [2026-11-15]. MEASURED. **[RAAKT ONS NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261116a,
  zelf gelezen via Exa.

- [2026-11-16] 🔁 **Elfde dag zonder nieuwe Midnight-hotfixsectie; Forever-spoor ook stil (nieuwste
  blijft "November 13, 2026").**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (cache-buster `?nocache=20261116a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de
  secties van 6 en 5 nov (Vashnik/Ula'tek-tuning, resp. Tortollan-naamswijziging + Shadowguard Point +
  Venomous Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog
  openstaande [RAAKT ONS]-punt daar (Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` e.a. — bevestigd nog
  aanwezig, niets nieuws, een mens beslist; niet opnieuw opgenomen als nieuwe bevinding). **Positieve
  controle, zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes` (zelfde
  cache-buster) zegt nu **"9 days ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+9=16 nov,
  precies vandaag; geen verstikte cache. Geen nieuwe Delves-, Professions-, Quests- of Items-regel
  sinds [2026-11-06]/[2026-11-07].

  **Forever:** MEASURED: `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-13-2026`
  en de nieuwsfeed-pagina (beide `?nocache=20261116a`) tonen nog steeds "WoW: Forever Hotfixes -
  November 13, 2026" (gepubliceerd 14 nov) als nieuwste Forever-item; het bovenste algemene WoW-item op
  de feed is een "Weekly Highlights"-verhaal (podcast/kort verhaal), geen hotfix — geen cache-artefact,
  gewoon het volgende nieuwsitem. Die Nov 13-sectie is al volledig tegen `Modules/Forever*.lua` en
  `Locales/ForeverHowToPlay*.lua` gezet op [2026-11-14], met de drie toen apart gecontroleerde
  uitzonderingen (Windfury Totem, Frost Nova, Nyalah Brightfire) — geen nieuwe informatie om daaraan
  toe te voegen. Geen nieuwe Forever-hotfixdag om te checken.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261116a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261116a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-13-2026?nocache=20261116a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261116a (alle vier zelf gelezen via
  Exa).

- [2026-11-16] 🃏 **Kaarten: alle 40 `source`-datums tegen Icy Veins gecontroleerd; Method.gg en
  Wowhead NIET bezocht — reken die twee overal als ongecontroleerd.** Elke Icy Veins-pagina die gefetcht
  is (cache-buster `?nocache=20261116a/b`) toont exact "Last Updated: Oct 12, 2026 - 4:30 PM" — dezelfde
  dag én minuut over 25+ losse specs heen, met "— 12.1.5" in elke titel: vrijwel zeker één site-brede
  herstempeling voor patch 12.1.5, geen 25 onafhankelijke herschrijvingen. INFERRED dat het één
  herstempeling is; MEASURED dat de datum/minuut identiek is.

  Twaalf kaarten hebben een `source`-datum ouder dan 12 okt en zijn dus NOOIT tegen die herstempeling
  gecontroleerd: PLAYCARD_64 (Frost Mage, bron 10 aug), PLAYCARD_71/72 (Arms/Fury Warrior, 10+25 aug),
  PLAYCARD_73 (Protection Warrior, 18 aug), PLAYCARD_250 (Blood DK, 10 aug), PLAYCARD_251 (Frost DK, 25
  sep), PLAYCARD_255 (Survival Hunter, 30 aug), PLAYCARD_258 (Shadow Priest, 11 aug), PLAYCARD_261
  (Subtlety Rogue, 10 aug), PLAYCARD_262 (Elemental Shaman, 10 aug), PLAYCARD_265 (Affliction Warlock,
  31 aug), PLAYCARD_267 (Destruction Warlock, 31 aug), PLAYCARD_269 (Windwalker Monk, 25 aug). Van deze
  twaalf is de INHOUD vergeleken voor vier (de oudste gepakt): PLAYCARD_63 (Fire Mage), PLAYCARD_105
  (Resto Druid), PLAYCARD_264 (Resto Shaman), PLAYCARD_1473 (Augmentation Evoker) — in alle vier komt
  onze prioriteit (Hot Streak→Pyroblast/Fire Blast; Lifebloom-self+Swiftmend→Rejuvenation/Wild Growth;
  Riptide/Healing Stream Totem/Unleash Life→Chain Heal; Ebon Might-onderhoud+Breath of Eons+Prescience)
  nog overeen met de huidige Icy Veins-tekst. "Guide updated, card still right" voor deze vier;
  MEASURED.

  De overige acht van de twaalf (71, 72, 73, 251, 255, 258, 261, 262, 265, 267, 269 minus de vier
  hierboven) zijn WEL datum-gecheckt maar NIET inhoudelijk vergeleken deze run — niet als fris
  rapporteren, behandel als openstaand.

  Geen 12.x class-hotfix of tuning in de afgelopen week gevonden die HOE een spec speelt verandert
  (alleen het 6 nov-artikel gelezen, sectie Dungeons and Raids — geen Classes-sectie met
  knopvolgorde/drempel-wijzigingen, geen nieuwer hotfix-artikel op de feed).

  **Niet gecontroleerd:** Method.gg en Wowhead voor alle 40 specs (geen tijd); content (voorbij de
  datum) voor PLAYCARD_71, _72, _73, _251, _255, _258, _261, _262, _265, _267, _269.

  — bron: alle URL's `icy-veins.com/wow/<slug>-pve-{dps|tank|healer|healing}-rotation-cooldowns-abilities
  ?nocache=20261116a` of `...b`, zelf gelezen via Exa; plus
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261116a`.

- [2026-11-16] 🧪 **Consumables: `tools/check_consumables.py` faalde op alle 39 specs (egress-proxy:
  "Tunnel connection failed: 403 Forbidden" op icy-veins.com via urllib) — uitgeweken naar Exa met
  `?nocache=20261116a/b/c` op alle 39 gems-enchants-consumables-pagina's.** Elke pagina toont "Last
  Updated: Oct 12, 2026" — zelfde datum als onze laatste check (`patchedSince` in
  `data/consumables_wowhead.json`), dus niets nieuwer. Eerste genoemde flask en combat-potion van alle
  39 specs vergeleken: geen nieuwe afwijkingen. Een aantal specs (Blood DK, Devastation Evoker,
  Subtlety Rogue, Elemental/Enhancement Shaman, Affliction/Destruction Warlock, Arms/Fury/Protection
  Warrior) geeft op de pagina zelf een stat-afhankelijke conditie zonder vaste volgorde — dat telt niet
  als tegenspraak. **Bekende afwijkingen (12 okt met 3 bronnen nagekeken): 3, ongewijzigd** (DK Unholy
  flask, Paladin Protection flask, Rogue Outlaw combat potion — alle drie opnieuw gezien, zelfde tekst
  als 12 okt). Mana potions: Holy Paladin, Preservation Evoker, Mistweaver Monk en Restoration
  Druid-pagina's bevestigen nog steeds het Lightfused Mana Potion/Potion of Devoured Dreams-advies;
  Discipline Priest, Holy Priest en Restoration Shaman-pagina's zeggen zelf dat mana potions het daar
  niet waard zijn — klopt met onze keuze om daar geen te geven. Geen hotfix van de afgelopen week die
  een consumable toevoegt of verandert (nieuwste sectie blijft 6 nov, alleen raid-tuning). MEASURED.

  **Niet gecontroleerd:** Demon Hunter Devourer (derde DH-spec in onze JSON, geen Icy
  Veins-gidspagina/catalogus-entry om tegen te checken) en Enhancement Shaman's potion-sectie (pagina
  brak af na de flask-tekst).

  — bron: 39× `icy-veins.com/wow/<spec>-pve-<role>-gems-enchants-consumables?nocache=20261116a/b/c`
  (via Exa) · `data/vault_stat_catalog.json`, `data/consumables_wowhead.json` ·
  `tools/check_consumables.py` (faalde, egress-proxy).

- [2026-11-17] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-16]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261117a` (en `/b`),
  twee fetches via Exa, volledig gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als
  gisteren, allemaal beantwoord (nieuwste bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix
  `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → reply-keten tot
  `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-16]. MEASURED. **[RAAKT ONS
  NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261117a/b,
  zelf gelezen via Exa.

- [2026-11-17] 🆕 **Midnight blijft stil (twaalfde dag, nog steeds "November 6, 2026"); Forever heeft
  een nieuwe hotfixdag ("November 16, 2026") met een camping-feature en een handvol class-/dungeon-/
  item-/quest-fixes — niets daarvan spreekt een bestaande claim van ons tegen.**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (cache-buster `?nocache=20261117a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de secties
  van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard Point + Venomous
  Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog openstaande
  [RAAKT ONS]-punt daar (Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` e.a. — niet opnieuw als nieuwe
  bevinding geteld). **Positieve controle, zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes`
  (zelfde cache-buster) zegt nu **"10 days ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+10=17
  nov, precies vandaag; geen verstikte cache. Geen nieuwe Delves-, Professions-, Quests- of Items-regel
  sinds [2026-11-06]/[2026-11-07].

  **Forever: nieuwe sectie "November 16, 2026" (gepubliceerd 17 nov 02:17 UTC), volledig zelf gelezen
  (eerst via zoek-highlights, daarna de artikelpagina zelf rechtstreeks gefetcht met
  `?nocache=20261117c` — identieke tekst, dus MEASURED, niet via-search) en tegen de code gezet.**
  Secties: Camping, Classes (Druid, Balance, Priest, Rogue, Shaman, Enhancement, Warrior/Fury), Dungeons
  (The Drowned City, Sunken Temple), Items, Player versus PvP, Quests. De "November 13, 2026"-sectie
  die er onder staat is dezelfde die al volledig verwerkt is op [2026-11-14] (DR tegen stuns, Wild
  Growth-coëfficiënt, Frost Nova, Judgement of Command, Quick and the Dead, Windfury Totem main-hand,
  Siphon Life, Berserker Rage/Sap) — niet opnieuw als nieuwe bevinding geteld.

  Per item van de nieuwe Nov 16-sectie tegen `Modules/Forever*.lua`, `Locales/Forever*.lua`,
  `Locales/enUS.lua` en `docs/forever/*.md` gezet (grep over de hele boom, niet alleen de voor de hand
  liggende bestanden):
  - **Camping — Fishing Rack geeft nu lures aan iedereen.** Geen bestaand `/mh`-onderdeel of
    spelersgerichte tekst over de Fishing Rack: de enige vermelding (`docs/forever/BEROEPEN_2026-11-12.md:108`)
    is een ongeshipte onderzoeksnotitie, geen Lua-tekst die een speler ziet (`grep -rn "Fishing Rack"
    Modules/Forever*.lua Locales/Forever*.lua Locales/enUS.lua` → 0 treffers). Komt overeen met wat de
    blue-post/data-wachter vandaag al zag (commit `1721a59`). MEASURED.
  - **Druid — Wild Growth-cooldownbug gefixed; Balance — Genesis-talent tilde Pounce's bleed niet
    goed op.** Wij noemen Wild Growth (toets Shift-2, level 40/50, `ForeverBlock_Druid.lua:39`,
    `ForeverTrainerData.lua:180,217`) en Pounce (toets V, level 36, `ForeverBlock_Druid.lua:46`,
    `ForeverHowToPlay.lua:408`) alleen qua toets en level, geen uitspraak over cooldown-gedrag of
    talent-interacties. MEASURED, bevestigt noch spreekt tegen.
  - **Priest — Dark Inspiration-stacking gefixed; Vampiric Embrace-genezing nu 10% van Shadow-schade
    (was 20%), caster krijgt 100% meer genezing (weekly maintenance).** Dark Inspiration staat alleen in
    onderzoeksnotities (`docs/forever/FOREVER_MAIN_STATS_2026-11-07.md:94`, `FOREVER_PRIEST_2026-11-06.md:158`),
    niet in een geshipte speler-tekst. Vampiric Embrace noemen wij alleen qua toets/level (Ctrl-3, 25 —
    `ForeverBlock_Priest.lua:54`, `ForeverHowToPlay.lua:271`), geen genezingsformule. Een percentage-wijziging
    telt sowieso niet als tegenspraak volgens de eigen regel. MEASURED.
  - **Rogue — Poison-ranks niet meer boven max; Shank op een doel zonder combo points verwijderde
    combo points op andere doelen (ook zonder Boot Knife-talent) — gefixed.** Onze Shank-macro-tekst
    (`FMAC_S_ROGUE_SHANKVENOM`) gaat over gif/Verstommelen kiezen, niet over combo-point-gedrag op
    andere doelen. MEASURED, geen tegenspraak.
  - **Shaman — Windfury Totem negeerde armor en had geen interne cooldown; Mutilate/Execute en
    Shield Slam/Shield Bash/Shieldworn-Holy Strikes konden het ten onrechte extra activeren — allemaal
    gefixed. Enhancement — Maelstrom Weapon kon twee casts bevoordelen; Thundering Strikes eiste
    onterecht een wapen voor zijn crit-bonus — gefixed.** Windfury Totem staat bij ons alleen als
    totembalk-item (`ForeverBlock_Shaman.lua:62`) en trainer-rang/level/id (`ForeverTrainerData.lua:1063,1096,1126`,
    `ForeverSpellIds.lua:492`), zonder claim over armor, interne cooldown of welke abilities het
    triggeren. Maelstrom Weapon en Thundering Strikes komen in geen enkel Forever-bestand voor (0
    treffers; positieve controle in dezelfde scope: "Shank"/"Pounce" gaven wel treffers). MEASURED, geen
    tegenspraak.
  - **Warrior/Fury — Unbridled Wrath, Flurry-stacks en Reckless Swings reageerden niet (goed) op Cleave/
    Heroic Strike — gefixed; Reckless Swings' cooldown-tracking aangepast.** Wij noemen Reckless Swings
    alleen qua toets/level (Shift-F1, 25 — `ForeverBlock_Warrior.lua:58`, `ForeverHowToPlay.lua:187`),
    geen uitspraak over Cleave/Heroic Strike-interactie. De cooldown-tracking-aanpassing lijkt eerder iets
    voor de API-wachter (cooldown manager) dan voor ons — wij claimen er niets over. MEASURED.
  - **Dungeons — Captain Dreadrise niet langer stun-immuun; "Pyromancer" Braxton reageert nu op combat;
    Abyssal Bubble kan niet meer blokken/dodgen/parryen (Drowned City); Atal'alarion-slangenstandbeelden
    in de Pit of Refuse bleven non-interactive bij verkeerde volgorde — gefixed (Sunken Temple).** Wij
    noemen Captain Dreadrise en Atal'alarion alleen als bazennaam/id in de dungeon-onderzoeksnotitie
    (`docs/forever/DUNGEONS_2026-11-14.md:393,543`) en, voor Atal'alarion, als questdoel
    (`Locales/enUS.lua:5493` `FCQ_OBJ_SUNKEN`) — geen uitspraak over stun-immuniteit, combat-gedrag of
    standbeeld-volgorde. MEASURED, geen tegenspraak.
  - **Items — Formula: Enchant Boots - Speed nu bind-on-pickup zoals bedoeld; Outrider's Gloves werkt nu
    goed; The Violet Tragan breekt crowd control niet meer.** Geen van de drie itemnamen komt voor in
    `Modules/Forever*.lua`, `Locales/Forever*.lua` of `docs/forever/*.md` (0 treffers, zelfde positieve
    controle als hierboven). MEASURED.
  - **PvP — doodgaan in Arathi Basin Gold Mine stuurde je naar het verkeerde graveyard.** Wij hebben geen
    PvP-onderdeel voor Forever (geen `FPVP_`-sleutelprefix in `Locales/enUS.lua`). MEASURED, buiten onze
    scope.
  - **Quests — Blood Red Bandanas-droprate omhoog; Witch Doctor Zum'rah-spawnbug bij "The Talisman of
    Kazdor"; "No Soldier Left Behind" nu partijbreed; Vale Screamers verplaatst naar Isle of Dread voor
    "Screecher Spirits"; "Water Pouch Bounty" geeft geen XP meer; "The Return of the King?" (Theramore)
    kon vastlopen — gefixed.** Zum'rah staat bij ons alleen als Sunken-Temple-bazenlijst-item
    (`docs/forever/DUNGEONS_2026-11-14.md:485`), "Screecher Spirits" alleen met de coördinaten van de
    questgever Yeh'kinya (niet van de Vale Screamers zelf, `DUNGEONS_2026-11-14.md:493,556,644`) —
    beide puur informatief, geen claim die deze fixes tegenspreken. "Talisman of Kazdor", "Vale
    Screamer", "Water Pouch Bounty", "Return of the King" en "Theramore"-quest komen in geen Forever-
    bestand voor als functionele claim (0 treffers; positieve controle in dezelfde scope: "Zul'Farrak"
    en "Screecher Spirits" gaven wel treffers). MEASURED.

  **[RAAKT ONS NIET]** voor alle bovenstaande — geen actiepunt, een mens beslist als hij het toch anders
  wil.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261117a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261117a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261117a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-16-2026?nocache=20261117c
  (alle rechtstreeks via Exa gelezen) · codebase: `Modules/ForeverBlock_Druid.lua`,
  `Modules/ForeverBlock_Priest.lua`, `Modules/ForeverBlock_Rogue.lua`, `Modules/ForeverBlock_Shaman.lua`,
  `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverSpellIds.lua`, `Modules/ForeverTrainerData.lua`, `Locales/enUS.lua`,
  `docs/forever/DUNGEONS_2026-11-14.md`, `docs/forever/BEROEPEN_2026-11-12.md`,
  `docs/forever/FOREVER_MAIN_STATS_2026-11-07.md`, `docs/forever/FOREVER_PRIEST_2026-11-06.md` (alle
  vandaag bekeken). Vandaag is dinsdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk
  weggelaten.

- [2026-11-18] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-17]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261118a` (en `/b`), twee
  fetches via Exa, volledig gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als
  gisteren, allemaal beantwoord (nieuwste bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix
  `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → reply-keten tot
  `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-17]. MEASURED. **[RAAKT ONS
  NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261118a/b,
  zelf gelezen via Exa.

- [2026-11-18] 🆕 **Midnight blijft stil (dertiende dag, nog steeds "November 6, 2026"); Forever heeft
  een nieuwe hotfixdag ("November 17, 2026") met kamperen-, klasse-, dungeon-, item-, beroepen- en
  questregels — niets daarvan spreekt een bestaande claim van ons tegen.**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (cache-buster `?nocache=20261118a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de secties
  van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard Point + Venomous
  Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07]. **Positieve controle, zelfde run:**
  `worldofwarcraft.blizzard.com/en-us/content-update-notes` (zelfde cache-buster) zegt nu **"11 days
  ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+11=18, precies vandaag; geen verstikte cache.
  Geen nieuwe Delves-, Professions-, Quests- of Items-regel sinds [2026-11-06]/[2026-11-07].

  **Forever: nieuwe sectie "November 17, 2026" (gepubliceerd 18 nov ~03:23 UTC), volledig zelf gelezen
  (rechtstreeks via Exa met `?nocache=20261118c`, niet via zoek-highlights) en tegen de hele boom gezet
  (grep over `Modules/`, `Locales/` én `docs/forever/` in één keer, niet alleen de voor de hand liggende
  bestanden; positieve controle in dezelfde scope: zoektermen als "Windfury", "Flurry", "Shank",
  "Blackrock Spire" en "Thousand Needles" gaven wél treffers).** De secties "November 16" en "November
  13" eronder zijn dezelfde die al verwerkt zijn op [2026-11-17] resp. eerder — niet opnieuw als nieuwe
  bevinding geteld.

  Per item van de nieuwe Nov 17-sectie tegen `Modules/Forever*.lua`, `Locales/*.lua` en `docs/forever/*.md` gezet:
  - **Shaman — Flurry verloor stacks als Windfury Totem-aanvallen raakten — gefixed.** `Flurry` staat bij
    ons alleen als toets/level-vermelding (`ForeverHowToPlay.lua:866`, "Flurry (a talent, passive) from
    25"), geen uitspraak over stacken met Windfury Totem. Rogue's eigen "Blade Flurry" is een andere
    ability (spell id 13877, `ForeverSpellIds.lua:52`) en niet verward hiermee. MEASURED, geen
    tegenspraak.
  - **Rogue — Poison-rangen konden niet meer boven de max-rang uitkomen.** Wij noemen Poison-rangen
    alleen als leerbare trainer-items met level/kosten/id (`ForeverTrainerData.lua`), geen uitspraak over
    overschrijden van de max-rang in combat. MEASURED, geen tegenspraak.
  - **Herbalism — Cultivation werkte niet goed op Mageroyal — gefixed.** `Cultivation` staat bij ons
    alleen in de `toBlockD`-lijst van Shaman/Hunter/Warrior (overflow-knoppen voor beroeps-/ras-passives,
    naast "Find Treasure", "Eureka!", "Walk on Air") en als spell-id 20552 in `ForeverSpellIds.lua` —
    geen uitspraak over wel/niet procen op Mageroyal specifiek. "Mageroyal" zelf komt in geen enkel
    bestand voor (0 treffers). MEASURED, geen tegenspraak. Komt overeen met wat de blue-post/data-wachter
    vandaag al zag (commit `5703bc1`, één van de 4 genoemde Forever-kandidaten).
  - **Rogue — "The Manor, Ravenholdt" kreeg een startbrief via Mathias Shaw (mailbak ontdekt in SI:7).**
    Die precieze questketen (6681, item Elegant Letter 17126, npc Fahrad) staat alleen in de
    onderzoeksnotitie `docs/forever/ROGUE_CLASSQUESTS_2026-11-17.md:198` — nog niet geshipt in
    `Modules/ForeverClassQuests.lua` (0 treffers voor "6681"/"17126"/"Fahrad"/"Elegant Letter" in
    Modules/Locales). Wij noemen Ravenholdt zelf alleen generiek (reputatiequests, Lord Jorach
    Ravenholdt-locatie). MEASURED, buiten ons geshipte bereik.
  - **Shen'dralas — Bristleback Skullcrushers casten minder vaak.** Wij noemen alleen "Bristleback
    Shamans" als questdoel (`FCQ_OBJ_SH_SALVE`, enUS.lua) — andere creatuurnaam, geen uitspraak over
    castfrequentie. MEASURED, geen tegenspraak.
  - **Dungeons — Upper Blackrock Spire's vijand-gezondheid/schade was te laag — gecorrigeerd.** Wij
    noemen Blackrock Spire alleen als dungeon-entry (naam/zone/coördinaten/levelrange,
    `ForeverDungeons.lua:89,97`), geen uitspraak over moeilijkheidsgraad. MEASURED, geen tegenspraak.
  - **Enemies and NPCs — Thousand Needles: een Pesterhide Snarler/Needles Cougar kon in een rots spawnen;
    een Gravelysnout Digger/Surveyour kon in een rots pathen — gefixed.** Wij noemen Thousand Needles
    alleen voor drie vendor-NPC's (Jandia/Jawn Highmesa/Jinky Twizzlefixxit, `ForeverVendorSpots.lua`) —
    andere creaturen, geen uitspraak. "Pesterhide"/"Gravelsnout"/"Gravelysnout" komen verder in geen
    bestand voor (0 treffers). MEASURED, geen tegenspraak.
  - **Overig zonder enige vermelding bij ons (0 treffers, positieve controle hierboven bewijst dat de
    zoekmethode treft waar iets wél staat):** Camping (Cozy Sleeping Bag), Might of Stormwind/Warchief's
    Blessing, Items (Night Watchman's Torch, Escape Plan, Whiteout Staff, Crackling Staff, **Soulforge
    Armor**), Legacy (Reagent Economy — alleen in onderzoeksnotities, niet geshipt), PvP (mount in
    Warsong Gulch-startkamer, **Battle for Alterac Valley level 58**), Professions (Waylaid Crate,
    Paletusk-pickpocket, Blacksmithing: The Old Ways/Bronze Mace/Craftsman's Writ, Herbalism: "Her
    World"-wildflowers, Skinning), Quests (Show Them How It's Done, Blisters on the Land, Step One: Rock,
    A New Ore Sample, Shen'dralas: Powering the Pylons/Heart of Crystal/Going Home/Spectral Iron
    Ore/Decrepit Pylon Protectors/Summon Undead Ravager, Agamaggan's Blood), UI (ignore-lijst,
    Master Swordsmith/Axesmith/Hammersmith).

  **[RAAKT ONS NIET]** voor alle bovenstaande — geen actiepunt, een mens beslist als hij het toch anders
  wil.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261118a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261118a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261118a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-17-2026?nocache=20261118c
  (alle rechtstreeks via Exa gelezen) · codebase: `Modules/ForeverBlock_Shaman.lua`,
  `Modules/ForeverBlock_Hunter.lua`, `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverBlock_Rogue.lua`,
  `Modules/ForeverHowToPlay.lua`, `Modules/ForeverSpellIds.lua`, `Modules/ForeverTrainerData.lua`,
  `Modules/ForeverVendorSpots.lua`, `Modules/ForeverDungeons.lua`, `Modules/ForeverClassQuests.lua`,
  `Locales/enUS.lua`, `docs/forever/ROGUE_CLASSQUESTS_2026-11-17.md` (alle vandaag bekeken). Vandaag is
  woensdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

- [2026-11-19] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-18]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261119a` (en `/b`), twee
  fetches via Exa, volledig gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als
  gisteren, allemaal beantwoord (nieuwste bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix
  `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → reply-keten tot
  `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-18]. MEASURED. **[RAAKT ONS
  NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261119a/b,
  zelf gelezen via Exa.

- [2026-11-19] 🔁 **Midnight blijft stil (veertiende dag, nog steeds "November 6, 2026"); Forever's
  nieuwste sectie is nog dezelfde "November 17, 2026" die al volledig verwerkt is op [2026-11-18] — niets
  nieuws op geen van beide sporen.**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (cache-buster `?nocache=20261119a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de secties
  van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard Point + Venomous
  Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog openstaande
  [RAAKT ONS]-punt daar (Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` e.a. — niet opnieuw als nieuwe
  bevinding geteld). **Positieve controle, zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes`
  (zelfde cache-buster) zegt nu **"12 days ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+12=19,
  precies vandaag; geen verstikte cache. Geen nieuwe Delves-, Professions-, Quests- of Items-regel sinds
  [2026-11-06]/[2026-11-07].

  **Forever: geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (`wow-forever-hotfixes-november-17-2026`
  met `?nocache=20261119c`, en los nagekeken via `web_search_exa`): de nieuwste "WoW: Forever
  Hotfixes"-pagina blijft die van 17 nov (gepost 18 nov 03:23 UTC) — tekst woordelijk identiek aan wat op
  [2026-11-18] al volledig per item tegen de code is gezet (Camping/Cozy Sleeping Bag, Classes/Shaman
  Flurry, Dungeons/Upper Blackrock Spire, Enemies and NPCs/Thousand Needles, Items/Night Watchman's
  Torch e.a., Legacy/Reagent Economy, Player versus PvP/Warsong Gulch + Alterac Valley level 58,
  Professions/Blacksmithing+Herbalism+Skinning, Quests/Shen'dralas e.a., User Interface) — niet opnieuw
  als nieuwe bevinding geteld. Geen "November 18, 2026"-hotfixartikel gevonden; drie onafhankelijke
  fan-sites (forevermastery, wowsod.pro, wowforeverinfo) schrijven zelf ook nog over de 17 nov-sectie, met
  publicatiedatums tot en met 19 nov — geen enkele noemt een nieuwere Blizzard-sectie. Geen verstikte
  cache: zowel de directe Exa-fetch als de onafhankelijke zoekresultaten wijzen naar dezelfde, al bekende
  17 nov-tekst.

  **[RAAKT ONS NIET]** — geen actiepunt, een mens beslist als hij het toch anders wil.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261119a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261119a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261119a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-17-2026?nocache=20261119c
  (alle rechtstreeks via Exa gelezen, laatste ook via web_search_exa als onafhankelijke controle).
  Vandaag is donderdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

- [2026-11-20] 💬 **CurseForge: geen open reacties (3 draadjes, 8 totaal, identiek aan [2026-11-19]).**
  `curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261120a` (en `/b`), twee
  fetches via Exa, volledig gelezen (JSON, `pagination.totalCount: 8`). Dezelfde drie draadjes als
  gisteren, allemaal beantwoord (nieuwste bericht in elke keten van `twelveinchy`): esES/esMX-locale-fix
  `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`;
  gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → reply-keten tot
  `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-19]. MEASURED. **[RAAKT ONS
  NIET]** — geen actiepunt, geen concept-antwoord nodig.

  — bron: https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261120a/b,
  zelf gelezen via Exa.

- [2026-11-20] 🆕 **Midnight blijft stil (15e dag, nog steeds "November 6, 2026"); Forever heeft een
  nieuwe sectie (17 nov → 19 nov) maar niets daarin raakt wat onze Forever-modules beweren.**

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (`?nocache=20261120a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de secties
  van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard Point + Venomous
  Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog openstaande
  [RAAKT ONS]-punt daar (Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` e.a. — niet opnieuw als nieuwe
  bevinding geteld). **Positieve controle, zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes`
  (zelfde cache-buster) zegt nu **"13 days ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+13=20,
  precies vandaag; geen verstikte cache. Geen nieuwe Delves-, Professions-, Quests- of Items-regel sinds
  [2026-11-06]/[2026-11-07].

  **Forever: nieuwe sectie "November 19, 2026".** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-19-2026?nocache=20261120d`, en
  onafhankelijk via `web_search_exa` + het forumbericht van Kaivax dat dezelfde tekst citeert — geen
  verstikte cache, dit is strikt nieuwer dan de "November 17, 2026"-sectie uit [2026-11-18]/[2026-11-19]).
  Per item tegen de code gezet (grep over heel `Modules/` en `Locales/`, niet alleen de voor-de-hand-liggende
  bestanden):
  - Camping/Seed Hybridizer, Items/Motes of Unstable Magic + Squall-breaker's Potion, Enemies and
    NPCs/Silithid Hive Drone, Quests/Rix Xizzix + Ensorcelled Parchment + Hunting for Ectoplasm: **0
    treffers** in `Modules/` of `Locales/` — niets van ons noemt deze dingen. Positieve controle in
    dezelfde run: hetzelfde patroon vindt wél "Mosh" (zie hieronder) en "Zephras" (vendor-NPC's in
    `ForeverVendorSpots.lua`), dus het zoekpatroon treft waar iets wél staat.
  - **Dungeons/City of Dalaran — Shade of the Archmage** (despawnt niet meer meteen bij combat):
    `Modules/ForeverDungeonGuideData.lua:497-499` heeft deze boss (npc 246020, encounter 3303) met tips
    `FDG_DAL_8_D1/D2/D3` + `FDG_DAL_8_T` over portaal/bol/mana-cyclus/spreiden/afstand/reset — geen
    daarvan beweert iets over despawnen bij combat-entry. MEASURED: geen tegenspraak.
  - **Dungeons/The Shaper's Terrace — Vitrix's Poison Shock** (minder schade): `Modules/ForeverDungeonGuideData.lua:1656-1661`
    (npc 272561, encounter 3600) + `Locales/enUS.lua:6224-6226`: onze tip zegt al generiek "its poison
    hurts melee players" (`FDG_SHAPER_10_D2`), zonder getal. Een schade-tuning op een mechaniek die we
    al zonder cijfer beschrijven is geen tegenspraak — de waarschuwing blijft waar. MEASURED, [RAAKT ONS
    NIET].
  - **Classes/Paladin Retribution — Two-Handed Weapon Specialization** (werkt nu correct op alle Holy
    damage): `Modules/ForeverHowToPlay.lua:1038` noemt alleen dat dit talent op level 25 komt, zonder te
    zeggen wat het doet. Geen tegenspraak. MEASURED.
  - **Enemies and NPCs/Riverglades — Mosh'gra droppet weer rare loot**: `Modules/ForeverRaresAll.lua:414`
    heeft deze rare (npc 259801, map 2548, level 41) als locatie-entry, geen lootbewering. Geen
    tegenspraak; bevestigt wel dat we de juiste rare al hebben. MEASURED.
  - **Races/Skyborne — Honored-korting op Riding bij Genn Fairweather, Zephras Isle**: 0 treffers op
    "Genn Fairweather" of een riding-trainerlijst in `Modules/`/`Locales/` — we hebben geen
    riding-trainerdata, dus geen tegenspraak mogelijk. MEASURED (afwezigheid bevestigd met dezelfde
    positieve controle als hierboven: "Zephras" vindt wél de bestaande vendor-entries op dat eiland in
    `ForeverVendorSpots.lua`, dus het patroon mist deze NPC niet door een zoekfout).
  - **Races/Tauren — Cultivation werkt nu betrouwbaarder (ook met Purple Lotus)**: dit is de Herbalism-
    vaardigheid, niet de gelijknamige Shaman-HoT-talent in `ForeverBlock_Shaman.lua:59` (zelfde naam,
    ander spel-object — expliciet uit elkaar gehouden om geen valse match te melden). Onze Herbalism-
    data (`Modules/ForeverProfTrainerSpots.lua`, trainers) noemt Cultivation zelf nergens; geen
    tegenspraak. MEASURED.

  **[RAAKT ONS NIET]** voor alle bovenstaande — geen actiepunt, een mens beslist als hij het toch anders
  wil.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261120a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261120a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261120a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-19-2026?nocache=20261120d
  (alle rechtstreeks via Exa gelezen, laatste ook via web_search_exa en het forum-citaat als
  onafhankelijke controle). Vandaag is vrijdag, geen maandag: de kaarten- en consumables-secties zijn
  opzettelijk weggelaten.

- [2026-11-21] 🆕 **Midnight nog steeds stil (16e dag op "November 6, 2026"); Forever heeft een
  nieuwe sectie (20 nov) maar geen van de tien punten daarin raakt een bewering in onze code.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa
  (`curesforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261121c`,
  3 keer met andere `nocache`-waarde opgehaald, zelfde inhoud elke keer — geen tekenen van een
  verstikte cache): **geen open reacties (3 draadjes, 8 berichten in totaal gelezen).** Alle drie zijn
  beantwoord door `twelveinchy` (Rob) als laatste bericht, inclusief een nieuw draadje van vóór
  gisteren (esES laadt niet op een esMX-client — Rob antwoordde dat de fix al in de volgende update
  zit) dat al afgehandeld was voordat deze ronde liep.

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (`?nocache=20261121a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de
  secties van 6 en 5 nov, allebei al verwerkt op [2026-11-06]/[2026-11-07]. **Positieve controle,
  zelfde run:** `worldofwarcraft.blizzard.com/en-us/content-update-notes` (zelfde cache-buster) zegt nu
  **"14 days ago"** bij die sectie — gepubliceerd 7 nov, dus 7+14=21, precies vandaag; geen verstikte
  cache. Geen nieuwe Delves-, Professions-, Quests- of Items-regel. Zijspoor gezien in
  `news.blizzard.com/en-us/feed/world-of-warcraft`: een "WoW Weekly"-stuk noemt *Midnight: Echoes of
  the Worldcore* (1 dec) en Mythic 2/6-gear in de Labyrinth van Kino'jan — dat is aankomend/nieuws,
  geen hotfix op iets dat al leeft, en dus niet het werk van deze wacht (PTR-wacht/roadmap-wacht);
  niet verder uitgezocht.

  **Forever: nieuwe sectie "November 20, 2026".** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261121e`,
  en onafhankelijk via `web_search_exa` — dezelfde tekst, strikt nieuwer dan de "November 19"-sectie
  uit [2026-11-20]). Per item tegen de code gezet (grep over heel `Modules/` en `Locales/`):
  - **Classes/Rogue Combat — Blade Flurry raakt nu ook Shank's schade op een extra doel:**
    `Modules/ForeverBlock_Rogue.lua:35,37` bindt "Blade Flurry" (SHIFT-1) en "Shank" (SHIFT-3) allebei
    als losse macro-toetsen — geen bewering over hun onderlinge interactie. Geen tegenspraak. MEASURED.
  - **Classes/Warlock Demonology — Demonic Aegis kon via Demon Armor/Demon Skin gesnapshot blijven na
    untalenten (nu gefixt):** `Modules/ForeverBlock_Warlock.lua:52` bindt alleen "Demon Armor"/"Demon
    Skin" (SHIFT-Z) als spec-macro — geen bewering over snapshotting. Geen tegenspraak. MEASURED.
  - **Dungeons — reset-cap 10→5 per uur, Blackrock Spire-rebel-pilaar, Enemies and NPCs/Orgrimmar —
    Mayhoa Skyhoof-ogen, Items/Stormshroud Armor-setbonus:** **0 treffers** op "Stormshroud", "Mayhoa"
    of een regel over een reset-cap per uur in `Modules/` of `Locales/` — niets van ons noemt deze
    dingen (de reset-cap staat al, als FEIT zonder moduleclaim, in `docs/PTR_12.0.7_DATA.md` van de
    blue-wacht van vandaag; dat is haar werk, niet het onze). Positieve controle in dezelfde run: het
    patroon vindt wél "Toron Rockhoof" en "Summit of Eternity" hieronder, dus het mist deze namen niet
    door een zoekfout.
  - **Professions — Toron Rockhoof's smidse en aambeeld in Summit of Eternity werken weer:**
    `Modules/ForeverVendorSpots.lua:142` heeft Toron Rockhoof als `<Blacksmithing Supplies>`-verkoper
    op die plek (npc 243855) — een bewering over wat hij verkoopt, niet over de smidse/het aambeeld
    zelf. Geen tegenspraak. MEASURED.
  - **Quests — Witch Doctor Ti'ik (The Hinterlands), Perfect Yeti Hide (Feralas), Gor'marok/The
    Dunemaul Compound (Tanaris), Dunston Willis/"Dunston Checks Out" (Riverglades):** **0 treffers** op
    alle vier de namen in `Modules/` of `Locales/` — we hebben geen questdata over deze vier, dus geen
    tegenspraak mogelijk. MEASURED.
  - **User Interface — minder groepen zichtbaar bij Looking for Group:** Blizzards eigen LFG-tool, geen
    content-bewering van ons; dit is bovendien de UI/API-sectie die deze wacht overslaat.

  **[RAAKT ONS NIET]** voor alle bovenstaande.

  Vandaag is zaterdag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261121a ·
  https://worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261121a ·
  https://news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261121a ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261121e ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261121c
  (alle rechtstreeks via Exa gelezen, Forever-sectie ook via web_search_exa als onafhankelijke
  controle).

- [2026-11-22] 💬🆕 **CurseForge: geen open reacties. Midnight en Forever allebei stil — geen nieuwe
  hotfixsectie bij geen van beide sinds [2026-11-21].**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa
  (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261122x` en `/y`,
  twee keer met andere `nocache`-waarde, identieke inhoud): **geen open reacties (3 draadjes, 8
  berichten totaal — `pagination.totalCount: 8`, zelfde aantal als [2026-11-20]/[2026-11-21]).** Alle
  drie dezelfde ketens als gisteren, elke keten eindigt op een bericht van `twelveinchy`: esES/esMX-
  locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply
  `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot
  `8095337`/`8092133` — alle ids en timestamps byte-identiek aan [2026-11-21]. Geen concept-antwoord
  nodig.

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261122x`): toont nog
  steeds alleen de secties van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard
  Point + Venomous Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07] — geen nieuwe
  Delves-, Professions-, Quests- of Items-regel. Onafhankelijk bevestigd door de blue-wacht van
  vandaag (`docs/PTR_12.0.7_DATA.md`, [2026-11-22]): `content-update-notes` zegt "14 days ago" bij
  diezelfde sectie en `us.forums.blizzard.com` toont wél tientallen nieuwe draadjes van vandaag —
  dus geen verstikte cache, de stilstand is een echte meting. Geen nieuwe content-feiten gevonden die
  tegen een bestaande tip in onze code staan.

  **Forever: geen nieuwe sectie.** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261122x`):
  laatste dag erin blijft **"November 20, 2026"**, al volledig per item tegen de code gezet op
  [2026-11-21] (Blade Flurry/Shank, Demonic Aegis, reset-cap, Toron Rockhoof, de vier queests — allemaal
  [RAAKT ONS NIET]). Geen "November 21" of "November 22"-sectie, dus niets nieuws te toetsen. De blue-
  wacht van vandaag vond wel een los Wowhead/Icy-Veins-artikel over de Alcaz Prison-queestenketen
  (6 queests) — dat is haar feiten-terrein (nieuw FACT, geen hotfix op een bestaande bewering), en de
  dungeon zelf staat bij ons al als locatie/levelrange (`Modules/ForeverDungeons.lua:85`), niet als
  questengids; geen tegenspraak, dus geen actie hier.

  **[RAAKT ONS NIET]** voor alle bovenstaande — geen actiepunt.

  Vandaag is zondag, geen maandag: de kaarten- en consumables-secties zijn opzettelijk weggelaten.

  — bron: https://news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261122x ·
  https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261122x ·
  https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261122x/y ·
  docs/PTR_12.0.7_DATA.md [2026-11-22] (zelfde dag, andere wacht, als onafhankelijke controle op de
  cache)
  (alle rechtstreeks via Exa gelezen).

- [2026-11-23] 🃏 **Niets nieuws bij Midnight of Forever, geen open CurseForge-reacties; de
  wekelijkse kaarten-check vindt wél een echte afwijking: Method.gg noemt nu Eternal Flame als
  hoofd-besteding voor Holy Paladin, wij nog Word of Glory.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa
  (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261123a` en `/b`,
  twee fetches met andere `nocache`-waarde, byte-identiek). `pagination.totalCount: 8`. **Geen open
  reacties (3 draadjes, identiek aan [2026-11-22]):** esES/esMX-locale-fix `8509224` → reply
  `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en
  timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa (`?nocache=20261123a`):
  `news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026` toont nog steeds alleen de
  secties van 6 en 5 nov (Vashnik/Ula'tek-tuning resp. Tortollan-naam + Shadowguard Point +
  Venomous Abyss-tuning), allebei al verwerkt op [2026-11-06]/[2026-11-07], inclusief het nog
  openstaande [RAAKT ONS]-punt daar (Iku/Nama → Epu/Nema in `Locales/RaidTips.lua` — niet opnieuw
  als nieuwe bevinding geteld). **Positieve controle, zelfde run:**
  `worldofwarcraft.blizzard.com/en-us/content-update-notes` (zelfde cache-buster) zegt nu **"16 days
  ago"** bij die Nov 6-sectie — gepubliceerd 7 nov, dus 7+16=23, precies vandaag; geen verstikte
  cache. Zijspoor (niet deze wacht): `news.blizzard.com/en-us/feed/world-of-warcraft` noemt een "WoW
  Weekly"-stuk met *Midnight: Echoes of the Worldcore* (1 dec) — aankomend nieuws, PTR-/roadmap-wacht
  terrein, niet verder uitgezocht.

  **Forever, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261123c`)
  én onafhankelijk via `web_search_exa`: nieuwste blijft "November 20, 2026" (gepubliceerd 21 nov,
  "2 dagen geleden" bij vandaag → 21+2=23, klopt, geen verstikte cache), al volledig verwerkt op
  [2026-11-21]. Niets nieuws te toetsen.

  **[RAAKT ONS NIET]** voor de drie bovenstaande — geen actiepunt.

  🃏 **Kaarten:** Alle 40 kaarten opnieuw gelezen uit `Modules/PlayCards.lua` (niet het vorige
  rapport vertrouwd). 18 hebben een Icy Veins-bron ouder dan 12 okt; tien daarvan opnieuw gefetcht
  (cache-buster `?nocache=20261123a/c`) plus twee als steekproef uit de "al 12 okt"-groep — alle
  twaalf tonen nog steeds exact "Last Updated: Oct 12, 2026 – 4:30 PM" (nu "1mo ago"): **geen nieuwe
  site-brede herstempeling, MEASURED.** Inhoud vergeleken (structuurniveau) voor Shadow Priest,
  Blood DK, Protection Warrior, Arms/Fury Warrior en Restoration Shaman: "guide updated, card still
  right", geen tegenspraak.

  **Echte afwijking gevonden, spell-ID nu bevestigd (was gisteren nog ambigu bij de onderzoeker).**
  Method.gg (`method.gg/guides/holy-paladin/playstyle-and-rotation`, "Last Updated: 13th Oct, 2026" —
  nieuwer dan onze bron "Method 27 Aug 2026") zegt nu letterlijk *"Holy Power should mostly be spent
  on Eternal Flame (both in Raid and M+), unless ... overheal"* — als vaste standaardkeuze, niet als
  hero-talent-variant. MEASURED via Wowhead (`wowhead.com/spell=85673/word-of-glory`, via
  `web_search_exa`): `{SPELL:85673}` = **Word of Glory**. Onze kaart (`PLAYCARD_65_S3`/`_EASY`/`_W3`,
  `Locales/enUS.lua:1883,1886,1894`) noemt precies dat `{SPELL:85673}` als standaardbesteding, met
  Eternal Flame (`{SPELL:156322}`) alleen genoemd als wat die knop wordt onder Herald of the Sun
  (`PLAYCARD_65_HERO1`, `Locales/enUS.lua:1890`). Icy Veins zelf zegt (zelfde dag, nog steeds 12 okt)
  nog "Word of Glory (or Eternal Flame)" als gelijkwaardige optie — de twee gidsen zijn het nu niet
  met elkaar eens. **PLAYCARD_65_S3/_EASY/_W3: Method.gg (13 okt) zegt nu Eternal Flame als
  hoofd-spender voor Holy Paladin; Icy Veins (12 okt) zegt nog "om het even welke".** Niet zelf
  opgelost — twee bronnen die elkaar tegenspreken is iets voor Rob/Cisca om in-game te checken, geen
  aanleiding om de kaart hier aan te passen.

  Wowhead's eigen rotatiepagina's niet bereikt (`CRAWL_NOT_FOUND`/`CRAWL_EMPTY_CONTENT`). Geen 12.x
  class-hotfix gevonden die HOE een Midnight-retailspec gespeeld wordt verandert (het Nov 6-artikel
  heeft geen Classes-sectie; Forever's recente Rogue/Warlock-hotfixes raken een andere client/specs,
  niet retail).

  **Niet gecontroleerd:** de overige 30 specs; Wowhead voor alle specs; regel-voor-regel-inhoud
  (alleen structuurniveau gedaan) voor Arms/Fury/Protection Warrior en Restoration Shaman.

  🧪 **Consumables:** `python tools/check_consumables.py` faalde opnieuw op alle 39 specs
  (egress-proxy: "Tunnel connection failed: 403 Forbidden" via urllib) — uitgeweken naar Exa, 13
  pagina's gelezen (`?nocache=20261123a/b`): Enhancement Shaman, Blood/Unholy Death Knight,
  Protection Paladin, Outlaw Rogue (bekende afwijkingen opnieuw gecontroleerd) plus de zeven
  mana-potion-specs. Alle tonen nog steeds exact "Last Updated: Oct 12, 2026 – 4:30 PM": niets
  gewijzigd sinds [2026-11-16]. **Bekende afwijkingen (12 okt met 3 bronnen nagekeken): 3,
  ongewijzigd** (Unholy DK-, Protection Paladin-flask, Outlaw Rogue-combat-potion — Outlaw Rogue's
  pagina brak dit keer af vóór de potion-tekst, dus niet opnieuw vergeleken, wel niet weersproken).
  Mana potions voor alle zeven specs reconfirmed: klopt met onze keuze (Holy Paladin/Preservation
  Evoker/Mistweaver Monk/Restoration Druid wél, Discipline/Holy Priest/Restoration Shaman bewust
  niet). **Nieuwe pagina ontdekt:** Icy Veins heeft nu een Devourer Demon Hunter-gids
  (`devourer-demon-hunter-pve-dps-gems-enchants-consumables`, bestond niet eerder) — flask, combat
  potion, healing potion, weapon oil en augment rune komen allemaal overeen met
  `data/consumables_wowhead.json`; alleen de food-naam wijkt (Feast of Knowledge/Champion's Bento vs.
  onze Silvermoon Parade/Royal Roast) — ruis, telt niet als afwijking. Enhancement Shaman's
  potion-sectie brak weer af vóór de tekst — nog steeds niet vergeleken. Geen hotfix van de afgelopen
  week gevonden die een consumable toevoegt of verandert.

  **Niet gecontroleerd:** de overige 26 specs (alleen datum bevestigd; inhoudelijk al 39× vorige week
  gecheckt).

  **[RAAKT ONS NIET]** voor Midnight/Forever/CurseForge/Consumables. **Holy Paladin
  (PLAYCARD_65) is het enige punt deze week dat een mens zou willen bekijken** — geen harde
  tegenspraak, wel twee gidsen die nu uit elkaar lopen.

  — bron: curseforge.com API (`?nocache=20261123a/b`, via Exa) ·
  news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026,
  worldofwarcraft.blizzard.com/en-us/content-update-notes,
  news.blizzard.com/en-us/feed/world-of-warcraft (alle `?nocache=20261123a`, via Exa) ·
  news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-20-2026?nocache=20261123c
  (via Exa) + web_search_exa · 12× icy-veins.com-rotatiepagina's (`?nocache=20261123a/c`) ·
  method.gg/guides/holy-paladin/playstyle-and-rotation (via web_search_exa) ·
  wowhead.com/spell=85673/word-of-glory (via web_search_exa) · 13× icy-veins.com-consumables-pagina's
  (`?nocache=20261123a/b`) · `Modules/PlayCards.lua`, `Locales/enUS.lua`,
  `data/consumables_wowhead.json`, `data/vault_stat_catalog.json` (alle rechtstreeks via Exa of
  direct in de repo gelezen).

- [2026-11-24] 💬🔴 **Geen open CurseForge-reacties, Midnight stil (19e dag op "November 6, 2026");
  Forever's officiële hotfix van 23 nov levert één echte tegenspraak: onze Priest-gids zegt dat
  Chastise niet werkt in Shadowform, Blizzard heeft dat vandaag juist als bug gefikst.** Geen
  weekly-secties vandaag (dinsdag).

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa
  (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261124a` en `/b`,
  twee fetches met andere `nocache`-waarde, inhoudelijk identiek). `pagination.totalCount: 8`. **Geen
  open reacties (3 draadjes, identiek aan [2026-11-23]):** esES/esMX-locale-fix `8509224` → reply
  `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en
  timestamps identiek. Geen concept-antwoord nodig.

  **Midnight, geen nieuwe sectie.** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261124e`): nog
  steeds alleen de secties van 6 en 5 nov, allebei al verwerkt t/m [2026-11-07]. **Positieve
  controle tegen cache:** `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261124e`
  zegt nu **"17 days ago"** bij die Nov 6-sectie (gepubliceerd 7 nov → 7+17=24, precies vandaag) —
  geen verstikte cache, een echte meting van stilstand. **[RAAKT ONS NIET]**

  **Forever, hotfix "November 23, 2026" (gepubliceerd 24 nov).** MEASURED, zelf gelezen via Exa
  (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-23-2026?nocache=20261124d`).
  De blue post/data-wacht las dezelfde hotfix vandaag al voor haar eigen feiten (Obsidian Sentinel,
  world buffs, Mortal Strike-API-bug) — dit log toetst 'm apart tegen onze content-claims, niet tegen
  haar aantekening. Classes-sectie, woord voor woord, tegen `Modules/Forever*.lua`/`Locales/`:
  - **Chastise** ("Fixed an issue where Chastise was not usable in Shadowform") → **[RAAKT ONS].**
    `Modules/ForeverHowToPlay.lua:315` (en `Locales/ForeverHowToPlay_nlNL.lua:316`), Priest-sectie
    "Beginner mistakes": *"Fear Ward and the Dwarf race spell (Chastise) do not work in it
    \[Shadowform\] either."* De hotfixtekst zegt het tegenovergestelde van na vandaag: Chastise kon
    tot nu toe (bug) niet in Shadowform gecast worden en kan dat sinds vandaag wél. Onze regel was
    tot vandaag feitelijk juist (en is dat nu niet meer) — Fear Ward wordt in de hotfix niet genoemd,
    dus die helft van de zin blijft kloppen. MEASURED op de hotfixtekst zelf; niet zelf in-game
    getest (kan hier ook niet). Mens moet de zin herschrijven of splitsen.
  - **Mind Vision** ("should no longer proc effects") → geen enkele tip beschrijft proc-gedrag;
    alleen aanwezig als spell-ID/trainer-data (`Modules/ForeverSpellIds.lua:286`,
    `ForeverTrainerData.lua:709,798`, exclusielijst `ForeverBlock_Priest.lua:58`). **[RAAKT ONS
    NIET]**
  - **Warrior/Mortal Strike** ("prevents it from being used without the talent point spent") → is
    vandaag al gemeld door de API-wacht als [MOET GEFIKST] (dode toets op `ForeverBlock_Warrior.lua`)
    — addon-logica, niet een tekstclaim; geen apart content-punt. `ForeverMacros.lua:595` heeft het
    talent-vereiste overigens al correct gemarkeerd (`talent = true`).
  - **Dark Inspiration** (correcte %Spirit bij Mind Flay-activatie) en **Intensity** (werkt nu op
    Incinerate) staan alleen in dev-researchbestanden (`docs/forever/PRIEST_ROLES_2026-11-17.md:149`,
    `WARLOCK_ROLES_2026-11-17.md:147`), niet in een geshipte tip — geen speler-claim om te toetsen.
    **[RAAKT ONS NIET]**
  - **Druid/Feralheart**: 0 treffers repo-breed. **Positieve controle, zelfde run:** dezelfde
    grep-aanpak vond "Obsidian Sentinel" wél (`ForeverDungeonGuideData.lua:875`,
    `Locales/enUS.lua:7579`), dus het nulresultaat is gemeten afwezigheid. **[RAAKT ONS NIET]**

  Dungeons/Professions/Quests/Items van dezelfde hotfix onafhankelijk zelf gegrept (niet de
  aantekening van de data-wacht overgenomen): Filcher's Cowl, Dunston Willis, "For Further Study",
  "Uncovering the Past", "Gleaning Our Future", Renewal Gift, "Mortar: Reloaded", Centaur
  Hoofwarmers — 0 treffers op elke naam. Clam-namen (Boiled Clams/Clam Chowder/Clam Linguine) komen
  wél voor, maar alleen als neutrale food-ID's in macro-tabellen (`docs/forever/MACRO_IDEAS_2026-11-17.md`)
  en in een ongerelateerd Midnight-achievement (`ACH_STEP_CLAM`, Bubbling Clam) — geen claim over
  Well Fed-bonus of recept-categorie die de hotfix zou tegenspreken. **[RAAKT ONS NIET]** voor dit
  hele blok.

  **Niet gecontroleerd:** of `IsSpellKnown`/trainer-aanwezigheid voor de Mortal Strike-bug
  daadwerkelijk `true` blijft geven (API-wacht-terrein, niet hier opnieuw gemeten); Wowhead/DBM voor
  de overige Classes-items (niet nodig gebleken, de hotfixtekst zelf was al expliciet genoeg).

  — bron: curseforge.com API (`?nocache=20261124a/b`, via Exa) ·
  news.blizzard.com/en-us/article/24307310/hotfixes-november-6-2026?nocache=20261124e ·
  worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261124e (via Exa) ·
  news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-23-2026?nocache=20261124d
  (via Exa) · `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua`,
  `Modules/ForeverBlock_Priest.lua`, `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverSpellIds.lua`, `Modules/ForeverTrainerData.lua`, `Modules/ForeverDungeonGuideData.lua`,
  `Locales/enUS.lua`, `docs/forever/` (alle rechtstreeks in de repo gelezen).
- [2026-11-25] 🔴 **CurseForge stil; Midnights eerste hotfix in 19 dagen (Venomstone-aantallen) raakt
  onze tekst niet, maar een breed (zes bronnen), nog niet door Blizzard bevestigd Forever-rapport zegt
  dat Sunder Armor/Faerie Fire/Expose Armor in dungeons amper pantser wegnemen — vier van onze
  rotatie-tips raden die knoppen juist daarvoor aan.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa
  (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261125a` en `/b`,
  twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen
  open reacties (3 draadjes, identiek aan [2026-11-24]):** esES/esMX-locale-fix `8509224` → reply
  `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's
  coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en
  timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight, hotfix "November 24, 2026" (nieuwe sectie sinds [2026-11-24]).** MEASURED, zelf gelezen
  op `worldofwarcraft.blizzard.com/en-us/news/24307310/hotfixes-november-24-2026?nocache=20261125c`
  via Exa (dezelfde pagina als de blue-post/data-wachter van vanochtend las voor haar eigen cijfers —
  hier onafhankelijk opnieuw gelezen voor de content-kant). Enige nieuwe sectie is **Items**:
  Ascendant Venomstones droppen sinds vandaag een vast aantal per bron (Mythic raidboss 4, Heroic
  raidboss 2, M+10/+14/+18 1/2/3, Tier-11-Bountiful-coffer 1, Nightmare Prey-kist 1); Blizzards eigen
  tekst noemt het zelf nog "more details … in an upcoming article" (nog niet gepubliceerd). **Zelf
  getoetst, niet de conclusie van de data-wachter overgenomen:** `Locales/Codex.lua:195` en `:197`
  (`CODEX_VENOMSTONE_BODY_1217`/`CODEX_VENOMSTONE_BODY`, enUS) zeggen alleen WAAR de stenen droppen
  ("every Heroic and Mythic raid boss, Mythic+ from +10, Tier 11 Bountiful Delves, and the Champion
  gear chests of Nightmare Prey hunts") — geen aantal, dus geen tegenspraak. `Modules/TrackCeiling.lua:149-151`
  kent alleen `VENOMSTONE_COST = 10` (kosten per upgrade) en de huidige stapel, geen bron-aantallen.
  **[RAAKT ONS NIET]** — niets om te corrigeren; het cijfer ligt klaar voor een eventuele toekomstige
  "snelste bron"-tip, geen bestaande claim die het weerspreekt. De rest van de pagina (6/5 nov
  Vashnik/Ula'tek-tuning, Shadowguard Point, Entombed Sentinels, Coiled Altar, allemaal al verwerkt
  t/m [2026-11-07]) woord-voor-woord gelijk aan eerder getoetst — geen nieuwe Delves-, Professions- of
  Quests-content.

  **Forever: geen nieuwe officiële hotfix** (laatste blijft "November 23, 2026", al verwerkt op
  [2026-11-24]) — maar een rapport dat de blue-post/data-wachter vanochtend als "één laagwaardige
  bron, niet gemeld onder de tuningregel" opzij legde, is bij eigen zoeken veel breder bevestigd dan
  haar enkele `mmoexp.com`-bron. MEASURED, zelf gelezen (allemaal via Exa, los van de aantekening van
  de data-wachter): Wowhead
  (`wowhead.com/forever/news/players-reporting-that-sunder-armor-effects-dont-work-in-wow-forever-dungeons-383969`,
  23 nov), PC Gamer (`pcgamer.com/.../sunder-armor-might-just-not-be-working/`, 24 nov),
  `foreverdb.net/article/armor-reduction-debuffs-not-working-in-dungeons-player-reports` (24 nov,
  met Warcraft Logs-cijfers), `icy-veins.com/wow-forever/news/sunder-armor-abilities-are-still-not-working-in-wow-forever-dungeons/`
  (24 nov) en `warcraftmaps.com/news/armor-debuffs-not-working-in-dungeons-unconfirmed` (23 nov, zet
  zelf "Unconfirmed" in de titel). Alle vijf citeren dezelfde bron: issue #555 op de community-run
  WoW Forever bug tracker (GitHub, geopend 18 nov, label "CRITICAL"/"Seen", **geen Blizzard-reactie**).
  De claim: Sunder Armor, Faerie Fire, Expose Armor en Curse of Recklessness verlagen het pantser van
  een vijand wél zichtbaar in de combat log in dungeons (Blackrock Spire, Stratholme, Scholomance,
  Dire Maul, Blackrock Depths, The Shaper's Terrace, Blackmaw Hold, Zul'Farrak), maar de schade van
  speler- en pet-aanvallen daalt daardoor nauwelijks (±5% van de bedoelde vermindering komt door,
  gemeten over ~4100 logs). NPC's (bv. Aurius bij Baron Rivendare) profiteren wél normaal. In de open
  wereld werkt het debuff gewoon. Dreigingsopbouw (Sunder Armor als tank-knop) blijft volgens alle
  bronnen intact — alleen de pantserreductie zelf niet. **Nog steeds géén Blizzard-bevestiging en géén
  hotfix-regel** (ook niet in de hotfix van vandaag, hierboven gelezen) — dit blijft een
  speler-/community-rapport, geen vaststaand feit.

  **Eigen check tegen onze tips (niet overgenomen van de data-wachter, die dit bewust buiten haar
  trackerregel liet omdat het om bestaand bedoeld gedrag gaat, geen nieuw ID of drempel):**
  `Modules/ForeverHowToPlay.lua:505` (Protection Warrior, "Simple order" stap 6) — *"Sunder Armor
  (**5**) on your main target; up to 5 stacks on a boss."* — staat zonder voorbehoud tussen
  schade-knoppen, en diezelfde gids (regel 1078) zegt expliciet dat dit advies al vanaf je eerste
  dungeon geldt (Ragefire Chasm/Hall of Thanes/Deadmines/Wailing Caverns), dus de aanbeveling bestrijkt
  precies het soort content waar het rapport het probleem legt. Faerie Fire komt op dezelfde manier
  terug bij Druid Feral (regels 421, 428, 441 — pull- en execute-knop) en Expose Armor bij Rogue
  (regels 710, 731 — leveling-volgorde); Curse of Recklessness (regel 934) gaat over Fear-immuniteit,
  niet over pantser, dus die regel raakt dit niet. **Dit is GEEN correctie** (de knop bestaat, doet
  nog steeds threat, en is nog steeds bedoeld om pantser te verlagen — als het rapport klopt is het
  een bug, geen ontwerp, en onze tekst beschrijft het bedoelde gedrag correct) — maar het is wel een
  reëel risico dat een speler die onze tankgids volgt op dit moment minder schade-nut uit stap 6 haalt
  dan de tekst suggereert. Zoals de regels in `CLAUDE.md` vragen: ambiguïteit melden, niet zelf
  oplossen. **[RAAKT ONS]** — actiepunt voor een mens: overwegen of `ForeverHowToPlay.lua:505` (en de
  Faerie Fire/Expose Armor-regels) een tijdelijke voetnoot verdienen zolang dit onbevestigd blijft, of
  wachten tot Blizzard reageert. Dit is NIET hetzelfde liggende punt als de Iku/Nama-naamfout — nieuw
  vandaag, eerste keer gelogd.

  **Niet gecontroleerd:** of het probleem ook in raids optreedt (alle vijf bronnen noemen alleen
  dungeons); of het al dan niet "sinds beta" bestaat zoals één bron speculeert (niet relevant voor de
  tip zelf); DBM/community-RegisterAltSpellName-bestanden (niet nodig, dit gaat niet om een
  spell-ID-vraag maar om een mitigatie-bug).

  — bron: curseforge.com API (`?nocache=20261125a/b`, via Exa) ·
  worldofwarcraft.blizzard.com/en-us/news/24307310/hotfixes-november-24-2026?nocache=20261125c (via
  Exa) · wowhead.com/forever/news/players-reporting-that-sunder-armor-effects-dont-work-in-wow-forever-dungeons-383969
  · pcgamer.com/games/world-of-warcraft/world-of-warcraft-forevers-been-chasing-bugs-and-gold-exploits-over-the-weekend-and-now-it-turns-out-sunder-armor-might-just-not-be-working/
  · foreverdb.net/article/armor-reduction-debuffs-not-working-in-dungeons-player-reports ·
  icy-veins.com/wow-forever/news/sunder-armor-abilities-are-still-not-working-in-wow-forever-dungeons/
  · warcraftmaps.com/news/armor-debuffs-not-working-in-dungeons-unconfirmed (alle vijf via
  web_search_exa, zelf gelezen) · `Locales/Codex.lua`, `Modules/TrackCeiling.lua`,
  `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua` (rechtstreeks in de repo
  gelezen). Vandaag is geen maandag, dus geen kaarten- of consumables-check (opzettelijk weggelaten,
  niet vergeten).

- [2026-11-26] 🔴 **Forever-hotfix 25 nov verlengt Oath of Light van 5 naar 60 minuten — onze eigen tekst zegt nog "5 minutes", in twee bestanden.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261126a` en `/b`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-25]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1):** MEASURED, zelf gelezen op `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261126c` en `news.blizzard.com` (via Exa). Nieuwste hotfix-artikel blijft "Hotfixes: November 24, 2026" (Ascendant Venomstone-aantallen) — al getoetst en [RAAKT ONS NIET] bevonden op [2026-11-25]; sindsdien geen nieuw hotfix-artikel voor Midnight. De aangekondigde 12.1.7 "Echoes of the Worldcore" (1 dec) is nog niet live — PTR/roadmap-terrein, niet hier. **Niets nieuws voor Midnight.**

  **Forever: nieuwe hotfix "November 25, 2026"** (vorige was 23 nov, al verwerkt op [2026-11-24]). MEASURED, zelf gelezen op `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261126d` (via Exa). Grote Balance Druid-talentherziening (Improved Wrath → Starlight Wrath, Improved Moonfire → Moon and Stars, Improved Starfire afgezwakt, Eclipse geeft nu ook crit op Wrath, Moonfury → Dreamstate, Moonkin Form +10% Arcane/Nature-schade), Hunter/Warlock-pet-crit-fixes, Beast Mastery Summoned Hawk-gedrag, Paladin Judgement-refresh en Exorcism-crit-fixes, Rogue-poison-BoP, Shaman Chain Lightning/Clearcasting/Maelstrom Weapon-fix, Warrior Weaponmaster-BG-fix, Blackfathom Deeps/Temple of Atal'Hakkar dungeon-fixes, item-hernoeming Totem of the Storm → Totem of the Maelstrom, riding-quest-fix (Grayson/Zevrost/Danitha — al getrackt door de data-wacht in `ForeverClassQuests.lua`), en Alterac Valley-reptuning.

  **Tegen onze tekst getoetst, niet overgenomen van een andere wacht:**

  1. 🔴 **Paladin Holy — Oath of Light: "Oath of Light duration increased to 60 minutes."** MEASURED (hotfixtekst). `Modules/ForeverHowToPlay.lua:987` zegt letterlijk *"Oath of Light (**Shift-R**, from 25) on the tank. It lasts **5 minutes**, and only one player can have it."* — dezelfde bewering staat in het Nederlands in `Locales/ForeverHowToPlay_nlNL.lua:978` ("Hij duurt **5 minuten**"). Spell-ID `Modules/ForeverSpellIds.lua:297` (`["Oath of Light"] = { 1328548 }`) is zelf niet gewijzigd, alleen de duur. "Only one player can have it" wordt door de hotfix niet genoemd en dus niet weersproken. **[RAAKT ONS]** — `5 minutes`/`5 minuten` is sinds vandaag fout in beide bestanden; actiepunt voor een mens (geen schatting van de oude waarde nodig, de hotfixtekst zegt zelf "increased to 60 minutes").

  2. Hunter Beast Mastery — Summoned Hawk-fixes ("attacks target even if pet passive", "dismissed with Dismiss Pet", "right-click dismiss", "attacks current target if idle", "~5% minder crit gefikst"): allemaal gedragsfixes. GEMETEN tegen `Modules/ForeverHowToPlay.lua:773/775/781/787` ("a hawk stays 18 seconds, at most 2 at a time", "shares a cooldown with Arcane Shot/Summon Hawk") — geen van deze regels gaat over duur, stackmax of cooldown-deling, dus geen tegenspraak. **[RAAKT ONS NIET]**.

  3. Shaman — "Fixed an issue where Chain Lightning would not consume Clearcasting if the Shaman had both Clearcasting and 5 stacks of Maelstrom Weapon active at the same time." Onze tekst (`Modules/ForeverHowToPlay.lua:881`, Enhancement-beginnersfout): *"Maelstrom Weapon only helps Lightning Bolt: not heals, not Chain Lightning."* De hotfix gaat over WELKE proc (Clearcasting vs. Maelstrom Weapon) verbruikt wordt bij een cast, niet over of Maelstrom Weapon Chain Lightning versterkt — onze bewering blijft kloppen. **[RAAKT ONS NIET]**, bewust expliciet getoetst omdat het dicht tegen onze regel aan ligt.

  4. Warrior Arms — "The Weaponmaster talent no longer fails to reapply when the Warrior dies in Battlegrounds." Onze wapenadvies-registerregel `FWADV_WAR_7` (`docs/forever/WAPENADVIES_FEITEN.md:49`) claimt het wapentype-effect van Weaponmaster (axe/polearm crit, mace/staff armor, sword extra aanval) — de hotfix raakt alleen of het effect na een BG-dood blijft hangen, niet welk wapentype welk effect geeft. **[RAAKT ONS NIET]**.

  5. Dungeons — Blackfathom Deeps (Altar of the Deeps/Blessing of Blackfathom) en Temple of Atal'Hakkar (Avatar of Hakkar spawnt niet meer fout): wij hebben geen boss-tip over het Altaar in Blackfathom Deeps (`Modules/ForeverDungeons.lua:70` heeft alleen de kaartpin); de Avatar of Hakkar staat in `Modules/ForeverDungeonGuideData.lua:1146` als `optional = true` zonder bewering over wel/niet spawnen. **[RAAKT ONS NIET]**.

  6. Item — "The Totem of the Storm has been renamed Totem of the Maelstrom." Grep op beide namen in de hele addon: geen treffer buiten `docs/API_WATCH.md` (andere wacht, niet hier). **[RAAKT ONS NIET]**.

  📌 **Niet live-tekst, maar wel een eigen onderzoeksnotitie die stof heeft opgelopen:** `docs/forever/DRUID_ROLES_2026-11-16.md` (regels 34, 114, 115) noemt "Improved Wrath" en "Improved Moonfire" nog bij hun oude naam (GEMETEN op 16 nov, toen correct). Sinds de hotfix van vandaag heten ze Starlight Wrath en Moon and Stars, met extra effecten (castsnelheid-reductie op Starfire resp. een kans om casttijd te behouden bij schade) die de notitie niet kent. De spelersgerichte tekst in `ForeverHowToPlay.lua` noemt deze twee talentnamen zelf nergens (alleen generiek "Eclipse (a talent)"), dus [RAAKT ONS NIET] voor wat de speler ziet — maar **[RAAKT ONS]** voor de onderzoeksnotitie zelf, als iemand die later als bron citeert.

  ⚔️ **Wapenadvies:** gelezen (dezelfde hotfix als boven) tegen de trefwoorden onderaan `docs/forever/WAPENADVIES_FEITEN.md`. Eén treffer: "Weaponmaster" (zie punt 4 hierboven) — raakt een ander deel van de talent dan de registerregel `FWADV_WAR_7` beweert, dus geen wijziging aan het register. "Poison" (Rogue-poisons tijdelijk bind-on-pickup) gaat over verhandelbaarheid, niet over welk gif met welk wapen — geen registerregel erover gevonden (grep `bind-on-pickup`/`tradable` in `WAPENADVIES_FEITEN.md` en `ForeverBlock_Rogue.lua`: leeg). **Niets dat het register verandert.**

  **Niet gecontroleerd:** of het probleem bij Oath of Light-duur ook de Dutch changelog-tekst elders raakt (enkel de twee bovengenoemde bestanden doorzocht op "Oath of Light"); de overige class-wijzigingen uit de hotfix (Paladin Judgement/Exorcism, Hunter/Warlock pet-crit, Alterac Valley-tuning, professions) tegen wapenadvies- of andere claim-bestanden buiten de hierboven genoemde — geen enkel trefwoordtreffer gevonden bij het doorzoeken van `Modules/Forever*.lua` en `Locales/*Forever*` op de exacte spellnamen uit de hotfix, dus niet verder nagekeken. Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  — bron: curseforge.com API (`?nocache=20261126a/b`, via Exa) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261126c (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261126d (via Exa) · `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua`, `Modules/ForeverSpellIds.lua`, `Modules/ForeverDungeons.lua`, `Modules/ForeverDungeonGuideData.lua`, `docs/forever/WAPENADVIES_FEITEN.md`, `docs/forever/DRUID_ROLES_2026-11-16.md` (rechtstreeks in de repo gelezen).

- [2026-11-27] 🟢 **Niets nieuws — zelfde hotfixes als gisteren, en de Oath of Light-fout van [2026-11-26] staat al rechtgezet in de code.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261127a` en `/b`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-26]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1):** MEASURED, zelf gelezen op `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261127d` en `news.blizzard.com/en-us/world-of-warcraft?nocache=20261127c` (via Exa). Nieuwste hotfix-artikel blijft "Hotfixes: November 24, 2026" — al getoetst en [RAAKT ONS NIET] bevonden op [2026-11-25]. Sindsdien geen nieuw hotfix-artikel voor Midnight. **Niets nieuws.**

  **Forever:** MEASURED, zelf gelezen via Exa (`web_search_exa`, meerdere treffers met cache-buster, waaronder de officiële `news.blizzard.com`-pagina en het forumtopic `us.forums.blizzard.com/.../wow-forever-hotfixes-november-25-2026/2403040`). Nieuwste officiële hotfix blijft "November 25, 2026" — dezelfde die op [2026-11-26] al woord voor woord tegen onze tekst getoetst is (Oath of Light, Hunter/Warlock pet-crit, Shaman Clearcasting, Warrior Weaponmaster, Blackfathom Deeps, Temple of Atal'Hakkar, Totem-hernoeming — allemaal al [RAAKT ONS] of [RAAKT ONS NIET] bevonden). Geen nieuw Kaivax-hotfixbericht en geen nieuwe "Known Issues"-update sinds Nov 25. Wel een stuk of twintig nieuwe speler-bugreports op de forums van 26 nov (o.a. "Rogue Problems", "Dire Maul Force Dismounts Twice", een "Consolidated list of unfixed bugs"-draadje) — dat zijn ongeverifieerde spelersclaims, geen Blizzard-bevestiging, en worden hier daarom niet als feit behandeld. **Niets nieuws dat aan onze tekst getoetst moet worden.**

  📌 **Opvolging van gisteren:** `Modules/ForeverHowToPlay.lua:987` en `Locales/ForeverHowToPlay_nlNL.lua:978` zijn sinds [2026-11-26] aangepast: "It lasts **1 hour**" / "Hij duurt **1 uur**" — het "5 minutes"/"5 minuten" dat gisteren [RAAKT ONS] was, is dus al gefikst. MEASURED (bestanden rechtstreeks gelezen). "Only one player can have it" staat nog steeds ongewijzigd en wordt door de hotfix niet weersproken.

  ⚔️ **Wapenadvies:** geen nieuwe hotfix- of patch-tekst vandaag om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen (zelfde Nov 25-hotfix als gisteren, toen al getoetst — zie punt 4 in [2026-11-26]). **Niets dat het register raakt.**

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** de ~20 nieuwe speler-bugreports van 26 nov zijn alleen op titel gelezen (via de forumcategorie-lijst), niet elk afzonderlijk doorgenomen op een claim die onze tekst raakt.

  — bron: curseforge.com API (`?nocache=20261127a/b`, via Exa) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261127d (via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261127c (via Exa) · web_search_exa op "WoW Forever Hotfixes November 2026" en "WoW Forever known issues November 26 2026" (meerdere bronnen, cache-buster waar van toepassing) · `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-11-28] 🔴 **Opvolging van de blue post/data-wachter van vandaag: de Cenarion Circle-reputatietip in `ForeverLegacy.lua` beschrijft een methode die Blizzard's eigen dev note "intentionally unavailable" noemt.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261128a` en `/a2`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-27]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1):** MEASURED, zelf gelezen op `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261128b` (via Exa) en bevestigd via `web_search_exa` op het artikel zelf (`news.blizzard.com/en-us/article/24307310/hotfixes-november-24-2026`). Nieuwste hotfix-artikel blijft "Hotfixes: November 24, 2026" (Ascendant Venomstone-aantallen per content-type) — al getoetst en [RAAKT ONS NIET] bevonden op [2026-11-25]. Sindsdien geen nieuw hotfix-artikel voor Midnight; geen Delves/beroepen/quests/dungeons&raids/items-sectie om vandaag tegen onze tekst te toetsen. **Niets nieuws.**

  **Forever:** MEASURED, zelf gelezen op `news.blizzard.com/en-us/world-of-warcraft?nocache=20261128c` (via Exa) en via `web_search_exa` (meerdere onafhankelijke, vandaag bijgewerkte bronnen: stillsixty's blue tracker, "checked Nov 28, 2026, 03:55/03:58 UTC", nieuwste blue post blijft Kaivax 25 nov 23:25 UTC; warcraftmaps.com/bluetracker, "Last checked 28 Nov, 04:38 UTC", zelfde; chroniclesofazeroth.eu-artikel gepubliceerd 28 nov dat nog over de hotfix van 25 nov gaat). Nieuwste officiële hotfix blijft "November 25, 2026" — dezelfde die op [2026-11-26]/[2026-11-27] al tegen onze tekst getoetst is. Geen nieuw Kaivax-hotfixbericht sinds dan. **Geen nieuwe hotfix-tekst om vandaag te toetsen.**

  📌 **Maar wel een opvolging, niet van een hotfix maar van de blue post/data-wachter van vandaag (commit `fd0f183`):** die wacht las bij het afronden van de Quests-sectie van de 25-nov-Forever-hotfix een dev note die zij terecht als "content-watch-vraag" doorgaf in plaats van zelf te beoordelen. De hotfixtekst zelf (al eerder integraal gelezen, zie [2026-11-26]): *"Fixed a bug that prevented Encrypted Twilight Texts from dropping in Silithus for the quests 'Secret Communication', 'True Believers', and 'Still Believing'. Developers' notes: The repeatable 'Encrypted Twilight Texts' for Cenarion Circle reputation is intentionally unavailable, but you can do 'Still Believing' for a chance at recipes from the mail reward that is delivered later."*

  **Eigen check tegen onze tekst (niet overgenomen van de data-wachter, die dit bewust aan ons liet):** `Modules/ForeverLegacy.lua:320` beschrijft rij `{ id = 609, how = "FREP_HOW_CENARION", rewards = { { 5, "FREP_R_CENARION_5" } } }` — het `how`-veld is in deze tabel (regels 292-340, zelf nagelezen) steeds "zo verdien je deze reputatie", dus een methode die een speler kan hérhalen. De tekst achter die key, `Locales/enUS.lua:6420`: *"Encrypted Twilight Texts and turn-ins in Silithus (level 55-60)."* — en hetzelfde (vertaald) in alle acht overige pakken: `nlNL.lua:5392`, `ForeverClassQuests_frFR.lua:2016`, `_deDE.lua:2001`, `_esES.lua:926`, `_esMX.lua:335`, `_ptBR.lua:811`, `_ruRU.lua:2029` (grep op `FREP_HOW_CENARION` over de hele `Locales/`-map, 9 treffers, geen gemist). De regel-commentaar erboven noemt als bron "ConquestCapped 15 Nov" — een community-gids van **vóór** de hotfix van 25 nov. Blizzards eigen dev note zegt nu letterlijk dat het **herhaalbare** inleveren van Encrypted Twilight Texts voor deze reputatie *"intentionally unavailable"* is — precies wat onze tekst als dé manier aanprijst. **[RAAKT ONS]** — MEASURED aan beide kanten (hotfixtekst en eigen bestanden, rechtstreeks gelezen); actiepunt voor een mens, geen schatting van een vervangende methode: Blizzard noemt alleen de (niet-herhaalbare) quest "Still Believing" met een kans op recepten via een latere mail-beloning, niet een nieuwe manier om reputatie te verdienen, en dat verschil (recepten vs. reputatie) laat ik als ambiguïteit staan in plaats van zelf op te lossen.

  **Niet gecontroleerd:** of de drie quests ("Secret Communication", "True Believers", "Still Believing") zelf ergens in `docs/forever/` of in een quest-keten-bestand staan (grep op alle drie de namen over `Modules/`, `Locales/` en `docs/forever/`: nul treffers buiten de twee hierboven genoemde `FREP_HOW_CENARION`-regels, dus ook geen ander bestand dat dit tegenspreekt of bevestigt); of de Cenarion Circle-reputatie via een andere, wél herhaalbare bron haalbaar is (niet in deze hotfix genoemd, dus niet te meten vandaag).

  ⚔️ **Wapenadvies:** geen nieuwe hotfix- of patch-tekst vandaag (zelfde Nov 25-hotfix als de vorige twee dagen, toen al getoetst). **Niets dat het register raakt.**

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  — bron: curseforge.com API (`?nocache=20261128a/a2`, via Exa) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261128b (via Exa) · news.blizzard.com/en-us/article/24307310/hotfixes-november-24-2026 (via web_search_exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261128c (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026 (al eerder integraal gelezen, vandaag herbevestigd als nieuwste) · stillsixty.com/blue-tracker, warcraftmaps.com/bluetracker, chroniclesofazeroth.eu (via web_search_exa, cache-achtige datums herkend en genegeerd waar relevant) · `Modules/ForeverLegacy.lua`, `Locales/enUS.lua`, `Locales/nlNL.lua`, `Locales/ForeverClassQuests_frFR.lua`, `Locales/ForeverClassQuests_deDE.lua`, `Locales/ForeverClassQuests_esES.lua`, `Locales/ForeverClassQuests_esMX.lua`, `Locales/ForeverClassQuests_ptBR.lua`, `Locales/ForeverClassQuests_ruRU.lua`, `docs/forever/ZOEKBALK_EN_VALUTA_2026-11-18.md` (rechtstreeks in de repo gelezen).

- [2026-11-29] 🟢 **Niets nieuws — zelfde hotfixes als [2026-11-28], en de Cenarion Circle-fout van toen is al door Rob zelf rechtgezet.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261129a/b/c`, drie fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-28]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob: "fixed for the next update"); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1):** MEASURED, zelf gelezen op `worldofwarcraft.blizzard.com/en-us/news/24307310/hotfixes-november-24-2026?nocache=20261129m` (via Exa), woord voor woord gelijk aan de versie die t/m [2026-11-25] al volledig tegen onze tekst getoetst is (Ascendant Venomstone-aantallen — [RAAKT ONS NIET], geen bestaande claim over aantallen). Geen nieuw hotfix-artikel sinds 24 nov. Komt ook overeen met de uitgebreide, apart met positieve controle geverifieerde meting van de blue-post/data-wachter van vandaag (commit `530f772`). **Niets nieuws.**

  **Forever:** MEASURED, zelf gelezen op `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261129m` (via Exa), woord voor woord gelijk aan de versie die op [2026-11-26]/[2026-11-27]/[2026-11-28] al volledig doorgewerkt is (Classes, Dungeons, Enemies and NPCs, Items, Legacy System, PvP, Professions, Races and Reputations, Riding, Quests). Geen nieuw "WoW: Forever Hotfixes"-artikel sinds 25 nov. **Niets nieuws om tegen onze tekst te toetsen.**

  📌 **Opvolging van [2026-11-28]:** de Cenarion Circle-reputatietip (`FREP_HOW_CENARION`) die toen [RAAKT ONS] was (beschreef een herhaalbare inlevermethode die Blizzard's dev note "intentionally unavailable" noemt) is inmiddels gefikst — niet door deze wacht, maar door Rob zelf, rechtstreeks in de repo: commit `fd2b98f` (28 nov 07:29 CET), in alle 8 talen. MEASURED (bestanden rechtstreeks gelezen): `Locales/enUS.lua:6420` zegt nu *"Quests in Silithus. The repeatable 'Encrypted Twilight Text' turn-in is switched off in Forever (Blizzard, 25 Nov)."* en dezelfde strekking staat in `nlNL.lua` en de zes overige `ForeverClassQuests_*.lua`-packs. Dit item is dus gesloten; geen nieuwe actie nodig.

  ⚔️ **Wapenadvies:** geen nieuwe hotfix- of patch-tekst sinds [2026-11-28] (zelfde Nov 25-hotfix, al tot in detail getoetst op [2026-11-26]) om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen. **Niets dat het register raakt.**

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** verder dan de twee hoofd-hotfixpagina's en de CurseForge-comments is vandaag niet opnieuw een volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie doorgelezen — dat was al gedaan voor de enige twee hotfixes die nog actueel zijn (Nov 24 Midnight, Nov 25 Forever), op respectievelijk [2026-11-25] en [2026-11-26]/[2026-11-27]/[2026-11-28], en die tekst is vandaag alleen woord-voor-woord herbevestigd, niet opnieuw regel voor regel tegen de code getoetst.

  — bron: curseforge.com API (`?nocache=20261129a/b/c`, via Exa) · worldofwarcraft.blizzard.com/en-us/news/24307310/hotfixes-november-24-2026?nocache=20261129m (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261129m (via Exa) · `Locales/enUS.lua`, `Locales/nlNL.lua`, `Modules/ForeverLegacy.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen) · commit `fd2b98f`, `530f772`.

- [2026-11-30] ✅ **Niets nieuws bij Midnight, Forever of CurseForge; de wekelijkse kaarten- en consumables-check (vandaag maandag) vinden ook geen afwijkingen — twee kaarten met een nieuwere gidsdatum blijven inhoudelijk kloppen, en de bekende Holy Paladin-ambiguïteit staat nog steeds onopgelost.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261130a/b/c`, drie fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-29]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob: "fixed for the next update"); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1):** MEASURED, zelf gelezen via Exa (`news.blizzard.com/en-us/article/24307310/hotfixes-november-24-2026?nocache=20261130a`, `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261130c`, plus onafhankelijk `web_search_exa`). Nieuwste hotfix-artikel blijft **"Hotfixes: November 24, 2026"** (Ascendant Venomstone-aantallen) — al getoetst en [RAAKT ONS NIET] bevonden op [2026-11-25]. **Positieve controle, zelfde run:** content-update-notes-pagina zegt "5 days ago" bij die Nov 24-sectie (gepubliceerd 25 nov, 25+5=30, klopt vandaag) — geen verstikte cache. Zijspoor (niet dit terrein): een "5 dagen geleden" item "12.1.5 Content Update Notes" en een "4 dagen geleden" WoW Weekly-stuk (WoW Celebration Pass, Forever-comic, December Trading Post) zijn aankomend-nieuws/roadmap, PTR/roadmap-wacht-terrein. **Niets nieuws te toetsen.**

  **Forever:** MEASURED, zelf gelezen via Exa (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261130b`, plus `web_search_exa` met meerdere onafhankelijke bronnen incl. Wowhead blue-tracker en bluetracker.gg). Nieuwste officiële "WoW: Forever Hotfixes"-artikel blijft **"November 25, 2026"** — dezelfde die op [2026-11-26]/[2026-11-27]/[2026-11-28] al woord voor woord tegen onze tekst getoetst is (Oath of Light, Hunter/Warlock pet-crit, Shaman Clearcasting, Warrior Weaponmaster, Blackfathom Deeps, Temple of Atal'Hakkar, Totem-hernoeming — allemaal al [RAAKT ONS] of [RAAKT ONS NIET] bevonden, en de Oath of Light-fout staat al gefikst in de code). Geen nieuw Kaivax-hotfixbericht sinds 25 nov. **Niets nieuws te toetsen.**

  ⚔️ **Wapenadvies:** `docs/forever/WAPENADVIES_FEITEN.md` volledig gelezen (inclusief de trefwoordenlijst onderaan). Geen nieuwe hotfix- of patch-tekst vandaag (zelfde Nov 25-hotfix als de vorige vier dagen, al tot in detail tegen dit register getoetst op [2026-11-26]). **Niets dat het register raakt (gelezen: bovenstaande Forever-hotfixtekst + het volledige registerbestand).**

  🃏 **Kaarten:** Alle 40 `source`-regels gelezen uit `Modules/PlayCards.lua`. De audits van 21/22 okt (`AUDITED`/`AUDITED_HEALERS`) hebben al 39 van de 40 kaarten zin-voor-zin tegen de toenmalige gidsen getoetst; alleen een guide-datum NA die audit telt dus als nieuwe bevinding. **Icy Veins** (5 pagina's, `?nocache=20261130a`, via Exa): Holy Paladin, Fire Mage, Protection Warrior, Elemental Shaman, Fury Warrior staan nog allemaal letterlijk op "Last Updated: Oct 12, 2026 – 4:30 PM" — de site-brede bevriezing houdt al vier maandagen op rij stand (9/16/23/30 nov), MEASURED, geen nieuwe herstempeling. **Method.gg** (8 pagina's): Holy Paladin, Blood DK, Frost DK, Survival Hunter, Restoration Druid, Elemental Shaman, Destruction Warlock staan op "13e/14e okt" — ouder dan de audit. **Arms Warrior (PLAYCARD_71) is wél nieuwer:** Method zegt nu "25th Oct, 2026" (was "25 Sep" in onze `source`). **Wowhead** (6 pagina's via `web_search_exa`): Fire Mage, Fury Warrior, Shadow Priest, Destruction Warlock, Affliction Warlock staan op "2026/10/13" — ouder dan de audit. **Restoration Druid (PLAYCARD_105) is wél nieuwer:** Wowhead zegt nu "2026/10/30" (was "12 Aug" in onze `source`).

  Inhoudelijk vergeleken, de twee met een nieuwere datum: **PLAYCARD_71 Arms Warrior** — Method's huidige prioriteit (Rend onderhouden, Avatar, Colossus Smash, Execute met Sudden Death-stacks, Heroic Strike-apexproc, Mortal Strike, Overpower, Slam) spreekt onze kaart niet tegen: zelfde knoppen, zelfde logica. Spell-ID's 167105 (Colossus Smash) en 12294 (Mortal Strike) MEASURED via Wowhead; de overige id's op de kaart (772, 163201, 1269383, 7384, 1464, 845) zijn dit keer niet herverifieerd, dus INFERRED. **Guide updated, card still right.** **PLAYCARD_105 Restoration Druid** — Wowhead bevestigt Wildstalker als huidige raid-aanrader (matcht onze HERO1) en noemt Lifebloom-op-jezelf + dubbele Rejuvenation + Swiftmend, Abundance, Nature's Swiftness bij gevaar, Tranquility+Flourish-verlenging en Wrath in rustige momenten — dekt onze kaart zonder tegenspraak. **Guide updated, card still right.** Geen van beide hoeft aangepast.

  **PLAYCARD_65 Holy Paladin** — zelfde onopgeloste tegenspraak als [2026-11-23]: Method (nog 13 okt, zelfde prioriteitslijst) vs. Icy Veins (nog "Word of Glory (or Eternal Flame)" als gelijkwaardig). `git log -S"PLAYCARD_65" --since=2026-11-23` gaf één treffer, maar die diff bleek een reformattering van een ander stuk van `enUS.lua`; de huidige tekst (`Locales/enUS.lua:1969-1976`) is byte-voor-byte ongewijzigd. Nog steeds iets voor Rob/Cisca om in-game te beslissen, geen nieuwe actie hier.

  Geen 12.x class-hotfix deze week die HOE een Midnight-retailspec gespeeld wordt verandert — nieuwste hotfix-artikel blijft 24 nov (alleen Ascendant Venomstone-aantallen), geen Classes-sectie sinds dan.

  **Vandaag gecontroleerd (13 specs, minstens één gids):** 63, 65, 71, 72, 73, 105, 250, 251, 255, 258, 262, 265, 267. **Vandaag niet opnieuw gecontroleerd (27 specs)** — leunen op de audit van 21/22 okt plus het aangetoonde patroon dat alle drie gidsen al vier weken bevroren staan, maar dit keer niet zelf opnieuw gelezen: 62, 64, 66, 70, 102, 103, 104, 252, 253, 254, 256, 257, 259, 260, 261, 263, 264, 266, 268, 269, 270, 577, 581, 1467, 1468, 1473, 1480.

  🧪 **Consumables:** `python tools/check_consumables.py` faalde opnieuw op alle 39 specs — elke regel `<urlopen error Tunnel connection failed: 403 Forbidden (agent proxy: no rule or network setting allows this host)>` (MEASURED, volledige output gezien). Uitgeweken naar Exa `web_fetch_exa`, 13 pagina's gelezen met cache-buster (`?nocache=20261130a/b/c`): de drie bekende afwijkingen (Unholy DK-flask, Protection Paladin-flask, Outlaw Rogue-combat-potion), de vier mana-potion-specs (Holy Paladin, Preservation Evoker, Mistweaver Monk, Restoration Druid) en een steekproef van 6 overige klassen (Blood DK, Vengeance DH, Balance Druid, Beast Mastery Hunter, Arcane Mage, Arms Warrior). Alle 13 tonen nog steeds exact "Last Updated: Oct 12, 2026 – 4:30 PM" (of een eigen Changelog die eindigt op "12 Oct. 2026") — geen site-brede herstempeling, MEASURED, geen verstikte cache (cache-buster werkte: elke pagina gaf verse tekst terug).

  **Bekende afwijkingen (12 okt met 3 bronnen nagekeken): 3, ongewijzigd.** Unholy DK (Icy Veins: Flask of the Shattered Sun, wij: Flask of the Magisters), Protection Paladin (Icy Veins: Flask of the Shattered Sun, wij: Flask of the Blood Knights), Outlaw Rogue (Icy Veins: Potion of Recklessness, wij: Light's Potential met Recklessness als alternate) — alle drie woord-voor-woord gelezen, letterlijk hetzelfde als op 12 okt. Protection Paladin's combat potion ("Light's Potential should be your combat potion of choice") komt wél overeen met onze pick. Mana potions voor de vier specs: flask/potion-picks komen één-op-één overeen met `data/consumables_wowhead.json` (geen eigen Mana-Potion-sectie op de gelezen pagina's, dus dat deelstuk blijft INFERRED uit eerdere runs, niet vandaag opnieuw MEASURED). De 6 steekproef-specs: alle flask- en combat-potion-aanbevelingen (eerste optie op de pagina) komen overeen met onze `best`-pick, MEASURED, geen afwijking. Geen hotfix van de afgelopen week gevonden die een consumable toevoegt of verandert.

  **Niet gecontroleerd (consumables):** de overige 26 specs (alleen impliciet bevestigd via de steekproef, niet elk individueel gefetcht); feest/persoonlijk-eten-secties bewust niet vergeleken (ruis).

  **[RAAKT ONS NIET]** voor alle vier onderdelen vandaag — geen actiepunt dat ík oppak buiten de al bekende, openstaande Holy Paladin-ambiguïteit (iets voor Rob/Cisca, geen nieuwe bevinding).

  **Niet gecontroleerd (algemeen):** verder dan de twee hoofd-hotfixpagina's is vandaag geen volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie opnieuw regel voor regel doorgelezen — dat was al gedaan voor de enige twee hotfixes die nog actueel zijn (Nov 24 Midnight, Nov 25 Forever); die tekst is vandaag alleen herbevestigd via positieve controle, niet opnieuw tegen de code getoetst.

- [2026-12-01] 🔴 **Patch 12.1.7 "Midnight: Echoes of the Worldcore" is vandaag live — de Omnium Folio-tracker in de code is niet meegegroeid, en de nieuwe verhaalcampagne heeft nog geen lead-in.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261201a/b`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-11-30]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133`. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen op `news.blizzard.com/en-us/article/24317868/midnight-echoes-of-the-worldcore-content-update-notes` (Blizzard, gepubliceerd 30 nov 2026 19:00 UTC) en op `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261201a`. Dit is geen hotfix maar een volledige content-update (de hotfix-pagina zelf blijft op "November 24, 2026" staan). Precies de patch waar `docs/PATCH_12_1_7_DRAAIBOEK.md` en `Modules/OmniumFolioData.lua` sinds 23 nov op voorbereid staan (interface-poort `iface >= 120107`); de API-, PTR- en data-wacht van vandaag bevestigden zelf al dat build 71138 live is (commits `525fec9`, `eb141c4`, `6ed9951`). Ik toets de contentkant: komt wat nu live is overeen met wat onze tracker claimt? Gelezen: Story Campaign "The Return to Dornogal", Talebound, Lorewalking, Turbulent Timeways, Omnium Folio, Housing, Professions (UI/Accessibility is API-wachter-terrein, alleen gecheckt op een trackbaar spelfeit — geen).

  1. 🔴 **Omnium Folio: de 12.1.7-poort zet alleen de QUESTS aan, niet de rune-UI.** `Modules/OmniumFolioData.lua:123-130` voegt bij `iface >= 120107` enkel de twee nieuwe quest-ID's (99509, 99508) toe aan `unlockQuests` en zet `weeklyObjectiveKeys[6]`. De `rows`-tabel zelf (regel 52 e.v., de daadwerkelijke rune-keuzes én de per-content-type-aanbevelingen in `builds`) heeft nog maar 5 rijen (`core`/`def`/`ling`/`stat`/`cap`) — geen rij 6 of 7, en geen enkele `OMNIUM_RUNE_*`-key voor Rune of Empowerment of Rune of Critical Mass bestaat (0 treffers repo-breed op beide namen; positieve controle in dezelfde grep-run: "Sunstrider Omnium" gaf 31 treffers). Precies het gat dat de eigen 23-nov-commentaar in dat bestand voorspelde ("The new runes and their rows are NOT built... not measurable before patch day") — vandaag IS patch day. MEASURED. **[RAAKT ONS]**
  2. 🔴 **`OMNIUM_INTRO` (het intro-scherm van de Folio-tracker, `Modules/OmniumFolio.lua:321`) heeft geen `_1217`-versie en zegt, nu live op een 12.1.7-client, nog letterlijk "Five rows, one per Seeking Knowledge quest... All five quests are out now" — in alle 8 talen (`Locales/OmniumFolio.lua` + `ruRU.lua`, 8 treffers op `OMNIUM_INTRO`, 0 op `OMNIUM_INTRO_1217`).** Dezelfde `_1217`-truc gaf `CODEX_FOLIO_BODY` (in `Locales/Codex.lua`) wél een bijgewerkte versie die correct "now 7 steps" zegt en beide nieuwe runen noemt — alleen deze key bleef erbuiten. MEASURED. **[RAAKT ONS]**
  3. 🔴 **De nieuwe verhaalcampagne "The Return to Dornogal" (QuestLine 6210, draaiboek-item 5, daar al als "GEMETEN" genoteerd) staat niet in `Modules/CampaignLeadIn.lua`.** Dat bestand (611 regels) trackt nog alleen de twee bestaande 12.1-ketens (Curse of Ula'tek-lead-in, Vaults of Atal'Utek); 0 treffers op "Coreway", "Dornogal", "6210" of "Worldcore" in dat bestand. Geen harde leugen — de module zwijgt gewoon over een campagne die hij niet kent — maar precies het patroon uit de eigen projectregel "bouw je iets dat kan zwijgen, bouw dan een manier om te zien dát het zweeg": een speler die hier op hulp bij de nieuwe campagne wacht, krijgt niets te zien, en van buiten is dat niet te onderscheiden van "er is geen nieuwe campagne". MEASURED. **[RAAKT ONS]**
  4. 📌 **Opvolging van de data-wacht van vandaag (commit `6ed9951`, hun punt 1 — expliciet aan deze wacht doorgegeven):** `CODEX_FOLIO_BODY_1217` (`Locales/Codex.lua`) zegt over Folio-stap 7 (quest 99508) dat die "comes from a Talebound achievement". Dat klopt voor de genoemde route, maar de data-wacht las vandaag op Wowhead (`wowhead.com/guide/midnight/omnium-folio-unlock-buffs-rewards`, bijgewerkt 30 nov) dat er ook een pure-Midnight-route is (40 Imprinted Tales via World Quests, Battlegrounds, of bosses in Delves/Dungeons/Raids — geen Talebound nodig). Onze tekst noemt alleen de eerste route en laat de tweede weg — niet onwaar, wel onvolledig. Niet zelf herschreven (dat is aan Rob). MEASURED. **[RAAKT ONS]**
  5. ✅ **Professions, Patron Orders, Housing: geen trackbaar getal.** "Increased the amount of Deftness granted from the Bountiful Harvests/Plentiful Ores Specialization" noemt geen percentage; onze route (`Modules/ProfessionAcademyData.lua:324,335`) noemt die twee bomen alleen als stap ("open deze tree"), geen Deftness-cijfer om tegen te spreken. "Patron Orders that are requesting recipes with cooldowns no longer trigger those cooldowns" en de housing-decor-rotatiebug: 0 treffers repo-breed op de precieze claim (`grep -i "patron order"` in onze teksten gaat alleen over hóe je Knowledge verdient, niet over cooldown-gedrag). "The Coiled Isle being unable to be teleported to via Wormhole Generator: Quel'Thalas" gefixed: 0 treffers op "Wormhole" in de hele addon. **[RAAKT ONS NIET]** voor alle drie.

  **Forever:** MEASURED, zelf gelezen via Exa (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261201c`) en bevestigd via `web_search_exa` (wowforeverplaybook.com, bluetracker.gg, accountshark.net — alle drie woordelijk dezelfde "25 November 2026"-inhoud als op [2026-11-26] t/m [2026-11-30] al getoetst). Geen nieuw Forever-hotfixartikel. Ook bevestigd door de data-wacht van vandaag (`6ed9951`), die er een positieve controle tegen cache aan toevoegde (vandaag-gedateerde forumdraadjes wél zichtbaar — de stilstand op de officiële pagina is dus een echte meting, geen cache-artefact). **Niets nieuws te toetsen.**

  ⚔️ **Wapenadvies:** geen nieuwe hotfix- of patchtekst die het register raakt — de Echoes of the Worldcore-notes noemen geen wapen- of statadvies; de Forever-hotfix is ongewijzigd sinds 25 nov, al eerder getoetst. **Niets dat het register raakt.**

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** de Aqir-mountprijs en de precieze volgorde/tekst van Folio-stap 6 vs. 7 (draaiboek-items 7 en 4) staan daar zelf al als "op patchdag nameten" genoteerd en dat kan alleen in-game, niet door mij; en de door de data-wacht vandaag gesignaleerde quest-ID-twijfel (geeft `unlockQuests1217`'s 99509 echt de tweede Mote, of is dat 99647?) liet de data-wacht zelf al bewust open — ik heb dat niet opnieuw onderzocht, alleen de twee losse bevindingen hierboven die zij expliciet aan de contentwacht doorgaven.

  — bron: news.blizzard.com/en-us/article/24317868/midnight-echoes-of-the-worldcore-content-update-notes (via Exa, Blizzard, 30 nov 2026 19:00 UTC) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261201a (via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261201a (via Exa) · curseforge.com API (`?nocache=20261201a/b`, via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261201c (via Exa) · wowforeverplaybook.com/wow-forever-hotfixes, bluetracker.gg, accountshark.net (via web_search_exa) · `Modules/OmniumFolioData.lua`, `Modules/OmniumFolio.lua`, `Locales/OmniumFolio.lua`, `Locales/ruRU.lua`, `Locales/Codex.lua`, `Modules/CampaignLeadIn.lua`, `Modules/ProfessionAcademyData.lua`, `docs/PATCH_12_1_7_DRAAIBOEK.md` (rechtstreeks in de repo gelezen) · commits `525fec9`, `eb141c4`, `6ed9951` (eigen wachters van vandaag, ter kruisverwijzing).

  — bron: curseforge.com API (`?nocache=20261130a/b/c`, via Exa) · news.blizzard.com/en-us/article/24307310/hotfixes-november-24-2026?nocache=20261130a (via Exa) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261130c (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-november-25-2026?nocache=20261130b (via Exa) · web_search_exa op "WoW Forever Hotfixes November 2026" en "World of Warcraft Midnight hotfixes November 2026" (meerdere bronnen, o.a. Wowhead blue-tracker, bluetracker.gg, legacyofwarcraft.com, macgaming.com, gpncentral.com) · icy-veins.com (holy-paladin/fire-mage/protection-warrior/elemental-shaman/fury-warrior-pve-dps-rotation-cooldowns-abilities + de 13 gems-enchants-consumables-pagina's, `?nocache=20261130a/b/c`, via Exa) · method.gg/guides/{holy-paladin,arms-warrior,blood-death-knight,frost-death-knight,survival-hunter,restoration-druid,elemental-shaman,destruction-warlock}/playstyle-and-rotation (via Exa) · wowhead.com/guide/classes/{mage/fire,druid/restoration,warrior/fury,priest/shadow,warlock/destruction,warlock/affliction} + /spell=167105 + /spell=12294 (via `web_search_exa`) · `docs/forever/WAPENADVIES_FEITEN.md`, `Modules/PlayCards.lua`, `Locales/enUS.lua`, `data/consumables_wowhead.json`, `data/vault_stat_catalog.json` (rechtstreeks in de repo gelezen) · `git log` op `Modules/PlayCards.lua`/`Locales/enUS.lua` sinds 2026-11-23.

- [2026-12-02] ✅ **Niets dat een eigen bewering tegenspreekt — de Forever-hotfix van 1 dec is vooral bugfixes en balansgetallen zonder spelerstekst om tegen te toetsen; Midnight blijft stil sinds de Echoes-livegang; CurseForge heeft geen nieuwe open reactie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261202z` en `…zz2`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-01]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids, auteurs en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen via Exa (`news.blizzard.com/en-us/world-of-warcraft?nocache=20261202zz3`, `worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261202zz3`). Topregel blijft "Midnight: Echoes of the Worldcore is Now Live" (dezelfde livegang als [2026-12-01], vandaag alleen via het losse "is Now Live"-artikel herbevestigd); de hotfix-pagina zelf staat nog op "Hotfixes: November 24, 2026" — geen nieuwe hotfixsectie. **Positieve controle tegen cache:** de content-update-pagina toont de Echoes-notes als nieuwste item, nieuwer dan de Nov 24-hotfix eronder — geen oudere snapshot. Bevestigt onafhankelijk wat de API-wacht (commit `3321257`) en de data-wacht (commit `7690b28`) vandaag ook al vonden. De vijf bevindingen van [2026-12-01] (Omnium Folio-runes/intro-tekst, CampaignLeadIn zonder "The Return to Dornogal", de Folio-stap-7-route) staan dus nog open voor een mens — geen nieuwe meting vandaag, niets veranderd. **Niets nieuws te toetsen.**

  **Forever:** MEASURED, zelf gelezen via Exa (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-1-2026?nocache=20261202z`, volledige "December 1, 2026"-sectie: Classes, Dungeons, Enemies and NPCs, Items, Player versus Player, Professions, Races, Quests). Dezelfde hotfix die de data-wacht vandaag al vond (commit `7690b28`, hun punt 1-2 over Cooking/Engineering-reagentia); ik heb de sectie zelf gelezen en de overige zes secties (Classes, Dungeons, Enemies and NPCs, Items, PvP, Races, Quests) tegen onze bestanden getoetst — dat is mijn terrein, niet dat van de data-wacht.

  1. ✅ **Classes: elf losse class-bugfixes, geen van alle verandert een "wat druk ik"-advies.** MEASURED, elke regel gelezen. De twee die het dichtst bij onze eigen tekst komen, apart getoetst: Mage Fire's *"casting Pyroblast back-to-back caused the second Pyroblast to still benefit from your active Heating Up stacks minus 1"* raakt `Modules/ForeverHowToPlay.lua:649-668` niet — onze tekst zegt alleen "drie Heating Up-stacks? Pyroblast" en waarschuwt dat die cast nog steeds 1,5 sec duurt, niets over opeenvolgende Pyroblasts. Mage Frost's *"Fingers of Frost no longer rolls 1 time for every target struck by an AoE… now rolls 1 time per wave of Blizzard"* raakt `:676` ("Fingers of Frost lights up? Ice Lance") niet — onze regel zegt niets over de proc-kans tijdens een AoE-kanaal. De overige negen (Druid Demoralizing Roar/Feral Charge-Prowl, Priest Soulstone/Shadow Focus, Rogue Hack and Slash/Sap, Shaman Windfury Totem, Warlock succubus-crit/Wrack/Demonic Sacrifice/Bane of Havoc) zijn bugfixes op bestaand gedrag zonder getal of volgorde die wij claimen (0 treffers op de specifieke bug-termen in `Modules/ForeverBlock_*.lua`/`ForeverHowToPlay.lua`). **[RAAKT ONS NIET].**
  2. ✅ **Dungeons/Enemies and NPCs: respawn- en leash-fixes voor zes bosnamen die wél in onze data staan, maar geen van onze tips claimt iets over respawn-gedrag.** MEASURED: `Immol'thar`, `Tsu'zee`, `Rattlegore`, `Timmy the Cruel`, `Ramstein the Gorger` staan als encounter in `Modules/ForeverDungeonGuideData.lua:1386-1872` (namen+encounter-id's, zelf gelezen); de hotfix zegt alleen dat ze "no longer fail to respawn when reset" — geen van onze `FDG_*_T`/`FDG_*_D*`-tips (`Locales/enUS.lua`) maakt een bewering over spawn-kans of -timing die dat tegenspreekt. **Eén regel bevestigd, niet tegengesproken:** `FDG_STRAT_19_T` (Baron Rivendare, `Locales/enUS.lua:7420`) zegt al *"the door shuts when the fight starts"* — de hotfix *"gates and doors inside Stratholme should now properly Close and Open when Baron Rivendare enters and leave combat"* fixt precies het scenario waar dat voorheen soms niet gebeurde; onze tip wordt er dus waarder, niet onwaar. Blackmaw Hold-leashfix, City of Dalaran-hefboom, Excavation Site Wetlands, Executor Asharell, Furze, Blackthorne Cultists' Ward: **0 treffers** repo-breed (`Modules/`, `Locales/`, `docs/forever/`) op alle vier laatstgenoemde namen — positieve controle in dezelfde grep-scope geslaagd op "Magician", "Don Rodrigo", "Plated Armorfish" (zie punt 3). Jarien and Sothos (loot nu voor de groep in plaats van de opener): alleen genoemd als npc-id-paar (16101/16102) in een onderzoeksdoc (`docs/forever/DUNGEONGIDS_DATA2B_2026-11-18.md:493`), geen eigen encounter-rij, geen bewering om te raken. **[RAAKT ONS NIET].**
  3. ⚠️ **Items: drie van de vier namen die de data-wacht vandaag "0 treffers repo-breed" noemde, kloppen; de vierde (Plated Armorfish) niet — alleen de scope maakte het verschil, geen fout in hun conclusie voor spelerstekst.** MEASURED, zelf herhaald over `Modules/`+`Locales/`+`docs/forever/`: "Magician" en "Don Rodrigo"/"Don Julio" geven **0** treffers (bevestigt de data-wacht). "Touch of the Grave" geeft wél 3 treffers, maar alle drie in onderzoeksdocumenten (`docs/forever/FOREVER_ROGUE_2026-11-06.md:228`, `FOREVER_MACROS_2026-11-09_A.md:78`, `RAS_FEITEN.md:19,38`) — nergens in `Modules/` of `Locales/`, dus geen spelerstekst die de nieuwe CC/root-uitsluiting tegenspreekt; `RAS_FEITEN.md:38` noemt alleen de proc-kans (5%, 1× per 15s), niets over CC. "Plated Armorfish" geeft **2** treffers, en wél in `Modules/` (niet in docs): `Modules/ForeverReadyBoardData.lua:104,155` — `{ item = 286152, aura = 1319310, lvl = 35 }, -- Plated Armorfish: 150 armor`, de basiswaarde van de voedselbuff. De hotfix fixt een stapelbug specifiek bij Bear Form/Dire Bear Form (de Druid-vermenigvuldiger die ten onrechte ook op dit voedsel inwerkte); onze regel noemt alleen de kale 150-waarde, niets over Bear Form, dus geen bewering tegengesproken — maar de "0 treffers"-claim van vandaag was voor dit ene item niet juist voor de volle repo-scope (`Modules/` zelf, niet alleen `docs/`). Barman Shanker (bleed-flag): **0** treffers overal. **[RAAKT ONS NIET]**, met de scope-correctie hierboven zodat die niet als "gecontroleerd en in orde" blijft staan voor wie het later citeert.
  4. ✅ **Professions, Quests, Races, PvP: al door de data-wacht getoetst (Cooking/Engineering, commit `7690b28`) of zonder trackbare claim.** Quests (Tanaris "Field Sampling", Dustwallow Marsh "The Return of the King?"): **0** treffers repo-breed op beide questnamen. Races (Undead Touch of the Grave CC-uitsluiting): zie punt 3. PvP: zelfde stamina/gezondheidsformule als Classes, al door de data-wacht bewust niet geteld (geen bedrag dat wij claimen). **[RAAKT ONS NIET]** voor alle vier.

  ⚔️ **Wapenadvies:** zelfde vijf trefwoord-hits als de API-wacht vandaag al las (Sap/weapon skill, Hack and Slash) — geen van beide raakt `docs/forever/WAPENADVIES_FEITEN.md` (FWADV_ROG_5 gaat over wapensoort, niet over een BG-rez-bug). Geen wijziging aan het register.

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** de class-bugfixes die geen trefwoord in het wapenadvies-register raken (Druid, Priest, Shaman, Warlock-subklassen) zijn alleen gelezen en tegen "staat er een getal/volgorde die wij claimen" getoetst, niet stuk voor stuk tegen elk bestand in `Modules/Forever*.lua` apart gegrept; de dungeon-balansgetallen (+10% schade in 50+ dungeons, +20% buiten) zijn niet tegen enig eigen cijfer getoetst omdat geen van onze teksten een dungeon- of wereld-schadegetal claimt.

  — bron: curseforge.com API (`?nocache=20261202z/zz2`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261202zz3 (via Exa) · worldofwarcraft.blizzard.com/en-us/content-update-notes?nocache=20261202zz3 (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-1-2026?nocache=20261202z (via Exa, volledige "December 1, 2026"-sectie) · `Modules/ForeverHowToPlay.lua`, `Modules/ForeverBlock_Mage.lua`, `Modules/ForeverBlock_Warlock.lua`, `Modules/ForeverDungeonGuideData.lua`, `Modules/ForeverReadyBoardData.lua`, `Locales/enUS.lua`, `docs/forever/DUNGEONGIDS_DATA2B_2026-11-18.md`, `docs/forever/FOREVER_ROGUE_2026-11-06.md`, `docs/forever/FOREVER_MACROS_2026-11-09_A.md`, `docs/forever/RAS_FEITEN.md`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen) · commits `3321257` (API-wacht), `7690b28` (data-wacht), ter kruisverwijzing.

- [2026-12-03] ✅ **Niets dat een eigen bewering tegenspreekt — de enige nieuwe hotfix (Midnight, 2 dec) is een smalle Omnium Folio-bugfix/skip die buiten valt wat onze tekst claimt; Forever blijft stil sinds 1 dec, CurseForge heeft geen nieuwe open reactie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261203a` en `…xyz`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-02]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob: "fixed for the next update"); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids, auteurs en timestamps identiek aan gisteren. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen met cache-buster, volledige tekst (`news.blizzard.com/en-us/article/24315749/hotfixes-december-2-2026?nocache=20261203a`). Eén nieuwe hotfixsectie sinds [2026-12-02]: **"Hotfixes: December 2, 2026"** (de vorige bleef op 24 nov staan). Vier kopjes, alle vier gelezen: Classes (Parry/Dodge-fix, Death Knight Runeforge — addon/API-terrein, geen content-claim), Lorewalking "Jaina: Tides of War" (teleport-bugfix Mount Hyjal → Theramore, geen spelersfeit om te toetsen), **Omnium Folio** (zie punt 1), en World (disconnect-bugfix in Silvermoon City/Venomous Abyss-raid, geen trackbare claim). Bevestigd op `bluetracker.gg/?nocache=20261203a` (zelf gelezen): topregel is dezelfde hotfix, "2 hours ago" op het moment van lezen — geen cache-artefact, en meerdere PTR/Eclipse-draadjes van vandaag (SpeedyRogue, "Feedback: Midnight Season 3 Dungeon Testing December 3rd") bevestigen dat het systeem vandaag-activiteit niet mist.

  1. ✅ **Omnium Folio-hotfix getoetst tegen `OMNIUM_WK_OBJ_6` — geen tegenspraak, wel een randgeval dat we niet beschrijven.** De hotfix fixt een bug waarbij de Runic Archive Orb ten onrechte viel uit de Echoes-of-the-Worldcore-questlijn voor spelers die de Omnium Folio-introductiequests nog niet hadden; wie al in die bug-staat zit kan nu ofwel de Folio-introductie afmaken, ófwel een skip gebruiken via een Magister's Missive "on the balcony heading out of Silvermoon City towards the Isle of Quel'Danas." Onze tekst (`Locales/OmniumFolio.lua:38`, key `OMNIUM_WK_OBJ_6`, en alle 7 taalversies — enUS/itIT/nlNL/deDE/frFR/esES/ptBR, zelf geteld) beschrijft alleen de normale start van "The Magister's Call" via de Magister's Missive in Silvermoon City (50.9, 73.6) bij Magister Umbric/Grand Magister Rommath — géén bewering over dit specifieke bug-herstel-scenario, dus niets om tegen te spreken. MEASURED dat onze tekst het niet claimt; AFGELEID (net als de data-wacht van vandaag al meldde, commit `09c639b`) of de balkon-missive hetzelfde object op (50.9, 73.6) is of een tweede exemplaar — een coördinaat-vraag voor data-wacht/in-game, geen contentbewering die wij tegenspreken. **[RAAKT ONS NIET]** (geen bestaande claim weersproken; het skip-mechaniek zelf beschrijven we nergens, maar dat is een smal bug-herstelpad voor een specifieke bug-staat, geen kernroute die spelers normaal nemen).
  2. 📌 **De vijf open punten van [2026-12-01]** (Omnium Folio-runes/intro-tekst zonder `_1217`-versie, `CampaignLeadIn.lua` zonder "The Return to Dornogal", Folio-stap-7-route onvolledig) **staan nog open voor een mens; geen nieuwe meting vandaag, niets veranderd** — de hotfix van vandaag raakt geen van die drie bestanden.

  **Forever:** MEASURED, zelf gelezen via `bluetracker.gg/?nocache=20261203a`: nieuwste Forever-regel blijft **"WoW: Forever Hotfixes - December 1, 2026, 1 day ago"** — dezelfde hotfix die op [2026-12-02] al volledig tegen onze Forever-bestanden getoetst is (Classes, Dungeons/Enemies and NPCs, Items, Professions, Races, Quests, PvP). Geen nieuwe Forever-hotfixpost. **Niets nieuws te toetsen.**

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix sinds 1 dec (al getoetst op [2026-12-02]), dus niets nieuws om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen. Geen wijziging aan het register.

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** verder dan de ene nieuwe Midnight-hotfixsectie (vier kopjes, alle vier gelezen) en de CurseForge-comments is vandaag geen ander nieuw artikel verschenen om een volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie op door te lezen. De open punten van 1 dec zijn alleen herbevestigd als "nog open, niet geraakt door vandaag's hotfix", niet opnieuw zelf regel voor regel tegen de code getoetst.

  — bron: news.blizzard.com/en-us/article/24315749/hotfixes-december-2-2026?nocache=20261203a (via Exa, volledige tekst) · bluetracker.gg/?nocache=20261203a (via Exa) · curseforge.com API (`?nocache=20261203a/xyz`, via Exa) · `Locales/OmniumFolio.lua`, `Modules/OmniumFolioData.lua` (rechtstreeks in de repo gelezen) · commit `09c639b` (data-wachter van vandaag, ter kruisverwijzing).


- [2026-12-04] ✅ **Niets dat een eigen bewering tegenspreekt — geen nieuwe Midnight-hotfix sinds 2 dec, geen nieuwe open CurseForge-reactie; de enige echt nieuwe content is de Forever-hotfix van 3 dec, en die is al getoetst (geen tegenspraak).**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261204cw1` en `…cw2`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-03]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob: "fixed for the next update"); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids, auteurs en timestamps identiek aan gisteren, geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen met cache-buster (`news.blizzard.com/en-us/article/24315749/hotfixes-december-2-2026?nocache=20261204cw1`, volledige tekst): geen nieuwe hotfixsectie sinds [2026-12-03] — "Hotfixes: December 2, 2026" blijft de nieuwste, letterlijk dezelfde vier kopjes (Classes, Lorewalking, Omnium Folio, World) als gisteren al gelezen en getoetst. Bevestigd op `bluetracker.gg/?nocache=20261204cw1` (zelf gelezen): topregel blijft "WoW: Forever Hotfixes - December 3, 2026" (4 uur geleden) en de Midnight-regel "Hotfixes: December 2, 2026" staat op "1 dag geleden" — geen gemiste activiteit van vandaag, want de Eclipse-PTR-draden van de afgelopen uren (Linxy's boss-feedbackthreads, PvP Journey, Tier Set Design) staan er wél tussen. Geen van de vier Dec-2-kopjes gaat over Delves, beroepen, quests, dungeons/raids of items — niets nieuws om tegen onze code te toetsen; de Omnium Folio-randcase van het Dec-2-hotfix zelf is al op [2026-12-03] punt 1 getoetst (geen tegenspraak) en vandaag niet opnieuw gewijzigd.

  📌 **De vijf open punten van [2026-12-01]** (Omnium Folio-runes/intro-tekst zonder `_1217`-versie, `CampaignLeadIn.lua` zonder "The Return to Dornogal", Folio-stap-7-route onvolledig) **staan nog open voor een mens; geen nieuwe meting vandaag, niets veranderd** — geen hotfix van vandaag of gisteren raakt die bestanden.

  **Forever:** MEASURED, zelf gecontroleerd tegen de code (niet opnieuw gefetcht — de blue-post/data-watch van vandaag, commit `a0b151e`, las "WoW: Forever Hotfixes - December 3, 2026" al volledig en woord-voor-woord met cache-buster, en ik heb die twee content-relevante feiten zelf tegen onze bestanden gelegd in plaats van de bewering over te nemen):
  1. ✅ **Tribute-buffs (Dire Maul North) overleven de dood niet meer — geen tegenspraak.** GEMETEN, `Locales/enUS.lua:6587` (`FWIW_TRIBUTE_B`): onze tekst zegt "Each guard you spared gives a buff for 2 hours ... These buffs do not work in a raid" — niets over sterven, dus niets om tegen te spreken. **[RAAKT ONS NIET]**
  2. ✅ **Baron Rivendare (Service Gate) opent zelf de buitenpoort bij dood of reset — geen tegenspraak.** GEMETEN, `Locales/enUS.lua:7513-7516` (`FDG_STRAT_19_D1` t/m `_T`): onze tip kent hem als eindboss met de 45-minutentimer, zijn aura, zijn skeletten-heal en "Buff up first (the door shuts when the fight starts)" — niets over een poort die weer opengaat na zijn dood of een reset, dus geen bestaande regel die tegengesproken wordt. **[RAAKT ONS NIET]** (nieuw detail voor diezelfde tip, geen fout erin).
  3. 📌 De overige punten uit dezelfde hotfix (Paladin Retribution/Rogue-talenten/Warlock Demonic Aegis/Stormwind Crier/Discombobulator Ray/Fishing Extravaganza/"A Crumpled-Up Note") zijn al op [2026-12-04 blue-post/data-watch] met 0-treffers + positieve controle getoetst; ik heb dat niet opnieuw gedaan.

  Geen nieuwe Forever-hotfix sinds 3 dec (bevestigd via dezelfde bluetracker-lijst hierboven, "4 uur geleden" is de nieuwste Forever-regel).

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** verder dan het ene Midnight-hotfixartikel (vier kopjes, alle vier al bekend), de CurseForge-comments en de twee Forever-feiten hierboven is vandaag geen ander nieuw artikel verschenen om een volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie op door te lezen. De Eclipse-PTR-activiteit van vandaag (boss-feedbackthreads, PvP Journey, Tier Set Design, 12.2.0-build 71269) is PTR-terrein — dat dekken `docs/PTR_12.1_WATCH.md` en de API-wacht vandaag al, hier bewust niet herhaald.

  — bron: news.blizzard.com/en-us/article/24315749/hotfixes-december-2-2026?nocache=20261204cw1 (via Exa, volledige tekst) · bluetracker.gg/?nocache=20261204cw1 (via Exa) · curseforge.com API (`?nocache=20261204cw1/cw2`, via Exa) · `Locales/enUS.lua` (rechtstreeks in de repo gelezen) · commits `a0b151e` (blue-post/data-wachter van vandaag), `a97c784` (PTR-watch van vandaag), `53ce039` (API-wachter van vandaag), ter kruisverwijzing.

- [2026-12-05] 🔴 **De Forever-hotfix van 4 dec maakt drie bestaande teksten verkeerd of onvolledig (Lone Wolf, Elder Bloodmane's Purge, Strider Kick); Midnight zelf en CurseForge leveren niets nieuws.** Alle drie zijn vandaag door de blue-post/data-wachter (commit `382a331`) en de API-wachter (commit `89bc1c6`) al uit de officiële tekst gehaald en expliciet aan deze wacht doorgegeven — ik heb de drie bronnen zelf herlezen (niet overgenomen) en ze zelf tegen onze bestanden gelegd.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261205a/b/c`, drie fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-04]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob: "fixed for the next update"); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133` — alle ids, auteurs en timestamps identiek aan gisteren, geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen met cache-buster, volledige tekst (`news.blizzard.com/en-us/article/24315749/hotfixes-december-4-2026?nocache=20261205cw`, dezelfde lopende hotfix-URL als eerder, nu doorgeschoven naar "December 4, 2026"). Eén nieuwe sectie sinds [2026-12-04]: Housing (Winter Veil Pine Tree-decor), Omnium Folio (Runes konden een out-of-combat creature targeten als het hoofddoel immuun werd), Quests (Turalyon-zichtbaarheidsbug tijdens "The Coreway Advance"; onderbroken scènes bij Tyr/Brinthe op "Access Granted"/"Family Road Trip"), Reputation (resets bij oudere content, geen naam), User Interface (verlies van macro's/UI/keybinds), Classes (Parry/Dodge, Death Knight Runeforge — API-terrein), Lorewalking (Jaina-teleportbug) en World (disconnect-fix). Geen van deze noemt een quest-ID, NPC-ID, item, currency, Renown-drempel, cap of achievement die wij claimen — de Omnium Folio-regel is letterlijk dezelfde skip-tekst (Magister's Missive-balkon) die al op [2026-12-03] punt 1 getoetst is (geen tegenspraak, alleen herhaald onder een nieuwe datum). **Niets nieuws te toetsen.** **Positieve controle tegen cache:** `bluetracker.gg/?nocache=20261205cw2` (zelf gelezen) toont dezelfde "Hotfixes: December 4, 2026" als nieuwste Midnight-regel, "2 hours ago", náást PTR-activiteit van 6-11 uur geleden (Eclipse Raid Testing Schedule, Dungeon Testing-feedback) — het systeem mist dus geen activiteit van vandaag.

  📌 **De vijf open punten van [2026-12-01]** (Omnium Folio-runes/intro-tekst zonder `_1217`-versie, `CampaignLeadIn.lua` zonder "The Return to Dornogal", Folio-stap-7-route onvolledig) **staan nog open voor een mens; geen nieuwe meting vandaag, niets veranderd.**

  **Forever (WoW: Forever Hotfixes - December 4, 2026):** MEASURED, zelf gelezen met cache-buster, volledige tekst (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-4-2026?nocache=20261205cw`) en Kaivax' *"Class Tuning Incoming – December 4, 7"* (`us.forums.blizzard.com/en/wow/t/class-tuning-incoming-–-december-4-7/2438971?nocache=20261205cw`) — de Hunter-tuning in beide teksten is woord-voor-woord gelijk, en staat ook onder de officiële "December 4, 2026"-kop van de hotfix-pagina zelf, dus dit is al live, geen aankondiging voor maandag 7 dec (dat geldt wel voor de Druid/Paladin/Priest/Rogue/Shaman-regels verderop in Kaivax' post, die ik bewust niet meegeteld heb).

  1. 🔴 **Lone Wolf is 20% → 15% geworden — onze eigen tekst zegt nog 20%, in twee bestanden.** MEASURED, officiële tekst: *"Lone Wolf now increases damage done while the Hunter has no pet by 15% (was 20%)."* `Modules/ForeverHowToPlay.lua:871` zegt zelf nog *"Lone Wolf (a talent, 20 at the earliest) gives 20% more damage while you have no pet"*, en de (handmatige) vertaling `Locales/ForeverHowToPlay_nlNL.lua:845` zegt *"geeft 20% meer schade zolang je geen pet hebt"* — beide nu een verkeerd getal. Geen ander bestand noemt dit percentage (`grep -rn "Lone Wolf"` repo-breed geeft alleen deze twee regels plus een talentnaam-vermelding zonder cijfer op `:885`/`ForeverHowToPlay_nlNL.lua:859`, en drie onderzoeksdocumenten in `docs/forever/` die niet uitgeleverde spelerstekst zijn). **[RAAKT ONS]** — niet zelf aangepast, voor Rob/Cisca.
  2. 🔴 **Elder Bloodmane's Purge haalt geen spelerbuffs meer weg — onze tip in Blackmaw Hold waarschuwt daar nog expliciet voor.** MEASURED, officiële tekst: *"Dungeons → Blackmaw Hold → Elder Bloodmane's Purge spell can no longer remove player buffs."* `Locales/enUS.lua:7348` (`FDG_BMAW_5_D3`, boss "Elder Shaman Bloodmane", `npc = 247209, encounter = 3327` in `Modules/ForeverDungeonGuideData.lua:1557`) zegt *"Strips a helpful spell off a player."* — precies het mechaniek dat de hotfix vandaag heeft weggehaald. De bron-comment bij die rij noemt het effect al als AFGELEID uit twee gidsen ("WT noemt alleen de spellnaam, het effect is AFGELEID"); de hotfix bevestigt nu voor het eerst zelf dat "Purge" tot vandaag inderdaad buffs weghaalde, en sinds vandaag niet meer. **[RAAKT ONS]** — niet zelf aangepast, voor Rob/Cisca (de 7 overige taalversies van deze key zijn niet apart nagelopen, maar volgen dezelfde Engelse bron).
  3. ⚠️ **Strider Kick deelt sinds vandaag een cooldown met Aimed Shot en Multi-Shot — onze Survival-rotatie noemt dat niet (API-wachters eigen handoff, hier zelf gecontroleerd).** MEASURED, officiële tekst: *"Strider Kick now shares a cooldown with Aimed Shot and Multi-Shot. The tooltip for these will be updated in a future hotfix."* `Modules/ForeverHowToPlay.lua:902` (Survival-band, stap 5) zegt *"Strider Kick (from 30) every time it is ready"* zonder enige cooldown-waarschuwing; `:885` (Marksmanship-band) noemt een gedeelde cooldown alleen tussen Aimed Shot en Multi-Shot zelf. Geen directe leugen (de stap klopt nog als je puur Survival speelt en nooit Aimed Shot/Multi-Shot aanraakt), maar wie tussen rollen wisselt kan nu een cooldown-lock tegenkomen die onze tekst niet voorspelt. Het wapenadvies-register zelf is niet geraakt (`FWADV_HUN_8` gaat over level/wapensoort, bevestigd door de API-wachter). **[RAAKT ONS]**, randgeval — niet zelf aangepast, voor Rob/Cisca.
  4. ✅ **Reginald Windsor nu immuun voor Sap tijdens "The Great Masquerade" (quest 6403) — geen bestaande bewering om tegen te spreken, wel een gat.** MEASURED, officiële tekst: *"Reginald Windsor is now immune to Sap and other similar effects during the quest 'The Great Masquerade.'"* `Modules/ForeverDungeonQuestsData.lua:525` kent deze quest al (`q = 6403, npc = 12580, m = 1453, x = 73.61, y = 91.04`) en regel 843 kent npc 12580 als "Reginald Windsor" — maar dit is alleen een coördinaten-rij voor de questketen, geen `does`/`tip`-mechaniekveld; 0 treffers repo-breed op "Great Masquerade", "6403" (als quest-ID) of "Reginald Windsor" buiten die twee rijen en een researchdocument. Onze code zwijgt dus over Sap bij deze quest — maar zegt nergens het tegenovergestelde, dus geen tegenspraak. **[RAAKT ONS NIET]** (geen weersproken bewering; of een mechaniek-tip hier wenselijk is, is aan Rob).

  ⚔️ **Wapenadvies:** zelfde Strider Kick-trefwoord als punt 3 hierboven; de API-wachter heeft dit vandaag al tegen `docs/forever/WAPENADVIES_FEITEN.md` getoetst (`FWADV_HUN_8`, niet geraakt) — niet opnieuw gedaan. Geen wijziging aan het register.

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** verder dan de twee hoofd-hotfixartikelen (elk volledig gelezen), Kaivax' class-tuning-post en de CurseForge-comments is vandaag geen ander nieuw artikel verschenen om een volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie op door te lezen. De 7 niet-Engelse taalversies van `FDG_BMAW_5_D3` (punt 2) zijn niet apart nagelopen. De aangekondigde tweede Forever-tuningronde (Druid, Paladin, Priest, Rogue, Shaman, maandag 7 dec) is nog niet live en dus niet getoetst — dat komt terug zodra hij verschijnt. De Eclipse-PTR-activiteit van vandaag (Raid Testing Schedule, Dungeon Testing-feedback, 12.2.0-build 71269) is PTR-terrein — dat dekken `docs/PTR_12.1_WATCH.md` en de API-wacht vandaag al, hier bewust niet herhaald.

  — bron: news.blizzard.com/en-us/article/24315749/hotfixes-december-4-2026?nocache=20261205cw (via Exa, volledige tekst) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-4-2026?nocache=20261205cw (via Exa, volledige tekst) · us.forums.blizzard.com/en/wow/t/class-tuning-incoming-–-december-4-7/2438971?nocache=20261205cw (via Exa) · bluetracker.gg/?nocache=20261205cw2 (via Exa) · curseforge.com API (`?nocache=20261205a/b/c`, via Exa) · `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua`, `Modules/ForeverDungeonGuideData.lua`, `Locales/enUS.lua`, `Modules/ForeverDungeonQuestsData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen) · commits `382a331` (blue-post/data-wachter van vandaag), `89bc1c6` (API-wachter van vandaag), ter kruisverwijzing.

- [2026-12-06] ✅ **Niets nieuws bij Midnight of Forever sinds [2026-12-05]; de drie Forever-vondsten van gisteren (Lone Wolf, Elder Bloodmane's Purge, Strider Kick) staan intussen al gerepareerd in de code; CurseForge heeft geen nieuwe open reactie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261206a/b`, twee fetches met andere `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-05]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133`, laatste bericht is gadrinonturalyon die bedankt, geen nieuwe vraag. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen met cache-buster (`news.blizzard.com/...?nocache=20261206`): nog steeds "Hotfixes: December 4, 2026" als nieuwste — letterlijk dezelfde pagina die op [2026-12-05] al volledig gelezen en getoetst is. **Niets nieuws te toetsen.** **Positieve controle tegen cache:** `bluetracker.gg/?nocache=20261206a` (zelf gelezen) toont de Dec 4-hotfixpost als "1 day ago", maar óók "Subscription Purchase Issue - 5 December" en "World of Warcraft: Forever Raids Go Live December 9" als nieuwere/jongere regels ("1 day ago" resp. "2 days ago", consistent met vandaag 6 dec) — het systeem toont dus geen verouderde snapshot, er is simpelweg geen nieuwe hotfix sinds 4 dec.

  📌 **De vijf open punten van [2026-12-01]** staan nog open voor een mens; geen nieuwe meting vandaag, niets veranderd.

  **Forever (WoW: Forever Hotfixes - December 4, 2026):** MEASURED, zelf herlezen met cache-buster (`news.blizzard.com/.../wow-forever-hotfixes-december-4-2026?nocache=20261206c`) — letterlijk dezelfde tekst als op [2026-12-05]. **Opvolging van de drie vondsten van gisteren:** alle drie staan al gerepareerd in de code, ná gisteren se entry (commit `1be9a22`, 2026-12-05 08:15, "Forever: 3 texts fixed after the Dec 4 hotfix; test list ticked"): `Modules/ForeverHowToPlay.lua:871` zegt nu zelf *"gives 15% more damage while you have no pet"* (was 20%), `:902` zegt nu *"it shares a cooldown with Aimed Shot and Multi-Shot"*, en de Elder Bloodmane-regel in `Locales/enUS.lua` noemt buffs-weghalen niet meer (bevestigd via de bron-comment op `Modules/ForeverDungeonGuideData.lua:1561`, die het zelf dateert als "WEG op 5 dec 2026"). MEASURED, geen tegenspraak meer. **[RAAKT ONS NIET]** (al gesloten).

  Ook herlezen: Kaivax' *"Class Tuning Incoming – December 4, 7"* (`us.forums.blizzard.com/.../class-tuning-incoming-–-december-4-7/2438971?nocache=20261206d`) — de Druid/Paladin/Priest/Rogue/Shaman-regels staan er zelf al bij (de post is één geheel, gedateerd 4 dec), maar gaan volgens de tekst zelf pas *"live … on Monday, December 7"*. Vandaag is zondag 6 dec: nog niet live, dus bewust niet getoetst — net als op [2026-12-05]. Twee trefwoorden uit `docs/forever/WAPENADVIES_FEITEN.md` staan er al in voor morgen (Paladin: "Seal of Fury", "Holy Shield"), maar die gelden nog niet. **Komt terug zodra de ronde van maandag live is.**

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix vandaag (zelfde 4 dec-tekst als gisteren); "Strider Kick" is het enige trefwoord erin en is al op [2026-12-05] getoetst (`FWADV_HUN_8`, niet geraakt). Niet opnieuw gedaan. Geen wijziging aan het register.

  Vandaag is geen maandag: geen kaarten- of consumables-check (opzettelijk weggelaten, niet vergeten).

  **Niet gecontroleerd:** verder dan de twee hoofd-hotfixartikelen, Kaivax' class-tuning-post en de CurseForge-comments is vandaag geen nieuw artikel verschenen om een volledige Delves/Professions/Quests/Dungeons&Raids/Items-sectie op door te lezen. De aangekondigde tweede Forever-tuningronde (maandag 7 dec) is nog niet live en dus niet inhoudelijk getoetst tegen het wapenadvies-register of de rotatieteksten — dat gebeurt zodra hij verschijnt. De Eclipse-PTR-activiteit (Raid Testing Schedule e.d.) is PTR-terrein, bewust niet hier herhaald.

  — bron: news.blizzard.com/en-us/world-of-warcraft?nocache=20261206 (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-4-2026?nocache=20261206c (via Exa, volledige tekst) · us.forums.blizzard.com/en/wow/t/class-tuning-incoming-–-december-4-7/2438971?nocache=20261206d (via Exa) · bluetracker.gg/?nocache=20261206a (via Exa) · curseforge.com API (`?nocache=20261206a/b`, via Exa) · `Modules/ForeverHowToPlay.lua`, `Modules/ForeverDungeonGuideData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen) · commit `1be9a22` (ter kruisverwijzing).

- [2026-12-07] 🃏 **Vandaag maandag: Icy Veins én Method.gg braken na vier weken stilstand hun datumbevriezing (nieuwste stempel nu 30 nov resp. 2/5 dec, voor patch 12.1.7) — maar de inhoud van alle 13 steekproefkaarten blijft kloppen; verder niets nieuws bij Midnight, Forever of CurseForge. De aangekondigde Forever-tuningronde voor maandag 7 dec staat er nog niet.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261207a/xyz/secondcheck`, drie fetches met verschillende `nocache`-waarde, inhoudelijk identiek, `pagination.totalCount: 8`). **Geen open reacties (3 draadjes, identiek aan [2026-12-06]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy/Rob); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's coffer-key-shards/3D-boss-model-verzoek `8090710` → keten tot `8095337`/`8092133`. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight (retail 12.1.7):** MEASURED, zelf gelezen met cache-buster (`news.blizzard.com/en-us/world-of-warcraft?nocache=20261207a`): nieuwste hotfix blijft **"Hotfixes: December 4, 2026"** — letterlijk dezelfde pagina als op [2026-12-05]/[2026-12-06] al volledig gelezen en getoetst (Classes/Lorewalking/Omnium Folio/World, geen van de vier content-claims die wij maken). **Niets nieuws te toetsen.** 📌 De vijf open punten van [2026-12-01] staan nog open voor een mens; geen nieuwe meting vandaag.

  **Forever (WoW: Forever Hotfixes - December 4, 2026):** MEASURED, zelf herlezen met cache-buster (`news.blizzard.com/.../wow-forever-hotfixes-december-4-2026?nocache=20261207b`) — letterlijk dezelfde tekst als op [2026-12-05]/[2026-12-06]. **De aangekondigde tuningronde voor Druid/Paladin/Priest/Rogue/Shaman (Kaivax: "today and Monday, December 7") staat nog NIET in de officiële hotfixlijst.** Drie onafhankelijke trackers (`wowforevercompass.com`, `theforeverguides.com`, `wowforeverinfo.com`, alle via `web_search_exa`, zelf gelezen) bevestigen dit onafhankelijk van elkaar: "only the Hunter changes are confirmed live"; de vijf andere classes staan nog als "announced, not confirmed live" (gecontroleerd 6-7 dec AEDT = laat op 6 dec/vroeg op 7 dec onze tijd). **Positieve controle tegen cache:** `bluetracker.gg/?nocache=20261207d` (zelf gelezen) toont nog steeds "2 days ago" als nieuwste voor de Dec 4-hotfix — klopt met vandaag (7 dec, Dec 4-post is van 5 dec = 2 dagen terug), dus geen verstikte cache, gewoon nog geen nieuwe post. Dit is vroeg op maandag UTC (05:01); Blizzard rolt deze hotfixes doorgaans op US-tijd uit, dus een latere run vandaag of morgen kan de ronde wél live vinden. **Niets nieuws te toetsen; de tuningtekst zelf (Druid/Paladin/Priest/Rogue/Shaman-cijfers) is al op [2026-12-05]/[2026-12-06] gelezen en bewust niet getoetst omdat hij nog niet gold — dat blijft zo.**

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix vandaag (zelfde 4 dec-tekst); de Monday-tuningronde (met de aangekondigde Paladin-trefwoorden "Seal of Fury"/"Holy Shield") staat nog niet live, dus nog niets om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen. Geen wijziging aan het register.

  🃏 **Kaarten:** Alle 40 `source`-regels in `Modules/PlayCards.lua` gelezen. **Grote verandering in de bronnen zelf:** na vier maandagen (9/16/23/30 nov) waarin Icy Veins site-breed op "Oct 12, 2026 – 4:30 PM" bevroren stond, tonen alle 13 vandaag gecontroleerde Icy Veins-pagina's nu **"Last Updated: Nov 30, 2026 - 4:30 PM (6d ago)"** (Fire Mage, Holy Paladin, Protection Warrior, Elemental Shaman, Fury Warrior, Arms Warrior, Blood DK, Frost DK, Survival Hunter, Shadow Priest, Affliction Warlock, Destruction Warlock, Restoration Druid — alle 13, MEASURED, zelf gelezen met cache-buster `?nocache=20261207a/b`). Elke pagina zegt zelf *"All our content is updated for World of Warcraft Patch 12.1.7"* — dit leest als een site-brede herstempeling voor de patch die op 1 dec live ging, niet per se een inhoudelijke rotatiewijziging. **Method.gg is gestaffeld bijgewerkt:** Holy Paladin/Arms Warrior/Blood DK/Frost DK/Fury Warrior/Elemental Shaman/Shadow Priest nu "2nd Dec, 2026"; Survival Hunter/Restoration Druid/Destruction Warlock/Affliction Warlock/Protection Warrior nu "5th Dec, 2026" — allemaal MEASURED, zelf gelezen, allemaal nieuwer dan onze geregistreerde brondata (oudste Oct-datums). Fire Mage Method is "3rd Dec". **Wowhead bleef dit keer ongewijzigd** (Fire Mage, Fury Warrior, Shadow Priest, Destruction Warlock, Affliction Warlock nog steeds "2026/10/13", MEASURED via `web_search_exa`) — geen nieuwe check nodig op die kant.

  **Inhoudelijk vergeleken, alle 13 (de volledige rotatietekst gelezen, niet alleen de datumstempel):** Fire Mage (Method 3 dec: "Fireball should be followed up with Pyroblast... Fireball > Pyroblast (with Hot Streak! proc)" — woord-voor-woord onze W1; "Try to line up Meteor with Combustion" — onze S1/HERO) — geen tegenspraak. Arms Warrior (Icy Veins 30 nov volledige prioriteitslijst: Mortal Strike eerst, Execute met 2 Sudden Death-stacks hoog, Overpower met Opportunist, Slam onderaan) — geen tegenspraak met onze S1-S4. Fury Warrior (Method 2 dec: "Rampage (if not Enraged or 100+ Rage)" — woord-voor-woord onze S2) — geen tegenspraak. Protection Warrior (Method 5 dec: Shield Block dan Ignore Pain als eerste twee prioriteiten, exact onze S1/S2-volgorde) — geen tegenspraak. Frost DK (Icy Veins 30 nov: "Obliterate if Killing Machine proc... Howling Blast if Rime proc... Empower Rune Weapon to generate a charge of Killing Machine" — dekt onze S2/S3 vrijwel woordelijk) — geen tegenspraak, sterke match. Survival Hunter (Icy Veins 30 nov: "Cast Raptor Strike. Every 2nd Raptor is a Swipe." — letterlijk onze S4) — geen tegenspraak, sterke match. Shadow Priest (Icy Veins 30 nov TL;DR: "sync Voidform + Power Infusion for burst windows" — letterlijk onze S2) — geen tegenspraak, sterke match. Affliction Warlock, Destruction Warlock, Blood DK, Restoration Druid, Elemental Shaman: prioriteitslijsten/openers gelezen (Icy Veins 30 nov + Method 2/5 dec), geen van alle spreekt onze stappen tegen; Restoration Druid zelfs woordelijk ("Keep Lifebloom on yourself... Efflorescence will follow the target of our Lifebloom" via Lifetreading, en "Swiftmend on cooldown on yourself, and follow it with Rejuvenation" — dekt onze S1/S2 bijna exact). **Alle 13: guide updated, card still right.**

  📌 **Bijvangst — de bekende Holy Paladin-ambiguïteit (sinds minstens [2026-11-23]) ziet er dit keer anders uit, niet opnieuw bevestigd als onopgelost.** De herschreven Icy Veins-pagina (30 nov) heeft nu twee losse FAQ's: *"Eternal Flame or Light of Dawn?"* → "Eternal Flame will always be your best choice" en *"Word of Glory or Light of Dawn?"* → "Word of Glory will always be your best choice", met de hoofdtekst erboven die ze expliciet koppelt aan de hero-talent ("Word of Glory (Eternal Flame when Herald of the Sun)") — dat is precies hoe onze kaart het al beschrijft (HERO1: "Word of Glory wordt Eternal Flame onder Herald of the Sun"), niet meer de eerdere lezing van "allebei gelijkwaardig". MEASURED voor de Icy Veins-tekst; AFGELEID dat dit de oude tegenspraak oplost — Method's exacte priority-regel voor de spender is dit keer niet opnieuw gelezen (de fetch stopte eerder in de pagina), dus geen volledige side-by-side. **Niet als opgelost geboekt, wel een duidelijk ander signaal dan de vorige vijf maandagen; waard om volgende maandag met Method ernaast opnieuw te lezen.**

  **Vandaag gecontroleerd (13 specs, volledige rotatietekst van minstens één gids):** 63, 65, 71, 72, 73, 105, 250, 251, 255, 258, 262, 265, 267. **Vandaag niet opnieuw gecontroleerd (27 specs)** — alleen de aanname dat de site-brede herstempeling voor alle Icy Veins/Method-pagina's gold (aangetoond voor 13 van de 40), niet zelf stuk voor stuk herlezen: 62, 64, 66, 70, 102, 103, 104, 252, 253, 254, 256, 257, 259, 260, 261, 263, 264, 266, 268, 269, 270, 577, 581, 1467, 1468, 1473, 1480. Geen 12.x class-hotfix deze week (retail) die HOE een spec gespeeld wordt verandert — enige Classes-regel in de Dec 4-hotfix (Parry/Dodge, Death Knight Runeforge) is al als API-wachter-terrein bevonden.

  🧪 **Consumables:** `python tools/check_consumables.py` faalde opnieuw op alle 39 specs — elke regel `<urlopen error Tunnel connection failed: 403 Forbidden (agent proxy: no rule or network setting allows this host)>` (MEASURED, volledige output gezien, 0 van 39 geslaagd). Uitgeweken naar Exa `web_fetch_exa`, 13 Icy Veins gems-enchants-consumables-pagina's gelezen met cache-buster (`?nocache=20261207e`): de drie bekende afwijkingen (Unholy DK, Protection Paladin, Outlaw Rogue) plus de vier mana-potion-specs (Holy Paladin, Preservation Evoker, Mistweaver Monk, Restoration Druid) plus een steekproef van 6 overige klassen (Blood DK, Vengeance DH, Balance Druid, Beast Mastery Hunter, Arcane Mage, Arms Warrior) — alle 13 ook "Last Updated: Nov 30, 2026 (6d ago)", zelfde herstempeling als de rotatiepagina's.

  **Bekende afwijkingen (12 okt met 3 bronnen nagekeken): 3, ongewijzigd.** Unholy DK (Icy Veins vandaag letterlijk: "Use Flask of the Shattered Sun as your go-to choice... either Shattered Sun or Magisters depending on stats", wij: Flask of the Magisters als best, Shattered Sun als alternate — zelfde afwijking, nu met meer nuance maar geen andere conclusie); Protection Paladin (Icy Veins vandaag: "Flask of the Shattered Sun as a general-use flask in all content", wij: Flask of the Blood Knights — ongewijzigd; **combat potion klopt wél**: Icy Veins "Light's Potential should be your combat potion of choice" = onze `best`-pick, exacte match); Outlaw Rogue (bekende combat-potion-afwijking dit keer niet herlezen — de Exa-fetch stopte bij de flask-sectie, vóór "### Potions"; **niet gecontroleerd**, niet als "ongewijzigd" geboekt om geen aanname te doen). **Nieuwe bijvangst, geen harde afwijking:** Blood DK's Icy Veins-pagina splitst nu voor het eerst expliciet per hero-talent — "San'layn: Shattered Sun or **Blood Knights** depending on stats" (dekt onze `best`-pick, Flask of the Blood Knights) tegenover "Deathbringer: Shattered Sun or Thalassian Resistance" (noemt Blood Knights daar niet, maar onze kaart maakt zelf geen hero-talent-onderscheid voor de flask) — de pagina zegt er zelf bij "you should sim yourself... margin of error", dus een sim-call, geen harde tegenspraak met onze huidige enkele `best`-pick. MEASURED. "Concentrated Silvermoon Health Potion" die Icy Veins op meerdere pagina's "NEW in 12.1!" noemt, staat al als onze `healingPotion.best` in `data/consumables_wowhead.json` (Blood DK, Protection Paladin, Outlaw Rogue, Restoration Druid gecontroleerd) — geen nieuwe vondst, al verwerkt. Mana potions voor de vier specs: Restoration Druid's pagina herhaalt zelf "Mana potions are very weak currently" zonder eigen aanrader — consistent met de al bekende aanname dat dit stuk INFERRED blijft. Geen hotfix van de afgelopen week gevonden die een consumable toevoegt of verandert.

  **Niet gecontroleerd (consumables):** de overige 27 specs (alleen impliciet via de steekproef, niet elk individueel gefetcht); Outlaw Rogue's combat-potionsectie (zie hierboven); feest/persoonlijk-eten-secties bewust niet vergeleken (ruis).

  **[RAAKT ONS NIET]** voor alle onderdelen vandaag. Geen actiepunt dat ík oppak buiten: (a) de drie bekende, al openstaande flask/potion-afwijkingen (Rob/Cisca), (b) de vijf open Omnium Folio/CampaignLeadIn-punten van [2026-12-01] (nog steeds voor een mens), en (c) de Forever-tuningronde die nog moet verschijnen — die laatste kan al vandaag of morgen alsnog iets opleveren en verdient een extra blik zodra hij live staat, niet pas volgende maandag.

  — bron: curseforge.com API (`?nocache=20261207a/xyz/secondcheck`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261207a (via Exa) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-4-2026?nocache=20261207b (via Exa, volledige tekst) · us.forums.blizzard.com/en/wow/t/class-tuning-incoming-–-december-4-7/2438971?nocache=20261207c (via Exa) · bluetracker.gg/?nocache=20261207d (via Exa) · wowforevercompass.com, theforeverguides.com, wowforeverinfo.com, realmfirst.net, wowcampfire.com (via `web_search_exa`) · icy-veins.com (13 rotatiepagina's + 13 gems-enchants-consumables-pagina's, `?nocache=20261207a/b/e`, via Exa) · method.gg (13 playstyle-and-rotation-pagina's, `?nocache=20261207a/b`, via Exa) · wowhead.com class-guides (`web_search_exa`) · `Modules/PlayCards.lua`, `Locales/enUS.lua`, `data/consumables_wowhead.json`, `data/vault_stat_catalog.json` (rechtstreeks in de repo gelezen) · `python tools/check_consumables.py` (lokaal gedraaid, volledige output gezien).

- [2026-12-08] ✅ **Beide nieuwe Dec 7-hotfixes (Midnight en Forever) leveren alleen nieuwe FEITEN op, geen tegenspraak met een bestaande tekst; geen open CurseForge-reactie. Vandaag is dinsdag, dus geen wekelijkse kaarten-/consumables-sectie (die liep al op [2026-12-07], een maandag).**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261208cf1`). **Geen open reacties (3 draadjes, `pagination.totalCount: 8`, identiek aan [2026-12-07]):** esES/esMX-locale-fix `8509224` → reply `8510682`; MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's verzoek `8090710` → keten tot `8095337`/`8092133`. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight — "Hotfixes: December 7, 2026":** MEASURED, zelf volledig gelezen met cache-buster (`news.blizzard.com/en-us/article/24315749/hotfixes-december-7-2026?nocache=20261208z1`, via Exa). **Positieve controle tegen cache:** `bluetracker.gg/wow/?nocache=20261208check2` (zelf gelezen) toont dit artikel + de Forever-tegenhanger als "2"/"3 hours ago", vlak na de al-door-de-API-wachter gemelde keybinding/Edit-Mode-restauratieaankondiging van vandaag (1 uur geleden) — het systeem mist dus geen activiteit van vandaag, dit zijn echte nieuwe metingen.
  1. ⚠️ **Omnium Folio — Rune of Unleashed Fire triggerde niet op doelen die al Rune of Lingering hadden, en miste procs door een eigen RPPM-telfout; allebei gerepareerd.** MEASURED, officiële tekst: *"Fixed an issue that prevented Rune of Unleashed Fire from triggering on targets already affected by Rune of Lingering."* + *"...procs that failed due to invalid targets could interfere with Rune of Unleashed Fire's intended Real Procs Per Minute (RPPM), resulting in fewer procs than expected."* Onze tip voor de delve-kist in de Flooded Chamber (`Locales/enUS.lua:1577` `DELVE_CHEST_FLOODED_HINT`, `:1579` `_INSIDE`, `:1581` `_ALL_SKIPPED_FLOODED` — alle drie MEASURED, zelf in het bestand gelezen) noemt "the Omnium Folio Core Rune Rune of Unleashed Fire" als een van drie manieren om de ijswand te smelten, zonder enige claim over hoe betrouwbaar de rune daarbij proc't. Deze hotfix is dus een nieuw feit over de rune zelf, geen tegenspraak met onze tekst — die beweert niets dat nu onwaar zou zijn. **[RAAKT ONS NIET]**
  2. 📌 **Overige punten: geen bestaand trackingpunt om tegen te toetsen (zelf gegrept, niet alleen aangenomen).** Hunter-Stable-UI-slotfix (`FWADV`/`FWEAP`/`KeybindingData.lua` kennen Animal Companion alleen als passieve talentrij, niet als Stable-UI-knop — ander systeem); Ula'tek "Blightscale Spawn ... Hardened" (MEASURED: `grep -rn "Hardened"` over `Locales/` en `Modules/` geeft 0 treffers in een raid-relevante regel — de enige hits zijn `ACH_NOTE_CAULDRON`'s "Flame-Hardened Sap of Teldrassil", een ongerelateerd achievement-item; **positieve controle**: dezelfde grepvorm op "Lingering" in `Modules/OmniumFolioData.lua` gaf wel treffers (regel 106/143-146/162), dus het patroon werkt — de nul op "Hardened" is gemeten afwezigheid); Vantus Runes-herbevestigingsbug en Primeval Skyfriend-textuur (gebruiks- resp. cosmetische fix, geen data-wijziging); Jaina/Vereesa "Tides of War"/Turalyon/"Access Granted"/"Family Road Trip"/reputatie-resets (letterlijk dezelfde tekst als al getoetst op [2026-12-05], hier alleen cumulatief herhaald op de Dec 7-pagina zonder eigen datumkop — MEASURED dat `grep -rn "Vereesa\|Tides of War\|Theramore"` op `Locales/enUS.lua` en `Modules/CampaignLeadIn.lua` niets oplevert buiten twee ongerelateerde weekly-changelogregels, dus niets nieuws om opnieuw te melden); Talebound GamePad-default/XP-potionfix (geen Talebound-trackingmodule) en de AA/DX11-visuele fix (API-wachter-terrein). Geen van deze raakt een bestaand MH-trackingpunt.

  **Forever — "WoW: Forever Hotfixes - December 7, 2026":** MEASURED, zelf volledig gelezen met cache-buster (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-7-2026?nocache=20261208z2`, via Exa) — inclusief de cumulatieve secties 4/3/1 dec en 25 nov onder dezelfde pagina, die al in eerdere entries verwerkt zijn.
  1. ⚔️ **Dire Maul: BoP-loot van een encounter, inclusief de Tribute-kist, gaat voortaan alleen naar spelers die bij de dood van de baas aanwezig waren.** MEASURED, officiële tekst: *"Bind-on-Pickup rewards from encounters are now restricted to players that were present when the boss was defeated. This includes the Tribute chest at the end of Dire Maul."* Onze Tribute-tip (`Locales/enUS.lua:6634-6636`, `FWIW_TRIBUTE_T/_B/_K`, zelf gelezen) beschrijft de Tribute-run, de drie guard-buffs (Mol'dar/Fengus/Slip'kik) en de Gordok Tribute-kist, maar zegt niets over een aanwezigheidseis voor de kistloot zelf — nieuw feit voor diezelfde tip, geen tegenspraak (de tekst claimde nooit het omgekeerde). **[RAAKT ONS NIET]**
  2. 📌 **Candidate, niet als trackingfeit geboekt: Mishta (Silithus) zou voortaan zichtbaar het patroon Cenarion Herb Bag verkopen.** MEASURED, officiële tekst: *"Fixed a bug that prevented Pattern: Cenarion Herb Bag from being visible on Mishta's vendor list."* MEASURED in eigen code: `Modules/ForeverVendorSpots.lua:183`/`:393` kent Mishta (npc 15179, Silithus 49.80/36.40, "General Trade Goods Vendor") met itemlijst `{2901, 6256, 7005}` — het patroon staat daar niet in; `Modules/ForeverWritData.lua:182` kent de Cenarion Herb Bag (item 22251) alleen als questreward (q 94357, Tailoring), niet als vendor-item. AFGELEID, niet gemeten: het item-ID van "Pattern: Cenarion Herb Bag" zelf (niet nagezocht, dus niet toe te voegen) — dit is een mogelijke extra bron die MH nu niet noemt, geen contradictie. (in-game verifiëren)
  3. 📌 **Checked, geen apart feit.** De tweede Forever-tuningronde (Druid/Paladin/Priest-Shadow/Rogue/Shaman, aangekondigd `2438971`) is vandaag live — zelf gelezen, allemaal schade-/threatpercentages en cooldownscijfers zonder nieuwe spelregel. MEASURED tegen ons Wapenadvies-register: geen van de geraakte vaardigheden (Mutilate, Hemorrhage, Garrote, Rupture, Eviscerate, Deadly/Instant Poison, Aggression, Boot Knife, Death Mark) verandert een WAPENEIS — `Locales/enUS.lua:5549-5556` (`FWADV_ROG_1` t/m `_8`) noemt de dagger-eis voor Backstab/Ambush/Mutilate en de dolk-aanbeveling bij Sinister Strike al los van schadegetallen; die regels blijven onveranderd waar. Questfixes "A Taste of Flame" (q 4022/4024, `Modules/ForeverDungeonQuestsData.lua:65-66`, MEASURED: ID's kloppen nog, alleen een groepsloot-QoL-fix zonder ID-wijziging) en "Badlands Reagent Run" (q 2500/2258, `:575`/`:590`, zelfde conclusie) zijn QoL zonder nieuw ID of locatie.

  ⚔️ **Wapenadvies:** zie punt 3 hierboven — geen van de Rogue-tuningcijfers raakt een wapeneis in `FWADV_ROG_1` t/m `_8`. Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle vandaag gelezen punten. Geen actiepunt dat ík oppak buiten de al bekende, nog open punten van eerdere entries (Omnium Folio/CampaignLeadIn-punten van [2026-12-01], het Mishta-patroon-ID hierboven als mogelijke toevoeging voor een mens).

  — bron: curseforge.com API (`?nocache=20261208cf1`, via Exa) · news.blizzard.com/en-us/article/24315749/hotfixes-december-7-2026?nocache=20261208z1 (via Exa, volledige tekst) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-7-2026?nocache=20261208z2 (via Exa, volledige tekst) · bluetracker.gg/wow/?nocache=20261208check2 (via Exa) · `Locales/enUS.lua`, `Modules/OmniumFolioData.lua`, `Modules/ForeverVendorSpots.lua`, `Modules/ForeverWritData.lua`, `Modules/ForeverDungeonQuestsData.lua`, `Modules/CampaignLeadIn.lua` (rechtstreeks in de repo gelezen, geen van de greps overgenomen van een eerdere entry).

- [2026-12-09] ⚠️ **Forever: twee hardgecodeerde getallen en één "once a day"-regel in `Modules/ForeverWrits.lua` + 8 taalbestanden zijn door de hotfix van 8 december fout — Craftsman's Writs zijn niet langer dagelijks en geven andere reputatie. Midnight's Dec 8-hotfix raakt geen van onze claims.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261209b`). **Geen open reacties (3 draadjes, `pagination.totalCount: 8`, identiek aan [2026-12-08]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's verzoek `8090710` → keten tot `8095337`/`8092133`. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Midnight — geen nieuwe hotfix vandaag, zelf gecontroleerd.** MEASURED, eigen cache-buster (`news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261209content1`, via Exa): nieuwste kop is nog steeds **"Hotfixes: December 8, 2026"** (en dezelfde datum voor Forever) — de blue-post/data-watch van vandaag (`docs/PTR_12.0.7_DATA.md` [2026-12-09]) heeft die pagina al volledig gelezen; ik heb de Delves/Professions/Quests/Dungeons&Raids/Items-kant er zelf opnieuw tegen onze eigen bestanden getoetst (niet overgenomen):
  1. 📌 **Omnium Folio — de Rune of Unleashed Fire/Critical Mass-procfix en de DPS-vs-tank/healer-procverdeling zijn nieuwe feiten, geen tegenspraak.** MEASURED, officiële tekst: *"...prevented Rune of Unleashed Fire from triggering on targets already affected by Rune of Lingering"* + de DPS-procverdelingsfix (al gemeld op [2026-12-08]). Eigen grep op "Critical Mass" (`Locales/`+`Modules/`) → 20 bestanden, allemaal `OMNIUM_ROW_CRITMASS`/`OMNIUM_RUNE_CRITMASS` ("geen keuze", welke rune het is) of de Mage-talentnaam in `ForeverHowToPlay.lua` — geen enkele tekst beweert iets over hoe vaak of bij wie de rune proc't. **[RAAKT ONS NIET]**
  2. 📌 **Nighthold/Gul'dan, Housing, Talebound (Quillgrave/Alkahest), Darkhaven (Konrad von Sonnesheim), Greywake's Expedition (Zzyg'th), Grove of the Night Court (Fear of Heights) — geen van deze specifieke mechanieken staat in een eigen claim.** MEASURED, eigen greps over de hele `Locales/`+`Modules/`-boom (niet één bestand): "Demon Within" → 0, "Konrad"/"Sonnesheim" → 0, "Zzyg" → 0, "Fear of Heights" → 0 buiten `docs/` (daar alleen zelfreferentie aan deze en gisteren's watch-tekst). "Gul'dan" (10 bestanden) is uitsluitend `Modules/MountRunData.lua` (mountdrops van de Mythic-baas) en Warlock-keybindnamen ("Hand of Gul'dan") — niet de "Demon Within"-castbug. "Quillgrave"/"Alkahest" zit alleen in `NEWS_TALEBOUND_MORE` (Quillgrave als hub-NPC, geen Arcanist-tutorial/Alkahest-claim). "Housing" (20 bestanden) is steeds "housing decor" in diezelfde Talebound-zin, geen claim over subcategorieën. **Positieve controle in dezelfde scope:** "Rune of Unleashed Fire" → 3 bestanden, "Craftsman" → meerdere (zie Forever hieronder) — het patroon vindt dus wél iets waar het moet. **[RAAKT ONS NIET]**

  **Forever — Hotfixes: December 8, 2026.**
  1. 🔴 **Craftsman's Writs: onze eigen tekst is nu fout, in acht taalbestanden.** MEASURED, officiële tekst onder **Professions**: *"Craftsman's Writs are now one-time completion quests (were daily)."* + *"Journeyman writs now give 175 reputation (was 75)... Expert writs now give 225 reputation (was 125)... Expert writs now require level 20... Artisan writs now give 300 reputation (was 200)... Artisan writs now require level 35."* Zelf gelezen in de code: `Modules/ForeverWrits.lua:31` `local REP = { 75, 125, 200 } -- Journeyman, Expert, Artisan (Wowhead Forever quest pages, 28 Nov 2026)` is ongewijzigd sinds 28 nov en wordt gebruikt in `FWRIT_REWARD_FMT` (`Locales/enUS.lua:6560`) om het getal te tonen dat de speler ziet — nu te laag voor alle drie rangen. `Locales/enUS.lua:6554` (`FWRIT_WHAT`: *"...You can do each writ once a day..."*) en `:6561` (`FWRIT_DONE_TODAY`: *"...again after the daily reset"*) zeggen allebei het tegenovergestelde van "one-time completion quest"; dezelfde drie zinnen (eigen vertaling) staan in `Locales/ForeverClassQuests_deDE.lua:2200/2206/2207`, `_esES.lua:1028/1034/1035`, `_esMX.lua:42` (alleen FWRIT_WHAT), `_frFR.lua:2191/2197/2198`, `_ptBR.lua:991/997/998`, `_ruRU.lua:2204/2210/2211` en `Locales/nlNL.lua:5426/5432/5433` — acht bestanden in totaal. Geen bestaande regel noemt een levelgrens voor Expert/Artisan: `grep -n "level"` op `Modules/ForeverWrits.lua` geeft 0 treffers, dus dat is een ontbrekend feit, geen tegenspraak. Geen item-/quest-ID gevonden voor de twee nieuwe eenmalige quests "You're Hired!" en "Special Deliveries" (0 treffers repo-breed op beide namen; positieve controle op "Craftsman's Monocle" in `ForeverWritData.lua:107` slaagt wél) — niets te verzinnen voor die twee. **[RAAKT ONS]** — de blue-post/data-watch van vandaag meldde dit al als kandidaat-tegenspraak (`docs/PTR_12.0.7_DATA.md` [2026-12-09], punt 1); deze entry bevestigt het zelf in de code en boekt het hier formeel als tegenspraak-met-bestaande-tekst. Rob/Cisca beslissen hoe `FWRIT_REWARD_FMT`/`FWRIT_WHAT`/`FWRIT_DONE_TODAY` (en de 7 vertalingen) herschreven worden, en of de levelgrens erbij komt — ik wijzig zelf niets.
  2. 📌 **Danitha Morr/Symbol of Life, Ott/Moonsilver Blade, de twee vervangende crafting-recepten en de Paladin/Warlock Apprentice-Riding-fix zijn nieuwe feiten, geen tegenspraak** — al volledig gelezen en tegen de code getoetst door de blue-post/data-watch van vandaag (zelfde entry, punten 2-5). Zelf herlezen, niet opnieuw zelfstandig gegrept: geen van de vier spreekt een bestaande MH-tekst tegen.

  ⚔️ **Wapenadvies:** geen van de trefwoorden uit vandaag ("Moonsilver Blade", "Old Fire-Eye", "Writ") komt voor in `docs/forever/WAPENADVIES_FEITEN.md` (zelf gegrept, 0 treffers op alle drie). Geen wijziging aan het register.

  **[RAAKT ONS]** voor de Craftsman's Writ-tekst (Forever, punt 1 — actie voor een mens); **[RAAKT ONS NIET]** voor alle overige punten vandaag.

  — bron: curseforge.com API (`?nocache=20261209b`, via Exa) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261209content1 (via Exa) · news.blizzard.com/en-us/article/24315749/hotfixes-december-8-2026 en .../wow-forever-hotfixes-december-8-2026 (officiële tekst gespiegeld via `docs/PTR_12.0.7_DATA.md` [2026-12-09], hier zelf tegen de code getoetst) · `Locales/enUS.lua`, `Locales/ForeverClassQuests_deDE.lua`, `Locales/ForeverClassQuests_esES.lua`, `Locales/ForeverClassQuests_esMX.lua`, `Locales/ForeverClassQuests_frFR.lua`, `Locales/ForeverClassQuests_ptBR.lua`, `Locales/ForeverClassQuests_ruRU.lua`, `Locales/nlNL.lua`, `Locales/OmniumFolio.lua`, `Locales/Codex.lua`, `Modules/ForeverWrits.lua`, `Modules/ForeverWritData.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/OmniumFolioData.lua`, `Modules/MountRunData.lua`, `Modules/KeybindRoles_Warlock.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-10] 🔴 **Forever's eigen "Raids and the raid lock"-tekst (`FWIW_RAIDS_B`, 8 taalbestanden) zegt nog dat Blizzard geen resetdag genoemd heeft — vandaag's officiële "Raids Now Live"-artikel publiceert juist een vaste resetdag/-tijd per regio.** Vandaag is donderdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261210cf1`). **Geen open reacties (3 draadjes, `pagination.totalCount: 8`, identiek aan [2026-12-09]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's verzoek `8090710` → keten tot `8095337`/`8092133`. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  **Hoofdvondst — Forever, "World of Warcraft: Forever Raids Now Live!"** MEASURED, zelf volledig gelezen met cache-buster (`news.blizzard.com/en-us/article/24320506/world-of-warcraft-forever-raids-now-live?nocache=20261210b3`, via Exa). De officiële tabel **"Raid Reset Timing"**: *"All raids in each region reset at the same time weekly."* met per regio een vaste dag+tijd (NA/LatAm: dinsdag 7:00 PST; EU: woensdag 5:00 CET; Korea: donderdag 8:00 KST; Taiwan: donderdag 7:00 CST).
  1. 🔴 **Tegenspraak, MEASURED.** `Locales/enUS.lua:6640` (`FWIW_RAIDS_B`, de "Raids and the raid lock"-topic in de Forever-gids `ForeverOverview.lua`, zelf bevestigd als doorzoekbare speler-tekst via `WIW_ALLCLASSES`/`r.go:SetLabel(ns:L("FWIW_SHOWME"))`): *"...you are locked to that raid until the reset; **Blizzard has not named the day**, so Midnight Helper shows the timer from the game."* Dat was waar op het moment van schrijven (de release-aankondiging van 3 dec noemde nog geen dag/tijd), maar vandaag's artikel noemt wél een vaste dag en tijd per regio — de premisse van onze zin klopt niet meer. Dezelfde zin staat letterlijk (eigen vertaling) in `Locales/nlNL.lua:5527` en in `Locales/ForeverClassQuests_deDE.lua:2306`, `_esES.lua:1135`, `_esMX.lua:87`, `_frFR.lua:2297`, `_ptBR.lua:1096`, `_ruRU.lua:2309` — acht bestanden in totaal (zelf gegrept op `FWIW_RAIDS_B` over de hele `Locales/`-boom, geen van de acht uitgezonderd). Kleinere bijvangst, zelfde regel: "The first raids open on 9 December" is nu ook verleden tijd (ze gingen gisteren live) — zelfde zin, zelfde fix. **Het getoonde gedrag (een live teller uit het spel) is zelf niet fout en hoeft niet te veranderen** — alleen de zin die beweert waaróm we dat doen. **[RAAKT ONS]** — Rob/Cisca beslissen hoe de zin wordt herschreven (bijv. "Blizzard reset raids per regio op een vaste dag en tijd" + de eigen live-teller laten staan als dubbele check); ik wijzig zelf niets.
  2. 📌 **Geen ander trackingpunt geraakt door dit artikel.** Boss-aantallen (Barrow Deeps 8, Hyjal Summit 13, geen cijfer voor Onyxia) en de Drakefire Amulet-attunementketen staan nergens in onze code met een eigen aantal of stappenlijst om tegen te toetsen — `grep -rn "Drakefire"` over `Locales/`+`Modules/` geeft alleen de ene zin hierboven, zonder stappen. **Positieve controle in dezelfde scope:** dezelfde grepvorm op "Onyxia" geeft wél tientallen treffers verspreid over `Locales/`, `Modules/` en `docs/` (zie onder), dus het patroon vindt wat er is — de afwezigheid van een attunement-claim is gemeten, niet een kapot patroon. **[RAAKT ONS NIET]**

  **Midnight — "Hotfixes: December 9, 2026":** MEASURED, zelf volledig gelezen met cache-buster (`news.blizzard.com/en-us/article/24315749/hotfixes-december-9-2026?nocache=20261210b1`, via Exa).
  1. 📌 **Omnium Folio — "Seeking Knowledge: Memories and Tales" eiste exact 40 Imprinted Tales, wat afronden kon blokkeren; nu gefixt. Ambigu of het getal 40 zelf blijft staan — niet opgelost, wel benoemd.** MEASURED, officiële tekst: *"...to require **exactly** 40 Imprinted Tales which could prevent players from completing the quest."* Onze eigen tekst (`Locales/Codex.lua:75` `CODEX_FOLIO_BODY_1217`, `Locales/OmniumFolio.lua:94` `OMNIUM_INTRO_1217`, zelf gelezen, zeven talen) zegt *"you collect 40 Imprinted Tales"* zonder "exact" — dat getal zelf wordt door deze hotfix niet weersproken, wel is onduidelijk of de fix het eindgetal (40) ongewijzigd laat of verruimt (bijv. "minstens 40"). Blizzards eigen tekst zegt dat niet met zoveel woorden, dus ik laat die onduidelijkheid open in plaats van hem op te lossen. **[RAAKT ONS NIET]** (voor nu — geen bestaande bewering is aantoonbaar onwaar).
  2. 📌 **Talebound-tuning (gezondheid/schade -20/-33%, stagger, Tales of Valor +50% sneller) raakt geen eigen claim.** MEASURED: `grep -rn "Talebound" Locales/enUS.lua` levert geen regel met een gezondheids-, schade- of snelheidspercentage op — onze Talebound-teksten (positieve controle: dezelfde grepvorm vindt wél meerdere `NEWS_TALEBOUND_*`-regels, dus het patroon werkt) noemen geen van deze getallen. **[RAAKT ONS NIET]**
  3. 📌 **Darkhaven/Konrad von Sonnesheim pull-fix is cumulatieve herhaling van [2026-12-08], al getoetst.** Geen nieuwe actie.

  **Forever — "WoW: Forever Hotfixes - December 9, 2026":** MEASURED, zelf volledig gelezen met cache-buster (`news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-9-2026?nocache=20261210b2`, via Exa).
  1. 📌 **Stratholme — Ezra Grimm/Premium Grimm Tobacco-spawnfix en Dathrohan-transformatie-bij-40%-fix raken geen eigen cijfer.** MEASURED: `Ezra Grimm` staat bij ons als optionele boss (`Modules/ForeverDungeonGuideData.lua:1776`, npc 11058), maar zonder claim over hoe betrouwbaar hij spawnt. `FDG_STRAT_11_D1` (`Locales/enUS.lua:7550`, zelf gelezen): *"Starts as Grand Crusader Dathrohan; partway through the fight he turns into the demon Balnazzar."* — geen percentage genoemd, dus de "altijd bij 40%"-fix spreekt niets tegen. **[RAAKT ONS NIET]**
  2. 📌 **"Deflection"-false positive, zelf uitgesloten.** De Enchanting-fix (*"Enchant Bracer - Lesser Deflection ... now grant their stated +5 Defense (was incorrectly +2)"*) klinkt als een treffer tegen onze tientallen `"Deflection"`-regels in `ForeverHowToPlay.lua`/`ForeverTalentNext.lua` — bij nalezen zijn al die regels de gelijknamige Rogue/Hunter/Paladin-**talent** "Deflection" (bijv. `ForeverTalentNext.lua:184` `S(105957, 16462, "Deflection", 5)`), niet het item-enchant. Geen van onze regels noemt een Defense-waarde voor het enchant. **[RAAKT ONS NIET]**
  3. 📌 **Capital-city-wereldbuffs (Warchief's Blessing/Might of Stormwind/Rallying Cry nu overal, niet meer in Durotar/Barrens/Elwynn/Westfall/Redridge) en de vijf questfixes ("Man in the Iron Chains", "The Bloody Missive", Searing Gorge Twilight Artifact, Magregan Deepshadow-respawn, Carved Figurine-gamepad) — geen eigen claim om tegen te toetsen.** MEASURED, eigen greps over `Locales/`+`Modules/`: "Warchief's Blessing"/"Might of Stormwind"/"Rallying Cry of the Dragonslayer" → 0 treffers buiten `docs/`; "Iron Chains"/"Bloody Missive"/"Twilight Artifact"/"Release Them" → 0 treffers buiten `docs/`; "Magregan Deepshadow" komt wel voor bij ons (quest-data), maar zonder respawntijd-claim; "Carved Figurine" (`Modules/ForeverClassQuests.lua:2035`) is alleen een objectlocatie, geen claim over gamepad-interactie. **Positieve controle in dezelfde scope:** "Craftsman" geeft 11 bestanden (de al bekende writs), dus het patroon werkt tree-wide. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** geen van de trefwoorden van vandaag ("Stratholme", "Writ", "Deflection", "Onyxia", "Hyjal", "Barrow Deeps") staat in `docs/forever/WAPENADVIES_FEITEN.md` met een wapeneis erbij (zelf gegrept). Geen wijziging aan het register.

  **[RAAKT ONS]** voor de Forever-raidreset-tekst (`FWIW_RAIDS_B`, punt 1 hierboven — actie voor een mens); **[RAAKT ONS NIET]** voor alle overige punten vandaag.

  — bron: curseforge.com API (`?nocache=20261210cf1`, via Exa) · news.blizzard.com/en-us/article/24320506/world-of-warcraft-forever-raids-now-live?nocache=20261210b3 (via Exa, volledige tekst) · news.blizzard.com/en-us/article/24315749/hotfixes-december-9-2026?nocache=20261210b1 (via Exa, volledige tekst) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-9-2026?nocache=20261210b2 (via Exa, volledige tekst) · `Locales/enUS.lua`, `Locales/nlNL.lua`, `Locales/ForeverClassQuests_deDE.lua`, `Locales/ForeverClassQuests_esES.lua`, `Locales/ForeverClassQuests_esMX.lua`, `Locales/ForeverClassQuests_frFR.lua`, `Locales/ForeverClassQuests_ptBR.lua`, `Locales/ForeverClassQuests_ruRU.lua`, `Locales/Codex.lua`, `Locales/OmniumFolio.lua`, `Modules/ForeverOverview.lua`, `Modules/ForeverDungeonGuideData.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverTalentNext.lua`, `Modules/ForeverClassQuests.lua`, `Modules/MountRunData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-11] 📌 **Geen nieuwe Midnight-hotfix; wel een nieuwe Forever-hotfix ("December 10, 2026"), geen tegenspraak gevonden. De gisteren gevonden tegenspraak over `FWIW_RAIDS_B` is inmiddels al gefixt — door een mens of een andere wachter, niet door mij.** Vandaag is vrijdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261211a`). **Geen open reacties (3 draadjes, `pagination.totalCount: 8`, identiek aan [2026-12-10]):** esES/esMX-locale-fix `8509224` → reply `8510682` (TwelveInchy); MrsBoojiePanda's debug-printregel `8414729` → reply `8483898`; gadrinonturalyon's verzoek `8090710` → keten tot `8095337`/`8092133`. Geen nieuw draadje erbij. Geen concept-antwoord nodig.

  📌 **Gisteren opgelost: `FWIW_RAIDS_B` noemt nu wél een vaste resetdag/-tijd per regio.** MEASURED: `Locales/enUS.lua:6682` zegt nu *"All raids reset once a week at a fixed time: Europe on Wednesday at 5:00 CET, North America and Latin America on Tuesday at 7:00 PST, Korea on Thursday at 8:00 KST, Taiwan on Thursday at 7:00 CST."* — precies de tabel uit het "Raids Now Live"-artikel dat ik gisteren als tegenspraak meldde. Zelf gegrept op `FWIW_RAIDS_B` over de hele `Locales/`-boom: alle acht taalbestanden (`Locales/nlNL.lua:5562`, `ForeverClassQuests_deDE.lua:2326`, `_esES.lua:1135`, `_esMX.lua:87`, `_frFR.lua:2317`, `_ptBR.lua:1096`, `_ruRU.lua:2329`) hebben dezelfde tabel, geen enkele nog de oude "Blizzard has not named the day"-zin. Niet mijn wijziging — iemand anders heeft dit al gedaan sinds gisteren. Geen actie meer nodig. **[RAAKT ONS NIET]** (meer).

  **Forever — "WoW: Forever Hotfixes - December 10, 2026"** (nieuw artikel, dezelfde doorlopende URL als 8/9 dec, inhoud zelf volledig gelezen met cache-buster via Exa en via `worldofwarcraft.blizzard.com` met een tweede cache-buster — dezelfde "December 10, 2026"-tekst op beide, dus geen cache-probleem).
  1. 📌 **UBRS (Blackrock Spire) — reset-cheese op General Drakkisath gefixt ("Chromatic Elite Guards now respawn with General Drakkisath"; Rend Blackhand/Pyroguard Emberseer/Lord Valthalak nu Elite) raakt geen eigen claim.** MEASURED: onze Drakkisath-regels (`Modules/ForeverDungeonGuideData.lua:1515-1516`, `Modules/ForeverDungeonQuestsData.lua:536-537`) zijn alleen npc-naam/encounter-ID en twee quest-regels — geen claim over resetgedrag of guard-respawn om tegen te toetsen. De blue-post/data-wachter heeft dit zelf al als nieuw FEIT voor de Forever-gids genoteerd (zie hun entry van vandaag); dat is hun lane, niet de mijne. **[RAAKT ONS NIET]**
  2. 📌 **Boss-tuning in Barrow Deeps en Hyjal Summit (gezondheid/schade -10 tot -50% op een lange reeks bazen) raakt geen eigen cijfer.** MEASURED: `Locales/enUS.lua:6682` (`FWIW_RAIDS_B`) noemt voor deze raids alleen de groepsgrootte (10/20) en de weekly-reset — geen bazen, geen gezondheids- of schadegetal. **Positieve controle in dezelfde scope:** dezelfde grepvorm op "Onyxia" levert wél 9 bestanden op (zie [2026-12-10]), dus het patroon werkt tree-wide; de afwezigheid van bosstuning-claims is gemeten, niet een kapot patroon. **[RAAKT ONS NIET]**
  3. 📌 **Hunter-trapfixes (Explosive Trap/Frost Trap-consistentie, meerdere Hunters gelijktijdig) zijn bugfixes, geen regel- of knopverandering.** MEASURED: onze Hunter-trapregels (`Modules/ForeverHowToPlay.lua:237,239,243,2597-2604,2693-2695`) beschrijven keybinds en welke twee vallen tegelijk mogen liggen (één Fire-trap + één Frost-trap, per speler) — niets over of de val altijd raakt of over meerdere Hunters tegelijk, dus niets om tegen te spreken. **[RAAKT ONS NIET]**
  4. 📌 **Warsong Gulch-honor per vlagcapture (180, was 80) en Searing Gorge-questfix ("Suntara Stones"/Singed Letter) raken geen eigen claim.** MEASURED: `FWIW_PVP_B` (`Locales/enUS.lua:6679`) noemt alleen de honor-cap (25000) en rang 1-14, geen bedrag per vlagcapture. "Suntara Stones"/"Singed Letter" → 0 treffers in `Locales/`+`Modules/` (alleen in `docs/API_WATCH.md` en `docs/PTR_12.0.7_DATA.md`, de lane van andere wachters). **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** geen van de trefwoorden van vandaag ("Hunter", "Warsong Gulch", "Barrow Deeps", "Hyjal Summit", "Blackrock Spire", "Drakkisath", "Stratholme") staat in `docs/forever/WAPENADVIES_FEITEN.md` met een wapeneis erbij (zelf gegrept — de enige Hunter-regels daar gaan over Dual Wield-level, Mail-armor en Strider Kick/Careful Aim, niets uit vandaag's hotfix). Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261211a`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261211b (via Exa, front page) · worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-8-2026?nocache=20261211d (via Exa, volledige tekst "December 10, 2026") · web_search_exa (bevestiging dat er geen nieuwe "Hotfixes: December 10/11, 2026"-artikel voor Midnight bestaat — nieuwste blijft "Hotfixes: December 9, 2026", al getoetst op [2026-12-10]) · `Locales/enUS.lua`, `Locales/nlNL.lua`, `Locales/ForeverClassQuests_deDE.lua`, `_esES.lua`, `_esMX.lua`, `_frFR.lua`, `_ptBR.lua`, `_ruRU.lua`, `Modules/ForeverDungeonGuideData.lua`, `Modules/ForeverDungeonQuestsData.lua`, `Modules/ForeverHowToPlay.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-12] 📌 **Nieuwe hotfix voor zowel Midnight (11 dec, Talebound-tuning) als Forever (11 dec, klassen/raid/alchemie) — geen van beide spreekt een geshipte tekst tegen.** Vandaag is zaterdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261212a`). **Geen open reacties.** Er is wél **één nieuw draadje bijgekomen** sinds [2026-12-11] (`pagination.totalCount` 10, was 8; 4 draadjes nu i.p.v. 3): `user_wzws58uyvjrrp7kc` (comment 100105697) vraagt of er een manier komt om onderdelen uit te zetten die ze niet willen; TwelveInchy (Rob) heeft dat zelf al beantwoord (reply 100105977, 6 minuten later: "Did u checked the settings? Not sure what u want to turn off"). Nieuwste bericht in dat draadje is dus al van Rob zelf — **ANSWERED**, geen actie. De drie bekende draadjes (esES/esMX-locale-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; verzoek `8090710`→keten tot `8095337`/`8092133`) staan ongewijzigd. Geen concept-antwoord nodig.

  **Midnight — "Hotfixes: December 11, 2026"** (MEASURED, zelf volledig gelezen met cache-buster via Exa en bevestigd als nieuwste op de front page met een tweede cache-buster, `news.blizzard.com/en-us?nocache=20261212x1` — geen cache-probleem).
  1. 📌 **Elf Talebound-tales op Normal difficulty getuned (Darkhaven, Greenthistle Wood, Ylska, Granny, Mobog, Greywake's Expedition, Zzyg'th, Chathoa, Grove of the Night Court, Maernok, Tilywth) + Glass Cannon (Barrier -50% i.p.v. een vaste -30) — raakt geen eigen claim.** MEASURED: zelf gegrept op alle elf tale/boss-namen plus "Glass Cannon", "Witch's Coven", "Vampire Bat", "Konrad von Sonnesheim", "Militant Phalanx", "Massed Push" over de hele `Locales/`- en `Modules/`-boom (geen bestand uitgesloten): 0 treffers, behalve "Greenthistle Wood", "Greywake's Expedition" en "Grove of the Night Court" die als tale-namen voorkomen in precies één zin, `NEWS_TALEBOUND_MORE` (`Locales/enUS.lua:4073`, ook `nlNL.lua`): een algemene nieuwsblurb die alleen zegt dat die vier tales bestaan en hoe de meta-progressie werkt (klasse kiezen, Quillgrave-winkel, Ducats/Bound Silver) — geen enkel mechaniek, getal of moeilijkheidsgraad-claim om tegen te spreken. "Fungal Bloom" komt wél voor (`Modules/SporefallCoach.lua:12`), maar dat is Rotmire in de Sporefall-delve, niet Granny's Talebound-mechaniek van dezelfde naam — andere boss, geen overlap. **Positieve controle, zelfde bestanden:** dezelfde grepvorm op "Omnium Folio" geeft 1+ treffers (zie hieronder) en op "Talebound" zelf 6 bestanden binnen `Locales/`+`Modules/`, dus het patroon vindt wat er zeker is. **[RAAKT ONS NIET]**
  2. 📌 **Omnium Folio/"Seeking Knowledge: Memories and Tales"-fix en Darkhaven/Konrad-pull-fix zijn in dit artikel herhalingen van 9 dec, al getoetst op [2026-12-10].** Geen nieuwe actie.

  **Forever: "WoW: Forever Hotfixes - December 11, 2026"** (MEASURED, zelf volledig gelezen met cache-buster via Exa; de 10-dec-sectie binnen hetzelfde artikel is al getoetst op [2026-12-11]).
  1. 🔴 **Eigen vondst, los van de andere wachters vandaag: `Modules/ForeverReadyBoardData.lua` bevat 37 hardcoded `dur`-waarden (seconden) voor Forever-elixirs die door dit en het 10-dec-artikel verouderd zijn — maar MEASURED is ook dat geen enkele van die waarden ooit gelezen wordt, dus dit raakt geen speler-zichtbare tekst.** De hotfix van vandaag: *"All stat-increase Elixirs with a 30-minute duration have had their duration increased to 1 hour"* en (al bekend van 10 dec) *"Winterfall Firewater and Distilled Firewater now last 30 minutes (was 20 minutes)"*. Zelf gegrept: 35 regels met `dur = 1800` (de 30-min-stat-elixirs, bijv. `Elixir of Cunning`, `Greater Mageblood Elixir`, `Arcane Elixir` — `ForeverReadyBoardData.lua:29-89`) horen nu `dur = 3600` te zijn, en de twee Firewater-regels (`:52-53`, `dur = 1200`) horen `dur = 1800` te zijn. Maar: `grep -rn "\.dur\b" Modules/*.lua` buiten dat bestand geeft alleen `ForeverBuffs.lua:648` (`best.dur` — komt daar uit de **live** aura via `ns.Aura.GetPlayerAura`, niet uit deze tabel) en `ForeverDoNow.lua` (een incompatibel `f.dur` fontstring voor wapen-durability) — nergens wordt `e.dur`/`item.dur` uit deze specifieke tabel gelezen. **Positieve controle, zelfde scope:** dezelfde grepvorm vindt `e.item`/`e.lvl` uit precies dezelfde tabel wél terug in gebruik (`ForeverHowToPlay.lua:1286-1296`, `KeyBlock.lua:776-2556`), dus het patroon werkt — de afwezigheid van `.dur`-lezers is gemeten, geen kapot patroon. Het veld is dus dode metadata (het bestand zegt zelf: "een judgement (AFGELEID), niet data" voor de volgorde), geen actieve claim — maar wel een stuk aantekening dat niet meer bij de patch past. De blue-post/data-wachter heeft dit vandaag al apart gevonden in hun eigen log (commit `61a8085`); dit is mijn eigen, onafhankelijke meting vanuit de content-kant. **[RAAKT ONS NIET]** voor speler-zichtbaar gedrag; wel het vermelden waard omdat het dezelfde tabel is als [RAAKT ONS] meldingen hierboven ooit zouden kunnen raken als er alsnog een lezer bijkomt.
  2. 📌 **Klassewijzigingen (Mage Ice Barrier/Mana Shield/Fire&Frost Ward, Priest Power Word: Shield, Warlock Drain Life — alleen lage ranks, voor levelen, max-rank ongewijzigd) raken geen eigen cijfer.** MEASURED: onze teksten (`Locales/enUS.lua:6044` `FMAC_S_MAGE_ICEBARRIER`, `Modules/ForeverHowToPlay.lua:706-718`) beschrijven het mechaniek (schild, Weakened Soul 15 sec) zonder een absorb-bedrag per rank te noemen. **[RAAKT ONS NIET]**
  3. 📌 **Hyjal Summit/Anara Chillwind-tuning, Barrow Deeps-portal-enemy-fix, "Damaged Undermine Supply Crate"-loot en "Draconic Infused Emblem"-unique-fix raken geen eigen claim.** MEASURED: onze Hyjal Summit-bossen (`Modules/ForeverRaidGuideData.lua:166-252`, inclusief Anara Chillwind, Old Gloomlurker, Gharalis, Ancient of Decay, Time-Lost Battalion, The Wild King) zijn alleen npc-id/route/encounter-data (zelf gegrept — geen gezondheids- of schadegetal in die regels); "Damaged Undermine Supply Crate" en "Draconic Infused Emblem" → 0 treffers in `Locales/`+`Modules/`. **[RAAKT ONS NIET]**
  4. 📌 **Kaivax' aankondiging (11 dec) dat een groot deel van de raid-loot maandag 14 dec herzien wordt, is nog niet live — dat is de PTR/roadmap-wachter zijn lane, niet de mijne.** Geen actie hier.

  ⚔️ **Wapenadvies:** geen van de trefwoorden van vandaag ("Ice Barrier", "Mana Shield", "Fire Ward", "Frost Ward", "Power Word: Shield", "Drain Life", "Hyjal Summit", "Barrow Deeps", "Alchemy", "Elixir", "Warsong Gulch") staat in `docs/forever/WAPENADVIES_FEITEN.md`'s trefwoordenlijst (zelf nagelezen — "weapon skill" en "spell power" komen er wel voor, maar niets uit vandaag's hotfix raakt die regels). Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261212a`, via Exa) · news.blizzard.com/en-us?nocache=20261212x1 (via Exa, front page, positieve controle voor "nieuwste") · news.blizzard.com/en-us/article/24315749/hotfixes-december-9-2026 + bluetracker.gg/wow/topic/us-en/24315749-hotfixes-december-11-2026 (Midnight, "December 11, 2026"-sectie, via web_search_exa volledige tekst) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-11-2026 (Forever, via web_search_exa volledige tekst) · `Locales/enUS.lua`, `Locales/nlNL.lua`, `Modules/SporefallCoach.lua`, `Modules/ForeverReadyBoardData.lua`, `Modules/ForeverBuffs.lua`, `Modules/ForeverDoNow.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/KeyBlock.lua`, `Modules/ForeverRaidGuideData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-13] ✅ **Niets nieuws bij Midnight of Forever sinds de Dec 11-hotfixes (al getoetst op [2026-12-12]); geen open CurseForge-reactie; geen wapenadvies-treffer.** Vandaag is zondag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261213`). **Geen open reacties (4 draadjes, `pagination.totalCount: 10`, gelijk aan [2026-12-12]).** Het op [2026-12-12] gesignaleerde nieuwe draadje (`user_wzws58uyvjrrp7kc`, comment `100105697`, vraagt of onderdelen uit te zetten zijn) staat nog steeds al beantwoord door TwelveInchy (reply `100105977`) — nieuwste bericht in dat draadje blijft van Rob zelf, dus **ANSWERED**, geen actie. De drie oudere bekende draadjes (esES/esMX-locale-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; verzoek `8090710`→keten tot `8095337`/`8092133`) staan ongewijzigd. Geen concept-antwoord nodig (niets open).

  **Midnight — niets nieuws.** MEASURED, twee onafhankelijke cache-busters op news.blizzard.com (`/en-us/world-of-warcraft?nocache=20261213a` en `/en-us/feed/world-of-warcraft?nocache=20261213xyz987`) en bluetracker.gg (`?nocache=20261213a`) stemmen overeen: nieuwste Midnight-hotfixartikel is nog steeds **"Hotfixes: December 11, 2026"** (de Talebound-tuning, al getoetst op [2026-12-12]) — geen nieuw hotfixartikel voor Dec 12 of 13. Eén los blogbericht, "Take up Astalor's Challenge in Midnight Season 3 Delves" (8 dec, volledig gelezen: Delve Journey Rank 5, Tier 11 Bountiful, vier challenges, Renown Rank 8, quest "Trial by Anguish"), gaat wel over Delves, maar is zelf gemarkeerd als PTR-content ("ready for you to test now on the Public Test Realm") — geen live tekst om tegen onze bestanden te leggen; hoort bij de PTR/roadmap-wacht. Blue tracker toont verder alleen PTR-feedbackdraadjes (Worldcore/Archaedas/Oracle e.a.), eveneens die wacht's lane. **Geen Delves/Professions/Quests/Dungeons&Raids/Items-sectie om te toetsen vandaag. [RAAKT ONS NIET]**

  **Forever — niets nieuws.** MEASURED via news.blizzard.com (cache-buster, front page bevestigd nog steeds "Hotfixes: December 11, 2026") en bluetracker.gg (cache-buster, nieuwste items "1 dag geleden"/"23 uur geleden" = Dec 12, geen nieuwe hotfix-tekst erin). Drie Dec 11/12-items apart nagekeken, geen van drie raakt een eigen claim:
  1. 📌 **"Adjustments to Consumables are Now Live" (Kaivax, 11 dec, los forumdraadje naast het hotfixartikel, volledig gelezen)** verlaagt kruiden-/reagens-kosten voor ~27 Alchemy-recepten (bv. Flask of the Titans: 20 Gromsblood i.p.v. 30) en herschikt de loot van "Damaged Undermine Supply Crate". MEASURED: elk genoemd kruid/recept gegrept over `Modules/`+`Locales/`+`docs/forever/` — onze enige treffers zijn kruid-skill-up-levels (`ForeverNodeSkillData.lua`) en vendor-herkomst-vlaggen (`ForeverReagentSourceData.lua`), nooit een reagens-aantal; de elixir-tabel in `ForeverReadyBoardData.lua` (al op [2026-12-12] gevlagd om verouderde `dur`-waarden) heeft sowieso geen reagens-veld. **[RAAKT ONS NIET]**
  2. 📌 **"Damaged Undermine Supply Crate"-loot** — al getoetst op [2026-12-12], opnieuw 0 treffers, ongewijzigd. **[RAAKT ONS NIET]**
  3. 📌 **"WoW Forever Raid Items Update Incoming" (Kaivax, 12 dec 01:35 UTC) en "WoW Forever Class Tuning Incoming - 16 december"** zijn allebei aankondigingen voor nog niet live wijzigingen (raid-loot-herziening gepland maandag 14 dec; klasse-tuning 15/16 dec) — zelfde punt als [2026-12-12] punt 4, dit hoort bij de PTR/roadmap-wacht, er is nog niets om tegen te toetsen. Geen actie hier.

  ⚔️ **Wapenadvies:** MEASURED — de enige nieuwe tekst sinds [2026-12-12] is diezelfde nog-niet-live "Class Tuning Incoming - 16 december"-aankondiging (zelf via web_search_exa volledig gelezen, los van de Forever-fork hierboven). Drie trefwoorden uit `docs/forever/WAPENADVIES_FEITEN.md` komen er wél in voor — "Shield" (Spearing Strike raakt voortaan ook doelen achter Ice Barrier/Mana Shield/Power Word: Shield/Templar's Bulwark, een absorb-interactie, niets met de schild-uitrustingsregels FWADV_PAL_4/FWADV_WAR_4), "spell power" (Riptide's schaling omhoog — geen eigen registerregel) en "weapon" (Mortal Strike 150% i.p.v. 100% wapenschade — een kale schadepercentage-tuning, raakt FWADV_WAR_2's bewering niet, die alleen zegt dat Mortal Strike één wapenslag toevoegt, niet hóéveel). Geen van de drie raakt een registerrij, en de aankondiging is sowieso nog niet live. Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261213`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261213a + /en-us/feed/world-of-warcraft?nocache=20261213xyz987 (via Exa, positieve controle voor "nieuwste") · bluetracker.gg/?nocache=20261213a (via Exa) · news.blizzard.com Midnight-blogpost "Take up Astalor's Challenge" (8 dec, via web_search_exa) · news.blizzard.com/wow-forever-hotfixes-december-11-2026 + Kaivax' "Adjustments to Consumables are Now Live" + "WoW Forever Raid Items Update Incoming" + "WoW Forever Class Tuning Incoming - 16 december" (via web_search_exa, volledige tekst) · `Modules/ForeverNodeSkillData.lua`, `Modules/ForeverReagentSourceData.lua`, `Modules/ForeverReadyBoardData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-14] 🔴 **Patch 12.1.7 is al sinds begin december live (eigen bevestiging in `docs/API_WATCH.md`: build 71423, PTR inmiddels 12.2.0) — en zowel Icy Veins' rotatie- als consumables-pagina's zijn site-breed herschreven voor 12.1.7 (datum "Nov 30, 2026" op alle gelezen pagina's). Onze eigen kaart- en consumables-bronnen dateren nog uit het 12.1.5-tijdperk (12 okt). Geen Midnight- of Forever-hotfix sinds 11 dec; geen open CurseForge-reactie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261214a`). **Geen open reacties (4 draadjes, `pagination.totalCount: 10`, identiek aan [2026-12-13]):** esES/esMX-locale-fix `8509224`→reply `8510682` (TwelveInchy); MrsBoojiePanda's debug-printregel `8414729`→reply `8483898`; gadrinonturalyon's verzoek `8090710`→keten tot `8095337`/`8092133`; user_wzws58uyvjrrp7kc's "uitzetten wat ik niet wil"-vraag `100105697`→reply `100105977` (TwelveInchy). Nieuwste bericht in elk draadje is van TwelveInchy zelf — allemaal ANSWERED, geen nieuw draadje erbij. Geen concept-antwoord nodig. (Terzijde, geen bevinding: `docs/RECHTSKLIK_UITZETTEN_LIJST_2026-12-13.md` en het nieuwe `Modules/SwitchOffMenu.lua` — al in de laatste pull — lijken precies te gaan over wat draadje `100105697` vroeg; dat is al in beweging, niet mijn actie.)

  **Midnight —** MEASURED, eigen cache-buster-fetch van zowel de news.blizzard.com front page als de feed-variant (beide identiek): het nieuwste Midnight-hotfixartikel is nog steeds **"Hotfixes: December 11, 2026"**, al getoetst op [2026-12-12]. Geen nieuw artikel voor 12, 13 of 14 dec. bluetracker.gg bevestigt hetzelfde (nieuwste Midnight-draadje nog steeds het 11-dec-hotfixdraadje, "2 days ago" — consistent, geen cache-probleem). Verder alleen al bekende PTR-content ("Take up Astalor's Challenge", de "Midnight: Eclipse PTR"-feedbackdraadjes, "Raid Testing Schedule") — PTR-forum, niet live, hoort bij de PTR/roadmap-wacht. Geen nieuwe live Delves/Professions/Quests/Dungeons&Raids/Items-tekst om tegen onze bestanden te toetsen vandaag. **[RAAKT ONS NIET]**

  **Forever:** MEASURED, dezelfde drie fetches. Nieuwste Forever-hotfixartikel blijft **"WoW: Forever Hotfixes - December 11, 2026"**, al getoetst op [2026-12-12]. bluetracker.gg's nieuwste Forever-items zijn nog steeds "WoW Forever Class Tuning Incoming - 15/16 december" en "WoW Forever Raid Items Update Incoming" (Kaivax) — beide al bekend sinds [2026-12-12]/[2026-12-13] en vandaag door de data-watcher bevestigd als nog niet live. Geen nieuwe Forever-hotfix-, delve-, professie- of questtekst om te toetsen. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen nieuwe klassen- of wapentekst vandaag; de enige aankondiging ("Class Tuning Incoming") is zelf al op [2026-12-13] tegen `docs/forever/WAPENADVIES_FEITEN.md` getoetst en ongewijzigd sindsdien. Geen wijziging aan het register.

  🃏 **Kaarten:** (maandag, dus deze sectie hoort erbij) Van de 40 specs zijn er 13 datum-gecheckt (12 via Icy Veins, 1 via Method.gg Shadow Priest), 27 niet (lijst onder) — maar de 13 gecheckte zijn genoeg om een patch-brede verschuiving te MEASUREN: **alle 12 Icy Veins-pagina's tonen "Last Updated: Nov 30, 2026" en expliciet "Patch 12.1.7"** (Blood/Frost/Unholy DK, Havoc/Vengeance/Devourer DH, Balance/Feral/Guardian/Restoration Druid, Devastation Evoker, Retribution Paladin), bevestigd door Devourer DH's eigen changelogregel *"30 Nov. 2026: Updated for Patch 12.1.7. / 12 Oct. 2026: Updated for Patch 12.1.5."* Method.gg's Shadow Priest-gids (7 dec 2026) noemt zelfstandig hetzelfde patchnummer. Onze `source`-velden in `Modules/PlayCards.lua` staan nog op de 12-okt/12.1.5-meting. Dat is precies de eigen regel "gaat een nieuwe patch live, zeg dat elke kaart een check nodig heeft" — **12.1.7 is zelf al sinds begin december live** (zie verdict hierboven), dus niet alleen deze 13 maar **alle 40 kaarten hebben een check nodig**, ongeacht of hun eigen bron-datum al afwijkt. Op de twee kaarten waar ook de inhoud is vergeleken: geen tegenspraak — PLAYCARD_70 (Retribution Paladin) komt overeen met Icy Veins' Avenging Wrath+Execution Sentence-volgorde; Shadow Priest (specID 258) is door Method.gg expliciet "geen significante wijziging in 12.1.7 buiten Omnium Folio" — guide updated, card still right. Niet datum-gecheckt: Preservation Evoker, Augmentation Evoker, Beast Mastery/Marksmanship/Survival Hunter, Arcane/Fire/Frost Mage, Brewmaster/Windwalker/Mistweaver Monk, Holy/Protection Paladin, Discipline/Holy Priest, Assassination/Outlaw/Subtlety Rogue, Elemental/Enhancement/Restoration Shaman, Affliction/Demonology/Destruction Warlock, Arms/Fury/Protection Warrior. Geen class-hotfix van de afgelopen week gevonden die een knop toevoegt/verwijdert — niet verder onderzocht, de patch-brede bevinding kreeg voorrang. **[RAAKT ONS]** — mens beslist over een volledige her-check van alle 40 kaarten tegen 12.1.7; ik wijzig zelf niets.

  🧪 **Consumables:** (maandag) `tools/check_consumables.py` liep, maar alle 39 verzoeken gaven `403 Forbidden` van de agent-proxy (netwerkblok, geen inhoudelijk resultaat) — uitgeweken naar Exa met cache-buster `?nocache=20261214a` op elke `icyVeinsUrl` (uit `data/vault_stat_catalog.json`, `-stat-priority`→`-gems-enchants-consumables`). 27 van 39 specs volledig vergeleken op flask+combatpotion (eerste vermelding op de pagina tegen onze `best`-pick): **geen enkele nieuwe afwijking.** De drie al-bekende uitzonderingen (12 okt, drie bronnen nagekeken) blijven ongewijzigd: Unholy DK-flask, Protection Paladin-flask, Outlaw Rogue-combatpotion — op de Outlaw Rogue-flask ná, die nu wél gelijk is aan onze pick (geen afwijking meer, potion-regel was afgekapt dus niet herbevestigd). Enkele pagina's geven een conditionele keuze (Blood DK, Enhancement Shaman) — gemeld als ambiguïteit, niet als afwijking. 🔴 Zelfde patch-brede datumsprong als bij de kaarten: **alle 39 gelezen pagina's tonen nu "Last Updated: Nov 30, 2026" en "Patch 12.1.7"** tegenover de 12-okt-meting — volgens de eigen regel zou dit een hercontrole triggeren, maar de twee inhoudelijk herbevestigde uitzonderingen zijn zelf ongewijzigd, dus vermoedelijk een site-brede versie-republish zonder gerichte inhoudswijziging op die twee regels. Geen consumable-hotfix gevonden sinds 7 dec. **Niet volledig gecontroleerd (pagina afgekapt vóór de flask/potion-tekst, dus NIET als "actueel" te lezen):** Frost DK, Preservation Evoker, Arcane Mage, Fire Mage, Brewmaster Monk, Holy Paladin, Holy Priest, Shadow Priest, Assassination Rogue, Affliction/Demonology/Destruction Warlock (12 van 39). **[RAAKT ONS]** voor dezelfde 12.1.7-bevinding als bij de kaarten — mens beslist; ik wijzig zelf niets aan `data/consumables_wowhead.json` of de gegenereerde Lua.

  **[RAAKT ONS]** voor de patch-12.1.7-bevinding (actie voor een mens: her-check alle 40 `PlayCards.lua`-kaarten en alle 39 consumables-specs tegen 12.1.7 — geen van beide watchers heeft zelf een concrete tegenspraak in een regel gevonden, alleen dat de bron-datums verouderd zijn); **[RAAKT ONS NIET]** voor de Midnight/Forever-hotfixcontrole en het wapenadvies vandaag.

  — bron: curseforge.com API (`?nocache=20261214a`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261214a1 + /en-us/feed/world-of-warcraft?nocache=20261214a2 (via Exa) · bluetracker.gg/wow/?nocache=20261214a3 (via Exa) · docs/API_WATCH.md (build 71423, eigen repo, rechtstreeks gelezen) · icy-veins.com/wow/{blood,frost,unholy}-death-knight-pve-*-rotation-cooldowns-abilities, {havoc,vengeance,devourer}-demon-hunter-*, {balance,feral,guardian,restoration}-druid-*, devastation-evoker-*, retribution-paladin-* (allemaal `?nocache=20261214a`, via Exa) · method.gg/guides/shadow-priest(+/playstyle-and-rotation,+/introduction) (via Exa) · icy-veins.com/wow/<39 specs>-gems-enchants-consumables (`?nocache=20261214a`, via Exa, 5 batches) · `data/vault_stat_catalog.json`, `Modules/PlayCards.lua`, `data/consumables_wowhead.json` (rechtstreeks in de repo gelezen).

- [2026-12-15] 🟢 **Forever's nieuwe "Hotfixes - December 14, 2026" raakt geen van onze beweringen; Midnight blijft stil sinds 11 dec; geen open CurseForge-reactie.** Vandaag is dinsdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261215a`), tot en met de `pagination`-rij onderaan. **Geen open reacties (4 draadjes, `pagination.totalCount: 10`, identiek aan [2026-12-14]).** Alle vier staan ongewijzigd en ANSWERED (nieuwste bericht in elk draadje is van TwelveInchy zelf): esES/esMX-locale-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; verzoek `8090710`→keten tot `8095337`/`8092133`; user_wzws58uyvjrrp7kc's "uitzetten wat ik niet wil"-vraag `100105697`→`100105977`. Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws.** MEASURED, drie bronnen met cache-buster stemmen overeen: `news.blizzard.com/en-us/world-of-warcraft?nocache=20261215a1`, de feed-variant (`?nocache=20261215a2`) en een gerichte zoekopdracht op "Hotfixes December 2026 Midnight" vinden geen hotfixartikel na **"Hotfixes: December 11, 2026"** (de Talebound-tuning, al getoetst op [2026-12-12]) — geen nieuw artikel voor 12, 13, 14 of 15 dec. Verder alleen al bekende PTR-content (Astalor's Challenge-delve, "Eclipse and the Road Ahead for The Worldsoul Saga" — dat laatste is de PTR/roadmap-wacht's lane, een officiële datum voor 12.2 wordt daar al gelogd). Geen nieuwe live Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — nieuwe hotfix, zelf volledig gelezen (niet overgenomen uit een samenvatting).** `worldofwarcraft.blizzard.com/.../wow-forever-hotfixes-december-1-2026` (via Exa, met cache-buster, 15 dec) geeft het volledige "WoW: Forever Hotfixes - December 14, 2026"-blok plus de al bekende 11-dec- en 10-dec-blokken eronder (consistent met eerdere runs, geen cache-probleem). Per nieuw punt, getoetst tegen de HELE `Locales/`+`Modules/`-boom, niet alleen de Forever-bestanden:
  1. 📌 **Mage — Winter's Chill procraat wordt nu bepaald door Frostbolt's cast-tijd t.o.v. de maximale cast-tijd (i.p.v. een vaste kans), zonder dat het EFFECT van Winter's Chill zelf verandert.** MEASURED: onze enige teksten over Winter's Chill (`Modules/ForeverHowToPlay.lua:706` en de talentspiegeling, `Locales/ForeverHowToPlay_nlNL.lua:680`) noemen alleen "een talent op level 35" en wat de stacks doen (Cone of Cold-schade via `docs/forever/MAGE_ROLES_2026-11-17.md`, geen speler-zichtbare code) — geen enkele claim over procKANS of hoe die kans wordt berekend. Positieve controle, zelfde grepvorm: "Fingers of Frost" en "Cold Snap" in diezelfde bestanden komen wél terug, dus het patroon vindt wat er zeker staat. **[RAAKT ONS NIET]**
  2. 📌 **Hyjal Summit — "Underdusk Frenzies" (trash, melee-schade significant verlaagd).** MEASURED: `Underdusk` geeft 0 treffers in de hele `Locales/`+`Modules/`-boom. Onze Hyjal Summit-gids (`Modules/ForeverRaidGuideData.lua:189-274`) volgt alleen de 13 genoemde bazen (Bandalar t/m The Wild King); trash wordt nergens getrackt. Positieve controle, zelfde bestand: "Anara Chillwind" (:235) en "Chillhowl" (:127) — bazen die wél in de tabel staan — komen gewoon terug, dus de afwezigheid van "Underdusk" is gemeten, geen kapot patroon. Niets om tegen te spreken. **[RAAKT ONS NIET]**
  3. 📌 **The Barrow Deeps, Well of Sorrow — bugfix: spells konden niet gecast worden terwijl zowel Power Overwhelming als Clearcasting actief waren; apart in de Spells-sectie ook een exploit-fix die voorkomt dat Power Overwhelming buiten raid-instances wordt meegenomen.** MEASURED: onze eigen tip voor deze baas (`Locales/enUS.lua:7232` `FDG_BAR_4_D1` = "Puts Power Overwhelming on 3 players: free spells and more haste, but damage that keeps stacking up.", `:7233` D2, `:7235` T) noemt Clearcasting niet en claimt geen "kon niet casten"-bug — de tip zegt alleen wat de buff BEOOGT te doen, en dat klopt nu beter dan vóór de bugfix. Geen tegenspraak; de "kon niet casten"-bug bestond niet in onze tekst. `Modules/ForeverRaidGuideData.lua:142` (npc 259866, encounter 3483) bevestigt dat we deze baas tracken. ⚠️ Let op voor een mens: er bestaat ook een gewone levelquest "Power Overwhelming" (q=92489, Stormwind, `Modules/ForeverDungeonQuestsData.lua:96`) met dezelfde naam als deze baas-buff — twee verschillende dingen, geen van beide geraakt. **[RAAKT ONS NIET]**
  4. 📌 **Quests — Stormwind: Lady Katrana Prestor en Highlord Bolvar Fordragon blijven langer beschikbaar op "The True Masters" zolang "The Great Masquerade" actief is.** MEASURED: onze questketen-data voor "The True Masters" (`Modules/ForeverDungeonQuestsData.lua:47-52`, ook de esMX-variant `:513-516`) bevat alleen npc-id/kaart/coördinaten per stap, geen beschikbaarheids- of tijdvenster-claim. "Katrana Prestor" geeft zelf 0 treffers in de hele boom; positieve controle, zelfde query, zelfde scope: "Bolvar Fordragon" (haar mede-questgever op dezelfde quest) geeft wél 10 treffers (`:673,910,1014,1145,1323` + docs), dus de afwezigheid van Katrana Prestor is gemeten — we noemen haar gewoonweg nooit bij naam, wat geen tegenspraak oplevert, alleen een naam die ontbreekt. **[RAAKT ONS NIET]**
  5. 📌 **NPCs — Miranda Breechlock-dialooggarble-fix en extra bewakers bij de Summit of Eternity-flight point.** MEASURED: Miranda Breechlock staat bij ons alleen als naamtabel-regel voor writ-inlevering (`Modules/ForeverWritData.lua:226`, npc 11536), geen dialoogtekst; "Summit of Eternity" en "flight point" samen geven geen Hyjal-specifieke claim (`grep -rni "Summit of Eternity\|flight point"` → alleen generieke travel-routecode, geen tekst over deze specifieke flight point of bewakers). **[RAAKT ONS NIET]**
  6. 📌 **Items — de rework van raid-loot (ilvl + stats/utility op Barrow Deeps/Hyjal Summit/Onyxia's Lair) is vandaag door de blue-post/data-wachter al apart gevonden en als LIVE bevestigd** (commit `80ce82b`: ilvl 65→68/70/72, Hexcalibur `278661` bevestigd gewijzigd, Chillhowl's Dominion/Mature Black Dragon Sinew ongewijzigd). Dat is hun lane (nieuw FEIT), niet de mijne (tegenspraak-toetsing) — ik heb zelf alleen getoetst of een van onze eigen TEKSTEN een concreet ilvl- of statcijfer claimt voor deze items: `Modules/ForeverRaidGuideData.lua:95-99` (Onyxia-loot) en `:168-179` (Barrow Deeps-loot) bevatten alleen item-id's en rolindeling, geen ilvl- of statgetal in de code zelf (die commentaarregel ":174 ilvl 75" is een commentaar voor onszelf, geen speler-zichtbare tekst). Geen tegenspraak. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen van vandaag's trefwoorden ("Winter's Chill", "Frostbolt", "Underdusk Frenzies", "Well of Sorrow", "Power Overwhelming", "Clearcasting", "Katrana Prestor", "Bolvar Fordragon", "Breechlock", "raid loot", "item level") staat in `docs/forever/WAPENADVIES_FEITEN.md`'s eigen trefwoorden-/tabelinhoud (zelf nagelezen: alleen `FWADV_TWOHAND_FMT`, een generieke twee-hand-vs-één-hand-ilvl-verhouding, bevat "ilvl" — die claim gaat over een vaste verhouding tussen wapentypes bij GELIJK ilvl, niet over een specifiek item of de vandaag gemelde raid-loot-rework). Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261215a`, via Exa) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261215a1 + /en-us/feed/world-of-warcraft?nocache=20261215a2 (via Exa) · bluetracker.gg/wow/?nocache=20261215a3 (via Exa) · worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-1-2026 ("December 14, 2026"-blok, via Exa en web_search_exa, volledige tekst) · forums.blizzard.com "WoW Forever Raid Items Update Incoming" (Kaivax, via web_search_exa, incl. zijn "is now live"-reply) · docs/NEXT_SESSION.md niet aangeraakt (geen regel over Forever-content daarin) · `Modules/ForeverHowToPlay.lua`, `Locales/ForeverHowToPlay_nlNL.lua`, `Modules/ForeverRaidGuideData.lua`, `Locales/enUS.lua`, `Modules/ForeverDungeonQuestsData.lua`, `Modules/ForeverWritData.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-16] 🟢 **Niets dat een eigen bewering tegenspreekt — zowel Midnight (Omnium Folio/Nightfallen/Talebound, Dec 15) als Forever (pet-health/Healthstone/Writs/Touch of the Grave + de door de blue-post/data-wachter vandaag al gevonden verborgen 9e Barrow Deeps-baas Umbrinoth en de Watchers-rang Honored) leveren alleen nieuwe FEITEN of dekkingsgaten op, geen tegenspraak met een geshipte tekst; geen open CurseForge-reactie.** Vandaag is woensdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261216w`), tot en met de `pagination`-rij onderaan. **Geen open reacties (4 draadjes, `pagination.totalCount: 10`, identiek aan [2026-12-15]).** Alle vier staan ongewijzigd en ANSWERED (nieuwste bericht in elk draadje is van TwelveInchy zelf): esES/esMX-locale-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; het "shard-popup/3D-model uitzetten"-verzoek `8090710`→keten tot `8095337`/`8092133`; user_wzws58uyvjrrp7kc's "uitzetten wat ik niet wil"-vraag `100105697`→`100105977`. Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — nieuwe hotfix (Hotfixes: December 15, 2026), geen tegenspraak.** MEASURED, zelf gelezen in drie onafhankelijke, zelf opgehaalde bronnen met cache-buster (`news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261216cw`, `thewowdb.com/hotfixes/?nocache=20261216cw2`, `fullsendwow.com/changes/hotfixes?nocache=20261216cw3`) — alle drie geven dezelfde, volledige "Hotfixes: December 15, 2026"-tekst, nieuwer dan de tot en met [2026-12-15] verwerkte "December 11"-pagina. Getoetst tegen de HELE `Locales/`+`Modules/`-boom, niet alleen de voor de hand liggende bestanden:
  1. 📌 **Omnium Folio: schade-/genezingsrunes +200%, Rune of Empowerment 20%→50%.** MEASURED: `Modules/OmniumFolioData.lua:53-57` kent Rune of Empowerment (spell 1324888) en Rune of Critical Mass (1324904) alleen via spell-ID; `OMNIUM_RUNE_EMP_DESC`/`OMNIUM_RUNE_CRITMASS_DESC` (`Locales/OmniumFolio.lua:99-102` + ru/it/nl/de/fr-varianten, zelf nagelezen) noemen geen enkel percentage. Positieve controle, zelfde query, zelfde scope: "Omnium Folio" geeft 26 treffers — de afwezigheid van een getal is gemeten, geen zoekfout. Geen tegenspraak. **[RAAKT ONS NIET]**
  2. 📌 **Checked, kandidaat zonder trackingpunt.** "Fixed an issue that caused Nightfallen reputation to reset" — 0 treffers repo-breed op "Nightfallen" (positieve controle, zelfde run: "Omnium Folio" 26 treffers). MH heeft geen reputatie-tracker voor Nightfallen. **[RAAKT ONS NIET]**
  3. 📌 **Checked, kandidaat zonder trackingpunt.** Talebound: bij "extra life" krijgt de reviver 4 extra potions — 0 treffers op "extra life"/"Extra Life" (positieve controle, zelfde run: "Talebound" 7 treffers). Geen Talebound-trackingmodule. **[RAAKT ONS NIET]**
  4. Bewust overgeslagen als puur visueel of zonder getal/claim om tegen te toetsen: Mobog/Maernok/Tilywth-UI-highlights, de Darkhaven/Konrad-fix, Shadowbound Storybook (rij-verbod binnenshuis), het Winter Veil-rendier. Geen nieuwe Delves/Professions/Quests-tekst vandaag.

  **Forever:** nieuwe hotfix (15 dec) + Blizzards eigen bevestiging van de verborgen 9e Barrow Deeps-baas en de Watchers-rang (16 dec, blue post) — beide al apart gevonden door de blue-post/data-wachter vandaag (commit `443666c`); ik heb ze zelf herlezen en zelf tegen onze bestanden gelegd, niet van hen overgenomen. MEASURED, zelf gelezen (`1mw.io/en/news?nocache=20261216cw4`, volledige Dec 15/16-sectie):
  1. 📌 **Checked, kandidaten zonder trackingpunt.** Pet-health +25%, pet-auto-attack -20% (Hunter/Warlock-bug), Healthstone (alle rangen) +25%, Touch of the Grave (Undead) 5%→4% max-health + 25% meer genezing, Craftsman's Writs herzien tot eenmalige quests + 2 nieuwe eenmalige quests. MEASURED: `Modules/ForeverBlock_Warlock.lua`/`Modules/ForeverBlock.lua` kennen Healthstone alleen als spell-/item-ID voor de macroknop, geen genezingswaarde; 0 treffers op "Touch of the Grave" (positieve controle, zelfde run: "Healthstone" tientallen treffers) — geen trackingpunt voor deze racial. `Modules/ForeverWrits.lua:33` zegt zelf al "writs are one-time quests now (were daily)" — bevestigt de eerdere fix, spreekt niet tegen; de 2 nieuwe eenmalige quests hebben geen trackingpunt (`Modules/ForeverWritData.lua` is GENERATED zonder beloningsbedragen). **[RAAKT ONS NIET]**
  2. 🆕 **Verborgen 9e baas Umbrinoth in Barrow Deeps, door Blizzard zelf bevestigd als opzettelijk** (`us.forums.blizzard.com/en/wow/t/wow-forever-additional-raid-adjustments-december-16/2452302?nocache=20261216cw`, Kaivax, 16 dec: "The recently discovered Umbrinoth will not be adjusted. He's intended to be an optional challenge."). MEASURED: `Modules/ForeverRaidGuideData.lua:108-166` (G[3052].bosses) kent precies 8 bazen (Chillhowl t/m Sonya Darkhallow); onze eigen speler-tekst zelf nagelezen in `Locales/enUS.lua:7218-7223` (`FDG_BAR_INFO_DOOR`: "the last three bosses"; `FDG_BAR_INFO_BROOCH`: "the first five bosses"; `FDG_BAR_INFO_UNBEATEN`: snapshot van 10 dec) beweert nergens "er zijn maar 8 bazen in totaal" — blijft allemaal waar. Dekkingsgat, geen tegenspraak; de tabel heeft al `recheck = true` staan (regel 110). **[RAAKT ONS NIET]**
  3. 🆕 **De eigen "NO rank named (nobody knows it)"-code-opmerking bij de broche-deur is nu gemeten: Honored met The Watchers.** MEASURED: `Locales/enUS.lua:7221` (`FDG_BAR_INFO_DOOR`, speler-zichtbaar) zegt alleen "enough reputation with The Watchers" — geen getal, dus geen tegenspraak met "Honored". Alleen de code-comment op regel 118 (niet speler-zichtbaar) is nu achterhaald. Dekkingsgat. **[RAAKT ONS NIET]**
  4. 📌 **Checked, geen trackingpunt.** 250+ items omhoog in ilvl (Watchers-reputatieringen Warden's Signet of Ferocity/Brilliance/Resolve/Vigilance 65→70, tier-helmen 65-68→68-72, PvP-sets 65→68/70); Rank 14-wapens (High Warlord/Grand Marshal, ilvl 68, stats richting Stamina) alleen nog AANGEKONDIGD, niet bevestigd live. MEASURED: 0 treffers repo-breed op "Warden's Signet"/"Manaflare"/"Demonheart"/"Premier Warlord's" (positieve controle, zelfde run: "Chillhowl" 1 treffer) — geen trackingpunt voor Watchers-beloningen, tier- of PvP-vendorsets. `Modules/ForeverWeapons.lua:370` houdt terecht nog geen Rank 14-getal aan (nog niet live). **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen van vandaag's trefwoorden/claims ("Omnium Folio", "Nightfallen", "extra life", "Umbrinoth", Watchers-reputatie, "Warden's Signet", "Rank 14", "High Warlord", "Grand Marshal", "pet health", "Healthstone", "Touch of the Grave", "Craftsman's Writs") komt voor in `docs/forever/WAPENADVIES_FEITEN.md`'s eigen tabelinhoud of trefwoordenlijst (zelf nagelezen, 0 treffers voor "Rank 14"/"High Warlord"/"Grand Marshal" in dat bestand). Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261216w`, via Exa) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261216cw (via Exa, volledige feed, zelf gelezen) · thewowdb.com/hotfixes/?nocache=20261216cw2 (via Exa, volledige "December 15, 2026"-tekst) · fullsendwow.com/changes/hotfixes?nocache=20261216cw3 (via Exa, bevestigt dezelfde tekst) · 1mw.io/en/news?nocache=20261216cw4 (via Exa, volledige Forever Dec 15/16-sectie) · us.forums.blizzard.com/en/wow/t/wow-forever-additional-raid-adjustments-december-16/2452302?nocache=20261216cw (via Exa, Kaivax-post volledig gelezen) · docs/PTR_12.0.7_DATA.md regel 1243 (vandaag al door de blue-post/data-wachter geschreven, zelf herlezen, niet overgenomen) · docs/NEXT_SESSION.md niet aangeraakt (geen regel over Umbrinoth/Watchers-rang/Omnium-percentages daarin) · `Modules/OmniumFolioData.lua`, `Locales/OmniumFolio.lua`, `Modules/ForeverRaidGuideData.lua`, `Locales/enUS.lua`, `Modules/ForeverBlock_Warlock.lua`, `Modules/ForeverBlock.lua`, `Modules/ForeverWrits.lua`, `Modules/ForeverWritData.lua`, `Modules/ForeverWeapons.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-17] 🟢 **Geen tegenspraak: Midnight brengt niets nieuws (hotfixpagina blijft "December 15, 2026"), Forever's zware raid-nerf van 16 dec (22+ bazen, Barrow Deeps + Hyjal Summit + Onyxia) raakt geen enkele regel die wij over die bazen schrijven.** Vandaag is donderdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261217`), tot en met de `pagination`-rij onderaan. **Geen open reacties (4 draadjes, `pagination.totalCount: 10`, identiek aan [2026-12-16]).** Alle vier staan ongewijzigd en ANSWERED (nieuwste bericht in elk draadje is van TwelveInchy zelf): esES/esMX-locale-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; het "shard-popup/3D-model uitzetten"-verzoek `8090710`→keten tot `8095337`/`8092133`; user_wzws58uyvjrrp7kc's "uitzetten wat ik niet wil"-vraag `100105697`→`100105977`. Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-16].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/article/24315749/hotfixes-december-15-2026?nocache=20261217a` geeft nog steeds exact de "December 15, 2026"-tekst (Shadowbound Storybook, Omnium Folio-runes, Nightfallen-reputatie, Talebound/Darkhaven/Greenthistle Wood/Grove of the Night Court-visuals, Winter Veil-rendier) als nieuwste kop, byte voor byte gelijk aan wat op [2026-12-16] al getoetst is — geen Dec 16/17-sectie voor Midnight, dus geen cache-artefact (zou een OUDERE datum tonen, niet dezelfde). Bevestigd door de blue-post/data-wachter van vandaag zelf (commit `57badaf`, "Midnight zelf levert geen nieuw feit"). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — nieuwe hotfix (16 dec), volledig zelf gelezen, niet overgenomen uit een samenvatting.** `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-16-2026` (via web_search_exa, volledige tekst; topkop "WoW: Forever Hotfixes - December 16, 2026", nieuwer dan de t/m [2026-12-16] verwerkte "December 15, 2026") bevat een grote nerf-ronde voor zo goed als elke baas in The Barrow Deeps, Hyjal Summit en Onyxia's Lair (gezondheid/schade omlaag, een paar mechaniek-wijzigingen) plus een Fury Warrior-bugfix, een "Snowballs"-itemregel en de Hyjal Berries/"In Dreams"-feiten die de blue-post/data-wachter vandaag al apart heeft vastgelegd (commit `57badaf`) — die zijn hún lane (nieuw FEIT), hier getoetst ik ZELF of ze een eigen tekst tegenspreken. Getoetst tegen de HELE `Locales/`+`Modules/`-boom, niet alleen de voor de hand liggende bestanden:
  1. 📌 **Mechaniek-schrappingen gecontroleerd op tegenspraak, geen enkele raakt een eigen claim.** Vier punten in de hotfix maken een mechaniek onmogelijk waar wij, als we er iets over zeiden, het tegenovergestelde zouden claimen: "Crystal Revenants are now immune to crowd control" (Barrow Deeps-trash), "Hungering Felhounds are no longer able to be Subjugated or Feared" (Barrow Deeps-trash), "Tracker Stillwind can no longer Thrash" + "no longer casts Biting Chill" (Hyjal Summit), "Lady Starsong's Astral Influence, Starsurge, and Arcane Wrath are no longer able to be avoided by breaking line of sight" (Council of Thorns) en "Nythus the Dreambound's Crushing Brambles can no longer be stunned" (Hyjal Summit). MEASURED: "Crystal Revenant", "Hungering Felhound", "Crushing Brambles" en "Lady Starsong" geven 0 treffers in de hele `Locales/`+`Modules/`-boom; "Thrash" en "Biting Chill" geven ook 0 treffers bij Tracker Stillwind (`Modules/ForeverRaidGuideData.lua:283`, geen `does`-tiplijst voor die baas). Positieve controle, zelfde query, zelfde scope: "Nythus" geeft wél treffers (`Modules/ForeverRaidGuideData.lua:214,216,303`, `Locales/enUS.lua:7332-7333`) — het patroon vindt dus wat er zeker staat. Onze enige Nythus-tip (`FDG_HY_12_D2` = "When he wakes from the dream (Dreamless Waking), Nythus is stunned and takes double damage.") gaat over een ANDER mechaniek (de boss stunt zichzelf tijdens Dreamless Waking) dan Crushing Brambles (een los object/add) — geen tegenspraak, een andere stun. Onze Council of Thorns-tips (`FDG_HY_11_D1`-`D5`) noemen alleen Elder Sendariel (Hurricane), Mave Whisperwind (Tranquility) en Baelin Ashleaf (Tiger's Fury) — Lady Starsong zelf komt in onze speler-tekst nergens voor, alleen in een code-comment (`Modules/ForeverRaidGuideData.lua:293`). **[RAAKT ONS NIET]**
  2. 📌 **Checked, kandidaat zonder trackingpunt.** Elder Minderel's "Huntress Glaives" springt nu naar 2 doelen (was 4) en een rits andere getalswijzigingen op die baas (Lucent Beam, Blackthorne Sentinel, enz.). MEASURED: onze enige tip voor Elder Minderel (`FDG_HY_9_D1`, "Ala'ro is on your side but is being drained. Heal him back to full...") noemt geen van deze sub-mechanieken — geen tegenspraak, alleen een bestaand dekkingsgat (consistent met eerdere runs over deze baas). **[RAAKT ONS NIET]**
  3. 📌 **Checked, kandidaat zonder trackingpunt.** Fury Warrior: "Enrage now gives you a 30%/100% chance..." is een bugfix van de al op [2026-12-16] genoemde Dec 15-aankondiging (niet nieuw vandaag qua class-tuning zelf, de FIX is nieuw). Classes/spec-tuning valt buiten deze wacht's lane (Delves/Professions/Quests/Dungeons&Raids/Items); de wekelijkse kaartencontrole (maandag) dekt "hoe speel je een spec". Vandaag is donderdag, dus geen kaartencontrole. **[RAAKT ONS NIET]**
  4. Bewust overgeslagen: alle pure gezondheid-/schadepercentages zonder nieuwe drempel of mechaniek-wijziging (tientallen regels, Chillhowl t/m Onyxia) — wij claimen nergens een concreet schade- of HP-cijfer voor deze bazen, dus niets om tegen te toetsen. Hyjal Berries-dropbron en de "In Dreams"-questfix: geen tegenspraak met iets dat wij claimen (geen bestaand MH-trackingpunt voor een dropbron of die questketen), al apart vastgelegd door de blue-post/data-wachter (commit `57badaf`).

  ⚔️ **Wapenadvies:** MEASURED — "Mortal Strike now deals 150% Weapon damage (was 100%)" (Dec 15-sectie, al bekend) is een schadepercentage, geen wijziging aan de wapen-SNELHEID-claim die `FWADV_WAR_2` maakt ("Mortal Strike, Overpower, Slam voegen één wapenslag toe → langzaam wapen", `docs/forever/WAPENADVIES_FEITEN.md:46`) — geen tegenspraak. Verder geen van vandaag's trefwoorden ("Crystal Revenant", "Hungering Felhound", "Tracker Stillwind", "Lady Starsong", "Nythus", "Elder Minderel", "Enrage", "Hyjal Berries") in het register zelf, behalve "Warrior" generiek (al bekend, zie boven). Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261217`, via Exa) · news.blizzard.com/en-us/article/24315749/hotfixes-december-15-2026?nocache=20261217a (via Exa, zelf gelezen) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-16-2026 (via web_search_exa, volledige tekst, zelf gelezen) · docs/PTR_12.0.7_DATA.md commit `57badaf` (vandaag al door de blue-post/data-wachter geschreven, zelf herlezen, niet overgenomen) · docs/NEXT_SESSION.md niet aangeraakt (geen regel over deze bazen/mechanieken daarin) · `Modules/ForeverRaidGuideData.lua`, `Locales/enUS.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-18] 📌 **Eén echte vondst: onze eigen "Clashes with Moonkin Aura"-regel voor Camp Chair bleek precies de bug te beschrijven die Forever's hotfix van vandaag (17 dec-sectie) repareert — en noemt Leader of the Pack niet, die blijkens diezelfde hotfix óók clasht.** Verder niets dat een eigen tekst tegenspreekt. Vandaag is vrijdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261218`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-17]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED).** Nieuwste bericht in het hele logboek is van `user_wzws58uyvjrrp7kc` op 2026-12-11 10:03 UTC, beantwoord door `twelveinchy` 2026-12-11 11:41 UTC — ouder dan vandaag, dus geen nieuw draadje sinds gisteren. Geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-16].** MEASURED, zelf gelezen met cache-buster: zowel `news.blizzard.com/en-us/world-of-warcraft?nocache=20261218` als `worldofwarcraft.blizzard.com/en-us/content-update-notes` tonen nog steeds "Hotfixes: December 15, 2026" als nieuwste Midnight-artikel ("2 dagen geleden"); positieve controle dat dit geen cache is: dezelfde pagina's tonen wél een nieuwere "WoW: Forever Hotfixes - December 17, 2026" bovenaan — de pagina is dus vers, Midnight heeft gewoon niets nieuws. Die Dec 15-hotfix (Omnium Folio, Nightfallen-reputatie, Talebound) is al getoetst op [2026-12-16]. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**
  (Buiten mijn opdracht, alleen genoemd voor de volledigheid: "Take up Astalor's Challenge in Midnight Season 3 Delves" en "The WoW: Forever Hardcore Ruleset Goes Live February 4" zijn PTR/aankondigingen — dat is `docs/PTR_12.1_WATCH.md`'s lane, vandaag al apart gelogd.)

  **Forever — nieuwe hotfix-sectie "December 17, 2026", volledig zelf gelezen (niet uit een samenvatting).** `worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-17-2026?nocache=20261218b`, rechtstreeks via Exa, twee keer gefetcht om de datumgrens te zien: de "December 17, 2026"-sectie eindigt letterlijk waar "December 16, 2026" begint, dus wat hieronder staat is NIEUW sinds de Dec 16-sectie die [2026-12-17] al verwerkt heeft (Hyjal Berries-dropbron en de "In Dreams"-questfix horen bij de ÁL VERWERKTE Dec 16-sectie, niet bij vandaag — die twee laat ik hier dus terecht weg). Getoetst tegen de HELE `Locales/`+`Modules/`-boom:
  1. 🔴 **Camping: `ForeverHowToPlay.lua:42-43` ("Skinning: Camp Chair = critical strike chance. Clashes with Moonkin Aura.") beschrijft precies de bug van vandaag.** Hotfix: "Fixed an issue where Leader of the Pack and Moonkin Aura were stacking with the Camp Chair camping buff" — dus tót vandaag stapelden ze wél (de bug), in plaats van te "clashen" zoals onze regel al die tijd beweerde. Onze regel was dus de hele tijd de *bedoelde* staat, niet de *live* staat, zonder dat we dat konden weten; vanaf vandaag is hij weer waar in de praktijk. MEASURED: regel 42 ("you cannot have a camp buff and the class buff named below at the same time") is het algemene principe, regel 43 de Skinning-rij specifiek. Positieve controle, zelfde bestand: de overige acht "Clashes with …"-rijen (Sharpening Wheel/Strength of Earth, Incense Candle/Arcane Intellect, enz., regels 44-51) bestaan en zijn ongewijzigd — het patroon vindt dus wat er zeker staat, dit is geen kapotte grep. **Extra:** de hotfix noemt ook **Leader of the Pack** als derde stapelende buff bij Camp Chair; onze regel 43 noemt alleen Moonkin Aura, niet Leader of the Pack. Of dat een dekkingsgat is (misschien clashen beide Feral-buffs met Camp Chair) of dat Leader of the Pack een ander effect geeft dat toevallig ook stapelde, kan ik niet META/afleiden uit de hotfix-tekst alleen — INFERRED, met opzet niet opgelost. **[RAAKT ONS]** — voor een mens: in-game checken of Leader of the Pack ook genoemd moet worden op regel 43 (en de vertalingen in `Locales/ForeverHowToPlay_<code>.lua`).
  2. 📌 **Checked, geen tegenspraak.** Barrow Deeps: spookachtige Fallen Warden bij de Winterspring-ingang (release-punt na dood in de raid) — onze `FDG_BAR_INFO_WAYS`/`FDG_BAR_INFO_BLACKMAW` (`Locales/enUS.lua:7228-7229`) claimen alleen de twee manieren naar binnen, niets over een release-mechaniek; dekkingsgat, geen tegenspraak. Conqueror of the Deeps-credit-bugfix (Del'lynar/Sonya): wij claimen nergens iets over vault/achievement-credit per baas. MEASURED. **[RAAKT ONS NIET]**
  3. 📌 **Checked, geen tegenspraak.** Hyjal Summit: Elder Minderel ("Healing Ala'ro will now begin the encounter" — encounter-start-bugfix) klopt met onze enige tip `FDG_HY_9_D1` (`Locales/enUS.lua:7317`, "Heal him back to full: then you can attack Elder Minderel") — die beschrijft het mechaniek zelf, niet de precieze starttrigger, dus geen tegenspraak. Council of Thorns en Anara Chillwind krijgen een reset-bugfix (geen van onze tips claimt iets over resetten). Nythus: de Crushing Brambles-schadewijziging van "gisteren" (16 dec) is teruggedraaid; Wild King: 60% bleek een typefout, bedoeld was 40%. Beide zijn kale schade-/gezondheidscijfers die onze tips (`FDG_HY_12_T`, `FDG_HY_13_T`) niet noemen — regel uit `docs/WATCHER_FOREVER.md`: "bare damage percentages do not count". MEASURED. **[RAAKT ONS NIET]**
  4. 📌 **Checked, content waar wij niets over zeggen.** Professions (herbs per node +100%, 1-3% bonus Black Lotus-kans op hoge-niveau-kruiden, mana potions 2× vaker, 8 kookrecepten niet langer BoP, Formula: Enchant Bracer - Agility niet langer BoP, Pattern: Pants of Conviction quest-vereiste gecorrigeerd), Quests (Archmage Xylem start de writ-quest "Potion of Demonslaying" niet langer zelf — "intended to come from the writ itself"), Mounts (Venomhide Ravasaur: Raptor Riding niet langer nodig, cast-tijd 3s), Items (Darkmoon Card: Heroism-bugfix), Holidays (Winter Veil-hoeden/Revelers): gegrept op elk van deze namen (recepten, "Enchant Bracer", "Pants of Conviction", "Archmage Xylem", "Demonslaying", "Darkmoon Card", "Venomhide Ravasaur") in `Modules/`, `Locales/enUS.lua` en `docs/forever/` — de enige écht relevante treffer is `Modules/ForeverWritData.lua:141`, en die noemt npc 8379 (Xylem) als *customer* (inlever-NPC) voor de writ, niet als start-NPC (de bestandsheader zegt al dat de writ-ITEM de daily start) — dat BEVESTIGT ons model, spreekt niet tegen. `Modules/ForeverMountData.lua:109` (Venomhide Ravasaur, `needs = 0`, gegenereerd 24 nov build 71091) klopt toevallig al met de NIEUWE toestand (geen Raptor Riding-vereiste); of dat toeval is of dat onze snapshot de wijziging al had, kan ik niet AFLEIDEN — vermeld voor de zekerheid, lage impact. Alle overige termen: 0 relevante treffers. MEASURED. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen van vandaag's trefwoorden uit de Dec 17-sectie (Camp Chair, Moonkin Aura, Leader of the Pack, Arcane Wrath, Eureka!, Arcane Subtlety, Counterspell, Rain of Fire, Haste, Venomhide Ravasaur) staat in `docs/forever/WAPENADVIES_FEITEN.md`'s trefwoordenlijst, behalve geen enkele letterlijk — de Mage/Warlock-fixes gaan over talent-interacties en Haste-scaling, niet over wapens/wand/vorm/ammo. Zelf nagekeken dat `Modules/ForeverBlock_Mage.lua`, `Modules/ForeverTalentNext.lua` en `Modules/ForeverBlock_Warlock.lua` niets claimen over die specifieke interacties (Arcane Subtlety staat er alleen als talentnaam in de boom, zonder bewering). Geen wijziging aan het register.

  — bron: curseforge.com API (`?nocache=20261218`, via Exa, zelf gelezen) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261218 (via Exa, zelf gelezen) · worldofwarcraft.blizzard.com/en-us/content-update-notes (via web_search_exa) · worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-17-2026?nocache=20261218b (via Exa, twee fetches, volledige Dec 17-sectie zelf gelezen tot aan de Dec 16-kop) · docs/NEXT_SESSION.md niet aangeraakt (geen regel over Camp Chair/Leader of the Pack daarin) · `Modules/ForeverHowToPlay.lua`, `Modules/ForeverRaidGuideData.lua`, `Modules/ForeverWritData.lua`, `Modules/ForeverMountData.lua`, `Locales/enUS.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-19] 📌 **Geen tegenspraak in de Dec 18-hotfix; wél één dekkingsgat voor het gloednieuwe `ForeverWinterVeil.lua`: Blizzard noemt een Wonderform-operator in Powderfuse Port (Riverglades), een locatie die nergens in dat bestand voorkomt.** Vandaag is zaterdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261219`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-18]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED).** Het nieuwste bericht in het hele logboek blijft `user_wzws58uyvjrrp7kc`'s vraag van 2026-12-11 10:03:22 UTC (epoch 1796983402454), beantwoord door `twelveinchy` om 11:41:30 UTC (epoch 1796989290485) — zelfde millisecond-tijdstempels als op [2026-12-18] al gelogd, dus geen nieuw draadje, en geen cache-probleem (de tijdstempels kloppen zelf tegen 2026-12-11, niet tegen een oudere datum). Geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-16].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/world-of-warcraft?nocache=20261219` toont nog steeds "Hotfixes: December 15, 2026" als nieuwste Midnight-artikel. Positieve controle tegen cache: dezelfde pagina toont bovenaan wél een verse "WoW: Forever Hotfixes - December 18, 2026" (nieuwer dan de Dec 17-kop die [2026-12-18] al zag) — de pagina is dus vers, Midnight heeft gewoon niets nieuws te toetsen. Ook bevestigd door de blue-post/data-wachter en de API-wachter van vandaag (commits `4d211fa`/`f07aa25`), die beiden hetzelfde "Midnight blijft stil sinds 15 dec" melden. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — nieuwe hotfix-sectie "December 18, 2026", volledig zelf gelezen (niet uit een samenvatting).** `worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261219b`, rechtstreeks via Exa, de hele sectie tot aan de "December 17, 2026"-kop (die [2026-12-18] al verwerkt heeft). Getoetst tegen de HELE `Locales/`+`Modules/`-boom:
  1. 📌 **Camping — al gevonden door de API-wachter van vandaag, niet opnieuw als eigen vondst gemeld.** De hotfix verfijnt gisterens "clash"-fix: een camp-buff gaat niet meer *verloren* bij een classbuff, maar zakt naar 0 en komt terug zodra de classbuff wegvalt (Blizzards eigen voorbeeld is letterlijk onze eigen regel 46, "Mana Well … Clashes with Blessing of Wisdom"). Dat is precies wat de API-wachter vandaag al als [MOET GEFIKST] #1 meldt voor `Modules/ForeverHowToPlay.lua:42-51` + `Locales/ForeverHowToPlay_nlNL.lua:27` (commit `f07aa25`) — ik heb de hotfix zelf herlezen en kom tot dezelfde conclusie, geen aanvullende content-vondst hier. **[RAAKT ONS]** (al gemeld, zie API_WATCH.md).
  2. 📌 **Checked, geen tegenspraak.** Dungeons and Raids: Blackmaw Hold ("The Reliquary of Tyr" quest-item nu door meerdere groepsleden te lootbaar) — wij claimen alleen de ingangscoördinaten van Blackmaw Hold (`FDG_BAR_INFO_BLACKMAW`, `Locales/enUS.lua:7232`), niets over quest-item-loot. Gadgetzan (spells gedragen niet langer onvoorspelbaar): geen van onze bestanden noemt Gadgetzan-spelgedrag. Mauraudon: "Shadowshard Fragments now drop for all members of a group" — dit is dezelfde hotfix-regel die de blue-post/data-wachter vandaag al aan onze quests 7070/7068 koppelde (commit `4d211fa`); ik heb zelf `Modules/ForeverDungeonQuestsData.lua:288,296` gelezen en die bevatten alleen gever/locatie, niets over loot-aantal-per-speler — een nieuw FEIT, geen tegenspraak, dat is hún terrein niet het mijne. The Barrow Deeps/Sonya Darkhallow: "stuck in combat in de Seat of the Raven" en "Cache of the Wardens niet langer locked" — `Seat of the Raven` en `Cache of the Wardens` geven **0 treffers** in onze hele `Locales/`+`Modules/`-boom; positieve controle in dezelfde scope: `FDG_BAR_INFO_*` bestaat met 7 andere regels (`Locales/enUS.lua:7231-7237`, incl. de Sonya Darkhallow-regel op 7235) — het patroon vindt dus wat er zeker staat, dit is gemeten afwezigheid, geen kapotte grep. MEASURED. **[RAAKT ONS NIET]**
  3. ⚠️ **Nieuw dekkingsgat (geen tegenspraak, wel een hiaat), voor het nog-in-opbouw `Modules/ForeverWinterVeil.lua` (sinds 16-18 dec, Robs eigen "Begin maar met maken zover je kan").** Holidays: "The goblins of Powderfuse Port have fixed their Winter Wonderform, begrudgingly allowing people to transform into winter helpers once again." Ons bestand heeft precies één Wonderform-operator (`P.operator`, npc 15732, map 1453 Stormwind, `Modules/ForeverWinterVeil.lua:52`) en noemt zelf als OPEN punt dat "de Horde geen pin heeft voor stap 1" (regel 17). Powderfuse Port is MEASURED (via search, niet zelf in-game, drie onafhankelijke bronnen: `warcraft.wiki.gg/wiki/Powderfuse_Port`, `wowfwiki.com/wiki/Powderfuse_Port`, `icy-veins.com/wow-forever/powderfuse-reputation-guide`, alle drie gelezen met `nocache=20261219`-achtige verse fetch) een **neutrale** goblinhaven in Riverglades (level ~38, beide facties), dus niet per se "de" ontbrekende Horde-pin — dat zou AFLEIDING zijn, niet MEASURED, dus laat ik die koppeling bewust open. Wat wél MEASURED is: er bestaat minstens één Wonderform-locatie die in ons bestand helemaal niet voorkomt. Geen coördinaten overgenomen (community-bronnen zijn kandidaten, geen bewijs — CLAUDE.md); dit is voor `mh-research`, niet voor mij om te fixen. **[RAAKT ONS]** — voor een mens/onderzoeker: Powderfuse Port meenemen in de volgende WinterVeil-onderzoeksronde.
  4. 📌 **Checked, geen tegenspraak.** Items: "Fixed a bug preventing some creature-specific Attack Power set bonuses from correctly affecting Ranged Attack Power" — dit gaat over item-SET-bonussen tegen specifieke creature-types, niet over de algemene AP→RAP-omzetting die wij wél claimen (`Modules/ForeverMainStats.lua:69`, "green '+Attack Power' also gives ranged attack power … the item-AP enchant spells"); andere mechaniek, geen tegenspraak. Mounts: Apprentice Riding nu gratis bij vier NPC's voor paladins/warlocks na hun levelquest — al gevonden en gemeld door de API-wachter van vandaag als [MOET GEFIKST] #2 (`Locales/enUS.lua:6643/6644/6646` + `Modules/ForeverHowToPlay.lua:464`, commit `f07aa25`); zelf nagekeken dat de andere Apprentice Riding-vermelding in onze code (`Modules/ForeverClassQuests.lua:2264-2271`, "Learning to Ride", 100g/90g) een ANDERE quest is (het generieke level-40-mount-pad, niet de paladin/warlock-klassequest), dus geen extra plek om te fixen — geen aanvullende vondst. MEASURED. **[RAAKT ONS]** (al gemeld, zie API_WATCH.md).

  ⚔️ **Wapenadvies:** MEASURED — geen van vandaag's trefwoorden uit de Dec 18-sectie (Camping, Iron Will, Blackmaw Hold, Gadgetzan, Mauraudon, Sonya Darkhallow, Seat of the Raven, Cache of the Wardens, Powderfuse Port, Winter Wonderform, Attack Power/Ranged Attack Power, Apprentice Riding) staat letterlijk in `docs/forever/WAPENADVIES_FEITEN.md`'s trefwoordenlijst, op "attack power" na — en die ene treffer gaat over een creature-specifieke item-set-bonus, niet over de wapen-/vorm-/ammo-claims waar het register over gaat (zie punt 4 hierboven). Geen wijziging aan het register.

  — bron: curseforge.com API (`?nocache=20261219`, via Exa, zelf gelezen) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261219 (via Exa, zelf gelezen) · worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261219b (via Exa, volledige Dec 18-sectie zelf gelezen tot aan de Dec 17-kop) · warcraft.wiki.gg/wiki/Powderfuse_Port, wowfwiki.com/wiki/Powderfuse_Port, icy-veins.com/wow-forever/powderfuse-reputation-guide (via Exa/web_search_exa, candidate-bronnen voor Powderfuse Port) · docs/API_WATCH.md commit `f07aa25` en docs/PTR_12.0.7_DATA.md commit `4d211fa` gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle · `Modules/ForeverHowToPlay.lua`, `Modules/ForeverDungeonQuestsData.lua`, `Modules/ForeverWinterVeil.lua`, `Modules/ForeverMainStats.lua`, `Modules/ForeverClassQuests.lua`, `Locales/enUS.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-20] 🟢 **Niets nieuws: geen nieuwe Midnight- of Forever-hotfix sinds respectievelijk [2026-12-16]/[2026-12-19]; geen open CurseForge-reactie.** Vandaag is zondag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261220c`). **Geen open reacties** (`pagination.totalCount` 10, identiek aan [2026-12-19]; dezelfde 4 draadjes, zelfde millisecond-tijdstempels — nieuwste bericht blijft `user_wzws58uyvjrrp7kc`'s vraag van 11 dec (epoch 1796983402454), beantwoord door `twelveinchy` dezelfde dag (epoch 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-16].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/world-of-warcraft?nocache=20261220c` toont nog steeds "Hotfixes: December 15, 2026" als nieuwste Midnight-hotfixartikel. Positieve controle tegen cache: dezelfde pagina toont bovenaan wél een verse "WoW: Forever Hotfixes - December 18, 2026"-kop en nieuwere newsitems tot en met 18 dec — de pagina is dus vers, Midnight heeft gewoon niets nieuws te toetsen. Bevestigd door zowel de blue-post/data-wachter als de API-wachter van vandaag (`docs/PTR_12.0.7_DATA.md` en `docs/API_WATCH.md`, beide entries [2026-12-20]), die onafhankelijk hetzelfde melden. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — geen nieuwe hotfixpost sinds [2026-12-18], al vastgesteld.** Dezelfde cache-check hierboven bevestigt dit (de featured-sectie toont "WoW: Forever Hotfixes - December 18, 2026" als nieuwste, geen Dec 19/20-post). De blue-post/data-wachter van vandaag bevestigt dit onafhankelijk met vier extra bronnen op dezelfde datum. Wél twee FEITEN die de data-wachter vandaag al vond — zelf tegen onze bestanden gelegd, niet als eigen vondst herhaald:
  1. 📌 **Checked, geen tegenspraak.** De data-wachter vond 11 nieuwe level-60 epics in de clientbestanden (build 71542), waaronder **Left/Right Tusk of Umbrinoth** (trinket) en **Quel'Shalla, the Perfect Darkness**. Zelf nagekeken: `Modules/ForeverRaidGuideData.lua:126-138` kent Umbrinoth alleen als info-regel (`FDG_BAR_INFO_UMBRINOTH`, `FDG_BAR_INFO_UMBRINOTH_HOW`) zonder lootregels, met npc-id expliciet in commentaar als "NOT known" vermeld — er staat dus geen bewering over loot die deze items tegenspreken, alleen hetzelfde dekkingsgat dat de data-wachter al benoemt. MEASURED, zelf in `Modules/ForeverRaidGuideData.lua` gelezen. **[RAAKT ONS NIET]** (voor het FEIT zelf: zie `docs/PTR_12.0.7_DATA.md`).
  2. 📌 **Checked, geen tegenspraak.** De Warrior-tuningronde (Mortal Strike 100%→150%, Spearing Strike, Enrage, Iron Will) die de data-wachter vandaag aan de vaste Dec 15-hotfixpagina koppelde: zelf `Modules/ForeverWeapons.lua:370-372` herlezen — `FWADV_WAR_2` + het commentaarblok claimen over Mortal Strike alleen het mechanisme ("voegt een wapenslag toe, langzaam wapen beter", spell 12294), geen schadepercentage, dus de 100%→150%-wijziging raakt geen bestaande regel. "Iron Will", "Enrage" en "Spearing Strike" staan niet als eigen trefwoord in `docs/forever/WAPENADVIES_FEITEN.md` (0 treffers; positieve controle in dezelfde grep-run geslaagd op "Mortal Strike", 1 treffer) — ook daar dus niets om tegen te toetsen. MEASURED.

  ⚔️ **Wapenadvies:** geen eigen trefwoord-hit vandaag buiten punt 2 hierboven (Mortal Strike), die al als "geen tegenspraak" vaststaat.

  — bron: curseforge.com API (`?nocache=20261220c`, via Exa, zelf gelezen) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261220c (via Exa, zelf gelezen) · docs/API_WATCH.md en docs/PTR_12.0.7_DATA.md, beide [2026-12-20]-entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle · `Modules/ForeverRaidGuideData.lua`, `Modules/ForeverWeapons.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-21] 🃏🧪 **Vandaag maandag: geen nieuwe Midnight- of Forever-hotfix sinds respectievelijk [2026-12-16]/[2026-12-19] (bevestigd door alle drie de andere wachters van vandaag — nul-dag); geen open CurseForge-reactie. Wel een eigen vondst bij de wekelijkse kaartencontrole: Wowhead deed, net als Icy Veins op 30 nov, een patch-brede herschrijving (nu 17 dec) — de inhoud klopt nog steeds, alleen onze eigen `source`-datums lopen erop achter.**

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261221`). **Geen open reacties** (`pagination.totalCount` 10, identiek aan [2026-12-20]; dezelfde 4 draadjes, zelfde millisecond-tijdstempels — nieuwste bericht blijft `user_wzws58uyvjrrp7kc`'s vraag van 11 dec (epoch 1796983402454), beantwoord door `twelveinchy` dezelfde dag (epoch 1796989290485)). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-16].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/world-of-warcraft?nocache=20261221` toont nog steeds "Hotfixes: December 15, 2026" als nieuwste Midnight-hotfixartikel. Positieve controle tegen cache: dezelfde pagina toont bovenaan wél een verse "WoW: Forever Hotfixes - December 18, 2026"-kop, een "WoW Weekly"-artikel van 18 dec en een "Holiday Savings"-artikel van 17 dec — de pagina is dus vers, Midnight heeft gewoon niets nieuws te toetsen. Bevestigd door de API-, PTR/roadmap- en blue-post/data-wachter van vandaag (commits `e85fa25`/`461b5c1`/`4168d2b`), die onafhankelijk hetzelfde "nul-dag" melden. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — niets nieuws sinds [2026-12-19].** Dezelfde fetch hierboven bevestigt dit: "WoW: Forever Hotfixes - December 18, 2026" blijft de nieuwste featured Forever-hotfixpost, geen Dec 19/20/21-sectie. Bevestigd door de blue-post/data-wachter van vandaag met vier onafhankelijke bronnen (wago.tools, bluetracker.gg, thewowdb.com, fullsendwow.com). **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** geen nieuwe klassen- of wapentekst vandaag bij Midnight of Forever om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen (geen hotfix, geen class-tuning). Niets gewijzigd aan het register.

  🃏 **Kaarten:** (maandag, dus deze sectie hoort erbij) Vorige maandagronde [2026-12-14] vond dat Icy Veins patch-breed naar "30 Nov 2026" was gesprongen; onze `source`-velden in `Modules/PlayCards.lua` zijn dat intussen (door een mens, niet door mij) al bij — alle 40 nu "Icy Veins 30 Nov". Vandaag dus eerst de datums herchecken, zoals de opdracht vraagt.
  1. ✅ **Icy Veins: alle 40 specs gecheckt, datum ongewijzigd.** MEASURED, alle 40 rotatiepagina's zelf gelezen (`icy-veins.com/wow/<spec>-pve-<role>-rotation-cooldowns-abilities?nocache=20261221`, via Exa, 5 batches van 8): stuk voor stuk nog steeds **"Last Updated: Nov 30, 2026"**, identiek aan ons eigen `source`-veld. Niets om te vergelijken — "guide updated, card still right" geldt hier niet eens, want de guide is zelf niet bijgewerkt sinds de vorige meting.
  2. 🔴 **Wowhead: patch-brede herschrijving ontdekt (17 dec), niet eerder gelogd.** MEASURED, 3 van de 40 Wowhead-rotatiepagina's zelf gelezen (Assassination Rogue, Blood Death Knight, Balance Druid — alledrie gekozen als specs met de oudste `source`-datum, 8 dec resp. 13 okt): alle drie tonen nu **"Updated: 2026/12/17"**, tegenover onze genoteerde 8 dec/13 okt/13 okt. Dit is exact hetzelfde patroon als Icy Veins op 30 nov ([2026-12-14]) — een site-brede versie-republish, geen gerichte contentwijziging per se. Inhoud wél vergeleken, geen tegenspraak gevonden: Assassination Rogue's nieuwe prioriteit (Deathstalker: Garrote→Shiv on cooldown→Mutilate→Envenom bij Darkest Night→Rupture→Vanish+Garrote met Deathmark→Deathmark→Kingsbane→Envenom) klopt met `PLAYCARD_259_HERO1` (Shiv on cooldown) en `_S4` (Envenom bij Darkest Night op volle Combo Points); Blood DK's Deathbringer-prioriteit (Death Strike boven 75 RP, 5+ Bone Shield-charges, Reaper's Mark→Dancing Rune Weapon, Blood Boil tijdens DRW) klopt met `PLAYCARD_250_S1`/`_S2`/`_HERO2` (onze kaart zegt "boven 70", Wowhead "boven 75" — Wowhead noemt dit zelf "an arbitrary breakpoint... adjust as you see fit", dus geen echte tegenspraak, een vrije keuze); Balance Druid's Elune's Chosen/Keeper-prioriteiten kloppen met `PLAYCARD_102_S1`-`_S5`/`_HERO1`/`_HERO2`, inclusief de AoE-drempel "4+ doelen: Starfire i.p.v. Wrath" (`_AOE`). **Guide updated, card still right — voor deze 3.** Niet datum-gecheckt op Wowhead: de overige 37 specs. **[RAAKT ONS]** — mens beslist of alle 40 `source`-Wowhead-datums naar 17 dec moeten, en of de resterende 37 ook inhoudelijk gecheckt worden; ik wijzig zelf niets.
  3. 📌 **Method.gg: losse updates op individuele specs, geen tegenspraak.** MEASURED, 3 van de 40 Method-pagina's zelf gelezen (gekozen als de oudste `source`-datums): Devastation Evoker nu "Last Updated: 7th Dec, 2026" (was 16 okt) — rotatie (Deep Breath→Dragonrage→Fire Breath/Eternity Surge rank 1→Disintegrate-chain, AoE-drempel "4 of meer: Pyre") klopt met `PLAYCARD_1467_S1`-`_S4`/`_AOE`/`_HERO1`; Holy Priest blijft "10th Dec, 2026" (gelijk aan onze eigen datum, dus niets te vergelijken); Assassination Rogue nu "3rd Dec, 2026" (was 18 okt) — klopt met dezelfde kaart als bij punt 2. Niet datum-gecheckt: de overige 37 specs. Geen Method-hotfixronde deze week gevonden. **[RAAKT ONS NIET]** (geen tegenspraak, alleen verouderde bron-datums — zie punt 2 voor de mens-actie).

  🧪 **Consumables:** (maandag) `tools/check_consumables.py` liep, alle 39 verzoeken gaven opnieuw `403 Forbidden` van de agent-proxy (netwerkblok) — uitgeweken naar Exa met cache-buster `?nocache=20261221` op elke `icyVeinsUrl` (`-stat-priority`→`-gems-enchants-consumables`), net als op 14 dec. **16 van 39 specs gecheckt op flask + combat potion (eerste vermelding tegen onze `best`-pick):** Blood/Frost/Unholy Death Knight, Havoc/Vengeance/Devourer Demon Hunter, Balance/Feral/Guardian/Restoration Druid, Devastation/Preservation/Augmentation Evoker, Beast Mastery/Marksmanship/Survival Hunter — **geen enkele nieuwe afwijking.** Eén ambiguïteit, geen afwijking: Devastation Evoker's flask-sectie noemt "Flask of the Blood Knights — if you need more Haste" vóór "Flask of the Shattered Sun — if you have very low Crit" als twee gelijkwaardige, voorwaardelijke opties (geen "go-to"-tekst); onze pick is Shattered Sun. Guardian Druid ("Flask of the Blood Knights at all times" + "stat potion should be Light's Potential") en de drie al-bekende 12-okt-uitzonderingen (Unholy DK-flask: Icy Veins noemt nu weer "Shattered Sun as your go-to", wij Shattered Sun — geen afwijking meer, blijkbaar al opgelost of de guide wisselt tussen Shattered Sun/Magisters per gearset) kloppen allemaal nog. Alle 16 gelezen pagina's tonen "Last Updated: Nov 30, 2026" — zelfde datum als bij de kaartencontrole, geen aparte bevinding. Geen consumable-hotfix gevonden deze week. **Niet gecontroleerd (23 van 39):** Arcane/Fire/Frost Mage, Brewmaster/Windwalker/Mistweaver Monk, Holy/Protection/Retribution Paladin, Discipline/Holy/Shadow Priest, Assassination/Outlaw/Subtlety Rogue, Elemental/Enhancement/Restoration Shaman, Affliction/Demonology/Destruction Warlock, Arms/Fury/Protection Warrior. **[RAAKT ONS NIET]** voor de 16 gecheckte specs; de 23 niet-gecheckte blijven open voor een volgende ronde.

  — bron: curseforge.com API (`?nocache=20261221`, via Exa, zelf gelezen) · news.blizzard.com/en-us/world-of-warcraft?nocache=20261221 (via Exa, zelf gelezen) · docs/API_WATCH.md (`e85fa25`), docs/PTR_12.1_WATCH.md (`461b5c1`), docs/PTR_12.0.7_DATA.md (`4168d2b`), alle drie [2026-12-21]-entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle · alle 40 Icy Veins `<spec>-rotation-cooldowns-abilities`-pagina's (`?nocache=20261221`, via Exa, 5 batches) · Wowhead `assassination`/`death-knight/blood`/`druid/balance`-rotatiepagina's (`?nocache=20261221`, via Exa) · Method.gg `devastation-evoker`, `holy-priest`, `assassination-rogue` (`playstyle-and-rotation`, via web_search_exa) · 16 Icy Veins `-gems-enchants-consumables`-pagina's (`?nocache=20261221`, via Exa, 2 batches) · `data/vault_stat_catalog.json`, `data/consumables_wowhead.json`, `Modules/PlayCards.lua`, `Locales/enUS.lua` (rechtstreeks in de repo gelezen).

- [2026-12-22] 📌 **Eerste nieuwe Midnight-hotfix sinds [2026-12-16] ("Hotfixes: December 21, 2026"): weekly cap-mechanisme Nebulous Voidcore/Traveling Raven, een Matrix Catalyst-conversiebug en twee Talebound-puntjes — geen van allen spreekt een eigen tekst tegen, alleen dekkingsgaten (al door de blue-post/data-wachter als FEIT gelogd). Forever blijft stil sinds [2026-12-19] (zelf opnieuw gelezen, niet alleen overgenomen). Geen open CurseForge-reactie.** Vandaag is dinsdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261222c`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-21]). **Geen open reacties.** Alle vier draadjes ongewijzigd en ANSWERED (nieuwste bericht in elk van TwelveInchy zelf): esES/esMX-locale-fix `8509224`→`8510682`; MrsBoojiePanda's debug-printregel `8414729`→`8483898`; gadrinonturalyon's verzoek `8090710`→keten tot `8095337`/`8092133`; user_wzws58uyvjrrp7kc's "uitzetten wat ik niet wil"-vraag `100105697`→`100105977` (zelfde millisecond-tijdstempels als [2026-12-21], dus geen nieuw draadje, geen cache-probleem). Geen concept-antwoord nodig.

  **Midnight — nieuwe hotfix (21 dec), volledig zelf gelezen, niet overgenomen uit de blue-post/data-wachter's samenvatting.** `news.blizzard.com/en-us/article/24315749/hotfixes-december-21-2026?nocache=20261222c` (via Exa): topkop nu **"Hotfixes: December 21, 2026"**, de eerste nieuwe Midnight-sectie sinds de op [2026-12-16] al getoetste "December 15, 2026". Getoetst tegen de HELE `Locales/`+`Modules/`-boom, niet alleen de voor de hand liggende bestanden:
  1. 📌 **Checked, dekkingsgat, geen tegenspraak — Items.** "Nebulous Voidcaches obtained from the Traveling Raven can now be looted even when players have reached their weekly Nebulous Voidcore cap" (+ compensatie-mail voor al geraakte spelers) en "gear from boxes purchased from the Traveling Raven could not be converted at the Matrix Catalyst" (nu gefixt). MEASURED: onze Nebulous Voidcore-teksten (`Modules/BonusRollCapture.lua:8-19` bonus-rolls, `Locales/enUS.lua:10654-10655` `VAULT_VOIDCORE_READY_FMT`/`_LOCKED_FMT` Great Vault-slots, `Modules/ResetRoutine.lua:187` de wekelijkse Catalyst-koop) gaan alle drie over ANDERE manieren om aan Voidcore te komen dan een Traveling Raven-cache, en claimen nergens dat zo'n cache tegen een cap aan zou lopen — geen van drie spreekt tegen. `Locales/enUS.lua:3285` (`CURACC_USE_MANAFLUX`, Matrix Catalyst-uitleg) claimt algemeen dat een catalyst-charge "one piece" omzet, zonder Traveling Raven-gear uit te sluiten — de bug bestond, maar onze zin was nooit specifiek genoeg om hem tegen te spreken. Positieve controle, zelfde scope: "Talebound" geeft 26+ treffers in diezelfde grep-run — het patroon vindt dus wat er zeker staat. **[RAAKT ONS NIET]**
  2. 📌 **Checked, dekkingsgat, geen tegenspraak — Talebound.** "The listed number of Ducat's required for some items from the Traveling Raven didn't match the achievements value" en "Potions will now convert to Alkahest after defeating the Storyteller instead of when players leave the story." MEASURED: MH heeft nog steeds geen Talebound-trackingmodule — alleen `Modules/GameNews.lua`'s uitlegregel (`NEWS_TALEBOUND_MORE`, `Locales/enUS.lua:4100`) noemt Ducats, zonder prijs voor een specifiek item, en "Alkahest"/"Quillgrave" komen alleen voor in diezelfde zin (hub-NPC, geen Arcanist-tutorial- of Storyteller-claim) — al vastgesteld op [2026-12-08] (`docs/CONTENT_WATCH.md:5830`) en vandaag opnieuw bevestigd door de blue-post/data-wachter (`docs/PTR_12.0.7_DATA.md:1326`), hier zelf herlezen, niet overgenomen. "Glass Cannon" (Talebound Power, Barrier-wijziging) geeft 0 treffers repo-breed — geen Talebound Powers-trackingpunt. **[RAAKT ONS NIET]**
  3. Bewust overgeslagen: de Housing-decor-rotatiefix is puur visueel zonder claim om tegen te toetsen. Geen Delves-, Professions-, Quests- of Dungeons&Raids-sectie in deze hotfixronde — niets om in die categorieën te toetsen vandaag.

  **Forever — niets nieuws sinds [2026-12-19], zelf herlezen (niet alleen van de andere drie wachters overgenomen).** `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261222d` (via Exa, volledige pagina tot en met de "December 15, 2026"-sectie): blijft nog steeds **"WoW: Forever Hotfixes - December 18, 2026"** als enige/nieuwste kop — geen Dec 19/20/21/22-sectie. De door PTR_12.1_WATCH.md vandaag gemelde Mage-tuning ("Mage Tuning Incoming - December 22") staat zelf nog op "aangekondigd voor de wekelijkse onderhoudsbeurt", niet in deze pagina als live hotfix — dus (nog) niets voor deze wacht om tegen te toetsen; zodra hij in een hotfixpost verschijnt, hoort hij hier thuis. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om vandaag te toetsen. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen van de trefwoorden uit de Dec 21-Midnight-hotfix (Housing, Nebulous Voidcore, Traveling Raven, Matrix Catalyst, Ducat, Alkahest, Glass Cannon) komt voor in `docs/forever/WAPENADVIES_FEITEN.md` (0 treffers; positieve controle in dezelfde grep-run: 49 `FWADV_`-regels lezen gewoon) — logisch, het register gaat over WoW: Forever-wapenkeuze en deze hotfix is zuiver Midnight. Forever zelf bracht vandaag geen nieuwe hotfix (zie boven), dus ook daar niets om tegen het register te toetsen. Geen wijziging aan het register.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens (de twee gevonden dekkingsgaten zijn al door de blue-post/data-wachter als FEIT vastgelegd, niet een aparte actie van deze wacht).

  — bron: curseforge.com API (`?nocache=20261222c`, via Exa, zelf gelezen) · news.blizzard.com/en-us/article/24315749/hotfixes-december-21-2026?nocache=20261222c (via Exa, volledige tekst zelf gelezen) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261222d (via Exa, volledige tekst zelf gelezen) · docs/PTR_12.0.7_DATA.md (`1321`/`1326`) en docs/PTR_12.1_WATCH.md (`714`/`715`) en docs/API_WATCH.md, alle drie vandaags entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle · `Modules/BonusRollCapture.lua`, `Modules/ResetRoutine.lua`, `Modules/GameNews.lua`, `Locales/enUS.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-23] 🟢 **Niets dat een eigen bewering tegenspreekt — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] of voor Forever sinds [2026-12-19]; vier door community/Wowhead gemelde, nog niet in Blizzards eigen notes opgenomen Forever-wijzigingen zijn stuk voor stuk getoetst en raken geen van onze teksten; geen open CurseForge-reactie.** Vandaag is woensdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261223`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-22]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED.)** Nieuwste bericht in het hele logboek blijft van `user_wzws58uyvjrrp7kc` op 2026-12-11 (beantwoord door `twelveinchy`) — ouder dan vandaag, dus geen nieuw draadje sinds gisteren. Geen concept-antwoord nodig.

  **Midnight:** geen nieuwe hotfix. MEASURED, zelf herlezen in drie onafhankelijke bronnen met cache-buster (`news.blizzard.com/en-us/article/24315749/hotfixes-december-21-2026?nocache=20261223`, `warcraft.wiki.gg/wiki/Hotfixes?nocache=20261223`, `mmo-champion.com/content/14806-WoW-Hotfixes-December-21-2026?nocache=20261223`) — alle drie geven nog steeds "Hotfixes: December 21, 2026" als nieuwste, al volledig verwerkt op [2026-12-22]. Niets nieuws te toetsen.

  **Forever:** Blizzards eigen hotfixpagina blijft "WoW: Forever Hotfixes - December 18, 2026" (MEASURED via news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261223 én hypewire.fyi/wow-forever/wow-forever-latest-hotfixes?nocache=20261223, die expliciet meldt zelf op 22 dec na de NA-wekelijkse reset herchecked te hebben en niets nieuwers te hebben gevonden dan 18 dec) — géén nieuwe officiële hotfix sinds [2026-12-19]. Wel vier door Wowhead/community gemelde wijzigingen van 21-22 dec die nog NIET in Blizzards eigen notes staan; elk apart getoetst tegen de volledige `Locales/`+`Modules/`-boom, niet alleen de voor de hand liggende bestanden:
  1. 📌 **Sonya Darkhallow (Barrow Deeps, 8e baas): Shadow Sphere-schade -25% in de fase vanaf 25% HP** (21 dec; wowhead.com/forever/news, wowforever.be, leprestore.com, allen via Exa met `nocache=20261223` gelezen). MEASURED: onze tip `FDG_BAR_8_D4` (`Locales/enUS.lua:7300`, "Kill the Avatar of Vengeance fast: Sonya takes almost no damage while it lives.") noemt geen enkel schadegetal voor Shadow Sphere — dus geen tegenspraak, alleen een dekkingsgat. **[RAAKT ONS NIET]**
  2. 📌 **Shaper's Terrace: Mage-solofarm (mobs om een groene kristalformatie laten lopen) dichtgezet doordat Lashers nu Poison Bolt op afstand hebben** (21 dec; wowhead.com, wowforever.be, gamerant.com). Dit is een anti-farm-fix op trash buiten baasmechanieken om. MEASURED: repo-breed grep op "Lasher" vindt alleen Midnight-dungeon-mobs (Ancient Aerie/Ziekket in `Locales/DungeonTips.lua`) — onze Forever-content voor Shaper's Terrace (`Modules/ForeverDungeons.lua:93`, rol-tips rond `Locales/enUS.lua:8626`/`Locales/nlNL.lua:8304`) noemt deze Lashers of de truc nergens. Positieve controle, zelfde run: "Barrow Deeps" geeft tientallen treffers, dus de zoekmethode werkt. **[RAAKT ONS NIET]**
  3. 📌 **Rogue Dire Maul Tribute-solofarm generfd en Arcanum of Rapidity-enchant gebufft voor casters** (beide 22 dec, wowhead.com). MEASURED: 0 treffers repo-breed op "Dire Maul Tribute" en op "Arcanum of Rapidity" (positieve controle, zelfde run: "Shaper's Terrace" geeft wél treffers). Geen van beide namen staat ook in de trefwoordenlijst van `docs/forever/WAPENADVIES_FEITEN.md` (onderaan, zelf nagelezen) — die gaat over wapenkeuze per klasse, niet over een generieke enchant-buff. **[RAAKT ONS NIET]**
  4. Ter info, niet live bevestigd: "Mage Tuning Incoming - December 22" (Fire/Arcane basisschade +9 tot +19% op zeven spells) staat aangekondigd maar is volgens hypewire.fyi (herchecked 22 dec na de NA-reset) nog niet in Blizzards eigen notes beland — dat is voor de PTR/roadmap-wachter zolang het niet live is, niet voor mij.

  ⚔️ **Wapenadvies:** MEASURED — geen van de vandaag gelezen namen/claims ("Shadow Sphere", "Lasher"/Poison Bolt, "Dire Maul Tribute", "Arcanum of Rapidity") komt voor in `docs/forever/WAPENADVIES_FEITEN.md`'s tabellen of trefwoordenlijst. Geen wijziging aan het register.

  Ook gecheckt en zonder trackingpunt in onze code: de raid-brede "Venomous Abyss"-buffcap op 15% (Midnight, wowhead.com 22 dec) en de "Myth 9/6 drop"-regel voor een Mythic-raid "Worldcore" — MEASURED, repo-breed grep op "raid buff" + "Venomous Abyss" (tientallen treffers, maar geen enkele noemt een buff-percentage) en op "Worldcore" als raidnaam levert alleen de ongerelateerde questnaam "Worldcore Revealed" op (`Modules/CampaignLeadIn.lua:286/321`). Positieve controle geslaagd (zelfde run, "Venomous Abyss" > 20 treffers), dus het lege resultaat op een buff-% is gemeten, geen zoekfout. **[RAAKT ONS NIET]**

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261223`, via Exa, zelf gelezen) · news.blizzard.com/en-us/article/24315749/hotfixes-december-21-2026?nocache=20261223 en .../en-us/feed/world-of-warcraft?nocache=20261223 (via Exa, volledig zelf gelezen) · warcraft.wiki.gg/wiki/Hotfixes?nocache=20261223, mmo-champion.com/content/14806-WoW-Hotfixes-December-21-2026?nocache=20261223, hypewire.fyi/wow-forever/wow-forever-latest-hotfixes?nocache=20261223 (via Exa) · wowhead.com/forever/news (meerdere artikelen 21-22 dec), wowforever.be, leprestore.com, gamerant.com, battlepost.net (via Exa, `nocache=20261223`) · `Locales/enUS.lua`, `Locales/nlNL.lua`, `Locales/DungeonTips.lua`, `Modules/ForeverDungeons.lua`, `Modules/CampaignLeadIn.lua`, `docs/forever/WAPENADVIES_FEITEN.md` (rechtstreeks in de repo gelezen).

- [2026-12-24] 🟢 **Niets dat een eigen bewering tegenspreekt — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] of voor Forever sinds [2026-12-19]; twee community-gemelde Forever-wijzigingen van 22 dec die gisteren wel al als FEIT in `docs/PTR_12.0.7_DATA.md` stonden maar nog niet in dit bestand getoetst waren, raken bij eigen hertoetsing geen van onze teksten; geen open CurseForge-reactie.** Vandaag is donderdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261224`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-23]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED.)** Nieuwste bericht in het hele logboek blijft van `user_wzws58uyvjrrp7kc` op 2026-12-11 10:03 UTC, beantwoord door `twelveinchy` op 2026-12-11 11:41 UTC (zelf omgerekend uit `datePosted`-epoch) — ouder dan vandaag, dus geen nieuw draadje sinds gisteren. Geen concept-antwoord nodig.

  **Midnight:** geen nieuwe hotfix. MEASURED, zelf gelezen met cache-buster (`news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261224b`) — nieuwste blijft "Hotfixes: December 21, 2026", al volledig verwerkt op [2026-12-22]. Bevestigd door alle drie de andere wachters van vandaag (API-, PTR- en blue-post/data-wacht loggen dezelfde nul-dag met verschillende bronnen) — niets nieuws te toetsen voor Delves/Professions/Quests/Dungeons/Raids/Items.

  **Forever:** Blizzards eigen hotfixpagina blijft "WoW: Forever Hotfixes - December 18, 2026" (MEASURED, zelfde feed hierboven) — géén nieuwe officiële hotfix sinds [2026-12-19]. Wowhead's Forever-nieuwspagina (MEASURED, `wowhead.com/forever/news?nocache=20261224c`, zelf gelezen) toont verder dezelfde koppen als al verwerkt op [2026-12-23], op twee na die toen wél door de blue-post/data-wacht als FEIT gelogd stonden (`docs/PTR_12.0.7_DATA.md:1342-1353`, [2026-12-23]) maar nog niet apart door dit bestand tegen onze teksten getoetst waren. Beide vandaag zelf opnieuw nagelopen:
  1. 📌 **Dragonbreath Chili, Shadow Oil, Frost Oil en Arcane Infused Gem verliezen hun spell-power-coëfficiënt** (hotfix 22 dec; wowhead.com/forever/news/nerfs-to-dragonbreath-chili-and-oil-consumables-in-wow-forever-384329, zelf gelezen via Exa met `nocache=20261224`, inclusief de concrete coëfficiënten 1/0,56/0,269/1 → allemaal 0). MEASURED: repo-breed grep op "Dragonbreath", "Shadow Oil", "Frost Oil", "Arcane Infused Gem" vindt alleen `Modules/ForeverWritData.lua:89` (Shadow Oil als writ-item 3824, puur verkrijgbaarheid — geen schadegetal) en `Locales/enUS.lua:7830`/`nlNL.lua:7538` (`FDG_DIRE_9_D2`, Frost Oil in de Dire Maul-tributeval, gaat over bevriezen, niet over spell-power-schaling). Geen van onze teksten noemt een spell-power-coëfficiënt voor deze items — geen tegenspraak. Positieve controle, zelfde run: "Wild King" geeft tientallen treffers in dezelfde boom, dus de zoekmethode werkt. **[RAAKT ONS NIET]**
  2. 📌 **Gray Druid Moose Mount officieel hernoemd naar Mossmane Groverunner** (22 dec; wowhead.com/forever/news/rare-mount-drop-from-hyjal-summit-renamed-in-wow-forever-384296, zelf gelezen). MEASURED: `Modules/ForeverMountData.lua:150` kent mount-id 1309381 met code-commentaar `-- Gray Druid Moose Mount` — geen spelersgerichte string (de waarde zelf is alleen `{ { 2, 0 } }`, een mount-type-tabel, geen naam-tekst), dus geen tegenspraak in wat spelers zien. Wel een verouderd intern label; ik wijzig het niet zelf (dat is code, niet mijn vak — zie `docs/PTR_12.0.7_DATA.md:1344` van gisteren, die hetzelfde al meldde). **[RAAKT ONS NIET]**
  Ook gecheckt: "Complete Stratholme and Scholomance for This Week's Gold Quest" (wowhead, 23 dec) — MEASURED, `Modules/ForeverWeek.lua` + `FWEEK_*`-sleutels in `Locales/enUS.lua:10297-10310` bouwen "This week in Forever" dynamisch op uit live raid-lockoutdata en de spelkalender; nergens staat een hardgecodeerde dungeonnaam voor de wekelijkse goudquest. Geen tegenspraak mogelijk. **[RAAKT ONS NIET]**

  Bewust overgeslagen (PTR/roadmap- of blue-post/data-watch-terrein, al door hen vandaag verwerkt): de nieuwe Patch 12.2-toylijst, de Tier Set-reviews (Havoc DH/Arcane Mage/BM Hunter/Resto Shaman), Myth 9/6-Worldcore-itemuitbreiding, Mythic+ Season 3-dungeontests, en de China-privéserverhandhaving (geen spelinhoud).

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261224`, via Exa, zelf gelezen) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261224b (via Exa, volledig zelf gelezen) · wowhead.com/forever/news?nocache=20261224c, wowhead.com/news?nocache=20261224d (via Exa, zelf gelezen) · `Modules/ForeverWritData.lua`, `Modules/ForeverMountData.lua`, `Modules/ForeverWeek.lua`, `Locales/enUS.lua`, `Locales/nlNL.lua`, `docs/PTR_12.0.7_DATA.md` (rechtstreeks in de repo gelezen).

- [2026-12-25] 🟢 **Niets dat een eigen bewering tegenspreekt — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] of voor Forever sinds [2026-12-19]; geen open CurseForge-reactie.** Vandaag is vrijdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261225f`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-24]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED.)** Nieuwste bericht in het hele logboek blijft van `user_wzws58uyvjrrp7kc` op 2026-12-11 10:03 UTC (epoch 1796983402454), beantwoord door `twelveinchy` op 2026-12-11 11:41 UTC (epoch 1796989290485) — zelfde millisecond-tijdstempels als gisteren. Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-22].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261225f` toont nog steeds **"Hotfixes: December 21, 2026"** als nieuwste Midnight-hotfixartikel, al volledig getoetst op [2026-12-22]. **Positieve controle tegen cache:** dezelfde pagina toont bovenaan ook de verse "WoW: Forever Hardcore Ruleset, Midnight Season 2, Eclipse Update, and More in WoW Weekly" en een "Holiday Savings"-artikel die expliciet "December 25" en "Through January 5" noemen — de pagina is dus vers voor vandaag, geen bevroren cache; Midnight heeft gewoon niets nieuws te toetsen. Bevestigd door zowel de API- als de blue-post/data-wachter van vandaag (commits `2a2697d`/`1d67990`), die onafhankelijk hetzelfde melden. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — niets nieuws sinds [2026-12-19] (Dec 18-hotfixsectie al volledig verwerkt op [2026-12-19]).** MEASURED, dezelfde fetch hierboven bevestigt het: "WoW: Forever Hotfixes - December 18, 2026" blijft de enige/nieuwste officiële Forever-hotfixpost. MEASURED, zelf gelezen: `wowhead.com/forever/news?nocache=20261225f` toont dezelfde koppen in dezelfde volgorde als [2026-12-24] (Dragonbreath Chili, Arcanum of Rapidity, Rogue-DMT-nerf, Stratholme/Scholomance-goudquest, Mossmane Groverunner, Shaper's Terrace, enz. — allemaal al getoetst op [2026-12-23]/[2026-12-24]), plus hetzelfde China-privéserverbericht van gisteren ("1 day ago" — geen nieuwe tijdstempel, dus hetzelfde bericht, geen nieuw item). Positieve controle tegen cache: `wowhead.com/news?nocache=20261225f` toont wél twee verse koppen bovenaan ("Prot Paladins' Tier is Simple but Strong in Patch 12.2", 9u oud, en "Set Bonuses Add Nothing Defensively for a Tank: Guardian Druid Tier Set Review", 14u oud) — de methode leest dus geen bevroren pagina, alleen de Forever-nieuwspagina zelf heeft simpelweg niets nieuws. Die twee verse koppen zijn 12.2-PTR-Tier-Set-reviews (Protection Paladin, Guardian Druid) — PTR/roadmap-watch-terrein, geen live Delves/Professions/Quests/Dungeons&Raids/Items-tekst voor mij om te toetsen. **[RAAKT ONS NIET]**

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261225f`, via Exa, zelf gelezen) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261225f (via Exa, volledig zelf gelezen) · wowhead.com/forever/news?nocache=20261225f, wowhead.com/news?nocache=20261225f (via Exa, zelf gelezen) · docs/API_WATCH.md (`2a2697d`) en docs/PTR_12.0.7_DATA.md (`1d67990`), beide [2026-12-25]-entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle.

- [2026-12-26] 🟢 **Niets dat een eigen bewering tegenspreekt — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] of voor Forever sinds [2026-12-19]; drie nieuwe, nog niet door Blizzard bevestigde bugreports op het supportforum raken bij toetsing geen van onze teksten; geen open CurseForge-reactie.** Vandaag is zaterdag, dus geen wekelijkse kaarten-/consumables-sectie.

- [2026-12-27] 🟢 **Niets dat een eigen bewering tegenspreekt — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] (header blijft "Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] (header blijft "WoW: Forever Hotfixes - December 18, 2026"); geen open CurseForge-reactie.** Vandaag is zondag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261227c`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan voorgaande dagen). **Geen open reacties.** Alle vier draadjes ongewijzigd en ANSWERED (nieuwste bericht in elk telkens van TwelveInchy zelf, zelfde millisecond-tijdstempels als eerder gemeten: esES/esMX-fix `8509224`→`8510682`; debug-printregel `8414729`→`8483898`; gadrinonturalyon-keten tot `8095337`/`8092133`; "uitzetten wat ik niet wil"-vraag `100105697`→`100105977`, epoch 1796983402454→1796989290485). Geen concept-antwoord nodig.

  **Midnight en Forever — zelf herlezen, niet alleen van de andere drie wachters overgenomen.** `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261227c` (via Exa, volledige feed zelf gelezen): bovenaan nog steeds **"Hotfixes: December 21, 2026"** (Midnight) en **"WoW: Forever Hotfixes - December 18, 2026"** (Forever) — geen nieuwere datumkop. Positieve controle tegen cache in dezelfde fetch: de feed toont wél een vers item ("Complete Your WoW: Midnight Season 2 Tasks Before Time Runs Out", ook vandaag al door de blue-post/data-wachter gelezen) — de pagina is dus vers, er is gewoon niets nieuws te toetsen. `wowhead.com/news?nocache=20261227c` en `wowhead.com/forever/news?nocache=20261227c` (beide zelf gelezen) tonen geen kop nieuwer dan wat al op [2026-12-26] verwerkt is (nieuwste: "Prey Questline Rewards Blood Elf Racial Customization", 12.2-PTR-materiaal) — geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om vandaag te toetsen. **[RAAKT ONS NIET]**

  Bewust overgeslagen: alle Eclipse/12.2-PTR-materiaal (Tier Set-reviews, Myth 9/6-Worldcore, Mythic+ Season 3-dungeontests, Azerite Elemental-toy, de Blood-Elf-customization-kop), Trading Post-/Winter Veil-cosmetica (Holiday Build-a-Bundle), Race-to-World-First, en de Season 2-afsluitpagina qua tijdlijn (allemaal PTR/roadmap- of blue-post/data-watch-terrein, vandaag door die wachters al behandeld).

  — bron: curseforge.com API (`?nocache=20261227c`, via Exa, zelf gelezen) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261227c (via Exa, zelf gelezen) · wowhead.com/news?nocache=20261227c · wowhead.com/forever/news?nocache=20261227c (beide via Exa, zelf gelezen) · docs/PTR_12.0.7_DATA.md en docs/API_WATCH.md, vandaags entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle.

  💬 **CurseForge:** MEASURED, zelf gelezen via Exa (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261226z`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan [2026-12-25]). **Geen open reacties (4 draadjes, allemaal ongewijzigd en ANSWERED.)** Nieuwste bericht in het hele logboek blijft van `user_wzws58uyvjrrp7kc` op 2026-12-11 10:03 UTC (epoch 1796983402454), beantwoord door `twelveinchy` op 2026-12-11 11:41 UTC (epoch 1796989290485) — zelfde millisecond-tijdstempels als gisteren. Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-22].** MEASURED, zelf gelezen met cache-buster: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261226z` toont nog steeds **"Hotfixes: December 21, 2026"** als nieuwste Midnight-hotfixartikel, al volledig getoetst op [2026-12-22]. **Positieve controle tegen cache:** dezelfde pagina toont bovenaan verse artikelen die expliciet "Through January 5" (Holiday Build-a-Bundle), "goes live February 4" (Forever Hardcore Ruleset) en "on December 25, Greatfather Winter" (Feast of Winter Veil) noemen — de feed is dus vers voor vandaag, geen bevroren cache; Midnight heeft gewoon niets nieuws te toetsen. Bevestigd door de API-, PTR/roadmap- en blue-post/data-wachter van vandaag (commits `544dd77`/`4d1949d`/`6aa0f07`), die onafhankelijk hetzelfde "nul-dag" melden. Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Forever — niets nieuws sinds [2026-12-19] (de Dec 18-hotfixsectie zelf is al volledig verwerkt op [2026-12-19]/[2026-12-20], inclusief het toen gevonden dekkingsgat voor `Modules/ForeverWinterVeil.lua`/de Powderfuse Port-Wonderform).** MEASURED, zelf volledig gelezen: `news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261226z` — de "December 16/17/18"-secties (Camping, Classes, Dungeons and Raids, Holidays, Items, Mounts, Professions, Quests) zijn woord voor woord gelijk aan wat toen al getoetst is; geen nieuwe datumkop onder "December 18". Bevestigd door de blue-post/data-wachter van vandaag met een byte-voor-byte vergelijking tegen drie andere bronnen (`docs/PTR_12.0.7_DATA.md`).

  Wel drie nieuwe, nog NIET door Blizzard bevestigde bugreports op het supportforum, vandaag gezien door de blue-post/data-wachter (`us.forums.blizzard.com/en/wow/c/support/bug-report/17`): "Unable to turn in Ira's Dagger quest in Wow Forever", "Crescent of Living Magma (heroic version)" en "Heroic Soul Fragment combine granted no item (Voidcaller - Cenarius)" — spelersmeldingen, geen hotfix, maar toch getoetst tegen de hele `Locales/`+`Modules/`-boom, niet alleen de voor de hand liggende bestanden. MEASURED: "Crescent of Living Magma" en "Voidcaller - Cenarius" geven 0 treffers repo-breed in dezelfde grep-run die "Ira's Dagger" opzocht. **Positieve controle, zelfde run en scope:** diezelfde zoekvorm vindt wél tientallen "Voidcaller"-treffers, onder meer in `Locales/DelveTips.lua` en `Modules/ForeverRecipeSourceData.lua` — de nul is dus gemeten afwezigheid, geen kapot patroon. "Ira's Dagger" (item 96137, questreward bij "The Valor Family" in Darkshire) staat alleen in het onderzoeksbestand `docs/forever/WAPENQUESTS_ONDERZOEK_2026-11-18.md:128` — een dev-notitie, geen speler-tip — en geeft apart 0 treffers op "Ira's Dagger"/"96137"/"96139" in zowel `Locales/` als `Modules/` zelf (dezelfde map waar de positieve-controletreffers hierboven ook in zaten). Geen van de drie meldingen heeft dus een eigen claim om tegen te spreken. **[RAAKT ONS NIET]**

  ⚔️ **Wapenadvies:** MEASURED — geen van de drie bugreport-namen hierboven komt voor in `docs/forever/WAPENADVIES_FEITEN.md` (0 treffers, zelfde grep-run). Geen wijziging aan het register.

  Bewust overgeslagen (PTR/roadmap-terrein, vandaag al zo benoemd door de blue-post/data-wachter): "Prey Questline Rewards Blood Elf Racial Customization in Patch 12.2" (Wowhead, vandaag voor het eerst gezien, 12.2-cosmetica, nog niet live) en al het overige Eclipse/12.2-materiaal.

  **[RAAKT ONS NIET]** voor alle punten vandaag — geen nieuwe actie voor een mens.

  — bron: curseforge.com API (`?nocache=20261226z`, via Exa, zelf gelezen) · news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261226z (via Exa, volledig zelf gelezen) · news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-18-2026?nocache=20261226z (via Exa, volledig zelf gelezen) · docs/API_WATCH.md (`544dd77`), docs/PTR_12.1_WATCH.md (`4d1949d`), docs/PTR_12.0.7_DATA.md (`6aa0f07`), alle drie vandaags entries gelezen om dubbel werk te voorkomen, niet overgenomen zonder eigen controle · `docs/forever/WAPENQUESTS_ONDERZOEK_2026-11-18.md`, `docs/forever/WAPENADVIES_FEITEN.md`, `Locales/`, `Modules/` (rechtstreeks in de repo gelezen/doorzocht).

- [2026-12-28] 🛑 **Zelfde storing als de andere drie wachters vandaag al meldden — geen zelf-lees-toegang, dus geen echte meting mogelijk. Vandaag is ook maandag, en ook de kaarten- en consumables-sectie vallen daardoor volledig weg (0 van 40 specs gecontroleerd, niet "nog klopt").** MEASURED, zelf geprobeerd, niet overgenomen van een andere wachter: `web_fetch_exa` op `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261228` gaf rechtstreeks `402 No API credits available` ("Not retryable" — dashboard.exa.ai/billing) terug; dezelfde fout op `web_search_exa`. `WebFetch` op `news.blizzard.com`, `www.curseforge.com`, `www.icy-veins.com` en `www.wowhead.com` gaf steeds `getaddrinfo ENOTFOUND` (host staat niet op de netwerk-allowlist van deze sessie). **Gecontroleerd dat een andere omgeving dit vandaag niet oplost:** de losse "Midnight Helper"-omgeving (bedoeld voor deze repo) staat op slechts twee hosts (`wago.tools`, `nether.wowhead.com`) — geen van de hierboven genoemde vijf zit daar ook in, dus overstappen zou vandaag niets helpen. Deze sessie is bovendien een routine-sessie en kan zelf niet van omgeving wisselen.

  💬 **CurseForge: NIET gecontroleerd** (`www.curseforge.com` ENOTFOUND, geen Exa-alternatief vandaag — zie storing hierboven). Geen enkel draadje gelezen, dus geen concept-antwoorden; de laatst bevestigde stand blijft die van [2026-12-27] (4 draadjes, alle ANSWERED).

  **Hotfix-vergelijking Midnight/Forever: alleen INFERRED via `WebSearch`, geen positieve controle, dus geen "niets nieuws".** `WebSearch` (de enige nog werkende weg, geen MCP-fetch) op vier aparte zoekopdrachten ("World of Warcraft hotfixes December 2026 news.blizzard.com", twee varianten met expliciete datums 22–24 dec, en "WoW Forever hotfixes December 19–22 2026") gaf geen enkel resultaat nieuwer dan **"Hotfixes: December 9, 2026"** (Midnight) resp. **18 december 2026** (Forever third-party recap) — allebei OUDER dan wat dit logboek al sinds [2026-12-22]/[2026-12-19] als nieuwste bekende hotfix heeft (21 dec Midnight, 18 dec Forever zelf al volledig getoetst). Dat is precies het cache-/index-valpatroon dat deze opdracht waarschuwt tegen aanzien als "niets nieuws": de zoekindex van `WebSearch` loopt zelf achter op wat dit bestand al weet, dus dit is een **gat**, geen gemeten stilte. Ik presenteer dit daarom niet als [RAAKT ONS NIET] voor de periode na 21/18 dec — ik weet het simpelweg niet. Voor alles tót en met 21 dec (Midnight) / 18 dec (Forever) blijft de eerdere toetsing ([2026-12-22] e.v.) staan; die herhaal ik niet.

  🃏 **Kaarten:** Vandaag is maandag, maar **0 van 40 specs gecontroleerd** — Icy Veins, Method.gg en Wowhead zijn vandaag geen van alle te bereiken (zelfde storing hierboven; `WebFetch` op `www.icy-veins.com` en `www.wowhead.com` gaf `ENOTFOUND`, Exa geeft 402 op alles). Geen enkele kaart is dus vandaag bevestigd vers of veroudered — dit telt niet mee als "kaarten kloppen nog".

  🧪 **Consumables:** Vandaag is maandag; `python tools/check_consumables.py` zelf gedraaid (niet overgeslagen) en gaf voor **alle 40 specs** `FAIL ... Tunnel connection failed: 403 Forbidden (agent proxy: no rule or network setting allows this host)` op `www.icy-veins.com:443` — **0 van 40 gecontroleerd**, geen enkele via Exa als terugval omdat Exa vandaag zonder credits zit. De bekende 12-okt-afwijkingen (DK Unholy/Paladin Protection flask, Rogue Outlaw potion) en de mana-potion-regels zijn dus niet herbevestigd, maar ook niet weersproken — gewoon niet gemeten vandaag.

  **Voor een mens:** geen van de vier wachters kon vandaag iets buiten de repo zelf lezen. Twee onafhankelijke oorzaken, beide buiten mijn bereik om op te lossen: (1) Exa zonder credits (dashboard.exa.ai/billing — "Not retryable", dus bijvullen is de enige weg daar), en (2) `news.blizzard.com`, `www.wowhead.com`, `www.icy-veins.com`, `www.curseforge.com` en (vermoedelijk, niet vandaag apart getest) `us.forums.blizzard.com` staan niet op de netwerk-allowlist van zowel de `Default`- als de `Midnight Helper`-omgeving, dus zelfs met Exa-credits zou alleen Exa als enige weg overblijven. Zolang geen van beide is opgelost, is elke "niets nieuws" van vandaag bij alle vier wachters in werkelijkheid "niet gemeten", niet "gecontroleerd en in orde". **Geen [RAAKT ONS]/[RAAKT ONS NIET] voor vandaag — dit is uitsluitend een storingsmelding, geen inhoudelijke bevinding.**

  — bron: zelf geprobeerd (niet overgenomen): `web_fetch_exa`/`web_search_exa` (402), `WebFetch` op vier hosts (ENOTFOUND), `WebSearch` (vier zoekopdrachten, resultaten ouder dan al bekend), `python tools/check_consumables.py` (40× 403 via de agent-proxy), `get_environment` op beide omgevingen (`Default`, `Midnight Helper`) · docs/API_WATCH.md, docs/PTR_12.1_WATCH.md, docs/PTR_12.0.7_DATA.md (vandaags entries gelezen ter bevestiging van hetzelfde patroon, niet overgenomen zonder eigen controle).

- [2026-12-28] 🟡 **Handmatige herhaling, zelfde dag — storing deels anders dan hierboven, niet opgelost.** `WebFetch` kan vandaag wél bij `news.blizzard.com` en `www.curseforge.com` (geen `ENOTFOUND` meer, in tegenstelling tot de eerdere run vandaag) — dus voor die twee bronnen heb ik nu een echte meting, niet alleen een storingsmelding. `Exa` blijft `402 No API credits available` ("Not retryable") op zowel `web_fetch_exa` als `web_search_exa` — ongewijzigd. `WebFetch` op `www.icy-veins.com` gaf `403 Forbidden` (geen `ENOTFOUND` — dus wél bereikbaar, maar geweerd als script, net als de bekende `wowhead.com`-regel), `www.wowhead.com` leverde wel een pagina terug maar zonder leesbare tekst (JS-gerenderde inhoud, lege samenvatting — niet hetzelfde als onbereikbaar, maar evenmin bruikbaar), en `www.method.gg` gaf `ENOTFOUND` (niet op de allowlist). `python tools/check_consumables.py` opnieuw gedraaid: nu een directe `HTTP 403` van icy-veins zelf voor alle 40 specs (niet meer de proxy-tunnelfout van de vorige run) — zelfde eindresultaat, andere oorzaak.

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (niet via Exa) op `https://www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261228b`. **Geen open reacties** — dezelfde 4 draadjes als [2026-12-27], `totalCount: 10`, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 / reactie `twelveinchy` 1796989290485 — identiek aan gisteren). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — geen nieuwe hotfix sinds [2026-12-22] ("Hotfixes: December 21, 2026").** MEASURED, twee onafhankelijke bronnen vandaag zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261228b` (nieuwste gedateerde artikelen blijven "Hotfixes: December 21, 2026" en "WoW: Forever Hotfixes - December 18, 2026", naast ongedateerde items die wél vers zijn — Holiday Build-a-Bundle, Season 2-eindsprint, Winter Veil — dus geen bevroren cache) en `warcraft.wiki.gg/wiki/Hotfixes?nocache=20261228b` (datumkoppen december, nieuwste **21 december**, met als eerste puntjes daaronder Housing/decor-rotatie, Items (Nebulous Voidcache-cap, Matrix-Catalyst-conversie) en Talebound (Ducats-mismatch, Alkahest-conversie) — dezelfde inhoud als al getoetst op [2026-12-22]). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst sinds de vorige toetsing. **[RAAKT ONS NIET]**

  **Forever — geen nieuwe officiële hotfix sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026"), bevestigd door dezelfde feed hierboven.** Geen eigen leesbare Wowhead-Forever-newspagina vandaag (JS-leeg via `WebFetch`, Exa dood) om daarnaast te vergelijken.

  **Supportforum-bugreports (onbevestigd door Blizzard), MEASURED zelf gelezen op `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261228b`:** van de nieuwe draadjes op 27-28 dec is er zeven die mogelijk ons terrein raken ("Delve stories not changing", "Glyph of the Aerial Chameleon still bugged for haranir druids", "Recrafting requiring Spark of Tides when item was crafted with Spark of Tides", "Forever: Auction House – Blacksmithing Pattern Disappeared After Posting", "Can't pick up goblin engineering after abandoning (WOW forever)", "Soldier's Solace - Quest - WoW Forever", "Wow Forever: Winter Veil Companion Bug"). Repo-breed getoetst, positieve controle geslaagd (`shadowguard` geeft treffers in dezelfde greprun): "Glyph of the Aerial Chameleon"/"haranir druid" → 0 treffers (niet getrackt); "Soldier's Solace" → 0 treffers (niet getrackt); "Winter Veil" + "companion" samen → 0 treffers in `Modules/ForeverWinterVeil.lua` (dat bestand noemt sowieso nergens een companion); "blacksmithing pattern"/"auction house" in de Forever-bestanden → alleen generieke AH-verwijzingen (`Modules/ForeverCitySpots.lua`, `Modules/ForeverHowToPlay.lua`, `Locales/Codex.lua`), geen claim over patroonverlies; "goblin engineering" → alleen als beroepsnaam-mapping in `Modules/ForeverRecipeSourceData.lua:1311` (`P20221 = "Goblin Engineering"`), geen claim over heraanschaffen na abandon; "Spark of Tides" → wel uitgebreid getrackt, maar alleen in dev-/probe-bestanden (`Modules/AtalUtekProbe.lua:269`, `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md`), niet in een geshipte speler-tip die iets claimt over recrafting. Geen van de zeven bugreports spreekt dus iets tegen dat wij spelers vertellen. **[RAAKT ONS NIET]**

  🃏 **Kaarten:** Vandaag is maandag, maar nog steeds **0 van 40 specs gecontroleerd** — Icy Veins geeft `403` (geweerd als script, bevestigd bereikbaar maar niet leesbaar), Wowhead levert geen leesbare tekst (JS), Method.gg is `ENOTFOUND`, en Exa (de enige weg die dit eerder omzeilde) zit nog zonder credits. Geen enkele kaart is vandaag bevestigd vers of verouderd.

  🧪 **Consumables:** Vandaag is maandag; `python tools/check_consumables.py` opnieuw zelf gedraaid — nu een directe `403 Forbidden` van `www.icy-veins.com` voor alle 40 specs (eerder vandaag was het nog een proxy-tunnelfout; nu is de proxy dus niet meer de blokkade, icy-veins zelf weert het script). **0 van 40 gecontroleerd**, geen Exa-terugval mogelijk. De bekende 12-okt-afwijkingen en de mana-potion-regels blijven dus ongemeten, niet weersproken.

  **Voor een mens:** de ochtendronde van vandaag meldde een volledige blackout; deze handmatige herhaling laat zien dat dat gedeeltelijk klopte. `news.blizzard.com`, `www.curseforge.com`, `warcraft.wiki.gg` en `us.forums.blizzard.com` zijn nu wél bereikbaar via `WebFetch` — de twee hoofdbronnen voor hotfix-vergelijking en CurseForge-reacties werken dus weer, met een echte meting i.p.v. een storingsmelding. Wat nog steeds niet werkt: Exa (402, bevestigd "Not retryable" — alleen oplosbaar door credits bij te vullen op dashboard.exa.ai/billing) en de drie bronnen die de wekelijkse kaarten-/consumables-check nodig heeft (`icy-veins.com` 403, `wowhead.com` leeg via WebFetch, `method.gg` ENOTFOUND). Zolang dat zo blijft, is de maandagsectie voor kaarten en consumables niet uit te voeren, ook niet handmatig. **[RAAKT ONS NIET]** voor alle inhoudelijke punten vandaag; de kaarten-/consumables-sectie is géén [RAAKT ONS NIET] maar een dekkingsgat (0/40).

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261228b`, `www.curseforge.com/api/v1/mods/1528577/comments?...&nocache=20261228b`, `warcraft.wiki.gg/wiki/Hotfixes?nocache=20261228b`, `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261228b` (alle vier via `WebFetch`, zelf gelezen) · geprobeerd en mislukt: `web_fetch_exa`/`web_search_exa` (402, niet opnieuw geprobeerd na de eerste bevestiging), `www.icy-veins.com` (403 via `WebFetch` én via `tools/check_consumables.py`), `www.wowhead.com/news` + `/forever/news` (leeg via `WebFetch`, geen tekst), `www.method.gg` (ENOTFOUND) · repo: `Locales/`, `Modules/` (repo-breed doorzocht), `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md` (rechtstreeks gelezen).

- [2026-12-29] 🟢 **Geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] ("Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026") — zelf opnieuw gemeten, niet alleen overgenomen van de andere drie wachters. Geen open CurseForge-reactie. Acht nieuwe forum-bugreports (27-29 dec) op Delves/Quests/Items/Professions getoetst, geen enkele spreekt een eigen tekst tegen. Vandaag is dinsdag, dus geen wekelijkse kaarten-/consumables-sectie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261229t`), tot en met de `pagination`-rij (`totalCount: 10`, identiek aan alle voorgaande dagen). **Geen open reacties.** Dezelfde vier draadjes als op [2026-12-27]/[2026-12-28], alle ANSWERED, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 → reactie `twelveinchy` 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-22].** MEASURED, zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261229t` toont als nieuwste gedateerde artikelen nog steeds **"Hotfixes: December 21, 2026"** en **"WoW: Forever Hotfixes - December 18, 2026"**, met daaronder wél verse, ongedateerde koppen (Holiday Build-a-Bundle, WoW Weekly, Season 2-eindsprint, Winter Veil) — dus geen bevroren cache, gewoon niets nieuws te toetsen. Bevestigd door drie andere wachters van vandaag die dezelfde bron onafhankelijk met een positieve controle lazen (`docs/API_WATCH.md` commit vandaag, `docs/PTR_12.0.7_DATA.md` regel 1388, met een tweede, onafhankelijke permalink-check op de Forever-hotfixpagina). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Eén PTR-vondst, bewust overgeslagen:** Wowhead meldde 28 dec "New Patch 12.2 Item Teases Possible Delve Set Bonus" (gezien in `docs/PTR_12.1_WATCH.md`, regel van vandaag) — geen itemnaam, geen set-naam, geen build erachter, puur PTR-terrein van de roadmap-wachter, niet van een live patch die wij al claimen.

  **Acht forum-bugreports (27-29 dec, onbevestigd door Blizzard) getoetst tegen `Locales/` en `Modules/` repo-breed.** MEASURED, zelf gelezen op `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261229t`: "Unable to list for T11 delves in group finder" (29 dec), "I cannot complete a quest" (29 dec, te vaag om te toetsen — geen questnaam genoemd), "Mokvar won't show up as questgiver for A Supernatural Device" (28 dec), "Mounting problems near crafting tables" (28 dec), "Unable to apply Runeforge" (28 dec), "[Ember Court] Multiple Bugs: Hastily Scrawled Note to Forgy Not Dropping & Scenario Timer Missing" (28 dec), "Cannot enter 'Stay of Execution' Scenario" (28 dec). Van de toetsbare namen (Mokvar, "Supernatural Device", "Ember Court", "Stay of Execution") geeft een repo-brede grep op zowel `Locales/` als `Modules/` **0 treffers** — niet getrackt door ons. **Positieve controle, zelfde scope, zelfde run:** dezelfde grepvorm op bekende namen (`Mother's Wrath`, `Zul'jan`, `Ula'tek`) geeft treffers in 10 bestanden onder `Locales/` — de nul hierboven is dus een gemeten afwezigheid, geen kapot patroon. "Unable to list for T11 delves in group finder": ook 0 treffers op "group finder" + "delve" samen in `Locales/` — wij instrueren nergens om via de groepsvinder op T11-delves te listen, dus niets om tegen te spreken. "Unable to apply Runeforge": `Modules/GearEnchantCheck.lua:997-1024` geeft een Death Knight-wapen bewust **geen** verdict ("noadvice" — MH adviseert niet over runeforges); een bug bij het *toepassen* van een runeforge spreekt die onthouding niet tegen. "Mounting problems near crafting tables" raakt geen eigen tekst (wij zeggen niets over mounten bij werkbanken). **[RAAKT ONS NIET]** voor alle acht.

  **Forever:** geen nieuwe officiële Forever-hotfix sinds [2026-12-19] — zelfde bron hierboven (`news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261229t`) toont nog steeds "WoW: Forever Hotfixes - December 18, 2026" als nieuwste. Geen nieuwe Kaivax-post gezien door de PTR-wachter vandaag (laatst zichtbare post blijft 16 dec). Niets om tegen `Modules/Forever*.lua` of de Forever-Locale-keys te toetsen.

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix of blauwe post vandaag om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen. De twee forumtopics die de PTR-wachter vandaag in de Forever-forumcategorie zag ("dungeon positions are being removed", "Addon feedback: please keep C_Navigation readable") zijn door die wachter al tegen het register gelegd (0 treffers) — niet opnieuw gedaan.

  Bewust overgeslagen: "Equipment set spec assignment clears on logout" (geen content, geen eigen claim), "Pets in guild bank showing up as generic" (guild bank UI, geen content), alle PvP/UI/API-terrein (API-wachters terrein) en "Midnight: 12.1.7 Known Issues" megathread (al eerder volledig getoetst).

- [2026-12-30] 🟢 **Geen tegenspraak — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] ("Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026"); geen open CurseForge-reactie; vijf nieuwe forumdraadjes (28-30 dec) op Delves/Professions/Quests getoetst, geen enkele spreekt een eigen tekst tegen — één blijft onzeker (Gorishi) en wordt als zodanig gemeld.** Vandaag is woensdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261230t`). **Geen open reacties.** Zelfde vier draadjes als op [2026-12-27] t/m [2026-12-29] (`pagination.totalCount: 10`, ongewijzigd), alle ANSWERED, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 → reactie `twelveinchy` 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight — niets nieuws sinds [2026-12-22].** MEASURED, zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261230t` toont als nieuwste gedateerde artikelen nog steeds **"Hotfixes: December 21, 2026"** en **"WoW: Forever Hotfixes - December 18, 2026"**, met daaronder wél verse, ongedateerde koppen (Holiday Build-a-Bundle, WoW Weekly, Season 2-eindsprint, Forever Hardcore-ruleset-aankondiging voor 4 feb) — dus geen bevroren cache, gewoon niets nieuws te toetsen. Bevestigd door de blue post/data-wachter en de PTR-wachter van vandaag, die dezelfde bron onafhankelijk met eigen positieve controle lazen (commits van vandaag: "geen nieuwe hotfix (Midnight 21 dec, Forever 18 dec blijven staan)" resp. "geen nieuwe build op alle 4 takken"). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Vijf forumdraadjes (28-30 dec) gericht getoetst tegen `Locales/` en `Modules/` repo-breed, elk met eigen URL gelezen (niet alleen de titel van de overzichtspagina):**
  - **"Bug: Delve loses bountiful flag on disconnect"** (`/t/bug-delve-loses-bountiful-flag-on-disconnect/2382516`) — oorspronkelijk 14 okt, vandaag opnieuw bovenaan door een reactie van 29 dec ("bug still happening"); geen blauwe reactie. MEASURED: een grep op "bountiful" in `Modules/DelveHistory.lua`, `Modules/DelveWeeklyTrackers.lua` en `Modules/DelveCoach.lua` samen met "disconnect"/"reload"/"relog" geeft 0 treffers — wij claimen nergens dat een bountiful-delve een disconnect overleeft. **[RAAKT ONS NIET]**
  - **"Galgann's FireHammer Proc Disabled"** (`/t/galganns-firehammer-proc-disabled/2428195`, Midnight Bug Report) — gaat over een WAPEN "Galgann's FireHammer" met een proc die niet meer triggert; dit is dus een item, niet de Forever-Classic-baas "Galgann Firehammer" (Uldaman) die wij wél noemen (`Modules/ForeverDungeonGuideData.lua:1029`, `FDG_ULDA_6_*`-tips). MEASURED: repo-breed op "firehammer"/"fire hammer" geeft buiten die ene bossnaam 0 treffers — het itemwapen zit nergens in onze data. **[RAAKT ONS NIET]**
  - **"World Quest; Swarm Defence"** (`/t/world-quest-swarm-defence/2463572`, Midnight Bug Report, Ardenweald, kapotte drakenmounts) — MEASURED: "swarm defen" (met en zonder c/s) geeft 0 treffers in `Locales/` en `Modules/`. **[RAAKT ONS NIET]**
  - **"Talthonei Ashwhisper: Not Spawning & Egregious Spawn Times"** (`/t/talthonei-ashwhisper-not-spawning-egregious-spawn-times/2463537`, Midnight Bug Report, een rare in de Emerald Dream met een druidvorm-drop) — MEASURED: "talthonei" en "ashwhisper" geven elk 0 treffers repo-breed. **[RAAKT ONS NIET]**
  - **"Druid Quess Bloodpetal Poison"** (`/t/druid-quess-bloodpetal-poison/2463768`, Midnight Bug Report) — de pagina zelf noemt geen questnaam-inhoud, alleen een klacht over lage spawn/droprate van "Gorishi wasps". MEASURED: `Modules/ForeverClassQuests.lua:83,187` + `Locales/enUS.lua:9449` hebben wél een "Gorishi"-questobjective ("defeat Gorishi insects... for 8 Gorishi Stings"), maar expliciet als **Forever**-grotquest, niet Midnight, en zonder enige claim over spawn- of droprate. ⚠️ **Onzeker, niet opgelost:** ik kan uit de forumpagina niet vaststellen of dit dezelfde Gorishi-insectenfamilie is als in Forever of een toevallige naamsoverlap in retail Midnight — beide lezingen zijn mogelijk, ik los de dubbelzinnigheid niet zelf op. Wat wel vaststaat: geen van onze teksten (Forever of Midnight) beweert iets over spawn- of droprate van Gorishi, dus ook bij overlap is er niets om tegen te spreken. **[RAAKT ONS NIET]**
  - **"Tailoring - Trained & Paid For Bandage Recipes Suddenly Unlearned After Patch"** (`/t/tailoring-trained-paid-for-bandage-recipes-suddenly-unlearned-after-patch/2436551`, Midnight Bug Report) — MEASURED: `Modules/ProfessionAcademyData.lua` noemt Midnight Tailoring alleen voor Knowledge-boeken (regel 41/61/94/107/121), nergens bandage-recepten of het risico dat ze "unlearned" raken. **[RAAKT ONS NIET]**
  - Overige nieuwe Dec 30-draadjes bekeken op titel en bewust overgeslagen als geen-content: "Trader tokens", "TRP3 addon no longer working for Trial Account", "Character Transfer Bugged - Forced Rename", "Please do something about Tormentors of Torghast" (oud Shadowlands-systeem, niet door ons behandeld), "Guild Bank Issues, beating a dead horse", "Level 90 alt ... not eligible for the BT TW quest" (accountkwestie, geen questnaam), "Timwalking Coins lost during transfer", "Guild bank gold withdrawal not working", "Siege on Dragonbane Keep" (x2, een BfA-levelscenario, geen Midnight-content), "Item equip level WAY off" (te vaag, geen itemnaam).

  **Forever:** geen nieuwe officiële Forever-hotfix sinds [2026-12-19] — zelfde bron hierboven. Geen nieuwe Kaivax-post gezien door de PTR-wachter vandaag.

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix of blauwe post vandaag om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen.

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261230t` (WebFetch, zelf gelezen) · `www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261230t` (WebFetch, zelf gelezen) · `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261230t/u/v/w/x/y/z` (WebFetch, zelf gelezen, elk draadje ook individueel geopend) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md` (vandaags commits gelezen ter bevestiging, niet overgenomen zonder eigen controle) · `Locales/`, `Modules/` (repo-breed doorzocht per vondst). ⚠️ Exa (`web_search_exa`) gaf opnieuw `402 No API credits available` — niet gebruikt; alles hierboven komt via `WebFetch`, die vandaag wel overal doorkwam.

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261229t` (WebFetch, zelf gelezen) · `www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261229t` (WebFetch, zelf gelezen) · `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261229t` (WebFetch, zelf gelezen) · `docs/API_WATCH.md`, `docs/PTR_12.1_WATCH.md`, `docs/PTR_12.0.7_DATA.md` (vandaags entries gelezen ter bevestiging, niet overgenomen zonder eigen controle) · `Locales/`, `Modules/` (repo-breed doorzocht, positieve controle in dezelfde run).

- [2026-12-31] 🟢 **Geen tegenspraak — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] ("Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026"); geen open CurseForge-reactie; zes nieuwe forumdraadjes (30-31 dec) op Professions/Quests/Items getoetst, geen enkele spreekt een eigen tekst tegen. Vandaag is donderdag, dus geen wekelijkse kaarten-/consumables-sectie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261231`). **Geen open reacties.** Zelfde vier draadjes als op [2026-12-27] t/m [2026-12-30] (`pagination.totalCount: 10`, ongewijzigd), alle ANSWERED, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 → reactie `twelveinchy` 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight/Forever — niets nieuws sinds [2026-12-22]/[2026-12-19].** MEASURED, zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261231` toont als nieuwste gedateerde artikelen nog steeds **"Hotfixes: December 21, 2026"** en **"WoW: Forever Hotfixes - December 18, 2026"**, met daaronder alleen al bekende verse, ongedateerde koppen (Holiday Build-a-Bundle, WoW Weekly, Season 2-eindsprint, Winter Veil, Forever Hardcore Ruleset 4 feb) — geen bevroren cache, gewoon niets nieuws te toetsen. Bevestigd door de blue post/data-wachter van vandaag (`docs/PTR_12.0.7_DATA.md`, entry [2026-12-31]: dezelfde twee officiële hotfixpagina's plus de megathread, zelfde datums). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Zes forumdraadjes (30-31 dec, onbevestigd door Blizzard) gericht getoetst tegen `Locales/` en `Modules/` repo-breed, positieve controle geslaagd (`shadowguard` geeft treffers in dezelfde greprun):**
  - **"Infectus scar not giving exploration credit"** (30 dec) — MEASURED: "infectus" geeft **0 treffers** repo-breed. Niet getrackt; niets om tegen te spreken. **[RAAKT ONS NIET]**
  - **"Possible Multicraft Bug (Alchemy)"** (`/t/possible-multicraft-bug-alchemy/2464167`, 30 dec 20:20, 0 reacties, dus geen blauwe bevestiging) — de melder stelt dat Multicraft-procs bij Alchemy (Flask of the Blood Knights, Flask of Thalassian Resistance, later Potion of Light Potential) veel minder vaak vallen dan de gestelde 34% kans, en vraagt Blizzard de procrekensom na te kijken; erkent zelf dat het ook pech kan zijn. MEASURED: onze Multicraft-tekst (`Modules/ProfessionAcademyData.lua:247-401`) claimt per profiel WELKE node Multicraft geeft en WAAROP hij werkt (bv. "Mastering Multicraft werkt alleen op commodities, niet op pantser"; Alchemy's node is "Prolific Potioneer - Light") — geen van die regels doet een uitspraak over het procPERCENTAGE zelf, dus een bug in de procrate (als hij al bestaat — onbevestigd, één melder) spreekt niets van ons tegen. **[RAAKT ONS NIET]**
  - **"Another Timely Invitation Quest"** (30 dec) — MEASURED: "timely invitation" geeft **0 treffers** repo-breed. Niet getrackt. **[RAAKT ONS NIET]**
  - **"Midnight Bug Report: Not recieving the Swirling Vial for Timewalking"** (30 dec) — MEASURED: "swirling vial" geeft **0 treffers** repo-breed. Niet getrackt. **[RAAKT ONS NIET]**
  - **"Housing Pets not spawning since 12.1.5"** (30 dec) — MEASURED: onze enige "housing"+"pet"-regel (`RITUAL_INFO_RENOWN_REWARDS`, `Locales/enUS.lua:1813`) gaat over het Renown-rang-6-ontgrendeling van pet-*aankopen bij Rae'ana/Sergeant Vornin, niet over het spawnen van al geplaatste housing-decor-pets — ander onderwerp, niets om tegen te spreken. **[RAAKT ONS NIET]**
  - **"Bug in shop in Talebound"** (`/t/bug-in-shop-in-talebound/2436062`, vandaag bovenaan door nieuwe reacties, maar origineel bericht al van **2 dec** 09:36 — dus geen nieuwe klacht, alleen een oude bump) — gaat over een mislukte zilver-aankoop van een outfit in de Talebound-shop, geen blauwe reactie. Onze enige Talebound+shop-achtige regel (`Locales/Codex.lua:73`, catch-up-tekst over quest 99508's twee routes) gaat niet over een shop of zilver-transactie. Buiten venster (2 dec, al ruim voor [2026-12-02]-toetsing) en sowieso geen overlap. **[RAAKT ONS NIET]**

  Bewust overgeslagen (geen eigen content-claim, 30-31 dec): "Wow51900337" (foutcode, geen naam), "Item from AH mail disappeared when opened" (geen itemnaam), "Character Transfer Bugged - Forced Rename" (accountkwestie, al op [2026-12-30] overgeslagen), "Unholy DK – Assisted Highlight repeatedly recommends Outbreak when Blightfall is talented" (Blizzards eigen rotatiehulp, geen MH-claim — raakt hooguit de wekelijkse kaartencheck, vandaag niet aan de beurt), "Legion – Softening the Target – Vehicle Ability Damage Scaling" (Legion Remix, niet ons terrein), "Warbound items automatically deposited when you open bank", "Unable to withdraw gold from guild bank as guild master", "Fix mount camera angles", "Thread 18 asking for legion remix rewards", "Retail Login Screen", "Can't join rated solo arenas...", "I have been in solo rated arena queue...", "Pet Abilities need to be fixed" (te vaag), "Guild bank not allowing gold withdrawals button grayed out" — stuk voor stuk account-, UI-, PvP- of Legion-Remix-terrein, geen Delves/Professions/Quests/Dungeons&Raids/Items-claim.

  **Forever:** geen nieuwe officiële Forever-hotfix sinds [2026-12-19] — zelfde bron hierboven. Geen nieuwe Kaivax-post gezien door de blue post/data-wachter vandaag.

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix of blauwe post vandaag om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen.

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20261231` (WebFetch, zelf gelezen) · `www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20261231` (WebFetch, zelf gelezen) · `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20261231` (WebFetch, zelf gelezen, de twee specifieke draadjes ook individueel geopend: `/t/possible-multicraft-bug-alchemy/2464167?nocache=20261231c`, `/t/bug-in-shop-in-talebound/2436062?nocache=20261231c`) · `docs/PTR_12.0.7_DATA.md` (vandaags entry gelezen ter bevestiging, niet overgenomen zonder eigen controle) · `Locales/`, `Modules/` (repo-breed doorzocht per vondst, positieve controle in dezelfde run geslaagd op "shadowguard").

- [2027-01-01] 🟢 **Geen tegenspraak — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] ("Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026"); geen open CurseForge-reactie; acht nieuwe forumdraadjes (1 jan) op Delves/Professions/Quests getoetst, geen enkele spreekt een eigen tekst tegen — één (Valeera's paarse cirkel) is een mechaniek die wij helemaal niet beschrijven, dus ook daar niets om tegen te spreken. Vandaag is vrijdag, dus geen wekelijkse kaarten-/consumables-sectie.**

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20270101`). **Geen open reacties.** Zelfde vier draadjes als op [2026-12-27] t/m [2026-12-31] (`pagination.totalCount: 10`, ongewijzigd), alle ANSWERED, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 → reactie `twelveinchy` 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight/Forever — niets nieuws sinds [2026-12-22]/[2026-12-19].** MEASURED, zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20270101` toont als nieuwste gedateerde artikelen nog steeds **"Hotfixes: December 21, 2026"** en **"WoW: Forever Hotfixes - December 18, 2026"**, met daaronder alleen al bekende verse, ongedateerde koppen (Holiday Build-a-Bundle, WoW Weekly, Season 2-eindsprint, Forever Hardcore Ruleset 4 feb) — geen bevroren cache, gewoon niets nieuws te toetsen. Bevestigd door de blue post/data-wachter en de PTR-wachter van vandaag (`docs/PTR_12.0.7_DATA.md` en `docs/PTR_12.1_WATCH.md`, beide entries [2027-01-01]: dezelfde twee officiële hotfixpagina's, zelfde datums, "Midnight 12.1.7 nu precies 1 maand geleden" resp. "build 14/10 dagen stil"). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Acht forumdraadjes (1 jan, onbevestigd door Blizzard) gericht getoetst tegen `Locales/` en `Modules/` repo-breed, elk met eigen URL gelezen. Positieve controle geslaagd: "shadowguard" geeft in dezelfde run treffers in vijf bestanden (`Locales/ruRU.lua`, `Locales/DelveStories.lua`, `Locales/DelveTips.lua`, `Locales/enUS.lua`, `Locales/ForeverHowToPlay_nlNL.lua`) — een nul hieronder is dus gemeten afwezigheid, geen kapot patroon.**
  - **"Valeera Sanguinar purple darkness circle is killing me"** (Midnight Bug Report) — speler Toggie beschrijft dat Valeera (als Healer-spec companion in delves) een paarse cirkel op de grond zet, aangekondigd met "Shadows/Darkness protect you", die bedoeld lijkt om debuffs/vloeken weg te nemen maar in plaats daarvan zware schade tikt (~1/3 health per tik) als je erin blijft staan. MEASURED, repo-breed: onze enige Valeera-delve-tips gaan over haar levelvoortgang (`VALEERA_*`, `Locales/enUS.lua:744-753`), haar eigen overleven (`NEWS_VALEERA_DAMAGE`, regel 4112: "Valeera takes more damage than intended right now") en het Blood-Stained Blades-heal-stack-mechaniek (`DELVE_VALEERA_HEAL_TIP`, regel 3153). `SOLO_VALEERA` (regel 1044) noemt alleen de keus Tank of DPS — **geen Healer-spec, en nergens een claim over een cirkel, "protect" of curse-cleanse.** We beschrijven deze mechaniek dus helemaal niet; een bug erin spreekt niets van ons tegen. **[RAAKT ONS NIET]**
  - **"Hexmasks disappear"** (Midnight Bug Report) — McSlice en PHXRising melden dat na een disconnect in de Labyrinth (Kindo'jan) de Hexmask-buff weg is en het masker niet terugkomt in de kamer, zodat ze de Labyrinth opnieuw moeten starten. MEASURED: `Modules/LabyrinthHexmask.lua` (ons Hexmask-hintsysteem) claimt alleen WAAR de vijf kamers met een mogelijke Hexmask liggen en wijst de pijl daarheen (`ns.LAB_HEXMASK_SPOTS`, regel 28-34) — geen enkele regel in dat bestand of in `CODEX_LABJOURNEY_BODY` claimt dat een Hexmask een disconnect overleeft of dat een kamer na een disconnect herspawnt. Niets om tegen te spreken. **[RAAKT ONS NIET]**
  - **"Cannot Learn Alchemy Recipe: Silvery Salve"** (Midnight Bug Report) — recept staat bij Unlearned maar "already known" blokkeert het leren; melder denkt aan een oud first-aid-gerelateerd bug-patroon. MEASURED: `Modules/ProfessionAcademyData.lua`'s Alchemy-hoofdstuk gaat uitsluitend over Knowledge-boeken/-routes (regels 693-695 e.v.); geen enkele regel claimt iets over het leren van een specifiek recept als Silvery Salve. **[RAAKT ONS NIET]**
  - **"My Druid Can No Longer Practice Skinning"** (Midnight Bug Report) — skinning-cursor verdwijnt tenzij bepaalde tassen leeg/gebankt zijn; lijkt een client-bagslot-bug, geen questnaam of locatie. MEASURED: repo-breed geen claim over skinning-cursors-per-tas. **[RAAKT ONS NIET]**
  - **"Leatherworking trainer"** (WoW Forever, Midnight Bug Report-sectie) — DreamWeave (karakterlevel 155) denkt dat hun Leatherworking-trainer niet alles toont wat ze kunnen leren. MEASURED: `Modules/ForeverProfTrainerSpots.lua` geeft per trainer alleen NPC/locatie en het vak-skill-plafond (`max`, bv. 75/150/225/300) dat die trainer leert — geen claim dat een trainer op karakterlevel 155 persé een volledige receptenlijst toont, en de melder noemt geen trainernaam die tegen onze data te toetsen valt. **[RAAKT ONS NIET]**
  - **"i was in a labyrinth on final boss i died but still had lives"** (thread "Labyrinth glich", Midnight Bug Report) — chopja werd na een dood in de Labyrinth met resterende levens teruggezet naar een factie-graveyard (Northern Barrens) i.p.v. terug in de Labyrinth, en miste de kistbeloning. MEASURED: `Modules/LabyrinthSplits.lua` en `Modules/LabyrinthHexmask.lua` claimen niets over respawnlocatie na een dood met resterende levens of over het behoud van kistbeloningen. **[RAAKT ONS NIET]**
  - **"[Bug] Quest/Achievement 'Stay of Execution' cannot be progressed"** — nieuwe klacht (1 jan), andere invalshoek dan de al op [2026-12-29] getoetste "Cannot enter 'Stay of Execution' Scenario" (28 dec). MEASURED: "Stay of Execution" geeft buiten onze eigen `docs/CONTENT_WATCH.md`-aantekeningen **0 treffers** in `Locales/` of `Modules/` — nog steeds niet getrackt. **[RAAKT ONS NIET]**
  - **"Legion – Softening the Target – Vehicle Ability Damage Scaling"** — Legion Remix-terrein, al op [2026-12-31] bewust overgeslagen als geen-content voor ons. Bewust opnieuw overgeslagen.

  **Forever:** geen nieuwe officiële Forever-hotfix sinds [2026-12-19] — zelfde bron hierboven. Geen nieuwe Kaivax-post gezien door de PTR-wachter vandaag (laatst zichtbare post blijft 22 dec); de op 21/22 dec aangekondigde Mage-tuning staat nog steeds niet bevestigd in een hotfixpost (blue post/data-wachter, entry vandaag).

  ⚔️ **Wapenadvies:** geen nieuwe Forever-hotfix of blauwe post vandaag om tegen `docs/forever/WAPENADVIES_FEITEN.md` te toetsen.

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20270101` (WebFetch, zelf gelezen) · `www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20270101` (WebFetch, zelf gelezen) · `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20270101` (WebFetch, zelf gelezen, acht draadjes ook individueel geopend: Valeera, Hexmasks, Silvery Salve, Labyrinth glich, Skinning, Leatherworking trainer, plus de twee al bekende) · `docs/PTR_12.0.7_DATA.md`, `docs/PTR_12.1_WATCH.md` (vandaags entries gelezen ter bevestiging, niet overgenomen zonder eigen controle) · `Locales/`, `Modules/` (repo-breed doorzocht per vondst, positieve controle in dezelfde run geslaagd op "shadowguard").

- [2027-01-02] 🟢🕹️ **Geen tegenspraak — geen nieuwe officiële hotfix voor Midnight sinds [2026-12-22] ("Hotfixes: December 21, 2026") of voor Forever sinds [2026-12-19] ("WoW: Forever Hotfixes - December 18, 2026"); geen open CurseForge-reactie. Eén echte meevaller: een oud, nog steeds onbevestigd forum-bugreport over de Rogue-Poisons-quest blijkt precies de fout te beschrijven die onze eigen Forever-queststap al voorkomt (we zeggen expliciet "Do not fight it"). Twee andere forumdraadjes (één nieuw vandaag) raken quest-ketens die onze "How to Play"-gids actief naar spelers toe aanprijst, zonder dat Blizzard ze heeft bevestigd — vermeld als heads-up, geen tegenspraak.** Vandaag is zaterdag, dus geen wekelijkse kaarten-/consumables-sectie.

  💬 **CurseForge:** MEASURED, zelf gelezen via `WebFetch` (`curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20270102`). **Geen open reacties.** Zelfde vier draadjes als op [2026-12-27] t/m [2027-01-01] (`pagination.totalCount: 10`, ongewijzigd), alle ANSWERED, zelfde epoch-tijdstempels (nieuwste bericht `user_wzws58uyvjrrp7kc` 1796983402454 → reactie `twelveinchy` 1796989290485). Geen nieuw draadje, geen concept-antwoord nodig.

  **Midnight/Forever — niets nieuws sinds [2026-12-22]/[2026-12-19].** MEASURED, zelf gelezen: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20270102` toont als nieuwste gedateerde artikelen nog steeds **"Hotfixes: December 21, 2026"** en **"WoW: Forever Hotfixes - December 18, 2026"**, verder alleen al bekende verse, ongedateerde koppen (Holiday Build-a-Bundle, WoW Weekly, Season 2-eindsprint, Forever Hardcore Ruleset 4 feb, Winter Veil). Bevestigd door de blue post/data-wachter en de PTR-wachter van vandaag (`docs/PTR_12.0.7_DATA.md:1423`, `docs/PTR_12.1_WATCH.md:755-756`, beide entries [2027-01-02]: zelfde twee pagina's, zelfde datums, "12 resp. 15 dagen zonder vervolg"). Geen nieuwe Delves/Professions/Quests/Dungeons&Raids/Items-tekst om te toetsen. **[RAAKT ONS NIET]**

  **Dertien forumdraadjes met activiteit op 2 jan getoetst tegen `Locales/` en `Modules/` repo-breed** (`us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20270102`, zelf gelezen). **Positieve controle, zelfde run:** "shadowguard" geeft nog steeds treffers in vijf bestanden zoals op [2027-01-01] — een nul hieronder is dus gemeten afwezigheid.

  - **"Rogue Poison Quest unavailable after being abandoned. CAN'T LEARN POISONS"** (oud draadje, origineel 14 nov 2026, vandaag een nieuwe reactie) — StoneyBob96 (Alliance Rogue) meldt dat de Defias Tower Key niet drop, ondanks een "100% drop rate" die ze aanhielden door de Malformed Defias Drone te blijven doden; zonder de key kan de quest niet af en de trainer biedt hem na het laten vallen niet opnieuw aan. **MEASURED: dit is exact onze eigen queststap.** `Modules/ForeverClassQuests.lua:890-895` tracked deze Alliance Poisons-keten (`spell = 2842, level = 20`, quest 2359 met `towerKey` x2 + `duskChest`-journal x1) als onderdeel van de "want"-lijst die `Modules/ForeverHowToPlay.lua:4792` (`ROGUE = { "Poisons" }`) aan spelers toont. Onze eigen objective-tekst (`Locales/enUS.lua:9828`, `FCQ_OBJ_RO_TOWERKEY`) zegt expliciet: "stay in Stealth and Pick Pocket the Malformed Defias Drone ... **Do not fight it: it hits very hard**" — precies de fout (doden i.p.v. zakkenrollen) die de melder zelf beschrijft. Onze tekst spreekt dus niet alleen niets tegen, hij voorkomt deze exacte klacht al, mits de speler hem leest. Geen blauwe bevestiging in het draadje; een speler noemt wel een pickpocket-workaround via een andere NPC. **[RAAKT ONS NIET]** (bestaande tekst klopt en dekt het al).
  - **"Forever-Call of Fire Quest"** (nieuw vandaag, GremsWife77) — meldt bij het inleveren "it says I already have the item and will not complete"; speler is Skyborne, klasse niet genoemd (maar "Call of Fire" is uitsluitend de Shaman-Vuur-Totemketen, `docs/forever/SHAMAN_ROLES_2026-11-17.md:174`). MEASURED: dit matcht onze Horde/Skyborne Fire-keten (`Modules/ForeverClassQuests.lua:1064-1071`, `spell = 3599, level = 10`, quests 97243/97244/97245/97257), die `Modules/ForeverHowToPlay.lua:4797-4798` via een code-comment ("Icy Veins: Complete ASAP for your Fire Totem") als prioriteit aanmerkt voor Shaman Enhancement. **Te vaag om verder te herleiden**: de melder noemt geen item- of questnaam, dus ik kan niet vaststellen welke van de vier stappen (mogelijk de Torch-of-Eternal-Flame-stap, `FCQ_OBJ_SH_RITUAL`/`FCQ_OBJ_SH_ETERNAL`, regel 9896-9897) het betreft, en dus ook niet of onze eigen tekst de fout voorkomt of juist in de weg zit. Geen blauwe bevestiging. Gemeld als onopgeloste ambiguïteit, geen conclusie getrokken. **[RAAKT ONS]** als heads-up — onze gids prioriteert actief precies deze keten; geen tegenspraak vastgesteld, wel een open vraag voor wie hem leest.
  - **"Formula: Enchant Helm - Empowered Hex of Leeching"** (nieuw vandaag, chucknorris) — tooltipbug: bovenaan "already known", onderaan "could be learned by", geen klassenaam genoemd. MEASURED: "Hex of Leeching" komt alleen voor in `PROFGUIDE_LVL_ENCHANTING` (10 taalbestanden) als één crafttip in de Enchanting-levelroute ("...plus Flight of the Eagle and Hex of Leeching") — geen claim over tooltipstatus of of het recept al gekend is. Een tooltip-weergavebug, geen contentfeit. **[RAAKT ONS NIET]**
  - **"Missing 500 Trader's Tender"** (Mordryan) — de maandelijkse kist achter de Trading Post-handelaars gaf deze maand niets. MEASURED: onze Trading Post-teksten (`Locales/enUS.lua:278`, `:1736-1745`, `TRADINGPOST_*`) claimen alleen prijzen in Tender en bezit-status, niets over de maandelijkse kist-beloning zelf. **[RAAKT ONS NIET]**
  - **"Travelers Log Bug: Not Counting Talebound"** (oud draadje, origineel 5 dec 2026, vandaag een nieuwe reactie) — AvParadox meldt dat Talebound-punten niet meetellen voor de maandelijkse Travelers-Log-teller. MEASURED: nog steeds geen Talebound-puntentrackingmodule (zelfde afwezigheid als al op [2026-12-08]/[2026-12-16] vastgesteld, hier herbevestigd, geen nieuwe actie). **[RAAKT ONS NIET]**
  - **"Stay of Exicution won't start"** en **"Can't enter Stay of Execution scenario"** — zelfde, al herhaaldelijk getoetste questnaam (0 treffers, laatst bevestigd [2027-01-01]); geen nieuwe invalshoek. Niet opnieuw gegrept.
  - **"Siege on Dragonbane Keep scenario is completely broken"** — al op [2026-12-30] bewust overgeslagen als BfA-levelscenario, geen Midnight-content. Bewust opnieuw overgeslagen.
  - Bewust overgeslagen (geen eigen content-claim): "Transfer Aborted: Instance is full", "Discord & Guild chat syncing stopped working", "Talebound Rewards and In-Game shop should not have a long load screen" (laadscherm/UI), "Forever Bug: dual spec issue" (geen questnaam), "Guild Bank Gold Withdraw", "Character Transfer Bugged - Forced Rename" (al op [2026-12-30] overgeslagen), "Great Vault-'Internal Error'" (foutcode, geen specifiek mechaniek) — stuk voor stuk account-, UI- of te vage meldingen, geen Delves/Professions/Quests/Dungeons&Raids/Items-claim.

  **Forever:** geen nieuwe officiële Forever-hotfix sinds [2026-12-19] — zelfde bron hierboven. De twee queststap-vondsten hierboven (Rogue Poisons, Shaman Call of Fire) zijn beide Forever-content en hierboven al met bestand:regel getoetst.

  ⚔️ **Wapenadvies:** gegrept tegen `docs/forever/WAPENADVIES_FEITEN.md` se trefwoorden — geen van de vandaag gelezen bronnen (hotfixpagina's, de dertien forumdraadjes) bevat een van die trefwoorden. Geen wijziging aan het register.

  — bron: `news.blizzard.com/en-us/feed/world-of-warcraft?nocache=20270102` (WebFetch, zelf gelezen) · `www.curseforge.com/api/v1/mods/1528577/comments?pageIndex=0&pageSize=20&nocache=20270102` (WebFetch, zelf gelezen) · `us.forums.blizzard.com/en/wow/c/support/bug-report/17?nocache=20270102` (WebFetch, zelf gelezen, vijf draadjes ook individueel geopend: Rogue Poisons, Forever Call of Fire, Enchant Helm/Hex of Leeching, Missing Trader's Tender, Travelers Log) · `docs/PTR_12.0.7_DATA.md`, `docs/PTR_12.1_WATCH.md` (vandaags entries gelezen ter bevestiging, niet overgenomen zonder eigen controle) · `Locales/`, `Modules/`, `docs/forever/ROGUE_CLASSQUESTS_2026-11-17.md`, `docs/forever/SHAMAN_ROLES_2026-11-17.md` (repo-breed doorzocht per vondst, positieve controle in dezelfde run geslaagd op "shadowguard").
