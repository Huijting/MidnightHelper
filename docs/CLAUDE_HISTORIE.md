# CLAUDE.md — historie

Teksten die uit `CLAUDE.md` zijn gehaald omdat een script ze afdwingt of omdat ze geschiedenis zijn (plan deel 7;
regel: een les gaat alleen uit CLAUDE.md als een script hem afdwingt of als het puur geschiedenis is).
Ongewijzigd verplaatst; nieuwste blok bovenaan.

---

## 4 dec 2026 — volledige tekst van CLAUDE.md vóór het inkorten (324 regels → ~200)

Rob, 4 dec 2026, in de bouwchat: *"Maak CLAUDE.md korter, naar ongeveer 200 regels. Laat alle regels staan. Verplaats de verhalen en de geschiedenis naar docs/CLAUDE_HISTORIE.md, met een verwijzing."*
Hieronder de hele oude tekst, ongewijzigd (alleen de koppen een niveau lager). Alle regels staan nog in CLAUDE.md; hier staan de verhalen erachter: de metingen van 31 aug/2 sep (factchecken), de release-tabel en het lengteregel-experiment, de WaypointUI- en pijl-label-geschiedenis, de NEXT_SESSION-splitsingen, de oudere vertaalregels met hun gemeten namen (Bountiful, Delves, delve-items, Delver's Call), en waarom gamedata.py er kwam.

<!-- begin oude CLAUDE.md -->

## CLAUDE.md — Midnight Helper

Guidance for Claude when working in this repository. Read this first every session.

### What this is

**Midnight Helper** is an all-in-one utility addon for **World of Warcraft Retail** (patch **12.1 "Curse of Ula'tek"**, live since 11 Aug 2026; Season 2 since 18 Aug. The `.toc` declares `## Interface: 120007, 120100, 120105, 120107` — 120107 = the 12.1.7 PTR, added 16 Oct 2026), written in **Lua**. It covers weekly planning, Delves, Great Vault, achievement hunts, a live class-layout coach, on-screen combat helpers, standalone route guidance, and reference guides — localized in 7 languages.

The maintainer (**Rob**) is a non-developer but tests every change in-game. A second tester (**Cisca**) is used for big changes.

### 🔴 Als Rob "goedemorgen" zegt: eerst ophalen, dan pas praten

Bij een groet of de eerste boodschap van de dag doe je ongevraagd **`docs/OCHTENDRONDE.md`**, stap voor stap. Eerst
ophalen (`git status`, dan `pull --rebase`), dan pas praten: de cloud-wachters pushen 's nachts naar `main`.
Welke routines er zijn, met ID, tijd en bestand: **`docs/REGIE.md`, tabel 1** (één plek). Het verhaal achter de regels
van de ronde staat in `docs/CLAUDE_HISTORIE.md`.
Ook buiten de ronde: bij elke nieuwe functie, tag of CurseForge-upload werk je **`docs/SITE_SEIN.md`** bij, in dezelfde commit.

### 🚪 Eén voordeur — VAST sinds do 19 nov 2026 (proef 12-19 nov geslaagd)

Rob, 19 nov 2026, in de bouwchat: *"De voordeur blijft, pas je regel aan."* (via de sparring dezelfde dag: *"En ja, we
houden jou inderdaad als voordeur. Want anders ga ik van links, rechts, naar boven en onder. En eigenlijk bevalt dit me
wel."*)
Rob praat in principe alleen met de sparring-chat van die dag; hij wil niet "van de een naar de andere gegooid" worden.
- Een ja die de sparring-chat doorstuurt MET Robs letterlijke woorden telt als Robs ja. Zonder letterlijke woorden: geen
  ja, vraag het aan de sparring-chat.
- Een vraag of keuze voor Rob gaat kort naar de sparring-chat (opties + jouw advies), niet wachten in je eigen chat.
- Release, tag en push naar spelers: alleen als Robs zin letterlijk in het bericht staat.
- Praat Rob toch rechtstreeks met jou, dan geldt dat gewoon; meld de sparring-chat daarna in één regel wat hij besliste.
- ⚠️ Wijzigingen aan CLAUDE.md, recepten of instellingen: alleen op Robs EIGEN woorden in je eigen chat.

### How to work with Rob (important)

- **Respond in Dutch, concise and direct.** Minimal fluff.
- **Never-lie / verify, don't guess.** Never invent spell IDs, coordinates, texcoords, API names or achievement criteria. Prefer "I don't know, let's check" over a plausible guess. Rob/Cisca confirm in-game.
  - ⚠️ **The other installed addons are a place to find CANDIDATES, never proof.** They go stale, they guard calls behind `if`, and they contain combat-log samples full of monsters' spell IDs. On 8 Aug 2026 `LEARNED_SPELL_IN_TAB` was registered because the name appeared four times across them; 12.x threw "Attempt to register unknown event" on the next reload. The same night, grepping for "Arcane Explosion" produced 22271 — a Blackwing Mage's version of it.
  - 🔴 **EN DAT GELDT OOK VOOR STATUS, NIET ALLEEN VOOR SPEL-DATA. Rob, 31 aug 2026: "je moet
    niets aannemen maar altijd en dan ook altijd factchecken."** Die dag somde ik elf Spec
    31-punten op als af/open, en Rob vroeg tweemaal of ik het écht gecontroleerd had. Beide keren
    terecht: één punt had ik nul keer aangeraakt, twee greps zochten naar **zelfverzonnen
    sleutelnamen**, en één regel had ik stilzwijgend laten vallen omdat mijn patroon niets vond.
    De conclusies klopten toevallig — dat maakt het erger, niet beter.
    **Een status uit een document citeren is géén controle.** `NEXT_SESSION.md` zei diezelfde
    dag dat 7 van de 11 beroepen ongecontroleerd waren; dat was 's ochtends waar en 's middags
    niet meer, en ik gaf het door als feit.
    Dus, verplicht, elke keer:
    1. **Meet het in de bron** — de code, het bestand, de client — niet in een aantekening
       erover. Een aantekening is een claim mét een datum, geen bewijs.
    2. 🔴 **Een leeg zoekresultaat bewijst NIETS zonder positieve controle in dezelfde run.**
       Bewijs eerst dat je patroon iets vindt dat er zéker is. GEMETEN diezelfde dag: `grep
       RING_OF_GLORY` gaf nul treffers in `enUS.lua` — de sleutel heet daar `RINGOFGLORY`. Was
       ik gestopt, dan had ik gemeld dat een delve geen tips had. Zie [[silence-is-not-absence]].
    3. **Zeg per bewering of hij GEMETEN of AFGELEID is.** Een tabel waarin die twee er hetzelfde
       uitzien is een tabel die liegt over zijn eigen betrouwbaarheid.
    4. **Kun je iets niet meten, zeg dat** in plaats van het weg te laten. Weglaten leest als
       "gecontroleerd en in orde".
    5. 🔴 **EN WERK `docs/NEXT_SESSION.md` BIJ IN DEZELFDE COMMIT — Rob, 2 sep 2026:** *"dit moet
       eigenlijk altijd gebeuren als er iets verandert, vind je niet?"* Ja. Verandert de status van
       iets dat daar staat, dan gaat die regel mee met de code, niet "straks even".
       ⚠️ **Waaróm dit steeds misgaat:** bijwerken komt aan het *eind*, als het werk al klaar
       voelt, en dan is het optioneel geworden. Bind het aan de commit en het is dat niet meer.
       📌 Dit is geen aparte regel maar punt 1 van deze lijst van de andere kant: als een
       aantekening een claim mét een datum is, dan is een niet-bijgewerkte aantekening een claim
       die je zélf onwaar hebt gemaakt en toch hebt laten staan. Twee keer gemeten wat dat kost —
       zeven "ongecontroleerde" beroepen die Rob die ochtend had gemeten (31 aug), en `A Toxic
       Tour` dat als open vraag bleef staan nadat hij beantwoord was (2 sep). Beide keren citeerde
       ik mijn eigen verouderde aantekening als bewijs.
  - **Ask the client instead.** Write the answer to `ns.db.<something>`, have Rob `/reload`, then read the SavedVariables file. `scannedIds` in the automap dump and `/mh events` exist for exactly this. Wowhead (12.0.7) and the official API wiki are fine for candidates too — the client settles it.
- **Rob's in-game `/reload` is the final syntax check.** Do a static check too where possible (see Build & verify), but assume Rob will reload and report errors.
- **Git & CurseForge are Rob's job.** Provide the exact commands + checklist, but do not push releases or trigger uploads unless Rob explicitly says to run them. (In Claude Code you *can* run git with permission — still confirm with Rob before commit/push/tag on a release.)
- **Version bumps & releases only when Rob says "af"/"go".** Don't bump the version or write release docs pre-emptively.
- **Big releases: consider Beta-first on CurseForge** (Cisca-test) before Release — Rob decides.

### 🔴 3 okt 2026: welke helper voor welk werk

Rob: *"kunnen we dat niet meer fout doen?"* Helpers (subagents) altijd uit `AddOns/.claude/agents/`, nooit
`general-purpose` — die heeft geen vaste denkstand.
- **Uitzoeken** (spelmechaniek, getallen, bronnen, klopt-deze-tekst, testvragen): `mh-research`, of `tips-xhigh` voor
  bazen-rondes. Opus, **extra high** (gekozen na de effort-test van 2 okt).
- **Herschrijven uit een klaar onderzoek en vertalen**: `mh-writer`. Opus, medium. Mag sinds 8 okt de bestanden
  bewerken die de opdracht noemt (daarvoor zei zijn eigen regel "alleen lezen" en weigerde hij soms).
- **Status nalopen** ("staat dit nog open?", tellen, waar wordt X gebruikt — ook in `docs/`): `mh-sweep`. Haiku, goedkoop,
  alleen lezen. Sinds 8 okt, omdat `mh-research` volgens zijn eigen regel niets in `docs/` leest. ⚠️ Haiku is zwakker:
  elke "is af" van mh-sweep controleer ik zelf in de code voordat ik het aan Rob meld.

### 🔑 10 nov 2026: spel-data snel, zonder browser — `tools/gamedata.py`

Rob: *"kunnen we niet iets bouwen … om wowhead sneller te bekijken?"* → *"Ja, bouw het"*. Aanleiding: de vraag "waar leert
mijn druid maces" kostte een helper 70 stappen en 7,5 minuut, vooral door Wowhead-403's in het browservenster.
GEMETEN die dag, gewone Python, ~0,2 s per vraag: **wago.tools DB2-CSV** (Blizzards eigen tabellen per build, ook
Forever `wowf`) en **Wowhead-tooltip-JSON** (`nether.wowhead.com/[forever/]tooltip/npc/<id>`: naam, ondertitel, zone,
álle spawn-coördinaten). De gewone `www.wowhead.com`-pagina's blijven 403 voor scripts (en een CAPTCHA na een paar
browserloads) — dus alleen voor wat de tooltip niet heeft, zoals de "Teaches"-tab.
- Via de voordeur, bv. `run gamedata npc 11865 --game forever`, `run gamedata db2 SkillRaceClassInfo SkillID=54
  --game forever`, `run gamedata builds`, `run gamedata help`. Filters `Col=a,b`, `Col~tekst`, `Col!=x`;
  `--cols`, `--limit`, `--count`, `--locale deDE`.
- Cache in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache` (buiten repo én WoW-map). DB2 per build blijft; tooltips 3 dagen.
- DB2 = structuur en id's, geen serverfeiten (wie wat leert, prijzen, droprates). Een leeg filter bewijst niets zonder
  een filter dat zéker raakt in dezelfde run.
- `mh-research` (`AddOns/.claude/agents/mh-research.md`) kent dit sinds die dag: eerst gamedata, dan de browser.

### ⚠️ Shell-regels (kort; het verhaal en de metingen staan in `docs/CLAUDE_HISTORIE.md`)

Waarom: een toestemmingsregel matcht een commando als TEKST. Wat niet precies zo in de allowlist staat, geeft Rob een prompt.

**Afgedwongen door `tools/bash_guard.py`** (PreToolUse-hook in `AddOns/.claude/settings.json`, GEMETEN 11 nov 2026): geen
`&&`, `||`, `;`, pijp, heredoc, `python -c` of `python -`, en de PowerShell-tool helemaal niet (ook niet voor helpers).

**Niet afgedwongen — zelf opletten:**
- `_probe.py` en `git_stage.py` nooit met argumenten: job in `<scratchpad>/probe_job.txt`, lijst in `<scratchpad>/stage.txt`.
  Hun regel heeft geen `*`, dus een argument is een prompt.
- Dat geldt voor elk allowlist-item zonder `*`: kijk vóór je iets uitbreidt of de regel een ster heeft.
- Een nieuw script of scratch-script nooit direct (`python <pad>`), altijd via de voordeur: `run <tool> …` of
  `scratch <naam>` in `probe_job.txt`. Een nieuw pad staat niet in de allowlist.
- Geen extra vlaggen op een bestaand commando (`python -X utf8 …` is een andere tekst); los het op ín het script.
- Geen redirects (`2>&1`, `> bestand`): de guard ziet ze niet, maar ze maken een commando net zo onmatchbaar.
- git nooit met bestandsnamen als argument (ook niet `-- pad`): dan valt de ingebouwde dekking weg (GEMETEN 28 aug).
  Per bestand filteren via `_probe.py` (`scratch filelog.py <pad>`), stagen via `git_stage.py`.
- Commit-tekst via `git commit -F <scratchpad>/msg.txt`.
- Absolute paden en `git -C "<repo>"`: de werkmap valt tussen calls terug naar `Interface/AddOns`.
- Bestanden zoeken en lezen met Glob, Grep en Read; die vragen nooit (dus ook geen `Get-ChildItem` of `find`).
- Uitzonderingen, elk in een eigen call: `tools/package.ps1` (release) en `tools/copy_to_ptr.bat`.
- Een nieuwe toestemmingsregel werkt pas na een herstart (`settings.json` wordt alleen bij opstarten gelezen). Zet regels
  in `settings.json`; `settings.local.json` wordt door de app teruggeschreven. Meer regels lossen dit nooit op.
- Bestaande regels in de vorm `Bash(x *)` niet omschrijven: die vorm is goed (GEMETEN 28 aug).

### Build & verify

- **Syntax check Lua** before handing off. If `luacheck` or `luac` is available, use it; otherwise a Lua parser. Rob's `/reload` is the final word.
- **Package for CurseForge:** `powershell -ExecutionPolicy Bypass -File tools\package.ps1` → `dist\MidnightHelper-<version>.zip` (reads version from the `.toc`). The script **fails the build** if any `.bat`/`.cmd`/`.ps1`/`.py`/`.exe` slips into the zip. Zip root must be exactly `MidnightHelper/`; `tools/`, `data/`, `docs/` and dev markdown are excluded.
- See `RELEASE_CHECKLIST.md` for the full release flow.
- ⚠️ **The repo IS the live AddOns folder.** There is no sync script and no staging copy — every
  edit lands in Rob's running game immediately. (This file used to claim they were separate; that
  was wrong, and the mistake below is what it cost.)
- 📌 **Since 25 Oct 2026 the git DATA lives outside the WoW folder, in `E:\MidnightHelper-git`.** `.git` in the repo is
  a one-line FILE (`gitdir: E:/MidnightHelper-git`). Reason (measured in Battle.net's logs): its permission check on
  `E:\World of Warcraft\` tripped over git's read-only objects and offered a fake "update" on almost every start.
  `git -C "<repo>"` works unchanged. Never move it back, and any tool that skips `.git` must skip the file too (/XF).
- ⚠️ **Write files ATOMICALLY.** A plain `open(path, "w")` truncates first and writes after, so
  there is a window where the file on disk is empty or half-finished. On 2026-07-22 Rob logged in
  during exactly that window while `Locales/enUS.lua` was being rewritten: the locale table broke
  off mid-file and his Great Vault popup rendered raw keys (`VAULT_REMINDER_POPUP_TITLE`). Nothing
  was wrong with the addon. Always write to a temp file and rename — `os.replace` is atomic, so the
  game sees either the old file or the new one, never something in between:
  ```python
  io.open(p + ".tmp", "w", encoding="utf-8", newline="").write(t)
  os.replace(p + ".tmp", p)
  ```
  The Write/Edit tools are fine; this applies to scripted rewrites.

### 🔴 Bouw je iets dat kan zwijgen, bouw dan een manier om te zien dát het zweeg

Uit Spec 30, en op 26 aug 2026 duur betaald. Deze addon staat vol met *"zwijg als je het
niet zeker weet"* — `issecretvalue`-guards in 36 bestanden, `ns.Aura` waar `nil`
**onleesbaar** betekent en niet **afwezig**, en de regel dat een lege API-uitkomst niets
bewijst. Dat is goed ontwerp, maar het maakt **stilte de normale uitkomst**, en van
buitenaf is correct zwijgen niet te onderscheiden van kapot zijn.

Elke module waarvan de normale uitkomst "niets doen" is, krijgt daarom een
`/mh <ding>`-diagnose die **de beslissing én de reden** print, en waar iets zichtbaars
hoort te gebeuren een manier om dat te tonen zonder op de echte trigger te wachten.
Verplicht als de trigger niet op afroep is, als het gedrag in combat anders is, of als de
toestand niet te reproduceren is.

- **Precedenten die zich al terugbetaald hebben:** `/mh arrow` (standing down on purpose
  en echt kapot zien er van buiten identiek uit), `/mh glow`, `/mh dispeltest`.
- ⚠️ **De test moet door dezelfde deur als het spel.** Geen `if testMode`-takken in het
  echte pad; `ns.FireAccessibleAlert` bestaat zodat de test dezelfde cooldown krijgt. Een
  test die de gap overslaat, slaagt juist op de build waar de dubbel-alarm-bug in zit.
- ⚠️ **En verzin geen toestand die de client zelf maakt.** Een secret value kun je in Lua
  niet nabouwen; `/mh dispeltest` zégt dat dus, in plaats van een nep-secret te testen die
  zich anders gedraagt.
- 📌 **Niet met terugwerkende kracht op alles** — wel bij nieuwe modules, en bij bestaande
  zodra je ze toch aanraakt.

### Layout

- `MidnightHelper.toc` — load order + metadata (`## Version`, `## Interface 120007`). Adding a module = add its file here.
- `Core.lua`, `UI.lua`, `Config.lua` — bootstrap, main window, config.
- `Modules/` — one file per feature (e.g. `NativeArrow.lua`, `MissingBuff.lua`, `Openables.lua`, `FastMark.lua`, `KeyboardLayoutPrototype.lua`, `KeybindAutoMap.lua`, `KeybindRoles_*.lua`, `Achievements.lua`, `Delves.lua`, `Changelog.lua`, `SettingsPage.lua`).
  - `Modules/Travel/` is the one subfolder (the travel module, 16 Oct 2026). Tools that scan `Modules/` must include subfolders: `tools/lint_addon.py` does so through `module_files()` — use that, not a new `Modules/*.lua` glob (six checks were blind to `Modules/Travel/` until that day).
- `Locales/` — one pack per language + the resolver + a fill-file (see Localization).
- `docs/` — dev notes, per-release CurseForge notes (`CURSEFORGE_<version>.md`), plans, handoffs. `docs/NEXT_SESSION.md` is the running state/handoff log — read it for current context.
  - ⚠️ **Gesplitst op 2 sep 2026** (4445 regels, alleen de bovenste 226 leefden) **en opnieuw op
    6 nov 2026** (13354 regels — drie keer zo lang als de eerste keer, in twee maanden). De
    historie staat in `docs/NEXT_SESSION_ARCHIVE.md`, nieuwste bovenaan; nieuwe regels horen
    bovenaan `NEXT_SESSION.md`. 📌 De reden is niet netheid maar betrouwbaarheid: hoe langer dat
    bestand werd, hoe vaker er iets van tweeduizend regels diep als actueel werd geciteerd — wat
    op 31 aug en 2 sep allebei gebeurd is.
  - 🔴 **GRENS: ~1500 regels.** Is `NEXT_SESSION.md` langer, splits dan eerst, vóór je er iets
    aan toevoegt. Knip bij een kop van ongeveer een week oud, en nooit vóór een kop waar een
    nieuwere sectie naar verwijst ("zie 31 okt laat"). Altijd eerst de proefrun:
    `python "<repo>/tools/_probe.py" run split_handoff --resplit "## <kop>"`, dan met `--write`.
    🔴 **Nooit `split_handoff --write` zonder `--resplit`**: dat schrijft het archief opnieuw en
    wist juli–oktober. Het script weigert het nu, maar weet waarom. Rob, 6 nov: *"Ja"* op het
    voorstel om het briefje kort te houden in plaats van een tweede statusbestand te maken.
  - 📌 Onderaan het levende bestand staat een index van oudere secties die **nog als open lezen**.
    Die lijst is bewust te ruim (een verlopen regel kost tien seconden, een begraven openstaand
    punt kost meer) en is één keer nalopen waard. Na de splitsing van 6 nov: 18 punten, nog niet
    nagelopen.

### Key systems & conventions

#### Localization (`ns:L`)
- `ns:L(key)` resolves against the active pack and **falls back to `enUS`** if a key is missing — so a missing translation shows English, never a raw key. Nothing is "broken" if only `enUS` has a key.
- Language packs: `Locales/<code>.lua` (`enUS`, `deDE`, `frFR`, `esES`, `ptBR`, `itIT`, `nlNL`) register into `ns._mhLocales[code]`. Settings-page strings live in `Locales/SettingsPage.lua`.
- `Locales/Translations2026.lua` adds post-2025 translations for **de/fr/es/pt/it** through `fill(code, patch)`. Add new translations here.
  - 🔴 **`fill()` DOES OVERWRITE — this line said "only if the pack lacks it" and was wrong.** Measured 10 Sep 2026 (Spec 38 §1c, `Translations2026.lua:44`): a key is set when the pack's value is `nil` **or identical to the enUS text**. The packs copy every enUS string at load, so a pure "fill if missing" would never fire - the comment above `fill()` says so, with numbers. What it never touches is a value that differs from English (someone's real translation) or a key listed in `Locales/KeepEnglish.lua`.
  - ⚠️ So an English value in a pack is **not** a way to keep a term English: `fill()` replaces it. Declare it in `KeepEnglish.lua`. Spec 38 found the effect on screen: the relog badge became "(neu einloggen)" in German, and the vault letters "M D R" in French and Spanish.
