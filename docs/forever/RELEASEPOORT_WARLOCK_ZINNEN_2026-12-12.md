# Releasepoort Warlock — nieuwe Engelse zinnen en code (12 dec 2026)

Uit de Warlock-controleronde (A+B × 3 stukken + derde check, `WARLOCK_CONTROLERONDE_*` en `WARLOCK_DERDE_CHECK_*`).
Controleer of elke bewering klopt voor WoW Forever (build 1.60.1.71346).

## Deel 1 (ForeverHowToPlay.lua, Warlock class-blok r.429-477 en rol-blok r.990-1062)

1. Class-blok, Inferno: "**Inferno** (50) is on **F3**. You learn it from a class quest in Felwood, not from the trainer.
   Each cast needs an Infernal Stone. Cooldown 1 hour. Only outdoors. The Infernal obeys you for 5 minutes; after that you
   must take it over with Subjugate Demon, or it attacks you."
2. Class-blok "What comes later" 20: "Curse of Tongues (from 26) is rarely used."
3. Class-blok beginnersfout Fear: "... Watch where it runs. (Curse of Recklessness does not help here: an enemy with that
   curse ignores Fear.)"
4. Affliction 20: "Amplify Curse (**Shift-3**, a talent): your next Curse of Weakness or Bane of Agony is 50% stronger, or
   your next Curse of Exhaustion 20%; use it within 30 seconds; cooldown 3 minutes."
5. Demonology 20: "Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is 6
   seconds faster and 50% cheaper; cooldown 5 minutes."
6. Demonology 50: "Inferno (**F3**, class quest in Felwood): an Infernal; 1 Infernal Stone each time; cooldown 1 hour;
   only outdoors. It obeys you for 5 minutes, then take it over with Subjugate Demon."

## Deel 2 (macro's, blok, wapen- en race-teksten)

7. `FMAC_S_WARLOCK_DEMONSAC`: "Sacrifices your demon for its 2-hour buff, then summons another one: Imp; Shift =
   Voidwalker, Ctrl = Succubus, Alt = Felhunter (the same keys as your Summon macro). Pick a different demon from the one
   you sacrificed, or the buff is gone. Comes with Demonic Pact (from level 40)."
   + code `WarlockDemonSacTpl` (ForeverMacros.lua): zonder Demonic Pact (425464) geen macro ("from level 40", via
   ns.ForeverTalentLevel(40)); macro `/cast {18788}` + `/cast [mod:shift] {697}; [mod:ctrl] {712}; [mod:alt] {691}; {688}`.
8. `FMAC_C_WARLOCK_FEAR`: "Fears the enemy under your mouse, else your target (then your demon comes back first); Ctrl =
   Banish instead." (macro: `/petfollow [nomod,@mouseover,noexists]`)
9. `FMAC_C_WARLOCK_DEMONBUTTON`: "... Careful with the Voidwalker: Sacrifice kills it for a shield, and a new one costs a
   Soul Shard."
10. `FMAC_C_WARLOCK_SUMMON`: "... In combat it uses Fel Domination too (a talent, from level 25)."
11. `FHOWTO_EARLY_SHARD_FMT`: "Need a Soul Shard? %s (%s) as the last hit: a kill with it always gives one (not from grey,
    too-easy enemies)."
12. `ForeverBlock_Warlock.lua` SHIFT-Q why: "second cooldown: next Curse of Weakness or Bane of Agony 50% stronger, Curse
    of Exhaustion 20% (talent)".
13. `FWADV_WLK_7`: "... put the stone on your weapon, not in your off-hand; a wizard oil works on top (Lesser Wizard Oil
    20746 from level 30, Wizard Oil 20750 from level 40)."
14. `FRACE_GNO_C_WLK`: "Pure damage over time (DoT) spells like Corruption (172) get nothing from Eureka. Immolate (348)
    costs less and its first hit does more, but its burning does not. Drain Life (689), Drain Soul (1120) and Wrack
    (1316697) get the full bonus on every tick."

## Wat zelf GEMETEN is (Bouwchat 12-12 (7), Wowhead Forever-tooltips 12 dec)

704 Curse of Recklessness ("ignore Fear and Horror"), 18708 Fel Domination (6 s, 5 min), 1122 Inferno (5 min, outdoors,
Subjugate), 18288 Amplify Curse (50%/20%, 30 s), 7812 Sacrifice, 1120 Drain Soul ("Non-trivial targets").

## Open, niet gebouwd

- Geen Demonology-talentvolgorde in ForeverTalentNext.lua (A3 + B3): spelers met richting 2 zien "no talent order yet".
- FRACE_GNO_2 (algemeen) is misschien te stellig over DoTs (derde check, niet gemeten).
- Eureka/Immolate: TESTLIJST (eerste klap en ticks in het combat log, met en zonder Eureka).
