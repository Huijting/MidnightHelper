# Winter Veil-gids (Forever) — ronde B, 17 dec 2026

Onderzoek alleen. Er is niets gebouwd. Forever build 1.60.1.71427. Bij een conflict wint B.
GEMETEN = gezien in een bron met naam en datum. AFGELEID = beredeneerd.
`docs/` is niet gelezen (agentregel). Wat al in `docs/` staat, moet de bouwchat zelf naast dit verslag leggen.

## Samenvatting

- Ronde A heeft de meeste id's, datums en npc's goed.
- Ronde A heeft drie fouten:
  1. **Metzen staat op twee plekken**: Searing Gorge 68.8,34.2 én Tanaris 73.4,48.1. Bronnen: Polestar Npcs2, warcrafttavern-gids, warcrafttavern-nieuws 15-12, games.gg 13-12.
  2. **De Horde-keten op level 10 mist 6964.** Het gaat zo: Furmund (Org) → Sagorne Creststrider (Org, niet TB) → 7061 → Cairne (TB).
  3. **Er zijn 10 Smokywood-verkopers in 5 steden**, niet alleen in IF en Org. Er zijn ook 3 extra startquests:
     - 7023 Stormwind (Khole)
     - 7021 Thunder Bluff (Whulwert)
     - 7024 Undercity (Nardstrum)
- **Het uur van de cadeaus op 25 dec staat niet in de client.**
  - Holidays 141 heeft maar één fase: Duration_0=432, Duration_1..9=0. GEMETEN, wago 17-12.
  - Geen enkele gids noemt een uur.
  - Dit blijft **OPEN, niet gemeten**. Rob meet het.
- **Quest 99145 "A Winter Veil Gift" bestaat.**
  - Het item 286210 "A Winter Veil Gift" ook: BoP, "Right Click to Open". GEMETEN, Wowhead Forever-tooltip 17-12.
  - Wie de quest geeft en wat erin zit, is **OPEN**. ForeverDB (15-12) en ForeverChanges (15-12) weten het ook niet.
- **De cadeauquests:** GEMETEN, tooltip 17-12.
  - 8767 en 8788 Gently Shaken Gift
  - 8768 Gaily Wrapped Present
  - 8769 Ticking Present
  - 8803 Festive Gift
  - Carefully Wrapped Present: id OPEN.
- **MH heeft nu bijna niets voor Winter Veil in Forever.**
  - De GameNews-regel `ev_winterveil_26` staat alleen in `MidnightHelper.toc:328`, niet in `MidnightHelper_Camelot.toc`. Forever-spelers zien hem dus niet. GEMETEN.
  - Hij gebruikt bovendien de retail-tijd (10:00), niet de Forever-tijd (06:00).
  - Forever heeft alleen de algemene feestdagregel uit ForeverWeek.

## BOUWVOORSTEL

**Waar:** een nieuwe module `Modules/ForeverWinterVeil.lua`.
- Zet hem alleen in `MidnightHelper_Camelot.toc`, na `ForeverVendorSpots.lua` (Camelot.toc:105).
- Begin met de gate `if not ns.IS_FOREVER then return end`, zoals ForeverWeek.lua:23.
- **Aan/uit:** gebruik de feestdagregel van `TodayEvents()` (ForeverWeek.lua:141-176).
  - Op titel matchen hangt af van de taal. Meet daarom eerst wat de kalender voor Winter Veil teruggeeft, met de debug-print in ForeverWeek.lua:311-329. Daarna kies je eventID of titel.
  - Reserve: het venster uit Holidays 141 (15 dec 06:00 – 2 jan 06:00, realmtijd).
- **Pijl:** via `ns._mhRouteOwner = "winterveil"` en NativeArrow.
- **Pins:** in het patroon van ForeverVendorSpots: npc, naam, kant, map, x, y, tag en een bronregel.

**Kaarten (stappen):**
1. **Banner.** "Feast of Winter Veil is on" op de feestdagregel, met een knop naar de gids.
2. **Lvl 1: Winter's Presents.** 8827 (A) en 8828 (H), naar Greatfather Winter.
   - Startnpc volgens Polestar: Wonderform Operator 15732. Dat is AFGELEID.
   - Warcrafttavern-nieuws noemt Greatfather Winter als start → ONZEKER.
