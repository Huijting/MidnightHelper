# CLAUDE.md — Midnight Helper

Guidance for Claude when working in this repository. Read this first every session.
📌 Verhalen, metingen en geschiedenis achter deze regels: **`docs/CLAUDE_HISTORIE.md`** (blok 4 dec 2026 = de oude tekst).

## What this is

**Midnight Helper** is an all-in-one utility addon for **World of Warcraft Retail** (12.1 "Curse of Ula'tek", now at
patch **12.1.7**; `MidnightHelper.toc` declares `## Interface: 120007, 120100, 120105, 120107`) and for **WoW Forever**
(`MidnightHelper_Camelot.toc`, `## Interface: 16001`), written in **Lua**.
It covers weekly planning, Delves, Great Vault, achievement hunts, a live
class-layout coach, on-screen combat helpers, standalone route guidance, and reference guides — localized in 8 languages,
plus an esMX overlay.

The maintainer (**Rob**) is a non-developer but tests every change in-game. A second tester (**Cisca**) is used for big changes.

## Als Rob "goedemorgen" zegt: eerst ophalen, dan pas praten

Bij een groet of de eerste boodschap van de dag doe je ongevraagd **`docs/OCHTENDRONDE.md`**, stap voor stap. Eerst
ophalen (`git status`, dan `pull --rebase`), dan pas praten: de cloud-wachters pushen 's nachts naar `main`.
Welke routines er zijn, met ID, tijd en bestand: **`docs/REGIE.md`, tabel 1** (één plek).
Ook buiten de ronde: bij elke nieuwe functie, tag of CurseForge-upload werk je **`docs/SITE_SEIN.md`** bij, in dezelfde commit.

## 🚪 Eén voordeur — VAST sinds 19 nov 2026

Rob praat in principe alleen met de sparring-chat van die dag; hij wil niet "van de een naar de andere gegooid" worden.
- Een ja die de sparring-chat doorstuurt MET Robs letterlijke woorden telt als Robs ja. Zonder letterlijke woorden: geen
  ja, vraag het aan de sparring-chat.
- Een vraag of keuze voor Rob gaat kort naar de sparring-chat (opties + jouw advies), niet wachten in je eigen chat.
- Release, tag en push naar spelers: alleen als Robs zin letterlijk in het bericht staat.
- Praat Rob toch rechtstreeks met jou, dan geldt dat gewoon; meld de sparring-chat daarna in één regel wat hij besliste.
- ⚠️ Wijzigingen aan CLAUDE.md, recepten of instellingen: alleen op Robs EIGEN woorden in je eigen chat.

## How to work with Rob (important)

- **Respond in Dutch, concise and direct.** Minimal fluff.
- **Never-lie / verify, don't guess.** Never invent spell IDs, coordinates, texcoords, API names or achievement criteria.
  Prefer "I don't know, let's check" over a plausible guess. Rob/Cisca confirm in-game.
  - ⚠️ **Other installed addons are a place to find CANDIDATES, never proof.** They go stale, guard calls behind `if`,
    and contain combat-log samples full of monsters' spell IDs.
  - **Ask the client instead.** Write the answer to `ns.db.<something>`, have Rob `/reload`, then read the
    SavedVariables file (`scannedIds` in the automap dump and `/mh events` exist for this). Wowhead and the API wiki are
    fine for candidates — the client settles it.
- 🔴 **Ook voor STATUS, niet alleen spel-data: niets aannemen, altijd factchecken** (Rob, 31 aug 2026). Een status uit een
  document citeren is géén controle. Verplicht, elke keer:
  1. **Meet het in de bron** — de code, het bestand, de client — niet in een aantekening erover. Een aantekening is een
     claim mét een datum, geen bewijs.
  2. **Een leeg zoekresultaat bewijst NIETS zonder positieve controle in dezelfde run.** Bewijs eerst dat je patroon
     iets vindt dat er zéker is. Zie [[silence-is-not-absence]].
  3. **Zeg per bewering of hij GEMETEN of AFGELEID is.**
  4. **Kun je iets niet meten, zeg dat** in plaats van het weg te laten. Weglaten leest als "gecontroleerd en in orde".
  5. **Werk `docs/NEXT_SESSION.md` bij in DEZELFDE commit** (Rob, 2 sep 2026). Verandert de status van iets dat daar
     staat, dan gaat die regel mee met de code, niet "straks even". Een niet-bijgewerkte aantekening is een claim die je
     zélf onwaar hebt gemaakt.
