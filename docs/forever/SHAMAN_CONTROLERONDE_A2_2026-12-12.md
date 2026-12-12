# Shaman-controleronde Forever, ronde A, stuk 2 (12 dec 2026)

## Wat en bronnen

**Wat:** de toetsen, macro's, "Doe dit nu" en de buffs voor de Shaman op WoW Forever (level 1-60).
- `Modules/ForeverMacros.lua`: het SHAMAN-deel (r.476-485, 561-562, 579-580, 756-779).
- `Locales/enUS.lua`: `FMAC_S_SHAMAN_*` (r.6033-6041) en `FMAC_C_SHAMAN_*` (r.6116-6120, 6160, 6167).
- `Modules/ForeverBlock_Shaman.lua`: het hele bestand.
- `Modules/ForeverHowToPlay.lua`: r.2629-2637, 2908-2938, 3076 en 3089, plus de `FHOWTO_EARLY_*`-teksten in enUS die daarbij horen.
- `Modules/ForeverBuffs.lua` r.57 en `Modules/MissingBuffData.lua` r.62.

**Bronnen:** alle spel-data komt uit wago DB2 `--game forever`, build **1.60.1.71346**, enUS. Gemeten op 12 dec 2026 via
`tools/gamedata.py`, door de voordeur.
- Gebruikte tabellen: SpellName, SpellLevels, SpellCategories, SpellCooldowns, SpellEffect, SpellMisc, SpellDuration,
  SpellAuraOptions en de beschrijvingen.
- Talenten via de keten TraitDefinition → TraitNodeEntry → TraitNodeXTraitNodeEntry → TraitNodeGroupXTraitNode →
  TraitNodeGroupXTraitCond → TraitCond.
- Talent-level = SpentAmountRequired + 10.
- Trainer-levels uit `Modules/ForeverTrainerData.lua` (SHAMAN, r.993-1147), vergeleken met SpellLevels.BaseLevel.

**Telling: FOUT 0, TWIJFEL 2**

---

## TWIJFEL 1: Riptide-tekst zegt "your next Chain Heal"

- **Waar:** `Locales/enUS.lua:6040` (`FMAC_S_SHAMAN_RIPTIDE`). De macro staat in `Modules/ForeverMacros.lua`:
  `/cast [@mouseover,help,nodead][help,nodead][@player] {408521}`.
- **Oude tekst:** "Riptide on the friend under your mouse, else your target, else you; your next Chain Heal on them heals more."
- **Waarom:**
  - GEMETEN (DB2 forever 1.60.1.71346): 408521 Riptide heeft effect 2 = aura 4 met waarde 25. De beschrijving zegt dat
    je Chain Heal die direct op dat doel wordt gecast 25% meer heelt.
  - GEMETEN: Riptide duurt 15 s (SpellDuration) en heeft een cooldown van 12 s (SpellCooldowns 12000).
  - GEMETEN: het doel is "mouseover, dan target, dan jezelf". Dat klopt met de macro.
  - AFGELEID: de bron noemt geen "next", en zegt ook niet dat de bonus na één Chain Heal opgaat. Volgens de beschrijving
    geldt de bonus zolang Riptide op het doel staat. "Your next Chain Heal" kan dus te krap zijn. Ik heb dit niet in het
    spel gezien; de server kan het anders doen.
- **Voorstel:** "Riptide on the friend under your mouse, else your target, else you; while it lasts, your Chain Heal on
  them heals more." Laat Rob het in het spel nakijken (twee Chain Heals binnen 15 s op hetzelfde doel). Na de
  wijziging moet `check_drift` draaien.

## TWIJFEL 2: Fire Nova-tekst zegt "Shift = drop a Searing Totem first"

- **Waar:** `Locales/enUS.lua:6120` (`FMAC_C_SHAMAN_FIRENOVA`). De macro staat in `Modules/ForeverMacros.lua`:
  `/cast [mod:shift] {3599}; {408341}`.
- **Oude tekst:** "Fire Nova around your Fire totem; Shift = drop a Searing Totem first."
- **Waarom:**
  - GEMETEN (de MH-code): met Shift cast de macro alleen 3599 Searing Totem. Zonder Shift cast hij 408341 Fire Nova.
    Met Shift komt er dus geen Fire Nova achteraan. Je moet nog een keer drukken, zonder Shift.
  - GEMETEN (DB2): de beschrijving van 408341 Fire Nova zegt dat hij vuurschade doet rond je actieve Fire-totem. Zonder
    totem doet hij dus niets. Daarom staat "first" er.
  - GEMETEN (DB2): 408341 heeft een cooldown van 10 s (10000) en BaseLevel 12. 3599 heeft geen cooldown en BaseLevel 10.
  - AFGELEID: een speler kan "Shift = drop a Searing Totem first" lezen als "Shift doet eerst de totem en dan Fire Nova".
    Dat doet de macro niet. Het is een leesrisico, geen foute spelregel.
