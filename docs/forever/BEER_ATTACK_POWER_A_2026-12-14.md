# Beer en Attack Power in Forever (ronde A, 14 dec 2026)

Alles hieronder komt uit de Forever-build 1.60.1.71346 (wago.tools-tabellen via `gamedata.py`, in cache), tenzij anders vermeld.
Per bewering: GEMETEN (gezien in een bron), AFGELEID (bedacht), NIET GEMETEN.

## 1. Bestaan er items met Attack Power als stat?

GEMETEN (ItemSparse, build 1.60.1.71346):
- Controle dat het filter werkt: `StatModifier_bonusStat_0=7` (Stamina) geeft 1928 items.
- Stat 38 (attack power) staat op **285 items**. Stat 39 (ranged attack power) staat op **20 items**.
- Stat 40 komt op **0 items** voor. Het filter met 38 en 39 raakt in dezelfde tabel wel (zie boven). Dus: in Forever zijn er geen items met een "feral attack power"-stat 40 in ItemSparse.
- Per kolom (alleen 38, 39, 40 samen): kolom 0 = 52, kolom 1 = 105, kolom 2 = 91, kolom 3 = 37, kolom 4 = 16, kolom 5 = 2. Kolommen 6 t/m 9 niet apart geteld. Optelling 303 tegenover 305 uit de tweede telling (verschil niet uitgezocht, wellicht kolom 6-9 of een regelzoekfout). Noem het dus "ongeveer 305".
- Ik heb ook gezocht in de ruwe CSV (`ItemSparse.enUS.csv`) met een regel die de 10 stat-kolommen vastpakt. Die gaf voor kolom 0 ook 52, dus de telling klopt met het gamedata-filter.

Vijf voorbeelden (naam, id, itemlevel, andere stats). Getallen komen uit de Wowhead-tooltip voor Forever (nether.wowhead.com, 14 dec 2026). De ruwe waarde `StatPercentEditor` is NIET de AP zelf (de schaal verschilt per item), gebruik dus de tooltip:
- Heavy Earthen Gloves, 7359, ilvl 29: Equip: +16 Attack Power, 57 armor. Geen andere stat.
- Freebooter's Armband, 270100, ilvl 47: +10 Stamina, 55 armor, Equip: +6 Attack Power. (Stat 38 + stat 7.)
- Tracker's Signet of Ferocity, 275972, ilvl 68: +11 Stamina, Equip: +24 Attack Power, Equip: hit +1,0%. (Stat 38, 7, 31.)
- Thorium Cestus, 250614, ilvl 55: stats in ItemSparse = 38 (AP) + 7 (Stamina). De Wowhead-tooltip toont alleen +9 Stamina en GEEN AP-regel. Reden niet bekend (NIET GEMETEN; mogelijk laat Wowhead de regel weg).
- Drake Fang Talisman, 19406, ilvl 75, vereist level 60: stats 38 + 31 (hit) + 13 (dodge). Waarden niet via tooltip opgehaald.
- Er staan ook testitems tussen (bv. "Test Attack Power Chest" 13711, "TEST GUN ..."). Tel die mee in de 285/20.

Typische vorm: veel "Equip: +N Attack Power" op ringen, bracers, handschoenen, wapens. GEMETEN: de AP-stat zit ook op items met Stamina (7) en andere stats in dezelfde regel.

Equip-spells apart: GEMETEN, maar NIET geteld.
- Spell 24694 heeft de tekst "+$s1 Attack Power in Cat, Bear, and Dire Bear forms only." SpellEffect: aura 99, Effect 6. ItemEffect-rij 102490 (TriggerType 1 = bij equip) koppelt aan 24694. ItemXItemEffect geeft maar 1 item: 20370 ("Test Staff 90 epic", +37 Str, +16 Agi in tooltip, de feral-AP-regel stond niet in de Wowhead-tooltip). Dus feral-AP als Equip-spell bestaat, maar op 1 testitem.
- Er zijn tientallen andere spells met "+$s1 Attack Power" (ook "against Undead/Demons/Beasts"); die zijn deels voor enchants. Een volledige koppeling item naar spell (ItemXItemEffect) heb ik niet gedaan. Het aantal Equip-spell-items is dus NIET GEMETEN. AFGELEID: de meeste AP-items zijn gewone stat-38-items, want 285 stat-items zijn gemeten.

## 2. Welke sleutel geeft GetItemStats?

GEMETEN (GlobalStrings-tabel Forever, build 1.60.1.71346): deze strings bestaan:
- `ITEM_MOD_ATTACK_POWER_SHORT` = "Attack Power" (id 23732)
- `ITEM_MOD_RANGED_ATTACK_POWER_SHORT` = "Ranged Attack Power" (id 19874)
- `ITEM_MOD_FERAL_ATTACK_POWER_SHORT` = "Attack Power In Forms" (id 19882)
- `ITEM_MOD_MELEE_ATTACK_POWER_SHORT` = "Melee Attack Power" (id 19891) bestaat ook.
- `ITEM_MOD_ATTACK_POWER_VS_*_SHORT` (Humanoid, Elemental, Demon, Undead, Dragonkin, Giant, Beast, Mechanical) bestaan ook.
- `TOOLTIP_ITEM_STAT_ATTACK_POWER_INCREASE` = "Equip: +%1$d Attack Power." (de tooltipregel).

