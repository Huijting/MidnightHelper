# Warlock-controleronde Forever, ronde A, stuk 2 (keys, macro's, "Doe dit nu", buffs)

Datum: 12 dec 2026. Alleen gelezen en gemeten. Er is niets aan de code veranderd.

## Bronnen

- Forever-speldata (DB2, build 1.60.1.71346), via `tools/gamedata.py` (wago.tools), gemeten op 12 dec 2026.
  Gebruikte tabellen: Spell (beschrijvingen), SpellName, SpellReagents, SpellCooldowns, SpellCategories,
  SpellMisc en SpellDuration.
- Repo-bestanden (stand van 12 dec 2026):
  - `Modules/ForeverMacros.lua`
  - `Locales/enUS.lua`
  - `Modules/ForeverBlock_Warlock.lua`
  - `Modules/ForeverHowToPlay.lua`
  - `Modules/ForeverBuffs.lua`
  - `Modules/ForeverTrainerData.lua`
- Wat in de repo staat, is geen spelbron. Een bewering die alleen op repo-tekst steunt, heet hieronder AFGELEID.

**Telling: FOUT 1, TWIJFEL 4**

---

## 1. FOUT: de Demon Sac-macro maakt zijn eigen buff kapot

- **Waar:**
  - `Modules/ForeverMacros.lua:798-800` (rij `demonsac`)
  - `Locales/enUS.lua:6054` (`FMAC_S_WARLOCK_DEMONSAC`)
- **Oude code en tekst:**
  - Rij: `need = 18788, level = 20, talent = true`
  - Macro: `tpl = "#showtooltip {18788}\n/cast {18788}\n/cast [mod:shift] {688}; [mod:ctrl] {697}; [mod:alt] {712}; {691}"`
  - Tekst: "Sacrifices your demon for its buff, then summons a Felhunter; Shift = Imp, Ctrl = Voidwalker, Alt = Succubus."
- **Waarom:**
  - GEMETEN (DB2 Spell 18788 Demonic Sacrifice, 12 dec 2026): "The effect is canceled if any Demon is summoned."
    Elke nieuwe demon haalt de buff dus weg.
  - GEMETEN (DB2 Spell 425464 Demonic Pact, 12 dec 2026): met dit talent blijft de buff als je een
    andere demon roept. Ook staat er: "Resummoning the sacrificed pet will still cancel the effect."
  - GEMETEN (code): de rij vraagt alleen spell 18788 (`need = 18788`), niet Demonic Pact 425464.
    De "Doe dit nu"-regel voor hetzelfde trucje vraagt wél Demonic Pact
    (`ForeverHowToPlay.lua`, situ-lijst: `{ "Demonic Sacrifice", "FHOWTO_EARLY_DSAC_FMT", band = 2, needs = 425464, ... }`).
  - AFGELEID: zonder Demonic Pact roept regel 2 van de macro meteen een demon op. Die haalt de net
    gekregen buff weer weg. De speler raakt dan de demon én de buff kwijt.
  - AFGELEID: zonder toets roept de macro de Felhunter (691) op. Heb je net de Felhunter opgeofferd,
    dan gaat de buff ook mét Demonic Pact weg (zelfde demon).
  - GEMETEN (DB2 SpellReagents, 12 dec 2026): de Voidwalker, Succubus en Felhunter kosten elk een
    Soul Shard. Een mislukte poging kost dus ook een shard.
  - GEMETEN (DB2 SpellCooldowns, 12 dec 2026): 18788 heeft geen rij (positieve controle: andere spells
    in dezelfde meting hadden wel een rij). AFGELEID: geen GCD, dus de tweede `/cast` komt wel aan.
    Het probleem zit dus echt in het spel-effect, niet in de macro-techniek.
  - AFGELEID (repo-tekst `ForeverHowToPlay.lua:429-464`, niet in DB2 gemeten): de Felhunter komt pas
    rond level 30 via een quest. De rij staat al op 20. Tussen 20 en 30 doet de knop zonder toets dus
    niets na het opofferen.
- **Voorstel:**
  - Geef de rij `need = 425464` (Demonic Pact), net als de "Doe dit nu"-regel.
    Of laat zonder Demonic Pact de summon-regel weg, zodat de macro alleen opoffert.
  - Nieuwe tekst: "Only with Demonic Pact: sacrifices your demon for its buff, then summons a
    different one (never the one you just sacrificed). No modifier = Felhunter; Shift = Imp,
    Ctrl = Voidwalker, Alt = Succubus."

## 2. TWIJFEL: de Demon-knop offert je Voidwalker op zonder waarschuwing

- **Waar:**
  - `Modules/ForeverMacros.lua:490` (rij `demonbutton`)
  - `Locales/enUS.lua:6128` (`FMAC_C_WARLOCK_DEMONBUTTON`)