- **Voorstel:** "Fire Nova around your Fire totem (it needs one); Shift = drop a Searing Totem, then press again without
  Shift." Een andere optie: de tekst laten staan, want hij zegt niet echt dat het in één druk gaat. Daarom is dit een
  TWIJFEL en geen FOUT. Na de wijziging moet `check_drift` draaien.

---

## Nagemeten en goed

Alles hieronder is GEMETEN in DB2 forever 1.60.1.71346 (enUS, 12 dec 2026), tenzij er iets anders staat.

**Levels.** SpellLevels.BaseLevel klopt overal met ForeverTrainerData en met de "(from level X)"-teksten.
- 1: Lightning Bolt 403, Healing Wave 331, Rockbiter 8017.
- 4: Earth Shock 8042, Stoneskin 8071.
- 6: Earthbind 2484.
- 8: Lightning Shield 324, Stoneclaw 5730.
- 10: Flame Shock 8050, Searing Totem 3599.
- 12: Purge 370, Ancestral Spirit 2008, Fire Nova 408341.
- 16: Cure Poison 526.
- 18: Tremor 8143.
- 20: Frost Shock 8056, Ghost Wolf 2645, Totemic Recall 36936, Call of the Elements 66842, Lesser Healing Wave 8004
  (bijvoorbeeld "Lesser Healing Wave (from level 20)", r.6117).
- 22: Cure Disease 2870, Poison Cleansing 8166, Totemic Call 437009 (r.6118 "from level 22").
- 26: Magma 8190 (r.6167 "from level 26").
- 30: Windfury Weapon 8232, Grounding 8177.
- 32: Chain Lightning 421 (r.6034 "from level 32").
- 38: Disease Cleansing 8170.
- 40: Chain Heal 1064 (r.6039 "from level 40").
- 60: Flame Shock 29228 (in de `needs`-lijst, `ForeverHowToPlay.lua:2919`).

**Talent-levels.** Level = SpentAmountRequired + 10.
- Rage of the Farseer: 30 → 40.
- Lightning Mastery: 30 → 40.
- Riptide: 30 → 40. Rang 2 (1239242) zit op 50 bij de trainer.
- Nature's Swiftness: 20 → 30.
- Stormstrike: 15 → 25.
- Mana Tide: 15 → 25. Rang 2 zit op 38 bij de trainer.
- Water Shield 408510: 10 → 20.

**Gedeelde shock-cooldown.** Earth Shock 8042, Flame Shock 8050 en Frost Shock 8056 hebben alle drie SpellCategories
Category 19. Ook hebben ze alle drie CategoryRecoveryTime 6000. Dus één gedeelde cooldown van 6 s. Dat klopt met
`ForeverHowToPlay.lua:2910` en de shock-teksten.

**Alleen Earth Shock onderbreekt.** 8042 heeft effect 68 (interrupt). 8050 en 8056 hebben geen effect 68. Dat klopt met
r.6116 ("Stops your cast and Earth Shocks your focus…") en met de "Earth Shock op een caster"-regels.

**Cooldowns.**
- Lightning Mastery 16166: 120 s (2 min). Klopt met de opmerking op r.2911.
- Rage of the Farseer 425336: 180 s (3 min).
- Nature's Swiftness 16188: 180 s.
- Bij deze drie is StartRecovery 0. Ze gebruiken dus geen GCD, en daarom werkt "eerst dit, dan de spell" in één macro.
- Chain Lightning 421: 6 s, Category 85.
- Fire Nova 408341: 10 s.
- Riptide 408521: 12 s.
- Earthbind 2484: 15 s.
- Grounding 8177: 15 s.
- Stoneclaw 5730: 30 s.
- Healing Wave 17364 (de macro-rang): 8 s.
- Geen cooldown: Chain Heal 1064, Searing 3599, Magma 8190 en Tremor 8143.

**Duren (SpellMisc → SpellDuration).**
- Tremor, Poison Cleansing en Disease Cleansing: 300 s.
- Grounding en Earthbind: 45 s.
- Stoneclaw, Lightning Mastery en Riptide: 15 s.
- Flame Shock en Stormstrike: 12 s.
- Frost Shock: 8 s.
- Rage of the Farseer: 25 s.
- Mana Tide: 13 s.

