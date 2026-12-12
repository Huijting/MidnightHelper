# Paladin-controleronde Forever, ronde A, stuk 2 (keys, macro's, "Doe dit nu", buffs)

Datum: 12 dec 2026. Alleen gelezen, niets aan de code veranderd.

**Bronnen**
- Forever DB2, build 1.60.1.71346 (wago.tools), gemeten op 12 dec 2026 via `tools/gamedata.py` (voordeur `_probe.py`).
  Gebruikte tabellen: SpellLevels, Spell (Description_lang), SpellCooldowns, SpellCategories, SpellAuraRestrictions,
  SpellMisc, SpellDuration, SpellCastTimes, SpellEffect, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry,
  TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond. Talent-level = TraitCond.SpentAmountRequired + 10.
- De code (gelezen op 12 dec 2026): `Modules/ForeverMacros.lua`, `Locales/enUS.lua`, `Modules/ForeverBlock_Paladin.lua`,
  `Modules/ForeverHowToPlay.lua`, `Modules/ForeverBuffs.lua`, en ter controle `Modules/ForeverTrainerData.lua`,
  `Modules/ForeverClassQuests.lua`, `Modules/ForeverQuestHint.lua`, `Modules/ForeverTalentNext.lua`.

**Telling: FOUT 0, TWIJFEL 6**

---

## FOUT

Geen. Ik vond geen spell-id, level of talent-level dat niet klopt, en geen macro die breekt.

## TWIJFEL

### 1. Templar's Bulwark heet "second defensive", maar mag niet vlak na je schild (Forbearance)

- **Waar:** `Modules/ForeverBlock_Paladin.lua:86` (toets X) en `Modules/ForeverHowToPlay.lua:2803` (BIGHIT-regel,
  `Locales/enUS.lua:9112`). Ook `Modules/ForeverMacros.lua:465` (protectally, Alt = jezelf, tekst `enUS.lua:6113`).
- **Oude tekst:** X: `"second defensive: absorbs damage for 8 seconds"`. BIGHIT: `"Big damage coming? %s (%s)."`.
  PROTECTALLY: `"...; Alt = always you."`
