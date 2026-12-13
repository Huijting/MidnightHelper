# Priest-controleronde Forever — ronde A, stuk 2 (13 dec 2026)

## Wat

Ik heb elke bewering over Priest-macro's en -toetsen gecontroleerd voor WoW Forever (level 1-60). Aan de code is niets veranderd.
- `Modules/ForeverMacros.lua`: de PRIEST-regels (r.526-535, 556-559, 577-578, 585-586, 845-866).
- `Locales/enUS.lua`: alle `FMAC_*_PRIEST_*`-sleutels (r.6075-6083, 6146-6150, 6167-6168, 6175, 6178).
- `Modules/ForeverBlock_Priest.lua`: per toets de spell, het level en de "why"-tekst (`keys` r.21-57, `keys12` r.65-101).
- `Modules/ForeverHowToPlay.lua`: de PRIEST-tabel (r.2750-2779) en de FHOWTO_EARLY_*-sleutels die daarin staan (enUS r.9113,
  9155-9161, 9165, 9172, 9177, 9212, 9229, 9230).
- `Modules/ForeverBuffs.lua`: het Priest-deel (r.34-36, COVER_EQUIV r.636-645).

Power Infusion heb ik NIET beoordeeld, want Blizzard past het op 16 dec EU aan. Zie "PI — na 16 dec opnieuw".

## Bronnen

- **DB2 Forever, build 1.60.1.71346** (wago.tools CSV via `tools/gamedata.py` en de voordeur), gemeten op 13 dec 2026.
  Gebruikte tabellen: Spell, SpellName, SpellLevels, SpellMisc, SpellDuration, SpellCooldowns, SpellCategories, SpellReagents,
  SpellPower, SpellEffect, SpellShapeshift, SkillLineAbility, ItemSparse, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNode, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitTreeXTraitCurrency
  en TraitCurrencySource.
- **Trainerlijst** `Modules/ForeverTrainerData.lua`, deel PRIEST (r.672-873). Volgens het bestand komt die van What's Training?
  Camelot, 7 nov 2026. Ik heb dit als bron gebruikt, maar niet opnieuw op de server nagemeten.
- Talentlevels zijn AFGELEID. Boom 1114 betaalt met currency 3820. Die geeft van level 10 tot 60 elk level 1 punt (GEMETEN,
  TraitCurrencySource). Een groep vraagt 10, 15, 20 of 30 bestede punten (GEMETEN, TraitCond SpentAmountRequired). Dat komt
  ongeveer uit op level 20, 25, 30 en 40.

## Telling

**FOUT 0, TWIJFEL 4.**

---

## TWIJFEL 1 — Renew-macro: Shift = Rank 5 komt pas op level 32

- **Waar:** `Locales/enUS.lua:6079` (`FMAC_S_PRIEST_RENEW`) en `Modules/ForeverMacros.lua:856-857` (level = 8,
  Shift → `{6077:rank}`).
- **Oude tekst:** "Renew on the friend under your mouse, else your friendly target, else you; Shift = cheaper Rank 5."
- **Waarom:**
  - Renew Rank 5 (6077) leert een speler op level 32. GEMETEN: DB2 SpellLevels en de trainerlijst (ForeverTrainerData).
  - Het spel biedt de macro al aan vanaf level 8 (`level = 8`, GEMETEN in de code).
  - `{id:rank}` zet altijd het precieze "Renew(Rank 5)" in de macro, ook als je die rank nog niet kent (GEMETEN in de
    FillTpl-regel). Van level 8 tot 31 doet Shift dus niets. AFGELEID: een /cast van een onbekende rank mislukt.
  - De Dispel-tekst noemt het level wel: "Ctrl = Abolish Disease (from 32)". Deze tekst noemt het niet.
  - Kanttekening (AFGELEID): op level 32-37 is Rank 5 ook je hoogste rank. Dan is Shift nog niet goedkoper dan een gewone druk.
- **Voorstel nieuwe Engelse tekst:** "Renew on the friend under your mouse, else your friendly target, else you; Shift = cheaper Rank 5 (from level 32)."

