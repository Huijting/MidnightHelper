# Tier 1-tokens in WoW Forever - ronde A (14 dec 2026)

Patch 1.60.1, build 1.60.1.71346. Ronde A (Sonnet). Ronde B (Opus) moet dit nog onafhankelijk nameten.
Niets in code of git veranderd. `_probe.py` niet gebruikt.

Legenda: GEMETEN = zelf gezien in een genoemde bron op die datum. AFGELEID = zelf bedacht uit andere feiten. NIET GEMETEN = niet gevonden of bronnen spreken elkaar tegen.

## 1. Antwoord in het kort

- Alle Tier 1-tokens worden ingeleverd bij **Loren Ravenlock** (npc 268044), Mount Hyjal. (GEMETEN)
- Voor de **helm-tokens van Onyxia** is de quest **"The Eyes of the Spire"**. Er zijn drie versies, een per token. (GEMETEN)
- Je levert het token niet "gewoon in". Het token is een **doel in de quest**, samen met twee Blackrock Spire-items. Aan het eind van de quest kies je de helm van je klasse. (GEMETEN via Wowhead-questtekst plus gidsen; zie punt 4 voor wat niet gemeten is)

## 2. NPC

| Feit | Waarde | Zekerheid |
|---|---|---|
| Naam | Loren Ravenlock | GEMETEN: Wowhead Forever npc-tooltip, 14 dec 2026 |
| Npc-id | 268044 | GEMETEN: zelfde bron |
| Niveau / soort | 60, elite, humanoid | GEMETEN: zelfde bron |
| Zone | Mount Hyjal (Wowhead zone 616) | GEMETEN: zelfde bron |
| Coordinaten | 68.4 / 47.8, 68.6 / 47.4, 68.6 / 47.6 (drie spawnpunten, het zijn kleine afwijkingen van een en dezelfde plek) | GEMETEN: Wowhead npc-tooltip, 14 dec 2026 |
| Gidsen over de plek | LepreStore (12 dec): ongeveer 68.6, 47.8. ConquestCapped: 68.6, 47.6. Method: de undead NPC naast de brievenbus bij de toren, niet de brievenbus van de Inn | GEMETEN (drie gidsen, ongeveer gelijk) |
| uiMap | **2482** (Mount Hyjal) | AFGELEID: Wowhead geeft alleen zone 616. 2482 komt uit MH's eigen data (`ForeverRaidGuideData.lua`, `ForeverCitySpots.lua`). Niet zelf in het spel gemeten |

Let op: uiMap 2981 is de **Hyjal Summit-raid zelf** (instance-map). Loren staat op de buitenwereld-map 2482, niet in de raid. (AFGELEID uit MH-data: raid-ingang x=89.0, y=32.0 op zone 2482)

## 3. Quests en helmen van Onyxia

Alle drie de quests heten **"The Eyes of the Spire"**. (GEMETEN: Wowhead Forever quest-tooltips, 14 dec 2026)

| Token (Onyxia) | Item-id | Klassen | Quest-id | Drop-kans Onyxia |
|---|---|---|---|---|
| Corrupted Helm of the Warden | 279031 | Hunter, Mage, Druid | **98970** | 54,38% |
| Corrupted Helm of the Sentinel | 279032 | Paladin, Rogue, Priest | **98974** | 61,29% |
| Corrupted Helm of the Harbinger | 279033 | Warrior, Shaman, Warlock | **98969** | 58,06% |