- **Workflow for a new user-facing string:** add it to `enUS.lua` (and `nlNL.lua`), then add translations to the other 5 via `Translations2026.lua`. `nlNL` is manual-only (never auto-selected). `CHANGELOG_*` keys stay **English** on purpose (fallback).
- **What never gets translated.** The rules existed but were scattered across four file headers; collected here 14 aug 2026 because they are easy to break and nothing checks them.
  - 🔴🔴 **THE RULE, 20 Oct 2026 (Rob: "als een bepaald land of een bepaalde taalcode het in het Duits of in het andere taal geeft, dan is dat altijd degene die de voorkeur krijgt"): in de/fr/es/esMX/pt/it/ru, EVERY game name — places, NPCs, items, currencies (Corrosive Coin/Soul too), achievements, quests, spells, track words — is the name THAT client shows, measured in Blizzard data (wago DB2, per locale). No exceptions, no "stays English". Not measured yet = measure it, don't guess. enUS and nlNL keep English (no Dutch client). Measured list: `docs/CLIENT_NAMES_2026-10-20.md`. Everything below that says a name stays English is overruled by this line.**
  - 🔴 **CHANGED 11 Oct 2026 (Rob: "jouw advies"): in the de/fr/es/pt/it/ru packs and the esMX overlay, place names (zones, cities, subzones, delves, ritual sites), dungeon/raid names, achievement names and the delve items use the name THAT client shows, measured in Blizzard data (scratchpad PLACE_NAMES.md, INSTANCE_ACH_NAMES.md, COFFER_NAMES.md).** enUS and nlNL keep the English names (no Dutch client). The paragraph below is the old rule; it still holds for NPC, rare, mount and boss names until someone measures and switches those too.
  - **Proper nouns Blizzard owns:** zone, NPC, rare, mount, item and **currency names**, quest titles, and **achievement names**. Translating an achievement title invents a name Blizzard did not use, and the player's own Achievements pane will disagree with us (`Translations2026.lua:2289`). Same for `Corrosive Coin`/`Corrosive Soul`: the name is English in every pack, the sentence around it is not.
  - 🔴 **Game terms — CHANGED 15 Nov 2026 (Rob, in the build chat: "Ja, pas Claude.md aan met de plus en alle andere vaste spelnamen, krijg je in elke taal de naam uit het spel").** Mythic+, PvP, Raid, Renown, Knowledge Points/KP, Vault, Tier, ilvl, Keys, Shards and every other fixed game name: in de/fr/es/esMX/pt/it/ru the word THAT client shows (measure it, e.g. GlobalStrings; Mythic+ = 50146: Mythisch+ / Mythique + / Mítica+ / Mítico+ (esMX, ptBR) / Mitica+). enUS and nlNL keep the English spelling. The line above about proper nouns staying English is overruled the same way. Not measured yet = measure, don't guess.
  - 🔴 **Bountiful is NO LONGER on that list either (Rob, 11 Oct 2026: "Bountiful ook het woord uit het spel").** Measured in Blizzard data (wago 12.1.0.69933, AreaPOI label + GlobalStrings 52689/52760): deDE Großzügige Tiefe(n), frFR Gouffre(s) abondant(s), esES Profundidad(es) pródiga(s), ptBR Imersão/Imersões Abundante(s), itIT Scorribanda/Scorribande Fruttuosa/Fruttuose. The delve ITEMS follow the same rule since 11 Oct 2026 (Rob: "jouw advies"; measured names in scratchpad COFFER_NAMES.md): Restored Coffer Key (de Restaurierter Kastenschlüssel …), Coffer Key Shard, Bountiful Coffer (de Großzügiger Kasten), Bountiful Heavy Trunk, Trovehunter's Bounty, Hidden Trove, and the Eversong Diamond gems — the name the player's client shows, never a half-translation. Same for the quest line **Delver's Call** (QuestLine 6051, build chat 11 Oct 2026): de Ruf des Tiefenforschers, fr Appel du Gouffre, es Llamada de explorador de profundidades, pt Chamado do Imersor, it Chiamata alla Scorribanda, ru Вызов в вылазку (measured: DB2 + Wowhead quest titles) — one name per pack, no invented variants. esMX players get the esES pack; since 11 Oct 2026 `Locales/esMX.lua` overwrites, on an esMX client only, the ~510 esES lines whose game word the Mexican client says differently (abismo, calabozo, Gran bóveda, Reconocimiento, abundante, Mítico …; measured, scratchpad esMX/ESMX_TERMS.md). ⚠️ When you change an esES text containing such a word, update its esMX.lua line too — check_drift does not track esMX. The esES pack itself avoids "coger" (vulgar in Mexico), vosotros and usted.
  - 🔴 **Delves is NO LONGER on that list (Rob, 11 Oct 2026).** The de/fr/es/pt/it clients show their own word (GlobalStrings, measured by the site chat): deDE Tiefe/Tiefen, frFR Gouffre(s) (masculine), esES Profundidad(es), ptBR Imersão/Imersões, itIT Scorribanda/Scorribande. Use the client word in those packs; enUS and nlNL keep "Delve" (there is no Dutch client). Same test as the crest rule below: what does THIS player's client show.
  - **`CHANGELOG_<version>_<n>`** — the changelog ENTRY lines, English everywhere, on purpose
    (since 2.4.0). ⚠️ **Not the whole `CHANGELOG_*` namespace**, which is how this used to be
    written and it misleads: the window's chrome has always been translated — `CHANGELOG_CB_NEVER`
    and `CHANGELOG_CB_UNTIL_NEXT` exist in all seven packs, and `CHANGELOG_ASK` (Spec 31 B4)
    follows them. A translation agent flagged the wording on 1 Sep 2026 as a convention being
    broken; measuring the packs showed the convention was narrower than its own description.
  - **Markup:** `%s`/`%d`/`%%`, `|cff…|r` pairs around the same words, `|n` where the layout needs it, and the `->` arrow in menu paths (`docs/TRANSLATE_START_HERE.md`).
  - 🔴 **The test is "what does THIS player's client show", not "is this word translatable".**
    Rob, 28 aug 2026, after checking crests with Carola: she did not recognise "Kampioen
    crest" as the *Champion Crest* on her screen. **There is no Dutch WoW client**, so a
    Dutch player always sees Blizzard's English terms — translating one in `nlNL` names a
    thing that exists on no screen anywhere. German and French are real client languages, so
    translating there can be right. **One language translating a term says nothing about
    another.** Measured that day: `DAWNCREST_TIER_CHAMPION` is "Champion" in de/fr/it but
    "Kampioen"/"Campeón"/"Campeão" in nl/es/pt, with nobody having decided that on purpose.
  - ⚠️ **The article around an English name follows the language, not the name.** The packs write "der Coiled Isle", "la Coiled Isle", "na Coiled Isle", "de Coiled Isle" — the English "The" is dropped. On 14 aug the new Codex bodies shipped "auf The Coiled Isle" in six languages while the same feature's dashboard strings, two files away, already said "auf der Coiled Isle". Check the habit with a grep before inventing one.
  - ⚠️ **And "currency" itself is not settled by rule but by pack.** `itIT` and `nlNL` keep the English word (12 and 10 uses in `Codex.lua`); de/fr/es/pt translate it (14 each). Grep the pack before writing the sentence.
