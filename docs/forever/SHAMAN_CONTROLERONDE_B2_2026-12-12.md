# Shaman-controleronde Forever, ronde B, stuk 2 (12 dec 2026)

**Wat:** onafhankelijke controle van de Shaman-teksten en -code voor WoW Forever (level 1-60):
toetsen, macro's, "Doe dit nu" en buffs.
Gelezen: `Modules/ForeverMacros.lua` (SHAMAN-rijen), `Locales/enUS.lua` (FMAC_C/S_SHAMAN_*, FHOWTO-sleutels),
`Modules/ForeverBlock_Shaman.lua`, `Modules/ForeverHowToPlay.lua` (r.2629-2637, 2914-2943, 3076, 3089),
`Modules/ForeverBuffs.lua` (r.57-61), `Modules/MissingBuffData.lua` (r.62-79).
Niets onder `docs/` gelezen. Geen code veranderd.

**Bronnen (build):** Blizzard DB2 via `tools/gamedata.py` (wago, `--game forever`), build **1.60.1.71346**,
gemeten op 12 dec 2026. Tabellen: SpellName, SpellCategories, SpellCooldowns, SpellMisc, SpellDuration,
Spell (beschrijving), TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, SkillLineAbility.
Trainer-levels: `Modules/ForeverTrainerData.lua` r.993-1122.
Talent-level = TraitCond.SpentAmountRequired + 10.

**Telling: FOUT 0, TWIJFEL 5**

---

## T1. Shift = Frost Shock werkt 6 seconden niet na een andere shock

- **Waar:**
  - `Modules/ForeverMacros.lua` r.761-762 (earthbind) en r.767-768 (shockswing).
  - `Locales/enUS.lua` r.6035 (FMAC_S_SHAMAN_EARTHBIND) en r.6037 (FMAC_S_SHAMAN_SHOCKSWING).
- **Oude tekst/code:**
  - shockswing: `/startattack\n/cast [mod:shift] {8056}; {8050}`.
    Tekst: "Flame Shock with auto-attack, so you keep swinging; hold Shift for Frost Shock (from level 20) to slow the enemy."
  - earthbind: `/cast [mod:shift,@mouseover,harm,nodead][mod:shift] {8056}; {2484}`.
    Tekst: "... Shift = Frost Shock (from level 20) on the enemy under your mouse, else target."
- **Waarom:**
  - GEMETEN (SpellCategories, 1.60.1.71346): Earth Shock 8042, Flame Shock 8050 en Frost Shock 8056 hebben
    allemaal Category 19.
  - GEMETEN (SpellCooldowns, 1.60.1.71346): CategoryRecoveryTime 6000 voor alle drie. Ze delen dus één cooldown
    van 6 seconden.
  - AFGELEID: in de shockswing-macro staan Flame Shock en Frost Shock op dezelfde knop. Druk je de knop zonder
    Shift (Flame Shock), dan doet Shift daarna 6 seconden niets. Een speler denkt dan dat de macro stuk is.
  - GEMETEN (in de code): `ForeverBlock_Shaman.lua` keys12 zegt bij Frost Shock wel "shares the shock cooldown".
    De macroteksten zeggen het niet.
- **Voorstel:** zet in beide teksten bij Frost Shock: "(shares the 6-second shock cooldown)".

## T2. Shift breekt je Lightning Bolt af, ook als Chain Lightning nog niet klaar is

- **Waar:**
  - `Modules/ForeverMacros.lua` boltchain-rij (r.~758-759).
  - `Locales/enUS.lua` r.6034 (FMAC_S_SHAMAN_BOLTCHAIN).
- **Oude tekst/code:**
  - Code: `/stopcasting [mod:shift]\n/cast [mod:shift] {421}; {403}`.
  - Tekst: "Lightning Bolt; hold Shift to stop your current cast and start Chain Lightning at once (from level 32)."
- **Waarom:**
  - GEMETEN (SpellCategories en SpellCooldowns, 1.60.1.71346): Chain Lightning 421 heeft Category 85 met
    6000 ms cooldown.
  - AFGELEID: `/stopcasting [mod:shift]` kijkt niet of Chain Lightning klaar is. Staat Chain Lightning nog op
    cooldown, dan breekt Shift je eigen Lightning Bolt af en komt er niets voor in de plaats. Je verliest de cast.
    Een macro kan niet "alleen stoppen als de spell klaar is". De code kan dat dus niet oplossen.
  - Met Lightning Mastery actief heeft Chain Lightning geen cooldown. Dat zegt de beschrijving van 16166
    (GEMETEN, Spell-beschrijving). In die 15 seconden is het probleem er niet.
