# Forever een eigen CurseForge-pagina: het plan (31 dec 2026)

**Status: GEPARKEERD (31 dec 2026).** Rob, via Sparring, letterlijk: *"Oké, we laten het idee voor een aparte Forever
Download in CurseForge even op een lage pitch staan. Te veel dingen. Nee, dus dat doen we eventjes niet."*
Dit vervangt zijn ja van eerder die dag, hieronder. Er is niets aangemaakt, niets geüpload, en `release.yml` en de toc's zijn niet veranderd.
Robs ja (31 dec, via Sparring, letterlijk): *"1 en 3 ja 2 en 4 moet ik nog testen 5 is gedaan 6 wacht nog even"*,
waarbij 1 = "Eigen CurseForge-pagina voor Forever: wil je die?". Dit vervangt zijn besluit van 20 nov
(*"We houden het nog zoals nu"*). De **naam** is nog niet gekozen; hieronder staat overal `[NAAM]`.

## 1. In het kort

- Eén map met code blijft één map met code. Alleen de Forever-zip gaat naar een tweede pagina.
- De eerste releases gaat de Forever-zip naar **beide** pagina's, zodat niemand stil komt te staan.
- Spelers moeten zelf één keer overstappen. MH zegt dat in het spel.
- ⚠️ Er is één risico: een CurseForge-regel over "varianten" (hoofdstuk 2). Advies: eerst één vraag aan hun support.

## 2. ⚠️ Het risico: de regel over varianten

GEMETEN (CurseForge Moderation Policies, artikel 9000197279, gelezen 31 dec 2026):
- Varianten van hetzelfde project *"must be published as one project with multiple files, not as separate projects."*
- Uitzondering: *"it's not a variant if the games differ, the mechanics differ, or it adds meaningfully new content."*
- *"It is not allowed to upload multiple similar and/or low effort projects in an attempt to game the system."*

GEMETEN (artikel 9000209856, Multi-TOC): CurseForge beschrijft één project voor meer WoW-versies als de handige weg.
Aparte projecten worden daar niet verboden en niet aangeraden.

AFGELEID: wij vallen waarschijnlijk onder de uitzondering, want Forever heeft eigen vensters, eigen teksten en eigen
regels. Maar een moderator beslist. Tegen ons werkt dat beide zips nu **dezelfde bestanden** bevatten (GEMETEN: de
notitie in `release.yml`). Niet gevonden: wat er gebeurt met het bestaande project als het nieuwe wordt afgekeurd.

**Advies:** Rob stuurt vóór het aanmaken deze vraag naar CurseForge support:

> Hi, I am the author of Midnight Helper (project 1528577). It supports WoW Retail and WoW Forever. The Forever part has
> its own windows, guides and content, made for a different game. May I publish the Forever version as its own project,
> or do you see that as a variant that must stay in one project? During a short transition the Forever file would be
> on both projects, so existing users keep getting updates. Is that all right?

Zegt support nee, dan blijft alles zoals het is en is er niets verloren.

## 3. Wijziging voor `release.yml` (tekst, NIET doorgevoerd)

GEMETEN in packager v2.7.0 (`release.sh` op de SHA die wij vastzetten):
- `-p <id>` en `-a <id>` gaan vóór de id's in de toc (r. 288, 290, 1350-1358). `-a 0` zet Wago uit (r. 1482).
- Zonder `-p` telt de eerste toc met een id, en dat is `MidnightHelper.toc`. Alleen de Camelot-toc aanpassen werkt dus **niet**.
- Mislukt de CurseForge-upload, dan stopt het script meteen (r. 3425-3428), ook voor Wago en GitHub.
- Zonder GitHub-token slaat het de GitHub-release over (r. 3297).

### Fase 1, overgang: Forever naar oud én nieuw

De drie bestaande stappen blijven zoals ze zijn. Deze stap komt er **onderaan** bij, na "Verify the GitHub Release was
created". Zo kan een fout op de nieuwe pagina de gewone release niet raken.

```yaml
      # Forever's own CurseForge project (transition: the step above still feeds the old project too).
      # No GitHub token on purpose: the Forever zip is already on the GitHub release.
      - name: Package and release (Forever, own project)
        if: ${{ github.event_name == 'push' }}
        uses: BigWigsMods/packager@01e8631a69c69d7654c788d152630d5fed9e3812 # v2.7.0
        with:
          args: -g forever -p <NIEUW-CF-ID> -a <NIEUW-WAGO-ID of 0>
        env:
          CF_API_KEY: ${{ secrets.CF_API_KEY }}
          WAGO_API_TOKEN: ${{ secrets.WAGO_API_TOKEN }}
```

