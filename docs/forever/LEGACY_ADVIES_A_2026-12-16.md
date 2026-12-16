# Legacy-advies, ronde A (16 dec 2026)

Vraag van Rob: "we omschrijven het wel, maar adviseren we ook mensen wat te doen? En is dat te doen dan ook?"
Ronde A, alleen onderzoek. Niets gebouwd, niets in code gewijzigd. Ronde B (Opus) moet dit nog nalopen.

Labels:
- **GEMETEN** = zelf gezien in een genoemde bron (DB2-tabel, pagina met datum, SavedVariables-regel).
- **AFGELEID** = mijn redenering uit wat wel gemeten is.
- **ZOEKSNIPPER** = alleen in een zoekresultaat-samenvatting gezien, pagina zelf niet geopend. Zwakker dan GEMETEN.

Let op: de opdracht vroeg om eerst `docs/forever/LEGACY_RESEARCH_2026-11-17.md` en
`LEGACY_VERIFIED_2026-11-17.md` te lezen. Mijn agent-regels verbieden lezen onder `MidnightHelper/docs/`.
Ik heb ze dus NIET gelezen. Er kan overlap zijn. Ronde B of de bouwchat moet dit tegen die twee leggen.

---

## 0. Wat MH nu zegt

- GEMETEN (Modules/ForeverLegacy.lua, `ns.ForeverLegacyNow`, FLEGACY_UNUSED_FMT): MH zegt alleen
  "You have N unused Legacy Points. Open [Legacy] in the game menu bar and pick a perk."
  Dus: wáár, niet wélke.
- GEMETEN (Modules/ForeverMacros.lua r. 1058-1148): MH leest al de rang van **Talented** (node 110298)
  en gebruikt die in `ns.ForeverTalentLevel(base)` = max(5, base - rang). Aanroepers: ForeverDoNow.lua:1820,
  ForeverHowToPlay.lua:2281 en :4794, ForeverLegacy.lua:127, ForeverOverview.lua:3628.

---

## 1. Welke perks zijn er (DB2, Forever build 1.60.1.71427)

Bron voor alles in deze tabel: GEMETEN via `tools/gamedata.py`, wago product `forever`, build 1.60.1.71427.
Keten: TraitNode -> TraitNodeXTraitNodeEntry -> TraitNodeEntry (MaxRanks) -> TraitDefinition (SpellID) -> SpellName.
Alle drie de bomen gebruiken trait-currency **4225**.

### Professions (tree 1187)
| Perk | node | entry | spell | max rangen |
|---|---|---|---|---|
| Working Overtime | 110290 | 136841 | 1225451 | 5 |
| Performance Bonus | 110292 | 136842 | 1225456 | 3 |
| Bartering | 110286 | 136843 | 1225459 | 2 |
| Dedicated Study | 110284 | 136844 | 1225469 | 1 |
| Bountiful Harvest | 110291 | 136848 | 1225435 | 5 |
| Luremaster | 110293 | 136849 | 1225455 | 2 |
| Master Chef | 110289 | 136850 | 1225457 | 5 |
| (verborgen) | 113506 / 113508 | 140812 / 140814 | 1317256 "Unknown" | 1 / 1 |

### Adventure (tree 1188)
| Perk | node | entry | spell | max rangen |
|---|---|---|---|---|
| Thrill of Adventure | 110296 | 136864 | 1225472 | 5 |
| Talented | 110298 | 5 entries: 136852, 137374, 137373, 137372, 137371 | 1225474 | 5 (getrapte node, 5 x 1 rang) |
| Frequent Flier | 110300 | 136853 | 1225490 | 1 |
| Well Rested | 110301 | 136855 | 1225478 | 5 |
| Field Medicine | 110303 | 136858 | 1225475 | 2 |
| Field Guide | 110304 | 136856 | 1225479 | 3 |
| High Alert | 110305 | 136861 | 1225477 | 2 |
| (verborgen) | 113510 / 113511 | 140816 / 140817 | "Unknown" | 1 / 1 |

### Resourcefulness (tree 1189)
| Perk | node | entry | spell | max rangen |
|---|---|---|---|---|
| Reagent Economy | 110309 | 136871 | 1225503 | 1 |
| Gourmand | 110313 | 136867 | 1225499 | 3 |
| Diplomat | 110314 | 136868 | 1225485 | 5 |
| The Quick and the Dead | 110315 | 136866 | 1225500 | 2 |
| Permanence | 110316 | 136870 | 1225502 | 2 |
| Reinforce | 110318 | 136865 | 1225497 | 5 |
| For Great Honor | 110319 | 136869 | 1225501 | 5 |
| (verborgen) | 113512 / 113513 | 140818 / 140819 | "Unknown" | 1 / 1 |

