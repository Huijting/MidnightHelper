# Tier 1-tokens in WoW Forever - ronde B (14 dec 2026)

Patch 1.60.1, build 1.60.1.71346. Ronde B (Opus), onafhankelijk gemeten. Daarna pas ronde A gelezen (punt 6).
Niets in code of git veranderd. Alleen dit bestand geschreven.

Legenda:
- GEMETEN = zelf gezien in een genoemde bron, op de genoemde datum.
- AFGELEID = zelf beredeneerd uit gemeten feiten.
- NIET GEMETEN = niet gevonden, niet af gekregen, of bronnen spreken elkaar tegen.

Bronnen die ik zelf heb gelezen (14 dec 2026):
- Wowhead Forever tooltip-JSON via `tools/gamedata.py` (`nether.wowhead.com/forever/tooltip/...`): npc 268044 en 275847,
  quests 98969 / 98970 / 98974 / 98977 / 98983 en een scan van 98940-99090, items 279023-279047 en 285808 / 285868.
- wago.tools DB2, Forever build 1.60.1.71346: AreaTable, UiMap, UiMapAssignment, Item, ItemSet.
- Wowhead questpagina's (via Exa-fetch, 14 dec 2026): 98969, 98970, 98974, 98979, 98981, 99020, 99036 (Quick Facts en beloning).
- Gidsen: ConquestCapped (10 dec), Method.gg (10 dec, nog "WIP"), LepreStore (12 dec), FullBoosts (12 dec),
  wowforeverraid.com (11 dec).

## 1. Kort antwoord

- Het Onyxia-helmtoken lever je in bij **Loren Ravenlock** (npc 268044), Mount Hyjal, rond **68.6, 47.6**. (GEMETEN)
- Je geeft het token niet los af. Het token is een **eis in de quest "The Eyes of the Spire"**, samen met
  **Eye of Blackhand** en **Eye of Drakkisath** uit Blackrock Spire. Als beloning krijg je een Tier 1-helm. (GEMETEN)
- De factie is **niet zeker**. Wowhead zegt "Side: Horde", een gids zegt "beide facties". MH moet de factie niet noemen.

## 2. NPC en plek

| Bewering | Zekerheid |
|---|---|
| npc 268044 heet Loren Ravenlock, Level 60 Humanoid (Elite) | GEMETEN: Wowhead Forever tooltip, 14 dec 2026 |
| Zone 616, drie spawnpunten: 68.4, 47.8 / 68.6, 47.4 / 68.6, 47.6 | GEMETEN: zelfde tooltip, 14 dec 2026 |
| AreaTable 616 = Mount Hyjal | GEMETEN: DB2 AreaTable, Forever 1.60.1.71346 |
| UiMap 2482 = "Mount Hyjal", parent 1414, Type 3 (zone) | GEMETEN: DB2 UiMap, Forever 1.60.1.71346 |
| UiMapAssignment 69032 koppelt UiMap 2482 aan MapID 1 en AreaID 616 | GEMETEN: DB2 UiMapAssignment, Forever 1.60.1.71346 |
| De Wowhead-coordinaten in zone 616 zijn dus coordinaten op uiMap 2482 | AFGELEID (uit de drie regels hierboven) |
| Er is een tweede npc met dezelfde naam: 275847 "Loren Ravenlock", Humanoid (Elite), zonder level en zonder spawnpunt | GEMETEN: Wowhead Forever tooltip, 14 dec 2026 |
| Gebruik 268044. 275847 is waarschijnlijk een kopie of een fase-versie | AFGELEID (geen spawn = niet te vinden op de kaart) |
| Gidsen: ConquestCapped 68.6, 47.6. LepreStore 68.6, 47.8 "near the Summit of Eternity". Method: de undead NPC naast de brievenbus bij de toren, niet die bij de inn | GEMETEN (drie gidsen, 10-12 dec 2026) |

Beste coordinaat voor MH: **68.6, 47.6**. Dat is een van de drie gemeten spawnpunten en ook wat ConquestCapped zegt.
"68.5" (een gemiddelde) staat in geen enkele bron. (AFGELEID)

## 3. Quest per token (Onyxia-helm)

