# -*- coding: utf-8 -*-
"""Which class spells a WoW Forever character really has at a level: one source, from Blizzard's own data.

Rob, 30 Nov 2026, via Sparring 30-11: "We maken trouwens nu heel veel van dit soort kleine foutjes ... Dit moeten we voor
zijn" -> "Doen we 1, 2 en 3 tot level 60". Step 1. MH's trainer list (Modules/ForeverTrainerData.lua) does not hold what
you get WITHOUT a trainer, so Claw, Prowl and Rip rank 1 (Cat Form quest) were missing everywhere offline.

Three kinds, per class (DB2 wowf, wago.tools):
  auto    SkillLineAbility AcquireMethod 2 with the class bit in ClassMask: learned by itself (Heroic Strike, Battle
          Stance, Wrath ... at level 1), level = SpellLevels BaseLevel (1 when the row is missing)
  quest   spells taught by a "learn spell" (SpellEffect Effect 36, EffectTriggerSpell = the spell) that are a class spell
          (SkillLineAbility ClassMask) and are NOT in MH's trainer list: class-quest rewards (Cat Form 1309050 teaches
          768, 5215, 1082, 1079). Level = SpellLevels BaseLevel of the spell. NOTE: who gives the learn spell (which quest)
          is server data; DB2 only says it exists.
  trainer MH's own list (ForeverTrainerData.lua), as it is.
Controls (positive and negative): Rob's Druid at 20 (spellbook screenshot, 30 Nov 2026): Claw 1082, Prowl 5215, Rip 1079,
Cat Form 768 must be quest/20; Shred 5221 must NOT be quest (trainer); Heroic Strike 78 and Battle Stance 2457 must be
auto/1 for the Warrior; Wrath 5176 auto/1 for the Druid.

Writes tools/forever_spellsource_data.lua (a plain Lua table for the offline checks; not part of the addon).
Usage (front door):  run forever_spellsource            report + controls
                     run forever_spellsource --write    also write the data file
"""
import io
import os
import re
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import gamedata as gd  # noqa: E402
import forever_reagents as fr  # noqa: E402

CLASS_BIT = {"WARRIOR": 1, "PALADIN": 2, "HUNTER": 4, "ROGUE": 8, "PRIEST": 16, "SHAMAN": 64, "MAGE": 128,
             "WARLOCK": 256, "DRUID": 1024}
OUT = os.path.join(HERE, "forever_spellsource_data.lua")


def trainer_ids():
    """class -> { spell id: level } from Modules/ForeverTrainerData.lua."""
    text = io.open(os.path.join(ROOT, "Modules", "ForeverTrainerData.lua"), encoding="utf-8").read()
    out, cur = defaultdict(dict), None
    for line in text.splitlines():
        m = re.match(r"^\t([A-Z]+) = \{", line)
        if m:
            cur = m.group(1)
            continue
        m = re.search(r"\{ l = (\d+), id = (\d+),", line)
        if cur and m:
            out[cur][int(m.group(2))] = int(m.group(1))
    return out