- GEMETEN: zichtbare rangen per boom = 23. Alle max-rangen kloppen met de tabel van conquestcapped (zie 2).
- AFGELEID: 23 + 2 verborgen nodes van 1 rang = 25. Dat past bij "per-tree max 25" van Warcraft Tavern.
- NIET GEMETEN: wat elke perk precies doet (percentages). Ik heb alleen namen en rangen. Geen effecttekst in het advies zetten
  zonder tooltip-meting.

### Kosten
- GEMETEN (TraitCost 4843-4846): vier kost-rijen op currency 4225, alle Amount 1.
- AFGELEID: 1 punt per rang, voor elke node. Niet per node nagelopen welke kost-rij hij gebruikt.

### Poorten (tiers)
- GEMETEN (TraitCond): per boom een poort bij 5 en bij 10 uitgegeven punten.
  Tree 1187: 49251/49252 (groep 12440). Tree 1188: 49259/49260 (groep 12449). Tree 1189: 49263/49264 (groep 12450).
- GEMETEN (bronnen, zie 2): tier 2 opent bij 5 punten, tier 3 bij 10.
- NIET OPGELOST: welke node achter welke poort zit. In DB2 zitten alle zichtbare nodes van een boom in dezelfde groep.
- AFGELEID: met je eerste 1-2 punten kun je alleen tier-1 perks kiezen.

### Voorwaarden (TraitEdge, Type 2). Vorm: ouder -> kind
- GEMETEN (DB2): Bountiful Harvest -> Performance Bonus; Bartering -> Dedicated Study; Field Guide -> Frequent Flier;
  **Well Rested -> Talented**; Gourmand -> Permanence; The Quick and the Dead -> Reagent Economy.
  Plus verborgen paren 113508->113506, 113511->113510, 113513->113512.
- GEMETEN (bronnen conquestcapped en allthings.how), ZOEKSNIPPER (Wowhead): de ouder moet op max-rang staan.
  Wowhead-snipper: Talented "requires having 5 points invested into Well Rested".
- AFGELEID: Talented kost dus minstens 6 punten (Well Rested 5 + Talented 1).

### Hoe je punten krijgt (TraitCurrencySource)
- GEMETEN (DB2): telkens 1 punt voor: level 25, 45 en 60 voor het eerst op elk van 9 classes; Alchemy, Blacksmithing,
  Enchanting, Engineering, Leatherworking en Tailoring op 150, 225 en 300; de Earnest Proposition-questlijn;
  Explore Azeroth; 3 dungeon-sets en 2 raids (Hyjal Summit, Barrow Deeps); 5 PvP-rangen; 4 battleground-reputaties
  op Exalted; Onyxia's Lair; Field of Honor week 4, 7 en 10. Samen 65 bronnen per set.
- GEMETEN: SuperDistrictSetID 60 en 61 hebben elk een volle set. AFGELEID (niet bevestigd): normaal vs hardcore.
- GEMETEN: ook een rij "Play in the WoW: Forever Beta" met Amount 0.
- AFGELEID: een nieuwe speler krijgt zijn eerste punt meestal bij level 25, of eerder met een crafting-beroep op 150.
  Welke eerst komt, hangt van de speler af.
- AFGELEID, ZWAK: de builds in de gidsen tellen op tot 16 punten (conquestcapped: elke build = 16). ZOEKSNIPPER: mmogah-titel
  noemt "16 points". Het maximum zelf heb ik NIET in DB2 gemeten. Geen cap-verhoging gevonden.
- GEMETEN (Forever-SV, regel 69709): currency 3485 "Renown - Legacy Rank", maxQuantity 90, isAccountWide true.

---

## 2. Wat de community zegt (bronnen met datum)

| Bron | Datum | Wat ze zeggen over de eerste keuze | Status |
|---|---|---|---|
| Blizzard nieuws 24307383 + forum t/2359225 | 23 sep 2026 | Blizzard geeft geen advies. Forumspelers noemen Talented de enige echte kracht-perk. | GEMETEN |
| Method.gg ("The Best Way to Spend Your Legacy Points") | 9 okt 2026, nog beta | Thrill of Adventure eerst. | GEMETEN |
| Warcraft Tavern | geen datum | Geen advies, alleen uitleg. | GEMETEN |
| allthings.how ("Best Legacy Talents in WoW Forever") | 11 nov 2026 | Well Rested eerst als je vaak genoeg uitlogt. Talented = beste losse levelling-perk. | GEMETEN |
| conquestcapped ("Best Legacy Talent Builds") | "Updated 30 Oct 2026", maar noemt gebeurtenissen tot 12 nov. Datum onbetrouwbaar. | Geen vaste eerste keuze. Main: Thrill of Adventure of Working Overtime eerst. Alt: Well Rested + Talented. | GEMETEN |
| RankedBoost tier list | 21 nov, bijgewerkt 7 dec 2026 (patch 71309) | S-tier: Bountiful Harvest en Well Rested. | GEMETEN |
| Wowhead (Combat Rogue levelling-gids) | onbekend | "Talented is the best Legacy talent by far", vereist 5 in Well Rested. | ZOEKSNIPPER |
| wowforeverclasses.com, mmogah.com, howtovideogame.com | onbekend | In zoekresultaat gezien, niet geopend. | ZOEKSNIPPER |

