# Releasepoort Druid, ronde A, deel 1 (zinnen 1-8) - 13 dec 2026

**Telling: FOUT 0 / TWIJFEL 1** (zin 7: alleen het deel "a caster druid has none"). KLOPT: 7 van 8.

**Wat:** controle van de acht nieuwe zinnen/macro's uit `RELEASEPOORT_DRUID_ZINNEN_2026-12-13.md` Deel 1, plus de code `DruidInnervateTpl`
(Modules/ForeverMacros.lua).

**Bronnen (alle build 1.60.1.71346, WoW Forever, gemeten 13 dec 2026):**
- DB2 via `tools/gamedata.py` (wago.tools, `--game forever`): Spell, SpellName, SpellShapeshift, SpellShapeshiftForm, SpellMisc,
  SpellLevels, SpellEffect, ItemSparse.
- Wowhead Forever-tooltips (`gamedata spell <id> --game forever`): manakosten, talent-vlag, Feral Charge-teksten, Swiftmend-tekst.
- Repo-data: `Modules/ForeverMacros.lua`, `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverTrainerData.lua` (DRUID),
  `Modules/ForeverClassVendorData.lua`. Let op: de trainerlijst komt van What's Training? (een claim in de repo, geen DB2).
- GEMETEN = in een genoemde bron gezien. AFGELEID = geredeneerd.

## Eerst: de Innervate-code (vraag van Rob)

- 24858 = **Moonkin Form** in Forever: GEMETEN (SpellName, DB2 1.60.1.71346). Het is een talent en "prevents the use of healing
  spells" (Wowhead Forever-tooltip), level 40 (SpellLevels).
- SpellShapeshift van Innervate 29166: `ShapeshiftMask_0 = 1073741826` = 2^30 + 2, `ShapeshiftExclude_0 = 0`. GEMETEN.
- SpellShapeshiftForm (GEMETEN): form 2 = Tree Form, form 31 = Moonkin Form, form 1 Cat, 3 Travel, 4 Aquatic, 5 Bear.
  Bit n van de mask = form n+1 (AFGELEID uit de bekende layout; klopt met de twee bits: bit 1 = form 2 Tree, bit 30 = form 31 Moonkin).
  Dus Innervate staat **in Moonkin Form en Tree Form** in de mask. De mask stond bij Cat/Bear/Travel/Aquatic niet. AFGELEID uit GEMETEN.
- Zelfde vorm-data (GEMETEN): Regrowth 8936 en Healing Touch 5185-5189 hebben `Exclude_0 = 1073741824` (Moonkin uitgesloten),
  mask 2. Dus in Moonkin Form kun je ze echt niet casten; dat klopt met de `/cancelform` in de Moonkin-heal-macro.
- SpellMisc Innervate: `Attributes_2 = 524288` (0x80000) heeft ook Healing Touch. AFGELEID: dat is de vlag "NOT_NEED_SHAPESHIFT"
  uit andere spel-emulators; ik heb de betekenis in Forever niet gemeten. Het verandert het oordeel niet: `/cancelform` vooraf is in
  alle gevallen onschadelijk.
- Code: `GetShapeshiftFormInfo(i)` via `pcall` geeft `ok, icon, active, castable, spellID`, dus `sid` is het 5e argument. Dat klopt.
  `/cancelform [noform:N]` met N = index van 24858 op de formbar (AFGELEID: standaard Blizzard-macro-regel). Geen Moonkin geleerd ->
  geen index -> gewone `/cancelform` (ook goed, want dan kun je ook niet in Moonkin staan).
- **Oordeel code: KLOPT.** `[noform:N]` laat Innervate in Moonkin Form toe (cancelform wordt dan niet uitgevoerd, Innervate staat
  in de mask). Opmerking: dezelfde macro verlaat ook Aquatic en Tree Form (alleen Moonkin blijft); dat staat niet in de zin.

## Per zin

### Zin 1 - FMAC_C_DRUID_HEALTOUCH: KLOPT
- Healing Touch Rank 4 = spell 5188 ("Rank 4"): GEMETEN (Spell NameSubtext_lang). Rank 5 = 5189.
- Level: 5188 = 20, 5189 = 26 (SpellLevels BaseLevel): GEMETEN. Trainerdata (ForeverTrainerData) heeft ook `l=20` en `l=26`.
- Kosten (Wowhead Forever-tooltip): 5188 = 190 mana, 5189 = 280 mana: GEMETEN. Dus Rank 4 is goedkoper dan de topgraad vanaf 26.
- Macro: Ctrl gebruikt `{5188:rank}`, anders `{5185}`; `[@mouseover,help,nodead][help,nodead][@player]`: GEMETEN in de code
  (ForeverMacros.lua regel 537-539).

### Zin 2 - FMAC_C_DRUID_INNERVATE: KLOPT
- Innervate 29166 = Innervate, level 40: GEMETEN. Moonkin blijft, zie de sectie hierboven: GEMETEN + AFGELEID.
- "Leaves Bear, Cat or Travel Form": de macro cancelt elke vorm behalve Moonkin. Het is dus te kort (Aquatic, Tree ook), maar
  niet fout. Dire Bear = dezelfde form 5 (Bear). AFGELEID.
- Doel: `[@mouseover,help,nodead][help,nodead][@player]`: GEMETEN in de code.

