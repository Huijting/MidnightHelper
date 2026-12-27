# -*- coding: utf-8 -*-
"""Forever places that still sit in the OLD Classic map frame (Sparring 27-12, 27 Dec 2026: "Een controle erbij die zo'n
oude-kaart-plek voortaan vindt").

Four zone maps have other edges in Forever than in Classic Era (DB2 UiMapAssignment: Mulgore 1412, Eastern Plaguelands 1423,
Redridge 1433, Stormwind 1453 on 1.60.1.71619; the list is measured again on every run, not fixed here). The same spot has
other map numbers there, and Wowhead Forever shows both points of many NPCs mixed. Copy the old one and the arrow is off.

What it does, for every place in Modules/Forever*.lua on such a map:
  fwd  = distance from OUR point, converted old -> Forever, to the nearest Wowhead point
  back = distance from our point to the nearest Wowhead point converted old -> Forever
  OLD   fwd near, back not near : ours is the old twin of a point Wowhead also has            -> fix it
  NEW   back near               : ours is the Forever twin                                    -> good
  ?     neither                 : Wowhead has no twin, not decidable here
"chance" = how often the same test hits with the shift turned in 35 wrong directions. High (an NPC that walks around, many
points) = the OLD verdict proves nothing by itself: look at it by hand.
Rows without an NPC id are listed with their converted value (--all). Lines with a changed map id that the reader could not
read are printed as UNREAD, so silence never means "checked".

Usage (front door):  run forever_frames            OLD and JUDGED rows, UNREAD lines and totals
                     run forever_frames --all      every row
Needs the network once per NPC (tools/gamedata.py cache, 3 days). Not part of the lint for that reason.
"""
import io
import json
import math
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import gamedata as gd  # noqa: E402
import forever_reagents as fr  # noqa: E402

NEAR = 0.8  # map units; Wowhead rounds to 0.2 and spawns differ a little
# Read and judged by hand: (file, npc) -> why an OLD verdict there is not a fault.
_R = "ForeverRaresAll.lua"
_WHY = "walks around: the real shift pairs its Wowhead points no better than a wrong one (27 Dec 2026), so not proven"
JUDGED = {(_R, 3068): _WHY, (_R, 14273): _WHY, (_R, 947): _WHY, (_R, 584): _WHY,
          (_R, 5786): "both frames differ only 1.7 here, and its old and new points lie mixed: nothing to gain"}

NUM = r"(-?\d+(?:\.\d+)?)"
NAMED = re.compile(r"\b(?:map|m|zone) = (\d{4}),(?: lvl = \d+,)? x = " + NUM + r", y = " + NUM)
CALL = re.compile(r"\b(?:M|Spot)\((\d{4}), (?:\"[^\"]*\", (\d+), )?" + NUM + ", " + NUM)
KEYED = re.compile(r"^\s*\[(\d+)\] = \{ (\d{4}), " + NUM + ", " + NUM)
TAXI = re.compile(r"\{ \d+, \"[AH]\", (\d{4}), " + NUM + ", " + NUM)
NPC = re.compile(r"\b(?:npc|id) = (\d+)")


def frames(build):
    out = {}
    for r in fr.rows(build, "UiMapAssignment"):
        if r.get("OrderIndex") == "0" and r["UiMin_0"] == "0" and r["UiMax_0"] == "1":
            out[int(r["UiMapID"])] = tuple(float(r["Region_%d" % i]) for i in (0, 1, 3, 4))
    return out


def to_world(frame, x, y):
    x0, y0, x1, y1 = frame
    return x1 - y / 100 * (x1 - x0), y1 - x / 100 * (y1 - y0)


def to_map(frame, wx, wy):
    x0, y0, x1, y1 = frame
    return (y1 - wy) / (y1 - y0) * 100, (x1 - wx) / (x1 - x0) * 100


class Frames(object):
    def __init__(self):
        self.bf, self.bc = gd.latest_build("wowf"), gd.latest_build("wow_classic_era")
        self.new, self.old = frames(self.bf), frames(self.bc)
        self.changed = sorted(m for m in self.new if m in self.old
                              and max(abs(a - b) for a, b in zip(self.new[m], self.old[m])) > 5)

    def conv(self, m, x, y):
        return to_map(self.new[m], *to_world(self.old[m], x, y))


def points(npc):
    """Every Wowhead Forever point of this NPC (all its zones together: the tooltip keys are area ids)."""
    d, _ = gd.fetch("https://nether.wowhead.com/forever/tooltip/npc/%d" % npc,
                    os.path.join(gd.CACHE, "tooltip", "forever", "npc", "%d.enUS.json" % npc), 3 * 86400, soft404=True)
    try:
        j = json.loads(d.decode("utf-8")) if d else {}
    except ValueError:
        j = {}
    out = []
    for v in ((j.get("map") or {}).get("coords") or {}).values():
        out += v
    return out