3. **Lvl 10: naar Greatfather Winter.**
   - A: 7022 Wulmort (IF) en 7023 Khole (SW).
   - H: 6961 Kaymard (Org), 7021 Whulwert (TB) en 7024 Nardstrum (UC).
4. **Lvl 10: Treats.** 7025 (A) en 6962 (H).
   - Lever in: 5 Gingerbread Cookie (17197) + 1 Ice Cold Milk (1179).
   - Recept 17200 en Holiday Spices 17194 koop je bij de kraam. Je hebt ook 5 Small Egg (6889) nodig.
   - Melk A: Gwenna Firebrew (IF). Melk H: Barkeep Morag (Org).
   - Kookvuur A: IF 21.3,54.9. Kookvuur H: Org 54.8,68.2.
5. **Lvl 10: Reason for the Season.**
   - A: 7062 Goli Krumn → Karnik → 7063 → Magni.
   - H: 6964 Furmund → Sagorne (Org) → 7061 → Cairne (TB).
6. **Lvl 30: Greench.**
   - 7042/6963: naar de Strange Snowman (Alterac 35.4,72.5).
   - 7043/6983: dood de Abominable Greench. Hij is elite, neem een groep mee.
   - 7045/6984: terug naar Greatfather Winter. Je krijgt een Special Gift met 1 van 6 recepten.
7. **Lvl 40: Metzen.** 8762 (A) en 8746 (H).
   - Open de Smokywood Satchel 21315. Daarin zit Pouch of Reindeer Dust 21211.
   - Metzen staat in SG of Tanaris. Je krijgt 5 Preserved Holly.
8. **Cooking 300: Hero of the Day.** 8763 (A) en 8799 (H).
   - 1 Deeprock Salt (8150) + 5 goud in de Holly Preserver (object 180715). Je krijgt 5 Preserved Holly.
9. **25 dec: cadeaus** onder de boom in IF en Org.
   - Per level: 1, 1, 10, 20 en 40.
   - Plus 99145 (nieuw in Forever, inhoud OPEN).
10. **Verkoper-pins:** 10 Smokywood-npc's in 5 steden, plus de Wonderform Operator.

**Grootte:** middel.
- Ongeveer 16-20 enUS-strings, plus nlNL, plus 5 vertalingen.
- Ongeveer 30 coördinaten: 10 verkopers, 2 GW, Snowman, Greench-gebied, 2 Metzen, Holly Preserver x2, Goli, Karnik, Magni, Furmund, Sagorne, Cairne, 2 melk, 2 vuren, Operator.
- 🔴 De spelnamen in de/fr/es/pt/it moeten per client gemeten worden (wago, per locale). Dat is nog niet gedaan.

**Korte Engelse spelersteksten (voorstel):**
- `Feast of Winter Veil is on until %s. Open the guide for quests, presents and vendors.`
- `Level 1+: talk to Greatfather Winter near the Smokywood Pastures stalls.`
- `Level 10+: bring 5 Gingerbread Cookies and 1 Ice Cold Milk to Greatfather Winter. The stall sells the recipe and Holiday Spices; you also need 5 Small Eggs.`
- `Level 10+: Goli Krumn, then Historian Karnik, then King Magni.` (A) / `Level 10+: Furmund, then Sagorne Creststrider in Orgrimmar, then Cairne Bloodhoof in Thunder Bluff.` (H)
- `Level 30+: find the Strange Snowman in Alterac Mountains, then kill the Abominable Greench (elite, bring a group). Reward: a gift with one of six holiday recipes.`
- `Level 40+: open the Smokywood Satchel for Reindeer Dust and free Metzen. He can be in Searing Gorge or Tanaris.`
- `Cooking 300: put 1 Deeprock Salt and 5 gold into the Holly Preserver for 5 Preserved Holly.`
- `From December 25: open your presents under the tree in Ironforge or Orgrimmar. Some need level 10, 20 or 40.`
- `Smokywood Pastures stalls: Ironforge, Stormwind, Orgrimmar, Thunder Bluff, Undercity.`

**Wat Rob in het spel moet meten:**
1. Hoe laat de cadeaus op 25 dec verschijnen (EU-realmtijd). Kijk rond 00:00 en rond 06:00.
2. Welk Stormwind-cluster klopt voor Khole en Guchie: 55,60 of 62.2,70.2. De tooltip geeft beide.
   **Beantwoord 27 dec: 62.2,70.4** (het andere punt is dezelfde plek op de oude Classic-kaart, omgerekend met DB2). In het spel nog niet gezien.
