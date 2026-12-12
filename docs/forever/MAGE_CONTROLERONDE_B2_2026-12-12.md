# Mage-controleronde Forever, ronde B, stuk 2 (toetsen, macro's, "Doe dit nu", buffs)

Datum: 12 dec 2026. Onafhankelijk gedaan: geen andere MAGE_CONTROLERONDE-rapporten gelezen. Geen code veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346**, via `tools/gamedata.py` (voordeur `_probe.py`), gelezen op 12 dec 2026.
  Tabellen: SpellName, SpellLevels, SpellCooldowns, SpellCategories, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
- Forever-tooltips (nether.wowhead.com/forever, via gamedata), gelezen op 12 dec 2026.
- `Modules/ForeverTrainerData.lua` (trainer-levels Mage, regels 349-517).
- Talent-level = 10 + punten uit TraitCond.SpentAmountRequired. Dat is AFGELEID (zelfde regel als de
  opmerking in ForeverMacros.lua r.635-636).

**Telling: FOUT 3, TWIJFEL 5**

---

## FOUT

### FOUT 1: Ice Lance-macro: Ctrl = Cone of Cold, maar die komt pas op 26

- **Waar:** `Modules/ForeverMacros.lua:765` (rij `icelance`, `level = 20`) en `Locales/enUS.lua:6049`.
- **Oude code/tekst:** `/stopcasting /cast [mod:shift] {2136}; [mod:ctrl] {120}; {1312002}`, rij aan vanaf level 20.
  Tekst: "Stops your cast for Ice Lance (more damage to frozen enemies); Shift = Fire Blast, Ctrl = Cone of Cold."
- **Waarom:**
  - Ice Lance is een talent met 10 punten nodig, dus level 20. GEMETEN: TraitCond 43475 (Forever DB2 71346);
    +10 = AFGELEID. Dat klopt met `level = 20`.
  - Cone of Cold (120) heeft BaseLevel **26**. GEMETEN: SpellLevels, Forever DB2 71346. Trainer ook 26:
    GEMETEN `ForeverTrainerData.lua:399`.
  - Dus van level 20 t/m 25 doet Ctrl niets. De tekst zegt dat niet. Bij Frost Nova (enUS 6123) zegt de addon
    wél "(from level 20)" voor zo'n later deel. Hier mist dat. AFGELEID.
  - Shift = Fire Blast (2136) is level 6. GEMETEN SpellLevels. Dat is OK.
- **Voorstel:** tekst wordt "... Shift = Fire Blast, Ctrl = Cone of Cold (from level 26)." Macro mag blijven.

### FOUT 2: Ice Block-macro: Shift = Cold Snap, maar Cold Snap komt pas op 30

- **Waar:** `Modules/ForeverMacros.lua:763` (rij `iceblock`, `level = 25`) en `Locales/enUS.lua:6048`.
- **Oude code/tekst:** `#showtooltip [mod:shift] {12472}; {11958}` / `/stopcasting` / `/cancelaura {11958}` /
  `/cast [mod:shift] {12472}; {11958}`. Tekst: "Ice Block; press again to break it early. Shift = Cold Snap, so
  Ice Block is ready again."
- **Waarom:**
  - Ice Block (11958): talent, 15 punten, dus level 25. GEMETEN TraitCond 43474; +10 AFGELEID. Klopt met de rij.
  - Cold Snap (12472): talent, **20 punten**, dus level **30**. GEMETEN TraitCond 43473 (Forever DB2 71346);
    +10 AFGELEID. Cold Snap is ook een los talent: je kunt Ice Block hebben zonder Cold Snap. AFGELEID.
  - Dus van 25 t/m 29 (en voor wie Cold Snap overslaat) doet Shift niets, terwijl de tekst het belooft.
  - Wat de tekst over Cold Snap zegt klopt wel: tooltip "Finishes the remaining cooldown on all your other Frost
    spells", 10 min. GEMETEN tooltip 12 dec 2026. Cold Snap is buiten de GCD (StartRecoveryTime 0). GEMETEN
    SpellCooldowns.
- **Voorstel:** tekst wordt "... Shift = Cold Snap (Frost talent, from level 30), so Ice Block is ready again."

### FOUT 3: Arcane Wrath-macro belooft "instant", maar Presence of Mind komt pas op 30 en Arcane Power op 40

- **Waar:** `Modules/ForeverMacros.lua:753` (rij `arcanewrath`, `level = 25`) en `Locales/enUS.lua:6044`.
- **Oude code/tekst:** `/stopcasting` / `/use [mod:shift] 13` / `/use [mod:shift] 14` / `/cast [mod:shift] {12042}` /
  `/cast {12043}` / `/cast {1326079}`. Tekst: "Presence of Mind for an instant Arcane Wrath; hold Shift to add both
  trinkets and Arcane Power."
