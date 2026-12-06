"""
forever_zonelevels.py -- build Modules/ForeverZoneLevelData.lua: the level range of every Forever quest zone.

6 Dec 2026 (Rob via Sparring 06-12: idea 2 "next quest zone", choices 2A/3B, then "alles ja"). Research:
docs/forever/ZONE_LEVELS_RONDE_A_2026-12-06.md and ZONE_LEVELS_RONDE_B_2026-12-06.md.
- Forever's client has NO zone level (GetMapLevels = 0 everywhere, measured in Rob's client 6 Dec; UiMap and
  LFGDungeons ContentTuning are empty). It does have AreaTable.ExplorationLevel per SUB-area: that is the source.
- Zone = UiMap Type 3; its AreaID from UiMapAssignment (OrderIndex 0); sub-areas = AreaTable rows whose ParentAreaID is
  that AreaID, with ExplorationLevel > 0.
- ONE rule for outliers: the lowest or highest level is dropped while it lies more than 5 levels from its neighbour
  (drops e.g. Razorfen Downs 33 in the Barrens, Jaguero Isle 50 in Stranglethorn, Darkened Bank 10 in Duskwood, Alcaz
  Island 61 in Dustwallow). A first try with median +/- 10 kept Jaguero Isle, Martsirt 56 and Sea of Cinders 56.
- A zone with fewer than 3 levelled sub-areas is no quest zone (Moonglade: 2), also counted AFTER the outliers are
  dropped (controleronde A F14, 6 Dec: Deadwind Pass kept only 2 sub-areas at 57-60 and became the tip for level 58).
- Start zones begin at 1: a range whose low end is 5 or lower starts at 1 (the starting valleys have level 0 and level
  1-2 mobs walk there; round B).
- Faction = AreaTable.FactionGroupMask of the ZONE row: 2 = Alliance, 4 = Horde, 0 = both.
- Left out: zones without levelled sub-areas (Mount Hyjal, Shen'dralas), cities (zone row ExplorationLevel > 0).
Only Blizzard data (wago.tools DB2 of the Forever build). Run: `run forever_zonelevels` (dry) / `... --write`.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gamedata as gd  # noqa: E402

import csv  # noqa: E402
import io  # noqa: E402
import urllib.parse  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, "Modules", "ForeverZoneLevelData.lua")
GAP = 5  # an end value more than this many levels from its neighbour is an outlier
MIN_SUBAREAS = 3  # fewer levelled sub-areas = no quest zone (Moonglade has 2)


def table(name, build):
    url = "https://wago.tools/db2/%s/csv?%s" % (name, urllib.parse.urlencode({"build": build}))
    data, _ = gd.fetch(url, os.path.join(gd.CACHE, "db2", build, "%s.enUS.csv" % name), None)
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig", "replace"))))


def main(argv):
    build = gd.latest_build(gd.PRODUCT["forever"])
    areas = {r["ID"]: r for r in table("AreaTable", build)}
    uimaps = {r["ID"]: r for r in table("UiMap", build)}
    assign = table("UiMapAssignment", build)
    kids = {}
    for r in areas.values():
        kids.setdefault(r["ParentAreaID"], []).append(r)

    rows, skipped = [], []
    for mid, m in sorted(uimaps.items(), key=lambda kv: int(kv[0])):
        if m["Type"] != "3":
            continue
        zone_area = None
        for a in assign:
            if a["UiMapID"] == mid and a["OrderIndex"] == "0" and a["AreaID"] in areas \
                    and areas[a["AreaID"]]["ParentAreaID"] == "0":
                zone_area = areas[a["AreaID"]]
                break
        if not zone_area:
            skipped.append("%s %s: no zone area" % (mid, m["Name_lang"]))
            continue
        if int(zone_area["ExplorationLevel"] or 0) > 0:
            skipped.append("%s %s: city (zone row level %s)" % (mid, m["Name_lang"], zone_area["ExplorationLevel"]))
            continue
        levels = [int(k["ExplorationLevel"]) for k in kids.get(zone_area["ID"], []) if int(k["ExplorationLevel"] or 0) > 0]
        if not levels:
            skipped.append("%s %s: no levelled sub-areas" % (mid, m["Name_lang"]))
            continue
        if len(levels) < MIN_SUBAREAS:
            skipped.append("%s %s: only %d levelled sub-area(s)" % (mid, m["Name_lang"], len(levels)))
            continue
        kept = sorted(set(levels))  # distinct values: two sub-areas at 60 (Feralas) are still one outlier
        while len(kept) > 2 and kept[1] - kept[0] > GAP:
            kept.pop(0)
        while len(kept) > 2 and kept[-1] - kept[-2] > GAP:
            kept.pop()
        dropped = sorted(set(levels) - set(kept))
        inside = [v for v in levels if kept[0] <= v <= kept[-1]]
        if len(inside) < MIN_SUBAREAS:
            skipped.append("%s %s: only %d sub-area(s) left after outliers" % (mid, m["Name_lang"], len(inside)))
            continue
        lo, hi = min(kept), max(kept)
        if lo <= 5:
            lo = 1
        fac = {"2": "A", "4": "H"}.get(zone_area["FactionGroupMask"], "B")
        rows.append((int(mid), lo, hi, fac, int(m["ParentUiMapID"]), m["Name_lang"], len(levels), dropped))

    for r in rows:
        print("%5d %-26s %2d-%-2d %s parent %-5d (%d sub-areas%s)" % (r[0], r[5], r[1], r[2], r[3], r[4], r[6],
              ", dropped " + ",".join(map(str, r[7])) if r[7] else ""))
    print("-- %d zones; skipped %d:" % (len(rows), len(skipped)))
    for s in skipped:
        print("   " + s)

    lines = [
        "local _, ns = ...",
        "",
        "-- GENERATED by tools/forever_zonelevels.py from wago.tools DB2, Forever build %s. Do not edit by hand." % build,
        "-- Level range per quest zone: [uiMapID] = { low, high, faction (A/H/B = both), parent uiMapID }.",
        "-- Source: AreaTable.ExplorationLevel of the sub-areas (end outliers > %d apart dropped), start zones from 1; why:" % GAP,
        "-- in the tool's header. Zone names are NOT here: the client's own name (C_Map.GetMapInfo) is shown.",
        "",
        "if not ns.IS_FOREVER then",
        "\treturn",
        "end",
        "",
        "ns.FOREVER_ZONE_LEVELS = {",
    ]
    for r in rows:
        lines.append("\t[%d] = { %d, %d, \"%s\", %d }, -- %s" % (r[0], r[1], r[2], r[3], r[4], r[5]))
    lines.append("}")
    text = "\n".join(lines) + "\n"
    if "--write" in argv:
        with open(OUT + ".tmp", "w", encoding="utf-8", newline="") as f:
            f.write(text)
        os.replace(OUT + ".tmp", OUT)
        print("wrote " + OUT)
    else:
        print("(dry run -- pass --write)")


if __name__ == "__main__":
    main(sys.argv[1:])
