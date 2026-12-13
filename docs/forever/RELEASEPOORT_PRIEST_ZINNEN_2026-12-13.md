# Releasepoort Priest — de nieuwe zinnen (13 dec 2026, commits 5a4a522 + 02762a7)

Elke zin hieronder is nieuw of veranderd na de Priest-controleronde. De releasepoort controleert alleen deze zinnen:
klopt elke bewering in WoW Forever (build 1.60.1.71346)? Bronnen van de bouw: `PRIEST_CONTROLERONDE_*`,
`PRIEST_VAMPIRIC_EMBRACE_LEVEL_2026-12-13.md` en `PRIEST_DERDE_CHECK_DEEL{1,2}_2026-12-13.md` (de poort leest die NIET;
hij meet zelf). Power Infusion valt erbuiten (na de tuning van 16 dec).

## Deel 1 — macro's, toetsenblok, ras, wapen, talentvolgorde

1. `FRACE_GNO_C_PRI` (enUS): "<S:EUREKA> also works on your heals, but not on <S:17> (it is a shield, not a heal) or on
   <S:139> (it heals over time)." (<S:17> = Power Word: Shield, <S:139> = Renew; EUREKA = de Gnome-racial Eureka! van
   de Priest.)
2. `FRACE_PRI_OWN`: "Every race also has two Priest spells of its own. You get the first rank of each from a quest
   (level 10 and 20). Your trainer sells stronger ranks of most of them, but not of Elune's Grace (Night Elf) or
   Confounding Flash (Gnome): see \"Your race's own spells\" in Your keys."
3. `FWADV_PRI_5`: "Pick a wand by its damage per second. Early on your wand does a big part of your damage. Some
   levelling guides take <S:14524> (<T:1>, 2 points: +25 percent) first." (14524 = Wand Specialization van de Priest.)
4. `FMAC_S_PRIEST_RENEW`: "Renew on the friend under your mouse, else your friendly target, else you; Shift = cheaper
   Rank 5 (from level 32)."
5. `FMAC_S_PRIEST_INNERFOCUS`: "Inner Focus (your next spell costs no mana and gets 25% more crit chance), then Greater
   Heal on mouseover, else target, else you."
6. `Modules/ForeverBlock_Priest.lua` r.94, key CTRL-1 why: "your form: right-click its icon at the top right to leave
   it, so you can heal"
7. `FHOWTO_EARLY_HEAL_SFB_FMT`: "Low on health, in %s? Leave it first: right-click its icon at the top right (%s only
   turns it on). No heal works in it. Then %s." (%s = Shadowform, de toets van Shadowform, een heal.)
8. `Modules/ForeverTalentNext.lua` r.375-377, Shadow-note: "Every guide levels as Shadow; Icy Veins and Mobalytics stay
   Discipline-heavy until 40, then respec. This order takes Vampiric Embrace at 27 (the talent opens at 25): if the
   game refuses it, MH names the next talent."

## Deel 2 — How you play (`Modules/ForeverHowToPlay.lua`)

9. r.369: "- 30: Prayer of Healing on Shift-2 (heals the player you pick and their group), …"
10. r.371: "- Talents: Mind Flay (takes over key 1), Holy Nova on Shift-1 and Inner Focus on F1, 20 at the earliest.
    Vampiric Embrace on Ctrl-3, 25. Penance on Shift-F1 and Silence on E …, 30. … Shadowform on Ctrl-1, … 40."
11. r.373: "- Healing in Shadowform. No healing spell works in Shadowform. Leave it first: right-click the Shadowform
    icon at the top right of your screen."
12. r.732 (Discipline): "- 60: stronger ranks again, and Prayer of Spirit (block D): Divine Spirit for your whole
    group; it costs a Sacred Candle."
13. r.753 (Holy): zelfde zin als 12.
14. r.774 (Shadow): "- 60: stronger ranks of Mind Flay and Devouring Plague, and Prayer of Spirit (block D): Divine
    Spirit for your whole group; it costs a Sacred Candle."
15. r.767: "… Shadow Word: Death (**Shift-4**, from 32) only when it will kill the enemy: if it lives, you lose 30% of
    your maximum health. …"
16. r.776: "- Shadow Word: Death on an enemy with lots of health. If it does not die, you lose 30% of your maximum
    health."
17. r.770: "… Then Vampiric Embrace (**Ctrl-3**, a talent) at 25: you are healed for 20% of your Shadow damage, and the
    rest of your group for 10%. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner."
