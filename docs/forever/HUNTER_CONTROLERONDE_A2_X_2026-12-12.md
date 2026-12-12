# Hunter controleronde A, deel X (12 dec 2026)

Forever, build 1.60.1.71346. Alleen gelezen, niets veranderd.
Bronnen: Forever DB2 via gamedata (SpellCooldowns, Spell, Talent, SpellMisc, SpellDuration; build 1.60.1.71346, cache 12 dec 2026),
Modules/ForeverTrainerData.lua en de code zelf. Geen browser gebruikt, dus geen Blizzard-hotfixes en geen Wowhead-tooltips.

## FOUT

**F1. Pet-macro: een dode pet krijgt Call Pet, geen Revive Pet**
- Plek: `Locales/enUS.lua:6108` (FMAC_C_HUNTER_PETCARE) en `Modules/ForeverMacros.lua:425`.
- Oude zin: "No pet: Call Pet. Dead pet or Shift: Revive Pet. Otherwise: Mend Pet (from level 12)."
- Macro: `/cast [@pet,dead][mod:shift] {982}; [nopet] {883}; {136}`
- Waarom: MH heeft dit zelf al gezien. Zie `Modules/ForeverBuffs.lua:129-134`: op 10 dec 2026 meldde Rob in-game (Hunter 15) dat
  een dode pet in Forever geen unit meer is (`UnitExists("pet")` false). De knop bood daardoor Call Pet, en die "fluit alleen".
  - GEMETEN: Robs melding in-game, 10 dec 2026, vastgelegd in de code.
  - AFGELEID: de macro-voorwaarden zien hetzelfde. Dan klopt `[@pet,dead]` niet en is `[nopet]` waar. Zonder Shift cast de macro dus
    Call Pet.
- Nieuwe zin: "No pet: Call Pet. Pet dead: hold Shift for Revive Pet. Otherwise: Mend Pet (from level 12)."
- Code-advies (mag ook): bouw de macro buiten een gevecht opnieuw zodra `ns.ForeverPetDeadWhy()` iets teruggeeft. Zet dan bij
  `[nopet]` `{982}` in plaats van `{883}`.

**F2. "Beste potion" op Ctrl-Z: een rejuvenation-potion komt na elke gewone healing potion**
- Plek: `Modules/KeyBlock.lua:776-785` (het Forever-deel van de vaste plek "potion") en
  `Modules/ForeverReadyBoardData.lua:246-273` (de lijst `hpot`).
- Belofte: `Locales/enUS.lua:4332` (CHANGELOG_5185_3) zegt "the best healing potion ... you carry".
- Waarom: de code pakt de eerste potion uit de lijst die je hebt en die je level mag gebruiken. Alle gewone potions staan vóór alle
  rejuvenation-potions. Volgens de getallen in die lijst zelf:
  - Major Rejuvenation Potion (18253, lvl 50, heal 1600) staat na Minor Healing Potion (118, heal 80).
  - Een Hunter van level 60 met allebei in zijn tas krijgt dus de potion van 80 op Ctrl-Z.
  - Ook Wildvine Potion (9144, heal 750) staat na Healing Potion (929, heal 320).
  - AFGELEID uit MH's eigen lijst. De heal-getallen heb ik niet opnieuw gemeten.
- Code-advies: sorteer de potions in je tas op hun echte heal, niet op hun plek in de lijst. Bij Restored rekent de code met
  pct × `UnitHealthMax("player")`. Laat Rob kiezen of Discolored onderaan blijft, want 75% komt terug als gif (zie het commentaar
  op regel 244).

## TWIJFEL

**T1. Meleeweave: "otherwise" klopt niet**
- Plek: `Locales/enUS.lua:6105` en `Modules/ForeverMacros.lua:419`.
- Oude zin: "Melee key: Mongoose Bite when it lights up (from level 16), otherwise Raptor Strike on your next swing."
- Waarom:
  - GEMETEN in SpellCooldowns: Raptor Strike 2973 heeft StartRecoveryTime 0 (geen GCD). Mongoose Bite 1495 heeft 1500.
  - AFGELEID: daarom loopt `/cast {2973}` ook als Mongoose Bite afgaat. Het is geen "anders", het gebeurt allebei. Dat is goed
    gedrag, alleen de tekst klopt niet.
