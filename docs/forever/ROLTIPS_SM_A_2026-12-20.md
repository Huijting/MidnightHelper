# ROLTIPS SM round A: Scarlet Monastery role tips (WoW Forever), 2026-12-20

Round A, research only. No addon code or locale file was changed.
Scope: map 189, 11 bosses. For each boss, one tip per role (tank / dps / healer) that builds on what MH already
says (FDG_SM_<n>_D*/_T in `Locales/enUS.lua`, lines 8114-8152) and does not repeat it.
Target player: level 30-45, 5-player group.

## How to read this

- Each role line has: the tip (max ~20 words), the ability with its spell id, tags, and sources (short name + URL).
- Tags: `[ONE SOURCE]` = only one independent source. `[CLASSIC ONLY]` = only Classic sources. `DISAGREEMENT` =
  sources differ (details in the line and under Open questions).
- Spell ids: all ids come from FG-IDS (forever-guides.com), which says "Vanilla data, Forever may differ".
  Only Call of the Grave 5137 is also on a Wowhead Forever spell page. Every other id is Classic-derived and must be
  checked against Forever DB2 (1.60.1) before it goes into code.
- Independence: FB (foreverbriefing) compiles Method + Warcraft Tavern + Warcraft DB. Where FB and Method are the only
  sources, I count them as ONE source.
- GEMETEN = I read it in the source. AFGELEID = my own inference from sources.

## Sources used (all WoW Forever pages unless noted)

| Short | Page | Date |
| --- | --- | --- |
| HP-GY | Hearthproof Graveyard https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ | 16 Nov 2026 |
| HP-ARM | Hearthproof Armory https://hearthproof.com/dungeons/scarlet-monastery-armory/ | 16 Nov 2026 |
| HP-CATH | Hearthproof Cathedral https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ | 16 Nov 2026 (v1.7) |
| HP-LIB | Hearthproof Library, quoted in `docs/forever/DGCHECK_R7_B_2026-12-16.md` (not refetched this round) | 16 Nov 2026 |
| MET-GY | Method Graveyard https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard | 15 Nov 2026 |
| MET-ARM | Method Armory https://www.method.gg/wow-forever/dungeons/scarlet-monastery-armory | 15 Nov 2026 |
| MET-CATH | Method Cathedral https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral | 18 Nov 2026 |
| WH-GY | Wowhead Forever Graveyard https://www.wowhead.com/forever/guide/scarlet-monastery-graveyard-dungeon-overview-location-rewards | 10 Nov 2026 |
| WH-LIB | Wowhead Forever Library https://www.wowhead.com/forever/guide/scarlet-monastery-library-dungeon-overview-location-rewards | 10 Nov 2026 |
| WH-CATH | Wowhead Forever Cathedral https://www.wowhead.com/forever/guide/scarlet-monastery-cathedral-dungeon-overview-location-rewards | 10 Nov 2026 |
| WH-5137 | Wowhead Forever spell Call of the Grave https://www.wowhead.com/forever/spell=5137/call-of-the-grave | no date |
| CQ | conquestcapped https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ | 24 Oct 2026 |
| FB | foreverbriefing https://foreverbriefing.com/dungeons/scarlet-monastery (compiles Method/WT/WDB) | 28 Nov 2026 |
| SF-GY | Simplified Forever Graveyard https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ | 10 Dec 2026, build 1.60.1.71346 |
| SF-LIB | Simplified Forever Library https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-library/ | 10 Dec 2026, build 1.60.1.71346 |
| WFDB | wowfdb bosses https://wowfdb.com/zones/scarlet-monastery/bosses/ | 22 Oct 2026 |
| WFI | wowforeverinfo https://wowforeverinfo.com/guides/scarlet-monastery/ | 20 Oct 2026 |
| WFG | wowforeverguides https://wowforeverguides.com/dungeons/scarlet-monastery | 3 Oct 2026 |
| UND | undying https://undying.app/dungeons/scarlet-monastery | 15 Nov 2026 |
| FG-IDS | forever-guides (spell ids, "Vanilla data, Forever may differ") https://forever-guides.com/en/wow-forever/dungeons/scarlet-monastery | no date |
| SEER | wowseer Azshir https://wowseer.gg/npc/6490 | no date |
| EMB | emberveil database, Azshir: database.emberveil.org/creature/6490 (unclear which client this DB follows) | no date |