- Namen, klassen, ilvl 65, "Binds when picked up", "Requires Level 60", "Dropped by: Onyxia": GEMETEN (Wowhead Forever item-tooltips 279031/32/33, 14 dec 2026).
- Welk quest-id bij welk token hoort: GEMETEN voor de naam van elke quest. Dat 98970 = Warden, 98974 = Sentinel en 98969 = Harbinger komt uit de Wowhead-questtekst, 14 dec 2026. Een tweede onafhankelijke koppeling (in-game) is niet gedaan. NIET dubbel gemeten.
- De quest heeft twee extra eisen: **Eye of Blackhand** (item 285808, van Warchief Rend Blackhand) en **Eye of Drakkisath** (item 285868, van General Drakkisath), allebei in (Upper) Blackrock Spire. De namen komen uit de Wowhead-questtekst (GEMETEN, 14 dec 2026). De item-id's 285808 en 285868 komen alleen uit een zoekresultaat met Wowhead-links en zijn niet met een tooltip nagemeten (AFGELEID). De drop-kansen zijn heel laag, ongeveer 0,10% en 0,09% (zoekresultaat, niet nagemeten).
- De quest kan niet gedeeld worden. Geven en inleveren is dezelfde NPC (Loren). Niveau 60. (GEMETEN, Wowhead quest-tooltip)
- Kans-getallen van Onyxia (kills): Timesaver.gg (gepubliceerd 4 dec, bijgewerkt 10 dec 2026), 47 kills: Harbinger 28, Sentinel 27, Warden 22. (GEMETEN, een bron, fansite)

### Welke helm krijg je per klasse

Gekozen aan het eind van de quest bij Loren. (GEMETEN voor "kies een beloning": Wowhead quest 98969 toont "choose one"; de lijst per klasse komt uit gidsen)

Bevestigd: het zijn Head-items van de Tier 1-set per klasse en spec, ilvl 65 (GEMETEN: 17 Wowhead item-tooltips, plus wago.tools `ItemSet` build 1.60.1.71346, plus Method.gg). Voorbeeld volledig gezien: Demonheart Skullcap (280887) - Warlock, 20 Stamina, 17 Intellect, 10 Nature Resistance, 1,1% hit, 21 spell power. De volledige lijst klasse -> helm-id staat in de gidsen en in de tooltip-bestanden; ik heb hem niet apart hier overgetypt omdat ronde B hem toch zelf moet nameten.

## 4. Verschilt het per factie?

**NIET GEMETEN. De bronnen spreken elkaar tegen.**

- Wowhead zoekresultaat (snippet, 14 dec 2026): "level 60 Horde quest".
- LepreStore (12 dec 2026): "Both Alliance and Horde can use the same quest giver".
- Method en ConquestCapped: noemen geen factie.
- De vijandigheid van Loren (react) is niet gemeten.

AFGELEID: alle drie de helm-tokens zijn niet aan een factie gebonden (de klassenlijst staat los van factie), dus je ziet dezelfde 3 tokens voor Alliance en Horde. Wat open blijft: of Alliance-spelers Loren kunnen bereiken en de quest mogen aannemen. Dat moet in-game of via de quest-flags (`Quest` DB2: AllowableRaces) gecontroleerd worden.

## 5. Zijn er meer Tier 1-tokens?

Ja. Er zijn **18 tokens**: 3 versies (Warden, Sentinel, Harbinger) x 6 slots. Elke versie dekt 3 klassen. Alle ilvl 65, BoP, level 60. (GEMETEN: Wowhead item-tooltips 279024-279042, 14 dec 2026; 279027 is geen token, dat id is overgeslagen)

| Slot | Item-id's (Warden / Sentinel / Harbinger) | Waar valt het | Zekerheid |
|---|---|---|---|
| Chest | 279024 / 279025 / 279026 | The Wild King (Hyjal Summit). Tooltip toont bron voor Sentinel en Harbinger; Warden-chest toont geen bron | GEMETEN (Sentinel, Harbinger); Warden AFGELEID uit gidsen |
| Shoulders | 279028 / 279029 / 279030 | Kathris (Hyjal Summit), 46,67% / 51,11% / 62,22% | GEMETEN |
| Head | 279031 / 279032 / 279033 | Onyxia | GEMETEN |
| Gloves | 279034 / 279035 / 279036 | **Geen bron getoond** | NIET GEMETEN |
| Legs | 279037 / 279038 / 279039 | **Geen bron getoond** | NIET GEMETEN |
| Boots | 279040 / 279041 / 279042 | Tracker Stillwind (Hyjal Summit), 37,50% / 37,50% / 62,50% | GEMETEN |