def main():
    write = "--write" in sys.argv[1:]
    b = gd.latest_build("wowf")
    print("forever build %s" % b)
    I = fr.I
    names = {I(r["ID"]): r["Name_lang"] for r in fr.rows(b, "SpellName")}
    level = {}
    for r in fr.rows(b, "SpellLevels"):
        if I(r.get("DifficultyID")) == 0 or I(r["SpellID"]) not in level:
            level[I(r["SpellID"])] = I(r["BaseLevel"]) or I(r["SpellLevel"])
    cls_of = defaultdict(set)  # spell -> classes (by ClassMask)
    auto = defaultdict(dict)
    # Not a class spell you play with: Season of Discovery runes, riding, spec switches, transmog, race-only rows
    # (RaceMasks set: the Priest's race spells, Berserking ...). Printed as a count, never silently.
    skip = re.compile(r"^(Engrave |Journeyman Riding|Secrets of |Activate (Primary|Secondary) Spec|Equip Transmog)")
    dropped = 0
    tr = trainer_ids()
    trainer_auto = 0
    for r in fr.rows(b, "SkillLineAbility"):
        sp, mask = I(r["Spell"]), I(r["ClassMask"])
        if skip.match(names.get(sp, "")) or I(r.get("RaceMasks_0")) or I(r.get("RaceMasks_1")):
            dropped += 1
            continue
        for c, bit in CLASS_BIT.items():
            if mask & bit:
                cls_of[sp].add(c)
                if I(r["AcquireMethod"]) == 2:
                    # 30 Nov 2026 (Warrior check T12): no SpellLevels row and on the trainer list (Dual Wield 20,
                    # Plate Mail 40) = a trainer spell, not "auto at level 1"
                    if sp not in level and sp in tr.get(c, {}):
                        trainer_auto += 1
                        continue
                    auto[c][sp] = level.get(sp) or 1
    print("auto rows without a level that the trainer teaches (left to the trainer): %d" % trainer_auto)
    # 30 Nov 2026: GEMETEN in Rob's spellbooks (SavedVariables foreverSpellbooks, Human Paladin level 2 and Undead
    # Paladin level 15 both have 635 Holy Light Rank 1; Paladin check B N7): its SkillLineAbility rows are race-masked
    # (6501: RaceMasks 5 = Human/Dwarf, AcquireMethod 2; 59546: Undead, AcquireMethod 0), so the race filter above drops
    # them. Auto at 1 here = the Human/Dwarf start (the offline check simulates one race).
    for c, sp, lv in (("PALADIN", 635, 1),):
        auto[c][sp] = lv
    learned_by = defaultdict(set)  # spell -> learn spells that teach it
    for r in fr.rows(b, "SpellEffect"):
        if I(r["Effect"]) == 36 and I(r["EffectTriggerSpell"]) > 0:
            learned_by[I(r["EffectTriggerSpell"])].add(I(r["SpellID"]))
    print("left out (runes, riding, spec switch, transmog, race-only rows): %d SkillLineAbility rows" % dropped)
    quest = defaultdict(dict)
    for sp, learners in learned_by.items():
        for c in cls_of.get(sp, ()):
            if sp not in tr.get(c, {}) and sp not in auto[c]:
                quest[c][sp] = (level.get(sp) or 1, min(learners))
    # controls
    ok = True

    def ctl(name, cond):
        nonlocal ok
        ok = ok and cond
        print("  control %-46s -> %s" % (name, "OK" if cond else "FAIL"))

    for sp in (768, 5215, 1082, 1079):
        ctl("DRUID quest %d %s at 20" % (sp, names.get(sp)), quest["DRUID"].get(sp, (0,))[0] == 20)
    ctl("DRUID Shred 5221 NOT quest (trainer)", 5221 not in quest["DRUID"])
    ctl("WARRIOR auto Heroic Strike 78 at 1", auto["WARRIOR"].get(78) == 1)
    ctl("WARRIOR auto Battle Stance 2457 at 1", auto["WARRIOR"].get(2457) == 1)
    ctl("DRUID auto Wrath 5176 at 1", auto["DRUID"].get(5176) == 1)
    ctl("DRUID Wrath NOT auto for the WARRIOR", 5176 not in auto["WARRIOR"])
    for c in CLASS_BIT:
        a = sorted(auto[c].items(), key=lambda x: (x[1], x[0]))
        q = sorted(quest[c].items(), key=lambda x: (x[1][0], x[0]))
        print("\n%s: auto %d, quest/learned %d, trainer %d" % (c, len(a), len(q), len(tr.get(c, {}))))
        print("  auto:  " + ", ".join("%s %d (%d)" % (names.get(s, "?"), s, l) for s, l in a if l <= 60)[:900])
        print("  quest: " + ", ".join("%s %d (%d, by %d)" % (names.get(s, "?"), s, l, by) for s, (l, by) in q
                                       if l <= 60)[:1400])
    print("\nRESULT: controls %s" % ("OK" if ok else "FAIL (the data says nothing)"))
    if write:
        if not ok:
            gd.die("not writing: a control failed")
        lines = ["-- tools/forever_spellsource_data.lua — written by tools/forever_spellsource.py from DB2 %s." % b,
                 "-- Class spells you get WITHOUT the trainer list: auto (by itself) and quest (a learn spell, e.g. a class",
                 "-- quest reward). { [spell id] = level }. Offline checks only; not part of the addon.",
                 "return {"]
        for c in CLASS_BIT:
            lines.append("\t%s = {" % c)
            lines.append("\t\tauto = { %s }," % ", ".join("[%d] = %d" % (s, l) for s, l in sorted(auto[c].items())
                                                         if l <= 60))
            lines.append("\t\tquest = { %s }," % ", ".join("[%d] = %d" % (s, l) for s, (l, _) in
                                                          sorted(quest[c].items()) if l <= 60))
            lines.append("\t},")
        lines.append("}")
        t = "\n".join(lines) + "\n"
        io.open(OUT + ".tmp", "w", encoding="utf-8", newline="").write(t)
        os.replace(OUT + ".tmp", OUT)
        print("written %s" % OUT)


if __name__ == "__main__":
    main()
