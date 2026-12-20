# Scarlet Monastery (WoW Forever, map 189) - role tips, ROUND B control - 20 Dec 2026

Independent control of `ROLTIPS_SM_A_2026-12-20.md` (round A). Research only; no addon code or locale touched.

## How this was checked

- Client data: `tools/gamedata.py` through the front door (`probe_job.txt` + bare `_probe.py`), `--game forever`,
  build **1.60.1.71542**, enUS, 20 Dec 2026. Tables used: SpellName, Spell, SpellMisc, SpellDuration, SpellCastTimes,
  SpellCategories, SpellInterrupts, SpellEffect, SpellRange, SpellRadius. Positive control **8690 = Hearthstone** came
  back in every relevant run (SpellName, SpellMisc, SpellEffect).
- Client data can NOT show: which NPC casts which id, health thresholds, or whether an NPC cast is interrupt-immune.
  Every "boss X uses id Y" link below is therefore AFGELEID unless a named source says so.
- Independence rules used: foreverbriefing (FB) copies Method = ONE source. wowforever.be text = wowf.io lineage = ONE
  source. wowforeverinfo (WFI) Doan items match Warcraft Tavern = treated as ONE lineage (AFGELEID). wowforeverguides
  draws on wowf.io / WCLBox / Warcraft Tavern = not independent. Wherever possible I used sources A did not use.
- Tags: **GEMETEN** = seen in a named, dated source or in the DB2 output above. **AFGELEID** = my reasoning.
  **CLASSIC-ONLY** = only a Classic / Classic Era / cMaNGOS source says it.
- Forever changed class kits (Hearthproof Armory lists e.g. Paladin "Seal of Fury", "Judgement of Fury taunts 3 s"),
  so any "only class X can remove this" claim is treated as risky.

### Source key (short name - URL - date seen on page)

| Short | URL | Date |
|---|---|---|
| WH-GY | https://www.wowhead.com/forever/guide/scarlet-monastery-graveyard-dungeon-overview-location-rewards | 10 Nov 2026 |
| WH-LIB | https://www.wowhead.com/forever/guide/scarlet-monastery-library-dungeon-overview-location-rewards (+ its dungeon journal) | 10 Nov 2026 |
| WH-HEROD | https://www.wowhead.com/forever/dungeon-journal/scarlet-monastery-armory/herod-the-scarlet-champion | journal, Forever |
| WH-CATH | https://www.wowhead.com/forever/guide/scarlet-monastery-cathedral-dungeon-overview-location-rewards (+ journal tooltips) | 10 Nov 2026 |
| WT-GY / WT-LIB / WT-ARM / WT-CATH | https://www.warcrafttavern.com/forever/guides/scarlet-monastery-graveyard/ , .../scarlet-monastery-library/ , .../scarlet-monastery-armory/ , .../scarlet-monastery-cathedral/ | Forever pages; date not recorded |
| IV-GY | https://www.icy-veins.com/wow-forever/scarlet-monastery-graveyard-guide | 23 Sep 2026 |
| IV-LIB | https://www.icy-veins.com/wow-forever/scarlet-monastery-library-guide | 23 Sep / 18 Oct 2026 |
| IV-CATH | https://www.icy-veins.com/wow-forever/scarlet-monastery-cathedral-guide | 17 Nov 2026 |
| MET-LIB | https://www.method.gg/wow-forever/dungeons/scarlet-monastery-library | 19 Nov 2026 |
| MET-CATH | https://www.method.gg/wow-forever/dungeons/scarlet-monastery-cathedral | 18 Nov 2026 |
| MOB-LIB | https://mobalytics.gg/wow-forever/dungeons/scarlet-monastery-library-guide | 23 Nov 2026 |
| MOB-CATH | https://mobalytics.gg/wow-forever/dungeons/scarlet-monastery-cathedral-guide | 23 Nov 2026 |
| WOWGG | https://wow.gg/guides/scarlet-monastery-graveyard | 27 Nov 2026 |
| FEX | https://wowforever.wiki.fextralife.com/Scarlet_Monastery:_Graveyard | 6 Dec 2026 |
| WFIO-GY / -LIB / -ARM / -CATH | https://wowf.io/en/dungeons/scarlet-monastery-graveyard/guide , .../scarlet-monastery-library/guide , .../scarlet-monastery-armory/guide , .../scarlet-monastery-cathedral/guide | date not recorded |
| WFBE | https://wowforever.be/guides/dungeons/scarlet-monastery-armory/guide/ (and -graveyard / -cathedral) - same lineage as wowf.io | 19 Oct 2026 |
| WBOCHO | https://wowbocho.com/forever/dungeon/sm-armory/ | 12 Nov 2026 |
| AZW | https://azeroth.wiki/forever/dungeons/scarlet-monastery (+ /scarlet-monastery/herod, /scarlet-monastery/arcanist-doan, /scarlet-monastery-cathedral, /scarlet-monastery-library) | date not recorded |
| STILL | https://www.stillsixty.com/dungeons/scarlet-monastery | date not recorded |
| FSYNC | https://foreversync.app/dungeons/scarlet-monastery | date not recorded |
| BULW | https://bulwarkguides.com/wow-forever/dungeons/scarlet-monastery-guide/ | 14 Nov 2026 |
| BONKR | https://www.bonkr.net/dungeon-guides/scarlet-monastery | date not recorded |
| FORG | https://forg.gg/en/forever/dungeons/sm-armory | reviewed 20 Nov 2026, but uses Classic Era data |
| HP-ARM / HP-CATH | https://hearthproof.com/dungeons/scarlet-monastery-armory/ , .../scarlet-monastery-cathedral/ (A's source) | compiled 16 Nov 2026 |
| CODEX | https://forever-codex.com/dungeons/scarlet-monastery/ | CLASSIC-ONLY (cMaNGOS Classic script) |
| FDB | https://foreverdb.net/dungeon/189-scarlet-monastery | CLASSIC-ONLY numbers |
| DB2 | gamedata.py, Forever build 1.60.1.71542 | 20 Dec 2026 |