---

## 1. Interrogator Vishas (npc 3983)

- **TANK:** Keep firm threat all fight, so his Immolate stays on you and not on a damage dealer.
  - Ability: Immolate 8981 (FG-IDS).
  - Tags: [ONE SOURCE]. FB says the same ("be ready to save a damage dealer who pulls threat"), but FB compiles Method.
  - Sources: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard ("make sure they're keeping
    aggro so that the DoT doesn't go on anyone else").
- **DPS:** nothing special (killing the crusaders first is already in FDG_SM_1_T).
- **HEALER:** Magic-dispel Shadow Word: Pain and Immolate from the tank; both are Magic.
  - Ability: Shadow Word: Pain 14032, Immolate 8981 (FG-IDS).
  - Tags: 2+ sources. DISAGREEMENT on which DoTs he uses (see Open questions 5).
  - Sources: HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ (both Magic, dispellable);
    CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (dispel SW:P);
    SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ (SW:P, Magic, every 3 s for 18 s).

## 2. Azshir the Sleepless (npc 6490, rare)

- **TANK:** Keep a sturdy player next to you: Soul Siphon also drains the ally standing nearest its target.
  - Ability: Soul Siphon 9373 (FG-IDS).
  - Tags: [ONE SOURCE] for the advice. The mechanic (drains target plus a nearby ally) is in MET-GY and SF-GY.
  - Sources: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard ("make sure your
    next-tankiest player is stood on your tank"); SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/
    (mechanic only).
  - Note: if the DPS tip below works (interrupt), this tip matters less.
- **DPS:** Interrupt Soul Siphon: it drains two players and heals him.
  - Ability: Soul Siphon 9373 (FG-IDS).
  - Tags: 2+ sources. Small doubt: foreverdb.app does not list Soul Siphon; EMB says he uses it only at 50% health or
    lower (see Open questions 6).
  - Sources: SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ ("Interrupt Soul Siphon",
    "healing the caster"); HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ (Warrior Shield Bash
    stops it); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("Interrupt it").
- **HEALER:** Remove Call of the Grave or top that player up before 60 s; it still goes off after he dies.
  - Ability: Call of the Grave 5137 (FG-IDS and WH-5137: Curse, 60 s).
  - Tags: 2+ sources.
  - Sources: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard (remove or top up; can go
    off after his death); WH-GY https://www.wowhead.com/forever/guide/scarlet-monastery-graveyard-dungeon-overview-location-rewards
    (can hit after death); SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ (remove it);
    HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ (Druid Remove Curse);
    WH-5137 https://www.wowhead.com/forever/spell=5137/call-of-the-grave (Curse, 60 s).

## 3. Fallen Champion (npc 6488, rare)

- **TANK:** Turn him so his Cleave points away from the whole group, not only away from melee.
  - Ability: Cleave 15496 or 19642 (FG-IDS lists both; which one is unclear).
  - Tags: 2+ sources.
  - Sources: HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ ("Face the Fallen Champion away from
    the group"); MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard (tank on the opposite
    side from melee; everyone far from the tank); FB https://foreverbriefing.com/dungeons/scarlet-monastery (face away).
- **DPS:** nothing special (standing behind him is already in FDG_SM_3_T).
- **HEALER:** Keep the tank above 20% health: below that he can Execute for a big hit.
  - Ability: Execute 7160 (FG-IDS).
  - Tags: 2+ sources (Method Graveyard does not mention Execute, so FB got it from elsewhere).
  - Sources: SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ ("keep the tank above
    Execute range"); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("Keep everyone topped up, especially
    below 20%").

## 4. Ironspine (npc 6489, rare)

- **TANK:** Drag him out of each Poison Cloud, away from the group, so melee can keep hitting safely.
  - Ability: Poison Cloud 3815 (FG-IDS).
  - Tags: 2+ sources. DISAGREEMENT: Method says "Tanks and Melee should simply be healed through it".
  - Sources: HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ ("Tank Ironspine out of his Poison
    Cloud and away from the group"); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("Drag him out of his
    poison clouds so melee can stand safely"). Against: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard.
- **DPS:** Decurse Curse of Weakness from physical damage dealers first; it only lowers physical damage.
  - Ability: Curse of Weakness 21007 (FG-IDS).
  - Tags: 2+ sources (who to decurse: Method; what the curse does: Method and SF-GY).
  - Sources: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard (dispel it from physical
    DPS); SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ ("reduces the Physical damage
    dealt").
- **HEALER:** Stand far from him; Poison Cloud ticks every 5 s on players near him, so watch melee health.
  - Ability: Poison Cloud 3815 (FG-IDS).
  - Tags: 2+ sources. Small doubt: Method says the damage is near the boss, SF-GY says "near the cloud".
  - Sources: MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard (every 5 s; ranged and
    healers as far from the boss as possible); WH-GY https://www.wowhead.com/forever/guide/scarlet-monastery-graveyard-dungeon-overview-location-rewards
    ("Healers, keep an eye on your party's health when Ironspine casts Poison Cloud"). FB repeats Method.

## 5. Bloodmage Thalnos (npc 4543)

- **TANK:** nothing special (step out of Flame Spike is already in FDG_SM_5_T). FB adds "leave the Flame Spike area if
  you are low" (one source, not used).
- **DPS:** Interrupt his Shadow Bolt; kicking it keeps the tank alive.
  - Ability: Shadow Bolt 9613 (FG-IDS).
  - Tags: 2+ sources.
  - Sources: HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ ("Interrupt it");
    CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (interrupt Shadow Bolt);
    MET-GY https://www.method.gg/wow-forever/dungeons/scarlet-monastery-graveyard ("kick it when possible to help keep
    your tank alive"); SF-GY https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-graveyard/ (interrupt
    Shadow Bolt).
- **HEALER:** Dispel Flame Shock, and heal the tank and melee through Fire Nova; they stand in it.
  - Ability: Flame Shock 8053, Fire Nova 12470 (FG-IDS).
  - Tags: 2+ sources.
  - Sources: HP-GY https://hearthproof.com/dungeons/scarlet-monastery-graveyard/ (Flame Shock dispel; "melee take it
    and are healed through it"); CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/
    (dispel Flame Shock); WH-GY https://www.wowhead.com/forever/guide/scarlet-monastery-graveyard-dungeon-overview-location-rewards
    ("healers should keep a close eye on the tank and melee").

## 6. Houndmaster Loksey (npc 3974)

- **TANK:** Keep Loksey on you while the others kill the hounds; Bloodlust makes him attack 30% faster for 30 s.
  - Ability: Bloodlust 6742 (FG-IDS).
  - Tags: 2+ sources. Other plan: FB says hold Loksey and all hounds with area threat, and use a cooldown or
    healthstone during Bloodlust (one source).
  - Sources: WH-LIB https://www.wowhead.com/forever/guide/scarlet-monastery-library-dungeon-overview-location-rewards
    (tank keeps Loksey busy while DPS kill the hounds); WFG https://wowforeverguides.com/dungeons/scarlet-monastery
    (same); SF-LIB https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-library/ (Bloodlust +30% attack speed,
    30 s); HP-LIB via DGCHECK_R7_B (same numbers).
- **DPS:** Crowd-control one hound with a beast CC, then kill the other hounds before Loksey.
  - Ability: none.
  - Tags: 2+ sources. Close to FDG_SM_6_T; it adds "one hound" and "a CC that works on beasts".
  - Sources: WH-LIB https://www.wowhead.com/forever/guide/scarlet-monastery-library-dungeon-overview-location-rewards
    (CC one hound with beast CC); WFG https://wowforeverguides.com/dungeons/scarlet-monastery (DPS CC one hound).
  - Not used (one source each): a Warlock Felhunter can also remove Bloodlust (HP-LIB); use area damage only once the
    tank has threat (FB).
- **HEALER:** Pace your mana, and heal the tank harder while Bloodlust speeds up attacks.
  - Ability: Bloodlust 6742 (FG-IDS).
  - Tags: [ONE SOURCE] (FB "pace your mana"). "Heal harder during Bloodlust" is AFGELEID from +30% attack speed.
  - Sources: FB https://foreverbriefing.com/dungeons/scarlet-monastery.

## 7. Arcanist Doan (npc 6487)

- **TANK:** Tank him in the middle of the room, so the others can spread out along the walls.
  - Ability: none.
  - Tags: 2+ sources.
  - Sources: WH-LIB https://www.wowhead.com/forever/guide/scarlet-monastery-library-dungeon-overview-location-rewards
    (tank in the middle, ranged spread to the edges); UND https://undying.app/dungeons/scarlet-monastery (tank in the
    middle, ranged and healer along the walls).
  - Extra (not in the tip): WFDB and FB say the tank should use or save cooldowns; he hits hard.
- **DPS:** Warlocks and priests: drain his mana; with less mana he casts fewer spells.
  - Ability: none.
  - Tags: 2+ sources.
  - Sources: WFDB https://wowfdb.com/zones/scarlet-monastery/bosses/ ("Draining his mana stops his casting");
    WFI https://wowforeverinfo.com/guides/scarlet-monastery/ (Warlocks/Priests drain his mana);
    FB https://foreverbriefing.com/dungeons/scarlet-monastery ("mana drains help").
- **HEALER:** Stand 30+ yards from him, out of Silence and Polymorph range; dispel anyone he sheeps.
  - Ability: Silence 8988, Polymorph 13323 (FG-IDS).
  - Tags: 2+ sources. DISAGREEMENT on Polymorph: interrupt it (CQ) vs "cannot be interrupted" (FB) vs dispel it
    (SF-LIB, UND). The tip uses distance and dispel only.
  - Sources: CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (healers out of the
    15-yd Silence); SF-LIB https://simplifiedforever.gg/guides/dungeons/scarlet-monastery-library/ ("Dispel Polymorph
    and keep healers away from Silence"); WFDB https://wowfdb.com/zones/scarlet-monastery/bosses/ (stay 30+ yd against
    Polymorph); FB https://foreverbriefing.com/dungeons/scarlet-monastery (stand at range, Polymorph avoided at 30 yd);
    UND https://undying.app/dungeons/scarlet-monastery (dispel Polymorph).

## 8. Herod (npc 3975)

- **TANK:** Save a defensive cooldown or potion for his Enrage near the end; he then attacks much faster.
  - Ability: Enrage 8269 or 8599 (FG-IDS lists both; which one is unclear).
  - Tags: 2+ sources for the Enrage itself. DISAGREEMENT on when: 20% (HP-ARM), 30% (CQ), below 50% (FB). The
    cooldown advice is HP-ARM only, and Hearthproof labels it SPEC.
  - Sources: HP-ARM https://hearthproof.com/dungeons/scarlet-monastery-armory/ (20%, 60% faster attacks for 2 min,
    hold a tank cooldown/potion); CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/
    (Enrage at 30%); FB https://foreverbriefing.com/dungeons/scarlet-monastery (Enrage below 50%).
  - Not used (one source): after he dies, the tank goes back to the door for the trainee wave (HP-ARM, SPEC).
- **DPS:** Casters: stop casting on him during Whirlwind; he is immune to magic for those 10 seconds.
  - Ability: Whirlwind 8989 (FG-IDS text: "Grants the caster temporary magic immunity").
  - Tags: 2+ sources.
  - Sources: HP-ARM https://hearthproof.com/dungeons/scarlet-monastery-armory/ (10 s, immune to magic, ranged use
    physical attacks); MET-ARM https://www.method.gg/wow-forever/dungeons/scarlet-monastery-armory ("don't waste
    resources casting on him"); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("nobody wastes spells during
    Whirlwind"); CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (10 s).