- 🔴 **Na ELKE correctie aan een enUS-string: `python tools/check_drift.py`.** De vijf packs blijven dan de oude bewering doen — `ns:L` valt alleen terug op enUS als een key *ontbreekt*, niet als hij aanwezig is. Op 26 aug stonden zo 7 keys los, waaronder `VALEERA_RUN_FMT`, dat in vijf talen nog steeds de claim droeg die we op 20 aug juist hadden ingetrokken.
  - 🔴 **WIJ VERTALEN ZELF. "Naar #translations" was een dood spoor** (Rob, 30 aug 2026: *"er is nog helemaal niemand op Discord"*). Die regel stond hier maandenlang en betekende in de praktijk "wordt nooit gerepareerd" — een verouderde vertaling die iets onwaars beweert is erger dan een zorgvuldige die we zelf maken. Dus: drift zelf wegwerken, mét de regels hieronder (markup, eigennamen, `KEEP_ENGLISH`), en drift níét met `fill()` dichtplakken.
  - ⚠️ **Zeg wél welke van ons zijn.** Een zelfgemaakte vertaling is niet nagekeken door een moedertaalspreker. Verschijnt er ooit iemand, dan moet die weten waar hij moet kijken; noteer het in de commit en in `docs/TRANSLATION_DRIFT.md`'s opvolger, niet in het pack zelf.
  - ⚠️ **En de checker meet HERKOMST, niet inhoud.** Gemeten 30 aug: van 11 gedrifte keys waren er **5 loos alarm** — `VALEERA_RUN_FMT`/`_NONE` zeggen "kills included" al in alle zes de talen, `SET_CONSREADY_TOGGLE_TITLE` klopt, `CURIO_NO_TEXT` is andere woorden met dezelfde betekenis, en `DAWNCREST_TIER_ADVENTURER` was een mechanische splitsing. Lees de tabel vóór je iets herschrijft; "gedrift" betekent alleen dat het Engels sindsdien veranderd is.
