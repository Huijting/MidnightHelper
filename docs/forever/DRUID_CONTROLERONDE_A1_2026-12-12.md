# Druid-controleronde Forever — ronde A, stuk 1 (12 dec 2026)

## Wat
Elke bewering over de Druid in `Modules/ForeverHowToPlay.lua`:
- regel 97-128 (DRUID class-blok),
- regel 490-574 (DRUID rol-blokken: tank, cat, balance, resto),
- regel 1164-1170 (Druid tank-plan, "Level and tank as a Druid").

Gecontroleerd: spellnamen, levels, talent-levels, cooldowns, duur, getallen, toetsen, volgorde, vormen, class quests en
waar je iets leert. Niets in de code veranderd.

## Bronnen
- **DB2** = wago DB2 Forever build 1.60.1.71346, gelezen 12 dec 2026 via `tools/gamedata.py` (voordeur `_probe.py`).
  Tabellen: SpellName, Spell, SpellMisc, SpellDuration, SpellCooldowns, SpellPower, SpellReagents, SpellEffect,
  SpellShapeshift(Form), SpellRange, SpellAuraOptions, TraitCond / TraitNode* / TraitDefinitionEffectPoints, CurvePoint,
  ItemSparse, QuestV2.
- **WH-tooltip** = Wowhead Forever tooltip-data (`nether.wowhead.com/forever/tooltip`), gelezen 12 dec 2026 via gamedata.
- **Repo** = `Modules/ForeverTrainerData.lua` (DRUID-blok), `Modules/ForeverClassQuests.lua` (DRUID), 
  `Modules/ForeverBlock_Druid.lua` (toetsen), gelezen 12 dec 2026.
- Talent-level = TraitCond.SpentAmountRequired + 10 (druid-boom TraitTreeID 1089).

## Telling: FOUT 0, TWIJFEL 2

---

### T1 — Shift-E noemt het race-spell van een Skyborne niet
- **Waar:** `Modules/ForeverHowToPlay.lua:110`
- **Oude tekst:** "**Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren)."
- **Waarom:**
  - GEMETEN (Repo, `ForeverBlock_Druid.lua:77` en `:111`): Shift-E = `{ "Shadowmeld", "War Stomp", "Walk on Air" }`.
    Het commentaar daar (26 nov 2026) zegt: "+ Walk on Air, so a Skyborne Druid gets a race spell here too".
  - GEMETEN (Repo, `ForeverClassQuests.lua`): Skyborne kan Druid zijn (eigen Moonglade-keten 94911/94912 → 94913/94914,
    `races = SKYBORNE`).
  - GEMETEN (DB2): Shadowmeld, War Stomp en Walk on Air hebben geen NOT_SHAPESHIFTED-vlag (Attributes_0 0x10000), dus ze
    werken ook in een vorm. Dat klopt met `all =` in de toetsentabel.
  - AFGELEID: de tekst is niet fout, maar onvolledig: een Skyborne Druid leest niet welk spell op zijn Shift-E staat.
- **Voorstel nieuwe tekst:** "**Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren, Walk on
  Air for a Skyborne)."

### T2 — "10 Rage with the talent Furor" is te stellig
- **Waar:** `Modules/ForeverHowToPlay.lua:512`
- **Oude tekst:** "... and you start with 0 Rage (10 with the talent Furor)."
- **Waarom:**
  - GEMETEN (DB2, Spell-tekst Furor): "$m1% chance to gain 10 Rage" (bij Bear Form). Het is een kans.
  - GEMETEN (DB2, TraitDefinitionEffectPoints → CurvePoint 85337, effect 0): kans per punt 20 / 40 / 60 / 80 / 100 % bij
    1 / 2 / 3 / 4 / 5 punten. Curve 112809 (effect 1) heeft dezelfde 20-100 %.
  - GEMETEN (DB2): het Rage-spell 17057 geeft 100 = 10 Rage.
  - AFGELEID: met alle 5 punten klopt "10 Rage" altijd; met minder punten is het een kans. De tekst zegt het alsof één
    punt al genoeg is.
- **Voorstel nieuwe tekst:** "... and you start with 0 Rage (10 with all 5 points of the talent Furor; fewer points give
  a chance at it)."

---

## Gecontroleerd en goed
Alle GEMETEN in DB2 Forever 1.60.1.71346 (12 dec 2026), tenzij anders vermeld.

- **Talent-levels** (TraitCond + 10): alle 11 talent-levels in de tekst kloppen (o.a. Feral Charge 20, Feral Swiftness 15,
  Insect Swarm 25, Lacerate 25, Swiftmend 25, Eclipse 3 punten / 32, Shifting Power 40, Moonkin Form 40, Primal Bite 40).
- **Trainer-levels** (Repo `ForeverTrainerData.lua`): alle trainer-levels in de tekst kloppen. Growl, Maul, Claw, Rip en
  Prowl rank 1 staan niet op de trainerlijst; dat past bij "komt met de vorm" (AFGELEID).
- **Toetsen:** alle toetsen in de tekst kloppen met de `keys`-tabel in `ForeverBlock_Druid.lua` (Repo).
  Block D = Teleport: Moonglade, Track Humanoids, Ravage, Elune's Light.
