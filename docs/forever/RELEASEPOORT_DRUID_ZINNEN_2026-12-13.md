# Releasepoort Druid — de nieuwe zinnen (13 dec 2026, commit 1c07019)

Elke zin hieronder is nieuw of veranderd na de Druid-controleronde. De releasepoort controleert alleen deze zinnen:
klopt elke bewering in WoW Forever (build 1.60.1.71346)? Bronnen van de bouw: `DRUID_CONTROLERONDE_*` en
`DRUID_DERDE_CHECK_DEEL{1,2}_2026-12-13.md` (de poort leest die NIET; hij meet zelf).

## Deel 1 — macro's en toetsenblok

1. `FMAC_C_DRUID_HEALTOUCH` (enUS): "Healing Touch on the friend under your mouse, else your friendly target, else you;
   Ctrl = Rank 4 (from level 20; cheaper than your top rank from level 26)."
2. `FMAC_C_DRUID_INNERVATE`: "Leaves Bear, Cat or Travel Form (Moonkin Form stays) and casts Innervate on the friend
   under your mouse, else your friendly target, else you."
   + macro `DruidInnervateTpl` (Modules/ForeverMacros.lua): `/cancelform [noform:<index of Moonkin Form 24858>]`.
3. `FMAC_S_DRUID_MOONKINHEAL`: "Leaves Moonkin Form and casts Regrowth on you; press again within 10 seconds to go back
   into Moonkin Form." (macro: `/castsequence [@player] reset=10 …`)
4. `FMAC_C_DRUID_WILDBUFFS`: "Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns (from level 6), Shift
   = Gift of the Wild (from a book at level 50; needs Wild Berries)."
5. `FMAC_C_DRUID_TRAVEL`: "Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again in the same place
   to leave the form."
6. `Modules/ForeverBlock_Druid.lua` key 4 why: "Swipe hits up to 3 nearby enemies as bear; Rip finishes as cat; Insect
   Swarm as caster"
7. key E why: "kick key: in Bear Form Feral Charge stops a cast (in Cat Form it only leaps behind the enemy); a caster
   druid has none"
8. key SHIFT-4 why: "Swiftmend: an instant heal on someone who has your Rejuvenation or Regrowth (the cat's Ferocious
   Bite is on X)"

## Deel 2 — How you play en wapen-advies

9. `Modules/ForeverHowToPlay.lua` r.110: "**Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a
   Tauren, Walk on Air for a Skyborne)."
10. r.512: "… you start with 0 Rage (10 Rage with all 5 points in the talent Furor; with fewer points it is a chance)."
11. r.568: "- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you
    can also buy it on the Auction House), not from the trainer; it needs Wild Berries. A stronger Wild Growth."
12. r.1166: "**Your weapon counts in a form.** Blizzard: in Bear, Cat and Dire Bear Form your auto attack does the
    damage per second of the weapon you hold; the form sets the speed. Enchants and procs on the weapon work too. So
    keep the weapon with the most damage per second, also for tanking."
13. `FWEAP_DIR_FORM_FMT`: "Your direction %s: take the weapon with the most damage per second, whatever its kind. Some
    staves have about a quarter less than other two-handers of the same level, so compare the number. More under
    \"Which weapon?\" in How you play."
14. `FWADV_TWOHAND_FMT`: "Take the weapon with the most %s. A two-hander (%s) often beats a one-hander of the same
    level, but some staves have about a quarter less: compare the number."
15. `FDIRB_W_DRUIDFORM`: "the one with the most damage per second; in a form the weapon type does not matter. Some
    staves have about a quarter less than other two-handers, so compare the number. More under \"Which weapon?\"."
16. `FWADV_DRU_NEWTYPE`: "**New weapon type?** Learn it at a weapon master first, or you can't wear it. In your bear
    and cat forms your auto attack does the weapon's damage per second. A small upgrade is not worth a long trip."