- **Rob's in-game `/reload` is the final syntax check.** Run the static check first (see Build & verify).
- **Releases, tags en CurseForge zijn Robs werk; gewoon committen mag Claude zelf.** Give exact commands + checklist; no
  release push/tag/upload unless Rob says so.
- **Version bumps & releases only when Rob says "af"/"go"**; no release docs pre-emptively. Big releases: consider
  Beta-first on CurseForge (Cisca-test) — Rob decides.

## Welke helper voor welk werk

Dit geldt op Robs pc. In een cloud-sessie bestaan deze helpers niet.
Helpers altijd uit `AddOns/.claude/agents/`, nooit `general-purpose` (geen vaste denkstand).
- **Uitzoeken** (spelmechaniek, getallen, bronnen, klopt-deze-tekst): `mh-research` (Opus, extra high), `tips-xhigh` voor bazen.
- **Herschrijven uit klaar onderzoek en vertalen**: `mh-writer` (Opus, medium; mag de genoemde bestanden bewerken).
- **Status nalopen** (open?, tellen, waar wordt X gebruikt — ook in `docs/`): `mh-sweep` (Haiku, alleen lezen).
  ⚠️ Elke "is af" van mh-sweep controleer je zelf in de code voordat je het aan Rob meldt.

## 🔑 Spel-data snel, zonder browser — `tools/gamedata.py`

wago.tools DB2-CSV (per build, ook Forever) + Wowhead-tooltip-JSON (`nether.wowhead.com/[forever/]tooltip/npc/<id>`);
`www.wowhead.com` is 403 voor scripts (alleen voor wat de tooltip niet heeft, zoals de "Teaches"-tab). Eerst gamedata.
- Via de voordeur: `run gamedata npc 11865 --game forever`, `run gamedata db2 SkillRaceClassInfo SkillID=54 --game forever`,
  `run gamedata builds`, `run gamedata help`. Filters `Col=a,b`, `Col~tekst`, `Col!=x`; `--cols --limit --count --locale`.