- **Oude code en tekst:**
  - Macro: `/cast {19244}\n/cast {6358}\n/cast {7812}\n/cast {2947}`
  - Tekst: "Uses your demon's key ability: Spell Lock, Seduction, Sacrifice or Fire Shield, whichever demon is out."
- **Waarom:**
  - GEMETEN (DB2 Spell 7812, 12 dec 2026): Sacrifice "Sacrifices the Voidwalker". De Voidwalker is daarna weg.
  - GEMETEN (DB2 SpellReagents 697, 12 dec 2026): een nieuwe Voidwalker kost een Soul Shard.
  - AFGELEID: wie de Voidwalker als tank gebruikt en deze knop als "handige demon-knop" indrukt, is zijn
    tank kwijt. De tekst zegt "key ability" en waarschuwt niet.
  - AFGELEID (repo-tekst `ForeverHowToPlay.lua:429-464`): de rij staat op level 10, maar Sacrifice komt
    pas rond 16 (Voidwalker-boek) en Spell Lock rond 36. Dat is niet fout, want de macro doet gewoon niets
    tot je de spell hebt. Wel kan het verwarren.
- **Voorstel:**
  - Zet in de tekst: "With the Voidwalker out it sacrifices it: a shield for you, but the demon is gone
    (a new one costs a Soul Shard)."
  - Of haal `{7812}` uit deze macro en laat Sacrifice een eigen, bewuste knop zijn.

## 3. TWIJFEL: Amplify Curse versterkt niet "elke curse of bane"

- **Waar:** `Modules/ForeverBlock_Warlock.lua:127`
- **Oude tekst:** `["SHIFT-Q"] = { base = "Amplify Curse", why = "second cooldown: next curse or bane 50% stronger (talent)" }`
- **Waarom:**
  - GEMETEN (DB2 Spell 18288 Amplify Curse, 12 dec 2026): de beschrijving noemt alleen de volgende
    Curse of Weakness of Bane of Agony (+50%, waarde s1 = 50), of een sterkere Curse of Exhaustion
    (waarde $s2). Curse of the Elements, Curse of Recklessness, Bane of Doom en Bane of Havoc staan er niet in.
  - GEMETEN (code): Shift-3 is `{Curse of the Elements, Curse of Weakness}`.
  - GEMETEN (`ForeverTrainerData.lua`): Curse of the Elements komt bij de trainer op 20.
  - AFGELEID: vanaf 20 staat op Shift-3 vaak Curse of the Elements. Die wordt door Amplify Curse niet
    versterkt. De speler denkt van wel.
- **Voorstel:** nieuwe why-tekst:
  "second cooldown: next Curse of Weakness or Bane of Agony 50% stronger, or a stronger Curse of Exhaustion (talent)".

## 4. TWIJFEL: "always" bij Drain Soul klopt niet voor grijze vijanden

- **Waar:** `Locales/enUS.lua:9239` (`FHOWTO_EARLY_SHARD_FMT`)
- **Oude tekst:** "Need a Soul Shard? %s (%s) as the last hit: a kill with it always gives one."
- **Waarom:**
  - GEMETEN (DB2 Spell 1120 Drain Soul, 12 dec 2026): "Non-trivial targets killed by Drain Soul will
    always grant you a Soul shard." "Non-trivial" betekent: geen grijze (te makkelijke) vijand.
  - AFGELEID (repo-tekst `ForeverHowToPlay.lua:453`): de addon zegt elders zelf al
    "Grey (too easy) enemies give no shard". De twee teksten spreken elkaar dus tegen.
- **Voorstel:** "Need a Soul Shard? %s (%s) as the last hit: a kill with it always gives one (not from grey enemies)."

## 5. TWIJFEL (klein): Fear-tekst zegt dat je demon altijd terugkomt

- **Waar:**
  - `Locales/enUS.lua:6126` (`FMAC_C_WARLOCK_FEAR`)
  - `Modules/ForeverMacros.lua:486` (rij `fear`)
- **Oude code en tekst:**
  - Macro begint met: `/petfollow [nomod,@mouseover,noexists]`
  - Tekst: "Fears the enemy under your mouse, else your target (your demon comes back first); Ctrl = Banish instead."
- **Waarom:**
  - AFGELEID (code gelezen): `/petfollow` werkt alleen zonder toets en als er géén unit onder je muis is.
    Fear je de vijand onder je muis, dan komt de demon niet terug. De tekst zegt "first" voor beide gevallen.
- **Voorstel:** "Fears the enemy under your mouse, else your target (then your demon comes back first); Ctrl = Banish instead."

---

## Kleine dingen (niet geteld)