- **Waarom:**
  - Arcane Wrath (1326079): talent, 15 punten, dus 25. GEMETEN TraitCond 43461; +10 AFGELEID. Tooltip: 3,5 s cast,
    6 s cooldown, "Requires level 25". GEMETEN tooltip 12 dec 2026.
  - Presence of Mind (12043): talent, **20 punten**, dus **30**. GEMETEN TraitCond 43460; +10 AFGELEID.
  - Arcane Power (12042): talent, **30 punten**, dus **40**. GEMETEN TraitCond 43463; +10 AFGELEID.
  - Dus van 25 t/m 29 is er geen Presence of Mind: Arcane Wrath is dan een gewone cast van 3,5 s, niet "instant".
    Van 25 t/m 39 doet Shift geen Arcane Power. De rij gaat toch al aan op 25. AFGELEID uit de cijfers hierboven.
  - Presence of Mind en Arcane Power zijn buiten de GCD (StartRecoveryTime 0), dus in één druk samen met Arcane
    Wrath werkt het wél zodra je ze hebt. GEMETEN SpellCooldowns.
- **Voorstel:** kies één van twee.
  1. Rij pas aan als je Presence of Mind kent (net als andere rijen een `need` op 12043 / level 30), of
  2. tekst wordt "Presence of Mind (talent, from 30) for an instant Arcane Wrath; hold Shift to add both trinkets
     and Arcane Power (talent, from 40)."

---

## TWIJFEL

### TWIJFEL 1: Arcane Wrath-macro breekt zijn eigen cast af bij twee keer drukken

- **Waar:** `Modules/ForeverMacros.lua:753` (rij `arcanewrath`), eerste regel `/stopcasting`.
- **Waarom:** Arcane Wrath heeft 3,5 s cast (GEMETEN tooltip). Presence of Mind heeft 3 min cooldown (GEMETEN
  SpellCooldowns). Dus bijna altijd is Arcane Wrath géén instant. Druk je tijdens de cast nog een keer, dan stopt
  `/stopcasting` je eigen Arcane Wrath en begint hij opnieuw. Wie de toets vaak indrukt, maakt hem nooit af.
  AFGELEID, niet in het spel getest.
- **Voorstel:** in het spel testen. Als het klopt: `/stopcasting` weg, of alleen `[nochanneling]`/een andere
  voorwaarde, of in de tekst zeggen "press once".

### TWIJFEL 2: "Doe dit nu"-houd-lijst noemt Ice Armor, ook als je Mage Armor gebruikt

- **Waar:** `Modules/ForeverHowToPlay.lua:3093` (`MAGE = { { "Ice Armor", "Frost Armor" }, ... }`) met de lus op
  r.4085-4087; vergelijk `Modules/ForeverBuffs.lua:38-40` (keuze Ice Armor / Frost Armor / **Mage Armor**).
- **Waarom:** de lus pakt de eerste bekende spell uit de groep (code gelezen). Mage Armor staat niet in de groep.
  Een Mage met Mage Armor (trainer 34, GEMETEN `ForeverTrainerData.lua:426`) kent ook Ice Armor (trainer 30,
  GEMETEN r.415). Dan zegt "Doe dit nu" "houd Ice Armor op", terwijl de buff-check Mage Armor goed rekent.
  Wat de speler precies ziet heb ik niet in het spel gezien. AFGELEID.
- **Voorstel:** groep wordt `{ "Ice Armor", "Frost Armor", "Mage Armor" }` met dezelfde keuze als ForeverBuffs
  (de gekozen armor), of de buff-keuze `mageArmor` hier ook gebruiken.

### TWIJFEL 3: Ice Barrier-macro: Shift = Cold Snap is een ander talent

- **Waar:** `Modules/ForeverMacros.lua:767` (rij `icebarrier`, `level = 40`) en `Locales/enUS.lua:6050`.
- **Waarom:** Ice Barrier 30 punten, dus 40 (GEMETEN TraitCond 43471); Cold Snap 20 punten, dus 30 (GEMETEN
  TraitCond 43473). Op 40 heeft een Frost-mage Cold Snap bijna zeker, maar het is een los talent. Of Cold Snap
  verplicht vóór Ice Barrier zit, heb ik niet nagekeken. AFGELEID.
- **Voorstel:** tekst "hold Shift to Cold Snap first (if you have it)", of laten zoals het is als blijkt dat
  Cold Snap verplicht is.

### TWIJFEL 4: 12x4-blok heeft geen toets voor armor en Arcane Intellect

- **Waar:** `Modules/ForeverBlock_Mage.lua:82-119` (`keys12`), vergelijk r.56 en r.60 (`keys`: SHIFT-Z armor,
  SHIFT-X Intellect/Brilliance).
- **Waarom:** in `keys12` zijn SHIFT-Z en SHIFT-X Frost Ward en Fire Ward. Ice/Frost Armor, Arcane Intellect en
  Arcane Brilliance staan nergens in `keys12` en ook niet in `toBlockD` (alleen Mage Armor staat daar, r.67).
  Of de 12x4-motor ze zelf naar blok D zet, heb ik niet nagekeken. Code gelezen; gevolg AFGELEID.
