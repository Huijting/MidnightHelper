# -*- coding: utf-8 -*-
"""The order panel ("What to press") per class / direction, level 1-20, alone AND in a group, readable.

1 Dec 2026, Rob's Priest healer fix via Sparring 01-12 ("Er staat nu volgorde ... alleen niemand om te healen ... Maar
wat moet ik nou precies doen? ... hebben we meer van dit soort fouten"): runs the real MH code offline
(tools/class_check_dump.lua in "panel" mode: layout 12x4, no wand in the ranged slot) and writes every screen, with
marks for the kinds of mistake Rob found:
  SPELL   a step of the row you do not know on that screen
  WAND    a line about a wand (the dump character has none)
  HEAL-S  a healer ALONE with a heal in the row (the row should be its attacks)
  HEAL-G  a healer IN A GROUP without a heal in the row
  SAME    a healer's row is the same alone and in a group
  LONG    a line with 2+ icons and a long text (the overlap Rob saw; length only, the client draws it)
  ERROR   the panel code failed
  LEEG    no order at all (1 Dec 2026 late, Sparring 01-12: Cisca's Druid 10 without Bear Form saw only "Keep on" and
          the class quest). Alone, every screen also comes once per class-quest level you reached WITHOUT that quest
          ("solo, zonder quest 10 (Bear Form, Growl, Maul)"), because that is where an empty order hides.
It only REPORTS. Usage (front door): run panel_dump   → report in C:\\Users\\RobHu\\Tools\\verhuizing\\paneel-dump.md
"""
import io
import os
import subprocess
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import gamedata as gd  # noqa: E402
import class_check as cc  # noqa: E402

DUMP = os.path.join(gd.CACHE, "panel_dump.txt")
OUT = r"C:\Users\RobHu\Tools\verhuizing\paneel-dump.md"
# the healer directions (healer = true in ForeverHowToPlay.lua FOREVER_HOWTO_ROLES; GEMETEN 1 Dec 2026)
HEALER = {("PRIEST", 1), ("PRIEST", 2), ("DRUID", 3), ("SHAMAN", 3), ("PALADIN", 1)}
# heals of those roles (ORDER_EXTRA heal + groupHeal in ForeverHowToPlay.lua)
HEALS = {"Renew", "Greater Heal", "Heal", "Lesser Heal", "Power Word: Shield", "Prayer of Mending", "Flash Heal",
         "Prayer of Healing", "Holy Nova", "Holy Light", "Flash of Light", "Rejuvenation", "Regrowth", "Swiftmend",
         "Wild Growth", "Healing Touch", "Riptide", "Chain Heal", "Healing Wave", "Lesser Healing Wave"}
LONG = 90


def main():
    exe = cc.lua_exe()
    if not exe:
        gd.die("no Lua found")
    os.makedirs(os.path.dirname(DUMP), exist_ok=True)
    r = subprocess.run([exe, os.path.join(HERE, "class_check_dump.lua"), ROOT.replace("\\", "/") + "/", DUMP, "panel"],
                       capture_output=True)
    out = (r.stdout + r.stderr).decode("utf-8", "replace").strip()
    if r.returncode != 0:
        gd.die("dump failed: " + out)
    print("dump: " + out)
    screens, cur = [], None
    with io.open(DUMP, encoding="utf-8") as f:
        for line in f:
            p = line.rstrip("\n").split("\t")
            t = p[0]
            if t == "S":
                cur = {"cls": p[2], "band": int(p[3]), "lv": int(p[4]), "grp": p[5] if len(p) > 5 else "?",
                       "q": [], "k": [], "u": [], "known": set(), "err": None}
                screens.append(cur)
            elif cur is None:
                continue
            elif t == "Q":
                cur["q"].append((p[2], p[4]))
            elif t == "K":
                cur["k"].append(p[1])
            elif t == "U":
                cur["u"].append((p[1], [x for x in p[2].split(",") if x] if len(p) > 2 else []))
            elif t == "N":
                cur["known"] = set(x for x in p[1].split(",") if x)
            elif t == "E":
                cur["err"] = p[1]
    rows = {}
    for s in screens:
        rows[(s["cls"], s["band"], s["lv"], s["grp"])] = [n for n, _ in s["q"]]
    marks = defaultdict(int)
    lines = ["# Paneel-dump (level 1-20, alleen en in een groep, layout 12x4, zonder wand)", "",
             "Gemaakt door `run panel_dump` (tools/panel_dump.py). Alleen een rapport; niets is veranderd.", ""]
    flagged = []
    for s in screens:
        f = []
        if s["err"]:
            f.append("ERROR " + s["err"][:200])
        elif not s["q"]:
            f.append("LEEG geen volgorde")
        for n, _ in s["q"]:
            if n not in s["known"]:
                f.append("SPELL %s staat in de rij maar is niet bekend" % n)
        for text, ks in s["u"]:
            if "wand" in text.lower():
                f.append("WAND " + text)
            if len(ks) >= 2 and len(text) > LONG:
                f.append("LONG (%d tekens, %d iconen) %s" % (len(text), len(ks), text))
        key = (s["cls"], s["band"])
        # under 10 the class block has no role yet (ForeverHowToPlay: "under 10 the class block has no role yet"), so
        # the class's own Simple order shows; the healer marks start at 10
        if key in HEALER and s["lv"] >= 10:
            heal_in_row = [n for n, _ in s["q"] if n in HEALS]
            heal_known = any(h in s["known"] for h in HEALS)
            if s["grp"] == "solo" and heal_in_row:
                f.append("HEAL-S alleen, maar heals in de rij: " + ", ".join(heal_in_row))
            if s["grp"] == "group" and heal_known and not heal_in_row:
                f.append("HEAL-G in een groep, maar geen heal in de rij")
            if s["grp"] == "solo" and rows.get((s["cls"], s["band"], s["lv"], "group")) == [n for n, _ in s["q"]] \
                    and s["q"]:
                f.append("SAME rij alleen = rij in groep")
        for x in f:
            marks[x.split(" ")[0]] += 1
        s["flags"] = f
        if f:
            flagged.append(s)
    lines.append("## Telling")
    lines.append("")
    lines.append("- schermen: %d, met een markering: %d" % (len(screens), len(flagged)))
    for k in sorted(marks):
        lines.append("- %s: %d" % (k, marks[k]))
    lines.append("")
    lines.append("## Gemarkeerde schermen")
    lines.append("")
    for s in flagged:
        lines.append("- **%s richting %d, level %d, %s**" % (s["cls"], s["band"], s["lv"], s["grp"]))
        for x in s["flags"]:
            lines.append("  - " + x)
    lines.append("")
    lines.append("## Alle schermen")
    for s in screens:
        lines.append("")
        lines.append("### %s richting %d, level %d, %s" % (s["cls"], s["band"], s["lv"], s["grp"]))
        lines.append("- Volgorde: " + (" → ".join("%s (%s)" % (n, l) for n, l in s["q"]) or "(leeg)"))
        if s["k"]:
            lines.append("- Keep on: " + ", ".join(s["k"]))
        for text, _ in s["u"]:
            lines.append("- " + text)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    tmp = OUT + ".tmp"
    with io.open(tmp, "w", encoding="utf-8", newline="\n") as fh:
        fh.write("\n".join(lines) + "\n")
    os.replace(tmp, OUT)
    print("screens %d, flagged %d" % (len(screens), len(flagged)))
    for k in sorted(marks):
        print("  %s %d" % (k, marks[k]))
    print("report: " + OUT)


if __name__ == "__main__":
    main()
