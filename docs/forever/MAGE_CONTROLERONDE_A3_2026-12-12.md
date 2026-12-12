# Mage-controleronde Forever, ronde A, stuk 3 (wapen-advies, richting, stats, volgend talent)

Datum: 12 dec 2026. Alleen gelezen en gemeten. Niets in de code veranderd.

**Bronnen**
- Forever DB2 via de voordeur (`tools/gamedata.py`, wago.tools), build **1.60.1.71346**, enUS:
  TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, TraitEdge, TraitDefinitionEffectPoints,
  CurvePoint, SpellName, ItemSparse, SpellEffect, SkillLineAbility.
- Forever tooltips (nether.wowhead.com/forever/tooltip, opgehaald 12 dec 2026) voor spell 6057 en items 274947, 275067.
- Code: `Locales/enUS.lua`, `Modules/ForeverTalentNext.lua`, `ForeverMainStats.lua`, `ForeverDirection.lua`,
  `ForeverWeapons.lua`, `ForeverMacros.lua` (alleen de boomnamen en de band-indeling).

**Telling: FOUT 0, TWIJFEL 1**

## FOUT

Geen gevonden.

## TWIJFEL

### T1. Mage zonder richting: Intellect weegt zwaarder dan Spirit, maar in elke richting wegen ze even zwaar

- **Waar:** `Modules/ForeverMainStats.lua:49` tegenover `ForeverMainStats.lua:128-136`.
- **Oude code:**
  - r.49: `MAGE = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, lead = "spell", spellW = 1 },` (geen `equal`).
  - r.128-136: BY_TREE MAGE [1] Arcane, [2] Fire, [3] Frost hebben allemaal `equal = true`.
    Het commentaar zegt: "Icy Veins Frost Spi > Int, Mobalytics Int > Spi → equal, every tree".
- **Waarom:**
  - GEMETEN in de code: de klasse-regel heeft geen `equal`, de drie boom-regels wel.
  - AFGELEID: de reden voor "even zwaar" (de bronnen spreken elkaar tegen) geldt voor alle drie de bomen. Dan geldt
    hij ook als de richting nog niet bekend is (voor level 10, of zonder talentpunten). Nu zet de addon in die fase
    Intellect toch boven Spirit. Dat is niet fout volgens één bron (Mobalytics), maar wel ongelijk met de rest.
  - Niet nagemeten: wanneer de klasse-regel precies gebruikt wordt. Ik zag alleen dat `ForeverStatDef` zonder
    richting de rol "caster" geeft (r.188).
- **Voorstel:** kies één lijn. Of `equal = true` ook in r.49 zetten. Of in het commentaar zeggen waarom de klasse-regel
  Intellect voorlaat. Klein punt; geen speler krijgt er een fout advies door.

## Nagekeken en OK

**ForeverTalentNext.lua r.421-451 (Frost-route, 18/0/33)**
- Alle 24 stappen: de node hoort echt bij die spell. GEMETEN, keten SpellID → TraitDefinition → TraitNodeEntry →
  TraitNodeXTraitNodeEntry → TraitNode:
  105779/11070 Improved Frostbolt, 105778/29438 Precision, 105774/11071 Frostbite, 105767/1312002 Ice Lance,
  105777/11207 Ice Shards, 105768/11170 Shatter, 105769/11958 Ice Block, 105764/400647 Fingers of Frost,
  105770/16757 Arctic Reach, 105766/12472 Cold Snap, 105772/11160 Frost Channeling, 105765/11190 Improved Cone of
  Cold, 105762/11426 Ice Barrier, 105815/6057 Wand Specialization, 105802/28574 Arcane Resilience, 105809/400588
  Missile Barrage, 105812/11210 Arcane Subtlety, 105810/11213 Arcane Concentration, 105806/400574 Arcane Blast,
  105803/18462 Arcane Meditation.
- Alle nodes staan in boom **1112** (GEMETEN, TraitNode.TraitTreeID). De SpellName-namen kloppen met de namen in de
  code (GEMETEN, 12 namen opgevraagd).
- Geen stap gaat boven het maximum. GEMETEN MaxRanks: Improved Frostbolt 5, Precision 3, Frostbite 3, Ice Lance 1,
  Ice Shards 5, Shatter 3, Ice Block 1, Fingers of Frost 2, Arctic Reach 2, Cold Snap 1, Frost Channeling 3,
  Improved Cone of Cold 3, Ice Barrier 1, Wand Specialization 2, Arcane Resilience 3, Missile Barrage 2,
  Arcane Subtlety 2, Arcane Concentration 5, Arcane Blast 1, Arcane Meditation 3.
- Pijlen (TraitEdge, GEMETEN): Ice Lance → Fingers of Frost, Cold Snap → Ice Barrier, Arcane Concentration → Arcane
  Meditation. De route neemt steeds eerst de linker node; Arcane Concentration staat op 5/5 voor Arcane Meditation.
- Rij-poorten: AFGELEID met de Classic-regel "5 punten in die boom per rij", rijen uit TraitNode.PosY (GEMETEN:
  2130, 2730, 3330, 3930, 4530, 5730). Elke stap haalt zijn poort precies of ruim. Voorbeelden: Ice Lance (rij 3) na
  10 Frost-punten; Fingers of Frost (rij 5) na 20; Ice Barrier (rij 7) na 30; Arcane Blast (rij 3) na 10 Arcane;
  Arcane Meditation (rij 4) na 15 Arcane. TraitCond zelf heb ik niet uitgelezen.
