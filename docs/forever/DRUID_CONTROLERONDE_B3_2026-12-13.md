# Druid-controleronde Forever, ronde B, stuk 3 (13 dec 2026)

**Wat:** dit is een onafhankelijke tweede controle van de Druid-teksten en -code voor WoW Forever. Het rapport van de andere helper heb ik niet gelezen. Ik heb niets veranderd in de code. Gecontroleerd:
- `Locales/enUS.lua`: FRACE_NE_C_DRU, FRACE_NE_C_DRU2, FRACE_TAU_C_DRU, FRACE_SKY_C_DRU en FWADV_DRU_NEWTYPE, plus alle `<S:id>` daarin.
- `Modules/ForeverMainStats.lua`.
- `Modules/ForeverDirection.lua`.
- `Modules/ForeverTalentNext.lua`.
- `Modules/ForeverWeapons.lua`, het Druid-deel.

**Bronnen:**
- Blizzard DB2 Forever, build **1.60.1.71346**, via wago.tools CSV en `tools/gamedata.py` (de voordeur). Gelezen op 13 dec 2026.
- Gebruikte tabellen: SpellName, SpellEffect, SpellAuraRestrictions, SpellShapeshift, SkillLineAbility, SkillRaceClassInfo, TraitNode, TraitNodeXTraitNodeEntry, TraitNodeEntry, TraitDefinition en ChrClasses.
- Geen browserbronnen gebruikt.
- Wat de aura-types betekenen (31 = snelheid, hoogste telt; 154 = stealth-niveau; 466 = bonus-armor-%; 99 = attack power), heb ik **afgeleid** uit de bekende enum. Dat staat niet in DB2 zelf.

**Telling: FOUT 0, TWIJFEL 3**

---

## TWIJFEL 1: verouderd commentaar over Improved Starfire

- **Waar:** `Modules/ForeverTalentNext.lua:254-256`.
- **Oude tekst:** "DB2 still has the pre-hotfix names (...) and Improved Starfire MaxRanks 5; Blizzard's hotfix of 25 Nov (...) made it 2 points, so to = 2 (a client with 5 still moves on at 2)."
- **Waarom:**
  - GEMETEN (DB2 71346, 13 dec 2026): de TraitNodeEntry van Improved Starfire (spell 16850) heeft nu **MaxRanks 2**, niet 5. Het commentaar was waar voor build 71139 (1 dec), maar klopt niet meer voor 71346.
  - GEMETEN: de namen zijn nog wel de oude. SpellName 16814 = "Starlight Wrath" en 16821 = "Moon and Stars".
  - AFGELEID: de stap zelf (`to = 2`) klopt nog steeds. Alleen het commentaar is verouderd. Spelers merken hier niets van.
- **Voorstel:** pas het commentaar aan: "DB2 71346 (13 dec) heeft MaxRanks 2; de namen zijn nog Starlight Wrath / Moon and Stars". De code hoeft niet te veranderen.

## TWIJFEL 2: commentaar bij Bear zegt nog "weapon DPS first"

- **Waar:** `Modules/ForeverMainStats.lua:214` (tegenover r.201-202).
- **Oude tekst:** "-- Bear (25 Nov 2026): weapon damage per second first, then Stamina, Armor, Agility (text: lead + armor)."
- **Waarom:**
  - AFGELEID, uit de code gelezen: r.201-202 zegt "no weapon-DPS lead for tanks any more ... For a tank Stamina is first". De DRUID-regel op r.215 heeft ook geen `lead`. Er staat alleen `main = { "STAMINA", "AGILITY" }, armor = true`. De data volgt dus r.201, maar het commentaar op r.214 beschrijft nog de oude volgorde. Wie dit later leest, kan `lead` per ongeluk terugzetten.
  - GEMETEN: dat armor bij Bear zwaar weegt, klopt. Bear Form (Passive) 1178 geeft aura 466 met waarde 180 (+180% armor van items). Dire Bear Form (Passive) 9635 geeft aura 466 met waarde 360.
