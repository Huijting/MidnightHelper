# Warlock-controleronde Forever (1-60), ronde B, stuk 2: keys, macro's, "Doe dit nu", buffs

Datum: 12 december 2026. Alleen gelezen en gemeten. Niets aan de code veranderd.

## Bronnen

- **DB2 (wago.tools) via `tools/gamedata.py`**, Forever-build 1.60.1.71346, gelezen op 12-12-2026.
  - Tabellen: SpellName, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode,
    TraitNodeGroupXTraitCond, TraitCond, SpellCooldowns, SpellCategories.
- **Wowhead-tooltips voor Forever** (nether.wowhead.com/forever/tooltip, via `gamedata.py`), gelezen op 12-12-2026.
  - Spells: 18788 Demonic Sacrifice, 18288 Amplify Curse, 17877 Shadowburn, 1225228 Bane of Havoc,
    18708 Fel Domination, 425464 Demonic Pact.
- **Code:**
  - `Modules/ForeverMacros.lua`
  - `Locales/enUS.lua` (FMAC_S_WARLOCK_*, FMAC_C_WARLOCK_*, FHOWTO_EARLY_*)
  - `Modules/ForeverBlock_Warlock.lua`
  - `Modules/ForeverBlock.lua` (First, textFn)
  - `Modules/ForeverHowToPlay.lua` (Warlock-rijen)
  - `Modules/ForeverReadyBoardData.lua`
  - `Modules/ForeverTrainerData.lua`
  - `Modules/ForeverBuffs.lua` (alleen grep)
- **Talent-level:** dat is SpentAmountRequired + 10 (AFGELEID, de MH-conventie: het eerste punt komt op level 10).

Telling: FOUT 2, TWIJFEL 3

---

## 1. FOUT: de Demon Sac-macro roept meteen een demon op, en dan is de buff weg (zonder Demonic Pact)

**Waar:**
- `Modules/ForeverMacros.lua:798-800` (demonsac, level 20, talent)
- `Locales/enUS.lua:6054` (FMAC_S_WARLOCK_DEMONSAC)

**Oude code en tekst:**
```
tpl = "#showtooltip {18788}\n/cast {18788}\n/cast [mod:shift] {688}; [mod:ctrl] {697}; [mod:alt] {712}; {691}"
FMAC_S_WARLOCK_DEMONSAC = "Sacrifices your demon for its buff, then summons a Felhunter; Shift = Imp, Ctrl = Voidwalker, Alt = Succubus."
```

**Waarom:**
- GEMETEN (Wowhead Forever-tooltip 18788, 12-12-2026): de buff duurt 2 uur, maar *"The effect is canceled if any Demon is summoned."*
- GEMETEN (Wowhead Forever-tooltip 425464 Demonic Pact, 12-12-2026): pas met het talent Demonic Pact geldt dit:
  - *"Your Demonic Sacrifice effect is no longer cancelled by summoning a different Demon pet."*
  - *"Resummoning the sacrificed pet will still cancel the effect."*
- GEMETEN (DB2 TraitDefinition 135421, 12-12-2026): Demonic Pact 425464 is een talent.
- GEMETEN (code): MH weet dit zelf al. De "Doe dit nu"-rij `ForeverHowToPlay.lua:2987` vraagt `needs = 425464`. De tekst `enUS.lua:9243` (FHOWTO_EARLY_DSAC_FMT) zegt: "then summon a different one: with %s the buff stays 2 hours".
- GEMETEN (code): de macro en de macrotekst controleren dat niet.
  - De macro wordt aangeboden vanaf level 20 en vraagt alleen Demonic Sacrifice (18788).
  - De tekst noemt Demonic Pact niet.
- AFGELEID: wat er misgaat.
  - Zonder Demonic Pact roept de macro een demon op, en dat zet de 2-uursbuff meteen weer uit.
  - Met Demonic Pact gaat het ook mis als je de Felhunter offert en zonder toets drukt. Dan roept de macro weer een Felhunter op: de demon die je net offerde. Ook dan is de buff weg.
  - Of de oproep in dezelfde druk start of pas bij de tweede druk, maakt niet uit. Demonic Sacrifice heeft geen rij in SpellCooldowns of SpellCategories, dus waarschijnlijk geen GCD (dat laatste is AFGELEID). In beide gevallen is de buff weg.
- Niet gemeten: op welk level Demonic Pact te halen is. De TraitCond-keten heb ik niet tot het eind gelopen.

