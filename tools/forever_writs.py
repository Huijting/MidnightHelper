# -*- coding: utf-8 -*-
"""Craftsman's Writs (WoW Forever) -> Modules/ForeverWritData.lua.

Rob, 28 Nov 2026 (via Sparring 28-11): "Ja, ik begin met 1 ..." (the writ helper) and on the two choices "Ja, op A en B."
Source: AllTheThings' Forever database (MIT; THIRD_PARTY.txt A7/E4), ONE file at a FIXED commit:
  .contrib/.db/forever/expansion features/craftsman's writs.lua @ 61f8b93f20ef66202fb644302b78002aadb1d0af
ATT filled its customers and places from Wowhead (its own commit messages "Fill Forever giver and customer TODOs from
Wowhead"), so this is one source, not two: Rob chose to use it (B). A writ without a customer in ATT stays without one
("customer not known yet") - nothing is made up.
Customer names per language: the Wowhead Forever npc tooltip (tools/gamedata.py cache, 3 days), the client's own name
rule (CLAUDE.md). The place is also compared with that tooltip's spawns and every difference is printed.
Not from Gulli_by's addons (GPLv3): nothing of them is read.

Usage (front door):  run forever_writs            -> report only
                     run forever_writs --emit     -> writes Modules/ForeverWritData.lua
"""
import io
import json
import os
import re
import sys
import urllib.parse

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gamedata as gd  # noqa: E402

REPO = os.path.dirname(HERE)
OUT = os.path.join(REPO, "Modules", "ForeverWritData.lua")
COMMIT = "61f8b93f20ef66202fb644302b78002aadb1d0af"
ATT_PATH = ".contrib/.db/forever/expansion features/craftsman's writs.lua"
LOCALES = ["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"]
TIER = {"Journeyman": 1, "Expert": 2, "Artisan": 3}
# ATT's map constants (its maps.lua, same commit family), only the zones the writs use; an unknown one stops the run.
MAP = {
    "ASHENVALE": 1440, "AZSHARA": 1447, "DARKSHORE": 1439, "DESOLACE": 1443, "DUROTAR": 1411, "DUSTWALLOW_MARSH": 1445,
    "FELWOOD": 1448, "FERALAS": 1444, "MOONGLADE": 1450, "MULGORE": 1412, "SILITHUS": 1451,
    "STONETALON_MOUNTAINS": 1442, "TANARIS": 1446, "TELDRASSIL": 1438, "THE_BARRENS": 1413, "THOUSAND_NEEDLES": 1441,
    "UNGORO_CRATER": 1449, "WINTERSPRING": 1452, "ORGRIMMAR": 1454, "THUNDER_BLUFF": 1456, "DARNASSUS": 1457,
    "ALTERAC_MOUNTAINS": 1416, "ARATHI_HIGHLANDS": 1417, "BADLANDS": 1418, "BLASTED_LANDS": 1419,
    "BURNING_STEPPES": 1428, "DEADWIND_PASS": 1430, "DUN_MOROGH": 1426, "DUSKWOOD": 1431, "EASTERN_PLAGUELANDS": 1423,
    "ELWYNN_FOREST": 1429, "HILLSBRAD_FOOTHILLS": 1424, "IRONFORGE": 1455, "LOCH_MODAN": 1432,
    "REDRIDGE_MOUNTAINS": 1433, "SEARING_GORGE": 1427, "SILVERPINE_FOREST": 1421, "STORMWIND_CITY": 1453,
    "STRANGLETHORN_VALE": 1434, "SWAMP_OF_SORROWS": 1435, "THE_HINTERLANDS": 1425, "TIRISFAL_GLADES": 1420,
    "UNDERCITY": 1458, "WESTERN_PLAGUELANDS": 1422, "WESTFALL": 1436, "WETLANDS": 1437, "ZEPHRAS_ISLE": 2521,
    "MOUNT_HYJAL": 2482, "RIVERGLADES": 2548, "SHENDRALAS": 2652, "BLACKROCK_MOUNTAIN": 33,
}
# ATT took this place from Wowhead's OLD Classic map; Wowhead also has the Forever point (tools/forever_frames.py, 27 Dec 2026).
PLACE_FIX = {11536: ((81.4, 60.0), (71.6, 50.2))}  # npc -> (ATT's place, the Forever place)
PROFS = {"ALCHEMY", "BLACKSMITHING", "ENGINEERING", "LEATHERWORKING", "TAILORING"}


def att_text():
    url = "https://raw.githubusercontent.com/ATTWoWAddon/AllTheThings/%s/%s" % (COMMIT, urllib.parse.quote(ATT_PATH))
    cpath = os.path.join(gd.CACHE, "att", COMMIT, "craftsmans_writs.lua")
    data, _ = gd.fetch(url, cpath, None)
    return data.decode("utf-8")


