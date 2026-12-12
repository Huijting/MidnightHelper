# Mage-controleronde Forever, ronde A, stuk 2 (keys, macro's, "Doe dit nu", buffs)

Datum: 12 dec 2026. Alleen gelezen, niets aan de code veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346**, via de voordeur (`tools/_probe.py` + `gamedata db2 ... --game forever`), gemeten op 12 dec 2026.
  Tabellen: TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode,
  TraitNodeGroupXTraitCond, TraitCond, TraitEdge, Spell, SpellName, SpellLevels, SpellCooldowns,
  SpellCategories, SpellMisc, SpellDuration, SpellReagents.
- Trainer-levels: `Modules/ForeverTrainerData.lua`.
- Talent-level = `TraitCond.SpentAmountRequired` + 10 (tak 1112, Mage).

**Telling: FOUT 1, TWIJFEL 4**

---

## FOUT

### 1. Arcane Wrath-macro belooft "instant", maar Presence of Mind komt pas op 30

- **Waar:** `Modules/ForeverMacros.lua:753-754` (rij `arcanewrath`, `need = 1326079`, level 25) en
  `Locales/enUS.lua:6044` (`FMAC_S_MAGE_ARCANEWRATH`).
- **Oude code:**
  `"#showtooltip {1326079}\n/stopcasting\n/use [mod:shift] 13\n/use [mod:shift] 14\n/cast [mod:shift] {12042}\n/cast {12043}\n/cast {1326079}"`
- **Oude tekst:** "Presence of Mind for an instant Arcane Wrath; hold Shift to add both trinkets and Arcane Power."
- **Waarom:**
  - GEMETEN (DB2): Arcane Wrath 1326079 = talent, TraitCond 43461, spent 15, dus **level 25**. De rij-level 25 klopt.
  - GEMETEN (DB2): Presence of Mind 12043 = talent, TraitCond 43460, spent 20, dus **level 30**.
  - GEMETEN (DB2): Arcane Power 12042 = TraitCond 43463, spent 30, dus **level 40**.
  - GEMETEN (DB2 TraitEdge): Arcane Wrath (node 113627) hangt aan Arcane Blast (node 105806), niet aan Presence of Mind.
    Je kunt Arcane Wrath dus hebben zonder Presence of Mind.
  - AFGELEID: tussen level 25 en 29 staat de knop er al, maar `/cast Presence of Mind` doet niets.
    Arcane Wrath wordt dan gewoon met casttijd gecast. De belofte "instant" klopt dan niet.
  - AFGELEID: tussen 25 en 39 doet Shift ook geen Arcane Power. Dat kan pas vanaf 40.
  - AFGELEID (`FillTpl`, `ForeverMacros.lua:566-590`): een onbekende spell krijgt toch zijn naam in de macro. De regel
    `/cast Presence of Mind` staat er dus al wel in, voordat de speler de spell heeft.
- **Voorstel:**
  - Code: maak er een `tplFn` van. Laat `/cast {12043}` weg zolang 12043 niet bekend is. Laat ook de Shift-regels met
    {12042} weg zolang 12042 niet bekend is.
  - Of tekst: "Arcane Wrath. Vanaf 30 (talent Presence of Mind) wordt hij instant. Vanaf 40: houd Shift voor beide
    trinkets en Arcane Power."

---

## TWIJFEL

### 2. Ice Block-macro: Shift = Cold Snap, maar Cold Snap komt pas op 30

- **Waar:** `Modules/ForeverMacros.lua:763-764` (rij `iceblock`, `need = 11958`, level 25) en
  `Locales/enUS.lua:6048` (`FMAC_S_MAGE_ICEBLOCK`).
- **Oude code:**
  `"#showtooltip [mod:shift] {12472}; {11958}\n/stopcasting\n/cancelaura {11958}\n/cast [mod:shift] {12472}; {11958}"`
- **Oude tekst:** "Ice Block; press again to break it early. Shift = Cold Snap, so Ice Block is ready again."
- **Waarom:**
  - GEMETEN (DB2): Ice Block 11958 = TraitCond 43474, spent 15, dus **level 25**. Cold Snap 12472 = TraitCond 43473,
    spent 20, dus **level 30**.
  - GEMETEN (DB2 TraitEdge): Ice Block heeft geen pijl naar zich toe. Ice Block hangt dus niet aan Cold Snap.
  - GEMETEN (DB2 Spell): Cold Snap = "Finishes the remaining cooldown on all your other Frost spells". Ice Block is
    Frost (SpellMisc SchoolMask 16). Shift doet dus wel wat de tekst zegt, zodra je Cold Snap hebt.
  - AFGELEID: tussen 25 en 29 doet Shift niets. De tekst zegt niet dat Cold Snap later komt.
  - AFGELEID: met Shift loopt ook `/cancelaura Ice Block`. Shift tijdens Ice Block breekt het blok dus ook. Dat is
    waarschijnlijk zo bedoeld, maar de tekst zegt het niet.
