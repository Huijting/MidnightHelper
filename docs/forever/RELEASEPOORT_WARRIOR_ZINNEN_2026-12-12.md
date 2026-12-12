# Releasepoort Warrior — nieuwe Engelse zinnen (12 dec 2026)

Uit de Warrior-controleronde (A+B × 3 stukken + derde check, `WARRIOR_CONTROLERONDE_*` en `WARRIOR_DERDE_CHECK_*`).
Per zin: bestand/key, de nieuwe tekst. Controleer of elke bewering klopt voor WoW Forever (build 1.60.1.71346).

## Deel 1

1. `Modules/ForeverHowToPlay.lua` Warrior class-blok (Bloodrage, F1): "Bloodrage (10): gives you Rage right away and a bit
   more over a few seconds. It costs 20% of your base health, so less than a fifth once your gear adds Stamina. Cooldown 1 minute."
2. `ForeverHowToPlay.lua` Warrior rol-blok "20:": "Spearing Strike (F3, a talent, Battle Stance only) at 25: an extra hard
   hit on Giants, Dragonkin and mounted enemies, and it knocks riders off their mount."
3. `ForeverHowToPlay.lua` "Level and tank as a Warrior": "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an
   Alliance city, open to both) from 13, Wailing Caverns from 15, the Deadmines from 17."
4. Zelfde blok: "In Forever, Defensive Stance raises all your threat by 80%, so enemies stay on you."
5. Zelfde blok, Stats for tanking: "Stamina first. … For threat: hit." (Expertise weggehaald.)
   ⚠️ TERUGGEDRAAID na releasepoort B1: Expertise bestaat wél in Forever (DB2 30919 "Weapon Expertise", 1213201; zes
   tankgidsen 21 nov-11 dec). Mijn eigen meting (ItemSparse bonusStat 37: 4 items) keek alleen naar item-stats; te smal.
   Tekst weer "For threat: hit and expertise." in alle talen.
6. `FWADV_WAR_7`: het talent Weaponmaster is nu `<S:1290261>` (was 12281): "the Arms talent Weaponmaster: axes and
   polearms give crit, maces and staves ignore armor, swords give extra attacks … Weaponmaster needs 20 points in Arms."
7. `FMAC_S_WARRIOR_MORTALSTRIKE`: "Mortal Strike (cuts the enemy's healing) with auto-attack; hold Shift for Hamstring to
   slow instead (Battle or Berserker Stance)."
8. `FMAC_S_WARRIOR_DEATHWISH`: "Burst: Bloodrage (costs some health), Death Wish and your lower trinket (slot 14) in one press."

## Deel 2

9. `FMAC_S_WARRIOR_REVENGE`: "Revenge (Defensive Stance) with auto-attack; hold Shift to also raise Shield Block (from
   level 16, needs a shield)."
10. `FMAC_C_WARRIOR_TAUNT`: "Taunts the enemy under your mouse, else your target; Shift = Mocking Blow (from level 16).
    Swaps stance first if needed."
11. `FMAC_C_WARRIOR_SHIELDBASH`: "Interrupts your focus, else your target: Shield Bash (needs a shield), or Pummel in
    Berserker Stance (from level 38)."
12. `FHOWTO_EARLY_BRAGE_FMT`: "An enemy that fears or saps? Berserker Rage first: for 10 seconds you cannot be feared,
    sapped or incapacitated, and hits you take give you extra Rage."
13. `FHOWTO_EARLY_RETAL_FMT`: "Several enemies hitting you up close? Retaliation: for 15 seconds you hit back at each enemy
    that hits you from the front, up to 30 times."
14. `FHOWTO_EARLY_DISARM_FMT`: "A strong enemy with a weapon hits you very hard? Disarm takes its weapon away for 10
    seconds. It only works on an enemy that holds a weapon (most beasts do not). Defensive Stance only."
15. `FMAC_C_WARRIOR_CHARGE`: "Charge out of combat, Intercept in combat (from level 30); switches to the right stance first
    if needed (with Vanguard, Charge also works in Defensive Stance)." + code `WarriorChargeTpl` in
    `Modules/ForeverMacros.lua`: met Vanguard (1310317) `[nocombat,stance:1/2] Charge`, anders `[nocombat,stance:1]`.
16. `Modules/ForeverBlock_Warrior.lua` keys12: `SHIFT-C` = Spearing Strike, alleen Battle Stance ("talent strike from 25").
