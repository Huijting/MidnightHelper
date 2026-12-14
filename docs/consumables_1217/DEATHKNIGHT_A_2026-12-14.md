# DEATHKNIGHT, ronde A, 14 dec 2026 (12.1.7)

## Samenvatting

- **1 afwijking** (Unholy, flask). Alle andere slots GELIJK met Icy Veins 12.1.7.
- Geen slot "NIET GELEZEN" bij Icy Veins: alle drie de IV-pagina's zijn helemaal gelezen (GEMETEN, "Last Updated: Nov 30, 2026", titel "12.1.7", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7").
- Tweede bron is niet overal even vers (zie "Bronnen"): Method Blood en Frost zijn 12.1.7; Method Unholy-consumables-pagina is nog 12.1.5 (13 okt); Wowhead-pagina's zijn van 13 okt 2026 (pre-12.1.7) of niet leesbaar.
- Geen manaPotion-slot voor DK in ons bestand (GEMETEN, regels 18-131: geen `manaPotion` bij DEATHKNIGHT). Niet van toepassing.
- Geen id's verzonnen. Namen komen uit `ITEMNAMEN.md`. "Champion's Bento" (IV Blood) staat niet in ITEMNAMEN.md; id onbekend, niet gezocht.

### De afwijking

| Spec | Slot | Onze pick | Icy Veins 12.1.7 | Oordeel |
|---|---|---|---|---|
| Unholy | flask | Flask of the Magisters (241322) | "Use Flask of the Shattered Sun as your go-to choice"; Shattered Sun of Magisters "in all content", Magisters beter bij veel Crit en weinig Mastery | AFWIJKING (bekend sinds 12 okt; Shattered Sun 241326 staat in onze `alternates`) |

Wegen: Method Unholy (13 okt, 12.1.5) kiest Magisters = steunt ons (GEMETEN). Noxxic Unholy (9 dec 2026, 12.1.7) zet Shattered Sun bovenaan (+3,46% DPS) en Magisters derde (+2,41%), na Blood Knights (+2,65%) (GEMETEN, URL onderaan). Icy Veins zelf noemt beide als "go-to", dus de keuze hangt af van Crit/Mastery van de speler.

## Blood (spec 1, tank)

