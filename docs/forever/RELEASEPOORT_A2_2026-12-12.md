# Releasepoort ronde A, deel 2 (blok 2 Hunter, zin 8-16; blok 3 Rogue, zin 17-26), 12 dec 2026

WoW: Forever, build 1.60.1.71346. Alleen lezen. Gestopt op verzoek van de coordinator (beurtengrens).
GEMETEN = zelf gezien in Forever DB2 (via `tools/gamedata.py`, build 1.60.1.71346, 12 dec 2026) of in de code/het bestand dat erbij staat.
AFGELEID = geredeneerd. "Overgenomen" = uit een HUNTER_/ROGUE_-rapport, door mij niet herhaald.
Een lege zoekuitkomst bewijst niets; ik heb er geen als bewijs gebruikt.

## Samenvatting

- FOUT: geen.
- TWIJFEL: 8, 13, 18 (alleen het stukje "needs a dagger"), 21 (macro niet gelezen), 25.
- NIET NAGEKEKEN (of alleen overgenomen): 15, 22; 14 en 17 alleen overgenomen; 13 deels; 21 en 25 de kern.
- OK: 9, 10, 11, 12, 16 (logica), 19, 20, 23, 24, 26.

## Blok 2: Hunter

**8. OK-met-opmerking, TWIJFEL (laag).** FMAC_C_HUNTER_PETCARE "No pet: Call Pet. Pet dead: hold Shift for Revive Pet. Otherwise: Mend Pet (from level 12)."
- GEMETEN, ForeverMacros.lua 405-444: `/cast [@pet,dead][mod:shift] Revive Pet(982); [nopet] Call Pet(883); Mend Pet(136)`.
- GEMETEN, ForeverTrainerData.lua: Mend Pet 136 op level 12. Spell 883 "Summons your pet to you", 982 "Revive your pet ... $s1% of its health", 136 "Heals your pet ... every second while you focus" (DB2 Spell).
- GEMETEN, ForeverBuffs.lua 768-775: in Forever verdwijnt een dode pet als unit (Rob, 10 dec). Dan is `[@pet,dead]` waarschijnlijk nooit waar en komt een dode pet onder `[nopet]` (Call Pet, fluit alleen). Dan is Shift echt nodig. De zin klopt dan.
- AFGELEID: als de dode pet toch als unit blijft bestaan, doet de macro Revive Pet ook zonder Shift. De zin zegt dan "hold Shift", terwijl het ook zonder gaat. Dat is geen schade. Met Shift en een levende pet cast de macro ook Revive Pet (fout van de speler, het spel weigert).
- Voorstel: laten staan. Wil je preciezer zijn: "Pet dead: Revive Pet (hold Shift if it does not start by itself)." Test in het spel met een dode pet, met en zonder Shift.

**9. OK.** FMAC_C_HUNTER_MELEEWEAVE.
- GEMETEN: Mongoose Bite 1495 op level 16 (ForeverTrainerData). Spell 1495: "Can only be performed after you dodge" = "when it lights up". Raptor Strike 2973 is "on next swing" (HUNTER A, overgenomen; Attributes bit 0x4).
- GEMETEN, macro: `/startattack`, `/cast 1495`, `/cast 2973`. Klopt met de zin.

**10. OK.** "Rapid Fire (Q, from 26; cooldown 5 minutes; Rapid Killing makes it shorter)".
- GEMETEN: Rapid Fire 3045 op level 26 (trainer). SpellCooldowns 3045: CategoryRecoveryTime 300000 ms = 5 minuten.
- GEMETEN: Rapid Killing 415405 (DB2 Spell): "Reduces the cooldown on your Rapid Fire ability by ${$m1/-60000} min". Het is een talent in ForeverTalentNext.lua 323.
- Niet gemeten: dat de toets Q is (MH-keuze, geen spelfeit).

**11. OK.** "40: Volley (block D), from the trainer: ... every enemy there takes Arcane damage".
- GEMETEN: Volley 1510 op level 40 (ForeverTrainerData 300). Spell 1510: "Continuously fires a volley of ammo at the target area, causing $1279721s1 Arcane damage to enemy targets within $a1 yards every $t3 sec". Dit vult het gat dat HUNTER A (T3) liet: werking nu gemeten.
- AFGELEID: "a spot you pick" (target area = grondgericht). Niet apart gemeten.