- **HEALER:** Heal from the top of the stairs with the ranged, and keep mana for the trainee wave after he dies.
  - Ability: none.
  - Tags: 2+ sources for the place; "keep mana" is HP-ARM only (SPEC).
  - Sources: HP-ARM https://hearthproof.com/dungeons/scarlet-monastery-armory/ (ranged and healer on the ledge; healer
    keeps mana for the trainees); MET-ARM https://www.method.gg/wow-forever/dungeons/scarlet-monastery-armory (casters
    at the top of the stairs). FB adds: let the tank get the trainees first, then heal.

## 9. High Inquisitor Fairbanks (npc 4542, optional)

- **TANK:** He strips your buffs with Dispel Magic; put them back on during the fight.
  - Ability: Dispel Magic 15090 (FG-IDS).
  - Tags: 2+ sources (Method Cathedral does not mention this, so FB got it from elsewhere).
  - Sources: HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (strips the tank's buffs, put them
    back); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("expect your buffs to be dispelled").
- **DPS:** Burn through his Power Word: Shield, or let a priest or shaman remove it.
  - Ability: Power Word: Shield 11647 (FG-IDS).
  - Tags: 2+ sources.
  - Sources: MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral (burn through it);
    HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (Purge/Dispel Magic or hit through it).
- **HEALER:** Curse of Blood needs a mage or druid to remove it; clear the tank's first.
  - Ability: Curse of Blood 8282 (FG-IDS).
  - Tags: 2+ sources.
  - Sources: WH-CATH https://www.wowhead.com/forever/guide/scarlet-monastery-cathedral-dungeon-overview-location-rewards
    (dispellable by Mage/Druid); HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (Mage/Druid, the
    tank's first); MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral (any curse removal);
    CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (remove Curse of Blood).
  - Not used (one source): Fear Ward on the tank (HP-CATH, SPEC).

## 10. Scarlet Commander Mograine (npc 3976)

- **TANK:** During his Divine Shield, just keep him in place; save your cooldowns until it drops.
  - Ability: Divine Shield 1020 (FG-IDS).
  - Tags: 2+ sources. DISAGREEMENT on length: 10 s (Method) vs about 12 s (CQ, FB).
  - Sources: HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (wait it out, hold cooldowns, tank
    keeps him in place); MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral ("Don't waste
    resources").
- **DPS:** Stop attacking during Divine Shield (about 10-12 seconds); save your burst for after it.
  - Ability: Divine Shield 1020 (FG-IDS).
  - Tags: 2+ sources. DISAGREEMENT on length (see tank line).
  - Sources: MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral (10 s); HP-CATH
    https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (hold cooldowns); FB
    https://foreverbriefing.com/dungeons/scarlet-monastery ("Stop hitting him during Divine Shield", about 12 s);
    CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (12 s).
- **HEALER:** Spend little mana here: next comes Whitemane plus a raised Mograine, both at full health.
  - Ability: none (Retribution Aura 8990 hurts melee here, per HP-CATH and FB).
  - Tags: 2+ sources.
  - Sources: HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ ("spend as little mana as you can
    here; the second phase is two bosses at full health"); FB https://foreverbriefing.com/dungeons/scarlet-monastery
    ("pace your mana").
  - Note: Hammer of Justice 5589 stuns the tank 4 s (HP-CATH) or 5 s (FB); D2 already says he stuns the tank.

## 11. High Inquisitor Whitemane (npc 3977)

- **TANK:** The raise wipes your threat: taunt Mograine the moment you wake up.
  - Ability: none (Scarlet Resurrection: no spell id found).
  - Tags: 2+ sources for "pick up Mograine at once". "Wipes your threat" is HP-CATH only.
  - Sources: HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ ("The raise wipes your threat";
    Warrior Taunt); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("Build threat fast when each new phase
    begins"); CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ and WH-CATH
    https://www.wowhead.com/forever/guide/scarlet-monastery-cathedral-dungeon-overview-location-rewards (tank picks up
    Mograine).
- **DPS:** Interrupt her Heal; hit through her Power Word: Shield, or have it dispelled.
  - Ability: Heal 12039, Power Word: Shield 22187 (FG-IDS).
  - Tags: 2+ sources. Small DISAGREEMENT: Method and FB say damage through the shield, CQ says dispel it. Both can work.
  - Sources: HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (save interrupts for Heal);
    CQ https://conquestcapped.com/guides/wow-forever/wow-forever-scarlet-monastery-guide/ (interrupt Heal, dispel
    shield); MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral (damage through the shield).
- **HEALER:** Holy Smite hits the tank hard; keep the tank high and save mana for the two-boss phase.
  - Ability: Holy Smite 9481 (FG-IDS).
  - Tags: 2+ sources.
  - Sources: MET-CATH https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral ("hurts a surprising
    amount, so keep your tank up"); HP-CATH https://hearthproof.com/dungeons/scarlet-monastery-cathedral/ (healer covers
    Holy Smite); FB https://foreverbriefing.com/dungeons/scarlet-monastery ("save mana for the final phase").

---

## Count

- 33 role lines. 3 are "nothing special" (Vishas DPS, Fallen Champion DPS, Thalnos tank).
- 2+ sources: 27 tips. [ONE SOURCE]: 3 tips (Vishas tank, Azshir tank, Loksey healer). [CLASSIC ONLY]: 0 tips.
- All 30 real tips have WoW Forever guide pages as sources. The spell ids are the Classic-derived part (FG-IDS).

## Open questions

1. Herod Enrage: when does it start? 20% (HP-ARM), 30% (CQ) or below 50% (FB). FG-IDS lists two ids (8269, 8599).
2. Whitemane Deep Sleep 9256: broken by damage (HP-CATH; FG-IDS spell text "Any damage caused will awaken them") or
   "unbreakable" for 10 s (MET-CATH)? Linked: HP-CATH and CQ say to wake Fairbanks' Sleep 8399 victims "with a hit /
   with damage". I did not use that tip, because no source says how a player can damage a group member. Needs a check.
3. Doan Polymorph 13323: interrupt it (CQ), "his spells cannot be interrupted" (FB), or dispel it (SF-LIB, UND)?
4. Mograine: Divine Shield 10 s (MET-CATH) vs about 12 s (CQ, FB). Hammer of Justice 4 s (HP-CATH) vs 5 s (FB).
5. Vishas DoTs: Immolate + Shadow Word: Pain (HP-GY, FB), only SW:P (CQ, SF-GY), or only Immolate (WH-GY, MET-GY)?
6. Azshir Soul Siphon 9373: on Method, Wowhead, SF-GY, HP-GY and SEER; missing on foreverdb.app; EMB says only at 50%
   health or lower (and EMB may not follow the Forever client).
7. Azshir placement: MET-GY and FB's DPS line say ranged should stand near him (so a fear does not send them into other
   packs). FB's tank line says pull him away from the healer and ranged. Not used as a tip.
8. Ironspine Poison Cloud 3815: drag him out (HP-GY, FB) or just heal tank and melee through it (MET-GY)? Damage near
   the boss (MET-GY) or near the cloud (SF-GY)? This also touches the current FDG_SM_4_T wording.
9. Loksey: two plans. Tank Loksey while DPS kill the hounds (WH-LIB, WFG) vs tank holds all four with area threat (FB).
10. Spell ids: all from FG-IDS ("Vanilla data, Forever may differ"); only 5137 is confirmed on Wowhead Forever. Round B
    should check each id in Forever DB2 1.60.1 (e.g. with `tools/gamedata.py`). Two ids each for Fallen Champion's Cleave
    (15496 / 19642) and Herod's Enrage (8269 / 8599). No id found for Scarlet Resurrection, Dominate Mind or Mograine's
    Lay on Hands.
11. Independence: FB compiles Method + Warcraft Tavern + Warcraft DB. Where FB and Method are the only sources, I
    counted one source. HP-LIB was quoted from DGCHECK_R7_B and not refetched this round.
