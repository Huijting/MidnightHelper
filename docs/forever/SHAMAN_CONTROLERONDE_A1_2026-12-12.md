# Shaman-controleronde Forever, ronde A, stuk 1 (12 dec 2026)

**Wat:** elke bewering in `Modules/ForeverHowToPlay.lua`, regel 379-428 (SHAMAN class-blok) en regel 920-988
(SHAMAN rol-blok: Elemental, Enhancement, Restoration). Spellnamen, levels, talent-levels, cooldowns, duur, getallen,
toetsen, volgorde, class quests, totems en waar je iets leert.

**Bronnen:**
- wago.tools DB2, WoW Forever build **1.60.1.71346** (gemeten 12 dec 2026). Tabellen: SpellName, Spell, SpellMisc,
  SpellDuration, SpellCastTimes, SpellCooldowns, SpellCategories, SpellPower, SpellReagents, SpellEffect,
  SummonProperties, SpellTotems, TotemCategory, ItemSparse, TraitDefinition, TraitNodeEntry, TraitNode, TraitCond,
  TraitNodeGroupXTraitCond, TraitDefinitionEffectPoints, CurvePoint.
- Talent-level = TraitCond.SpentAmountRequired + 10 (talentboom 1082).
- Repo-bestanden (gelezen 12 dec 2026): `Modules/ForeverTrainerData.lua` regel 993-1159 (SHAMAN),
  `Modules/ForeverClassQuests.lua`, `Modules/ForeverBlock_Shaman.lua`.
- Niet gebruikt: guides en websites. Guide-meningen in de tekst zijn dus niet nagemeten (zie onderaan).

**Telling: FOUT 0, TWIJFEL 8**

---

## TWIJFEL 1 — Windfury Weapon en Windfury Totem "werken samen sinds 12 Nov"

- **Waar:** `Modules/ForeverHowToPlay.lua:389`
- **Oude tekst:** "Since 12 Nov, Windfury Weapon and Windfury Totem (32, on the totem bar, needs the Air Totem) work together (Blizzard)."
- **Waarom:**
  - Windfury Totem op 32: GEMETEN (ForeverTrainerData.lua:1068).
  - Heeft het Air Totem nodig: GEMETEN (SpellTotems 8512 = categorie 3 "Air Totem").
  - "Sinds 12 Nov ... werken samen (Blizzard)": NIET GEMETEN. Ik heb geen gedateerde Blizzard-bron gezien.
    DB2 zegt niets over samen werken. De beschrijvingen van 8232 en 8512 noemen het niet.
  - De bewering is stellig, maar zonder bron.
- **Voorstel:** "Windfury Totem comes at 32 (on the totem bar, needs the Air Totem)."
  Zet de zin "work together" alleen terug met een gedateerde Blizzard-hotfix als bron.

## TWIJFEL 2 — Flametongue Totem "werkt niet samen met Windfury Totem"

- **Waar:** `Modules/ForeverHowToPlay.lua:414`
- **Oude tekst:** "28: Flametongue Totem (a Fire totem) adds Fire damage to the main-hand hits of the players near it, but it does not work together with Windfury Totem (32), which the guides prefer."
- **Waarom:**
  - Level 28: GEMETEN (ForeverTrainerData.lua:1049).
  - Fire-totem: GEMETEN (SpellTotems 8227 = categorie 4 "Fire Totem").
  - Alleen de main-hand: GEMETEN (beschrijving 8227 "main-hand weapons").
  - "Werkt niet samen met Windfury Totem": NIET GEMETEN. Geen van beide beschrijvingen zegt iets over stapelen.
    Dit is AFGELEID uit hoe het vroeger werkte.
  - Het botst ook een beetje met regel 389: daar staat dat Windfury nu juist wél samenwerkt.
- **Voorstel:** "28: Flametongue Totem (a Fire totem) adds Fire damage to the main-hand hits of the players near it. The guides prefer Windfury Totem (32)."

## TWIJFEL 3 — De drie Calls "kosten de mana van alle totems"

- **Waar:** `Modules/ForeverHowToPlay.lua:387`
- **Oude tekst:** "It has a 3-second cast and costs the mana of all the totems it places."
- **Waarom:**
  - 3 seconden cast en tot 4 totems: GEMETEN (66842, 66843, 66844).
  - Mana-kosten: NIET TE METEN. De drie Calls hebben geen SpellPower-regel in DB2. Wat ze kosten, bepaalt de server.
    Dat kan kloppen, maar ik kan het niet bewijzen.
- **Voorstel:** "It has a 3-second cast." Of laat Rob de mana-kosten in het spel op de tooltip bekijken en zet het dan terug.

## TWIJFEL 4 — "Een perk kan ze tot 5 levels eerder brengen"

- **Waar:** `Modules/ForeverHowToPlay.lua:933`, `:956` en `:978`
- **Oude tekst:** "Talent levels here are the earliest; a perk can bring them up to 5 levels sooner."
- **Waarom:**
  - De talent-levels zelf: GEMETEN (TraitCond + 10), zie de lijst onderaan.
  - De perk: NIET GEMETEN in deze ronde. Ik heb alleen een code-commentaar gezien (ForeverDirection.lua:176,
    "Legacy perk Talented ... up to 5 levels sooner"). Dat is een kandidaat, geen bewijs.