def near(pts, x, y):
    return min([math.hypot(a - x, b - y) for a, b in pts] or [99.0])


def places(changed):
    """(file, line, npc or None, map, x, y, text) for every place on a changed map; and the lines we could not read."""
    got, unread = [], []
    ids = re.compile(r"\b(%s)\b" % "|".join(map(str, changed)))
    base = os.path.join(ROOT, "Modules")
    for f in sorted(os.listdir(base)):
        if not (f.startswith("Forever") and f.endswith(".lua")):
            continue
        for n, line in enumerate(io.open(os.path.join(base, f), encoding="utf-8", errors="replace"), 1):
            code = line.split("--", 1)[0]
            if not ids.search(code):
                continue
            hit = []
            for m in NAMED.finditer(code):
                i = [int(k.group(1)) for k in NPC.finditer(code)]
                hit.append((i[0] if i else None, m.group(1), m.group(2), m.group(3)))
            for m in CALL.finditer(code):
                hit.append((int(m.group(2)) if m.group(2) else None, m.group(1), m.group(3), m.group(4)))
            for m in KEYED.finditer(code):
                hit.append((int(m.group(1)), m.group(2), m.group(3), m.group(4)))
            for m in TAXI.finditer(code):
                hit.append((None, m.group(1), m.group(2), m.group(3)))
            for i, mp, x, y in hit:
                if int(mp) in changed:
                    got.append((f, n, i, int(mp), float(x), float(y), code.strip()[:110]))
            if not hit and re.search(r"\d\.\d", code):
                unread.append((f, n, code.strip()[:110]))
    return got, unread


def judge(F, npc, mp, x, y):
    p = points(npc)
    cx, cy = F.conv(mp, x, y)
    dx, dy = cx - x, cy - y
    fwd = near(p, cx, cy)
    back = near([F.conv(mp, *q) for q in p], x, y)
    wrong = 0
    for k in range(1, 36):
        a = math.radians(10 * k)
        wrong += near(p, x + dx * math.cos(a) - dy * math.sin(a), y + dx * math.sin(a) + dy * math.cos(a)) < NEAR
    shift = math.hypot(dx, dy)
    if shift < 2 * NEAR:
        v = "SMALL"  # the two frames differ too little here to tell, or to matter
    elif back < NEAR and back <= fwd:
        v = "NEW"
    elif fwd < NEAR:
        v = "OLD"
    else:
        v = "?"
    return v, cx, cy, fwd, back, wrong / 35.0 * 100, len(p), shift


def main():
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8", errors="replace")
    show_all = "--all" in sys.argv
    F = Frames()
    print("builds: Forever %s, Classic Era %s; maps with other edges: %s" % (F.bf, F.bc, F.changed))
    ok = True
    if 1423 in F.changed:  # control: the Light's Hope flight master, Classic point -> the DB2 taxi node of Forever
        c = F.conv(1423, 81.5, 59.2)
        ok = math.hypot(c[0] - 71.70, c[1] - 49.56) < 0.2
        print("control conversion: 81.5,59.2 -> %.2f,%.2f, DB2 node 71.70,49.56: %s" % (c[0], c[1], "OK" if ok else "FAILED"))
        t = [judge(F, 11038, 1423, 79.6, 63.8)[0], judge(F, 11038, 1423, 70.0, 53.6)[0]]
        good = t == ["OLD", "NEW"]
        ok = ok and good
        print("control verdict (Caretaker Alen, old and Forever point): %s: %s" % (t, "OK" if good else "FAILED"))
    got, unread = places(F.changed)
    count = {}
    for f, n, i, mp, x, y, text in got:
        if i is None:
            v = "NO NPC"
            cx, cy = F.conv(mp, x, y)
            extra = "converted %.1f,%.1f" % (cx, cy)
        else:
            v, cx, cy, fwd, back, chance, k, shift = judge(F, i, mp, x, y)
            if v == "OLD" and (f, i) in JUDGED:
                v = "JUDGED"
            extra = "npc %d -> %.1f,%.1f  fwd %.1f back %.1f chance %.0f%% points %d shift %.1f" % (
                i, cx, cy, fwd, back, chance, k, shift)
        count[v] = count.get(v, 0) + 1
        if show_all or v in ("OLD", "JUDGED"):
            print("%-7s %s:%d map %d %.1f,%.1f  %s | %s" % (v, f, n, mp, x, y, extra, text))
    for u in unread:
        print("UNREAD  %s:%d %s" % u)
    print("FRAMES %d places: %s; %d unread; controls %s" % (
        len(got), ", ".join("%s %d" % c for c in sorted(count.items())), len(unread), "OK" if ok else "FAILED"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