## TWIJFEL 2 — Inner Focus: "cheaper" moet "costs no mana" zijn

- **Waar:** `Locales/enUS.lua:6076` (`FMAC_S_PRIEST_INNERFOCUS`), dat hoort bij `Modules/ForeverMacros.lua:849-850`.
- **Oude tekst:** "Inner Focus (cheaper, more crit), then Greater Heal on mouseover, else target, else you."
- **Waarom:**
  - DB2 Spell 14751 zegt: "reduces the Mana cost of your next spell by $s1% and increases its critical effect chance by $s2% if
    it is a non-periodic spell". De effectwaarde is -100% mana, dus gratis, en +25% crit. GEMETEN, DB2 1.60.1.71346, 13 dec 2026.
  - "cheaper" is dus te zwak. Twee andere teksten zeggen het al goed: `FHOWTO_EARLY_IFOCUS_FMT` (enUS:9156, "it costs no mana")
    en `keys12` CTRL-Q (`ForeverBlock_Priest.lua:98`, "your next spell costs no mana"). Nu spreken de teksten elkaar tegen.
- **Voorstel nieuwe Engelse tekst:** "Inner Focus (your next spell costs no mana and gets 25% more crit chance), then Greater Heal on mouseover, else target, else you."

## TWIJFEL 3 — Shadow Word: Death: 30% van je MAXIMALE health

- **Waar:** `Locales/enUS.lua:9161` (`FHOWTO_EARLY_SWDB_FMT`). Hetzelfde staat in de codecommentaar
  `Modules/ForeverHowToPlay.lua:2754` ("30% of your own health if the enemy lives, Wowhead"), maar die zien spelers niet.
- **Oude tekst:** "Sure the enemy dies from one more hit? %s (%s). If it lives, you lose 30%% of your own health."
- **Waarom:**
  - DB2 (SW:D, rank-1-id 1309595 en het terugslag-effect) zegt: de terugslag is 30% van je **maximale** health. GEMETEN,
    DB2 1.60.1.71346, 13 dec 2026.
  - "your own health" leest als je huidige health (AFGELEID). Stel: je staat op 40% en je denkt dat je 12% verliest. In
    werkelijkheid verlies je 30% van je maximum. Het risico is dus groter dan de tekst doet denken.
- **Voorstel nieuwe Engelse tekst:** "Sure the enemy dies from one more hit? %s (%s). If it lives, you take damage equal to 30%% of your maximum health."

## TWIJFEL 4 — Shadowform: "press again to leave it" is niet gemeten

- **Waar:** `Modules/ForeverBlock_Priest.lua:94` (`keys12` CTRL-1). Daar ligt de kale spell `Shadowform` op de toets
  (ook in `keys` r.54).
- **Oude tekst:** "your form: press again to leave it, so you can heal"
- **Waarom:**
  - Een tweede druk op de kale spell zou Shadowform uitzetten. Dat is AFGELEID uit Classic en retail en NIET gemeten:
    DB2 zegt niets over aan/uit-gedrag.
  - De macro zegt iets anders. `FMAC_S_PRIEST_SHADOWFORM` (enUS:6083) zegt "pressing again keeps it". Dat klopt voor de
    macro, want daar staat `/cast [nomod,noform:1]` en `/cancelaura [mod:shift]` in (`ForeverMacros.lua:865-866`, GEMETEN in
    de code). De twee teksten gaan dus over twee verschillende knoppen. Ze zijn op zich geen tegenspraak, maar voor de
    speler lijkt het wel zo.
  - "so you can heal" klopt. In Shadowform mag je niet healen. GEMETEN: DB2 Spell 15473 zegt "you may not cast healing
    spells while in this form".
- **Voorstel:** test in het spel. Druk met een Shadow Priest (40+) twee keer op de kale Shadowform-spell.
  - Gaat de vorm uit? Dan blijft de tekst zoals hij is.
  - Blijft de vorm aan? Dan: "your form: right-click its buff to leave it, so you can heal".

---