- **Voorstel:** alleen de tekst aanvullen: "Use Shift only when Chain Lightning is ready (6-second cooldown)."

## T3. Riptide: "your next Chain Heal" staat niet in de spell-tekst

- **Waar:** `Locales/enUS.lua` r.6040 (FMAC_S_SHAMAN_RIPTIDE).
- **Oude tekst:** "Riptide on the friend under your mouse, else your target, else you; your next Chain Heal on them heals more."
- **Waarom:**
  - GEMETEN (Spell-beschrijving 408521, 1.60.1.71346): "Heals a friendly target for $o2 over $d, and increases
    the effectiveness of your Chain Heal casts directly on that target by $s3%." Daar staat "casts", meervoud.
    Er staat niet dat het effect na één Chain Heal opgaat.
  - GEMETEN (SpellMisc/SpellDuration): Riptide duurt 15 seconden (DurationIndex 8 = 15000 ms).
  - AFGELEID: volgens de spell-tekst geldt de bonus voor élke Chain Heal die direct op dat doel begint, zolang
    Riptide loopt, niet alleen voor de volgende. Of het spel de bonus toch na één keer weghaalt, is niet in de
    DB2 te zien.
- **Voorstel:** "...; your Chain Heals cast on them heal more while it lasts (15 seconds)."
  Of laat Rob het één keer in het spel bekijken.

## T4. "Eén druk = burst/instant" klopt alleen als de grote cooldown klaar is (laag)

- **Waar:**
  - `Modules/ForeverMacros.lua`: swiftwave (r.~773-775), lightmastery (r.~755-757), farseer (r.~770-771).
  - `Locales/enUS.lua` r.6039, r.6033, r.6038.
- **Oude tekst/code:**
  - swiftwave: `/cast {16188}\n/cast [...] {331}`. Tekst: "Nature's Swiftness, then an instant Healing Wave ..."
  - lightmastery: `/cast {16166}\n/cast [mod:shift] {421}; {403}`.
  - farseer: `/use 13\n/use 14\n/cast {425336}\n/cast {17364}`.
- **Waarom:**
  - GEMETEN (SpellCooldowns, 1.60.1.71346), cooldowns:
    - Nature's Swiftness 16188: RecoveryTime 180000 (3 min).
    - Lightning Mastery 16166: RecoveryTime 120000 (2 min).
    - Rage of the Farseer 425336: RecoveryTime 180000 (3 min).
  - GEMETEN (SpellCooldowns/SpellCategories): alle drie hebben StartRecoveryTime 0. Ze staan dus buiten de GCD.
    De macro kan ze daarom in één druk combineren. Dat klopt.
  - AFGELEID (gewoon macrogedrag): staat de grote cooldown nog, dan faalt de eerste `/cast` met een foutmelding.
    De tweede regel loopt dan wel. Je krijgt een gewone Healing Wave (niet instant) of een gewone Lightning Bolt.
    De tekst "an instant Healing Wave" klopt dus alleen als Nature's Swiftness klaar is.
- **Voorstel:** klein. Bijvoorbeeld "(instant only when Nature's Swiftness is ready, 3-minute cooldown)".
  Of zo laten: het is bekend macrogedrag.

## T5. Searing Totem rank 1 (3599) staat niet in de trainerlijst

- **Waar:**
  - `Modules/ForeverMacros.lua` firetotem (r.579-580, need 3599, level 10) en firenova (r.561-562, Shift = {3599}).
  - Mogelijk ook `ForeverBlock_Shaman.lua` toets 5 (Searing Totem).
- **Oude code:**
  - firetotem: `need = 3599, level = 10`, `/cast [mod:ctrl] {8190}; {3599}`.
- **Waarom:**
  - GEMETEN (`ForeverTrainerData.lua` r.993-1122): Searing Totem rank 2 (6363) staat er op level 20, met
    `req = { 3599 }`. Rank 1 (3599) staat er niet in.
  - GEMETEN (SkillLineAbility, 1.60.1.71346): 3599, 6363 en Magma 8190 hebben allemaal AcquireMethod 0.
    Deze tabel laat dus geen verschil zien tussen "trainer" en "quest". Het bewijst niets.
  - AFGELEID: in Classic komt Searing Totem rank 1 uit de Fire-totem-quest rond level 10, niet van de trainer.
    Als dat in Forever ook zo is, verwijst de rij misschien naar de trainer terwijl de speler een quest moet doen.
    Wat de rij precies toont als 3599 niet bekend is, heb ik niet nagelopen in de code.
  - GEMETEN (SpellMisc/SpellDuration): Searing Totem 3599 duurt 30 seconden (DurationIndex 9 = 30000 ms).