**Voorstel:** kies één van deze drie.
- (a) Bied de macro pas aan als 425464 bekend is, net als de "Doe dit nu"-rij. Zet in de tekst: "needs the talent Demonic Pact; pick a different demon than the one you sacrificed".
- (b) Haal de oproep-regel weg. Dan offert de macro alleen.
- (c) Zet de oproep achter een toets.

Laat de tekst daarna precies zeggen wat de macro doet.

## 2. FOUT: in het blok staat dat Amplify Curse elke curse of bane 50% sterker maakt

**Waar:** `Modules/ForeverBlock_Warlock.lua:127` (keys12, SHIFT-Q)

**Oude tekst:**
```
{ base = "Amplify Curse", why = "second cooldown: next curse or bane 50% stronger (talent)" }
```

**Waarom:**
- GEMETEN (Wowhead Forever-tooltip 18288, 12-12-2026):
  - *"Increases the effect of your next Curse of Weakness or Bane of Agony by 50%, or your next Curse of Exhaustion by 20%. Lasts 30 sec."*
  - De cooldown is 3 minuten.
- AFGELEID: de tekst belooft dus te veel.
  - Curse of the Elements, Curse of Recklessness, Curse of Tongues, Bane of Havoc en Bane of Doom staan niet in de tooltip.
  - Curse of Exhaustion krijgt maar 20%.

**Voorstel:** "second cooldown: your next Curse of Weakness or Bane of Agony 50% stronger, Curse of Exhaustion 20% (talent)".

## 3. TWIJFEL: de Fear-macro zegt dat je demon altijd eerst terugkomt

**Waar:**
- `Locales/enUS.lua:6126` (FMAC_C_WARLOCK_FEAR)
- `Modules/ForeverMacros.lua:486-487`

**Oude code en tekst:**
```
tpl = "#showtooltip\n/petfollow [nomod,@mouseover,noexists]\n/cast [mod:ctrl,@mouseover,harm,nodead][mod:ctrl] {710}; [@mouseover,harm,nodead][] {5782}"
"Fears the enemy under your mouse, else your target (your demon comes back first); Ctrl = Banish instead."
```

**Waarom:**
- AFGELEID (uit de macro-condities): `/petfollow [nomod,@mouseover,noexists]` werkt alleen als je geen toets ingedrukt houdt en er niets onder je muis staat.
  - Fear op het doel onder je muis: de demon komt niet terug.
  - Ctrl (Banish): de demon komt ook niet terug.
- AFGELEID: de tekst tussen haakjes leest alsof het altijd gebeurt.
- Klein punt: Banish (710) komt pas op level 28 (GEMETEN, ForeverTrainerData). De macro komt al op level 8. Daaronder doet Ctrl gewoon niets; de macro breekt niet (AFGELEID).

**Voorstel:** "Fears the enemy under your mouse, else your target (when you fear your target, your demon comes back first); Ctrl = Banish instead (from 28)."

## 4. TWIJFEL: bij de Summon-macro staat niet dat Fel Domination een talent is

**Waar:**
- `Locales/enUS.lua:6130` (FMAC_C_WARLOCK_SUMMON)
- `Modules/ForeverMacros.lua:494-495`

**Oude tekst:** "Summons your Imp; Shift = Voidwalker, Ctrl = Succubus, Alt = Felhunter. In combat it uses Fel Domination too."

**Waarom:**
- GEMETEN (DB2 TraitCond, 12-12-2026): Fel Domination 18708 is een talent. Er moeten eerst 15 punten in, dus het kan vanaf level 25 (het level is AFGELEID).
- GEMETEN (tooltip 18708): de cooldown is 5 minuten.
- GEMETEN (DB2): Fel Domination heeft geen GCD (StartRecoveryTime 0, StartRecoveryCategory 0). In dezelfde druk werkt het dus wel.
- AFGELEID: wie het talent niet heeft, leest dat de macro iets doet wat hij niet doet. Er breekt niets.

**Voorstel:** "In combat it uses Fel Domination too (talent, from 25)."

## 5. TWIJFEL: Summon en Demon Sac gebruiken dezelfde toetsen voor verschillende demonen

**Waar:**
- `Locales/enUS.lua:6130` en `:6054`
- `Modules/ForeverMacros.lua:495` en `:799`

**Oude code:**

| Macro | Zonder toets | Shift | Ctrl | Alt |
|---|---|---|---|---|
| Summon | Imp | Voidwalker | Succubus | Felhunter |
| Demon Sac | Felhunter | Imp | Voidwalker | Succubus |

**Waarom:** AFGELEID. Een speler die beide macro's gebruikt, moet twee indelingen onthouden. Dat leidt snel tot de verkeerde demon. Bij Demon Sac kost dat de buff (zie punt 1).