⚠️ Vul de id's als getal/tekst in, niet als lege variabele: bij een lege `-p` leest het script de volgende optie als id.
⚠️ AFGELEID: dezelfde CF-sleutel werkt voor beide projecten, omdat ze van hetzelfde account zijn.

### Fase 2, na de overgang: Forever alleen naar nieuw

- De bestaande stap "Package and release (Forever)" krijgt `args: -g forever -p <NIEUW-CF-ID> -a <NIEUW-WAGO-ID of 0>` en
  houdt zijn GitHub-tokens. De extra stap uit fase 1 gaat weg.
- In `MidnightHelper_Camelot.toc` gaan `X-Curse-Project-ID` en `X-Wago-ID` naar de nieuwe id's (bij 0: Wago-regel weg).
- `CURSEFORGE_DESCRIPTION.md`: het Forever-blok wordt één alinea met een link naar de nieuwe pagina.
- De site: de Forever-knop naar het nieuwe adres (via `docs/SITE_SEIN.md`).

De controlestap (retail-zip én `-forever.zip` op GitHub) klopt in beide fasen zonder wijziging.

## 4. Wat merken spelers die Forever nu via de oude pagina hebben?

| Moment | Wat gebeurt er | Zekerheid |
|---|---|---|
| Fase 1 | Ze krijgen gewoon updates, zoals nu | AFGELEID (dezelfde upload als nu) |
| Fase 2, niet overgestapt | MH blijft werken, maar krijgt geen updates meer | AFGELEID |
| Overstappen | Zelf doen: oude weg, nieuwe erop. Een verhuisknop is niet gevonden | niet gevonden op de gelezen pagina's |
| Instellingen | Blijven: zelfde map en zelfde `MidnightHelperDB` | map/naam GEMETEN; dat de app ze laat staan AFGELEID |
| Beide tegelijk geïnstalleerd | Zelfde map: ze overschrijven elkaar, en één verwijderen haalt de map weg | AFGELEID |
| Downloads en volgers | Beginnen op de nieuwe pagina bij 0 | AFGELEID |

- **Volgorde voor spelers:** eerst de oude verwijderen, dán de nieuwe installeren. Nooit andersom.
- **Melding in het spel** (te bouwen als de nieuwe pagina openbaar is): één keer, buiten gevechten, alleen in Forever.
  MH kan niet zien via welke pagina iemand het heeft (zelfde bestanden), dus de tekst moet voor iedereen kloppen:
  *"MH for WoW Forever has its own CurseForge page now: [NAAM]. Did you install it from the Midnight Helper page? Remove
  it there first, then install [NAAM]. Your settings stay. Already on the new page? Then you are done."*
- **Vóór die melding uitgaat** test Rob de overstap zelf een keer, ook of zijn instellingen er nog zijn.
- **Lengte van fase 1:** advies minstens 3 releases en minstens 4 weken met de melding erin.
- Oude Forever-bestanden **niet verwijderen**. Archiveren mag later: dan zijn ze niet meer te downloaden, *"but users who
  have already downloaded it can still use it"* (GEMETEN, artikel 9000197905).

## 5. Hetzelfde voor Wago

- GEMETEN (docs.wago.io/upload-api): uploaden gaat per project-id, en het dashboard toont die id. Hoogstens 6 releases
  met hetzelfde label.
- Niet gevonden: of Wago een nieuw project keurt, en regels over twee projecten van één maker.
- **Advies:** eerst alleen CurseForge (`-a 0` in de nieuwe stap). De oude Wago-pagina blijft beide versies krijgen. In
  fase 2 zou `-a 0` de Forever-updates op Wago stoppen. Dus vóór fase 2 kiezen: een eigen Wago-project maken, of de oude
  Wago-id `rNky4wKa` in die stap laten staan. Dat laatste is het minste werk.

## 6. Wat Rob zelf moet doen

1. Een naam kiezen. CurseForge: uniek, Engels, en *"Names should not contain game name, class name versions, file
   versions"* (GEMETEN). Of "Forever" in de naam telt als spelnaam: niet te zeggen; een moderator kan erover vallen.
2. De vraag uit hoofdstuk 2 naar CurseForge support sturen en het antwoord doorgeven.
3. Bij een ja: op CurseForge een nieuw project maken. Naam, samenvatting en beschrijving staan in hoofdstuk 7. Licentie
   MIT, hoofdcategorie Quests & Leveling, logo **400 x 400** (GEMETEN).
