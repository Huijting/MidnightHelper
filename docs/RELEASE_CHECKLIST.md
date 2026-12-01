# Release checklist — Midnight Helper

Doel: nooit meer een release met een **stale in-game changelog** (zoals 1.8.0 die t/m
1.5.5 toonde), en nooit meer verkeerde tekst op de CurseForge-pagina.

Releases zijn **geautomatiseerd**: een `v*`-tag pushen laat de BigWigs-packager de zip
bouwen (volgens `.pkgmeta`) en uploaden naar CurseForge. Alles hieronder gaat dus vóór
de tag.

## 1. De vijf artefacten (allemaal bijwerken)

1. **`MidnightHelper.toc`** → `## Version:` bumpen. 🔴 **Sinds 5.0.0 óók `MidnightHelper_Camelot.toc`** (WoW Forever),
   zelfde nummer. 🔴 **Sinds na 5.0.0 maakt elke tag TWEE bestanden** (`release.yml`, Rob 7 nov: aparte teller voor
   Forever): `MidnightHelper-vX.Y.Z.zip` (alleen 12.x) en `MidnightHelper-vX.Y.Z-forever.zip` (alleen 1.60.1). Na de
   eerste gesplitste tag nakijken: twee bestanden op CurseForge (CF files-API: `gameVersions` per bestand), Wago heeft
   beide, de GitHub-release heeft twee zips (de verify-stap faalt anders). Gaat de Forever-stap mis, dan kreeg Forever
   die keer geen update. ⚠️ *Re-run* gebruikt de getagde commit, dus een reparatie komt daar niet in. Herstel: repareren,
   committen, dan een tag `v<ver>-forever` pushen — die draait alleen de Forever-stap (7 nov, v5.0.1).
2. **`Modules/Changelog.lua`** → de in-game "what's new"-popup. Nieuw blok BOVENAAN
   `CHANGELOG_ENTRIES` met `version = "<nieuw>"` + `lines = { "CHANGELOG_<ver>_1", ... }`.
3. **`Locales/enUS.lua`** → de `CHANGELOG_<ver>_*`-keys. **Alleen enUS.** De in-game
   changelog is Engels-only sinds 2.4.0; de andere packs vallen terug op de enUS-fallback.
   (nlNL bevat nog oude vertalingen t/m 1.8.6 — niet uitbreiden.)