- **Verify translations by running them, not by counting them.** `lua5.1 tools/locale_probe.lua KEY [KEY …]` loads `Locales/` in `.toc` order and prints, per language, what `ns:L` resolves — OK / "still English" / nil. It runs the whole load **once per language** because the packs are locale-gated (`if GetLocale() ~= "deDE" then return end`), so one pass only ever builds enUS + nlNL.

#### Route arrow / navigation (`Modules/NativeArrow.lua`)
- A shared on-screen arrow + Blizzard user-waypoint driver for every route type.
- **Ownership convention:** a route claims the arrow with `ns._mhRouteOwner = "<type>"` (`rare`/`treasure`/`achievement`/`reset`) and sets it to `nil` **only when the route is truly finished — never on a zone change**.
- **Never couple arrow lifetime to `ns.lastTarget` alone** — several modules nil `ns.lastTarget` in zone handlers, which used to kill the arrow. NativeArrow caches its own `activeLead` and keys off the stable `_mhRouteOwner`. Modules that nil `ns.lastTarget` expose `ns.GetNearestIncomplete<X>Lead()` for the arrow to follow.
- Per-content icon/colour comes from an `OWNER_STYLE` table. If **TomTom** is driving, our arrow stays idle — its crazy arrow is the same kind of thing as ours. Otherwise **we draw**, including alongside WaypointUI.
- ⚠️ **Changed 5 Aug 2026.** We used to stand down for **WaypointUI** too, which quietly cancelled the route arrow for everyone who has that addon — most of Rob's testers. `/mh arrow` on his own machine, with TomTom off, read "wij sturen: ja / onze pijl getekend: nee". A feature a release announced and that silently never appears is worse than two indicators, and the two are not even the same: WaypointUI draws a pin at a place, ours gives a direction, a distance and the next stop's name. Restore the old behaviour per player with `/mh arrow yield`.
- ⚠️ **Do not hang information on the arrow's label.** Fixed 19 Aug 2026, and it is the same
  mistake as the WaypointUI one above wearing a different hat. The rare arrival hints ("this one
  roams", "comes out of a chest") were written onto the arrow's label — invisible to Rob, because
  he runs TomTom and we stand down for it, and invisible to every other TomTom user with him. The
  arrow is a place we *sometimes* own; a sentence the player needs is not conditional on that.
  Say it in chat (`ns.StartRareArrivalWatch` in `Rares.lua`), where no other addon can take it away.
- 🔴 **BUT CHAT IS A RECORD, NOT AN ANSWER IN PLACE — Rob, 3 sep 2026: *"dat ziet er goed uit, maar
  niemand kijkt in de chat"*.** Dit scherpt de regel hierboven aan, het draait hem niet om. Chat won
  van het pijl-label omdat dát label onzichtbaar is voor iedereen met TomTom; dat blijft waar. Maar
  het onderscheid dat telt is een ander:
  - **Een gebeurtenis die je mist** (een rare komt eraan, een route is gezet) → chat is prima; het
    blijft staan en je kunt terugscrollen.
  - **Het antwoord op "waarom gebeurt er niets als ik hierop druk"** → dat moet staan wáár je drukt,
    en het liefst vóórdat je drukt. Een klik die stil niets doet plus een chatregel die niemand
    leest, is van buiten precies hetzelfde als kapot.
  📌 Gemeten die dag: de Silvermoon-pins zetten onder level 80 terecht geen route meer en zeiden dat
  in chat. Rob zag het niet. Er staat nu een rode regel bovenaan het tabblad zelf. **Zet je iets uit,
  zet de uitleg dan in dezelfde kamer als de knop.**
- **`/mh arrow`** prints who is driving and whether a route ever published a target. Use it before debugging a "the arrow does not work" report: standing down on purpose and being genuinely broken look identical from outside.

#### Secure frames (WoW 12.x — read before touching markers/casting UI)
- Since patch 12.0, `SetRaidTarget` and `PlaceRaidMarker` are **protected**. Set raid target icons via a secure button `type="macro"`, `macrotext="/tm N"` (N=1–8, 0=clear); world markers via `type="worldmarker"`, `marker=N`, `action="set"/"clear"`. (See `FastMark.lua`.)
- A `SecureActionButtonTemplate` can only be re-anchored to its own parent or `UIParent`. A frame that **parents** a secure button (or is anchored-to by one) becomes **protected** and cannot be re-anchored/shown/hidden **in combat**; protection propagates up the parent chain.
- The clickable-in-combat pattern (see `MissingBuff.lua`): a separate non-secure visual frame stays visible; a secure button parented to `UIParent`, positioned independently out of combat, with `RegisterStateDriver(btn, "visibility", "[combat] hide; nil")`, strata `DIALOG`, `RegisterForClicks("AnyUp","AnyDown")`, and **cast by spell-ID** (names break on renamed pets).
- Draggable bars that parent secure buttons: only move/show/hide them **out of combat** (guard with `InCombatLockdown()`; defer to `PLAYER_REGEN_ENABLED`).

#### 12.x "secret values"
- Other units' aura `spellId`/tooltip `leftText` can be secret. Guard with `issecretvalue()` before comparing/using.

#### In-game changelog
- `Modules/Changelog.lua` holds `CHANGELOG_ENTRIES` (newest first: `{ version = "x.y.z", lines = { "CHANGELOG_XYZ_1", ... } }`), with the line texts as `CHANGELOG_<ver>_N` keys in `enUS.lua` (English only).

#### Release artifacts (keep in sync on a version bump)
- `MidnightHelper.toc` `## Version`
- `Modules/Changelog.lua` + `CHANGELOG_<ver>_*` in `enUS.lua` (**enUS only** — the in-game changelog has been English-only since 2.4.0)
- `RELEASE_NOTES.md` (repo root) — **the CurseForge release notes**. The packager uploads it *verbatim* (`.pkgmeta` → `manual-changelog`, `markup-type: markdown`), so it must hold **only the current release**, pure Markdown starting with a plain `# heading`, and stay identical to `docs/CURSEFORGE_<ver>.md`.
  - ✅ **THE LENGTH RULE IS DEAD — SETTLED 20 Aug 2026. Write what needs saying.** For months the auto-upload arrived backslash-escaped with its newlines collapsed (`\## Know your role`), and from 2.8.2 onward we responded by keeping the file "under ~40 lines and without bullet lists". Nine clean uploads followed. **The rule deserved none of the credit.** See the settlement below the table; the table stays as history, not as a constraint.

    | Release | Lines | Chars | Bullets | Auto-upload |
    |---|---|---|---|---|
    | 2.8.2 | 65 | 3164 | 9 | ❌ mangled |
    | 2.8.3 | 30 | 1433 | 1 | ✅ clean |
    | 2.8.4 | 55 | 2775 | 6 | ❌ mangled |
    | 2.9.0 | 38 | 1785 | 0 | ✅ clean |
    | 2.11.1 | 22 | 1110 | 0 | ✅ clean |
    | 2.12.0 | 37 | 1652 | 0 | ✅ clean |
    | 2.13.0 | 39 | 1937 | 0 | ✅ clean |
    | 2.14.0 | 40 | 1936 | 0 | ✅ clean |
    | 3.2.0 | 27 | 2341 | 0 | ✅ clean (twice) |
    | **3.3.0** | **58** | **4568** | **9** | ✅ **clean — the experiment** |
    | **3.7.3** | **82** | **4709** | **8** | ✅ **clean — the biggest yet, unremarkably** |

    ✅ **CONFIRMED AGAIN 31 Aug 2026, without it being an experiment.** 3.7.3 went up at **82
    lines and 4709 characters** — larger than the settling case on both axes, with 8 bullets —
    and Rob reported it clean and approved. 📌 The point is that nobody treated it as a risk:
    the notes were written the length the release deserved. That is what a dead rule looks like
    once it is properly dead.

    ✅ **SETTLED 20 Aug 2026, by deliberately breaking the rule.** 3.3.0 went up at **58 lines, 4568 characters and 9 bullet points** — larger on every axis than both mangled releases — and rendered perfectly. Rob confirmed it in two screenshots: the `# Midnight Helper 3.3.0` heading clean with no backslash, paragraphs intact, and the four-item list under "Three slots that could never get advice" rendering as a real bulleted list. **Length, character count and bullets are all cleared.** Write the release notes the length the release deserves.

    **Why the rule looked true for nine releases, and why that was a trap.** The last mangled upload was 20 Jul 2026. From 2.9.0 on we wrote short, and every upload was clean — but `.github/workflows/release.yml` pins `BigWigsMods/packager@v2`, a *floating* tag whose code can change under us silently, and the fault was always in the upload path rather than the file (Rob's hand-paste of the identical source always rendered fine). So two explanations fit all nine data points equally: our rule worked, or the packager was fixed upstream in July and our rule had been doing nothing since. **Being careful can never distinguish those.** Only a deliberate violation can, and Rob was the one who asked for it — "misschien was er toen wel wat anders fout, toch?"

    🔴 **Two claims here were also simply false, and were restated as fact every release.** They said no clean upload had ever carried a bullet. Counted from the archived files (`grep -c "^[-*] " docs/CURSEFORGE_*.md`) rather than from the summary: **2.8.3 uploaded clean with one bullet**, and it is in the table directly above the sentence that denied it. Lesson worth keeping past this section: a summary written beside its own evidence still needs checking against that evidence.

    ⚠️ **What is still true.** `RELEASE_NOTES.md` holds **only the current release**, is pure Markdown starting with a plain `# heading`, and stays byte-identical to `docs/CURSEFORGE_<ver>.md` (`diff` them before committing). And if a release ever arrives mangled again, that is *new* information about the packager — record the exact shape, do not quietly reintroduce a length limit.
  - **Earlier theories, all DISPROVEN — do not revive them.** HTML in the file (2.7.0), then a leading `<!-- HTML comment -->` (2.8.0), then "pure Markdown fixes it" (2.8.1, still mangled at 60+ lines). Rob also pasted the *identical* source into CF's own editor and it rendered perfectly, which puts the fault in the upload path, not the file's contents.
  - If a release ever arrives wrong again: CF page → the file → Changelog → Markdown mode → paste `docs/CURSEFORGE_<ver>.md`. That fallback costs Rob two minutes and is the reason the 3.3.0 experiment was safe to run at all.
- `CHANGELOG.md` (full history)
- `docs/CURSEFORGE_<ver>.md` (per-version Markdown archive, paste-ready if the CF page needs fixing by hand)
- `CURSEFORGE_DESCRIPTION.md` (repo root — the **canonical** CF page description; there is only this one). The packager does **not** upload this; Rob pastes it.

Full procedure: `docs/RELEASE_CHECKLIST.md`.

### Gotchas

- Some older files use **CRLF** line endings; keep them consistent when editing.
- Match the existing indentation style (tabs) in Lua files.
- Don't reintroduce library dependencies that were deliberately removed (e.g. borrowed `HereBeDragons`); prefer the game's own `C_Map` world coordinates.

<!-- einde oude CLAUDE.md -->

---

## 11 nov 2026 — de goedemorgen-ronde (stond in CLAUDE.md tussen "What this is" en "How to work with Rob")

Verplaatst in de bouwchat op Robs ja ("Ja, doe het"), opdracht B van de sparring-chat. De stappen en
harde regels staan nu kort in `docs/OCHTENDRONDE.md`; de wachter-tabel alleen nog in `docs/REGIE.md`, tabel 1.

## 🔴 Als Rob "goedemorgen" zegt: eerst ophalen, dan pas praten

Vanaf 2 sep 2026 pushen **vier cloud-wachters** naar `main` terwijl niemand aan de pc zit, elke
ochtend tussen 05:30 en 06:00 Robs tijd. Zonder ophalen werk je in een repo die achterloopt, en
dat merk je pas bij de eerste push.

| tijd (Rob) | wachter | schrijft | bewaakt |
|---|---|---|---|
| 05:30 | API | `docs/API_WATCH.md` | wat de addon **breekt** |
| 05:40 | PTR/roadmap | `docs/PTR_12.1_WATCH.md` | wat er nog **komt** |
| 05:50 | blue post/data | `docs/PTR_12.0.7_DATA.md` | welk **feit** we missen |
| 06:00 | content | `docs/CONTENT_WATCH.md` | waar de addon **liegt** |
| 04:15 | **MH nachtcontrole** (`trig_01EKor6SCGxyPJPurc4MML3P`, omgeving "Midnight Helper") | `docs/NACHTCONTROLE.md` | events (C1) en spel-nummers (C2) tegen de nieuwste build |
| zo 08:00 | **MH ideeënbus** (`trig_0168w6QPWBbUob5hYf5HXFWz`) | alleen het blok "Voorstellen van de wachter" onderaan `docs/IDEEEN.md` | max 3 ideeën per week |
| 08:15 | **MH regie — dagelijks overzicht** (`trig_017LQWJNvptK8hWLuByuEDzg`, omgeving "Midnight Helper", ook de site-repo, alleen lezen) | alleen `docs/REGIE.md` (+ telefoonmelding alleen bij nieuws) | het geheel: wie wat doet, wat scheefloopt, wat op Rob wacht |

📌 **Sinds 11 nov 2026 een regisseur** (Rob: *"Ja, bouw hem"*; plan deel 8). In de ochtendronde: **lees eerst blok 0 van
`docs/REGIE.md`**. Op de pc doet het recept `/regisseur` dezelfde ronde, plus wat de cloud niet ziet.
Home Assistant start hem ook zodra Rob wakker is (06:20–08:15) en via de knop "Regisseur nu" op dashboard MH HQ
(`rest_command.regie_nu` in HA `packages/regie.yaml`, sleutel `regie_bearer` in HA `secrets.yaml`). Werkt dat niet meer:
401 = sleutel verlopen/fout → Rob maakt een nieuwe op claude.ai → Routines → MH regie → API-trigger.

📌 **Sinds 10 nov 2026 zes routines** (Rob: *"Ja, stap 4 en 5 mogen ook"*, bevestigd in de bouwchat). De twee nieuwe
hebben bewust namen die NIET op de vier oude lijken (les van 12 sep). In de ochtendronde: lees ook de laatste regel van
`docs/NACHTCONTROLE.md` (staat de snapshot achter → `run event_snapshot --write`) en, op maandag, de voorstellen van de
ideeënbus — verplaats ze naar Open of Nee; Rob beslist.
📌 **Sinds 11 nov 2026 dekken de vier ochtendwachters ook WoW: Forever** (Rob: *"Ja, voeg Forever toe aan de wachters"*).
Hun opdracht eindigt met een verwijzing naar `docs/WATCHER_FOREVER.md`; de Forever-regels staan dáár, niet in de vier
opdrachten. Wijzig dat bestand alleen met Robs ja.

Ze rapporteren alleen; ze repareren nooit. Elk raakt precies één bestand aan.

🔴 **Exa kan een WEEK OUDE PAGINA teruggeven, en dat is aan niets te zien.** GEMETEN 3 sep 2026:
`web_fetch_exa` op news.blizzard.com gaf een pagina met als titel *"Hotfixes: August 27, 2026"* —
ouder dan wat de run van de dág ervoor al gelezen had. De API-wachter ving het alleen doordat hij
tegen zijn eigen logboek vergeleek; de PTR-wachter liep er dezelfde ochtend tegenaan op
bluetracker.gg en telde het terecht niet mee. Zonder die vangst had er gestaan *"niets sinds
27 aug"*, terwijl er twee dagen aan hotfixes lagen.
✅ Alle vier de routines dragen sinds 3 sep de regel *"hang een `?nocache=JJJJMMDD` achter elke
Exa-URL"* — geverifieerd byte-voor-byte tegen wat de server opslaat, niet alleen op HTTP 200.
📌 En de bredere vorm, want die geldt overal: **is het nieuwste dat je ziet ouder dan wat je eigen
aantekening gisteren al noemde, dan kijk je naar een cache en niet naar de werkelijkheid.** Dat is
dezelfde val als [[silence-is-not-absence]], maar met een tijdstempel erop die gezond oogt.

Dus bij een groet of de eerste boodschap van de dag, ongevraagd en in deze volgorde:

1. **`git -C "<repo>" status` EERST.** Op 2 sep stond `docs/API_WATCH.md` gewijzigd-maar-
   ongecommit in de working tree, met een `.git/index.lock` die de pull blokkeerde. Een lege pull
   bewijst dus niet dat er niets gebeurd is — het werk kan op schijf staan zonder ooit in een
   commit te belanden.
   ✅ **Staat een van de vier wachter-bestanden uit de tabel gewijzigd-maar-ongecommit, commit het
   dan meteen** — alleen dat bestand, via `stage.txt` + `git_stage.py`, met als boodschap *"Commit
   the «wachter» watcher's entry of «datum», left uncommitted on disk"*. Pas daarna pullen:
   met een vuile working tree weigert `pull --rebase`. Rob, 10 sep: *"commit die API_WATCH maar
   mee, en hoe kunnen we dat voortaan wel laten gebeuren?"* — dit is het antwoord.
   ⚠️ **Kijk eerst wát er staat:** een nieuwe `- [JJJJ-MM-DD]`-regel onderaan is wachter-werk; iets
   anders (een halve regel, een wijziging midden in het bestand) meld je in plaats van te committen.
   ⚠️ **Geeft de pull daarna een conflict in dat bestand** (11 sep: de cloud-wachter had diezelfde
   dag óók een regel gepusht), **houd dan beide regels**: eerst de gepushte, dan de lokale, met een
   lege regel ertussen. Markeringen weg, `git_stage.py`, dan
   `git -C "<repo>" -c core.editor=true rebase --continue` (zonder `-c` opent git een editor).
   ✅ **DE SCHRIJVER IS GEVONDEN — 12 sep 2026.** Een **Cowork**-taak (de agentmodus van de
   desktopapp, draait in een lokale VM met deze map gemount): `midnight-helper--api-wachter`,
   `C:\Users\RobHu\Claude\Scheduled\midnight-helper--api-wachter\SKILL.md`, aangemaakt 18 aug,
   dagelijks 06:00 lokaal. Zijn opdracht zegt letterlijk *"Voeg je bevindingen toe aan
   `docs/API_WATCH.md` … geen commits"*. Dat zijn precies de wees-regels van 2, 5, 7, 10 en 11 sep, en
   de sandbox verklaart de `EGRESS_BLOCKED` in hun tekst. Twee zustertaken schrijven op dezelfde
   manier naar `PTR_12.0.7_DATA.md` en `PTR_12.1_WATCH.md`, met opdrachten uit juni.
   ⚠️ Een run in september staat niet in `main.log`; de toewijzing is afgeleid, wel sterk.
   📌 **Waarom het twee weken duurde:** `list_scheduled_tasks` toont alleen de taken van de Code-tab.
   Cowork-taken zie je alleen in `%APPDATA%\Claude\logs\main*.log`
   (`[ScheduledTasks] Spawning new session for scheduled task …`). GEMETEN uitgesloten op 12 sep: 7
   cloud-routines, 2 Code-tab-taken, 394 Windows-taken, de cron van deze sessie en andere
   desktopsessies. Memory: `cowork-scheduled-tasks-local`.
   ✅ **Verwijderd door Rob op 12 sep**; GEMETEN dat `C:\Users\RobHu\Claude\Scheduled\` leeg is. Duikt er
   tóch weer een wees-regel op, dan is er een nieuwe lokale schrijver: kijk eerst in die map en in
   `main*.log`. Het recept hierboven (committen, dan pullen) blijft de terugval.
   🔴 **LET OP DE NAMEN. De cloud-routines en de Cowork-taken lijken op elkaar** ("API watch" /
   "api-wachter", "blue post / data watch" / "bluepost-check", "PTR / roadmap watch" /
   "ptr-12-1-watch"). Op 12 sep zijn daardoor de drie verkeerde verwijderd: de **cloud**-wachters.
   Diezelfde ochtend zijn ze teruggezet uit een `RemoteTrigger list` van eerder die dag, en een script
   bevestigde byte-voor-byte gelijkheid van opdracht, schema, model, tools, repo en connectoren
   (nieuwe ID's `trig_01FLuvPV5NAb2UEN4e1fboTS`, `trig_018jpghYW8vRpDsj9qkWWD8f`,
   `trig_015Bz5PbUNrgr6x7KTiSXVqe`). 📌 Wie ooit routines laat opruimen: noem het ID en de plek
   (claude.ai → Routines, of desktopapp → Cowork → Scheduled), niet alleen de naam.
2. `git -C "<repo>" pull --rebase origin main`
3. Lees wat er nieuw in staat: de vier bestanden uit de tabel hierboven.
4. Kijk op CurseForge én GitHub: `run gh_inbox` (via `probe_job.txt`). Geen enkele wachter dekt mensen
   die ons willen helpen — Andy's vijf PR's lagen daardoor 17 dagen ongelezen, en op 1 okt 2026 bleek een
   CF-bugmelding (MrsBoojiePanda, debug-regel in de chat) óók 17 dagen ongezien. Sindsdien leest gh_inbox
   eerst de CF-reacties (open JSON: `curseforge.com/api/v1/mods/1528577/comments`; de gewone pagina geeft
   403). **Een 🔴 WAITING FOR AN ANSWER meld je Rob altijd, ook als de rest "niets" is.** Een draadje telt
   als beantwoord zodra Rob (twelveinchy) er met *Reply* in reageert; een losse nieuwe reactie telt niet.
4b. **Kijk welke van Robs andere addons zijn bijgewerkt:** `python "<repo>/tools/_probe.py" run
   addon_updates`. Sinds 22 sep 2026 (Rob: *"hebben we addons die geupdate zijn ook getest?"* → *"ja doe
   maar"*). Hij vergelijkt `## Version` met de vorige keer en print de top van elke changelog; **jij**
   oordeelt of iets MH raakt (taint, markers, secret values, TomTom, DBM-formaat, JustAC-data). Lezen is
   geen testen: zeg dat erbij, Robs `/reload` + BugSack is de test.
   📌 **Sinds 8 nov 2026 ook Forever** (`_forever_`, eigen seen-bestand) **en een wachtlijst** (Rob: *"sinds ik het op
   automatisch updaten heb gezet heb ik geen idee wat er verandert is"* → *"Ja, bouw maar"*). Een addon die op élk
   character uit staat (`WTF/.../AddOns.txt`) en een nieuwe versie krijgt, staat bovenaan met 🔔: meld die Rob altijd,
   met wat de maker veranderde — heeft hij geen changelog in de map, zoek het dan op CurseForge op. Rob praat Nederlands
   en wil per addon één zin over wat er voor HEM veranderde (niet alleen wat MH raakt), voor beide spellen.
4b'. **Kijk wat er in HandyNotes is veranderd:** `run handynotes_watch` (via `probe_job.txt`). Sinds 15 okt 2026 (Rob:
   *"op alles, en dat moet eigenlijk altijd"* — HandyNotes is volgens hem *"meestal de beste bron van allemaal"*). Hij print
   per zone de toegevoegde/verwijderde regels mét coördinaten en ID's, sinds de vorige keer (kopie in
   `tools/handynotes_snapshot/`, lokaal). **Jij** vergelijkt met MH's eigen data (DelveChestData, rares, schatten, Codex
   {WAY}-links) en neemt over wat beter is. Aanleiding: versie 158 gaf die dag élke Labyrinth-kist een quest-ID en 5
   zegelkisten die geen gids had — onzichtbaar zonder het bestand te openen.
