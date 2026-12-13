# Druid-controleronde Forever, ronde A, stuk 3 (13 dec 2026)

**Wat:** rassen-zinnen, stats, richting, talentvolgorde en wapenadvies van de Druid in WoW Forever (level 1-60).
Bestanden: `Locales/enUS.lua` (r.5548-5549, 5573, 5588, 5648, plus de wapenteksten 5431, 5649-5656, 5662-5663),
`Modules/ForeverMainStats.lua` (r.87-90, 187-193, 214-215), `Modules/ForeverDirection.lua` (r.225, 271-272),
`Modules/ForeverTalentNext.lua` (r.30-31, 39, 221-299, 621-625), `Modules/ForeverWeapons.lua` (r.205-230, 281-335,
575-622).

**Bronnen (build):**
- Blizzard DB2 van Forever, build **1.60.1.71346** (wago.tools via `tools/gamedata.py`, gelezen 13 dec 2026).
  Tabellen: SpellName, Spell, SpellEffect, SpellAuraRestrictions, SpellShapeshift, SpellShapeshiftForm, SpellMisc,
  SpellLevels, ChrClasses, SkillRaceClassInfo, TraitNode, TraitNodeXTraitNodeEntry, TraitNodeEntry, TraitDefinition,
  TraitEdge, TraitCond, TraitNodeGroupXTraitNode.
- De broncommentaren in de MH-code zelf (vooral `ForeverWeapons.lua` r.308-327).
- Niets onder `docs/` gelezen, behalve het voorbeeldrapport `docs/forever/SHAMAN_CONTROLERONDE_A3_2026-12-12.md`.

**Telling: FOUT 0, TWIJFEL 2**

---

## TWIJFEL 1 - "Een tweehander wint bijna altijd" klopt niet voor caster-staven

- **Waar:** `Locales/enUS.lua:5431` (FWEAP_DIR_FORM_FMT), `:5653` (FWADV_TWOHAND_FMT), `:5662` (FDIRB_W_DRUIDFORM).
- **Oude tekst:**
  - 5431: "take the weapon with the most damage per second, whatever its kind; a two-hander almost always wins."
  - 5653: "A two-hander (%s) beats a one-hander of the same level almost every time."
  - 5662: "in a form the weapon type does not matter, and a two-hander almost always wins."
- **Waarom:**
  - Een gewone tweehander heeft ongeveer 1,3 keer de DPS van een eenhander van hetzelfde item level.
    Dat staat als GEMETEN in MH's eigen broncommentaar (`ForeverWeapons.lua` r.315, ItemDamageTwoHand/OneHand).
  - Maar hetzelfde commentaar zegt op r.316-321 (gecorrigeerd 25 nov 2026): caster-staven (ItemSparse Flags_4 bit
    0x100) hebben maar ongeveer 74% van de DPS. Voorbeeld daar: Ley Staff 5,34 tegen 7,14 op ilvl 10. Bron daar:
    Wowhead Forever (120 staven) en Blizzard-hotfix 17 nov (Kaivax, thread 2403040). Dat noemt de code GEMETEN; ik heb
    het niet opnieuw gemeten.
  - Rekensom: 0,74 x 1,3 = ongeveer 0,96. Een caster-staf is dus iets ZWAKKER dan een gewone eenhander van hetzelfde
    level. Bij het voorbeeld: 7,14 / 1,3 = ongeveer 5,49, en de Ley Staff heeft 5,34. AFGELEID.
  - Druids krijgen veel caster-staven aangeboden (quest-beloningen met Intellect). "Bijna altijd" is dan te sterk.
  - De eerste helft van de zin ("neem het wapen met de meeste DPS") is wél goed. Die zin geeft al het goede antwoord.
- **Voorstel:** het stuk "a two-hander almost always wins" weghalen, of vervangen door iets als "a normal two-hander
  usually wins, but a caster staff hits softer". Zelfde aanpassing in 5653. Rob kiest.

## TWIJFEL 2 - "In een vorm gebruik je de skill van de vorm" heeft geen bron

- **Waar:** `Locales/enUS.lua:5648` (FWADV_DRU_NEWTYPE).
- **Oude tekst:** "In your bear and cat forms your hits use the form's own skill, not the weapon's, so a newly learned
  type works in a form right away: only its damage per second counts."
- **Waarom:**
  - "Leer het eerst bij een wapenmeester" past bij de data: bijvoorbeeld Polearms (skill 229) heeft voor de Druid
    Availability 0 en MinLevel 20, en Daggers heeft voor de Tauren Druid Availability 0. GEMETEN (SkillRaceClassInfo,
    1.60.1.71346). Dat die dan eerst geleerd moeten worden: AFGELEID.
  - Dat je in een vorm de vaardigheid van de vorm gebruikt en niet die van het wapen, vond ik nergens. Het
    broncommentaar (`ForeverWeapons.lua` r.308-327) noemt dit niet. Het staat ook niet in DB2 te meten. Niet bewezen.
  - Als het niet klopt, mist een speler met een net geleerd wapentype in Cat of Bear Form veel slagen. Dan is "works
    right away" fout advies.