4. Eén bestand met de hand uploaden: de `-forever.zip` van de laatste GitHub-release. Zonder bestand wordt een project
   niet nagekeken (GEMETEN). Hoe lang het nakijken duurt: niet gevonden.
5. Het nieuwe projectnummer doorgeven. Daarna zet de bouwchat fase 1 klaar; die gaat pas in bij een release waar Rob
   zelf "go" voor zegt.
6. De overstap één keer testen (hoofdstuk 4).

## 7. Concept voor de nieuwe pagina

**Name:** `[NAAM]`

**Summary** (max 256 tekens):
> Plain-language help for WoW Forever, from level 1 to 60: what to do now, what to press, where your trainer is, class
> quests with an arrow, a boss guide for every dungeon, and gear, bag and buff help. In eight languages.

**Description** (alles komt uit de Forever-tekst van `CURSEFORGE_DESCRIPTION.md`, 6.3.0):

```markdown
**Help for WoW Forever, in plain language and in your own language.** [NAAM] tells you what to do now, how your class
plays, and takes you there with an arrow.

Free, no ads, [open source](https://github.com/Huijting/MidnightHelper), eight languages, no other addons needed.

**No windows or pop-ups in a fight:** only the fight helpers and the rare alert show during a fight, and each has its
own switch.

> **Do you have Midnight Helper for WoW Forever already?** This is the same addon, on its own page. Remove the old one
> first, then install this one. Playing Retail too? Keep [Midnight Helper](https://www.curseforge.com/projects/1528577)
> there.

### Start here

- **One overview for everything** (`/mh`, Alt+M or the minimap button), with a short tour for new players.
- **Do this now**: new spells at your trainer, an old rank on your bars, a weapon to learn, a missing buff, an upgrade in
  your bags. Too much? The *Short version* shows only the 3 most important things.
- **Search, Find and the arrow**: trainers, shops, inns, flight masters, dungeons and rares, nearest first. The arrow
  takes the quickest way, with flight paths, boats, zeppelins and portals.
- **What is what**: short answers to the questions new players have.

### Your class

- **How you play, for all nine classes**: your buttons, a simple order to press them, and the mistakes beginners make.
- **What to press, on your screen**: a small panel that grows with your level.
- **Your talents, in order**, and **class quests** step by step, with the arrow.
- **Your trainer**: every new spell with its price, and the way to the nearest trainer who can teach you something.

### Keys and buffs

- **A key block for every class**: the same task on the same key on every character, set up with one click.
- **Missing buffs, in words**: click the icon to cast it.
- **Hardcore and Self-Found**: no advice for spells that bring someone back, and no trips to the auction house for a
  Self-Found character.

### Gear, bags and professions

- **Which quest reward to take**, and a green line that says why an item beats what you wear.
- **Bags full?** A small window shows what can go. *Destroy* always asks first.
- **Professions**: what to make for your next skill point, and *Route to 300* with one shopping list.
- **Gathering spots** as dots on your map.

### Dungeons and groups

- **A boss guide for all 28 dungeons and 3 raids**, with tips for your role.
- **Dungeons & group**: which dungeons fit your level, the way to the entrance, and the quests to pick up first.
- **Group check** at a ready check: who misses a buff, and who can give it.

### Getting started

Install it, log in and type `/mh`. Nothing in your game changes unless you press a button, and anything it sets up can
be undone.

### Languages

English, Deutsch, Français, Español, Português (BR), Italiano, Русский and Nederlands (`/mh lang nl`).

### Help and feedback

A one-person project, tested in the live game by the maker. Found a bug? Type `/mh report` in game, then come to
[Discord](https://discord.gg/kBHaHcsASQ) or use the [feedback form](https://midnighthelper.com/feedback/).
```

Daaronder komen, letterlijk en compleet, de blokken **Credits** en de regels over iconen en handelsmerken uit
`CURSEFORGE_DESCRIPTION.md` (r. 286-307). Die zijn verplicht door de licenties en mogen niet ingekort worden.

Nog na te kijken vóór plakken: of de link `curseforge.com/projects/1528577` goed uitkomt, en of er nieuwe functies bij zijn.

## Bronnen

- `release.sh` van BigWigsMods/packager, SHA `01e8631a69c69d7654c788d152630d5fed9e3812` (v2.7.0), zelf gelezen 31 dec.
- CurseForge support 9000197279, 9000197905, 9000197241 en 9000209856; docs.wago.io/upload-api. Gelezen door een helper,
  31 dec. Artikel 9000259760 (tips voor de keuring) gaf een 404.
- Eerder onderzoek: `docs/IDEEEN.md`, "Forever een eigen CurseForge-project (optie B)", 20 nov 2026.