| Slot | Onze pick (naam) | Icy Veins 12.1.7 | Tweede bron | Oordeel |
|---|---|---|---|---|
| flask | Flask of the Blood Knights (241324) | San'layn: Shattered Sun of Blood Knights. Deathbringer: Shattered Sun of Thalassian Resistance | Method 12.1.7 (7 dec): Deathbringer Shattered Sun, San'layn Blood Knights. Wowhead (13 okt): Blood Knights / Shattered Sun | GELIJK (voor San'layn). Voor Deathbringer is onze pick niet de eerste keuze; Shattered Sun en Thalassian Resistance staan in `alternates` |
| combatPotion | Potion of Recklessness (241288) | Potion of Recklessness; Light's Potential iets slechter | Method: Recklessness / Light's Potential. Wowhead: Recklessness | GELIJK (Light's Potential staat in alternates). IV zegt "geen Draught of Rampant Abandon" (silence); die staat bij Blood NIET in onze alternates, goed |
| healingPotion | Concentrated Silvermoon Health Potion (271884, 271883) | Concentrated Silvermoon Health Potion | Method: "Concentrated Healing Potion" (naam wijkt af, bedoeld item AFGELEID gelijk). Wowhead: Concentrated Silvermoon Health Potion | GELIJK |
| weaponOil | Thalassian Phoenix Oil (243734) | Thalassian Phoenix Oil | Method en Wowhead: zelfde | GELIJK |
| augmentRune | Void-Touched Augment Rune (259085) | Void-Touched Augment Rune (stopgap: Ethereal Augment Rune) | Method en Wowhead: zelfde | GELIJK |
| feast | Hearty Blooming Feast (242745) | Harandar Celebration (primair) of Blooming Feast (secundair), "either option is fine" | Method: Harandar Celebration. Wowhead (13 okt): Blooming Feast, Harandar Celebration als primair | GELIJK. Let op: IV noemt de basisnamen; wij hebben de Hearty-variant als best en Blooming Feast (242273) en Hearty Harandar Celebration (266996) als alternates. Gewone Harandar Celebration (255846) staat niet in onze lijst (AFGELEID: dat is bewust) |
| personalFood | Hearty Royal Roast (242747) | Royal Roast (primair) of Champion's Bento (secundair) | Method: Royal Roast. Wowhead: alleen feast genoemd | GELIJK. Opmerking: onze feast is secundair (Blooming) maar personalFood primair (Royal Roast); Champion's Bento (secundair equivalent, IV) zit niet in onze data |

## Frost (spec 2)

| Slot | Onze pick (naam) | Icy Veins 12.1.7 | Tweede bron | Oordeel |
|---|---|---|---|---|
| flask | Flask of the Shattered Sun (241326) | "generally Flask of the Shattered Sun in all content"; bij Crit 1600+ eventueel Magisters of Blood Knights | Method 12.1.7 (2 dec): Flask of the Magisters. Wowhead (13 okt): Shattered Sun | GELIJK met IV. Method wijkt af (Magisters); Magisters 241322 en Blood Knights 241324 staan in onze alternates |
| combatPotion | Potion of Recklessness (241288) | Potion of Recklessness | Method en Wowhead: zelfde (Wowhead noemt Light's Potential als optie) | GELIJK |
| healingPotion | Concentrated Silvermoon Health Potion (271884, 271883) | Concentrated Silvermoon Health Potion | Method: zelfde. Wowhead (13 okt): "Silvermoon Health Potion" (zonder Concentrated; staat in onze alternates als 241304/241305) | GELIJK |
| weaponOil | Thalassian Phoenix Oil (243734) | Thalassian Phoenix Oil | Method en Wowhead: zelfde | GELIJK |
| augmentRune | Void-Touched Augment Rune (259085) | Void-Touched Augment Rune | Method en Wowhead: zelfde | GELIJK |
| feast | Hearty Silvermoon Parade (266985) | Harandar Celebration of Silvermoon Parade (primaire stat) | Method: Harandar Celebration. Wowhead (13 okt): Hearty Silvermoon Parade / Hearty Quel'dorei Medley | GELIJK (Silvermoon Parade 255845 en Hearty Harandar Celebration 266996 staan in alternates) |
| personalFood | Hearty Royal Roast (242747) | Impossibly Royal Roast of Royal Roast | Method: Royal Roast. Wowhead: Royal Roast | GELIJK (Royal Roast 242275 en Impossibly Royal Roast 255847/268679 staan in alternates) |

## Unholy (spec 3)

| Slot | Onze pick (naam) | Icy Veins 12.1.7 | Tweede bron | Oordeel |
|---|---|---|---|---|
| flask | Flask of the Magisters (241322) | Flask of the Shattered Sun als go-to; Shattered Sun of Magisters afhankelijk van stats | Method (13 okt, 12.1.5, NIET 12.1.7): Magisters. Wowhead: NIET GELEZEN. Noxxic (9 dec, 12.1.7): Shattered Sun hoogst | **AFWIJKING** (bekend, zie boven; Shattered Sun staat in alternates) |
| combatPotion | Potion of Recklessness (241288) | Potion of Recklessness | Method: zelfde. Noxxic: Recklessness +3,30% bovenaan | GELIJK |
| healingPotion | Concentrated Silvermoon Health Potion (271884, 271883) | Concentrated Silvermoon Health Potion | Method: zelfde | GELIJK |
| weaponOil | Thalassian Phoenix Oil (243734) | Thalassian Phoenix Oil (met Rune of the Apocalypse) | Method: zelfde. Noxxic: Thalassian Phoenix Oil | GELIJK |
| augmentRune | Void-Touched Augment Rune (259085) | Void-Touched Augment Rune | Method: zelfde. Noxxic: zelfde | GELIJK |
| feast | Hearty Silvermoon Parade (266985) | Harandar Celebration of Silvermoon Parade (primaire stat) | Method: Harandar Celebration. Noxxic: Quel'dorei Medley / Blooming Feast hoogst (secundair, +1,34%), Harandar/Silvermoon Parade +1,26% | GELIJK met IV en Method. Noxxic wijkt af (secundaire feast marginaal hoger); IV zegt expliciet primaire stat is best voor Unholy |
| personalFood | Hearty Royal Roast (242747) | Impossibly Royal Roast of Royal Roast | Method: Royal Roast. Noxxic: Hearty Royal Roast +1,26% | GELIJK |

## Bronnen (URL's, GEMETEN op 14 dec 2026)

Icy Veins, volledig gelezen, titel "12.1.7", Last Updated Nov 30, 2026:
- Blood: https://www.icy-veins.com/wow/blood-death-knight-pve-tank-gems-enchants-consumables?nocache=20261214b
- Frost: https://www.icy-veins.com/wow/frost-death-knight-pve-dps-gems-enchants-consumables?nocache=20261214b
- Unholy: https://www.icy-veins.com/wow/unholy-death-knight-pve-dps-gems-enchants-consumables?nocache=20261214b

(De URL's zijn de `icyVeinsUrl` uit `data/vault_stat_catalog.json` met `-stat-priority` vervangen door `-gems-enchants-consumables`; de pagina's laadden direct, dus de URL-vorm klopt.)

Method.gg:
- Blood, 12.1.7, 7 dec 2026 (volledige consumables-sectie gelezen via zoekresultaat): https://www.method.gg/guides/blood-death-knight/stats-races-and-consumables
- Frost, 12.1.7, 2 dec 2026 (gelezen via zoekresultaat): https://www.method.gg/guides/frost-death-knight/stats-races-and-consumables
- Unholy, volledig gelezen maar titel "12.1.5", 13 okt 2026 (dus ouder dan 12.1.7): https://www.method.gg/guides/unholy-death-knight/stats-races-and-consumables . De hoofdpagina https://www.method.gg/guides/unholy-death-knight is wel 12.1.7 (2 dec), maar de consumables-sectie daarvan is niet gelezen.

Wowhead (alle drie "Updated 2026/10/13" of zonder datum, dus VOOR 12.1.7; alleen via zoekresultaat-uittreksels, niet via een volledige pagina):
- Blood: https://www.wowhead.com/guide/classes/death-knight/blood/enchants-gems-pve-tank
- Frost: https://www.wowhead.com/guide/classes/death-knight/frost/enchants-gems-pve-dps
- Unholy: https://www.wowhead.com/guide/classes/death-knight/unholy/enchants-gems-pve-dps : **NIET GELEZEN** (alleen de titel kwam terug, twee pogingen)

Extra (niet gevraagd): Noxxic Unholy consumables, 9 dec 2026, 12.1.7, sim-gewichten: https://www.noxxic.com/wow/guide/unholy-death-knight/consumables-food-flasks-potions-oils-stones (uittreksel uit zoekresultaat, niet de hele pagina).

## Beperkingen

- AFGELEID: dat de Method-Unholy consumables-sectie in 12.1.7 nog Magisters zegt. De cache-versie is van 13 okt; de hoofdpagina is later bijgewerkt (2 dec). Niet gemeten.
- Item-id's van Wowhead/Method-tekst zijn niet gecontroleerd; vergelijking gaat op naam, tegen `ITEMNAMEN.md`.
- Hearty- versus basisvariant van feasts en roasts: de gidsen noemen alleen de basisnaam (of bij Wowhead Frost de Hearty-naam). Ik heb niet gemeten wat het verschil tussen Hearty en basis is; geen oordeel daarover.
- De `noteKey`-teksten (CONS_NOTE_xx) zijn niet vergeleken met de gidsen; alleen de keuzes.
