# Demon Hunter consumables, ronde A (14 dec 2026, patch 12.1.7)

Regels 132-244 van `Modules/ConsumablesWowheadData.lua`, gelezen en vergeleken met Icy Veins (12.1.7) en een tweede bron.

## Samenvatting

- **Harde afwijkingen tegen Icy Veins 12.1.7: 2**, beide Devourer: feast en personalFood (IV noemt items die niet in ITEMNAMEN staan).
- Havoc: 0 afwijkingen tegen Icy Veins; 0 tegen Method 12.1.7 op flask/potion/olie/rune (food: zie hieronder).
- Vengeance: 0 tegen Icy Veins; 2 tegen de tweede bron (Method: healing potion; Wowhead: combat potion). Beide staan als alternate in onze lijst.
- Devourer: naast de 2 harde ook 3 afwijkingen tegen de tweede bronnen (Method: Liquid Luster als potion; Wowhead: feast Blooming Feast; Method: feast Harandar Celebration).
- Geen `manaPotion`-slot bij Demon Hunter (geen in ons bestand; GEMETEN, regels 132-244).

### Hoe ik de spec-index vaststelde
- GEMETEN: `Modules/PlayCards.lua` regel 403 kent als Demon Hunter-spec-id's 577 (Havoc), 581 (Vengeance) en 1480 (Devourer); `data/vault_stat_catalog.json` heeft alleen Havoc (577) en Vengeance (581), geen Devourer. De catalogus geeft dus geen index.
- AFGELEID: [1] = Havoc, [2] = Vengeance, [3] = Devourer. Reden: de volgorde Havoc, Vengeance, Devourer; plus de inhoud past: [1] flask Shattered Sun (Havoc = crit), [2] flask Blood Knights (Vengeance = haste), [3] flask Magisters + noot CONS_NOTE_06 "Intellect specs" (Devourer = Intellect). De spec-index in het spel zelf heb ik NIET gemeten (geen DB2/_probe gebruikt).
- Noot: `Locales/ConsumablesNotes.lua` regel 24 (CONS_NOTE_06): "Primary-stat feast is the safe group default for Intellect specs." (GEMETEN).

### Bronnen en datums (GEMETEN)
| Bron | Pagina | Datum / patch |
|---|---|---|
| Icy Veins Havoc | consumables | Last Updated 30 nov 2026, "Reviewed for Patch 12.1.7", kop "12.1.7" |
| Icy Veins Vengeance | consumables | idem 30 nov 2026, 12.1.7 |
| Icy Veins Devourer | consumables | idem 30 nov 2026, 12.1.7 |
| Method Havoc | stats-races-and-consumables | Patch 12.1.7, 10 dec 2026 (met nocache gelezen; een zoek-snippet toonde eerst een oude 12.1.5-versie van 16 okt, de directe fetch niet) |
| Method Vengeance | idem | Patch 12.1.7, 2 dec 2026 |
| Method Devourer | idem | Patch 12.1.7, 2 dec 2026 (alleen via zoek-snippet gelezen, niet de volledige pagina) |
| Wowhead Havoc | enchants-gems-pve-dps | bijgewerkt 13 okt 2026 (Season 2, VOOR 12.1.7) |
| Wowhead Vengeance | enchants-gems-pve-tank | bijgewerkt 24 nov 2026 (VOOR 12.1.7) |
| Wowhead Devourer | enchants-gems-pve-dps (13 okt) + "How to Play ... Season 2" (26 nov) | beide VOOR 12.1.7 |

## [1] Havoc