---

## Step 1 - verdicts per boss and role

### 1. Interrogator Vishas (3983)

**TANK** - A: "Keep firm threat all fight, so his Immolate stays on you and not on a damage dealer."
- Verdict: **UNSURE**
- Why: That Vishas uses Immolate is GEMETEN (WH-GY, FSYNC). That it "stays on" the tank rests on A's id 8981, which
  DB2 shows is a proc-trigger passive (aura 42) that puts 9034 Immolate on a target (GEMETEN). That this proc fires on
  his melee hits, and so lands on whoever he hits, is AFGELEID. Other sources (STILL, BONKR) name Shadow Word: Pain
  instead. No source gives the "stays on the tank" mechanism. Keep out of player text.
- Sources: WH-GY, FSYNC, STILL, BONKR, DB2 (8981, 9034).

**DPS** - A: nothing. No verdict needed.

**HEALER** - A: "Magic-dispel Shadow Word: Pain and Immolate from the tank; both are Magic."
- Verdict: **WEAKEN**
- Corrected tip: "Dispel his damage-over-time spells from the tank; they are Magic."
- Why: Which DoT he casts is disputed (Immolate: WH-GY, FSYNC; SW:P: STILL, BONKR, CODEX). Both are DispelType 1 Magic
  in Forever DB2: 9034 Immolate (21 s) and 14032 Shadow Word: Pain (18 s) (GEMETEN). WH-GY says "watch his DoTs"
  (GEMETEN). Naming both spells is risky; naming the dispel type is safe.
- Sources: WH-GY, STILL (SW:P Magic), DB2.

### 2. Azshir the Sleepless (6490)

**TANK** - A: "Keep a sturdy player next to you: Soul Siphon also drains the ally standing nearest its target."
- Verdict: **WEAKEN**
- Corrected tip: "Clear nearby mobs before the pull; his fear can send players running into them."
- Why: Soul Siphon 9373 has EffectChainTargets 2 and a leech effect in DB2 (GEMETEN), so "drains a second player" holds.
  "The ally standing nearest its target" and "keep a sturdy player next to you" are not in any source I found
  (AFGELEID). The fear-and-clear advice is in three independent Forever sources.
- Sources: WH-GY ("clear the area" because of the fear), IV-GY (AoE fear), WT-GY (clear adds), DB2 9373.

