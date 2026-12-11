# Netjes opzij gaan — welke MH-functie overlapt met welke addon (11 dec 2026)

Dagplan van Sparring 11-12, klus 4 (Rob gaf de vrije hand): *"Eén lijst van álle MH-functies (Forever én Midnight)
die overlappen met een bekende addon: gaat MH al opzij als die geladen is? Gaten vullen."*

Hoe gemaakt:
- **Wat MH al controleert:** mh-sweep zocht `IsAddOnLoaded`, `GetAddOnInfo`, `rawget(_G, …)` en helpers over alle .lua
  (positieve controle: raakte ForeverGatherSpots/GatherMate2 en ForeverThreat). Elke "gaat opzij"-regel hieronder heb
  ik zelf in de code nagelezen of komt met regelnummer uit die sweep. De sweep miste `rawget(_G, "WowF")` (Core.lua):
  zelf gevonden.
- **Welke addons spelers echt naast MH hebben:** de map `AddOns` van Rob, Forever én Midnight (GEMETEN, `ls`, 11 dec).
  Dat is één speler; andere spelers kunnen andere addons hebben (AFGELEID).
- "GEMETEN" = in code of bestand gezien. "In het spel" = niet gezien, tenzij er staat dat Rob het testte.

## A. MH gaat al opzij (of zwijgt) — in orde

| MH-functie | Addon(s) | Wat MH doet | Waar |
|---|---|---|---|
| Threat-meter (Forever) | ThreatClassic2, Omen, Details_TinyThreat, **Scoutkin_Kampf (nieuw 11 dec)** | zwijgt; `/mh threat` zegt welke | ForeverThreat.lua OTHER_METERS |
| Pull-stoplicht (Forever, nieuw 11 dec) | Scoutkin (PullCheck) | zwijgt als Scoutkin's eigen pull check aan staat (gevraagd via `Pfadfinder.ModulAn("pull_check")`, Scoutkin's eigen schakelaar; niet te lezen = aangenomen aan); `/mh pull` zegt het | ForeverPull.lua ScoutkinPull |
| Verzamelplekken op de kaart (Forever) | GatherMate2 | tekent geen stippen (kaart + minikaart) | ForeverGatherSpots.lua 575, 720 |
| "Train all"-knop (Forever) | TalentsForeverBook | eigen knop weg in auto-stand | ForeverTrainAll.lua 105 |
| Gloed op verouderde ranks (Forever) | "Glowing Bars" (naam bevat glowingbars) | gloed uit, tenzij je hem toch aanzet | ForeverRanks.lua 651 |
| Bedanken voor een buff | TFTB (Thanks for the Buff) | zwijgt | ThanksBuff.lua 158 |
| Routepijl | TomTom (pijl zichtbaar) | onze pijl idle | NativeArrow.lua 308 |
| Routepijl (Forever) | Forever Leveling Guide (`WowF`, reis actief) | MH stopt zijn route, zegt het | Core.lua 939-953 |
| Bar-preset | Bartender4, Dominos, ElvUI, EllesmereUI(ActionBars) | vraagt eerst bevestiging | BarPreset.lua 135 |

## B. Bewust NIET opzij (besloten, staat in de code)

| MH-functie | Addon | Waarom | Waar |
|---|---|---|---|
| Routepijl | WaypointUI | MH tekent door; `/mh arrow yield` = oude gedrag | NativeArrow.lua 374 (standaard uit) |
| Buff-herinnering | EllesmereUIAuraBuffReminders | "WE DO NOT STAND DOWN, deliberate"; één melding "twee iconen" | MissingBuff.lua 413 |
| Prijzen / boodschappenlijst | Auctionator | MH GEBRUIKT het (prijs, "To Auctionator") | ForeverSkillup.lua 979, RaidShoppingList.lua 529 |
| QuestieDB | QuestieDB | MH LEEST het live (plekken) | ForeverQuestieDB.lua |
| Click-cast | DandersFrames | MH werkt via DF | ClickCast.lua 120 |

## C. Overlap zonder opzij gaan — keuze voor Rob (NIET gebouwd)

Elk van deze kan beide kanten op. MH doet nu gewoon mee naast de andere addon.

| # | MH-functie | Addon (bij Rob geïnstalleerd) | Wat er dubbel kan zijn | Mijn advies |
|---|---|---|---|---|
| C1 | Groene "beter dan wat je draagt"-regel in de tooltip + [Wear it] (Forever) / upgrade-melding (Midnight, PickupUpgrade) | **Pawn** (Forever én Midnight) | twee upgrade-oordelen in één tooltip, die het oneens kunnen zijn | Laten: MH's oordeel stuurt "Doe dit nu" en [Wear it]; wel testen of het verwart |
| C2 | Routepijl (Forever) | **Scoutkin** (Fenster.lua neemt elke kaartmarkering die het niet zelf zette over als eigen doel, GEMETEN) | MH zet de Blizzard-pin → Scoutkin tekent een tweede pijl naar hetzelfde doel | Eerst in het spel kijken (twee pijlen?); daarna kiezen |
| C3 | Routepijl (Forever) | **Polestar** (Nav/Bridges.lua: zet de Blizzard-pin alleen als `nav.blizzardWaypoint` aan staat, standaard uit, en haalt nooit andermans pin weg, GEMETEN) | weinig: Polestar is beleefd | Niets doen |
| C4 | Bazengids + klein baaskaartje (Forever) | **ForeverDungeonJournal** | twee bazen-uitleggen | Laten (MH's kaartje heeft een eigen schakelaar) |
| C5 | Wat druk je in / toetsenblok (Forever) | **Hekili** | twee adviezen voor de volgende spell | Laten (MH legt uit, Hekili rekent) |
| C6 | Gevaar-/vuurmeldingen (Midnight, Hazards/CombatSafety) | **GTFO** | twee geluiden bij vuur | Eerst kijken of beide afgaan; MH's Hazards gebruikt GTFO's lijst al als bron |
| C7 | Bazen-tips (Midnight, raid/dungeon) | **DBM** | geen echte overlap (DBM = timers, MH = wat te doen) | Niets doen |

## D. Niet gemeten / open

- Lueur, BetterFishing, MFNameplates: ForeverLootSparkle.lua kijkt of ze geladen zijn (meting). Wat MH dan precies
  doet is niet nagelopen.
- Details (Addons/DetailsProfile.lua): alleen de check gezien, het gevolg niet.
- PawnExport.lua: exporteert naar Pawn (geen overlap verwacht), niet nagelopen.
- Of Scoutkin_Kampf's threat-venster standaard aan staat: niet te lezen. MH zwijgt nu zodra die module geladen is
  (zelfde regel als Details_TinyThreat). Rob heeft beide: MH's meter blijft bij hem dus stil (`/mh threat show` toont
  hem toch).
- QuestieDB 1.1.13: de global `LibQuestieDB` die MH leest geeft de contract-5-weergave en waarschuwt nog niet
  (`config.deprecateLibQuestieDBGlobal = false`, GEMETEN). Gaat hij ooit weg, dan moet MH naar `GetLibQuestieDB`.