- Bron "Dropped by: ..." komt uit de Wowhead Forever item-tooltip, 14 dec 2026. Welke raid de bazen "The Wild King", "Kathris" en "Tracker Stillwind" zitten: Hyjal Summit (GEMETEN via zoekresultaten van 5 fansites, o.a. wowforeverraid.com, 10 dec 2026; Wild King is de laatste baas, Kathris zit in de Undergrove, Stillwind in de sneeuw-vleugel). Dit zijn fansites, niet Blizzard. AFGELEID voor zover ze elkaar niet tegenspreken.
- De gidsen zeggen ook: er zijn kleine verschillen tussen fansites. Sommigen schrijven dat de Warden-chest later is toegevoegd.
- Hyjal Summit-bazen vallen buiten Onyxia: dus je moet voor een volledige set **meer dan een raid** doen. Een ontwikkelaarsregel die wowforeverraid.com doorgeeft zegt "go to all three" raids (NIET GEMETEN, niet bij Blizzard nagezien).
- **Gloves en Legs**: geen drop-bron gevonden. Een lege zoekactie bewijst niets. Mogelijk zijn dit andere bazen in Hyjal Summit of The Barrow Deeps.
- **The Barrow Deeps (map 3052)**: geen token gevonden. NIET GEMETEN. Ook geen bron die het uitsluit.
- **Dungeons**: geen token uit een dungeon gevonden. NIET GEMETEN.
- Alle tokens worden volgens de gidsen bij dezelfde Loren Ravenlock ingeleverd. (GEMETEN voor Onyxia-helm; voor de rest AFGELEID uit gidsen zoals Method / ConquestCapped / LepreStore)

### Geen token maar wel set (gemaakt)

Method en ConquestCapped: schouders, handen, benen en voeten zijn ook te **maken** (BoE, reputatie Guardians of Hyjal, Malleable Essence of Nature). Helm en borst bestaan alleen als token. (GEMETEN, twee gidsen; niet in-game nagemeten)

## 6. Dingen die ik niet heb kunnen bevestigen

1. De factie van de quest (zie 4).
2. uiMap 2482 voor Loren (komt uit MH's eigen data, niet apart gemeten).
3. Item-id's 285808 en 285868 (Eyes van Blackhand en Drakkisath).
4. Waar Gloves- en Legs-tokens vallen.
5. Of The Barrow Deeps een token heeft.
6. Welk quest-id bij welke token (alleen via Wowhead-tekst, niet in-game).
7. Quest-id's uit LepreStore (98979, 99025, 99042): **onjuist**. De Wowhead-tooltips geven "The Weight of the World", "Heart of Flesh, Heart of Stone" en "The Path of Frost". Dat zijn andere quests. Gebruik deze id's niet.

## 7. Bronnen (datum van lezen: 14 dec 2026)

- Wowhead Forever tooltips: `nether.wowhead.com/forever/tooltip/item|quest|npc/<id>` (npc 268044; quests 98969, 98970, 98974; items 279024-279042).
- wago.tools DB2 `ItemSet`, build 1.60.1.71346 (set-controle).
- Gidsen: LepreStore (12 dec), Timesaver.gg Onyxia (4 dec, bijgewerkt 10 dec), Method.gg, ConquestCapped, wowforeverraid.com (10 dec), bytetavern.com, blazingboost.com (loot table).
- MH-code (alleen gelezen): `Modules/ForeverRaidGuideData.lua` (Onyxia-loot 279031/32/33, map 2981 en 3052), `ForeverCitySpots.lua`, `ForeverClassQuests.lua` (uiMap 2482 = Mount Hyjal).