- **Voorstel:** nakijken in ForeverBlock.lua wat er met een spell gebeurt die in `keys` staat maar niet in `keys12`.
  Zo nodig "Ice Armor", "Frost Armor", "Arcane Intellect", "Arcane Brilliance" in `toBlockD` voor 12x4.

### TWIJFEL 5: CTRL-4 Arcane Wrath "after Arcane Blast"

- **Waar:** `Modules/ForeverBlock_Mage.lua:115`.
- **Oude tekst:** "Arcane talent hit; after Arcane Blast or Presence of Mind".
- **Waarom:** de tooltip van Arcane Wrath (GEMETEN 12 dec 2026) noemt 3,5 s cast en 6 s cooldown. Ik zag daar geen
  band met Arcane Blast. "Na Presence of Mind" past wel (dan instant). "Na Arcane Blast" heb ik niet kunnen
  bevestigen. Geen bewijs dat het fout is: lege zoekactie bewijst niets.
- **Voorstel:** nakijken met de tooltip van Arcane Blast (400574) en Arcane Wrath; anders "after Presence of Mind".

---

## Nagekeken en OK

- **Klasse-rijen ForeverMacros:** Counterspell 24, Polymorph 8, Frost Nova 10, Remove Lesser Curse 18, Frostbolt 4,
  Arcane Intellect 1, Conjure Mana Agate 28. GEMETEN SpellLevels (DB2 71346) en ForeverTrainerData.
- **Frost Nova Ctrl = Blink "(from level 20)"** klopt: Blink 20, geen talent. GEMETEN SpellLevels + trainer r.375.
- **Mana-gem Ctrl = Evocation** (rij 28): Evocation trainer 20, geen talent; 8 s channel, 8 min cd. GEMETEN.
- **Arcane Intellect Ctrl = Arcane Brilliance "level 56, needs Arcane Powder"**: GEMETEN tooltip (req 56,
  reagent Arcane Powder).
- **Spec-rijen levels:** Arcane Blast 20, Pyroblast 20, Ice Lance 20 (10 pnt); Ice Block 25, Arcane Wrath 25
  (15 pnt); Blast Wave 30 (20 pnt); Combustion 40, Arcane Power 40, Ice Barrier 40 (30 pnt). GEMETEN TraitCond.
- **Arcane Blast-rij** (Shift Arcane Missiles 8, Ctrl Frostbolt 4): alles vóór 20. GEMETEN SpellLevels.
- **Pyro-opener** (Fireball 1) en **Combustion Shift = Scorch** (22 < 40): OK. GEMETEN.
- **Macro's met twee spells in één druk** (Combustion+Fireball, Arcane Power+Arcane Blast, PoM+Arcane Wrath,
  Cold Snap+Ice Barrier/Ice Block): eerste spell is buiten de GCD. GEMETEN SpellCooldowns (StartRecoveryTime 0).
- **Fire Blast** level 6 en 8 s cooldown (ForeverBlock_Mage r.88-89). GEMETEN.
- **Ice Lance deelt cooldown met Fire Blast** (r.93): beide Category 19. GEMETEN SpellCategories.
- **Fire Ward deelt cooldown met Frost Ward** (r.108): beide Category 56. GEMETEN. Fire Ward 30 s (FHOWTO_WARD_FIRE)
  GEMETEN tooltip.
- **Cold Snap "resets your other Frost cooldowns"** (r.109, FHOWTO_COLDSNAP): GEMETEN tooltip.
- **Dampen Magic 10 min, ook minder heal** (FHOWTO_DAMPEN): GEMETEN tooltip.
- **Frostfire Bolt (40)** (r.114): trainer 40, id 401502. GEMETEN ForeverTrainerData r.445.
- **Ice Lance-tekst "more damage to frozen enemies"**: tooltip 300% tegen Frozen. GEMETEN.
- **"Doe dit nu" volgorde:** Scorch na Fireball (22), Cone of Cold 26, Ice Lance na Fire Blast: levels kloppen.
  GEMETEN SpellLevels.
- **KEEP_ALWAYS Ice Barrier**: alleen te kennen via het Frost-talent. GEMETEN TraitCond 43471.

## Niet nagekeken

- Missile Barrage (r.86) en Heating Up (r.100) in DB2: mijn probe-job is door een andere helper opgepakt; niet
  opnieuw gedraaid.
- Conjure-gem spell-ids 10054/10053/3552 en gem item-ids 8008/8007/5513/5514 in DB2 (alleen trainer-namen gezien).
- Tooltiptekst van Presence of Mind; spell-school van Ice Block en Ice Barrier.
- "A Mage has no stun" (r.96) en "No forms (DB2 70790)" (r.8).
- AoE-banden en tactiek in ForeverHowToPlay r.2638-2648; Mana Shield-tekst; Polymorph-diersoorten (FHOWTO_SHEEP).
- Of `/cast` van een onbekende spell in een macro een rode foutmelding geeft (bij FOUT 1-3).
- Niets in het spel getest.