4. **`RELEASE_NOTES.md`** (root) → **de CurseForge-releasenotitie** (schone Markdown; houd 'm gelijk aan `docs/CURSEFORGE_<ver>.md`).
5. **`CHANGELOG.md`** → de volledige geschiedenis (dev/GitHub).

Plus: archiveer een Markdown-kopie in **`docs/CURSEFORGE_<ver>.md`** (plak-klaar, mocht je
de CF-pagina met de hand moeten bijwerken), en check of **`CURSEFORGE_DESCRIPTION.md`**
(evergreen paginabeschrijving) nog klopt met de nieuwe tabs/features.

📌 **Verzamelplekken meesturen (Forever, sinds 1 dec 2026).** Rob: *"de gegevens die ik bijvoorbeeld al verzameld
heb, toevoegen aan degene die eventueel een andere user al heeft ... En dan natuurlijk niet in plaats van"*. Na Robs
release-go, vóór de tag: zorg dat Rob in Forever een `/reload` heeft gedaan (dan staat zijn SV op schijf), dan
`run build_gather_seed` (proefrun: tellingen), dan `run build_gather_seed --write` → `Modules/ForeverGatherSeed.lua`.
Alleen kaart, soort, node-id en plek; niets over Rob. MH telt die plekken op bij die van de speler, nooit in plaats van.

### 🔴 Alleen wat spelers gebruiken (Rob, 11 nov 2026)

`RELEASE_NOTES.md`, `docs/CURSEFORGE_<ver>.md` en de in-game `CHANGELOG_<ver>_*` noemen **alleen wat een speler zelf
gebruikt of ziet**. Nooit onze eigen test- en diagnosegereedschappen (`/mh selftest`, linter, wachters, `/mh … check`).
Die gaan alleen in `CHANGELOG.md` en de handoff. Rob na 5.1.0, waar `/mh selftest` als functie in stond: *"je hebt bij
de change log ook genoemd dat we dingen kunnen testen die alleen wij doen, dat is niet handig 😕 volgende keer niet
doen"*. Controle vóór de tag: lees elke regel en vraag "gebruikt een speler dit?". Uit-schakelaars van meldingen
(`/mh pickup off`) zijn wél voor spelers.

### ⚠️ RELEASE_NOTES.md — drie valkuilen

De packager uploadt dit bestand **letterlijk en volledig** (`.pkgmeta` →
`manual-changelog`). Daarom:

- Het bevat **alleen de huidige release**. Het ooit op `CHANGELOG.md` richten zou 700+
  regels geschiedenis op elke releasepagina plakken. (Die fout stond klaar en is bij
  v2.6.0 net op tijd gevangen — de `manual-changelog`-regel had tot dan nooit gedraaid.)
- **Het is Markdown, geen HTML.** CF's changelog-veld rendert Markdown. 2.6.0 shipte
  Markdown (deze config) en rendert netjes; 2.7.0 shipte even HTML (commit `f62a445`, nu
  teruggedraaid) en toen plette de packager/CF het tot ruwe `##`/`**`-tekst op één regel —
  dát was de regressie, geen Markdown-probleem. Houd `markup-type: markdown` +
  `RELEASE_NOTES.md` aan. Faalt een release toch: CF → het bestand → Changelog →
  Markdown-modus → de body van dit bestand plakken → opslaan.
- Elke notitie-voor-onderhoud staat in een `<!-- HTML-commentaar -->`, anders rendert 'ie
  bovenaan de publieke pagina. (Dat is bij 2.6.0 misgegaan.)

> Na de upload even kijken: **Files → het bestand → Changelog**. Staat de opmaak goed?

> Zelfcheck: zet `MidnightHelperDB.changelogDevCheck = true` op je dev-install. Bij login
> waarschuwt de addon als de TOC-versie nieuwer is dan het bovenste changelog-blok.

## 2. Verifiëren vóór de tag

- `luac -p` (of luacheck) op elk gewijzigd Lua-bestand.
- Controleer dat elke gebruikte locale-key bestaat (een ontbrekende key toont de rauwe
  key-naam, geen error).
- `/reload` op een schone install: geen Lua-errors bij login, óók direct in combat.
- Nieuwe features openen (tabs renderen, taal wisselen = geen blokjes).
- Bij een grote release: **eerst Beta** (`v<ver>-beta1`) voor Cisca, dan pas Release.
  🔴 **Sinds 5 okt 2026 de vaste regel (Rob, bij 4.7.2):** een nieuwe functie of grotere wijziging gaat ALTIJD eerst als
  beta uit; spelers die mee willen testen zetten in de CurseForge-app het release type op Beta. Aanleiding: de
  toetsenblok-gaten werden pas ná 4.7.0 gevonden. Kleine reparaties mogen direct.
  ⚠️ **Versoepeld 24 okt 2026 (Rob, bij 4.12.0):** *"elke keer als we een beta hebben, niemand test hem … laten we wel
  erin zitten. Maar nu niet, we gaan nu naar een release."* Beta blijft een optie, geen verplichting: heeft Rob het zelf
  op meerdere characters getest, dan mag een grote wijziging direct als release. Rob kiest per keer.
- 🔴 **Bij elke GEWONE release (geen beta): bovenaan de notitie een korte alinea over de betas** (Rob, 6 okt 2026, via de
  site-chat: *"wanneer we weer een echte release doen dan moet er ook boven aan de changelog komen dat er regelmatig
  ook beta releases zijn en hoe mensen die aan kunnen zetten als ze sneller updates willen en evt helpen met testen"*).
  In `RELEASE_NOTES.md` = `docs/CURSEFORGE_<ver>.md`, vóór de rest: er komen regelmatig betas; zo zet je ze aan
  (CurseForge-app → Midnight Helper → release type op **Beta**); dan krijg je updates sneller en kun je helpen testen
  (`/mh report`, een reactie op CurseForge, of het formulier op midnighthelper.com). Eerste keer: v4.7.4.

## 3. Taggen (dit publiceert)

```
git tag -a v<ver> -m "Midnight Helper <ver> — <samenvatting>"
git push origin v<ver>
```

- Een schone tag (`v2.6.0`) → **Release**. Een tag met `-beta` → **Beta**.
- De packager leest `X-Curse-Project-ID` uit de TOC en gebruikt het GitHub-secret
  `CF_API_KEY`. Dat **moet een legacy CF-token** zijn (UUID, via
  legacy.curseforge.com/account/api-tokens) — een Core/Eternal-key faalt met
  "Error fetching game version info" en slaat de upload stil over.
- Run controleren zonder `gh` CLI: `https://api.github.com/repos/Huijting/MidnightHelper/actions/runs?per_page=3`.
- **Seintje aan de site-chat = een regel in `docs/SITE_SEIN.md`** (sinds 10 nov 2026, plan deel 5; Rob: "het klopt
  allemaal"). Zet bij de tag elke regel van deze release van *alleen op main* op *getagd*, en op *staat op CurseForge*
  zodra de CurseForge-API (`curseforge.com/api/v1/mods/1528577/files`) het bestand toont; vul Tag + commit in. Het
  bestand is de afspraak. Een los bericht (sessie "Midnight Helper site", SendMessage; afspraak Rob 5 okt 2026) mag als
  extra: versie, tag-commit en wat de site raakt. Zij werken de cijferstrook op de homepage bij (versie, datum, downloads) en draaien de
  nachtbouw van /play/ en de gidsen uit die tag. Live zetten blijft Robs ja.

## 4. Screenshots (als er nieuwe features zijn)

1. Ga in-game op een **donkere, vlakke plek** staan. Dat is het enige wat de rig niet
   voor je kan doen: de wereld achter het venster is niet weg te poetsen.
2. Zet de tekstgrootte van MH een stap hoger — leesbaarheid wint van informatiedichtheid
   in een thumbnail.
3. `/mh shots` → de rig parkeert het venster op een vaste maat, loopt door **17 scènes**,
   schiet elke scène en onthoudt de bijbehorende bijsnij-rechthoek.
4. `/reload` (WoW schrijft SavedVariables pas dan weg).
5. `powershell -ExecutionPolicy Bypass -File tools\Crop-Shots.ps1` → identiek uitgesneden
   PNG's in `Screenshots\mh-shots\`.

Volgorde in de galerij is de bestandsvolgorde. ⚠️ **Herzien 16 sep 2026 voor 4.0.0:** shot 1
is het **Me-rooster** (Robs keuze), This Week staat op 2. De scènelijst hiervóór was voor de
3.x-tabstrip en fotografeerde niets van wat 4.0 verandert.

📌 **`docs/CF_SCREENSHOTS_4.0.0.md` is de baas over de galerij** — wat er geschoten wordt, in
welke volgorde, en wat er vóór de eerste opname klaar moet staan. Daar staat ook wat de rig
níét kan: het rechtsklikmenu, de *Rare nearby*-pop-up, het boss-venster (een zwevend venster)
en het iconenvel. Die vier blijven handwerk.

## 5. Wat de packager NIET doet

De **projectpagina-beschrijving**. Plak `CURSEFORGE_DESCRIPTION.md` daar handmatig als
die is bijgewerkt.

## 6. Vaste werkafspraak

**Elke feature-batch werkt de in-game changelog in dezelfde commit bij** (Changelog.lua +
de enUS-keys). Dan staat het bij release altijd actueel en hoeft het niet als losse stap
"onthouden" te worden.

## Handmatig bouwen (fallback)

`powershell -ExecutionPolicy Bypass -File tools\package.ps1` → `dist/MidnightHelper-<ver>.zip`.
De zip-root moet exact `MidnightHelper/` zijn; geen `.bat/.cmd/.ps1/.py/.exe`, geen
docs/tools/dev-bestanden. Het script faalt de build als er iets doorglipt.