- **Voorstel:** "Talent levels here are the earliest you can get them without perks."
  Of meet de perk eerst en houd dan de oude zin.

## TWIJFEL 5 — Stoneskin Totem "minder schade van melee hits"

- **Waar:** `Modules/ForeverHowToPlay.lua:395`
- **Oude tekst:** "**Z** = Stoneskin Totem (4, from a quest): you take less damage from melee hits. **Melee** = fighting up close."
- **Waarom:**
  - Level 4 en de quest: GEMETEN (ForeverClassQuests.lua, spell 8071).
  - DB2-beschrijving van 8071 (GEMETEN): "protects party members ... reducing Physical damage taken".
    Physical damage is meer dan alleen melee (ook bijvoorbeeld pijlen). En het werkt voor de hele party in de buurt.
  - "Melee hits" is dus te smal. Niet fout, wel onvolledig.
- **Voorstel:** "**Z** = Stoneskin Totem (4, from a quest): you and your party near it take less physical damage, like melee hits. **Melee** = fighting up close."

## TWIJFEL 6 — Lightning Bolt "reset je swing timer"

- **Waar:** `Modules/ForeverHowToPlay.lua:963`
- **Oude tekst:** "Lightning Bolt with fewer than 5 stacks of Maelstrom Weapon. It resets your swing timer. The stacks only work for Lightning Bolt (faster, cheaper and stronger): not heals, not Chain Lightning."
- **Waarom:**
  - Alleen Lightning Bolt, 5 stacks, -20% per stack: GEMETEN (Maelstrom Weapon-talent).
  - "Resets your swing timer": NIET TE METEN in DB2. Het is servergedrag.
  - "stronger": heb ik niet apart teruggezien in mijn meting. "faster" en "cheaper" wel.
- **Voorstel:** "Lightning Bolt with fewer than 5 stacks of Maelstrom Weapon. While you cast it, you do not hit with your weapon. The stacks only work for Lightning Bolt (faster and cheaper): not heals, not Chain Lightning."
  Of laat Rob de swing timer in het spel testen.

## TWIJFEL 7 — "no magic" naast Purge is onduidelijk

- **Waar:** `Modules/ForeverHowToPlay.lua:967`
- **Oude tekst:** "A Shaman can remove Poison and Disease, but no curses and no magic."
- **Waarom:**
  - Cure Poison (16) en Cure Disease (22): GEMETEN (ForeverTrainerData.lua:1013 en :1029).
  - Maar Purge (12) haalt wél magie weg, van een vijand: GEMETEN (ForeverTrainerData.lua:1009, en regel 407
    zegt het zelf). "No magic" leest dus als een tegenspraak. AFGELEID: het gaat over vrienden, maar dat staat er niet.
- **Voorstel:** "From friends, a Shaman can remove Poison and Disease, but no curses and no magic. (Purge removes magic from an enemy.)"

## TWIJFEL 8 — Casten in Ghost Wolf

- **Waar:** `Modules/ForeverHowToPlay.lua:425`
- **Oude tekst:** "Casting in Ghost Wolf. Your spells are not made for the wolf. Leave Ghost Wolf first, then cast."
- **Waarom:**
  - Wat er precies gebeurt als je in Ghost Wolf een spell kiest: NIET GEMETEN.
  - "Your spells are not made for the wolf" is vaag. Een speler weet niet wat er dan misgaat.
- **Voorstel:** "Casting in Ghost Wolf. Leave Ghost Wolf first, then cast."
  Of laat Rob in het spel testen wat er gebeurt, en schrijf dat op.

---

## Nagemeten en goed

Alles hieronder is GEMETEN in DB2 Forever 1.60.1.71346 (12 dec 2026), tenzij er een repo-bestand staat.

- **Alle trainer-levels** in regel 382-419 en 922-981 kloppen met ForeverTrainerData.lua 993-1159. Bijvoorbeeld:
  Earth Shock 4, Earthbind 6, Lightning Shield en Stoneclaw 8, Flame Shock, Flametongue Weapon en SoE 10,
  Fire Nova, Purge en Ancestral Spirit 12, Cure Poison 16, Tremor 18, Ghost Wolf, Frost Shock, LHW, Frostbrand,
  Call of the Elements en Totemic Recall 20, Cure Disease, Totemic Call, Poison Cleansing en Water Breathing 22,
  Frost Resistance 24, Far Sight, Magma en Mana Spring 26, Fire Resistance, Flametongue Totem en Water Walking 28,
  Astral Recall, Call of the Ancestors, Grounding, Nature Resistance, Reincarnation en Windfury Weapon 30,
  Chain Lightning en Windfury Totem 32, Sentry 34, Windwall 36, Disease Cleansing 38, Chain Heal,
  Call of the Spirits en mail 40, Grace of Air 42.
- **"Stronger Mana Tide at 38"** (regel 980): klopt (TrainerData:1085). **"A stronger Windfury Weapon" at 40**
  (regel 959): klopt (TrainerData:1097).
