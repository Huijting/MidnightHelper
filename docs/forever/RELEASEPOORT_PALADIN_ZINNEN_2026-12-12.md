# Releasepoort Paladin — nieuwe Engelse zinnen en code (12 dec 2026)

Uit de Paladin-controleronde (A+B × 3 stukken + derde check, `PALADIN_CONTROLERONDE_*` en `PALADIN_DERDE_CHECK_*`).
Controleer of elke bewering klopt voor WoW Forever (build 1.60.1.71346).

## Deel 1 (Modules/ForeverHowToPlay.lua)

1. Paladin class-blok "What it does": "A **blessing** is a buff you put on yourself or a friend; the long ones (Might,
   Wisdom, Kings) last 60 minutes, and a player can have only one blessing from you."
2. Paladin class-blok: "**Shift-C** = Purify (8): removes one poison and one disease from a friend (not magic, not curses)."
3. Holy rol-blok begin: "From level 1: Holy Light is there from the start (Undead Paladins get it at 2, from a quest)."
4. Holy rol-blok stap 7: "Poison or disease on a friend: Purify (**Shift-C**, from 8); later Cleanse (from 42), which also
   removes magic."
5. Paladin tank-blok (r.~1154): "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to
   both) from 13: Righteous Fury and Seal of Fury both come at 10."
6. Druid tank-blok (r.~1167): "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to both)
   from 13." (zelfde meting als de Warrior-ronde: LFGDungeons Faction -1)

## Deel 2 (macro's, blok, teksten)

7. `ForeverBlock_Paladin.lua` X why: "second defensive: absorbs damage for 8 seconds; not within a minute of Z or Blessing
   of Protection (Forbearance)".
8. `ForeverBlock_Paladin.lua` CTRL-R why: "Redemption brings a friend back; in a fight Divine Intervention: YOU die, and one
   party member is safe for 3 minutes (1-hour cooldown)".
9. `ForeverBlock_Paladin.lua` 4 why: "execute: Hammer of Wrath (44), only on an enemy at 20% health or less; before 44
   Exorcism here (Undead and Demons only)".
10. `FMAC_S_PALADIN_LIGHTSVIGIL`: "... Shift = Holy Shock (no cooldown on a Vigil target, heals party)." + macro: Shift
    zonder doel of mouseover = Holy Shock op jezelf (`[mod:shift,@player]` toegevoegd).
11. `FMAC_C_PALADIN_PROTECTALLY`: "... Alt = always you. On you: 6 seconds without attacking, and for a minute no Divine
    Shield, Divine Protection or Templar's Bulwark (Forbearance)."
12. `FMAC_C_PALADIN_DIVINESHIELD`: "Divine Shield, or Divine Protection until you learn Divine Shield at 34 (with Divine
    Protection you cannot attack); Shift = cancel it early."
13. `FMAC_S_PALADIN_RIGHTEOUS`: "Hammer of the Righteous (also hits up to 3 enemies near your target) with auto-attack. It
    shares its cooldown with Holy Strike." + macro zonder Shift (was Shift = Holy Strike; zelfde cooldown-categorie 2404).
14. `FMAC_S_PALADIN_JUDGEMENT`: "... Shift = Swift Judgement (talent, from 25), own cooldown."
15. `FMAC_C_PALADIN_HOLYLIGHT`: "... Shift = Flash of Light (from level 20)."
16. `FHOWTO_EARLY_TAUNT2_FMT`: "Enemy runs to someone else and %s is not ready? %s (%s), with Seal of Fury on."
17. `FWADV_PAL_8`: zin "The first one we found needs level 20." weggehaald (geen libram met level 20 in DB2, A3).

## Zelf GEMETEN (Bouwchat 12-12 (7), Wowhead Forever-tooltips 12 dec)

1152 Purify (1 disease + 1 poison), 4987 Cleanse (level 42, ook magie), 19752 Divine Intervention (sacrifices himself,
3 min, 1 uur, level 30), 1022 Blessing of Protection (6 s, geen aanval, Forbearance 1 min).

## Open, niet gebouwd

- Keuze voor Rob (via Sparring): Ret-stats. Klasse-rij PALADIN = Strength eerst met `later`-wissel naar Intellect bij
  Champion of the Light (35); BY_TREE.PALADIN[3] (Ret, de standaard) = `equal`, zonder wissel (A3 + B3).
- Hammer of the Righteous 407632: hoe je hem leert in Forever is ONBESLIST (alleen SoD-rune 410013 in DB2) → TESTLIJST
  `/dump IsPlayerSpell(407632)` op een Prot-Paladin 40+.
- Polearm in de Ret-wapenlijst zonder levelgrens (B3; Polearms pas vanaf 20).