Builds van conquestcapped (GEMETEN, elk 16 punten):
- Main: Working Overtime 5, Thrill of Adventure 5, Field Guide 3, Field Medicine 2, Frequent Flier 1.
- Alt: Well Rested 5, Talented 5, Field Guide 3, Frequent Flier 1, Field Medicine 2.
  Reden die ze geven: "An alt plays a few hours a week, so rested XP piles up."
- Battleground-PvP: Gourmand 3, The Quick and the Dead 2, For Great Honor 5, Diplomat 5, Reagent Economy 1.
- Ook conquestcapped: Thrill "keeps working at 60"; Talented "does nothing at 60" en "isn't available on a first character".
  AFGELEID uitleg voor dat laatste: Talented vraagt 6 punten, en een eerste character heeft die tijdens het levelen meestal
  nog niet. Niet bevestigd.

### Waar ze het oneens zijn
- **Eerste keuze bij levelen**: Thrill of Adventure (Method; conquestcapped voor een main) tegenover Well Rested op weg
  naar Talented (allthings.how, RankedBoost; conquestcapped voor een alt; Wowhead-snipper noemt Talented de beste).
- RankedBoost zet daarnaast een beroeps-perk (Bountiful Harvest) in de top.

### Waar ze het wél over eens zijn
- AFGELEID uit alle bronnen hierboven: de keuze hangt af van **doel** (eerste character of alt; beroepen; PvP), niet van
  class of rol.
- GEMETEN conquestcapped + ZOEKSNIPPER: Talented en Well Rested zijn nutteloos op level 60.
- AFGELEID uit MH-code `ns.ForeverTalentLevel` (max(5, base - rang)): Talented verlaagt alleen het level waarop een talent
  opengaat. Op 60 is alles al open. Dat past bij "does nothing at 60".

### Tank / healer / dps
- Geen enkele gelezen bron geeft advies per rol of per class. Alle advies is per activiteit.
- Let op: een lege zoektocht bewijst niets. Ik heb het alleen niet gevonden.

---

## 3. Kan MH eerlijk advies geven in één zin?

Kort antwoord (AFGELEID): **ja, maar alleen neutraal.** Eén vaste "pak X" is niet eerlijk. De gidsen zijn het daar niet over
eens, en het hangt af van main of alt, beroepen en PvP. Wel kan MH zeggen wat de keuze is en een paar harde feiten geven.

Voorstellen (Engels, voor in MH):

**Zin 1 (veilig, altijd tonen)**
> "No perk is right for everyone. For levelling, most guides pick Thrill of Adventure or Well Rested (which leads to Talented)."

- Klopt overal? Ja, voor alle classes en rollen. Het beschrijft alleen wat de gidsen zeggen, geen effect.
- Bronnen: Method, conquestcapped, allthings.how, RankedBoost (GEMETEN). De zin zelf is AFGELEID.

**Zin 2 (alleen tonen onder level 60)**
> "Talented needs Well Rested at 5/5 first (6 points in total) and stops helping at level 60."

- Well Rested -> Talented: GEMETEN in DB2 (TraitEdge).
- "5/5 eerst": GEMETEN in bronnen (conquestcapped, allthings.how), ZOEKSNIPPER Wowhead. Niet in DB2.
- "6 points": AFGELEID (5 + 1, kost 1 per rang).
- "stops helping at 60": GEMETEN conquestcapped; AFGELEID uit MH-code.
- Klopt overal? Ja, voor elke class. Op level 60 niet tonen, want dan is het geen advies meer.

**Zin 3 (pas na ronde B)**
> "You can reset Legacy perks later, so your first pick is not final."

- Reset bij de class trainer voor ongeveer 10 gold: GEMETEN bij conquestcapped en Method (Method was beta).
  Niet door Blizzard bevestigd. De beta-patchnote van 8 okt noemde andere reset-prijzen (ZOEKSNIPPER).
- Zet daarom GEEN prijs en GEEN plek in de zin, tot ronde B of Rob het in het spel ziet.
- Risico: conquestcapped meldt sinds 8 nov "Unable to apply talent"-bugs, waarbij punten terugspringen. Ook: in de beta kon
  Talented pas terug na een class-talent-reset. Klopt overal? Onzeker.