GEMETEN: de Pawn-addon (op deze pc, `Pawn\UIStrings.lua` regels 55-57) koppelt `ITEM_MOD_ATTACK_POWER_SHORT`, `ITEM_MOD_RANGED_ATTACK_POWER_SHORT` en `ITEM_MOD_FERAL_ATTACK_POWER_SHORT` aan stats voor `PawnStatForever`. Dat is een aanwijzing, geen bewijs wat GetItemStats teruggeeft.

AFGELEID: stat 38 komt als `ITEM_MOD_ATTACK_POWER_SHORT` uit `C_Item.GetItemStats`, stat 39 als `ITEM_MOD_RANGED_ATTACK_POWER_SHORT` (zo werkt het in retail en Classic). Stat 40 (feral) bestaat op geen enkel item, dus `ITEM_MOD_FERAL_ATTACK_POWER_SHORT` zal in Forever zelden of nooit voorkomen.

NIET GEMETEN: of `GetItemStats` een Equip-spell als AP meegeeft. Dat kan alleen in het spel. Mijn verwachting (AFGELEID): nee, alleen stat-regels.

Gevolg voor de code (AFGELEID): `ForeverQuestHint.lua` mist ongeveer 285 items. Dat zijn echte, gewone items (ringen, bracers, wapens), niet alleen testitems. Een groene "+X Attack Power"-regel hoort er dus in te komen via `ITEM_MOD_ATTACK_POWER_SHORT`.

## 3. Wat is 1 Attack Power waard voor een beer?

GEMETEN, Method.gg "Feral Tank Druid, BiS gear and stats" (WoW Forever, patch 1.60.1, "Last Updated 11th Dec, 2026"), EP-gewichten:
- Strength 0,49
- Agility 0,56
- Stamina 0,87
- Attack Power 0,22
- Armor 0,21
- Hit +1% 6,82, Crit +1% 5,24, Haste +1% 4,41, Expertise +1% 20,2, Weapon DPS 3,16, Defense Rating 1,58, Dodge +1% 1,78, Health 0,05.
- Spirit heeft geen gewicht.

AFGELEID uit dat: 0,22 / 0,49 = 0,45. Dus 1 AP is ongeveer 0,45 van 1 Strength. "1 AP is half een Strength" klopt dus ongeveer (0,45 tegen 0,50).

GEMETEN, Icy Veins "Forever Feral Druid Stat Priority" (Meyra, laatst bijgewerkt 4 nov 2026): "Each point in Strength converts to 2 Attack Power." Dus 1 AP = 0,5 Strength als je alleen kijkt naar AP. Icy Veins geeft geen getallen voor een beer. Hun tekst: voor threat telt "Critical Strike chance and raw Attack Power ... about as much as Agility and Strength" (dat is een losse uitspraak, geen gewicht). Tank-mitigatievolgorde bij Icy Veins: Armor, Defense (tot 440), Stamina, Agility, Dodge.

Dit past bij onze gewichten in `ForeverMainStats.lua`: Strength 0,45 komt dicht bij Method (0,49), en AP 0,22 bij Method is ongeveer 0,45 x Strength. Voorstel (AFGELEID): AP-gewicht = 0,5 x Strength-gewicht = ongeveer 0,22 (met Strength 0,45); Method geeft ook 0,22.
Let op: de Method-getallen komen uit één bron. Een tweede onafhankelijke bron met cijfers voor een beer in Forever heb ik niet gevonden (Wowhead Classic-gids noemt een "cat DPS"-waarde, niet voor beer, en is geen Forever). Icy Veins Classic (niet Forever) zet Strength achteraan bij tank.

## 4. Spirit voor de beer

GEMETEN, Method.gg (11 dec 2026): Spirit geeft "some minor Mana and Health regeneration out of combat" en "This is not important for Bears." Spirit heeft geen EP-gewicht in de tabel.
GEMETEN, Icy Veins Forever (4 nov 2026): Spirit staat niet in de beer-lijst (Armor, Defense, Stamina, Agility, Dodge) en niet in de stat-tabel.
Conclusie: Spirit weegt voor de beer 0 (of zeer weinig). Het is correct dat de code Spirit niet meetelt (AFGELEID uit twee bronnen).

## Bronnen
- Wago.tools DB2, Forever build 1.60.1.71346: ItemSparse, GlobalStrings, Spell, SpellEffect, ItemEffect, ItemXItemEffect (via `tools/gamedata.py`).
- Wowhead tooltip JSON Forever, 14 dec 2026 (nether.wowhead.com/forever/tooltip).
- Method.gg: https://www.method.gg/wow-forever/class-guides/feral-tank-druid/bis-gear-and-stats
- Icy Veins: https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority
- Pawn addon, `Pawn\UIStrings.lua` regels 55-57 (lokaal).