4c. **Lees de mail van de site:** Gmail-connector, `search_threads` met
   `subject:(MH feedback OR MH vragenlijst) newer_than:3d` (afzender `feedback@midnighthelper.com`). Sinds 2 okt
   2026 (Rob: *"ik weet niet of we automatisch kijken in onze mail … anders moet deze alsnog in de
   ochtendroutine"*) — tot dan keek niemand: de cloud-wachters hebben geen Gmail. `[MH feedback]` = bug of wens
   (altijd melden, zoals een CF-reactie); `[MH vragenlijst]` = tel hem bij in `docs/SURVEY_RESULTS.md`. Robs eigen
   tests tellen niet mee (1 okt 21:09 UTC, "winnend staatslot"). Alleen lezen: nooit antwoorden, labelen of
   archiveren.
4d. **Lees de vragen van de site-chat:** `C:\Users\RobHu\Downloads\midnighthelper-site\drafts\BOUW_VRAAG.md` (Read, alleen
   lezen; de site-chat schrijft het, wij nooit). Sinds 10 nov 2026, plan deel 5 (Rob: *"het klopt allemaal, volgorde is
   goed"*). Een open vraag beantwoord je in **`docs/SITE_SEIN.md`** (ons prikbord, nieuwste regel bovenaan, statuswoorden
   *alleen op main / getagd / staat op CurseForge*). Bestaat het bestand niet of staat de lokale kopie achter, meld dat
   gewoon. Bij elke nieuwe functie, tag of CurseForge-upload werk je `SITE_SEIN.md` bij in dezelfde commit.
5. Vertel hem alleen wat hém raakt. De meeste dagen is dat "niets" — zeg dat dan ook, mét wat er
   gelezen is, zodat stilte te onderscheiden is van niet-kijken.

⚠️ **Het is nu 06:00 en de wachten schrijven vroeg, maar niet allemaal even vroeg.** Staat er nog
niets van vandaag, meld dat als *"heeft nog niet gedraaid"* en niet als *"niets gevonden"* —
dat is precies het verschil dat dit project al drie keer verkeerd om heeft gelezen.


## 11 nov 2026 — het shell-deel (stond in CLAUDE.md tussen "Spel-data snel" en "Build & verify")

Verplaatst in de bouwchat op Robs ja ("Ja, doe het"), opdracht A van de sparring-chat. In CLAUDE.md staat nu een
kort blok met alleen de regels die `tools/bash_guard.py` niet afdwingt.

## 🔴 26 sep 2026: `_probe.py` krijgt GEEN argumenten meer

GEMETEN: `settings.local.json` bevat 192 losse "Always allow"-regels voor `_probe.py" scratch <x>` en 66 voor
`_probe.py" run <x>`. De sterregel `Bash(python ".../_probe.py" *)` heeft dus nooit gematcht; elke run met
argumenten was een prompt. Waarom is niet vastgesteld. Argumentloze regels (`git_stage.py`, `lint_addon.py`,
`lua_syntax_check.py`) draaien wél schoon. Dus, net als `git_stage.py`:
1. Write `<scratchpad>/probe_job.txt` met één regel, bv. `scratch filelog.py Modules/X.lua` of
   `run check_drift --mark KEY`.
2. Draai altijd exact `python "E:/World of Warcraft/_retail_/Interface/AddOns/MidnightHelper/tools/_probe.py"`.
De job wordt na lezen hernoemd naar `probe_job.done.txt`. Overal hieronder waar `_probe.py run …` of
`_probe.py scratch …` staat: lees het als de inhoud van `probe_job.txt`.
Geschiedenis van één bestand: `scratch filelog.py <pad>` (git met een pad prompt, zie verderop).

## ⚠️ De PowerShell-tool: niet gebruiken

Op 11 aug 2026 stonden de prompts er ineens weer, terwijl er niets aan de regels was
veranderd. Oorzaak: ik was voor bestandsdatums overgestapt op de **PowerShell-tool** met
lange one-liners (`Get-ChildItem ... | ForEach-Object { ... } | Format-Table`). Elke zo'n
regel is uniek, dus geen enkele regel matcht — en "Always allow" schrijft dan de héle
regel letterlijk weg. Zo staan er inmiddels **938 regels in `settings.local.json`** die
samen bijna niets afvangen. Meer regels lossen dit dus niet op; het commando moet elke
keer dezelfde string zijn.

- **Alles wat scripting nodig heeft gaat door `tools/_probe.py`** — bestandsdatums,
  versies uit `.toc`'s, bulk-edits, tellingen. Het pad is vast en staat in de allowlist,
  dus de commandoregel verandert nooit. Het variabele deel hoort ín het script.
- 🔴 **EN DAT GELDT OOK VOOR NIEUW GEREEDSCHAP — GEMETEN 31 aug 2026.** De allowlist dekt
  precies **vijf** scriptpaden (`_probe`, `lua_syntax_check`, `lint_addon`, `lint_hook`,
  `git_stage`). Elk nieuw script is een nieuwe commandoregel en dus **een prompt bij élke
  run**. Die dag maakte ik er vier op één dag — `replay_advice`, `apply_agent_translation`,
  `fix_ptbr_valeera`, `audit_spell_placeholders` — goed voor zo'n tien prompts voordat Rob
  vroeg waarom ze bleven komen. Ik dacht dat deze regel over losse probeersels ging; hij gaat
  over de hele tools-map.
  **Dus: een blijvend werktuig krijgt nog steeds een eigen, goed benoemd bestand — maar je
  roept het aan via de voordeur:**
  ```
  python "<repo>/tools/_probe.py" run apply_agent_translation esES <bestand> --write
  ```
  `_probe.py *` staat al in de allowlist, dus dit vraagt nooit. Direct aanroepen
  (`python .../tools/apply_agent_translation.py`) werkt óók, maar kost Rob een prompt —
  doe dat niet.
  ⚠️ **Een nieuwe permissieregel toevoegen lost dit niet op**: `settings.json` wordt alleen
  bij het opstarten gelezen, dus die regel werkt pas de vólgende sessie. De voordeur werkt nu.
- **Bestanden zoeken/lezen doe je met Glob, Grep en Read.** Die vragen nooit toestemming.
  `Get-ChildItem -Recurse` is dus altijd de verkeerde keus.
- **Geen extra vlaggen op een bestaand commando.** `python -X utf8 tools/lint_addon.py`
  is een andere string dan `python tools/lint_addon.py` en matcht de regel niet meer. Los
  het op ín het script (de linter forceert nu zelf UTF-8 op stdout).
- Uitzondering: `tools/package.ps1` bij een release, en `tools/copy_to_ptr.bat` — beide
  vast, beide in een **eigen** tool-call.

## ⚠️ Shell-commando's: geen ketens, geen heredocs, geen inline scripts

Rob kreeg op 8-10 aug 2026 tientallen toestemmingsprompts omdat vrijwel elk commando de
vorm `cd "..." && python - <<'PY' ...` had. Zulke commando's zijn **niet statisch te
beoordelen**, dus er bestaat geen enkele toestemmingsregel die ze ooit kan matchen — de
prompt komt altijd. Hij heeft er drie keer om gevraagd en ik verviel er twee keer in terug.

### 📊 GEMETEN 15 aug 2026 — en het is erger dan de schatting hierboven

50 sessies, **6274 Bash-aanroepen**. Daarvan zijn er **5372 (86%) principieel onmatchbaar**:

| vorm | aantal |
|---|---|
| `&&` | 4820 |
| pijp `\|` | 442 |
| `;` | 87 |
| `\|\|` | 23 |
| heredoc `<<` | 15 |

Wat wél matchbaar is, staat allang in `.claude/settings.json`: `git -C "<repo>" *`,
`luac -p *`, `python tools/_probe.py`, `grep *`, `ls *`. Er ontbreken geen regels.

**Dus: meer regels toevoegen kan het probleem niet oplossen, en heeft dat ook nooit
gekund.** Op 15 aug zijn 159 dode regels uit `settings.local.json` gehaald (alle
PowerShell-one-liners, alle `git commit -m '<unieke tekst>'`); er staan er nog ~900,
vrijwel allemaal even eenmalig. Ze doen niets en ze kosten niets — ze zijn alleen het
bewijs dat "Always allow" op een uniek commando een dood spoor is.

De rest van dit hoofdstuk is geen stijladvies maar de enige werkende oplossing.

**De vorm is het probleem, niet de frequentie.** Dus:

- **Geen `cd X && <commando>`.** De Bash-tool onthoudt de werkmap tussen aanroepen: doe
  `cd "<map>"` als een **los** commando (die staan exact in de allowlist), daarna kale
  commando's.
- **Geen `python - <<'PY'` en geen `python -c "..."`.** Schrijf het script met de Write-tool
  naar de scratchpad en draai het via de voordeur:
  ```
  python "<repo>/tools/_probe.py" scratch <naam>
  ```
  🔴 **DEZE REGEL ZEI TOT 3 SEP 2026 IETS ONWAARS**, namelijk *"draai het als `python <pad>`,
  dat pad staat in de allowlist"*. **GEMETEN: dat pad staat er niet in.**
  `.claude/settings.json` heeft voor de Temp-map alleen `Read()` en `Write()` en **geen enkele
  `Bash`-regel** — dus elk los script vroeg toestemming, bij élke run. Op 3 sep kostte dat Rob
  zo'n vijftien prompts in één dag, en de instructie die het veroorzaakte was juist degene die
  zei dat het veilig was.
  ⚠️ **Een onjuiste regel is erger dan een ontbrekende.** Een ontbrekende laat je kijken; een
  onjuiste maakt je zeker.
- 🔴 **GEEF `git_stage.py` NOOIT EEN ARGUMENT.** De regel is
  `Bash(python ".../git_stage.py")` **zonder** ster, dus zodra er een pad achter staat matcht
  hij niet meer. Op de ochtend van 3 sep is dat argument toegevoegd als "verbetering" van een
  hardcoded sessie-id, en het brak precies de eigenschap waarvoor dit bestand bestaat: ~10
  prompts diezelfde dag. Hij zoekt zelf de nieuwste `stage.txt`.
- ⚠️ **En dat geldt voor élk allowlist-item zonder ster.** Kijk vóór je een tool uitbreidt of
  zijn regel een `*` heeft; zo niet, dan is een extra argument een prompt.
- **Geen `git commit -m` met een heredoc.** Schrijf de tekst naar `scratchpad/msg.txt` en
  gebruik `git commit -F <pad>`.
- **Geen `&&` of `;` om stappen te koppelen** die ook los kunnen. Aparte tool-calls zijn
  goedkoper dan één prompt.
- **Geen pijpen en geen redirects.** `| tail -3` en `2>&1` maken een commando net zo
  onbeoordeelbaar als een `&&`-keten. Draai de linter kaal en lees de hele uitvoer; dat
  is één scrollbeurt tegenover een prompt.
- 🔴 **Geef git NOOIT bestandsnamen als argument mee.** GEMETEN 28 aug 2026, vier proeven
  op Robs scherm: `git -C "<repo>" log --oneline -4` draait schoon, maar diezelfde regel
  mét `-- docs/NEXT_SESSION.md` erachter geeft een prompt. Read-only git staat in Claude
  Codes ingebouwde lijst en hoort nooit te vragen; die dekking valt weg zodra er paden bij
  staan (vermoedelijk "commands the analysis can't parse"). Kale git is dus gratis —
  `log`, `status`, `show`, `tag`, `rev-list`. Moet je per bestand filteren, doe het in
  `tools/_probe.py`. ⚠️ Of de `--` zelf meetelt is niet vastgesteld; deze regel dekt beide.
  📌 Dit is ook waaróm `tools/git_stage.py` werkt: `git add <lijst bestanden>` heeft exact
  dezelfde vorm. Die oplossing was goed om de verkeerde reden.
- ⚠️ **De theorie dat de allowlist verkeerd geschreven is, is DOOD** (28 aug 2026). De
  regels gebruiken `Bash(git -C "..." *)` met een spatie-ster; de officiële
  permissions-documentatie bevestigt dat `Bash(ls *)` zowel `ls -la` als kaal `ls` matcht
  en dat `:*` slechts een gelijkwaardige schrijfwijze is. **Niet omschrijven** — dat maakt
  een werkende regel kapot.
- ⚠️ **De werkmap valt hier terug** naar `Interface/AddOns` tussen tool-calls, dus `cd`
  houdt geen stand. Gebruik **absolute paden** en `git -C "<repo>"`. De regels in
  `.claude/settings.json` zijn op die vorm geschreven.
- ⚠️ **`.claude/settings.json` wordt alleen bij het opstarten gelezen.** Nieuwe regels
  werken pas na een herstart van Claude Code. En `settings.local.json` wordt door de app
  zelf teruggeschreven — zet regels daarom in `settings.json`, niet in het local-bestand.

Zie `.claude/settings.local.json` — de regels staan er, ze werken alleen als het commando
de bovenstaande vorm heeft.

