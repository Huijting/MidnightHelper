# Releasepoort Mage — nieuwe Engelse zinnen en code (12 dec 2026)

Uit de Mage-controleronde (A+B × 3 stukken + derde check, `MAGE_CONTROLERONDE_*` en `MAGE_DERDE_CHECK_*`).
Controleer of elke bewering klopt voor WoW Forever (build 1.60.1.71346).

## Deel 1

1. `Modules/ForeverHowToPlay.lua` Mage rol-blok (Arcane) "10:": "First talent: Improved Channeling (5 points; with all
   5, Arcane Missiles is no longer cut short when you are hit, and Arcane Blast and Arcane Wrath have a 70% chance not to
   lose cast time)."
2. `FMAC_S_MAGE_ARCANEWRATH`: "Presence of Mind (from level 30) for an instant Arcane Wrath; hold Shift to add both
   trinkets and Arcane Power (from 40)." + macro in `Modules/ForeverMacros.lua` (rij `arcanewrath`, level 25): nu ZONDER
   `/stopcasting` (Arcane Wrath 3,5 s cast).
3. `FMAC_S_MAGE_ICEBLOCK`: "Ice Block; press again to break it early. Shift = Cold Snap (Frost talent, from level 30), so
   Ice Block is ready again."
4. `FMAC_S_MAGE_ICELANCE`: "Stops your cast for Ice Lance (more damage to frozen enemies); Shift = Fire Blast, Ctrl = Cone
   of Cold (from level 26)."

## Deel 2

5. `FMAC_S_MAGE_ARCANEPOWER`: "Burst: both trinkets and Arcane Power, then Arcane Blast if you have it; it never cuts off a
   channel." + code `MageArcanePowerTpl` (ForeverMacros): met Arcane Blast (400574) bekend de oude macro, anders
   `#showtooltip {12042} /use 13 /use 14 /cast {12042}`. Grond: Arcane Power vraagt alleen Presence of Mind (TraitEdge 124786).
6. `FWADV_MAG_7`: "…Most need a staff, a few a dagger, and one (<I:277489|Scroll of Imbue Spark>) a sword. So for a Mage
   a staff has one extra plus."
7. `Modules/ForeverMainStats.lua` MAGE class-rij (zonder gekozen richting): `equal = true` → Intellect en Spirit tellen even
   zwaar, net als in alle drie de Mage-richtingen (BY_TREE.MAGE).