- Puntentelling: Frost 33 + Arcane 18 = 51 (AFGELEID, opgeteld uit de code).
- Let op (geen fout): 11070, 29438, 6057 en 11210 hebben elk ook een tweede TraitDefinition (133108, 133109, 133110,
  133102). Die hangen aan nodes 103884-103892 in boom **1058**, niet de Mage-boom (GEMETEN). De code gebruikt de
  goede nodes uit 1112. Arctic Reach heeft ook een losse entry 133371 (1 rank, type 2) zonder node-link in deze run;
  in dezelfde run kwamen 24 andere links wel terug (positieve controle).

**enUS.lua FWADV_MAG_5 (r.5586)**
- `<S:6057>` = Wand Specialization (GEMETEN, SpellName + tooltip "Increases your damage with Wands by 13%").
- 2 punten (GEMETEN, MaxRanks 2). Per punt 13, dan 25 (GEMETEN, TraitDefinitionEffectPoints 135345 → CurveID 83116
  → CurvePoint 1:13, 2:25). "Adds 25 percent" klopt dus.
- `<T:1>` wordt "Arcane": SPEC_NAMES MAGE enUS = Arcane, Fire, Frost (`ForeverMacros.lua:897-898`, GEMETEN in de
  code). Node 105815 staat op PosX 1020, dus band 1 (`ForeverMacros.lua:968`: X < 4000 = band 1). GEMETEN.

**enUS.lua FWADV_CAST_4 (r.5584)**
- `<S:5019>` = Shoot (GEMETEN, SpellName).

**enUS.lua FWADV_CAST_6 (r.5585)**
- `<I:247789|Novice's Practice Wand>`: naam klopt, RequiredLevel 1, wand (InventoryType 26). GEMETEN, ItemSparse.
- `<I:11287|Lesser Magic Wand>`: naam klopt, RequiredLevel 5, wand. GEMETEN.
- Gemaakt met Enchanting: 247789 door spell 1245321, 11287 door spell 14293 (GEMETEN, SpellEffect effect 24
  "create item"). Beide spells staan in SkillLine 333 (GEMETEN, SkillLineAbility). Dat 333 = Enchanting is AFGELEID
  (bekend id; SkillLine-tabel niet opgevraagd).

**enUS.lua FWADV_MAG_7 (r.5587)**
- `<I:274947|Scroll of Imbue Lesser Flame>`: naam klopt, RequiredLevel 5, alleen voor Mage. Tooltip: "Imbue a staff
  with magic for 1 hour". GEMETEN (ItemSparse + tooltip).
- "Most need a staff, a few a dagger": er zijn 17 Mage-scrolls "Scroll of Imbue ..." (GEMETEN, ItemSparse,
  AllowableClass 128). Chillknife (275067) vraagt een dagger (GEMETEN, tooltip). Drie namen wijzen op een mes
  (Chillknife, Iceknife, Manablade); de rest heet niet zo. "Meestal staf, een paar dagger" is dus AFGELEID uit de
  namen plus 2 gemeten tooltips. Klopt naar alle waarschijnlijkheid.

**ForeverDirection.lua**
- r.226 MAGE alleen "cloth" en r.275-276 drie keer `FDIRB_W_CASTER`: past bij de tekst in FDIRB_W_CASTER (r.5423).
  Mage draagt alleen cloth: AFGELEID (algemene spelkennis, niet in DB2 nagemeten).

**ForeverWeapons.lua**
- De Mage-regels (r.352-364) gebruiken CAST_1, CAST_2, CAST_3, CAST_NEWTYPE, CAST_4, MAG_5, CAST_6 (tot level 20) en
  MAG_7. Alle ids in die teksten zijn hierboven nagekeken.
- De `<T:n>`-vervanging (r.401-404) haalt de naam uit ns.ForeverSpecName; geen hardcoded Engelse naam. GEMETEN in de
  code.

## Niet nagekeken

- "Your spell damage does not make it stronger" (MAG_5) en "stand still 0.5 seconds" (CAST_4): de code noemt
  Kaivax 24 sep en 16 okt 2026 als bron. Ik heb die bronnen niet zelf geopend. Icy Veins (17 nov) zegt het
  tegendeel; de code volgt bewust Blizzard.
- "Costs no mana" (Shoot) en de 5-secondenregel voor mana (CAST_4): niet in DB2 gemeten.
- CAST_1, CAST_2, CAST_3, CAST_NEWTYPE: algemene caster-uitleg. "From about level 10 many caster weapons have it"
  en "a line for one school only helps that school" niet gemeten.
- "Often cheap at the Auction House" en "some quests give one too" (CAST_6): niet nagekeken.
- WANDS = 5009 (skill-id, `ForeverWeapons.lua:433`): niet in DB2 opgevraagd.
- De andere 14 imbue-scrolls: hun wapen-eis niet één voor één gemeten.
- TraitCond (talent-levels en echte rij-poorten in Forever): niet uitgelezen; de poorten zijn met de Classic-regel
  afgeleid.
- ForeverTrainerData.lua (Mage-deel): niet nodig voor dit stuk, niet gelezen.