**12. OK.** Trueshot Aura, 45 yards, 30 minuten.
- GEMETEN: Trueshot Aura 1299346 (r1) en 1299348 (r2): SpellEffect aura 124 (ranged attack power), 15 resp. 30, EffectRadiusIndex 11 = SpellRadius 11 = 45 yards. SpellMisc DurationIndex 30 = SpellDuration 1800000 ms = 30 minuten.
- Niet apart gemeten: dat het een MM-talent is en op level 25 staat (HowToPlay 887).

**13. TWIJFEL (niet af).** "Predator's Edge ... from 25. From 30, in the row of Strider Kick: Expose Prey, Resourcefulness, Survivalist's Discipline."
- GEMETEN: Predator's Edge bestaat als spell 1310627 (DB2 SpellName).
- NIET gemeten: de levels 25 en 30, de rij van Strider Kick (1317257), en dat Expose Prey, Resourcefulness en Survivalist's Discipline echt op die rij staan. Ik vond de namen niet in ForeverTalentNext.lua of andere module. HUNTER A noemt ze ook niet.
- Voorstel: eerst meten: SpellName-ID's van de drie, dan TraitDefinition -> TraitNodeEntry -> TraitNode (positie, rij, TraitTree). Tot dan niet naar spelers sturen, of de zin inkorten tot wat gemeten is: "Predator's Edge (a talent, passive)".

**14. OK (overgenomen).** FWADV_HUN_1.
- Overgenomen uit HUNTER_CONTROLERONDE_A (GEMETEN daar): Serpent Sting 1978, Concussive Shot, Scatter Shot en Sniper Shot hebben EquippedItemSubclass-masker 262156 (boog, geweer, kruisboog, geen thrown). Door mij niet herhaald. Spell 75, 3044, 19434, 2643 idem volgens dat rapport en de eerdere tekst.

**15. NIET NAGEKEKEN.** FWIW_REAGENTS_B "Hunters shoot arrows (bow or crossbow) or bullets (gun)...".
- HUNTER A zegt (AFGELEID, Robs regel): quiver-bonus alleen met boog of kruisboog. Door mij niet zelf gemeten.

**16. OK (logica gelezen), getallen niet herhaald.**
- GEMETEN, ForeverReadyBoardData.lua 336-376 (`ns.ForeverBestConsumable`): hpot in drie groepen (gewoon + rejuvenation, dan Discolored, dan SoD), binnen een groep de grootste heal, bij gelijk de lijstvolgorde. Restored (pct) = pct x `UnitHealthMax` (mana: `UnitPowerMax(player,0)`). Level-filter `lvl >= e.lvl`. Voor hs en bandage: eerste in de lijst. Dit komt overeen met de zin "grootste heal/mana".
- GEMETEN, ForeverBuffs.lua 208-220 (`PickChoice`): neverPick (Cheetah, Pack) wordt overgeslagen voor "last" en voor "first". 223-231: ze worden ook niet genoemd. De hunterAspect-definitie (62-70) heeft neverPick. De `add(list,key,neverPick)`-plek (803-815) en het pad op 358 heb ik niet opnieuw gelezen (AFGELEID dat ze dezelfde functie gebruiken).
- NIET herhaald: de heal- en manacijfers in hpot/mpot tegen DB2 (de commentaar zegt: gemeten 12 dec). Dat zijn ~25 items; ik heb er geen gemeten.

## Blok 3: Rogue

**17. OK (overgenomen getal).** Seal Fate "33% per talent point, so always with all 3".
- GEMETEN: spell 14186 "Your critical strikes from abilities that add Combo Points have a $m1% chance to add an additional Combo Point." (DB2 Spell). Het getal komt uit het trait-curve.
- Overgenomen uit ROGUE_CONTROLERONDE_A1: TraitNodeEntry 130439 MaxRanks 3, curve 83040: 33/66/100%. Niet herhaald.

**18. OK op levels en macro; TWIJFEL (laag) op "needs a dagger".**
- GEMETEN, ForeverTrainerData: Garrote 703 op 14, Ambush 8676 op 18, Cheap Shot 1833 op 26.
- GEMETEN, ForeverMacros.lua opener: `[stealth,mod:shift] Cheap Shot; [stealth,mod:ctrl] Garrote; [stealth] Ambush; Sinister Strike`. Klopt met de zin (Shift = Cheap Shot, Ctrl = Garrote).
- NIET gemeten: dat Ambush een dolk eist (SpellEquippedItems 8676). AFGELEID uit Classic-kennis.
- Voorstel: meet `SpellEquippedItems SpellID=8676` (met 14278 als positieve controle), of laat "needs a dagger" weg.