def parse(text):
    writs, prof, cur = [], None, None
    for line in text.splitlines():
        m = re.match(r"\s*prof\((\w+),", line)
        if m:
            prof = m.group(1)
            continue
        m = re.match(r"\s*q\((\d+), \{\s*--\s*Craftsman's Writ: (.+?) \[(\w+)\]", line)
        if m:
            cur = {"q": int(m.group(1)), "title": m.group(2), "t": TIER[m.group(3)], "p": prof}
            writs.append(cur)
            continue
        if cur is None:
            continue
        m = re.match(r"\s*qs = (\d+),", line)
        if m:
            cur["w"] = int(m.group(1))
        m = re.match(r"\s*cr = (\d+),", line)
        if m:
            cur["npc"] = int(m.group(1))
        m = re.match(r"\s*coord = \{ ([\d.]+), ([\d.]+), MAP\.(\w+) \},(.*)$", line)
        if m:
            if m.group(3) not in MAP:
                gd.die("unknown ATT map constant MAP.%s (add it from ATT's maps.lua)" % m.group(3))
            cur["x"], cur["y"], cur["map"] = float(m.group(1)), float(m.group(2)), MAP[m.group(3)]
            o = re.search(r"object (\d+)", m.group(4))
            if o:
                cur["obj"] = int(o.group(1))
        m = re.match(r'\s*cost = \{ \{ "i", (\d+), (\d+) \} \},', line)
        if m:
            cur["item"], cur["n"] = int(m.group(1)), int(m.group(2))
        if "HORDE_ONLY" in line:
            cur["side"] = "H"
        if "ALLIANCE_ONLY" in line:
            cur["side"] = "A"
        if "Sealed Journeyman" in line or line.strip().startswith("-- TODO: No Apprentice"):
            cur = None
    return writs


def tooltip(kind, i, loc):
    url = "https://nether.wowhead.com/forever/tooltip/%s/%d" % (kind, i)
    if loc != "enUS":
        url += "?" + urllib.parse.urlencode({"locale": loc})
    cpath = os.path.join(gd.CACHE, "tooltip", "forever", kind, "%d.%s.json" % (i, loc))
    data, _ = gd.fetch(url, cpath, 3 * 86400, soft404=True)
    try:
        return json.loads(data.decode("utf-8")) if data else None
    except ValueError:
        return None