- **Waarom:**
  - GEMETEN (DB2 Spell, 12 dec 2026): Templar's Bulwark 1311015, Divine Shield 642, Divine Protection 498 en Blessing
    of Protection 1022 zeggen alle vier: "Applies Forbearance ... Cannot be cast while Forbearance is active."
  - GEMETEN (DB2 SpellAuraRestrictions): 642, 498 en 1311015 hebben ExcludeCasterAuraSpell 25771 (Forbearance).
    Forbearance duurt 60 seconden (SpellDuration index 3 = 60000 ms).
  - GEMETEN (DB2 Spell 1022): Blessing of Protection: "they cannot attack or use physical abilities".
  - AFGELEID: Z (Divine Shield of Divine Protection) en X (Bulwark) blokkeren elkaar 1 minuut. "Second defensive"
    klinkt als "druk hem daarna". Dat lukt niet. Hetzelfde na Alt + Blessing of Protection op jezelf: dan kun je ook
    niet aanvallen, en Z en X zijn 1 minuut dicht.
  - GEMETEN (code): de gids zegt het wel goed (`ForeverHowToPlay.lua:167`, "give Forbearance: for 1 minute you cannot
    get any of them again"). De toets-uitleg en de "Doe dit nu"-regel zeggen het niet.
- **Voorstel:** X-uitleg: `"defensive: absorbs damage for 8 seconds; not within 1 minute of Z (Forbearance)"`.
  PROTECTALLY: `"...; Alt = always you (you cannot attack then, and Z is blocked for 1 minute)."` De BIGHIT-regel mag
  blijven; eventueel "(not right after Divine Shield)" erbij.

### 2. Hammer of the Righteous-macro: deelt de cooldown met Holy Strike, en hoe leer je hem?

- **Waar:** `Modules/ForeverMacros.lua:742` (righteous, need 407632, lvl 40, talent = false) en `Locales/enUS.lua:6028`.
- **Oude code:** `"#showtooltip [mod:shift] {679}; {407632}\n/startattack\n/cast [mod:shift] {679}; {407632}"`
- **Oude tekst:** `"Hammer of the Righteous (hits nearby enemies too) with auto-attack; hold Shift for Holy Strike."`
- **Waarom:**
  - GEMETEN (DB2 SpellCategories): 407632 en Holy Strike 679 hebben allebei Category 2404: één gedeelde cooldown.
    De DB2-tekst van 407632 zegt ook "Cooldown shared with Crusader Strike".
  - GEMETEN (DB2 SpellCooldowns): Holy Strike 10 s, Hammer of the Righteous 6 s, beide met GCD 1,5 s.
  - GEMETEN (DB2 SpellLevels): 407632 = level 40. GEMETEN (DB2 TraitDefinition): 407632 is geen talent (9 andere id's
    troffen wel, dus de zoekopdracht werkte). Hij staat ook niet in `ForeverTrainerData.lua`.
  - GEMETEN (code): `ForeverQuestHint.lua:671` koppelt 407632 aan wapenmasker 145. AFGELEID: dat is een eenhandig
    wapen (bijl, knots of zwaard); de bit-uitleg heb ik niet in DB2 gemeten.
  - AFGELEID: Shift geeft dus geen extra slag, alleen een keuze. De macro breekt niet, maar de tekst kan de speler
    laten denken dat hij er twee heeft.
- **Voorstel:** tekst: `"Hammer of the Righteous (hits nearby enemies too) with auto-attack; Shift = Holy Strike instead (they share a cooldown)."`
  En apart uitzoeken (ronde B) hoe een Forever-paladin 407632 leert. Is dat niet mogelijk, dan kan deze macro weg.

### 3. Light's Vigil: "free" klopt niet precies, en hij is niet direct

- **Waar:** `Locales/enUS.lua:6024` (FMAC_S_PALADIN_LIGHTSVIGIL) en `Modules/ForeverBlock_Paladin.lua:96` (SHIFT-Q).
- **Oude tekst:** `"...; Shift = Holy Shock (free on a Vigil target, heals party)."` en SHIFT-Q:
  `"second cooldown: then Holy Shock on that same friend"`.
- **Waarom:**
  - GEMETEN (DB2 Spell 1310911): "The caster's next Holy Shock on the target incurs no cooldown and heals the target
    and their party". Er staat "no cooldown", niet "geen mana".
  - GEMETEN (DB2 SpellMisc + SpellCastTimes): Light's Vigil heeft CastingTimeIndex 16 = 1500 ms. Het is dus een cast
    van 1,5 seconde.
  - GEMETEN (DB2 SpellCooldowns): Light's Vigil heeft maar 6 s cooldown. Andere "cooldown"-toetsen zijn veel langer
    (Divine Favor 120 s).
  - AFGELEID: "free" leest als "kost geen mana". Of Holy Shock dan mana kost, heb ik niet gemeten.
- **Voorstel:** macrotekst: `"...; Shift = Holy Shock (no cooldown on a Vigil target, heals their party)."`
  SHIFT-Q: `"group heal: 1.5 s cast on a friend, then Holy Shock on that same friend"`.

### 4. Shift-deel van twee macro's doet lang niets

- **Waar:** `Modules/ForeverMacros.lua:457` (holylight, lvl 1, Shift = Flash of Light) en `:740` (judgement, lvl 4,
  Shift = Swift Judgement). Teksten `enUS.lua:6109` en `:6027`.
- **Oude code (judgement):** `[mod:shift,@mouseover,harm,nodead][mod:shift] {1310994}; [@mouseover,harm,nodead][] {20271}`
- **Waarom:**
  - GEMETEN (DB2 SpellLevels): Flash of Light 19750 = level 20. Holy Light 635 = level 1.
  - GEMETEN (DB2 TraitCond): Swift Judgement (node 110878, cond 43384) = 15 punten, dus talent-level 25.
  - GEMETEN (code): `ForeverHowToPlay.lua:1104` zegt dat je eerst Templar's Bulwark nodig hebt. AFGELEID: alleen
    tanks nemen hem; voor de meeste paladins doet Shift op de judgement-macro dus nooit iets.
  - AFGELEID: de macro breekt niet. Met Shift kiest `/cast` de spell die je nog niet hebt, en valt niet terug op
    Holy Light of Judgement. De speler drukt dan op niets.
- **Voorstel:** tekst aanvullen: `"Shift = Flash of Light (from 20)"` en `"Shift = Swift Judgement (Protection talent, 25)"`.
  Of de judgement-macro alleen tonen als Swift Judgement bekend is.

### 5. Exorcism staat van 20 tot 43 op twee toetsen

- **Waar:** `Modules/ForeverBlock_Paladin.lua:80` (toets 4) en `:95` (SHIFT-4).
- **Oude code:** `["4"] = { base = { "Hammer of Wrath", "Exorcism" }, why = "execute at 20% health; Exorcism until Hammer of Wrath (44)" }`
  en `["SHIFT-4"] = { base = "Exorcism", why = "second special hit: Undead and Demons only" }`.
- **Waarom:**
  - GEMETEN (DB2 SpellLevels): Exorcism 879 = 20, Hammer of Wrath 24275 = 44.
  - GEMETEN (DB2 Spell 879): "Causes $s1 Holy damage to an Undead or Demon target."
  - AFGELEID: van 20 tot 43 krijgen 4 en Shift-4 dezelfde spell. En de uitleg van 4 begint met "execute at 20%
    health", terwijl er dan Exorcism op staat, die alleen op Undead en Demons werkt.
  - Niet gemeten: of de KeyBlock-engine een dubbele spell zelf weglaat.
- **Voorstel:** toets 4 uitleg: `"execute at 20% health (44); until then Exorcism: Undead and Demons only"`.
  En SHIFT-4 leeg laten tot 44, of daar tot 44 iets anders zetten. Rob kiest.

### 6. "Doe dit nu": Swift Judgement als tweede taunt werkt alleen met Seal of Fury

- **Waar:** `Modules/ForeverHowToPlay.lua:2804` en `Locales/enUS.lua:9113`.
- **Oude tekst:** `"Enemy runs to someone else and %s is not ready? %s (%s)."`
- **Waarom:**
  - GEMETEN (DB2 Spell 1310994): Swift Judgement: "Refer to individual Seals for Judgement effect."
  - GEMETEN (DB2 Spell 1311649): Seal of Fury: "Unleashing this Seal's energy ... taunts the target".
  - AFGELEID: Swift Judgement taunt dus alleen met Seal of Fury aan. De regel zegt dat niet. De toets F zegt het wel
    (`ForeverBlock_Paladin.lua:84`). Klein punt: de regel staat alleen in band 2 (tank).
- **Voorstel:** `"Enemy runs to someone else and %s is not ready? %s (%s), with Seal of Fury on."`

---

## Klopt

- Macro-levels (GEMETEN, DB2 SpellLevels en TraitCond): Holy Light 1, Judgement 4, Holy Strike 6, Divine Protection 6,
  Seal of the Crusader 6, Hammer of Justice 8, Purify 8, Blessing of Protection 10, Redemption 12 (class quest, code
  `ForeverClassQuests.lua`), Flash of Light 20, Divine Shield 34, Cleanse 42, Hammer of Wrath 44. Talenten: Divine Favor
  20, Seal of Command 20, Templar's Bulwark 20, Swift Judgement 25, Holy Shock 30, Holy Shield 30, Light's Vigil 40.
- Judgement 20271 en Divine Favor 20216 staan buiten de GCD (GEMETEN, SpellCooldowns StartRecoveryTime 0). Daardoor
  werken de holystrike-, holyshield- en divinefavor-macro's met twee spells in één druk.
- Divine Shield en Divine Protection delen één cooldown (GEMETEN, SpellCategories Category 37): de Z-uitleg klopt.
- Divine Favor = een zekere crit (GEMETEN, SpellEffect BasePoints 100).
- Swift Judgement heeft een eigen cooldown (GEMETEN, DB2-tekst "Does not share a cooldown"; 60 s).
- Judgement houdt je seal (GEMETEN, "Does not consume the Seal"). Seal of Fury laat Judgement tauntten (GEMETEN).
- Templar's Bulwark duurt 8 s (GEMETEN, SpellDuration index 31). Cooldown 300 s (GEMETEN).
- Holy Shield = meer kans op blokken (GEMETEN, DB2-tekst). "tank block" klopt.
- Hammer of Wrath alleen onder 20% (GEMETEN). Hammer of Justice = stun (GEMETEN).
- Blessings 60 minuten (GEMETEN, SpellDuration index 42 = 3600000 ms). Righteous Fury 30 minuten (GEMETEN).
- Blessing of Protection: "they cannot attack" in de BOP-regel klopt (GEMETEN, DB2-tekst 1022).
- `after = { 20473 }` bij Light's Vigil gebruikt alleen de naam (Holy Shock); geen fout (GEMETEN, code
  `ForeverHowToPlay.lua` rond 4569-4584).