Alle drie heten "The Eyes of the Spire". Start en einde bij Loren Ravenlock. "Not sharable". Level 60. Toegevoegd in
patch 1.60.1. (GEMETEN: Wowhead tooltips + questpagina's, 14 dec 2026)

| Token | Item-id | Klassen | Quest-id | Wat de quest vraagt |
|---|---|---|---|---|
| Corrupted Helm of the Warden | 279031 | Hunter, Mage, Druid | **98970** | het token (1) + Eye of Blackhand (1) + Eye of Drakkisath (1) |
| Corrupted Helm of the Sentinel | 279032 | Paladin, Rogue, Priest | **98974** | het token (1) + Eye of Blackhand (1) + Eye of Drakkisath (1) |
| Corrupted Helm of the Harbinger | 279033 | Warrior, Shaman, Warlock | **98969** | het token (1) + Eye of Blackhand (1) + Eye of Drakkisath (1) |

- Koppeling quest-id -> token: GEMETEN. De "Requirements" in de quest-tooltip noemen per quest het eigen token
  (98970 Warden, 98974 Sentinel, 98969 Harbinger). Wowhead tooltip-JSON, 14 dec 2026.
- Eye of Blackhand = item **285808**, Quest Item, Unique, "Dropped by: Warchief Rend Blackhand", drop chance 0.18%.
  GEMETEN: Wowhead Forever item-tooltip, 14 dec 2026.
- Eye of Drakkisath = item **285868**, Quest Item, Unique, "Dropped by: General Drakkisath", drop chance 0.17%.
  GEMETEN: zelfde bron.
- De lage drop-kans komt waarschijnlijk doordat het oog alleen valt als je de quest hebt. AFGELEID, NIET GEMETEN.
  Zet dit getal niet in MH.
- Questtekst: het linkeroog van Rend Blackhand en het rechteroog van General Drakkisath. Beide bazen zitten in Upper
  Blackrock Spire. (GEMETEN: Wowhead questpagina, 14 dec 2026. "Upper" is AFGELEID uit waar deze bazen staan.)

### Beloning

- Wowhead 98974 (Sentinel) toont als keuze: Halo of Conviction, Crown of Conviction, Justice Crown, Justice Headpiece,
  Justice Greathelm. Er staat **geen Rogue-helm** bij. (GEMETEN, Wowhead questpagina, 14 dec 2026)
- Wowhead 98969 (Harbinger) toont alleen Demonheart Skullcap (Warlock). (GEMETEN, zelfde datum)
- De Tier 1-setstukken zijn Head, ilvl 65, Binds when picked up. (GEMETEN: DB2 ItemSet + item-tooltips, 14 dec 2026)
- Conclusie: Wowhead toont de beloningslijst niet volledig. Je krijgt de helm van je eigen klasse (en spec). AFGELEID.
- wowforeverraid (11 dec) zegt "each quest exists once per class". In de scan 98940-99090 vond ik geen extra kopieen.
  Een lege scan bewijst niets: NIET GEMETEN.
- Een volledige lijst klasse -> helm-id heb ik NIET GEMETEN (tijd op).

## 4. Factie

| Bron | Wat staat er | Zekerheid |
|---|---|---|
| Wowhead Quick Facts 98969, 98970, 98974 (helm) en 98981 (schouder) | "Side: Horde" | GEMETEN, 14 dec 2026 |
| Wowhead Quick Facts 98979 (schouder), 99020 (borst), 99036 (laarzen) | "Side: None" | GEMETEN, 14 dec 2026 |
| LepreStore, 12 dec 2026 | "Both Alliance and Horde can use the same quest giver" | GEMETEN (gidsclaim) |
| Scan quest-id's 98940-99090 | geen Alliance-kopie van "The Eyes of the Spire" gevonden | lege scan, bewijst niets |
| DB2 (QuestV2 e.d.) | geen rijen voor deze nieuwe quests; QuestObjective gaf HTTP 400 | NIET GEMETEN |
| Blizzard-forum bugmelding "The Eyes of the Spire" (10 dec 2026) | door de schrijver verwijderd, geen inhoud | NIET GEMETEN |

Conclusie: **NIET GEMETEN**. Waarschijnlijk kunnen beide facties de quest doen, want Wowhead geeft voor kopieen van
dezelfde schouderquest twee verschillende antwoorden (Horde en None). Dat wijst op een Wowhead-datafout. AFGELEID.
Advies: MH noemt geen factie. Dit kan alleen in het spel echt worden gecontroleerd (een Alliance-speler bij Loren).

## 5. Voorquest of attunement

- Op de Wowhead-pagina's staat geen questreeks en geen voorquest. (GEMETEN, 14 dec 2026. Geen reeks gezien is geen bewijs
  dat er geen is.)
- Gidsen: je krijgt de quest als je het token in je tassen hebt. (GEMETEN gidsclaim, Method en LepreStore, 10-12 dec)
- Om in Upper Blackrock Spire te komen heb je volgens FullBoosts (12 dec) de **Seal of Ascension** nodig.
  Gidsclaim, NIET GEMETEN in Forever.
- Conclusie: geen voorquest gevonden. NIET GEMETEN of UBRS echt een sleutel vraagt.

## 6. De andere 15 tokens (kort)

Tokens: 279024-279042, **zonder 279027** (dat id is geen token; 279023 is "Inert Potion"). Samen 18 tokens, 3 groepen x 6
slots. Warden = Hunter, Mage, Druid. Sentinel = Paladin, Rogue, Priest. Harbinger = Warrior, Shaman, Warlock.
Alle ilvl 65, BoP, level 60. (GEMETEN: Wowhead item-tooltips, 14 dec 2026)