- **Voorstel:** tekst: "Shift = Cold Snap (talent, vanaf 30), zodat Ice Block weer klaar is." Net als bij de Blink-noot
  "(from level 20)".

### 3. Ice Lance-macro: Ctrl = Cone of Cold, maar Cone of Cold komt pas op 26

- **Waar:** `Modules/ForeverMacros.lua:765-766` (rij `icelance`, `need = 1312002`, level 20) en
  `Locales/enUS.lua:6049` (`FMAC_S_MAGE_ICELANCE`).
- **Oude code:** `"#showtooltip {1312002}\n/stopcasting\n/cast [mod:shift] {2136}; [mod:ctrl] {120}; {1312002}"`
- **Oude tekst:** "Stops your cast for Ice Lance (more damage to frozen enemies); Shift = Fire Blast, Ctrl = Cone of Cold."
- **Waarom:**
  - GEMETEN (DB2): Ice Lance 1312002 = TraitCond 43475, spent 10, dus **level 20**. SpellLevels zegt ook 20.
  - GEMETEN (`ForeverTrainerData.lua`): Cone of Cold 120 = **level 26**. Fire Blast 2136 = level 6.
  - AFGELEID: tussen 20 en 25 doet Ctrl niets. Er staat geen level bij.
- **Voorstel:** tekst: "Ctrl = Cone of Cold (vanaf 26)."

### 4. Arcane Power-macro leunt op Arcane Blast, maar Arcane Power hangt niet aan Arcane Blast

- **Waar:** `Modules/ForeverMacros.lua:749-750` (rij `arcanepower`, `need = 12042`, level 40) en
  `Locales/enUS.lua:6042` (`FMAC_S_MAGE_ARCANEPOWER`).
- **Oude code:** `"#showtooltip {400574}\n/use 13\n/use 14\n/cast {12042}\n/cast [nochanneling] {400574}"`
- **Oude tekst:** "Burst: both trinkets and Arcane Power, then Arcane Blast; it never cuts off a channel."
- **Waarom:**
  - GEMETEN (DB2): Arcane Power 12042 = level 40. Arcane Blast 400574 = level 20. Beide talent.
  - GEMETEN (DB2 TraitEdge): Arcane Power (node 105798) hangt aan Presence of Mind (node 105801). Er is geen pijl van
    Arcane Blast naar Arcane Power of naar Presence of Mind.
  - GEMETEN (DB2 SpellCooldowns): Arcane Power heeft geen GCD (0). De macro werkt dus in één druk. Dat is goed.
  - AFGELEID: een Arcane Mage kan Arcane Power hebben zonder Arcane Blast. Dan toont de knop het icoon en de naam van
    een spell die hij niet heeft, en de laatste regel doet niets. Dit is wel onwaarschijnlijk, want Arcane Blast is
    de eerste Arcane-talent.
- **Voorstel:** `tplFn`: als 400574 niet bekend is, gebruik dan `#showtooltip {12042}` en laat de Arcane Blast-regel
  weg. Of zet `need = 400574` er als tweede eis bij. Laag belang.

### 5. "Houd je armor aan": Mage Armor ontbreekt in de lijst

- **Waar:** `Modules/ForeverHowToPlay.lua:3093` tegenover `Modules/ForeverBuffs.lua:38-41`.
- **Oude code:**
  - HowToPlay: `MAGE = { { "Ice Armor", "Frost Armor" }, { "Arcane Intellect", "Arcane Brilliance" }, { "Ice Barrier" } }`
  - Buffs: `{ choice = { "Ice Armor", "Frost Armor", "Mage Armor" }, key = "mageArmor" }`
- **Waarom:**
  - GEMETEN (`ForeverTrainerData.lua`): Frost Armor 7300 = level 10, Ice Armor 7302 = level 30, Mage Armor 6117 = level 34.
  - GEMETEN (code): de buff-wachter neemt Mage Armor als goede keuze. De regel "houd aan" in "Doe dit nu" kent alleen
    Ice Armor en Frost Armor.
  - AFGELEID: een Mage met Mage Armor aan (bijvoorbeeld Arcane, voor mana) krijgt in "Doe dit nu" toch de regel om Ice
    Armor aan te houden. De twee modules zeggen dan iets anders.
- **Voorstel:** zet Mage Armor erbij: `{ "Ice Armor", "Frost Armor", "Mage Armor" }`. Of kies per rol. Eerst kijken of de
  KEEP_ALWAYS-code (rond regel 4071-4102) een groep met drie namen goed aankan.

---

## Nagekeken en OK

Alles GEMETEN in Forever DB2 1.60.1.71346, tenzij er iets anders staat.

**Talent-levels kloppen met de rij-levels in `ForeverMacros.lua:749-768`:**
- Arcane Blast 400574 = 20.
- Arcane Wrath 1326079 = 25.
- Arcane Power 12042 = 40.
- Pyroblast 11366 = 20.
- Blast Wave 11113 = 30.
- Combustion 11129 = 40.
- Ice Lance 1312002 = 20.
- Ice Block 11958 = 25.
- Ice Barrier 11426 = 40.
- SpellLevels bevestigt 400574, 1312002, 11366 en 1326079.