- **De 50-lijsten** (regel 937, 960, 982): alleen ranks van 50-58, allemaal met een `req`. Earth Shock staat er
  terecht niet in (zijn ranks zijn op 48 en 60). **"60: nothing new"** (regel 938, 961, 983): klopt.
- **Totems:** vier elementen, één totem per element (SummonProperties.Slot). Elk totem heeft zijn Totem-item nodig
  (SpellTotems: Earthbind, Stoneclaw, Stoneskin, SoE, Tremor = Earth; Searing, Magma, Flametongue = Fire;
  Healing Stream, Poison/Disease Cleansing, Mana Spring = Water; Grounding, Windfury, Grace of Air, Sentry, Windwall = Air).
- **Weerstands-totems** (regel 424): Frost Resistance heeft het Fire Totem nodig, Fire Resistance het Water Totem,
  Nature Resistance het Air Totem (SpellTotems). "Your raid too" (regel 412): klopt ("party and raid members").
- **Totem-items** (regel 385, 423): Earth, Fire, Water en Air Totem (5175-5178) hebben SellPrice 0, dus een vendor
  koopt ze niet (positieve controle: Linen Cloth 13). Quest-levels 4 (3 Skyborne), 10, 20, 30 (ForeverClassQuests.lua).
- **Cooldowns:** Earthbind 15 s, Stoneclaw 30 s, de drie shocks delen 6 s, Chain Lightning 6 s.
- **Earth Shock:** interrupt en veel threat. **Flame Shock:** 12 s.
- **Earthbound** (regel 934): 5 seconden vast (1238289 = 5000 ms), alleen bij het neerzetten.
- **Cleansing-totems** (regel 410): elke 5 seconden (periode 5000 ms), 5 minuten (300000 ms).
- **Reincarnation:** 20% health en mana, Ankh, cooldown 1 uur. **Astral Recall:** 10 s cast, 15 min, niet in een gevecht.
- **Ghost Wolf:** 3 s cast, alleen buiten. **De drie Calls:** 3 s cast, tot 4 totems.
- **Totemic Recall:** een kwart van de mana terug. **Weapon buffs:** 60 minuten. **Frostbrand:** 25% trager, 8 s.
- **Water Breathing en Water Walking:** 10 minuten, Shiny Fish Scales en Fish Oil, schade stopt Water Walking.
- **Far Sight:** 1 minuut, alleen buiten, je kunt niet bewegen.
- **Grounding, Windwall, Sentry:** de beschrijvingen kloppen met de tekst.
- **Fire Nova** heeft een Fire-totem nodig. **Flametongue Totem** werkt op de main-hand.
- **Tremor, Purge, Ancestral Spirit:** klopt. **Eén shield tegelijk:** klopt.
- **Talent-levels** (TraitCond + 10): Water Shield, Elemental Focus en Shamanistic Focus 20; Mental Dexterity 15;
  Stormstrike, Mana Tide, Earthbound, Flurry en Improved Ghost Wolf 25; Nature's Swiftness, Healing Way,
  Call of Thunder, Lightning Overload, Improved Stormstrike en Spirit Weapons 30; Maelstrom Weapon, Elemental Fury
  en Purification 35; Riptide, Lightning Mastery en Rage of the Farseer 40. Convection, Concussion,
  Thundering Strikes, Improved Healing Wave en Tidal Focus: 10 (AFGELEID: geen voorwaarde gevonden, dus het begin).
- **Talent-getallen:** Call of Thunder -50% mana voor LB en CL; Shamanistic Focus 45%; Spirit Weapons +-30% threat;
  Rage of the Farseer 30% / 25 s / 3 min; Lightning Mastery 15 s / 0,5 s / 2 min; Water Shield 3 bollen / 2% /
  10 min; Riptide 15 s / 25% / 12 s en heeft Healing Way nodig; Nature's Swiftness onder 10 s / 3 min;
  Mana Tide cooldown 5 min; Maelstrom 5 stacks, -20% per stack, alleen Lightning Bolt; Improved Ghost Wolf
  -3000 ms en werkt binnen; Stormstrike +20%; de Chain Heal-bonus geldt alleen op het Riptide-doel.
- **Toetsen:** kloppen met `Modules/ForeverBlock_Shaman.lua`.

## Niet nagemeten

- **Guide-meningen** (geen guide gelezen in deze ronde): regel 389 (Frostbrand "weaker"), 412 ("rarely need them"),
  414 ("the guides prefer"), 415 (Windwall "almost never worth"), 922 en 944 (de guides levelen als Enhancement,
  "comfortable choice", trage tweehandige wapens, weapon-buff-advies, tanken), 957 ("very different levels"),
  959 ("Not every guide takes it at 40"), 967 (Restoration niet alleen levelen).
- **Regel 416, Ankh met Reagent Economy:** spelersverslag, niet te meten. De zin zegt al eerlijk "players report".
- **Regel 381, Dwarves kunnen Shaman zijn in Forever:** niet nagemeten in deze ronde.
- De vier TWIJFEL-punten zonder meting (1, 2, 3, 6) en de perk (4): zie hierboven.