**19. OK.** FMAC_C_ROGUE_PICKPOCKET.
- GEMETEN: macro `[stealth] Pick Pocket(921)` dan `[stealth,mod:shift] Garrote(703); [stealth] Cheap Shot(1833); Sinister Strike`. Levels als bij 18 (Cheap Shot 26, Garrote 14). Pick Pocket 4.

**20. OK.** Sprint 2983 en Slice and Dice 5171 staan op level 10 (ForeverTrainerData). Het "from level 10" in FMAC_C_ROGUE_STEALTH slaat op Sprint (Stealth zelf is level 1). DB2 SpellName bevestigt de ID's.

**21. TWIJFEL (macro niet gelezen).** FMAC_S_ROGUE_COLDBLOOD "...hold Shift for Cold Blood and Mutilate instead (once you have Mutilate)."
- GEMETEN: Mutilate is spell 399956 (DB2 SpellName), "Damage increased by $m4% against Poisoned targets" (DB2 Spell).
- NIET gelezen: de COLDBLOOD-macro in ForeverMacros.lua en het level/de bron van Mutilate. Ik kan dus niet zeggen of de macro echt Shift = Cold Blood + Mutilate doet.
- Voorstel: lees de macro (grep "COLDBLOOD" / key coldblood) en meet waar Mutilate vandaan komt (talent of trainer).

**22. NIET NAGEKEKEN.** FWADV_ROG_4 "a talent, level 40 at the earliest, up to 5 levels sooner with the Legacy perk Talented".
- Niet gemeten: het talent-level en de perk "Talented". In de repo zegt ForeverHowToPlay.lua 908 hetzelfde over de perk ("up to 5 levels sooner"), maar dat is geen meting.

**23. OK.** FWADV_ROG_5.
- GEMETEN, DB2 Spell: Hemorrhage 16511 "$m4% weapon damage ($m5% if a Dagger is equipped)". Ghostly Strike 14278 "$s1% ($m4% if a Dagger is equipped in your Main Hand) weapon damage". De namen en de dolkvoorwaarden kloppen met "<S:16511> hits harder with a dagger equipped, <S:14278> with one in your main hand".

**24. OK.** "Crippling Poison (20) makes the enemy move 50% slower for 12 seconds (30% chance)."
- GEMETEN: slow = spell 3409, SpellEffect aura 33, EffectBasePointsF -50 (50%). Duur: SpellMisc DurationIndex 29 = SpellDuration 12000 ms. Kans: SpellAuraOptions 3408 ProcChance 30. Level 20: Crippling Poison 3420 op level 20 (ForeverTrainerData).
- Opmerking: alleen rank 1 gemeten. Hogere ranks niet.

**25. NIET NAGEKEKEN (TWIJFEL).** "Blind costs a Blinding Powder." / "Vanish costs a Flash Powder."
- ForeverTrainerData heeft Blinding Powder 6510 op level 34 en Blind 2094 op 34, maar ik heb SpellReagents voor Blind en Vanish (1856) niet gemeten. AFGELEID uit Classic.
- Voorstel: `SpellReagents SpellID=2094,1856` (met een spell dat zeker een reagent heeft als positieve controle).

**26. OK.** Gif-knop: Instant, dan Deadly, dan de rest.
- GEMETEN, ForeverBuffs.lua 441-459: POISON_PRIO Instant (8928, 8927, 8926, 6950, 6949, 6947) = 1, Deadly (20844, 8985, 8984, 2893, 2892) = 2, rest van de rogue-lijst = 3, anderen 4; sort op p, dan op lijstvolgorde. Klopt met de zin.
- AFGELEID: dat dit de item-ID's van Instant/Deadly Poison zijn (uit Classic-kennis, niet gemeten). Niet gemeten of `d.rogue` voor alle gifitems gezet is.

## Wat ik niet kon doen

- Deel 13: levels en talentrij. Deel 15, 22, 25: niet nagekeken. Deel 21: macro niet gelezen.
- 14 en 17: alleen overgenomen uit eerdere rapporten.
- 16: de hpot/mpot-getallen niet herhaald.
- De probe-job is een paar keer door een andere helper overschreven; elke uitkomst hierboven is gecontroleerd op mijn eigen "job:"-regel.
