# Forever: de sleutel van Dalaran, Lunar Festival en Love is in the Air (25 dec 2026)

✅ Later op 25 dec (klus 6): deel A is GEBOUWD, zie `docs/NEXT_SESSION.md`. De feesten (B, C, D) niet.

Klus 5 van Sparring 25-12: alleen uitzoeken. Twee rondes (A en B, los van elkaar), client 1.60.1.71619. Niets uit Zygor.
GEMETEN = gezien in de genoemde bron. AFGELEID = beredeneerd.

## Kort

| Onderwerp | Klopt het? | Bouwklus (AFGELEID) | Advies |
|---|---|---|---|
| Sleutel van City of Dalaran | Ja, hij bestaat | klein | ja |
| Lunar Festival, 2 tot 16 feb 2027 | datum uit de client, inhoud nog niet bevestigd | middel; groot met alle Elders | ja, zonder de Elder-route |
| Love is in the Air, 11 tot 16 feb 2027 | datum uit de client, inhoud nog niet bevestigd | klein tot middel | ja, klein beginnen |

## A. Dalaran Sewer Key
- **Bestaat** (GEMETEN, ItemSparse): item 277507, uniek, gebonden aan je personage, geen level- of class-eis. Staat niet in Classic Era.
- **Waarvoor:** het hek van het riool, de ingang van City of Dalaran. Blizzard (20 okt): na de quests "your group will enter through the sewers".
- **Eén speler met de sleutel per groep is genoeg**: Wowhead (26 nov), warcraft.wiki.gg en spelers op het forum. Blizzard zegt dit nergens zelf.
- **Zo krijg je hem** (GEMETEN in de quest-tooltips: de sleutel hoort bij Heart of Disruption; dat je hem bij het aannemen krijgt, zeggen gidsen):
  - Alliance: An Alarming Request (92432, Southshore) → **Heart of Disruption (92458)** → Friend of the Kirin Tor (92459).
  - Horde: Prison Break In (544) en Key to the City (93680, Tarren Mill) → Dalaran Patrols (545) → Blood in the Streets (92434) →
    **Heart of Disruption (96984)** → Shrewd Negotiations (97287).
- De "Grimy Key" (279469) is een ander ding: een questvoorwerp van Key to the City.

**Onzeker**
- Of de Alliance de sleutel nodig heeft. foreverdb, Icy Veins (18 okt) en een bètavideo zeggen van niet (ingang in de stad zelf); Fextralife en zockify
  zeggen van wel. Onze eigen notitie (`DUNGEONGIDS_DATA2A_2026-11-18.md`) noemt alleen de Horde.
- Wat de tweede dichte deur binnen opent, en of je een verloren sleutel terug kunt krijgen.
- Vanaf welk level de quests te krijgen zijn: de bronnen zeggen 24 of 30.

**Wat MH had vóór klus 6** (GEMETEN in de code)
- De quests staan in `Modules/ForeverDungeonQuestsData.lua`, maar **bij de Horde ontbreekt 96984**, net de quest met de sleutel.
- Nergens staat dat je een sleutel nodig hebt.

**Bouwklus: klein.** Eén regel bij City of Dalaran (wat, welke quest, één per groep) en quest 96984 erbij. Dat bestand is gemaakt door
`tools/build_dungeon_quests.py`: aanpassen in het script, niet met de hand. De plek waar de Horde 96984 aanneemt is nog niet gemeten.

## B. De twee feesten: wanneer
Uit de tabel Holidays van de Forever-client. Controle in dezelfde run: Winter Veil komt uit op 15 dec tot 2 jan, precies zoals Blizzard aankondigde.
- **Lunar Festival** (327): 2 feb 2027 10:00 tot 16 feb 2027 10:00.
- **Love is in the Air** (335): 11 feb 06:00 tot 16 feb 06:00, elk jaar. Dit is de oude versie van vijf dagen.
- Ze vallen dus samen van 11 tot 16 feb. Tijdzone: waarschijnlijk realmtijd (één bron).
- **Blizzard heeft beide feesten nog niet aangekondigd voor Forever** (niets gevonden; het bericht over Winter Veil vonden we met dezelfde zoekactie wel).
- Retail heeft andere data. Niet door elkaar halen.

## C. Wat is er te doen
**Bevestigd in het spel: niets.** Forever bestaat sinds november, dus beide feesten zijn er nog niet geweest.

**Zit in de Forever-client** (GEMETEN; bewijst dat het bestaat, niet dat het straks aanstaat)
- Lunar Festival: de quests The Lunar Festival (8870), Lunar Fireworks (8867), Valadar Starsong (8883), ruilquests voor kaars, dumplings, jurken en
  pakken, Elune's Blessing (8868). Munt: Coin of Ancestry (21100). **Nieuw, niet in Classic Era:** Frostleaf the Elder (98983) en Mossheart the Elder
  (98977). Waar die twee staan is onbekend.
- Love is in the Air: 20 quests, waaronder A Bubbling Cauldron (9029) en Gift Giving (8981 Horde, 8993 Alliance). Voorwerpen: Love Token (21815),
  Cologne Bottle (21833), Handful of Rose Petals (22218).

**Alleen uit Classic bekend, voor Forever ONZEKER**
- Lunar Festival: 50 Elders met elk 1 munt, inwisselen in Moonglade, prijzen van 1 en 5 munten, Omen.
- Love is in the Air: cadeautjes van wachters en burgers, de wedstrijd tussen de steden, de buffs, het huisdier Peddlefeet, de Truesilver Shafted Arrow.
- Winter Veil kreeg in Forever eigen quests en levels. Veranderingen zijn hier dus ook te verwachten (AFGELEID).

## D. Wat MH nu laat zien, en hoe groot de klus is
- **Nu** (GEMETEN in `ForeverWeek.lua`): op de dag zelf de naam, de einddatum en de eerste zin van Blizzards uitleg, als het feest in de kalender van
  het spel staat. Vooraf niets. Geen quests, NPC's of pijl.
- **Lunar Festival: middel** voor start, Moonglade, de ruilwinkel en vuurwerk. **Groot** met een route langs alle Elders: ruim 50 plekken, 7 in dungeons,
  2 onbekend.
- **Love is in the Air: klein tot middel.** Eén questreeks per kant, bijna alles in de hoofdsteden. Klein zonder de wedstrijd tussen de steden.
- `ForeverWinterVeil.lua` is een goed voorbeeld (482 regels), maar zit vast aan Winter Veil. Eerst het gedeelde deel losmaken scheelt werk voor allebei.
- Namen van NPC's en voorwerpen moeten per taal gemeten worden.

**Advies:** eind januari beginnen en vlak voor 2 februari opnieuw kijken wat Blizzard zegt. Tot dan: "verwachte data, uit de spelbestanden".

## Bronnen
wago DB2 71619 (ItemSparse, Lock, Holidays, QuestV2) met Era 1.15.9.71313 ernaast; Wowhead Forever-tooltips; Blizzard-nieuws 24301455 (20 okt), 24315281 (hotfixes),
24315750 (Winter Veil, 15 dec); warcraft.wiki.gg; Wowhead Dalaran-gids 26 nov; Icy Veins 18 okt; foreverdb 24 dec; wowforeverguides 29 nov;
wowhandbook 16 dec; zockify 16 dec; wowforever.be 20 nov. Niet bruikbaar: de Wowhead-pagina "forever/guide/holidays/love-is-in-the-air" (dat is de MoP-gids).