### Zin 3 - FMAC_S_DRUID_MOONKINHEAL: KLOPT
- `#showtooltip\n/cancelform\n/castsequence [@player] reset=10 {8936}, {24858}` (ForeverMacros regel 872-873): GEMETEN.
- Regrowth 8936 sluit Moonkin uit (Exclude_0 = 1073741824): GEMETEN, dus verlaten van de vorm is nodig.
- "press again within 10 seconds to go back": `reset=10` en tweede stap 24858 = AFGELEID uit de macro-syntax
  (de volgorde van een castsequence is standaard Blizzard-gedrag; niet in-game gemeten). Moonkin Form is een talent (level 40).

### Zin 4 - FMAC_C_DRUID_WILDBUFFS: KLOPT
- Mark of the Wild 1126, Thorns 467, Gift of the Wild 21849: namen GEMETEN (SpellName).
- Thorns: level 6 (SpellLevels, en ForeverTrainerData `l = 6, id = 467`): GEMETEN.
- Gift of the Wild: level 50 (SpellLevels), Reagents: Wild Berries (Wowhead Forever-tooltip): GEMETEN. Wild Berries = item 17021
  (ItemSparse): GEMETEN.
- "from a book": item 17682 "Book: Gift of the Wild", beschrijving "Teaches Gift of the Wild (Rank 1).", RequiredLevel 50,
  AllowableClass 32256 (bevat Druid): GEMETEN (ItemSparse). 21849 staat NIET in ForeverTrainerData (positieve controle: 467 staat er
  wel; de lijst is wel van What's Training?, dus een repo-claim). `ForeverClassVendorData.lua` heeft `{ 21849, 17021, 50 }`.
- Macro: Shift = 21849 (zonder mouseover/target-fallback), Ctrl = 467 met mouseover/target/jij, anders 1126 met
  mouseover/target/jij: GEMETEN in de code (regel 542-543). De zin zegt dat voor Shift ook niet; dus geen fout.

### Zin 5 - FMAC_C_DRUID_TRAVEL: KLOPT
- Macro `/cast [swimming] {1066}; [outdoors] {783}; {768}`: GEMETEN (ForeverMacros regel 544-545). 1066 = Aquatic Form,
  783 = Travel Form, 768 = Cat Form: GEMETEN (SpellName).
- Travel Form is "outdoors only": SpellMisc `Attributes_0` van 783 = 360464, van Cat 768 = 327696; het verschil is 32768 (0x8000).
  AFGELEID: 0x8000 = vlag "alleen buiten" in de bekende attribuutlijst. De vlag staat wel op Travel en niet op Cat/Aquatic: GEMETEN.
- "Press again ... to leave the form": het opnieuw casten van de vorm waarin je staat zet de vorm uit. AFGELEID (standaard
  Blizzard-gedrag); niet gemeten.
- Levels (SpellLevels): Aquatic 16, Cat 20, Travel 30. Onder level 30 is de macro dus niet volledig bruikbaar (code: `level = 30`,
  `warn = formbar`): niet in de zin.

### Zin 6 - key 4 why: KLOPT
- Swipe 779: level 16 (R1); SpellEffect `EffectChainTargets = 3`, dus tot 3 vijanden: GEMETEN. Vereist Bear: AFGELEID uit de
  vormdata van de spell (niet bekeken); de code zet Swipe op de bear-plek.
- Rip 1079: level 20; Wowhead Forever: "Requires Cat Form", finishing move: GEMETEN.
- Insect Swarm 5570: level 20, in Forever een talent (Wowhead Forever-tooltip): GEMETEN. De sleutel toont het alleen als je het
  hebt (AFGELEID uit de rest van de blokcode; hier niet gecontroleerd). De zin zegt niet dat iedereen het heeft.

### Zin 7 - key E why: TWIJFEL (klein)
- Feral Charge (Bear), spell 1238122: "Requires Bear Form / Dire Bear Form", chargeert, immobilizes en onderbreekt een cast
  4 sec, cooldown 15 sec: GEMETEN (Wowhead Forever-tooltip). Dus "in Bear Form Feral Charge stops a cast": klopt.
- Feral Charge (Cat), spell 414924: "Leap behind an enemy.", vereist Cat Form, cooldown 30 sec: GEMETEN. Dus "in Cat Form it only
  leaps behind the enemy": klopt. Feral Charge is een talent en level 20 (SpellLevels).
- **TWIJFEL:** "a caster druid has none" (geen onderbreker in caster-vorm) is AFGELEID. Ik heb in Forever niet alle druid-spells op een
  Interrupt-effect gecontroleerd; een lege zoek is geen bewijs. Voorstel als de poort strikt wil zijn: laat de zin eindigen bij "...it
  only leaps behind the enemy" of zeg "a caster druid has no kick on this key".

### Zin 8 - key SHIFT-4 why: KLOPT
- Swiftmend 18562: "Instantly heals a target with your active Rejuvenation or Regrowth effect for an amount equal to the full
  duration of the periodic effect." (Wowhead Forever-tooltip): GEMETEN. Het is een talent.
- "the cat's Ferocious Bite is on X": `["X"] = { bear = "Demoralizing Roar", cat = "Ferocious Bite", ... }` (ForeverBlock_Druid.lua
  regel 98): GEMETEN in de code.

## Nog open (niet gemeten)
- In-game gedrag van `/castsequence reset=10` (zin 3) en de form-toggle (zin 5); alleen afgeleid.
- Of een druid in caster-vorm in Forever een onderbreker heeft (zin 7, het stukje "has none").