**DPS** - A: "Interrupt Soul Siphon: it drains two players and heals him."
- Verdict: **CONFIRMED**
- Why: Interruptible in WT-GY, IV-GY and FEX (GEMETEN). Two targets and leech in DB2 9373 (GEMETEN; "heals him" read from
  the leech effect = AFGELEID but matches the spell's design). 12 s duration, instant cast (GEMETEN).
- Sources: WT-GY, IV-GY, FEX, DB2.

**HEALER** - A: "Remove Call of the Grave or top that player up before 60 s; it still goes off after he dies."
- Verdict: **CONFIRMED**
- Why: Damage on expiry, also after his death: WH-GY and WT-GY (GEMETEN). Decursable: IV-GY and FEX (GEMETEN).
  DB2 5137 = Curse, 60 s duration, 2 s cast (GEMETEN).
- Sources: WH-GY, WT-GY, IV-GY, FEX, DB2.

### 3. Fallen Champion (6488, rare)

**TANK** - A: "Turn him so his Cleave points away from the whole group, not only away from melee."
- Verdict: **CONFIRMED**
- Sources: WT-GY (face him away), WOWGG (facing), FEX (Cleave hits in front), WH-GY (Cleave listed). DB2 15496 and
  19642 both = Cleave (GEMETEN; which one he uses AFGELEID).

**DPS** - A: nothing. Optional extra, safe: "Attack him from behind; his Cleave hits players in front of him."
(WH-GY: DPS stand behind; FEX: Cleave hits in front. GEMETEN.)

**HEALER** - A: "Keep the tank above 20% health: below that he can Execute for a big hit."
- Verdict: **WEAKEN**
- Corrected tip: "He can Execute a low-health tank; keep the tank's health high."
- Why: Execute is listed by WFIO-GY and WFBE (one lineage, GEMETEN); WH-GY lists Berserker Stance and Cleave but no
  Execute. DB2 7160 = Execute exists (GEMETEN). The 20% threshold is player-Execute knowledge; DB2 cannot show an NPC
  threshold (AFGELEID). Drop the number.
- Sources: WFIO-GY, WFBE, WH-GY, DB2.

### 4. Ironspine (6489, rare)

**TANK** - A: "Drag him out of each Poison Cloud, away from the group, so melee can keep hitting safely."
- Verdict: **UNSURE**
- Why: Sources split. Move out of the cloud: WT-GY ("away and far from clouds"), WOWGG ("Move out of the cloud"),
  FEX (run from Poison Cloud), IV-GY (hurts players standing in it). Heal through it: Method (A's own note). DB2 3815
  is an aura-3 debuff put on enemies around the caster (ImplicitTarget 22/15), 50 damage every 5 s for 45 s,
  Poison, 1 s cast (GEMETEN); no persistent ground area shows in that row, which would make "drag him out" pointless
  (AFGELEID). DB2 also has 8 other "Poison Cloud" ids (11790, 23861, 24840, 25198, 28240, 435169, 1291274, 1291313;
  GEMETEN); which one Ironspine casts is server-side. Keep out.
- Sources: WT-GY, WOWGG, FEX, IV-GY, DB2.

**DPS** - A: "Decurse Curse of Weakness from physical damage dealers first; it only lowers physical damage."
- Verdict: **CONFIRMED**
- Sources: IV-GY (lowers physical damage, decursable), WT-GY (decurse it), DB2 21007 = Curse, 2 min (GEMETEN).

**HEALER** - A: "Stand far from him; Poison Cloud ticks every 5 s on players near him, so watch melee health."
- Verdict: **CONFIRMED**
- Sources: WH-GY (healers watch health during Poison Cloud), IV-GY (hurts players in it), DB2 3815 (every 5 s, applied
  around the caster; GEMETEN - that 3815 is his spell is AFGELEID).

### 5. Bloodmage Thalnos (4543)

**TANK** - A: nothing. No verdict needed.

**DPS** - A: "Interrupt his Shadow Bolt; kicking it keeps the tank alive."
- Verdict: **UNSURE**
- Why: Direct contradiction. WT-GY: Shadow Bolt "can not be interrupted" (GEMETEN). STILL: interruptible (GEMETEN).
  DB2 9613 Shadow Bolt: 3 s cast, InterruptFlags 15, same as other interruptible casts (GEMETEN; reading that as
  "this NPC can be kicked" is AFGELEID, because NPC interrupt immunity is server-side). Keep out.
- Sources: WT-GY, STILL, DB2.

**HEALER** - A: "Dispel Flame Shock, and heal the tank and melee through Fire Nova; they stand in it."
- Verdict: **CONFIRMED**
- Sources: WH-GY (Fire Nova; ranged keep distance; healers watch tank and melee), STILL (Flame Shock Magic), WT-GY
  (Flame Shock listed), DB2 8053 Flame Shock = Magic, 12 s; 12470 = Fire Nova (GEMETEN).

### 6. Houndmaster Loksey (3974)

**TANK** - A: "Keep Loksey on you while the others kill the hounds; Bloodlust makes him attack 30% faster for 30 s."
- Verdict: **CONFIRMED**
- Sources: WH-LIB (tank keeps Loksey busy while DPS kill the hounds; Bloodlust "attack speed by 30% for 30 sec"),
  IV-LIB (hounds first), DB2 6742 Bloodlust 30 s, Magic (GEMETEN). Note: WT-LIB has the tank hold the hounds with
  AoE instead - a second valid plan, not a contradiction.

**DPS** - A: "Crowd-control one hound with a beast CC, then kill the other hounds before Loksey."
- Verdict: **CONFIRMED**
- Sources: WH-LIB (CC one hound with a beast CC), MOB-LIB (focus hounds or CC one), MET-LIB (CC and/or cleave).

**HEALER** - A: "Pace your mana, and heal the tank harder while Bloodlust speeds up attacks."
- Verdict: **CONFIRMED**
- Sources: WT-LIB (manage mana in a long fight; Bloodlust hurts), MOB-LIB (damage rises with Bloodlust).
- Optional extra, safe: "A shaman or priest can Purge or Dispel Magic his Bloodlust." (WT-LIB, AZW Loksey: Purge;
  DB2 6742 = Magic. GEMETEN.)
- Timing note: WH-LIB and IV-LIB say Bloodlust comes at low health (GEMETEN, Forever); CODEX says 2-5 s into the fight
  (CLASSIC-ONLY). The tip names no timing, so it is safe either way.

### 7. Arcanist Doan (6487)

**TANK** - A: "Tank him in the middle of the room, so the others can spread out along the walls."
- Verdict: **CONFIRMED**
- Sources: WH-LIB (tank in the middle, ranged at the edges), IV-LIB (same), MOB-LIB (center), MET-LIB (center is one of
  three listed strategies).

**DPS** - A: "Warlocks and priests: drain his mana; with less mana he casts fewer spells."
- Verdict: **UNSURE**
- Why: Only one lineage says it (WT-LIB "mana drain stops his casting", and WFI which matches WT; GEMETEN for WT). That
  Forever priests have a mana-drain tool is AFGELEID (class kits changed). Keep out.
- Sources: WT-LIB.

**HEALER** - A: "Stand 30+ yards from him, out of Silence and Polymorph range; dispel anyone he sheeps."
- Verdict: **CONFIRMED**
- Why: DB2 13323 Polymorph: RangeIndex 4 = 30 yd max, 1.5 s cast, 20 s, Magic (GEMETEN). DB2 8988 Silence:
  RangeIndex 1 (Self), radius index 18 = 15 yd around the caster, 10 s, Magic (GEMETEN). WH-LIB journal tooltips match
  both (Polymorph up to 20 s; Silence on "nearby enemies", 10 s), so A's ids are very likely his (AFGELEID). WT-LIB:
  avoid Polymorph at 30 yd (GEMETEN). Dispel: IV-LIB and AZW (Polymorph and Silence are magic, dispellable), DB2 Magic.
- Sources: WT-LIB, IV-LIB, AZW (arcanist-doan), WH-LIB, DB2.

### 8. Herod (3975)

**TANK** - A: "Save a defensive cooldown or potion for his Enrage near the end; he then attacks much faster."
- Verdict: **WEAKEN**
- Corrected tip: "Save a defensive cooldown or potion for his Enrage; he then attacks 60% faster for 2 minutes."
- Why: The effect is GEMETEN twice: WH-HEROD journal "attack speed by 60% and Physical damage by 50 for 2 min", and
  DB2 8269 Enrage (60% attack speed, +50 damage, 2 min). "Near the end" depends on the threshold, which is not
  settled (see Step 2). Saving a cooldown: WFBE, WBOCHO, FORG (GEMETEN).
- Sources: WH-HEROD, DB2 8269/8599, WFBE, WBOCHO.

**DPS** - A: "Casters: stop casting on him during Whirlwind; he is immune to magic for those 10 seconds."
- Verdict: **CONFIRMED**
- Sources: WH-HEROD (Whirlwind 10 s, magic immunity), WBOCHO (10 s, immune to magic), AZW herod (save magic attacks
  until it ends), DB2 8989 Whirlwind 10 s with school immunity (GEMETEN). Note: WT-ARM says "immune to damage" during
  Whirlwind; HP-ARM says physical still lands. The tip only tells casters to stop, so it is safe under both readings.

**HEALER** - A: "Heal from the top of the stairs with the ranged, and keep mana for the trainee wave after he dies."
- Verdict: **CONFIRMED**
- Sources: WH-HEROD (ranged spread up the stairs; group up for the trainees after his death), WFIO-ARM (ranged and
  healers keep distance; keep resources in reserve), WT-ARM (trainees come after him).

### 9. High Inquisitor Fairbanks (4542)

**TANK** - A: "He strips your buffs with Dispel Magic; put them back on during the fight."
- Verdict: **WEAKEN**
- Corrected tip: "He can strip your buffs with Dispel Magic; recast important buffs when they vanish."
- Why: WT-CATH says he casts Dispel Magic frequently on the tank; WFIO-CATH lists Dispel Magic (GEMETEN). DB2 15090 =
  Dispel Magic, Magic type (GEMETEN). WH-CATH does not list it. Softer wording because only two lineages mention it.
- Sources: WT-CATH, WFIO-CATH, DB2.

**DPS** - A: "Burn through his Power Word: Shield, or let a priest or shaman remove it."
- Verdict: **WRONG** (the "remove it" half)
- Corrected tip: "Burn through his Power Word: Shield with damage, and interrupt his Heal."
- Why: A's own id 11647 has DispelType 0 (None) in Forever DB2, while Whitemane's 22187 is Magic (GEMETEN). AZW tags
  Fairbanks only "Interruptible Curse Effect" with no Purge tag, but Whitemane "Purge Magic" (GEMETEN). No Forever
  source says to dispel his shield; MET-CATH "simply burn through" and MOB-CATH "remove his Power Word: Shield with
  damage" (GEMETEN). Interrupt Heal: WH-CATH, WT-CATH, MET-CATH, MOB-CATH, FSYNC (GEMETEN). That 11647 is truly his
  shield is AFGELEID (A's id; server-side).
- Sources: MET-CATH, MOB-CATH, WH-CATH, WT-CATH, AZW cathedral, DB2.

**HEALER** - A: "Curse of Blood needs a mage or druid to remove it; clear the tank's first."
- Verdict: **WEAKEN**
- Corrected tip: "Remove Curse of Blood with a curse removal; take it off the tank first."
- Why: WH-CATH does say "Mage or Druid" (GEMETEN), but MET-CATH says "any curse dispel" (GEMETEN) and Forever changed
  class kits, so naming classes is risky. DB2 8282 = Curse, 10 min (GEMETEN). Tank first: IV-CATH says it increases
  physical damage taken (GEMETEN); the priority follows from that (AFGELEID).
- Sources: WH-CATH, MET-CATH, IV-CATH, FSYNC (remove CoB), DB2.

### 10. Scarlet Commander Mograine (3976)

**TANK** - A: "During his Divine Shield, just keep him in place; save your cooldowns until it drops."
- Verdict: **WEAKEN**
- Corrected tip: "Don't spend cooldowns while his Divine Shield is up. Expect Hammer of Justice stuns on you."
- Why: Divine Shield and HoJ: WH-CATH ("watch HoJ and Divine Shield"), MET-CATH (HoJ long stun on the tank) (GEMETEN).
  MOB-CATH tells DPS to hold attacks and cooldowns during the shield (GEMETEN). "Just keep him in place" adds nothing.
  DB2 5589 HoJ = 5 s stun, Magic (GEMETEN; that it is his rank is AFGELEID).
- Sources: WH-CATH, MET-CATH, MOB-CATH, DB2.

**DPS** - A: "Stop attacking during Divine Shield (about 10-12 seconds); save your burst for after it."
- Verdict: **WEAKEN**
- Corrected tip: "Stop attacking while his Divine Shield is up; save your burst for when it drops."
- Why: Length not settled (see Step 2: 8, 10 or 12 s). The advice itself: MOB-CATH (GEMETEN).
- Sources: MOB-CATH, WH-CATH, MET-CATH, STILL, DB2.

**HEALER** - A: "Spend little mana here: next comes Whitemane plus a raised Mograine, both at full health."
- Verdict: **CONFIRMED**
- Sources: WT-CATH ("Mana management will be the key"), MOB-CATH (conserve mana for Whitemane), WH-CATH (Scarlet
  Resurrection heals both to full), MET-CATH.

### 11. High Inquisitor Whitemane (3977)

**TANK** - A: "The raise wipes your threat: taunt Mograine the moment you wake up."
- Verdict: **WEAKEN**
- Corrected tip: "When you wake from her sleep, grab the raised Mograine at once; taunt him if needed."
- Why: The tank must pick Mograine up again: WH-CATH, MOB-CATH, WT-CATH ("quickly generates threat in phase 2")
  (GEMETEN). "Wipes your threat" is only in HP-CATH (A's source); no second source (AFGELEID).
- Sources: WH-CATH, MOB-CATH, WT-CATH.

**DPS** - A: "Interrupt her Heal; hit through her Power Word: Shield, or have it dispelled."
- Verdict: **CONFIRMED**
- Sources: interrupt Heal - WFBE, BULW, STILL; damage through the shield - MET-CATH; dispel - AZW cathedral
  ("Interruptible Purge Magic Effect"), STILL (PW:S Magic), DB2 22187 = Magic, 30 s (GEMETEN; that 22187 is hers is
  AFGELEID). DB2 12039 Heal = 3 s cast (GEMETEN).

**HEALER** - A: "Holy Smite hits the tank hard; keep the tank high and save mana for the two-boss phase."
- Verdict: **CONFIRMED**
- Sources: MET-CATH ("hurts a surprising amount, keep your tank up"), IV-CATH (Holy Smite on the tank), MOB-CATH (keep
  the tank alive through Holy Smite, save mana). DB2 9481 Holy Smite, 2.5 s cast (GEMETEN).

---

## Step 2 - A's disagreements

| Question | Settled? | Finding |
|---|---|---|
| Herod's Enrage threshold | **NO - UNSURE** | 20% (HP-ARM), 30% (CODEX - CLASSIC-ONLY; A's CQ), 50% (FB, FDB - CLASSIC-ONLY, old Wowhead NPC 3975 comment - Classic era), "low health" with no number (WFIO-ARM, WFBE, BONKR, wowcalc, FORG). No Forever source with a measured %. Keep the % out. The effect is settled: 60% attack speed, +50 physical damage, 2 min (WH-HEROD + DB2 8269, GEMETEN). |
| Does damage break Whitemane's Deep Sleep 9256? | **NO - UNSURE** | DB2 9256 description says "Any damage caused will awaken them" (GEMETEN), but its AuraInterruptFlags are 0, while 118 / 13323 / 8399 carry the damage-breaks bit 0x2 (GEMETEN). MET-CATH: "This is unbreakable" (GEMETEN). Text and flags disagree; keep it out. Sleep length 10 s, Mechanic asleep, DispelType None (GEMETEN). |
| Can Doan's Polymorph be interrupted / dispelled? | **Dispel: YES. Interrupt: UNSURE** | Dispel: DB2 13323 = Magic (GEMETEN), IV-LIB, AZW arcanist-doan (GEMETEN). Interrupt: AZW and STILL "can be interrupted", BULW "save an interrupt for Polymorph", DB2 InterruptFlags 15 (AFGELEID) - against WT-LIB "His abilities cannot be interrupted". Write only the dispel. |
| Ironspine: drag out of the cloud or heal through? | **NO - UNSURE** | 4 Forever guides say leave/move out (WT-GY, WOWGG, FEX, IV-GY); Method says heal through. DB2 3815 looks like a debuff applied around him, not a ground patch (AFGELEID), and 8 more Poison Cloud ids exist. Safe part only: watch health, his Poison Cloud ticks every 5 s near him. |
| How long is Mograine's Divine Shield? | **NO - UNSURE** | 10 s: WH-CATH journal tooltip "Protects the paladin from all damage and spells for 10 sec, but reduces all damage you deal by 50%. Applies Forbearance" and MET-CATH (GEMETEN). That tooltip matches DB2 **642** exactly: 10 s, school immunity plus aura 79 at -50 (GEMETEN). 8 s: STILL; DB2 **13874** (NPC Divine Shield) = 8 s, immunity plus attack time +100% (GEMETEN). 12 s: A's id 1020 (player Rank 2, GEMETEN). Which one the server gives him is not visible. Drop the number. |
| Which of Vishas' DoTs can be dispelled? | **YES (as a type)** | Both candidates are Magic in Forever DB2: 9034 Immolate (the spell 8981 triggers) and 14032 Shadow Word: Pain (GEMETEN). Which one he really casts is disputed (Immolate: WH-GY, FSYNC; SW:P: STILL, BONKR, CODEX). Safe text: "dispel his Magic damage-over-time spells". |

---

## Step 3 - spell ids against Forever client data (build 1.60.1.71542, 20 Dec 2026)

Positive control: **8690 = Hearthstone - OK** (returned in SpellName, SpellMisc and SpellEffect runs).

| A's id | Forever SpellName | Result | Extra (all GEMETEN from DB2) |
|---|---|---|---|
| 8981 | Immolate | OK | proc-trigger passive; triggers 9034 Immolate (Magic, 21 s); DispelType None on 8981 itself |
| 14032 | Shadow Word: Pain | OK | Magic, 18 s |
| 9373 | Soul Siphon | OK | instant, 12 s, chain 2 targets, Magic |
| 5137 | Call of the Grave | OK | Curse, 60 s, 2 s cast |
| 15496 | Cleave | OK | |
| 19642 | Cleave | OK | |
| 7160 | Execute | OK | |
| 3815 | Poison Cloud | OK | Poison, 45 s, 50 dmg / 5 s, 1 s cast, on enemies around caster |
| 21007 | Curse of Weakness | OK | Curse, 2 min |
| 9613 | Shadow Bolt | OK | 3 s cast, 40 yd (RangeIndex 5) |
| 8053 | Flame Shock | OK | Magic, 12 s |
| 12470 | Fire Nova | OK | |
| 6742 | Bloodlust | OK | Magic, 30 s |
| 8988 | Silence | OK | Magic, 10 s, 1.5 s cast, self-centred 15 yd radius |
| 13323 | Polymorph | OK | Magic, 20 s, 1.5 s cast, 30 yd range, damage breaks it (0x2) |
| 8269 | Enrage | OK | 60% attack speed, +50 damage, 2 min, DispelType None |
| 8599 | Enrage | OK | 2 min, DispelType None |
| 8989 | Whirlwind | OK | 10 s, magic (school) immunity |
| 15090 | Dispel Magic | OK | Magic |
| 11647 | Power Word: Shield | OK | 30 s, **DispelType None** |
| 8282 | Curse of Blood | OK | Curse, 10 min, 2 s cast |
| 1020 | Divine Shield (Rank 2) | OK | 12 s, player rank |
| 8990 | Retribution Aura | OK | |
| 5589 | Hammer of Justice | OK | Magic, 5 s |
| 12039 | Heal | OK | 3 s cast, 40 yd |
| 22187 | Power Word: Shield | OK | Magic, 30 s |
| 9481 | Holy Smite | OK | 2.5 s cast |
| 9256 | Deep Sleep | OK | 10 s, instant, DispelType None, AuraInterruptFlags 0 |
| 8399 | Sleep | OK | Magic, 10 s, 1.3 s cast, damage breaks it (0x2) |

**Total: 29 of A's ids OK, 0 NOT FOUND, control OK.**

Ids for abilities A had no id for (name GEMETEN in Forever SpellName; which NPC uses it = AFGELEID, not usable as fact):

| Ability | Forever id(s) | Note |
|---|---|---|
| Scarlet Resurrection | 9232 | Whitemane's raise |
| Divine Shield (NPC) | 13874 | 8 s, immunity + attack time +100% |
| Divine Shield (player, 10 s, -50% damage done) | 642 | matches the WH-CATH journal tooltip text |
| Lay on Hands | 633, 2800, 9257, 10310, 17233 | 9257 DispelType None |
| Dominate Mind | 7645, 14515 | Magic |
| Arcane Explosion | 9433 | Magic |
| Detonation | 4043, 9435 | 9435 DispelType None |
| Arcane Bubble | 9438 | DispelType None |
| Terrify | 7399 | |
| Shadow Word: Pain (Rank 5) | 2767 | |
| Immolate (triggered by 8981) | 9034 | Magic, 21 s |
| Poison Cloud (other) | 11790, 23861, 24840, 25198, 28240, 435169, 1291274, 1291313 | not tied to Ironspine |

---

## Step 4 - Forever versus Classic

- Forever-specific sources used for every verdict above: Wowhead Forever guides and journal, Warcraft Tavern Forever,
  Icy Veins wow-forever, Method wow-forever, mobalytics wow-forever, wow.gg, Fextralife Forever wiki, wowf.io,
  wowforever.be, wowbocho, Bulwark, azeroth.wiki/forever, plus Forever DB2.
- **CLASSIC-ONLY** items (none of them is used in a tip):
  - Herod Enrage at 30% (CODEX) or 50% (FDB, old Wowhead NPC 3975 comment).
  - Whitemane sleeps below 50% (CODEX; old Wowhead NPC 3977 comment, which also mentions mind control).
  - Doan Arcane Bubble below 50% (CODEX). Note: WFIO-LIB (Forever) also says "at half health", so this one has
    Forever support from one source.
  - Fairbanks Heal below 30%, PW:S below 25% (CODEX).
  - Loksey Bloodlust 2-5 s into the fight (CODEX) - Forever sources WH-LIB and IV-LIB say low health instead.
  - FORG ability numbers come from Classic Era data and differ from Forever DB2.
- AFGELEID (not Classic-sourced, but not measured): Fallen Champion Execute at 20% (player-Execute rule).

---

## Safe to write as player text

Only CONFIRMED tips (as A wrote them) and the corrected WEAKEN / WRONG tips. UNSURE lines stay out.

**Interrogator Vishas**
- Healer: "Dispel his damage-over-time spells from the tank; they are Magic."

**Azshir the Sleepless**
- Tank: "Clear nearby mobs before the pull; his fear can send players running into them."
- DPS: "Interrupt Soul Siphon: it drains two players and heals him."
- Healer: "Remove Call of the Grave or top that player up before 60 s; it still goes off after he dies."

**Fallen Champion**
- Tank: "Turn him so his Cleave points away from the whole group, not only away from melee."
- DPS (extra): "Attack him from behind; his Cleave hits players in front of him."
- Healer: "He can Execute a low-health tank; keep the tank's health high."

**Ironspine**
- DPS: "Decurse Curse of Weakness from physical damage dealers first; it only lowers physical damage."
- Healer: "Stand far from him; Poison Cloud ticks every 5 s on players near him, so watch melee health."

**Bloodmage Thalnos**
- Healer: "Dispel Flame Shock, and heal the tank and melee through Fire Nova; they stand in it."

**Houndmaster Loksey**
- Tank: "Keep Loksey on you while the others kill the hounds; Bloodlust makes him attack 30% faster for 30 s."
- DPS: "Crowd-control one hound with a beast CC, then kill the other hounds before Loksey."
- Healer: "Pace your mana, and heal the tank harder while Bloodlust speeds up attacks."
- (extra, any role): "A shaman or priest can Purge or Dispel Magic his Bloodlust."

**Arcanist Doan**
- Tank: "Tank him in the middle of the room, so the others can spread out along the walls."
- Healer: "Stand 30+ yards from him, out of Silence and Polymorph range; dispel anyone he sheeps."

**Herod**
- Tank: "Save a defensive cooldown or potion for his Enrage; he then attacks 60% faster for 2 minutes."
- DPS: "Casters: stop casting on him during Whirlwind; he is immune to magic for those 10 seconds."
- Healer: "Heal from the top of the stairs with the ranged, and keep mana for the trainee wave after he dies."

**High Inquisitor Fairbanks**
- Tank: "He can strip your buffs with Dispel Magic; recast important buffs when they vanish."
- DPS: "Burn through his Power Word: Shield with damage, and interrupt his Heal."
- Healer: "Remove Curse of Blood with a curse removal; take it off the tank first."

**Scarlet Commander Mograine**
- Tank: "Don't spend cooldowns while his Divine Shield is up. Expect Hammer of Justice stuns on you."
- DPS: "Stop attacking while his Divine Shield is up; save your burst for when it drops."
- Healer: "Spend little mana here: next comes Whitemane plus a raised Mograine, both at full health."

**High Inquisitor Whitemane**
- Tank: "When you wake from her sleep, grab the raised Mograine at once; taunt him if needed."
- DPS: "Interrupt her Heal; hit through her Power Word: Shield, or have it dispelled."
- Healer: "Holy Smite hits the tank hard; keep the tank high and save mana for the two-boss phase."

**Keep OUT (UNSURE):** Vishas tank, Ironspine tank, Thalnos DPS, Doan DPS. Also keep out: any Herod Enrage %, any
Divine Shield length, whether damage wakes players from Deep Sleep, and whether Doan's Polymorph can be interrupted.

## Counts

- CONFIRMED 16, WEAKEN 9, WRONG 1, UNSURE 4 (30 tips; plus 3 lines where A wrote nothing).
- Spell ids: 29 / 29 OK, 0 NOT FOUND, control 8690 OK.