**Ice Barrier-macro (767-768) en Shift = Cold Snap:**
- Ice Barrier hangt aan Cold Snap (TraitEdge 105766 naar 105762). Wie Ice Barrier heeft, heeft dus ook Cold Snap.
- Cold Snap heeft geen GCD.

**Combustion-macro (758-759) en Arcane Power-macro:**
- Combustion, Presence of Mind en Arcane Power hebben geen GCD (SpellCooldowns 0). "In één druk" klopt dus.
- Scorch 2948 = trainer 22, dus ruim vóór 40.

**Gedeelde cooldowns:**
- Fire Blast en Ice Lance delen 8 s (category cooldown 8000, SpellCategories 19). Dit klopt met keys12 regel 89 en 93
  en met de comment in HowToPlay regel 2749.
- Fire Ward en Frost Ward delen 30 s (Category 56). Ze duren 30 s (DurationIndex 9 = 30 s). Dit klopt met de
  FHOWTO-teksten voor de wards en met keys12 regel 108.

**Andere tekstclaims:**
- Dampen Magic duurt 10 minuten (DurationIndex 6 = 600 s) en "weakens heals": de beschrijving noemt ook healing spells.
- Mana Shield "with mana instead of health": de beschrijving zegt "draining mana instead".
- Blast Wave "slows": Dazed, minder snelheid.
- Ice Lance "more damage to frozen": "increased damage to Frozen targets".
- Cold Snap "resets your other Frost cooldowns": klopt met de beschrijving.
- Presence of Mind "next cast instant": klopt met de beschrijving.
- Arcane Power "more damage, more mana": klopt met de beschrijving.

**Arcane Brilliance 23028:**
- SpellLevels = 56. Reagent = item 17020 × 1. De naam "Arcane Powder" voor dat item heb ik niet gemeten (zie
  "Niet nagekeken").
- Beschrijving "party and raid".
- COVER_EQUIV `[23028] = 10157` laat ik voor stuk 1 (ranks).
- Arcane Intellect 1459 = level 1 en heeft geen reagent. Conjure Mana Gem (759) heeft geen reagent. Ter controle vond
  dezelfde run de reagent-rij van 23028 wel.

**Class-rijen in `ForeverMacros.lua` (trainer-levels):**
- Counterspell 2139 = 24.
- Polymorph 118 = 8.
- Frost Nova 122 = 10, met Ctrl = Blink 1953 "(from level 20)" = 20.
- Remove Lesser Curse 475 = 18. Beschrijving "Curse or Bane".
- Frostbolt 116 = 4 (ook `dirKeys[3]`, Block regel 144).
- Arcane Intellect = 1.
- Mana Gem 759 = 28, met Ctrl = Evocation 12051 = 20.

**Frostfire Bolt:** trainer level 40 (`ForeverTrainerData.lua:445`, id 401502). De keys12-tekst op Ctrl-3, "(40)", klopt.

**Missile Barrage en Heating Up:** beide bestaan als Forever-talent (TraitDefinition 135339 voor 400588 en 135316 voor
400624).

**Keys12 regel 102 (Shift-Q, "beside Arcane Power"):** Shift-Q ligt naast Q, en Q is Arcane Power. De tekst is dus
goed te lezen. Geen punt.

**Keys12 regel 90 en 95 ("talent, 40"):** klopt voor Arcane Power, Combustion en Ice Barrier.

**Ice Barrier in de "houd aan"-regel (HowToPlay 3093):** die regel verschijnt pas als Ice Barrier bekend is. Dat is
AFGELEID uit `K(en)` = `now.byEn[en]` bij regel 4071 en verder.

---

## Niet nagekeken

- **Heating Up en Missile Barrage, de precieze tooltip.** Mijn DB2-job hiervoor werd door een andere helper vervangen en
  niet uitgevoerd.
  - Het gaat om keys12 regel 86 ("press it at once when Missile Barrage lights") en regel 100 ("Heating Up spender").
  - `ForeverHowToPlay.lua:684` beschrijft Heating Up als stapels die Pyroblast sneller maken. Dan klopt "spender"
    waarschijnlijk, maar dat heb ik niet zelf in DB2 gezien.
- Of Missile Barrage en Heating Up echt in tak 1112 zitten. Dat is AFGELEID uit de id-reeks.
- Frostbolt Rank 1 (Shift in de Frostbolt-rij): casttijd en mana, en dus de tekst "cheap and quick slow".
- De AoE-tellingen (min) in `ForeverHowToPlay.lua:2638-2648`.
- Welke creature types Polymorph pakt.
- Node 105784, de eis voor Combustion. HowToPlay regel 686 noemt Critical Mass, maar dat heb ik niet gemeten.
- Wat `/cast <onbekende spell>` in het spel echt doet: een foutmelding, of stil.
- De itemnaam van reagent 17020 ("Arcane Powder").
- De ranks van Arcane Brilliance en Arcane Intellect, en COVER_EQUIV. Dat hoort bij stuk 1.