## PI — na 16 dec opnieuw (geen oordeel)

Na de aanpassing van 16 dec EU moeten deze plekken opnieuw nagelopen worden:
- `Modules/ForeverMacros.lua:845-846`: macro `powerinfuse` (need 10060, level 40, talent).
- `Locales/enUS.lua:6075`: `FMAC_S_PRIEST_POWERINFUSE`.
- `Modules/ForeverBlock_Priest.lua:31` (`keys` Q) en `:71` (`keys12` Q, "big cooldown: more spell damage and healing (talent)").
- `Modules/ForeverHowToPlay.lua:2768` (situ-regel) met `FHOWTO_EARLY_PINF_FMT` (enUS:9157). Ook de codecommentaar
  r.2753-2754 ("Power Infusion (3 min cooldowns)").
- Ter vergelijking, alleen genoteerd: DB2 van vandaag (13 dec, vóór de aanpassing) zegt voor 10060: level 40, +20% voor
  15 s, 180 s cooldown, kost 20% mana, Discipline-groep van 30 punten.

## Gecontroleerd en goed

Alles in deze lijst is GEMETEN in DB2 1.60.1.71346 (13 dec 2026), tenzij er iets anders staat.

**Macro-levels** (`ForeverMacros.lua`). Elk level hieronder klopt met de DB2-BaseLevel, de trainerlijst of het talentlevel:
- flashheal 20, dispel 18, pwshield 6, swpain 4, fortitude 1, spirit 30, res 10, shackle 20, prayerheal 30, renew 8.
- Talenten (AFGELEID uit de groepspunten): mindflay 20 en holynova 20 (groep van 10 punten), penance 30 en silence 30
  (groep van 20), shadowform 40 (groep van 30), mending 40 (groep van 30, BaseLevel 40).
- innerfocus: het talent komt op 20 (groep van 10), Greater Heal op 40.

**Teksten bij de macro's**:
- DISPEL: "Ctrl = Abolish Disease (from 32)". 552 komt op 32 (trainerlijst + DB2). Dispel Magic haalt een slechte
  magische spell van een vriend of een goede van een vijand. Het werkt ook in Shadowform.
- FORTITUDE: Prayer of Fortitude op level 48 met een Holy Candle (item 17028) en 2600 mana. Rank 2 op 60 met een
  Sacred Candle (17029).
- SPIRIT: Divine Spirit op 30 (trainerlijst). Prayer of Spirit op 60 met een Sacred Candle.
- PRAYERHEAL: "on the group of the friend under your mouse". DB2 596 zegt "heals the target and their party"
  (GEMETEN vandaag).
- RES: "Not in a fight". Resurrection kan niet in combat.
- SHACKLE: alleen Undead, één doel, elke schade maakt hem los.
- PENANCE: healt een vriend en raakt een vijand, 12 s cooldown.
- De mouseover-, target- en focus-ketens kloppen met de macrotekst (AFGELEID uit de macro-syntax). Het gaat om FLASHHEAL,
  PWSHIELD (met /stopcasting), SWPAIN ("without changing target"), SILENCE (/stopcasting, focus, dan mouse, dan target),
  SHACKLE (focus zetten als die er niet is of dood is, Ctrl = nieuwe focus) en HOLYNOVA (`{15237:rank}` = Rank 1, Shift =
  /stopcasting + hoogste rank).
- MINDFLAY `[nochanneling]` herstart het kanaal niet (AFGELEID).
- MENDING "heals them the next time they take damage". Dat klopt. De tekst laat weg dat PoM daarna doorspringt; dat is
  onvolledig, maar niet fout.