- **Voorstel:** in het spel testen (nieuw wapentype leren, in Cat Form slaan, kijken of je vaker mist dan met je oude
  wapen), of een bron zoeken. Tot dan het stuk "your hits use the form's own skill ... works in a form right away"
  weghalen. De rest van de zin kan blijven.

---

## Opmerkingen (niet geteld)

- **FRACE_TAU_C_DRU (`enUS.lua:5573`) "telt niet op bij Feral Swiftness of Travel Form".** Travel Form = +40%
  loopsnelheid (783 → 5419, aura 31, waarde 40). Feral Swiftness 17002 geeft zijn snelheid via een dummy-effect (aura 4,
  waarde 30), en Plainsrunning 1259918 via een periodiek dummy-effect (aura 226 met 2, 5, 60). GEMETEN (SpellEffect
  1.60.1.71346). Welke echte snelheids-aura die twee geven, zie ik niet. Dus "de snelste telt" is niet bewezen, maar
  ook niet weerlegd. "Players tested it" noemt geen bron. Zelfde soort punt als bij de Shaman (TAU_C_SHA): daarom hier
  ook als opmerking.
- **Oud commentaar in `ForeverMainStats.lua:214`.** Er staat "weapon damage per second first ... (text: lead +
  armor)". Maar r.215 heeft geen `lead`, en r.201-202 zegt dat tanks geen DPS-lead meer hebben. Alleen een
  code-commentaar, spelers zien het niet.
- **Oud commentaar in `ForeverTalentNext.lua:254-256`.** Er staat "DB2 still has the pre-hotfix names ... and Improved
  Starfire MaxRanks 5". In build 1.60.1.71346 heet 16814 al "Starlight Wrath" en 16821 al "Moon and Stars" (SpellName),
  en Improved Starfire (node 104933) heeft MaxRanks 2 (TraitNodeEntry). GEMETEN. De code (`to = 2`) klopt dus; alleen
  het commentaar is verouderd.
- **Dire Bear Form geeft +360% armor, niet +180%.** 9635 aura 142 = 360; Bear Form 1178 aura 142 = 180. GEMETEN
  (SpellEffect). De spelerteksten noemen geen getal, dus geen fout. Het commentaar in `ForeverMainStats.lua:95` en
  `ForeverWeapons.lua:323` noemt alleen Bear Form.
- **De Feral-notitie (`ForeverTalentNext.lua:226-227`)** over "Feral Instinct, Lacerate en Primal Bite" in andere gidsen
  heb ik niet nagelopen.

---

## Nagemeten en goed

Alles GEMETEN in DB2 Forever 1.60.1.71346 (gelezen 13 dec 2026), tenzij anders staat.

**Spell-ids**
- Alle 50 `<S:id>` en talent-spells die ik volgde bestaan met de naam die MH bedoelt (SpellName). Onder andere 5215
  Prowl, 20580 Shadowmeld, 768 Cat Form, 6785 Ravage, 9005 Pounce, 1259918 Plainsrunning, 5487 Bear Form, 17002 Feral
  Swiftness, 783 Travel Form, 1259686 Skysight, 9634 Dire Bear Form, 24858 Moonkin Form.

**Rassen (enUS 5548, 5549, 5588)**
- NE_C_DRU "harder to see in Prowl": de beschrijving van Quickness 20582 zegt "Night Elf Rogues and Druids are harder to
  detect in Stealth as if they were 1 level higher". GEMETEN (Spell). Dat Prowl de stealth van de Druid is: AFGELEID.
- NE_C_DRU2 "from Shadowmeld you can't open with Ravage or Pounce": 6785 en 9005 hebben ExcludeCasterAuraSpell = 20580
  (SpellAuraRestrictions). GEMETEN.
- NE_C_DRU2 "Shadowmeld works in Cat Form": 20580 heeft geen rij in SpellShapeshift (controle: 5215, 6785, 9005 wél, in
  dezelfde run), en Attributes_0 = 0x0A140010 zonder bit 0x10000 (controle: Stealth 1784 heeft die bit wél). GEMETEN.
  Dat er dus geen vorm-verbod is: AFGELEID (bitnaam uit emulator-kennis).
- SKY_C_DRU "Travel Form +40%, Skysight voegt niets toe": Travel Form +40% (5419 aura 31). Skysight start 1259688 met
  aura 31 = 15 (opgeladen 1270893: dummy 100, dus 30%). GEMETEN. Zelfde aura-soort 31: de hoogste telt, dus 40% blijft
  40%. AFGELEID.

**Stats (ForeverMainStats.lua)**
- Druid: 2 attack power per Strength, 0 per Agility; RolesMask 14 (tank-bit aanwezig) (ChrClasses).
- Cat Form: "increasing Attack Power by $3025s1 plus Agility" (Spell 768). Past bij Agility = attack power alleen in
  Cat Form.