def main(argv):
    emit = "--emit" in argv
    writs = parse(att_text())
    tiers = {1: 0, 2: 0, 3: 0}
    for w in writs:
        tiers[w["t"]] += 1
        for k in ("w", "p", "item", "n"):
            if w.get(k) is None:
                gd.die("writ %s (%s) has no %s in ATT" % (w["q"], w["title"], k))
        if w["p"] not in PROFS:
            gd.die("writ %s: unknown profession %s" % (w["q"], w["p"]))
    print("ATT %s: %d writs, Journeyman %d / Expert %d / Artisan %d" % (COMMIT[:7], len(writs), tiers[1], tiers[2],
                                                                        tiers[3]))
    if len(writs) != 150:
        gd.die("expected 150 writs (DB2 ItemSparse 264011-264160), got %d" % len(writs))
    for w in writs:
        old, new = PLACE_FIX.get(w.get("npc"), (None, None))
        if old and (w.get("x"), w.get("y")) == old:
            w["x"], w["y"] = new
            print("place of npc %d moved from the old map: %s -> %s" % (w["npc"], old, new))
    names, far = {}, []
    for w in writs:
        key = ("npc", w["npc"]) if w.get("npc") else (("object", w["obj"]) if w.get("obj") else None)
        if not key:
            continue
        if key in names:
            continue
        en = tooltip(key[0], key[1], "enUS")
        per = {"enUS": en and en.get("name")}
        for loc in LOCALES:
            j = tooltip(key[0], key[1], loc)
            nm = j and j.get("name")
            # "[Sos'mol]": Wowhead has no name in that language (the esMX rule of ForeverClassQuests_esMX.lua) -> none
            per[loc] = None if (nm and nm.startswith("[") and nm.endswith("]")) else nm
        names[key] = per
        # the place against Wowhead's spawns (any floor), within 1.0 map percent
        if en and en.get("map") and w.get("x") is not None:
            pts = [p for pts in (en["map"].get("coords") or {}).values() for p in pts]
            if pts and not any(abs(p[0] - w["x"]) <= 1.0 and abs(p[1] - w["y"]) <= 1.0 for p in pts):
                far.append("%s %d %s: ATT %.1f,%.1f, Wowhead %s" % (key[0], key[1], per["enUS"], w["x"], w["y"],
                                                                    " ".join("%s,%s" % (p[0], p[1]) for p in pts[:4])))
    nocust = [w for w in writs if not (w.get("npc") or w.get("obj"))]
    print("customers: %d with a name, %d writs without a customer in ATT" % (len(names), len(nocust)))
    print("places further than 1.0 from every Wowhead spawn: %d" % len(far))
    for f in far:
        print("   " + f)
    missing = [(k, l) for k, per in names.items() for l, v in per.items() if not v]
    print("names Wowhead did not give (or gave [bracketed]): %d  %s" % (len(missing), " ".join(
        sorted(set(l for _, l in missing)))))
    if not emit:
        print("(report only -- pass --emit to write %s)" % os.path.relpath(OUT, REPO))
        return
    lines = [
        "local _, ns = ...",
        "--[[",
        "\tForeverWritData.lua - WoW Forever 1.60.1: Craftsman's Writs. GENERATED by tools/forever_writs.py, do not edit.",
        "\tRob, 28 Nov 2026 (via Sparring 28-11): \"Ja, op A en B.\" (customer and place from AllTheThings; the reward",
        "\tline from Wowhead, said so in the line). One entry per writ ITEM (the one that starts the daily quest):",
        "\t  q = quest, p = profession key, t = 1 Journeyman / 2 Expert / 3 Artisan, item + n = what to make and how many,",
        "\t  npc (or obj for an object) = the customer, map/x/y = where (UiMap), side = A/H when only one faction can.",
        "\tNo npc and no obj = ATT does not know the customer yet (\"TODO: Wowhead doesn't list the customer yet\").",
        "\tSource: AllTheThings' Forever database, %s, commit %s." % (ATT_PATH, COMMIT),
        "\t  ATT took its customers and places from Wowhead (its commit messages): one source, not two.",
        "\t  Not ATT's: the place of npc %s (ATT has the old Classic map; tools/forever_frames.py, 27 Dec 2026)." % ", ".join(
            map(str, sorted(PLACE_FIX))),
        "\tCustomer names per language: Wowhead Forever npc/object tooltips (%s)." % ", ".join(LOCALES),
        "\tAllTheThings is MIT licensed:",
        "",
        "MIT License",
        "",
        "Copyright (c) 2026 AllTheThings WoW Addon",
        "",
        "Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated",
        "documentation files (the \"Software\"), to deal in the Software without restriction, including without",
        "limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the",
        "Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:",
        "",
        "The above copyright notice and this permission notice shall be included in all copies or substantial portions",
        "of the Software.",
        "",
        "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED",
        "TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE",
        "AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF",
        "CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS",
        "IN THE SOFTWARE.",
        "]]",
        "if not ns.IS_FOREVER then",
        "\treturn",
        "end",
        "ns.FOREVER_WRITS = {",
    ]

    def num(v):
        return ("%.1f" % v).rstrip("0").rstrip(".")
    for w in sorted(writs, key=lambda w: w["w"]):
        parts = ["q = %d" % w["q"], 'p = "%s"' % w["p"], "t = %d" % w["t"], "item = %d" % w["item"], "n = %d" % w["n"]]
        if w.get("npc"):
            parts.append("npc = %d" % w["npc"])
        if w.get("obj"):
            parts.append("obj = %d" % w["obj"])
        if w.get("x") is not None:
            parts += ["map = %d" % w["map"], "x = %s" % num(w["x"]), "y = %s" % num(w["y"])]
        if w.get("side"):
            parts.append('side = "%s"' % w["side"])
        lines.append("\t[%d] = { %s }, -- %s" % (w["w"], ", ".join(parts), w["title"]))
    lines.append("}")
    lines.append("-- Customer names: [npc] or [-object] = { enUS = ..., <locale> = ... } (only names that differ from enUS).")
    lines.append("ns.FOREVER_WRIT_NAMES = {")
    for key in sorted(names, key=lambda k: (k[0], k[1])):
        per = names[key]
        en = per.get("enUS") or ""
        extra = ["%s = %s" % (l, json.dumps(per[l], ensure_ascii=False)) for l in LOCALES if per.get(l) and per[l] != en]
        idx = key[1] if key[0] == "npc" else -key[1]
        lines.append("\t[%d] = { enUS = %s%s }," % (idx, json.dumps(en, ensure_ascii=False),
                                                     (", " + ", ".join(extra)) if extra else ""))
    lines.append("}")
    lines.append("-- The Sealed Writs (open one = a random writ of that tier), DB2 ItemSparse 1.60.1.71139.")
    lines.append("ns.FOREVER_WRIT_SEALED = { [262888] = 1, [262889] = 2, [262890] = 3 }")
    lines.append("")
    gd.write_atomic(OUT, "\n".join(lines).encode("utf-8"))
    print("written %s (%d writs, %d names)" % (os.path.relpath(OUT, REPO), len(writs), len(names)))


if __name__ == "__main__":
    main(sys.argv[1:])