- **Feral Charge** (r.118, 504, 510, 524):
  - Talent-spell 1238122: "Requires Bear Form, Dire Bear Form. Charge an enemy, immobilizing them and interrupting any
    spell they are casting for $19675d", plus de tooltip van 414924.
  - 19675 duur = 4 s. Cooldown 15 s.
  - SpellRange 95 "Charge" = min 8, max 25 yards. Dus "closer than 8 yards ... does not work" klopt.
  - 414924 "Feral Charge (Cat)": "Leap behind an enemy." Dus "as a cat you leap behind the enemy" klopt.
  - Shapeshift-mask 145 = Cat + Bear + Dire Bear.
- **Lacerate** (r.499): 1328617, SpellAuraOptions CumulativeAura = 5 (5 stacks), duur 15 s.
- **Feral Swiftness** (r.120): curve 85344 = 15 / 30 % sneller bij 1 / 2 punten. Dash: 50 % voor 15 s.
- **Eclipse** (r.541, 546): curve 129044 = 2 bij elke rank ("next 2 Starfires"); buff 15 s. Curve 108156 =
  -170 / -330 / -500 per rank (AFGELEID: kortere cast-tijd in ms).
- **Vormen** (r.512, 526, 547): Bear, Cat en Dire Bear kosten 55 % base mana; Moonkin 35 %; Travel en Aquatic 20 %.
  Moonkin: +3 % crit en "prevents the use of healing spells". Vormen bevrijden van Polymorph en vertraging.
  Travel Form: 40 %, alleen buiten.
- **Shifting Power** (r.526): +40 Energy, 55 % base mana, cooldown 8 s, alleen Cat.
- **Pounce** (r.526): "Must be prowling and behind the target"; stun 2 s.
- **Omen of Clarity** (r.524): passief (Attributes_0 0x40).
- **Enrage**: 10 Rage meteen + 20 over 10 s; cooldown 60 s; armor -27 % (Bear) / -16 % (Dire Bear).
- **Barkskin**: -20 % fysieke schade, 15 s, cooldown 60 s; geen vormgrens (AFGELEID uit de vlaggen).
- **Faerie Fire**: NOT_SHAPESHIFTED + mask Cat/Bear/Dire Bear/Moonkin, dus niet in Travel of Aquatic (AFGELEID uit de vlaggen).
- **Rebirth** (r.118): cooldown 30 min; reagent 17034 = **Maple Seed**. Revive: "Cannot be cast when in combat".
- **Soothe Animal**: -10 yards, 15 s, beesten tot level 40. **Track Humanoids**: alleen Cat Form.
- **Swiftmend**: vraagt je eigen Rejuvenation of Regrowth op het doel.
- **Gift of the Wild** (r.568): 21849 reagent 17021 = **Wild Berries**. Item 17682 "Book: Gift of the Wild" =
  kwaliteit 3 (Rare), RequiredLevel 50.
- **Teleport: Moonglade** (r.115):
  - Repo `ForeverClassQuests.lua`: Skyborne Horde 94911 "Child of Nature" → 94913 "Moonglade"; leert 18960.
  - WH-tooltip 94912 = "Child of Nature" (Alliance: "Speak with Sheldras Moontree in Stormwind"). Dus "after Child of
    Nature" klopt voor beide facties.
  - WH-tooltip 94914 "Moonglade": "Use the spell "Teleport: Moonglade" to travel to Moonglade." Dat past bij "je leert
    het bij het aannemen" (AFGELEID: de quest vraagt het spell meteen).
- **Bear Form-threat** (r.1167): spell 21178 heeft aura MOD_THREAT (aura 10) met +115 % op alle scholen (misc 127).
  "A lot more threat" in Forever klopt dus. De vergelijking met "the old game" is AFGELEID (oude waarde niet gemeten).
- **Bear Form uit de class quest op 10** (r.1167): Repo `ForeverClassQuests.lua` (bear-keten leert 5487 Bear Form).
  "with Growl and Maul": AFGELEID (staan niet op de trainerlijst; niet los gemeten).

## Niet gedaan (beurten op)
- "a perk can bring them up to 5 levels sooner" (r.504, 526, 546, 566): niet zelf gemeten. De repo noemt het wel
  (`ForeverDirection.lua:176`, Legacy perk Talented, 17 nov 2026).
- "Blizzard: in Bear and Cat Form your normal hits do the damage of the weapon you hold" (r.1166): geen bron in de code
  gevonden en niet zelf gezocht. Blizzard-post opzoeken.
- Ragefire Chasm vanaf 13 (r.1167) en Dual Spec vanaf 40 (r.1169): niet gemeten in deze ronde.
- Book: Gift of the Wild als "rare dungeon drop or the Auction House" (r.568): waar het dropt is niet gecontroleerd
  (wel: het boek bestaat en is Rare, level 50).
- "one way: back with your Hearthstone, or with the druid flight master in Nighthaven" (r.115): de flight master
  (npc) niet nagekeken.
- Of Growl en Maul echt met de Bear-quest komen: niet los gemeten (zie boven, AFGELEID).