**Totem-pulsen.**
- Tremor Totem Passive 8145 pulseert elke 4000 ms naar 8146. Dat klopt met "Tremor pulses every 4 s" (r.2926).
- 8179 (Grounding) pulseert elke 10000 ms. Dat klopt met "één spell per 10 s".
- 8167 (Poison Cleansing) en 8172 (Disease Cleansing) pulseren elke 5000 ms. Dat klopt met "1 per 5 s" (r.2933).

**Effecten die een tekst bevestigen.**
- Lightning Mastery 16166: aura 107 met -500 (0,5 s kortere cast) en aura 108 met -100. Dat past bij "faster Bolt, no
  Chain Lightning cooldown" (r.6033), en de beschrijving zegt hetzelfde.
- Rage of the Farseer 425336: aura 342 en 61, waarde 30. Volgens de beschrijving zijn dat snellere aanvallen. Klopt met
  r.6038 "(faster attacks)".
- Stormstrike: volgens de beschrijving doen je volgende Lightning Bolt, Chain Lightning en Earth Shock op het doel meer
  schade. Klopt met r.6036.
- Nature's Swiftness: volgens de beschrijving wordt de volgende Nature-spell instant. Klopt met r.6039.
- Chain Heal: volgens de beschrijving springt hij naar andere doelen. Klopt met r.6041.
- Ancestral Spirit: volgens de beschrijving niet in een gevecht. Klopt met r.6160.
- Totemic Recall: volgens de beschrijving haal je je totems weg. Totemic Call: ze verplaatsen naar jou. Klopt met r.6118.
- Call of the Elements: zet de totems van je totem-balk neer. Klopt met r.6118.
- Stoneclaw: taunt (volgens de beschrijving). Grounding: één spell per 10 s, geen area spells. Tremor: fear, charm en
  sleep. Cleansing-totems: 1 effect per 5 s. Fire Nova: rond je actieve Fire-totem.

**Namen.** Alle spell-ID's in het SHAMAN-deel van ForeverMacros en ForeverBlock_Shaman hebben in SpellName de naam die
MH gebruikt. Extra nagekeken: 408498 = Maelstrom Weapon, 408510 = Water Shield, 8145 = Tremor Totem Passive.

**Blok D.** Purge en Healing Stream Totem staan wel in `keys` en niet in `keys12` (`ForeverBlock_Shaman.lua`).
`ForeverBlock.lua` r.156-182 zet ze dan vanzelf in blok D. Dat klopt met `liveD = true` op `ForeverHowToPlay.lua:2930`.
(GEMETEN in de MH-code.)

**Buffs.** Op Forever geeft `ns.GetMissingBuffs` het resultaat van `ns.GetForeverMissingBuffs`
(`MissingBuff.lua` r.259-260). Daarom telt `ForeverBuffs.lua` r.57-61 op Forever, en `MissingBuffData.lua` r.62 niet.
De Shaman-rij in ForeverBuffs gebruikt geen spell-ID of level dat tegen de metingen hierboven ingaat. (GEMETEN in de
MH-code.)

**Macro-doelen.** In alle SHAMAN-macro's in ForeverMacros past de volgorde [@mouseover] → [target] → [@player] (of
focus) bij de tekst in enUS. (GEMETEN in de MH-code.)

---

## Niet gecontroleerd

Deze punten zijn niet gemeten. Ze zijn dus ook niet goedgekeurd.

- **Purge, aantal effecten per rang.** De beschrijving zegt "removing $m1 magic effects". De waarde van $m1 per rang
  heb ik niet opgehaald. r.6119 zegt "a magic buff" (één). Bij een hogere rang kan dat er meer zijn.
- **Stoneskin, "less damage from melee hits".** Het effect van 8071 heb ik niet nagemeten.
- **"It takes the place of / replaces your other Water/Earth totem"** (totem-slot). Dit is AFGELEID uit de gebruikelijke
  totem-regel (één totem per element). Ik heb het slot niet in DB2 gemeten. De code-opmerking op
  `ForeverHowToPlay.lua:2928` zegt "same Earth slot as Stoneskin (DB2)". Dat heb ik niet nagemeten.
- **Maelstrom Weapon 408498 als talent.** De naam is gemeten, maar het talent-level niet.
- **Fire Nova "two or more enemies"** (de situ-regel, `ForeverHowToPlay.lua:2938`) tegenover AOE min = 3 elders. Dat
  zijn twee verschillende regels. AFGELEID: geen tegenspraak, maar niet in het spel bekeken.
- **Mana-kosten** (SpellPower) van de shocks en heals. Niet gemeten, en MH noemt er in de gecontroleerde teksten ook geen.
- **De andere 6 talen.** Alleen enUS is gelezen. Of de vertalingen dezelfde bewering doen, is niet nagekeken.