- Nieuwe zin: "Melee key: Mongoose Bite when it lights up (from level 16), and Raptor Strike on your next swing."

**T2. Aimed/Multi: Ctrl zonder vijand onder de muis geeft Aimed Shot**
- Plek: `Locales/enUS.lua:6019` en `Modules/ForeverMacros.lua:691`.
- Oude zin: "... Ctrl = Multi-Shot on the enemy under your mouse. ..."
- Waarom (AFGELEID uit de macro): zonder mouseover valt Ctrl door naar `{19434}` (Aimed Shot).
- Code-advies: `[mod:ctrl,@mouseover,harm,nodead][mod:ctrl] {2643}`. Dan schiet Ctrl Multi-Shot op het doel. De tekst kan
  dan blijven.

**T3. Aspect-knop: je begint een gevecht in Cheetah**
- Plek: `Locales/enUS.lua:6156` en `Modules/ForeverMacros.lua:372-376`.
- De tekst klopt met de code. De twijfel gaat over het advies.
- Waarom:
  - Een Hunter begint een gevecht buiten combat. Als je vlak voor de pull drukt, krijg je Cheetah.
  - GEMETEN in de Spell-beschrijving van 5118: Cheetah daze't je bij een klap.
  - AFGELEID: pas als je in het gevecht opnieuw drukt, krijg je Hawk. Dat botst met KEEP_ONE in `ForeverHowToPlay.lua:3055-3057`,
    die Hawk of Beast aan wil houden.
- Advies: laat Rob kiezen. Optie 1: voeg aan de tekst toe "Press it again once the fight starts." Optie 2: verander de macro
  naar "geen toets = Hawk, Shift = Cheetah".

**T4. Pet-training: de kosten van een hogere rank**
- Plek: `Modules/ForeverPet.lua:296-300`.
- Waarom:
  - De code zet de volle prijs van de nieuwe rank (`top.tp`) tegen je vrije punten. Een lagere rank die de pet al kent, wordt
    niet meegeteld.
  - AFGELEID, niet gemeten in Forever: als Forever net als Classic bij een hogere rank alleen het verschil rekent, zegt MH
    "Nothing to teach now" terwijl het wel kan.
- Nameten: neem een pet die Bite rank N kent. Kijk in Beast Training wat rank N+1 kost en vergelijk dat met de tp in
  ForeverPetData.

**T5. Restored Healing Potion staat te hoog**
- Plek: `Modules/ForeverReadyBoardData.lua:248` (het commentaar zegt zelf: "place in the list is a guess").
- Waarom (AFGELEID, rekensom met de getallen uit de lijst):
  - Restored geeft 30% van je HP. De potion staat boven Superior (800).
  - Hij is pas beter dan Superior als je max HP boven 2667 ligt (800 / 0,30).
  - Daaronder heal je meer met Superior. Onder 1734 HP is ook Greater (520) beter, en onder 1067 HP ook Healing (320).
- Code-advies: hetzelfde als bij F2. Reken Restored om naar HP met je eigen max HP.

## Bekend punt: Cheetah of Pack als "laatste aspect" (ForeverBuffs.lua PickChoice, r. 202-213)

Volgens mij is dit een fout in de logica.
- De knop moet een aspect voor het gevecht aanhouden. Cheetah daze't je bij een klap (GEMETEN in Spell 5118).
- Pack daze't de hele groep. Dat staat in MH's eigen commentaar in `ForeverMacros.lua:373`; ik heb het niet zelf gemeten.
- Daarbij telt `HasAny` (r. 103-119) Cheetah en Pack als "aspect staat aan". De knop waarschuwt dus nooit dat je in een
  reis-aspect vecht.
- De aspect-macro laat Pack al bewust weg. De knop doet dat niet, dus ze zijn niet gelijk.
- Advies: sla Cheetah en Pack niet op als keuze (bij CHOICE_OF, r. 765 en verder). Of laat PickChoice ze overslaan, zodat hij
  terugvalt op Hawk, Monkey of Beast.