- `Locales/enUS.lua:6130` (`FMAC_C_WARLOCK_SUMMON`) noemt Fel Domination zonder "(talent)".
  AFGELEID: in de keys heet het een talent-knop. Of het in Forever echt een talent is, is NIET gemeten (zie onder).
- `Modules/ForeverBlock_Warlock.lua:22-24`: het commentaar noemt nog "[mod:ctrl] = make" voor de stones.
  GEMETEN (code `ForeverMacros.lua:343-357`): de stone-macro's hebben geen `[mod:ctrl]` meer.
  Alleen commentaar, spelers zien dit niet.

## Klopt

- GEMETEN (DB2 SpellName, 12 dec 2026): alle 39 spell-ids in de Warlock-macro's, keys en buffs bestaan,
  met de goede naam. Ook 713 Incubus.
- GEMETEN (DB2 SpellReagents): Healthstone, Soulstone, Soul Fire, Shadowburn en de summons (behalve de Imp)
  kosten een Soul Shard. Inferno vraagt item 5565. De teksten "(costs a Soul Shard)" op
  `enUS.lua:6153` en `6154` kloppen dus.
- GEMETEN (DB2 SpellDuration): de Sacrifice-buffs duren 2 uur (DurationIndex 367 = 7.200.000 ms).
  Klopt met DSAC_FMT ("2 hours") en de SHIFT-C-tekst.
- GEMETEN (DB2): Shadowburn heeft een venster van 8 seconden (index 31) en 15 s cooldown. Klopt met SBURN_FMT.
- GEMETEN (DB2 en trainerdata): Soul Fire komt op 48 en heeft 60 s cooldown. Klopt met Q "(48, costs a Soul Shard)".
- GEMETEN (DB2 SpellCategories/SpellMisc): Amplify Curse en Fel Domination hebben geen GCD
  (StartRecoveryTime 0). De EXHAUSTION- en SUMMON-macro's met twee `/cast`-regels werken dus.
- GEMETEN (`ForeverTrainerData.lua`), levels van de rijen kloppen:
  Fear 8, Agony 8, Curse of Weakness 4, Healthstone 10 (vraagt Drain Soul), Soulstone 18,
  Health Funnel 12, Drain Life 14, Searing Pain 18, Curse of Recklessness 14, Curse of the Elements 20,
  Banish 28, Bane of Doom 60, Demon Skin 1 en Demon Armor 20.
- GEMETEN (`ForeverTrainerData.lua`): Shadowburn rang 2 op 24 (vraagt 17877) en Conflagrate rang 2 op 32
  (vraagt 1293817). Dat past bij talent-rijen vóór 24 en 32.
- GEMETEN (DB2 Spell-beschrijvingen), deze teksten kloppen met het spel:
  - Bane of Havoc-tekst
  - NUKEPICKER: Shift/Ctrl/Alt en de spells
  - CURSES: Shift/Ctrl en de spells
  - CHANNELS: Wrack is een channel en komt niet van de trainer
  - DSAC_FMT: vraagt Demonic Pact 425464, en dat klopt met de Demonic Pact-tekst
  - de Shadow and Flame-teruggave (basis 100)
  - Decimation-tekst: na Shadow Bolt of Searing Pain, en geen shard
  - TRANCE (Nightfall)
- GEMETEN (code `ForeverBuffs.lua`):
  - armor-keuze Demon Armor / Demon Skin (regel 47)
  - DEMONS-lijst, ook met de Incubus (regel 75)
  - Soul Shard-item 6265 (regel 477)
  - DemonAdvice (regels 478-502)
  - een Warlock zonder demon krijgt een demon-melding (regels 777-782)
  Ik vond hier geen fout.

## Niet nagekeken

- De talent-levels via TraitCond (SpentAmountRequired + 10). Dat geldt voor de rijen exhaustion 25,
  siphonlife 30, demonsac 20, banehavoc 30, shadowburn 20, nukepicker 25, en voor Amplify Curse en
  Fel Domination. Ook niet gemeten: of Fel Domination in Forever een talent is.
- De 35%-grens van Decimation (waarde $m3 in spell 440870).
- De duur van Bane of Doom (60 s in de keys-tekst).
- Shadow and Flame per rang (5/5 = 100%).
- De itemnamen van 5565 (Infernal Stone), 6265 (Soul Shard) en de soulstone- en healthstone-items.
- Inferno op level 50: dit staat niet in de trainerdata.
- Of Seduction 6358 ook voor de Incubus werkt.
- Wat Fire Shield 2947 in de Demon-knop doet, en op wie het valt.
- Manakosten van de spells (de meting werd door een andere helper overschreven en is niet herhaald).
- Hoe de macro's zich in het echte spel gedragen. Dat kan alleen Rob in-game testen.
