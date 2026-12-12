# Releasepoort 12 dec 2026: alle nieuwe class-zinnen van vandaag (Forever)

Doel: een mini-controleronde (A + B, los van elkaar) op elke Engelse zin hieronder. Per zin: klopt hij voor Forever
build 1.60.1.71346? Zoek de zin op met grep (de tekst staat hier verkort; de plek staat erbij).

## Blok 1: Class Tuning 7 dec (Bouwchat 12-12 (4), commit 07059b7)
1. Rogue Assassination, `Modules/ForeverHowToPlay.lua` (grep "Mutilate"): "50% more damage on a poisoned enemy".
2. Rogue Subtlety, zelfde bestand (grep "Boot Knife"): "Shank can give 2 combo points; when it does, your next finisher
   costs 10 Energy less."
3. Paladin, zelfde bestand (grep "Seal of Fury"): "an absorb shield as big as the seal's Holy damage on that hit".
4. Paladin, `Locales/enUS.lua` FWADV_PAL_4: dezelfde Seal of Fury-zin.
5. Shaman Elemental, ForeverHowToPlay.lua (grep "Lightning Mastery"): "cooldown 2 minutes".
6. Shaman Enhancement (grep "The stacks only work for Lightning Bolt"): "(faster, cheaper and stronger)".
7. Shaman Elemental eerste regel (grep "Call of Thunder halves"): de mana-zin met Call of Thunder vanaf 30.

## Blok 2: Hunter (commits 5753346, 8a6f51e)
8. `Locales/enUS.lua` FMAC_C_HUNTER_PETCARE: "No pet: Call Pet. Pet dead: hold Shift for Revive Pet. Otherwise: Mend
   Pet (from level 12)." (macro: `Modules/ForeverMacros.lua` key petcare).
9. FMAC_C_HUNTER_MELEEWEAVE: "…Mongoose Bite when it lights up (from level 16), and Raptor Strike on your next swing."
10. ForeverHowToPlay.lua BM + MM: "Rapid Fire (**Q**, from 26; cooldown 5 minutes; Rapid Killing makes it shorter)".
11. ForeverHowToPlay.lua Hunter "What comes later": "- 40: Volley (block D), from the trainer: you keep firing at a spot
    you pick, and every enemy there takes Arcane damage; use it on a group of enemies."
12. ForeverHowToPlay.lua MM: "Trueshot Aura … more Ranged Attack Power for your party or raid within 45 yards, for 30
    minutes."
13. ForeverHowToPlay.lua SV: "Predator's Edge … from 25. From 30, in the row of Strider Kick: Expose Prey,
    Resourcefulness, Survivalist's Discipline."
14. enUS FWADV_HUN_1: "<S:75>, <S:3044>, <S:1978>, <S:19434>, <S:2643> and your other shots need one."
15. enUS FWIW_REAGENTS_B: "Hunters shoot arrows (bow or crossbow) or bullets (gun)…"
16. Code: Ctrl-Z-drankje = grootste heal/mana nu (`Modules/ForeverReadyBoardData.lua` ns.ForeverBestConsumable +
    de heal/mana-getallen in hpot/mpot). Aspect-knop biedt nooit Cheetah/Pack (`Modules/ForeverBuffs.lua` neverPick).

## Blok 3: Rogue (commit 1e44b24 + de derde check)
17. ForeverHowToPlay.lua Assassination: "Seal Fate … can give you an extra point (a 33% chance per talent point, so always
    with all 3)."
18. enUS FMAC_C_ROGUE_OPENER: "From Stealth: Ambush (from level 18, needs a dagger), Shift = Cheap Shot (from 26), Ctrl =
    Garrote (from 14)."
19. enUS FMAC_C_ROGUE_PICKPOCKET: "then Cheap Shot (from level 26; Shift = Garrote, from 14)".
20. enUS FMAC_C_ROGUE_STEALTH "(from level 10; …)", FMAC_C_ROGUE_FINISHER "Ctrl = Slice and Dice (from level 10)".
21. enUS FMAC_S_ROGUE_COLDBLOOD: "…Cold Blood and Mutilate instead (once you have Mutilate)."
22. enUS FWADV_ROG_4: "(a talent, level 40 at the earliest, up to 5 levels sooner with the Legacy perk Talented)".
23. enUS FWADV_ROG_5: "best with a dagger (<S:16511> hits harder with a dagger equipped, <S:14278> with one in your main
    hand)".
24. enUS FWIW_POISONS_B: "Crippling Poison (20) makes the enemy move 50% slower for 12 seconds (30% chance)."
25. enUS FMAC_C_ROGUE_BLIND "Blind costs a Blinding Powder."; FMAC_S_ROGUE_PREPARATION "Vanish costs a Flash Powder."
26. Code: gif-knop kiest Instant, dan Deadly, dan de rest (`Modules/ForeverBuffs.lua` POISON_PRIO / PICK_ORDER).

## Blok 4: Druid (derde check)
27. ForeverHowToPlay.lua Druid tank: "5. Lacerate (**2**, from 25, a talent): build it to 5 stacks, then keep casting it as
    your filler so the stacks never run out (they last 15 seconds)."