## Nagekeken en goed

**Macro's**
- INTIMIDATE, HAWK, SCATTER, SNIPERSHOT, STRIDERKICK, FEIGN, PETCONTROL en HUNTERSMARK: de tekst klopt met de macro en met de
  Spell-beschrijving in DB2.
- BESTIALWRATH: Rapid Fire 3045 en Bestial Wrath 19574 gebruiken allebei geen GCD (GEMETEN). Alles in één druk werkt dus.
  Slot 13 is de bovenste trinket.
- COUNTERATTACK en DETERRENCE:
  - Deterrence 19263 gebruikt geen GCD (GEMETEN).
  - Counterattack (talent 1312) heeft Deterrence (talent 1308) nodig (GEMETEN in Talent, PrereqTalent).

**Levels**
- Deze levels kloppen met ForeverTrainerData: Monkey 4, Hunter's Mark 6, Hawk 10, Mend Pet 12, Mongoose Bite 16, Cheetah 20,
  Feign Death 30.
- De talent-rijen (GEMETEN in Talent) kloppen met de macro-levels 20, 30 en 40:
  - TierID 2: Deterrence en Aimed Shot.
  - TierID 4: Counterattack, Scatter Shot en Intimidation.
  - TierID 6: Bestial Wrath.
  - Dat TierID 2/4/6 gelijk is aan level 20/30/40 is AFGELEID.

**FHOWTO_EARLY-teksten**
- FHOWTO_EARLY_STRONG_FMT (`enUS.lua:9097`) noemt geen cooldown. Het code-commentaar "Rapid Fire 5 min" klopt met DB2
  (300000 ms, GEMETEN).
- FTRAP (`enUS.lua:9177`) "frozen for 10 seconds or more" klopt (GEMETEN in SpellMisc en SpellDuration):
  - 3355 heeft DurationIndex 1 = 10000 ms.
  - 14308 heeft index 8 = 15000 ms.
  - 14309 heeft index 18 = 20000 ms.
- AGGRO met Disengage: in Forever verlaagt Disengage je threat en zet hij auto-attack uit (GEMETEN in Spell 781). Dat past bij
  een pet die tankt.

**Pet-regel en dode pet**
- De FDONOW_PET_*-teksten (`enUS.lua:8482-8487`) zeggen wat de code doet (`ForeverPet.lua:353-402`).
- De dode-pet-logica van de knop (`ForeverBuffs.lua:727-740`) doet wat het commentaar zegt.

## Niet kunnen nakijken

- Ziet een macro-voorwaarde `[@pet,dead]` een dode pet in Forever? Test in-game: laat de pet doodgaan en druk de petcare-macro
  zonder Shift.
- Ziet UNIT_HEALTH de pet dood vóór hij verdwijnt (`ForeverBuffs.lua:166-178`)? Zo niet, dan zet pas de foutmelding na Call Pet
  het geheugen. De eerste druk fluit dan nog.
- Heal-getallen van de potions en het "75% komt terug" van Discolored: niet opnieuw gemeten.
- De TP-regel bij een hogere rank in Forever (zie T4).
- Summon Hawk 1293241, Sniper Shot 1310687 en Strider Kick 1317257 vond ik niet in de Talent-tabel. Een lege zoektocht bewijst
  niets; ze staan misschien in een andere tabel.
- Aimed Shot 19434 staat in de Talent-tabel (talent 1345) én in ForeverTrainerData op level 20. Wat in het spel geldt, weet ik
  niet. De macro verschijnt alleen als je de spell kent, dus de speler merkt er niets van.
- Call Pet 883 en Revive Pet 982 staan niet in de trainerlijst. Waar je ze leert, heb ik niet nagekeken.
- De tekst van `SPELL_FAILED_CUSTOM_ERROR_63` (`ForeverBuffs.lua:140`).
- Of `/use 13` de GCD raakt. Dat hangt af van de trinket.
- Blizzard Forever-hotfixes en Wowhead Forever-tooltips: niet geraadpleegd.

FOUT 2 / TWIJFEL 5