- Retopener (`/castsequence` Seal of the Crusader, Judgement, Seal of Command) kan vanaf 20 (AFGELEID uit de levels).
- ForeverBuffs: keuze blessing (Might, Wisdom, Kings) en aura (Devotion, Retribution, Concentration) past bij de
  trainerlevels (GEMETEN, code); Righteous Fury en seals staan er bewust niet in.

## Niet nagekeken

- Hoe een Forever-paladin Hammer of the Righteous (407632) leert. Geen talent, niet bij de trainer.
- Of Holy Shock na Light's Vigil nog mana kost.
- Of de KeyBlock-engine dubbele spells (Exorcism op 4 en Shift-4) zelf weglaat.
- Of Lay on Hands echt "all your mana" kost (niet gemeten in deze ronde).
- Of de judgement-macro alleen aan tanks wordt aangeboden.
- De AOE-volgorde (`ForeverHowToPlay.lua` 2593-2600) alleen gelezen, niet per level doorgerekend.
- Buiten deze ronde, wel gezien: `ForeverHowToPlay.lua:165` zegt "Turn Undead (Shift-Q, 24)". In keys12 staat Shift-Q op
  Light's Vigil en Turn Undead op V en Shift-F. Hoort bij de gidsteksten (stuk 1 of 3). En `:1104` zegt dat Bulwark
  "damage equal to your max health" opvangt; het percentage ($s1) heb ik niet gemeten.