| slot | onze pick | Icy Veins 12.1.7 | tweede bron | oordeel |
|---|---|---|---|---|
| flask | Flask of the Shattered Sun (241326) | Shattered Sun; Magisters als je Mastery mist | Method: Magisters / Shattered Sun "ongeveer gelijk"; Wowhead: Shattered Sun | GELIJK |
| combatPotion | Potion of Recklessness (241288) | Recklessness (Draught of Rampant Abandon afgeraden) | Method + Wowhead: Recklessness | GELIJK |
| healingPotion | Concentrated Silvermoon Health Potion (271884, 271883) | Concentrated Silvermoon | Method + Wowhead: Concentrated Silvermoon | GELIJK |
| manaPotion | n.v.t. | n.v.t. | n.v.t. | n.v.t. |
| weaponOil | Thalassian Phoenix Oil (243734) | Thalassian Phoenix Oil | Method (2x) + Wowhead: Phoenix Oil | GELIJK |
| augmentRune | Void-Touched Augment Rune (259085) | Void-Touched | Method + Wowhead: Void-Touched | GELIJK |
| feast | Hearty Silvermoon Parade (266985) | "Silvermoon Parade of andere primary-stat feast" | Method: Harandar Celebration; Wowhead: Hearty Harandar Celebration (266996, staat in onze alternates) | GELIJK met IV; tweede bronnen kiezen Harandar (alternate bij ons). Geen harde afwijking. |
| personalFood | Hearty Royal Roast (242747) | Royal Roast | Method + Wowhead: Royal Roast / Hearty Royal Roast | GELIJK |

Opmerking (AFGELEID): IV noemt "Silvermoon Parade" zonder "Hearty"; ons id 266985 is de Hearty-variant (naam gemeten in ITEMNAMEN). Dat de Hearty-versie dezelfde plek vervult is een aanname.

## [2] Vengeance