**Voorstel:** geef Demon Sac dezelfde indeling als Summon, of leg het verschil kort uit. Rob kiest.

---

## Klopt

- Alle spell-id's in de Warlock-macro's bestaan in Forever, met de goede naam (GEMETEN, DB2 SpellName, 12-12-2026):
  - 686, 688, 691, 693, 697, 702, 704, 710, 712, 713, 755, 980, 5676, 5782, 6201
  - 6358, 7812, 2947, 19244, 17877, 18223, 18265, 18288, 18708, 18788
  - 1225228, 1316697, 440892, 1293817, 412758
- De talent-levels in de macro's kloppen (GEMETEN via TraitCond; level = punten + 10, AFGELEID):
  - Curse of Exhaustion 25
  - Siphon Life 30
  - Demonic Sacrifice 20
  - Bane of Havoc 30
  - Shadowburn 20
  - Conflagrate 25
- Andere talenten, gemeten op dezelfde manier:
  - Amplify Curse 20
  - Fel Domination 25
  - Wrack 40
  - Incinerate 40
- **Exhaustion-macro:** Amplify Curse heeft geen GCD (GEMETEN: StartRecoveryTime 0, categorie 0). `/cast {18288}` en `/cast {18223}` werken dus in één druk. Staat Amplify op cooldown, dan faalt alleen die regel (AFGELEID).
- **Channels:** Ctrl = Wrack is een talent (level 40, GEMETEN). De tekst zegt "(talent)". Op een laag level doet Ctrl niets; er breekt niets (AFGELEID).
- **Curses:** Shift (704) en Ctrl (440892) breken niet op een laag level (AFGELEID).
- **Shadowburn:** de tekst "a kill with it gives you a Soul Shard" en keys12 "the shard comes back if it kills" kloppen. GEMETEN in de tooltip: de Soul Shard als reagent, en een shard terug als het doel binnen 8 sec sterft.
- **Bane of Havoc:** de tekst klopt. GEMETEN in de tooltip: 15% van je schade op andere doelen gaat ook naar dit doel.
- **Demonic Sacrifice:** de buff duurt 2 uur (GEMETEN). Dat klopt met keys12 SHIFT-C "trade your demon for a 2-hour buff (talent)".
- **"Doe dit nu", FHOWTO_EARLY_DSAC_FMT** (`enUS.lua:9243` en `ForeverHowToPlay.lua:2987`): klopt met de Demonic Pact-tooltip (GEMETEN). De rij vraagt het talent ook netjes.
- **Fel Domination in keys12 CTRL-Q:** "your next summon is fast and cheap" klopt. GEMETEN: 6 sec sneller, 50% minder mana.
- **Healthstone-knop van het blok** (`ForeverBlock_Warlock.lua:37-48`): `need` is de clientnaam. `First()` in `ForeverBlock.lua:370-388` geeft `ClientName(...)` terug, dus `/cast <naam>` klopt (GEMETEN in de code).
- **STONES-lijst zonder de kopieën 19004-19013:** geen breuk. Improved Healthstone (18692 en 18693) heeft geen TraitDefinition-rij in Forever (GEMETEN; de positieve controle 18288 gaf wel een rij). Het is dus geen Forever-talent (AFGELEID).
- **Code-controle** (alleen de code gelezen, de bronnen niet opnieuw gemeten):
  - de volgorde van SOULSTONES;
  - de Warlock-AoE-rijen (`ForeverHowToPlay.lua:2649-2658`).

## Niet nagekeken

- Op welk level Demonic Pact (425464) te halen is. De TraitCond-keten heb ik niet afgemaakt.
- In het blok:
  - Bane of Doom "a big hit after 60 s (level 60)" (`ForeverBlock_Warlock.lua:143`);
  - Inferno "needs an Infernal Stone" (`:145`);
  - Shadow Trance (`:106`);
  - wat Soul Fire kost aan Soul Shards (`:115`; level 48 is wel GEMETEN in de trainerdata).
- Demon Button: wat de Incubus doet, en vanaf welk level de Imp Fire Shield heeft.
- De andere Warlock-rijen in "Doe dit nu" (SHARD, TRANCE, SBURN, DECIM, LIFETAP, COIL en de rest): alleen gelezen, niet gemeten.
- `Modules/ForeverBuffs.lua`: alleen gegrept (Demon Armor/Demon Skin, Incubus 713 op level 20, het pet-advies). De logica heb ik niet in detail gelezen.
- De bronnen achter de AoE-volgorde (ForeverDB, Mobalytics, Warcraft Tavern).