3. Waar Metzen nu staat: SG, Tanaris, of allebei.
4. 99145: wie de quest geeft, en wat er in item 286210 zit.
5. Het level op de questtekst van 7043/6983. Polestar zegt 35; de tooltip noemt mogelijk 60.
6. In welke steden de Wonderform Operator staat.
7. Het quest-id van Carefully Wrapped Present.
8. Wat ForeverWeek's debug-print voor Winter Veil toont (titel en eventID). Dat is nodig voor de aan/uit-gate.
9. Bijzaak: de "Winter Wondervolt in the Riverglades" (warcrafttavern-nieuws, 15-12).

## Per claim van ronde A

Overal waar "tooltip" staat: nether.wowhead.com/forever, opgehaald 17-12.

| Claim A | Oordeel | Bron (datum) | Soort |
|---|---|---|---|
| Holidays 141: 18 dagen, 15 dec 06:00 – 2 jan 06:00 | KLOPT | wago DB2 Holidays, build 71427 (17-12): Duration_0=432; games.gg (13-12); foreverchanges (15-12) | GEMETEN |
| Rob: de kalender toont het tot 2/1 | KLOPT (past bij de DB2) | Rob, 16-12 + DB2 | GEMETEN |
| 8827/8828 | KLOPT, id + naam "Winter's Presents" | tooltip | GEMETEN. Startnpc 15732 komt uit Polestar = AFGELEID |
| 7022/6961 | KLOPT. Wulmort 13433→13444, Kaymard 13418→13445 | Polestar, Zygor Forever | AFGELEID (2 bronnen eens) |
| (ontbrak in A) 7023 SW, 7021 TB, 7024 UC | NIEUW | Polestar, Spoken_Quests QuestText 13292-13307 | AFGELEID |
| 7025/6962 | KLOPT. 5x 17197 + 1179 | Polestar, Zygor | AFGELEID |
| 7063/7061, 7062 | DEELS FOUT: Horde begint met 6964 (Furmund 9550 → Sagorne 13417). 7061 Sagorne → Cairne 3057 | Zygor Horde 1108-1222, Polestar | AFGELEID |
| Sagorne in TB (foreverchanges 15-12) | FOUT, hij staat in Org 38.6,36.2 | tooltip, zone 1637; Zygor 38.66,35.92 | GEMETEN |
| 7042/6963, 7043/6983, 7045/6984 | KLOPT. Min. level 30; 7043/6983 is level 35 elite | Polestar, Zygor, foreverchanges | AFGELEID |
| 8762/8746 | KLOPT (id's) | tooltip 8746/8762 namen | GEMETEN |
| 8763/8799 | KLOPT. Deeprock Salt + 5 g; Cooking 300 | tooltip; Polestar "l185,300"; games.gg; foreverchanges | GEMETEN (tooltip) / AFGELEID (300) |
| 99145 "A Winter Veil Gift" | KLOPT dat hij bestaat; start en inhoud OPEN | tooltip quest 99145 + item 286210 | GEMETEN |
| GW 13444 IF ~33,65 | KLOPT (33.2,65.4) | Zygor; warcrafttavern-gids | GEMETEN |
| GW 13445 Org ~52.5,69 | KLOPT (52.5,69.2) | Zygor; foreverchanges; warcrafttavern | GEMETEN |
| Wulmort 13433 / Kaymard 13418 | KLOPT. IF 33.7,67.3 / Org 53.3,66.5 | warcrafttavern; Zygor | GEMETEN |
| Strange Snowman 13636 Alterac 35.5,72.4 | KLOPT (35.4,72.5) | Zygor; warcrafttavern; foreverchanges | GEMETEN |
| Metzen 15664 alleen SG 68.5,34.5 | FOUT/ONVOLLEDIG: SG 68.8,34.2 **of** Tanaris 73.4,48.1 | Polestar Npcs2; warcrafttavern-gids; warcrafttavern-nieuws (15-12); games.gg (13-12) | GEMETEN (bronnen) |
| Cadeaus vanaf 25 dec, uur onbekend | KLOPT. Het uur blijft OPEN, niet gemeten | wowhead Forever-gids (13-12), warcrafttavern (15-12), foreverchanges (15-12); DB2 heeft geen cadeaufase | GEMETEN (datum) / OPEN (uur) |

## Details

### Quests (A / H)

| Stap | A | H | Start → eind | Lvl (min) |
|---|---|---|---|---|
| Winter's Presents | 8827 | 8828 | Wonderform Operator 15732 (?) → GW | 1 |
| Naar GW | 7022 (IF), 7023 (SW) | 6961 (Org), 7021 (TB), 7024 (UC) | Wulmort, Khole / Kaymard, Whulwert, Nardstrum → GW | 10 |
| Treats | 7025 | 6962 | GW → GW | 10 |
| Reason for the Season | 7062 → 7063 | 6964 → 7061 | Goli Krumn 1365 → Karnik 2916 → Magni 2784 / Furmund 9550 → Sagorne 13417 → Cairne 3057 | 10 |
| Stolen Treats | 7042 | 6963 | Wulmort / Kaymard → Snowman 13636 | 30 |
| You're a Mean One | 7043 | 6983 | Snowman → Wulmort / Kaymard (Greench 13602, Stolen Treats 17662) | 30 (lvl 35) |
| Thank You | 7045 | 6984 | → GW (Special Gift) | 30 |
| Metzen | 8762 | 8746 | Wulmort / Kaymard → zelfde npc | 40 |
| Hero of the Day | 8763 | 8799 | → Holly Preserver 180715 | 40, Cooking 300 |
| Cadeaus | 8767/8788, 8768, 8769, 8803 | idem | onder de boom | 1/1/10/20/40 |
| Nieuw | 99145 | 99145 | OPEN | 1 |

### Verkopers en npc's (tooltip 17-12, GEMETEN; zones: 1537 IF, 1519 SW, 1637 Org, 1638 TB, 1497 UC)

| Npc | Stad | Coördinaten |
|---|---|---|
| Wulmort Jinglepocket 13433 | IF | 33.7,67.3 (warcrafttavern) |
| Macey Jinglepocket 13434 | IF | 32.4-33.6, 66-68.2 |
| Khole Jinglepocket 13435 | SW | 55,59.2–60 en 62.2,70.2–70.6 (twee clusters) |
| Guchie Jinglepocket 13436 | SW | 55–55.6,59.2–60 en 62.4–62.6,70.2 |
| Kaymard Copperpinch 13418 | Org | 53.3,66.5 |
| Penney Copperpinch 13420 | Org | 53,66 / 53,66.8 / 53.2,65.4 |
| Whulwert Copperpinch 13431 | TB | 43.4-44.6, 57.4-59.2 |
| Seersa Copperpinch 13432 | TB | 43.4-44.6, 57.8-59.6 |
| Nardstrum Copperpinch 13429 | UC | 67.2-68.6, 38.4-40 |
| Jaycrue Copperpinch 13430 | UC | 67.2-67.8, 38.4-38.6 |
| Wonderform Operator 15732 | SW (tooltip toont maar 1 zone) | 61.6-62.2,60.4-61.6 en 67.6-67.8,71.4-71.6 |
| Sagorne Creststrider 13417 | Org | 38.4–38.8, 36–36.6 |
| Furmund 9550 | Org | 50.4-51, 64.2-66 |
| Barkeep Morag 5611 (melk) | Org | 54.4-54.6, 68 |
| Gwenna Firebrew 5112 (melk) | IF | 18.4-19.6, 51.4-52.6 |
| Holly Preserver 180715 | Org (+ IF 34.8,68.1 volgens warcrafttavern) | 53.3,67.1 / 53.5,67.2 / 53.5,67.5 |
| Goli Krumn 1365 / Karnik 2916 / Magni 2784 | IF | 30.25,59.39 / 77.54,11.82 / 39.09,56.20 (Zygor, kandidaat) |
| Cairne 3057 | TB | 60.3,51.7 (Zygor, warcrafttavern) |
| Metzen 15664 | SG / Tanaris | 68.8,34.2 / 73.4,48.1 (Polestar); Zygor-tunnel Tanaris 68.61,41.45 → 69.81,42.48 → 73.18,45.56 |
| Greench 13602 | Alterac | rond 40.8,67.8, loopt rond (Zygor, kandidaat) |

Zygor en HandyNotes zijn alleen KANDIDATEN.

### Wat MH al heeft (GEMETEN, grep 17-12)

- `Modules/ForeverWeek.lua`:
  - Regel 23: de gate `IS_FOREVER`.
  - Regels 141-176: `TodayEvents()`, een algemene HOLIDAY-regel uit C_Calendar.
  - Regels 311-329: de debug-print.
  - Er zit geen Winter Veil-logica in.
- `Modules/GameNews.lua`:
  - Regel 53: comment (retail 10:00).
  - Regels 63-65: `ev_winterveil_26`, start 1797325200 (= 15-12 09:00 UTC) en [1]=1797357600 (= 18:00 UTC).
  - GameNews.lua staat **alleen** in `MidnightHelper.toc:328`. Hij staat **niet** in `MidnightHelper_Camelot.toc`.
- `NEWS_EV_WINTERVEIL_FMT`, op deze plekken:
  - `Locales/enUS.lua:4083`
  - `Locales/nlNL.lua:3927`
  - `Locales/Translations2026.lua:19775/19920/20065/20210/20355`
  - `Locales/ruRU.lua:1214`
- `Modules/ForeverReadyBoardData.lua:227`: Winter Veil Cookie (item 21254, aura 24870).
- `MidnightHelper_Camelot.toc:99` ForeverWeek en `:105` ForeverVendorSpots. Dat is het pinpatroon om te hergebruiken.
- Een grep (-i "winter veil|winterveil") in `Modules/` gaf alleen de 3 treffers hierboven. Er is dus geen gidsmodule.

### OPEN, niet gemeten

- Het uur van de cadeaus.
- Wat 99145 geeft en waar hij start.
- Het quest-id van Carefully Wrapped Present.
- De plekken van de Wonderform Operator buiten SW.
- Of de "level 25"-records (wow-anniversary.fi, 12-12) live zijn.
- De Lump of Coal-quest (level 40, foreverchanges 15-12).
- De Wondervolt in de Riverglades.
- De client-namen per taal.

## Aanvulling 25 dec 2026 (Robs metingen, Shaman level 21, Orgrimmar)

| Level | Cadeau | Quest | Item | Inhoud |
|---|---|---|---|---|
| 1 | Carefully Wrapped Present | 8744 | 21191 | 5 Winter Veil Cookies (21254). GEMETEN, Robs tooltip |
| 1 | Gently Shaken Gift | 8767 (A), 8788 (H) | 21270 | eten of drinken volgens gidsen; Rob noemde hem niet |
| 10 | Festive Gift | 8803 | 21363 | Wand of Holiday Cheer (21328). Gidsen; Rob kreeg hem (welk cadeau: AFGELEID) |
| 20 | Gaily Wrapped Present | 8768 | 21310 | 1 van 4 pets. Gidsen; Rob kreeg de Snowman Kit (21309) |
| 40 | Ticking Present | 8769 | 21327 | niet gezien door Rob |

- Level 1, 10 en 20 bij de eerste drie: GEMETEN (Robs screenshots). De rest: wowforever.be, outputlag (18-12), mmonerds (21-12), metammo (19-12);
  almostgaming geeft dezelfde levels. Vaak overgenomen uit Classic.
- Uur: ze lagen er op 25-12 om 21:29 (Rob). Volgens kami-labs.fr was de eerste EU-melding van de Green Helper Box om 10:23 Parijse tijd, dus ze lagen er
  al in de ochtend (AFGELEID, via Sparring, bron niet zelf gelezen). Het precieze uur blijft OPEN voor 2027.
- Green Helper Box komt uit de Gaily Wrapped Present (GEMETEN, Robs tooltip). Gebruiken geeft "This spell is not available to you": meerdere meldingen op
  Blizzards forum (us, topics 2460645 en 2460649), geen antwoord van Blizzard gevonden (via Sparring).
- "Level 60": Rob kwam er een tegen en kon hem openen. Geen bron kent hem, naam en quest OPEN. Questlevels staan niet in de tooltip en
  questnamen niet in de DB2, dus een tweede quest met dezelfde naam is niet uit te sluiten. Er is maar één item met de naam Carefully Wrapped Present.
- 99145: inhoud en gever nog steeds OPEN.