- Cache in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache` (DB2 per build blijft; tooltips 3 dagen).
- DB2 = structuur en id's, geen serverfeiten (wie wat leert, prijzen, droprates). Leeg filter = niets bewezen zonder een
  filter dat zéker raakt in dezelfde run.

## ⚠️ Shell-regels

Dit geldt op Robs pc.
Een toestemmingsregel matcht een commando als TEKST. Wat niet precies zo in de allowlist staat, geeft Rob een prompt.

**Afgedwongen door `tools/bash_guard.py`** (PreToolUse-hook in `AddOns/.claude/settings.json`): geen `&&`, `||`, `;`,
pijp, heredoc, `python -c` of `python -`, en de PowerShell-tool helemaal niet (ook niet voor helpers).

**Niet afgedwongen — zelf opletten:**
- `_probe.py` en `git_stage.py` nooit met argumenten: job in `<scratchpad>/probe_job.txt`, lijst in `<scratchpad>/stage.txt`.
  Dat geldt voor elk allowlist-item zonder `*`: kijk vóór je iets uitbreidt of de regel een ster heeft.
- Een nieuw script of scratch-script nooit direct (`python <pad>`), altijd via de voordeur (`run <tool> …` of `scratch <naam>`).
- Geen extra vlaggen op een bestaand commando (`python -X utf8 …`; los het op ín het script) en geen redirects (`2>&1`, `>`).
- git nooit met bestandsnamen als argument (ook niet `-- pad`): per bestand via `scratch filelog.py <pad>`, stagen via
  `git_stage.py`. Commit-tekst via `git commit -F <scratchpad>/msg.txt`. Altijd `git -C "<repo>"` en absolute paden.
- Zoeken en lezen met Glob, Grep en Read (geen `Get-ChildItem` of `find`).
- Uitzonderingen, elk in een eigen call: `tools/package.ps1` (release) en `tools/copy_to_ptr.bat`.
- Een nieuwe toestemmingsregel werkt pas na een herstart; zet hem in `settings.json` (`settings.local.json` wordt
  teruggeschreven). Meer regels lossen dit nooit op. Bestaande `Bash(x *)`-regels niet omschrijven.

## Build & verify

- **Syntax check Lua** before handing off (`luacheck`/`luac` or a Lua parser). Rob's `/reload` is the final word.
- **Package for CurseForge:** `powershell -ExecutionPolicy Bypass -File tools\package.ps1` → `dist\MidnightHelper-<version>.zip`
  (version from the `.toc`). It **fails the build** if any `.bat`/`.cmd`/`.ps1`/`.py`/`.exe` slips in. Zip root must be
  exactly `MidnightHelper/`; `tools/`, `data/`, `docs/` and dev markdown are excluded. Full flow: `docs/RELEASE_CHECKLIST.md`.
- ⚠️ **On Rob's PC the repo IS the live AddOns folder:** every edit lands in Rob's running game, with no sync step.
  Only the PTR folders get a copy (`tools/copy_to_ptr.bat`). A cloud session works in a separate clone.
- 📌 **On Rob's PC the git DATA lives in `E:\MidnightHelper-git`** (since 25 Oct 2026). `.git` in the repo is a one-line FILE
  (`gitdir: E:/MidnightHelper-git`); `git -C "<repo>"` works unchanged. Never move it back, and any tool that skips
  `.git` must skip the file too (/XF).
- ⚠️ **Scripts write files ATOMICALLY** (`io.open(p + ".tmp", "w", encoding="utf-8", newline="").write(t)`, then
  `os.replace(p + ".tmp", p)`), so the game never loads a half-written file. Write/Edit tools are fine.

## Bouw je iets dat kan zwijgen, bouw dan een manier om te zien dát het zweeg

Van buitenaf is correct zwijgen niet te onderscheiden van kapot zijn. Elke module waarvan de normale uitkomst "niets
doen" is, krijgt een `/mh <ding>`-diagnose die **de beslissing én de reden** print (zoals `/mh arrow`, `/mh glow`,
`/mh dispeltest`), en waar iets zichtbaars hoort te gebeuren een manier om dat te tonen zonder de echte trigger.
Verplicht als de trigger niet op afroep is, het gedrag in combat anders is, of de toestand niet te reproduceren is.
- ⚠️ **De test gaat door dezelfde deur als het spel** (geen `if testMode`-takken; zie `ns.FireAccessibleAlert`), en
  **verzin geen toestand die de client zelf maakt** (een secret value kun je niet nabouwen; zeg dat).
- 📌 Niet met terugwerkende kracht op alles — wel bij nieuwe modules, en bij bestaande zodra je ze toch aanraakt.

## Layout

- `MidnightHelper.toc` — load order + metadata. Adding a module = add its file here.
- `MidnightHelper_Camelot.toc` — the same for WoW Forever. Decide per new file whether it belongs in this one, the other, or both.
- `Core.lua`, `UI.lua`, `Config.lua` — bootstrap, main window, config.
- `Modules/` — one file per feature. `Modules/Travel/` is the one subfolder: tools that scan `Modules/` must include
  subfolders — use `module_files()` from `tools/lint_addon.py`, not a new `Modules/*.lua` glob.
- `Locales/` — one pack per language + the resolver + a fill-file (see Localization).
- `docs/` — dev notes, `CURSEFORGE_<version>.md`, plans, handoffs. **`docs/NEXT_SESSION.md`** is the running
  state/handoff log — read it for current context. History: `docs/NEXT_SESSION_ARCHIVE.md`, newest on top; new lines go
  at the top of `NEXT_SESSION.md`.
  - **GRENS: ~1500 regels.** Is `NEXT_SESSION.md` langer, splits dan eerst, vóór je er iets aan toevoegt. Knip bij een
    kop van ongeveer een week oud, en nooit vóór een kop waar een nieuwere sectie naar verwijst. Eerst de proefrun:
    `run split_handoff --resplit "## <kop>"` in `probe_job.txt`, dan met `--write` erachter.
    **Nooit `split_handoff --write` zonder `--resplit`**: dat wist het archief (juli–oktober).
  - 📌 Onderaan het levende bestand staat een index van oudere secties die **nog als open lezen** (bewust te ruim).

## Key systems & conventions

### Localization (`ns:L`)
- `ns:L(key)` resolves against the active pack and **falls back to `enUS`** only if a key is missing.
- Packs: `Locales/<code>.lua` (`enUS`, `deDE`, `frFR`, `esES`, `ptBR`, `itIT`, `ruRU`, `nlNL`) → `ns._mhLocales[code]`.
  Settings-page strings: `Locales/SettingsPage.lua`.
- `Locales/Translations2026.lua` adds de/fr/es/pt/it translations through `fill(code, patch)`. Add new translations here.
  - **`fill()` DOES OVERWRITE** a value that is `nil` **or identical to the enUS text**. It never touches a value that
    differs from English or a key in `Locales/KeepEnglish.lua`. So an English value in a pack does NOT keep a term
    English — declare it in `KeepEnglish.lua`.
- **New user-facing string:** `enUS.lua` + `nlNL.lua`, then de/fr/es/pt/it via `Translations2026.lua`, ru in
  `ruRU.lua`, and an `esMX.lua` line where Mexico's game word differs. `nlNL` is manual-only.
- **Game names — 🔴 the rule (20 Oct 2026, overrules every older "stays English" line):** in de/fr/es/esMX/pt/it/ru,
  EVERY game name — places, NPCs, items, currencies (Corrosive Coin/Soul too), achievements, quests, spells, track words,
  Delves, Bountiful, the delve items, Delver's Call — is the name THAT client shows, measured in Blizzard data (wago DB2
  per locale). Same for fixed game terms (15 Nov 2026): Mythic+, PvP, Raid, Renown, KP, Vault, Tier, ilvl, Keys, Shards…
  Not measured yet = measure it, don't guess. **enUS and nlNL keep English** (there is no Dutch client). Measured lists:
  `docs/CLIENT_NAMES_2026-10-20.md` (+ the older measurements in `docs/CLAUDE_HISTORIE.md`).
  - The test is **"what does THIS player's client show"**, not "is this word translatable". One language translating a
    term says nothing about another.
  - esMX players get the esES pack; `Locales/esMX.lua` overwrites, on an esMX client only, the ~1130 esES lines whose
    game word Mexico says differently. ⚠️ Change an esES text with such a word → update its esMX.lua line too
    (check_drift does not track esMX). The esES pack avoids "coger", vosotros and usted.
  - **`CHANGELOG_<version>_<n>`** entry lines stay English everywhere. The window's chrome (`CHANGELOG_CB_*`,
    `CHANGELOG_ASK`) IS translated.
  - **Markup:** `%s`/`%d`/`%%`, `|cff…|r` pairs around the same words, `|n` where needed, `->` in menu paths
    (`docs/TRANSLATE_START_HERE.md`).
  - ⚠️ **The article around a name that stays English follows the language** (nlNL: "de Coiled Isle", not "The"). Grep the habit first.
  - ⚠️ **"currency"**: itIT and nlNL keep the English word; de/fr/es/pt translate it. Grep the pack first.
- **Na ELKE correctie aan een enUS-string: `python tools/check_drift.py`.** Packs blijven anders de oude bewering doen.
  - **WIJ VERTALEN ZELF** (niet "naar #translations"): drift zelf wegwerken mét de regels hierboven, niet met `fill()`.
    ⚠️ Zeg welke vertalingen van ons zijn (in de commit, niet in het pack).
  - ⚠️ **De checker meet HERKOMST, niet inhoud**: "gedrift" = het Engels is veranderd. Lees vóór je herschrijft.
- **Verify translations by running them:** `lua5.1 tools/locale_probe.lua KEY [KEY …]` prints per language what `ns:L`
  resolves (runs the load once per language, because the packs are locale-gated).

### Route arrow / navigation (`Modules/NativeArrow.lua`)
- **Ownership:** a route claims the shared arrow with `ns._mhRouteOwner = "<type>"` and sets it to `nil` **only when the
  route is truly finished — never on a zone change**. Never couple arrow lifetime to `ns.lastTarget` alone (NativeArrow
  caches `activeLead`; modules that nil `ns.lastTarget` expose `ns.GetNearestIncomplete<X>Lead()`).
- Icon/colour: `OWNER_STYLE`. **TomTom** drives → our arrow idles. Otherwise **we draw**, also next to WaypointUI
  (`/mh arrow yield` = old behaviour). Exception in WoW Forever: we step aside while the Forever Leveling Guide runs its
  travel route (`/mh arrow guide` switches that). `/mh arrow` prints who drives; use it first on "the arrow does not work".
- ⚠️ **No information on the arrow's label** (invisible for TomTom users); an event goes to chat (`ns.UpdateRareArrivalWatch`).
- **Maar chat is een verslag, geen antwoord ter plekke** (Rob: *"niemand kijkt in de chat"*). Waarom er niets gebeurt
  als je ergens op drukt, staat wáár je drukt. **Zet je iets uit, zet de uitleg in dezelfde kamer als de knop.**

### Secure frames (WoW 12.x — read before touching markers/casting UI)
- Since 12.0, `SetRaidTarget` and `PlaceRaidMarker` are **protected**. Raid target icons via a secure button
  `type="macro"`, `macrotext="/tm N"` (N=1–8, 0=clear); world markers via `type="worldmarker"`, `marker=N`,
  `action="set"/"clear"` (see `FastMark.lua`).
- A `SecureActionButtonTemplate` can only be re-anchored to its own parent or `UIParent`. A frame that **parents** a
  secure button (or is anchored-to by one) becomes **protected** in combat; protection propagates up the parent chain.
- Clickable-in-combat pattern (see `MissingBuff.lua`): non-secure visual frame + a secure button parented to `UIParent`,
  positioned out of combat, `RegisterStateDriver(btn, "visibility", "[combat] hide; nil")`, strata `DIALOG`,
  `RegisterForClicks("AnyUp","AnyDown")`, **cast by spell-ID**.
- Draggable bars with secure buttons: move/show/hide only **out of combat** (`InCombatLockdown()`; defer to `PLAYER_REGEN_ENABLED`).

### 12.x "secret values"
- Other units' aura `spellId`/tooltip `leftText` can be secret. Guard with `issecretvalue()` before comparing/using.

### Release artifacts (keep in sync on a version bump)
- `MidnightHelper.toc` and `MidnightHelper_Camelot.toc` `## Version` (same number)
- `Modules/Changelog.lua` (`CHANGELOG_ENTRIES`, newest first) + `CHANGELOG_<ver>_N` keys in `enUS.lua` (English only)
- `RELEASE_NOTES.md` (repo root) — **the CurseForge release notes**, uploaded *verbatim* by the packager. It holds
  **only the current release**, is pure Markdown starting with a plain `# heading`, and stays byte-identical to
  `docs/CURSEFORGE_<ver>.md` (`diff` them before committing).
  - ✅ **There is NO length rule** (settled 20 Aug 2026): write what the release deserves; bullets are fine. Arrives an
    upload mangled again: record the exact shape, no length limit, no disproven theories (HTML, leading comment).
    Fallback: CF page → the file → Changelog → Markdown mode → paste `docs/CURSEFORGE_<ver>.md`.
- `CHANGELOG.md` (full history), `docs/CURSEFORGE_<ver>.md` (per-version archive), and `CURSEFORGE_DESCRIPTION.md`
  (repo root, the **canonical** CF page description; not uploaded, Rob pastes it). Full procedure: `docs/RELEASE_CHECKLIST.md`.

## Gotchas

- Some older files use **CRLF** line endings; keep them consistent when editing.
- Match the existing indentation style (tabs) in Lua files.
- Don't reintroduce library dependencies that were deliberately removed (e.g. `HereBeDragons`); prefer `C_Map` world coordinates.
