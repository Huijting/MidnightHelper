# Paladin-controleronde Forever, ronde B, stuk 3 (12 dec 2026)

Wat ik heb nagekeken: het wapen-advies (FWADV_PAL_1..8), de race-tips voor de Paladin, de richting (Direction),
de stats (MainStats) en het volgende talent (TalentNext). Ik heb alleen gelezen en gemeten. Er is niets aan de code veranderd.
Andere PALADIN_CONTROLERONDE-rapporten heb ik niet gelezen.

## Bronnen

- **Forever DB2** via `tools/gamedata.py` (wago.tools), build **1.60.1.71346**, gemeten op **12 dec 2026**.
  De tabellen: SpellName, SpellLevels, Spell, SpellEffect, SpellEquippedItems, CharBaseInfo, SkillRaceClassInfo,
  TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond,
  TraitCond, TraitDefinitionEffectPoints en CurvePoint.
  Het talent-level heb ik berekend als TraitCond.SpentAmountRequired + 10.
- **Repo** (gelezen op 12 dec 2026):
  - `Locales/enUS.lua`: r5514-5558 (race) en r5617-5624 (FWADV_PAL).
  - `Modules/ForeverHowToPlay.lua`: r2419-2491 (de race-koppeling).
  - `Modules/ForeverMainStats.lua`: r10-31, r104-112 en r183-193.
  - `Modules/ForeverDirection.lua`: r92-111, r223, r240-246, r320 en r338.
  - `Modules/ForeverQuestHint.lua`: r1186-1228.
  - `Modules/ForeverTalentNext.lua`: ORDERS.PALADIN, TREE, DEFAULT en HEALER_BAND.
  - `Modules/ForeverWeapons.lua`: r304-320 en r391.
  - `Modules/ForeverTrainerData.lua`: de Paladin-regels.

**Telling: FOUT 0, TWIJFEL 2**

---

## T1 (TWIJFEL): Ret zet Strength en Intellect gelijk vóór het talent dat Intellect nuttig maakt. De "flip" werkt dan nooit.

**Waar:**
- `Modules/ForeverMainStats.lua:110-111`: BY_TREE.PALADIN[3].
- Samen met `:13-14` (het kopcommentaar) en `:29-30` (de klasse-rij met `later`).
- En `:183-193` (`ns.ForeverStatDef`).

**Oude code:**
```lua
-- r13-14: "Chosen: Strength first, flipping to Intellect once the talent that converts Intellect is known (`later`)"
-- r29-30:
PALADIN = { main = { "STRENGTH", "INTELLECT" }, ..., later = { talent = "Champion of the Light", main = { "INTELLECT", "STRENGTH" } }, ...
-- r108-111:
-- Ret: Icy Veins Int > Str, SixtySim Str first, Blizzard silent → equal.
[3] = { role = "melee", main = { "STRENGTH", "INTELLECT" }, stamTie = false, equal = true, lead = "dpsspell", ... }
```

**Waarom:**
- GEMETEN (DB2 71346, 12 dec):
  - Champion of the Light (1311084) is een Ret-talent. Het vraagt 25 punten, dus **level 35**.
  - Pas dan geeft Intellect spell damage: 12/24/36/48/60% van je Intellect per rang (curve 110350).
- AFGELEID uit de code:
  - `ForeverStatDef` geeft de **rij van de richting** terug zodra er een richting is. Alleen zonder richting valt hij terug op de klasse-rij.
  - Een richting is er al vanaf de eerste talentpunten (TalentGuess, Direction r92-111), dus vanaf level 10.
  - Vanaf level 10 krijgt een Ret-Paladin dus de [3]-rij. Die zet Str en Int gelijk (`equal = true`) en heeft geen `later`.
  - Wie Champion of the Light heeft, heeft 25 Ret-punten en dus richting 3. Daardoor wordt de `later`-flip van de klasse-rij in de praktijk nooit gebruikt.
  - Gevolg: van level 10 tot 34 weegt Intellect even zwaar als Strength, terwijl het dan nog geen spell damage geeft (alleen mana en spell crit).
  - En het kopcommentaar (r13-14) belooft iets ("Strength first, flip daarna") dat de code niet doet.