- **Voorstel:**
  - Nagaan (bouwchat of Rob in het spel) hoe een Forever-shaman Searing Totem rank 1 krijgt.
  - Is het een quest, laat de rij dan "quest" zeggen in plaats van "train". Of zet dat in de tekst.

---

## Nagemeten en goed

Alle punten GEMETEN, build 1.60.1.71346, 12 dec 2026.

- **Spell-namen:** alle 25 spell-ids in de macro's horen bij de juiste naam (SpellName).
- **Trainer-levels in de teksten** (ForeverTrainerData):
  - Earth Shock 4, Earthbind 6.
  - Purge, Fire Nova en Ancestral Spirit 12.
  - Frost Shock, Lesser Healing Wave, Call of the Elements en Totemic Recall 20.
  - Totemic Call 22, Magma Totem 26, Chain Lightning 32, Chain Heal 40.
- **Talent-levels** (TraitCond + 10):
  - Stormstrike 15+10 = 25 (cond 42798).
  - Nature's Swiftness 20+10 = 30 (cond 42809).
  - Rage of the Farseer 30+10 = 40 (cond 42795).
  - Riptide 30+10 = 40 (cond 42807).
  - Ze kloppen alle vier met `level` in de code.
- **Off-GCD:** Lightning Mastery, Nature's Swiftness en Rage of the Farseer hebben StartRecoveryTime 0.
  Stormstrike en Totemic Call hebben wel GCD (StartRecoveryCategory 133).
- **Spell-teksten** kloppen met de macroteksten, behalve T3:
  - Lightning Mastery: snellere Bolt, geen cooldown op Chain Lightning, 15 s.
  - Stormstrike: next Bolt/Chain/Earth Shock harder, 12 s.
  - Rage of the Farseer: aanvalssnelheid, 25 s.
  - Totemic Call: "Relocates your active totems".
  - Totemic Recall: totems terug en mana terug.
  - Call of the Elements: "up to 4 totems specified in the Totem Bar".
  - Fire Nova: schade rond je actieve Fire totem.
  - Earth Shock onderbreekt casts.
  - Frost Shock en Earthbind vertragen.
  - Chain Heal springt door.
- **"Doe dit nu"-getallen:**
  - Flame Shock duurt 12 s. Dat klopt met ESHOCK_SOON "within 12 seconds".
  - Tremor Totem 8143: 5 min. Grounding Totem 8177: 45 s. Stoneclaw Totem 5730: 15 s.
    Dat klopt met de FHOWTO-teksten. De ids zijn de rank-1-ids uit de trainerlijst.
  - ESHOCK_CAST "All shocks share one cooldown": klopt (Category 19, 6 s).
  - De opmerkingen in de HowToPlay-code kloppen: LM 2 min, Farseer 3 min, shocks 6 s.
- **Toetsen:**
  - keys12 "Frost Shock shares the shock cooldown": klopt.
  - "before level 20 there is no totem bar": klopt (Call of the Elements op level 20).
- **Buffs:**
  - ForeverBuffs SHAMAN: de schilden en imbues bestaan in de Forever-trainerlijst.
    Lightning Shield 8, Rockbiter 1, Flametongue 10, Frostbrand 20, Windfury 30.
  - Water Shield is een talent (408510).
  - MissingBuffData SHAMAN (r.62-79) is retail-data. Op Forever gebruikt `MissingBuff.lua` ForeverBuffs
    (r.259 en r.1084, `ns.IS_FOREVER`). Dit is GEMETEN met grep. De hele functie heb ik niet gelezen.

## Niet gecontroleerd

- Talent-level van Lightning Mastery 16166 (code: 40). Ik vond de talent-node niet; de keten is niet gelopen.
- Tik-tijden van de totems: Tremor "every 4 seconds", Cleansing "every 5 seconds", Grounding "every 10 seconds".
- Of hogere totem-ranks een andere duur hebben.
- Mana-kosten.
- Of Ancestral Spirit echt niet in een gevecht kan ("Not in a fight", enUS r.6160).
- Of Healing Wave een Nature-spell is (nodig voor Nature's Swiftness). AFGELEID ja, niet gemeten.
- Of de Riptide-bonus na één Chain Heal opgaat (zie T3).
- Niets is in het spel getest. Alle macrogedrag-punten (T2, T4) zijn AFGELEID uit gewoon macrogedrag.
- Regelnummers met "~" zijn bij benadering.