| slot | onze pick | Icy Veins 12.1.7 | tweede bron | oordeel |
|---|---|---|---|---|
| flask | Flask of the Blood Knights (241324) | Blood Knights (Shattered Sun / Thalassian Resistance bij veel Haste) | Method + Wowhead: Blood Knights | GELIJK |
| combatPotion | Potion of Recklessness (241288) | Recklessness | Method: Recklessness; **Wowhead (24 nov): Light's Potential** ("nearly always"; Recklessness "niche") | GELIJK met IV en Method; AFWIJKING t.o.v. Wowhead. Light's Potential (241308, 241309) staat in onze alternates. |
| healingPotion | Concentrated Silvermoon (271884, 271883) | Concentrated Silvermoon | Wowhead: Concentrated; **Method (2 dec): "Silvermoon Health Potion"** (niet-concentrated; 241304/241305 staan in onze alternates) | GELIJK met IV en Wowhead; AFWIJKING t.o.v. Method (mogelijk verouderde regel bij Method, AFGELEID) |
| manaPotion | n.v.t. | n.v.t. | n.v.t. | n.v.t. |
| weaponOil | Thalassian Phoenix Oil (243734) | Phoenix Oil wint van andere oliën en Refulgent Whetstone | Method + Wowhead: Phoenix Oil (Wowhead noemt Smuggler's Enchanted Edge / Refulgent Weightstone/Whetstone als dmg-only alternatief; die staan niet in ITEMNAMEN) | GELIJK |
| augmentRune | Void-Touched (259085) | IV Vengeance-pagina noemt geen augment rune | Wowhead: Void-Touched; Method Vengeance noemt geen rune | GELIJK met Wowhead; IV niet vermeld (geen tegenspraak) |
| feast | Hearty Silvermoon Parade (266985) | Silvermoon Parade (Main Stat Feast) | Wowhead: Agility-feast Harandar Celebration / Silvermoon Parade; Method noemt alleen "Food: Royal Roast" | GELIJK |
| personalFood | Hearty Royal Roast (242747) | Royal Roast | Method: Royal Roast; Wowhead noemt voor secundair Champion's Bento / Flora Frenzy / Venom-Spiced Cutlets (niet in ITEMNAMEN) | GELIJK met IV en Method |

## [3] Devourer

| slot | onze pick | Icy Veins 12.1.7 | tweede bron | oordeel |
|---|---|---|---|---|
| flask | Flask of the Magisters (241322) | Magisters (Blood Knights bij zeer lage Haste) | Method: Magisters; Wowhead: Magisters of Shattered Sun | GELIJK |
| combatPotion | Potion of Recklessness (241288) | Recklessness (Light's Potential genoemd bij het tincture-cooldownpunt) | Wowhead: Recklessness; **Method: "Recklessness of Liquid Luster"** | GELIJK met IV en Wowhead; AFWIJKING t.o.v. Method: Liquid Luster (271886/271887, naam in ITEMNAMEN) staat NIET in onze Devourer-alternates (wel bij andere classes, bv. regel 292/530/567) |
| healingPotion | Concentrated Silvermoon (271884, 271883) | Concentrated Silvermoon | Method + Wowhead: Concentrated | GELIJK |
| manaPotion | n.v.t. | n.v.t. | n.v.t. | n.v.t. |
| weaponOil | Thalassian Phoenix Oil (243734) | Phoenix Oil | Method (2x) + Wowhead: Phoenix Oil | GELIJK |
| augmentRune | Void-Touched (259085) | Void-Touched | Method + Wowhead: Void-Touched | GELIJK |
| feast | Silvermoon Parade (255845) | **Feast of Knowledge** (secundaire-stat feast; niet in ITEMNAMEN, geen id bekend) | Wowhead (26 nov): Blooming Feast (242273; in ITEMNAMEN, staat in onze Vengeance-alternates maar NIET in de Devourer-lijst); Wowhead (13 okt): Feast of Knowledge; Method: Harandar Celebration (Hearty 266996 staat in onze alternates) | **AFWIJKING** (IV + Wowhead: secundaire-stat feast; wij: primary-stat feast). Wij tonen CONS_NOTE_06 "primary-stat feast is the safe default for Intellect specs". |
| personalFood | Hearty Royal Roast (242747) | **Champion's Bento** (niet in ITEMNAMEN, geen id bekend) | Wowhead: Champion's Bento; Method: Royal Roast | **AFWIJKING** t.o.v. IV en Wowhead; GELIJK met Method |

Opmerkingen Devourer:
- IV Devourer zegt letterlijk "In Season Two, secondary stats from food have started to outweigh the value of Intellect. As such, seek to eat Feast of Knowledge ... or Champion's Bento" (GEMETEN, IV 30 nov 2026). Wowhead zegt hetzelfde (13 okt/26 nov). Method (2 dec) wijkt af en noemt Agility-achtige keuzes (Harandar Celebration, Royal Roast); AFGELEID: Method-regel lijkt van Havoc overgenomen, niet bewezen.
- "Feast of Knowledge" en "Champion's Bento": geen item-id gemeten, niet in ITEMNAMEN. Er is dus nog geen id om te zetten; eerst id's meten (DB2 ItemSparse op naam) voordat er iets wordt aangepast.
- Onze Devourer-feast (255845) is de niet-Hearty Parade, terwijl Havoc en Vengeance de Hearty-variant (266985) als best hebben (AFGELEID: waarschijnlijk toeval of bewuste keuze, niet nagegaan).
- IV Devourer-tekst zegt nog "only one real choice for flask in 12.1.5" (oude zin), terwijl de pagina als 12.1.7 is gemarkeerd.

## URL's (alle GEMETEN, gelezen 14 dec 2026)
- https://www.icy-veins.com/wow/havoc-demon-hunter-pve-dps-gems-enchants-consumables?nocache=20261214b
- https://www.icy-veins.com/wow/vengeance-demon-hunter-pve-tank-gems-enchants-consumables?nocache=20261214b
- https://www.icy-veins.com/wow/devourer-demon-hunter-pve-dps-gems-enchants-consumables?nocache=20261214b
- https://www.method.gg/guides/havoc-demon-hunter/stats-races-and-consumables (volledig gelezen)
- https://www.method.gg/guides/vengeance-demon-hunter/stats-races-and-consumables (volledig gelezen)
- https://www.method.gg/guides/devourer-demon-hunter/stats-races-and-consumables (alleen zoek-snippet; consumables-regels compleet in snippet, rest van de pagina niet gelezen)
- https://www.wowhead.com/guide/classes/demon-hunter/havoc/enchants-gems-pve-dps (zoek-snippet, 13 okt)
- https://www.wowhead.com/guide/classes/demon-hunter/vengeance/enchants-gems-pve-tank (zoek-snippet, 24 nov)
- https://www.wowhead.com/guide/classes/demon-hunter/devourer/enchants-gems-pve-dps (zoek-snippet, 13 okt)
- https://www.wowhead.com/guide/classes/demon-hunter/devourer/midnight-season-2 (zoek-snippet, 26 nov)
- Niet gelezen: Wowhead's eigen changelogs; Wowhead is geen 12.1.7-bron (alle datums voor december).