- Het blijft een TWIJFEL, geen FOUT. De `equal` is een bewuste keuze, omdat de gidsen het oneens zijn (r108).

**Voorstel (Rob kiest):**
- (a) Zet `later = { talent = "Champion of the Light", main = { "INTELLECT", "STRENGTH" } }` in BY_TREE.PALADIN[3] en haal `equal` weg. Dan is het Str eerst, en Int eerst zodra het talent er is. Of:
- (b) Laat `equal` staan, maar pas het kopcommentaar r13-14 aan en haal de dode `later` uit de klasse-rij.

Eerst nakijken waar `later` gelezen wordt. Dat heb ik niet gedaan, zie "Niet nagekeken".

---

## T2 (TWIJFEL, klein): "past bij Ret" voor een polearm, ook als je die nog niet mag dragen

**Waar:**
- `Modules/ForeverDirection.lua:245`: `fit = { mace2 = true, axe2 = true, sword2 = true, polearm = true }`.
- Samen met `Modules/ForeverQuestHint.lua:1224-1225`.

**Oude code:**
```lua
if fit[key] then
	return ns:L("FDIRFIT_YES_FMT"):format(tree), "yes"
end
```

**Waarom:**
- GEMETEN (SkillRaceClassInfo, DB2 71346): een Paladin kan Polearms (skill 229) pas vanaf **level 20** leren.
- AFGELEID: `ForeverDirectionFitText` kijkt niet naar je level. Een Ret-Paladin van level 10-19 ziet bij een polearm dus "past bij Retribution", terwijl hij hem nog niet kan dragen.
- Voor schilden en de Holy Shield-eis is er wel een levelgrens (`needs`, r320 via `ns.ForeverTalentLevel`). Voor wapensoorten niet.

**Voorstel:**
- Een levelgrens per wapensoort in `fit`, zoals bij `needs`: `polearm` pas vanaf 20.
- Of eerst in-game nakijken of de beloningskiezer onbruikbare items al eerder wegfiltert. Dan is dit geen probleem.

---

## Klopt

Alles hieronder is GEMETEN in DB2 1.60.1.71346 (12 dec 2026), tenzij er iets anders staat.

### Spell-ids
- Alle 25 gecontroleerde `<S:id>`-ids in de FWADV_PAL- en race-teksten hebben de juiste naam in SpellName.
  - FWADV_PAL: 20375, 678, 20154, 20163, 20925, 20271, 1311084, 20111 en 27762.
  - Race: 1259718, 20594 en 1260189.
- De ids in het commentaar van ForeverWeapons r309-311 kloppen ook.

### FWADV_PAL-teksten
- **PAL_3**: Seal of Command (20375) is een talent (TraitDefinition, 10 punten = level 20; SpellLevels 20). Het geeft een kans op een deel van je wapenschade ("% of normal weapon damage").
- **PAL_4**:
  - Seal of Fury vanaf level 10 klopt. Rang 1 = 1311649, SpellLevels 10; ook ForeverTrainerData r538 l=10.
  - Het absorb-schild is 100% van de Holy-schade van die slag ("as big as" klopt).
  - Er komt vaste Holy-schade bij elke slag.
  - Holy Shield (20925) vraagt een schild (SpellEquippedItems: masker 64).
  - Judgement met Seal of Fury laat de vijand jou aanvallen (taunt).
  - `<S:20163>` toont alleen de naam. Dat het een hogere rang is (Trainer r568 l=26), maakt voor de tekst dus niets uit (ForeverWeapons r391).
- **PAL_5**: alle wapens die niet mogen, kloppen met SkillRaceClassInfo. Er is geen class-bit 2 voor staves, daggers, fist weapons, ranged, wands en dual wield.
- **PAL_6**: Champion of the Light (1311084) zit in de Ret-tab (`<T:3>`). Het zet Intellect om in spell damage (12-60%).
- **PAL_7**: Two-Handed Weapon Specialization (20111) geeft 2/4/6% Physical- en Holy-schade en -7/-14/-20% threat met een tweehandig wapen. "Lowers your threat" klopt.
- **PAL_8**: Libram (27762) is het relic-vak (SpellEquippedItems masker 128). Het level staat bij "Niet nagekeken".