- **Voorstel:** maak van het commentaar: "Bear: Stamina, then Armor, then Agility (text: armor; no weapon-DPS lead, see r.201)". De code hoeft niet te veranderen.

## TWIJFEL 3: Plainsrunning in Bear/Cat en tegenover Feral Swiftness

- **Waar:** `Locales/enUS.lua:5573` (FRACE_TAU_C_DRU).
- **Oude tekst:** "<S:1259918> also builds up in <S:5487> and <S:768> (players tested it). It does not add to <S:17002> or <S:783>: the faster one counts."
- **Waarom:**
  - GEMETEN: de buff van Plainsrunning (1299038) gebruikt aura 31 met 2 per stapel, plus dummy-waarden 5 en 60. Dat past bij FRACE_TAU_2: 2% per 5 s, tot 60%.
  - GEMETEN: Travel Form (Passive) 5419 gebruikt ook aura 31, met waarde 40.
  - AFGELEID: aura 31 telt alleen de hoogste waarde. Met Travel Form telt dus alleen de snelste. Dat deel klopt.
  - GEMETEN: Feral Swiftness (17002) heeft in DB2 alleen een dummy-effect (30) en aura 49 (dodge 4). Hoe de server die 30% snelheid toepast, en of dat met Plainsrunning optelt, staat **niet in DB2**. Niet te meten.
  - GEMETEN: 1259918 heeft geen SpellShapeshift-rij. De positieve controle in dezelfde soort query (5215, 6785, 9005 met vormmasker) gaf wel rijen. AFGELEID: geen vormverbod in DB2. Dat steunt "bouwt op in Bear/Cat", maar bewijst het niet. Dat Plainsrunning echt opbouwt, is serverwerk. "Players tested it" heb ik zelf niet gezien in een bron.
- **Voorstel:** de tekst mag blijven staan. Hij is niet weerlegd. Wil je zekerheid over Feral Swiftness: laat een Tauren-druid in Cat Form met Feral Swiftness lopen tot 60% Plainsrunning en lees `GetUnitSpeed("player")` af.

---

## Bevestigd (geen actie)

Alles hieronder is GEMETEN in DB2 Forever 1.60.1.71346 (13 dec 2026), tenzij er AFGELEID staat.

- **Alle `<S:id>` kloppen met hun naam:**
  - Vormen en vaardigheden: 783 Travel Form, 5215 Prowl, 5487 Bear Form, 768 Cat Form, 9634 Dire Bear Form, 6785 Ravage, 9005 Pounce, 17002 Feral Swiftness.
  - Rassen: 20580 Shadowmeld, 1259918 Plainsrunning, 1259686 Skysight.
  - Talenten en spells: 24858 Moonkin Form, 5570 Insect Swarm, 408120 Wild Growth, 18562 Swiftmend.
- **FRACE_NE_C_DRU** (`enUS.lua:5548`): Night Elf-skill 126 bevat 21009 "Quickness Passive". Die geeft aura 154 (stealth-niveau) met +5. AFGELEID: daardoor ben je moeilijker te zien in Prowl. Klopt.
- **FRACE_NE_C_DRU2** (`enUS.lua:5549`):
  - Ravage en Pounce hebben SpellAuraRestrictions ExcludeCasterAuraSpell = 20580 (Shadowmeld). Dus geen opener vanuit Shadowmeld. GEMETEN.
  - Shadowmeld heeft geen SpellShapeshift-rij, dus geen vormverbod, dus bruikbaar in Cat Form. AFGELEID, met positieve controle. Klopt.
- **FRACE_SKY_C_DRU** (`enUS.lua:5588`): Travel Form (Passive) 5419 geeft aura 31 met +40. Skysight leidt naar 1259688 met aura 31 +15 (en aura 172 met 15). AFGELEID: alleen de hoogste aura 31 telt, dus Skysight voegt in Travel Form niets toe, ook niet met +30 opgeladen. Klopt.
- **ForeverMainStats r.87-90:**
  - ChrClasses ID 11 (Druid) heeft AttackPowerPerStrength **2** en AttackPowerPerAgility **0**. Klopt.
  - "Agility geeft alleen AP in Cat Form": niet in deze rij te zien. Cat Form (Passive) 3025 heeft aura 99 met 12. De Agi-naar-AP-regel in Cat Form zit op de server: NIET GEMETEN.