- Bear Form +180% armor (1178 aura 142 misc 1). Past bij `armor = true` voor de beer (r.215).
- Volgorde van de banden past bij de boom: tab 1 Balance (X 1020-2820), tab 2 Feral (5020-6820), tab 3 Restoration
  (9080-10880) (TraitNode). BY_TREE [1] caster, [2] melee, [3] heal en DEFAULT 2 = Feral passen daarbij. AFGELEID.

**Richting (ForeverDirection.lua r.225)**
- Leather is het zwaarste pantser: Leather 414 heeft de Druid-bit (1024) in mask 1103, Availability 1. Mail 413 heeft
  alleen masks 68 en 3, Plate 293 mask 3. Geen Druid. (SkillRaceClassInfo)

**Wapens en vormen (ForeverWeapons.lua)**
- Bear Form level 10 (MaxLevel 40), Cat Form 20, Dire Bear Form 40, Travel Form 30 (SpellLevels).
- Cat Form 1,0 s en Bear/Dire Bear 2,5 s per slag (SpellShapeshiftForm CombatRoundTime 1000 / 2500).
- Polearms vanaf 20: skill 229, ClassMask 1024, MinLevel 20 (SkillRaceClassInfo).
- Staves vanaf start (mask 1216, Availability 1). Tauren Druid: 1H Maces Availability 1, Daggers 0. Night Elf Druid:
  Daggers Availability 1, 1H Maces 0. Past bij "Tauren start met staven en eenhandige knotsen, Night Elves met dolken
  en staven".
- 2H Maces: rij 124 voor Druid Availability 0 (te leren); rij 2533 (mask 1089) Availability 1 voor dat ras.

**Talentboom 1089 (ForeverTalentNext.lua r.221-299)**
- Boom 1089 heeft 52 nodes (TraitNode). Alle node ↔ spell-paren in de drie volgordes kloppen (TraitDefinition →
  TraitNodeEntry → TraitNodeXTraitNodeEntry). Alle `to`-rangen zijn ≤ MaxRanks (TraitNodeEntry).
- Rij-poorten: 18 TraitCond-rijen, per tab 5/10/15/20/25/30 punten (valuta 3820), RequiredLevel 0. Plus één lege rij
  (50974). De tellende groepen (TraitNodeGroupXTraitNode) zijn precies de rijen erboven: bijvoorbeeld 12709 (5) = Feral
  rij 1, 12706 (20) = Feral rij 1-4, 11347 (30) = hele Feral-tab.
- Voorwaarden (TraitEdge): Naturalist → Nature's Swiftness, Nature's Majesty → Nature's Splendor, Sharpened Claws →
  Blood Frenzy, Savage Fury → 104949, Predatory Strikes → Rend and Tear, Improved Rejuvenation → Improved Regrowth,
  Moon and Stars → Vengeance, Leader of the Pack → 104956, Living Spirit → Wild Growth, Predatory Discipline →
  Shifting Power. In alle drie de volgordes komt de voorwaarde eerst, en op max-rang.
- Feral-volgorde stap voor stap nagerekend: elke poort gehaald (rij 4 precies op 15, rij 5 op 20, rij 6 op 25).
  Shifting Power (rij 7) = punt 31. Eind 9/31/11 = 51 punten.
- Balance-volgorde nagerekend: elke poort gehaald. Moonkin Form (rij 7) = punt 31.
- Restoration-volgorde nagerekend: elke poort gehaald. Wild Growth (rij 7) = punt 31 = stap 12, zoals het commentaar
  zegt. Eind 11/0/40 = 51.
- Punt 31 = level 40, punt 51 = level 60, als het eerste punt op level 10 komt. AFGELEID (zelfde regel als in het
  Shaman-rapport; niet opnieuw gemeten).
- HEAL_LEVEL DRUID = 1: onder 40 volgt een Resto-Druid de Balance-volgorde. Past bij het commentaar op r.250-251 en
  r.623. Code-keuze, geen spelfeit.

---

## Niet gecontroleerd

- Of je in Cat/Bear Form de skill van de vorm gebruikt en niet die van het wapen (TWIJFEL 2).
- Of wapen-DPS, enchants en procs echt meetellen in een vorm. Dat rust op Blizzard's Class Deep Dive van 30 sep 2026,
  zoals het commentaar zegt; niet door mij gelezen.
- "Agility gives crit, armor and dodge" (FWADV_STATS_FMT, `enUS.lua:5654`). Niet gemeten.
- De stat-weging (Cat: Agility = Strength, beer: Stamina en Agility) tegen meerdere actuele gidsen. Niet geteld.
- Hoeveel elke talentrang precies geeft (rank-curves). Niet nodig voor de volgorde, niet gemeten.
- Welke echte snelheids-aura Feral Swiftness 17002 en Plainsrunning 1259918 geven, en of ze stapelen.
- "Players tested it" in FRACE_TAU_C_DRU: geen bron gevonden.
- DUAL_SPEC_LEVEL = 40 ("From level 40 your class trainer sells it"). Niet gemeten.
- Dat het eerste talentpunt op level 10 komt. Niet opnieuw gemeten in deze ronde.
- De wapenmeester-data (TRAINERS) en welke wapenmeester welk type leert. Niet gemeten.