### Races
- De Paladin-races zijn Human (1), Dwarf (3) en Undead (5) (CharBaseInfo). RACE_INFO in ForeverHowToPlay dekt alle drie.
- De koppeling:
  - Human: FRACE_HUM_C_STUN en FRACE_HUM_C_SPIRIT voor PALADIN.
  - Dwarf: FRACE_DWA_C_TANK voor WARRIOR en PALADIN.
- Er bestaan geen sleutels FRACE_*PAL*. Ik heb 0 hits gevonden, met positieve controle: 66 hits op FRACE_ in dezelfde zoektocht.
- **Undead Paladin zonder klasse-tip is bewust.** Het commentaar in ForeverHowToPlay.lua:2457 (Fable-check, 26 nov 2026) zegt: "Undead Paladin line out."
  - Ik had dit eerst als gat genoteerd. Door dat commentaar is het geen punt meer (GEMETEN in de code).

### Richting (Direction)
- Pantser `PALADIN = { { "mail" }, { "plate", 40 } }` (r223): Plate vanaf 40 en mail vanaf het begin kloppen (SkillRaceClassInfo).
- Prot `needs { 20925, "shield", 30 }` (r241): Holy Shield vraagt 20 Prot-punten, dus level 30 (TraitCond).
- De code leest dat level via `ns.ForeverTalentLevel(n[3])` (r320).

### Volgend talent (TalentNext)
- Alle 30 nodes in ORDERS.PALADIN[2] en [3] horen bij de juiste spell. Voorbeelden:
  - 105628 → 20925
  - 110882 → 1311084
  - 110875 → 1328544
  - 105696 → 20375
  - 105697 → 20111
  - 105707 → 20060
- De max-rangen passen bij ORDERS: Toughness 5, Sanctified Judgement 3, Conviction 3, Benediction 5, enz.
- Talenttree 1100, DEFAULT 3 en HEALER_BAND [1] passen bij de tab-volgorde Holy 1, Prot 2, Ret 3.
- De levels uit TraitCond:
  - Seal of Command: 20
  - 2HWS: 25
  - Holy Shield: 30
  - Champion of the Light: 35
  - Shieldsworn: 40

### Stats
- Agility geeft een Paladin geen attack power. Het kopcommentaar r10-11 zegt dat dat gemeten is in de client-strings. Zelf niet opnieuw gemeten.

---

## Niet nagekeken

- **Libram-level 20 (PAL_8)**: de RequiredLevel van de librams (item-klasse 4, subklasse 7) heb ik niet gemeten.
- **PAL_2**:
  - "Slower weapon best for Holy Strike": niet gemeten of Holy Strike (678) op wapenschade of op spell damage draait.
  - Het deel over Seal of Command is AFGELEID uit "% of normal weapon damage": een trager wapen geeft een grotere slag.
- De rest van **PAL_1**, en "fast weapon or lots of spell damage → Seal of Righteousness".
- De race-bonussen zelf:
  - Human: 3 min cooldown, Perception 20 s, +1% crit, +10% Spirit.
  - Dwarf: Stoneform-details, +1% hit, +5% damage tegen Beasts.
  - Undead: Cannibalize 7%/2 s, de 5%-drain om de 15 s, "about 4 times as long", Touch of the Grave 30/20%.
  - Dit hoort bij de race-ronde, niet bij de Paladin-delen.
- **Waar `later` gelezen wordt** (de functie in de stat-hint die `def.later` en het talent controleert). Ik weet dus niet zeker of de klasse-rij met `later` echt nooit gebruikt wordt. T1 is daarom TWIJFEL.
- De volgorde en de bronkeuze van ORDERS (welk talent eerst). Ik heb alleen de ids, rangen en levels gecontroleerd.
- De teksten van de Direction-strings (FDIRB_*, FDIRFIT_*).
- Of de beloningskiezer onbruikbare items wegfiltert vóór de fit-tekst (zie T2).
- Alles in-game: niets hiervan is in de client getest.