**`ForeverBlock_Priest.lua` keys12, de why-teksten**:
- Mind Blast cooldown 8 s.
- Silence is een interrupt, een talent op 30.
- Fade verlaagt de dreiging 10 s.
- Holy Nova doet schade aan vijanden en healt je groep.
- Devouring Plague is een ziekte-DoT die jou healt. Elke priest leert hem op 20 (trainerlijst r.699).
- SW:Death: "only when it will kill" (terugslag). Je leert hem op 32 (trainerlijst r.751).
- Penance: 12 s, healt of raakt, talent.
- PoM is een Holy-talent; VE is een Shadow-talent.
- CTRL-4 Holy Fire: level 20, een treffer plus een DoT.
- Inner Focus: "costs no mana".
- Resurrection kan alleen buiten een gevecht.
- Shackle: één Undead-doel.
- Psychic Scream: schade kan het breken.
- PWS: cooldown 4 s, Weakened Soul 15 s.
- Volgens de trainerlijst bestaan Mind Control (30), PoH (30) en Levitate (34).
- Elke rasspell bestaat en heeft het juiste rasmasker:
  - Will to Survive = Human-racial.
  - Confounding Flash en Contingency Plan = Gnome.
  - Starshards en Elune's Grace = Night Elf.
  - Chastise en Desperate Prayer = Dwarf.
  - Divine Grace en Feedback = Human.
  - Hex of Weakness en Shadowguard = Troll.
  - Dark Sacrifice en Touch of Weakness = Undead.
- `keys` SHIFT-X: commentaar "a Holy Candle and 2600 mana, DB2" klopt.

**`ForeverHowToPlay.lua`, PRIEST**:
- INTERRUPT: Silence stopt een cast.
- AGGRO_PRI "Alone it does not help" (AFGELEID: alleen sta jij op de dreigingslijst).
- IFOCUS "costs no mana".
- PANIC: wegrennen, schade kan het beëindigen.
- DISEASE en DISPELM: vriend of vijand, zoals DB2 zegt.
- VEMBRACE: 30 s. Je groep krijgt 10% van je Shadow-schade, jij zelf meer. "heals you, and your group a little" klopt dus.
- FEARWARD blokkeert één Fear. Elk ras leert hem op 20 (trainerlijst r.701).
- SHACKLE "Any damage frees it".
- WAND_PRI is advies (AFGELEID, geen spelfeit).
- Commentaar r.2772 klopt: Dispel Magic en Abolish Disease mogen in Shadowform (vorm 28).

**`ForeverBuffs.lua`**: COVER_EQUIV [21562]=10937 en [21564]=10938 kloppen met de Stamina-waarden.

**Idee, geen fout**: vóór 32 doet Ctrl op de dispel-macro niets, want 552 heb je dan nog niet. Cure Disease (528) zou dat
gat kunnen vullen. Ik heb niet nagemeten op welk level je 528 leert.

## Niet gecontroleerd

- Of `noform:1` bij een priest echt Shadowform is (de index van de vormbalk). Dat staat niet in DB2 en vraagt een test in
  het spel.
- Wat een tweede druk op de kale Shadowform-spell doet in Forever (zie TWIJFEL 4).
- Kopregel `ForeverBlock_Priest.lua:10` ("Shadowform does not page bar 1"): niet gemeten.
- Inner Focus cooldown ("3 min" in de codecommentaar `ForeverHowToPlay.lua:2753`): niet vastgelegd in deze ronde.
  Het is commentaar, geen spelerstekst.
- De rasmaskers van de SHIFT-E-rasspells (Will of the Forsaken, Stoneform, Shadowmeld, Escape Artist, Berserking).
  Will to Survive heb ik wel gemeten.
- "Prayer of Fortitude from a rare book, not the trainer" (`ForeverHowToPlay.lua:731/752/773`): valt buiten dit stuk. Wel
  gezien: de trainerlijst noemt geen PoF. Dat is een lege uitkomst en bewijst dus niets.
- Talentvoorwaarden per node en per entry: de tabellen TraitNodeXTraitCond en TraitNodeEntryXTraitCond gaven HTTP 400 voor
  deze build. De talentlevels rusten dus alleen op de groepsvoorwaarden (AFGELEID).
- Wat de "Talented Rank"-currencybronnen op level 5-9 betekenen: niet uitgezocht.
- Serverfeiten buiten de trainerlijst in de repo (wie wat waar leert, prijzen): niet opnieuw gemeten.