| Slot | Item-id's W / S / H | Baas (Wowhead "Dropped by") | Quest (W / S / H) en wat hij vraagt | Zekerheid |
|---|---|---|---|---|
| Borst | 279024 / 279025 / 279026 | The Wild King (Hyjal Summit). Warden-token toont geen bron | "Heart of Flesh, Heart of Stone": 99020 / 99025 / niet gevonden. Vraagt token + Direhorn Matriarch's Heart + Stone Heart of the Watcher (Shaper's Terrace, Un'Goro) | quest GEMETEN (tooltip); Harbinger-quest NIET GEMETEN |
| Schouder | 279028 / 279029 / 279030 | Kathris (Hyjal Summit), 46.67% / 51.11% / 62.22% | "The Weight of the World": 99004 / 98979 / 98981. Vraagt token + Mantle of the Grand Crusader + Shattered Pauldron of Rivendare (Stratholme) | GEMETEN (tooltips) |
| Hoofd | 279031 / 279032 / 279033 | Onyxia | zie punt 3 | GEMETEN |
| Handen | 279034 / 279035 / 279036 | geen bron in de tooltip | geen quest gevonden in 98940-99090 | NIET GEMETEN |
| Benen | 279037 / 279038 / 279039 | geen bron in de tooltip | geen quest gevonden in 98940-99090 | NIET GEMETEN |
| Laarzen | 279040 / 279041 / 279042 | Tracker Stillwind (Hyjal Summit), 37.50% / 37.50% / 62.50% | "The Path of Frost": 99042 / 99039 / 99036. Vraagt token + Everfrost Sample + Gandling's Signet Ring (Scholomance) | GEMETEN (tooltips) |

- Method (WIP, 10 dec) noemt voor handen en benen "Blood Pact" (Dire Maul West) en "A Kingly Tribute" (Dire Maul North).
  NIET GEMETEN.
- Inleveren: alle tokens bij Loren Ravenlock. Voor helm en schouder staat zijn naam in de quest. Voor borst en laarzen
  niet in de tooltip, wel in gidsen en de questtekst ("I will cleanse the armor piece"). AFGELEID voor borst en laarzen.
- ConquestCapped (10 dec) zegt dat borst en laarzen "nog niet in de data" staan. Mijn scan van 14 dec vindt ze wel.
  Dat is nieuwer en gemeten.
- "Hyjal Summit" als raid van deze drie bazen: uit gidsen (10-12 dec), NIET zelf in DB2 gemeten.
- Drop-steekproef Onyxia (wowforeverraid, 11 dec, 56 kills): Harbinger 35, Sentinel 32, Warden 27. GEMETEN (een fansite).

## 7. Wat ronde A fout of niet heeft

1. **uiMap 2482**: A noemt dit AFGELEID uit MH-data. Nu GEMETEN in DB2 (UiMap 2482 = Mount Hyjal; UiMapAssignment
   koppelt 2482 aan AreaID 616). A had gelijk, maar het is nu hard.
2. **Item-id's 285808 / 285868**: A noemt dit AFGELEID uit een zoekresultaat. Nu GEMETEN met de item-tooltip. A's
   drop-kansen (0.10% / 0.09%) wijken af van wat de tooltip nu toont (0.18% / 0.17%). Geen van beide hoort in MH.
3. **Quest-id -> token**: A noemt dit "niet dubbel gemeten". De quest-tooltip zelf noemt per quest het eigen token, dus
   dit is GEMETEN. A had de goede koppeling.
4. **A's punt 6.7 is half fout**: A zegt dat 98979, 99025 en 99042 "andere quests" zijn en "niet te gebruiken". Het zijn
   inderdaad geen helmquests, maar het zijn wel **tokenquests** voor schouder (98979 Sentinel), borst (99025 Sentinel) en
   laarzen (99042 Warden). A mist de schouder-, borst- en laarzenquests helemaal.
5. **Factie**: A zag alleen een zoek-snippet "Horde quest". Wowhead Quick Facts zegt bij de helmquests "Side: Horde",
   maar bij andere tokenquests "Side: None". A stelt voor om DB2 AllowableRaces te gebruiken; dat lukt niet (geen rijen
   voor deze quests). Zelfde conclusie als A: NIET GEMETEN.
6. **Gemist door A**: de tweede npc 275847 met dezelfde naam (geen spawn), en de Seal of Ascension voor UBRS (gidsclaim).
7. **Coordinaat**: A noemt de drie spawns goed. Een "68.5, 47.6" staat in geen bron; gebruik 68.6, 47.6.
8. A's punten over gemaakte (BoE) setstukken, Undergrove en sneeuwvleugel heb ik NIET nagemeten.

## 8. Voorstel voor MH (Engels, onder het Onyxia-token)

"Bring this to Loren Ravenlock in Mount Hyjal (68.6, 47.6) with the Eye of Blackhand and Eye of Drakkisath from Upper Blackrock Spire."

(23 woorden. Geen factie, geen drop-kans, geen quest-id. Klopt voor alle drie de Onyxia-tokens.)