- **ForeverMainStats r.187-193:** de indeling caster / melee / heal volgt de boom-tabs Balance / Feral / Restoration. AFGELEID, consistent met TalentNext.
- **ForeverDirection r.221-226** (`{ "leather" }`): SkillRaceClassInfo geeft Leather 414 wel aan Druid, Mail 413 en Plate 293 niet. Klopt.
- **ForeverDirection r.267-272** (CAST / FORM / CAST): past bij de tab-volgorde. AFGELEID.
- **ForeverTalentNext, DRUID-blok r.221-298:**
  - Alle node/spell-paren gaan via TraitNode → TraitNodeXTraitNodeEntry → TraitNodeEntry → TraitDefinition. Elke node wijst naar de spell die de stap noemt. Ook de Balance- en Resto-namen heb ik nagelopen: Moonglow, Nature's Grace, Eclipse, Nature's Splendor, Vengeance, Reflection, Nature's Swiftness, Improved Regrowth, Gift of Nature, Improved Rejuvenation, Improved Tranquility, Tranquil Spirit, Living Spirit en Bloom.
  - Geen enkele `to` is groter dan MaxRanks.
  - Optellingen, AFGELEID:
    - Feral-volgorde: 51 punten (Balance 9, Feral 31, Resto 11).
    - Balance-volgorde: Moonkin Form op punt 31.
    - Resto-volgorde: Wild Growth is stap 12 en punt 31 (5+5+1+4+1+3+1+3+1+3+3 = 30, dan Wild Growth). Past bij het commentaar op r.277.
- **ForeverWeapons:**
  - `BEAR, CAT = 5487, 768`: klopt.
  - TWOHAND_KEYS staff, mace2 en polearm: alle drie open voor Druid. Staves 136, Two-Handed Maces 160 en Polearms 229.
  - Polearms vanaf level 20: SkillRaceClassInfo-rij voor Druid heeft MinLevel 20. Klopt.
  - Startwapens: een Night Elf-druid start met daggers (642) en een Tauren-druid met one-handed maces (644).
  - Fist weapons 473 zijn open voor Druid.
- **FWADV_DRU_NEWTYPE e.a.:** "Bear makes armor count much more" wordt gesteund door aura 466 met +180% (Bear) en +360% (Dire Bear).

## NIET gecontroleerd (in 45 beurten niet gehaald)

- `ForeverTalentNext.lua:31`, boom 1089: niet apart gemeten via TraitNode.TraitTreeID. Wel AFGELEID uit de kloppende node-ketens.
- Level- en rij-poorten (TraitCond) van de Druid-stappen.
- `DUAL_SPEC_LEVEL = 40`, `HEAL_LEVEL DRUID = 1` en `DEFAULT DRUID = 2` (r.39 en r.621-623). Dat zijn ontwerpkeuzes; het level is niet gemeten.
- SkillLine 3014 "Feral Combat" (`ForeverWeapons.lua:389-394`). Het ID is niet nagekeken in de SkillLine-tabel.
- "Forms use the form's own skill, so a new weapon type works in a form right away" (FWADV_DRU_NEWTYPE). Dat is servergedrag en niet in DB2 te zien.
- "Learn at weapon master first". Wie wat leert, staat niet in DB2.
- Wapen-DPS-verhoudingen: "two-hander almost always wins" (ongeveer 1.3x) en "caster staff about a quarter less DPS". Itemdata is niet gemeten.
- Aanvalssnelheid van de vormen (1.0 s en 2.5 s, SpellShapeshiftForm).
- Of Feral Swiftness en Plainsrunning echt niet optellen (zie TWIJFEL 3).