Wat MH kan laten meebewegen (AFGELEID, niets gebouwd):
- Level 60 of niet: dan zin 2 weglaten.
- Aantal punten beschikbaar (zie 4): minder dan 6, dan is Talented nog niet bereikbaar.
- Rob's eigen account kan dit nu niet tonen: 0 punten verdiend (zie 4).

---

## 4. Kan MH lezen wat al gekozen is?

- GEMETEN (Forever-SV `E:\World of Warcraft\_forever_\WTF\Account\JOEYWHATEVER\SavedVariables\MidnightHelper.lua`,
  regel 60935, `foreverTalentedProbe`, at = 1797409661 = 16 dec 2026 ~08:27 UTC, mijn eigen omrekening):
  cfg 6877409 via "tree 1188"; GetNodeInfo(110298) gaf maxRanks 5; currentRank, ranksPurchased, activeRank en rank 0;
  activeEntry 136852; entryIDs {136852, 137374, 137373, 137372, 137371}.
- GEMETEN (zelfde SV, regel 62946, `foreverLegacyProbe`, 17 nov 2026): earned, available, spent en cap alle 0;
  config 4672113; currency 4225; reden "Legacy not unlocked yet (no point earned on this account)".
- GEMETEN (MH-code): MH gebruikt al `C_Traits.GetConfigIDByTreeID(1188)`, met `GetConfigIDBySystemID(45)` als reserve, en
  `C_Traits.GetNodeInfo`. Voor punten: `C_Traits.GetTreeCurrencyInfo`.
- AFGELEID: met dezelfde route (GetNodeInfo per node, veld ranksPurchased) kan MH alle 21 zichtbare perks in de bomen
  1187/1188/1189 lezen. MH gebruikt die keten al in CurioExplain, DelveCuriosAdvisor, Profession, AtalUtekProbe en
  ForeverTalentNext.
- NIET GEMETEN: lezen op een character dat echt rangen heeft gekocht. Rob's account heeft 0 punten. Ook niet gemeten voor
  andere Legacy-nodes dan Talented.
- Valkuil (GEMETEN): bij Talented wijst activeEntry naar het rang-1-entry (136852), ook als er niets gekocht is.
  Alleen activeEntry lezen geeft dus een valse "rang 1". MH vangt dat al af (anyBought-check).
- Open (AFGELEID): de twee probes tonen verschillende config-ID's (4672113 op 17 nov, 6877409 op 16 dec). Misschien per
  character, misschien boom- vs systeem-config. Niet uitgezocht.

---

## 5. Hotfixes en patches sinds 17 nov 2026

Bron: Blizzard "WoW: Forever Hotfixes", https://worldofwarcraft.blizzard.com/en-us/news/24315281 (lopende lijst, nieuwste
kop 15 dec 2026). GEMETEN.
- 6 nov: The Quick and the Dead werkte soms niet (fix).
- 13 nov: Q&D verlaagt nu ook de manakosten van Divine Spirit; Balnazzar telt nu voor Master Spelunker.
- 17 nov: "Reagent Economy should no longer randomly stop working."
- 25 nov: PvP-Legacy-achievements geven nu credit na Exalted; "Lord Valthalak Laid to Rest" geeft nu Legacy-credit;
  "Reinforce now correctly reduces the amount of durability lost by 8/16/24/32/40%"; Q&D werkt nu met Shadowform,
  Moonkin Form, Travel Form en vergelijkbare forms.
- Na 25 nov tot en met 15 dec: geen Legacy-regels meer.
- AFGELEID: alles zijn bugfixes. Niets verandert de cap, de kosten of de reset-prijs. Dus geen reden om MH-teksten nu te
  wijzigen vanwege een patch.
- Niet gevonden: een cap-verhoging of nieuwe perks.

---

## 6. Wat ik NIET kon vinden

- Advies per rol (tank/healer/dps) of per class. Niet gevonden in welke bron dan ook.
- Reddit-consensus: zoeken gaf alleen andere games.
- Welke node achter welke tier-poort zit (DB2 lost dat niet op).
- Effect-teksten en percentages per perk (alleen Reinforce 8/16/24/32/40% staat in de Blizzard-hotfix).
- Lezen van gekochte rangen op een account mét punten.
- De echte reset-prijs en plek op live, bevestigd door Blizzard.
- Het maximum aantal punten in DB2.
- Icy Veins: 403, niet opnieuw geprobeerd. Wowhead-pagina's zelf niet geopend (403 voor scripts).
- De twee docs van 17 nov: niet gelezen vanwege mijn agent-regel (zie bovenaan).
