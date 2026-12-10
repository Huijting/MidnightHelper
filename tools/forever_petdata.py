"""
forever_petdata.py -- build Modules/ForeverPetData.lua: every Beast Training "teach" spell of WoW Forever, with the pet
ability it teaches, the pet level it needs, its training-point cost, which pet families can learn it, and where the
hunter gets it (pet trainer or taming).

10 Dec 2026 (Rob via Sparring 10-12: pet line step 2, "kan nu aanleren: X rang R (N TP)" or the next step).
Only Blizzard data (wago.tools DB2 of the newest Forever build). MEASURED on build 1.60.1.71346, 10 Dec 2026:
- Teach spells = SkillLineAbility rows with SkillLine 261 (Beast Training). Spell 5149 itself is left out.
- The pet ability = SpellEffect of the teach spell with Effect 36 (learn spell): EffectTriggerSpell
  (e.g. 1853 -> 2649 Growl, 2980 -> 16827 Claw, 1747 -> 1742 Cower).
- Pet level needed = SpellLevels.SpellLevel of the TEACH spell (4195 = 10, 4196 = 12, 4197 = 18: Great Stamina).
- Training-point cost = SkillLineAbility.CharacterPoints_1 on the PET spell's family row (Cower 1742 = 8, Claw 16827
  = 1, Growl 2649 = 0). CharacterPoints_0 is 0 on these rows.
- Families: the pet spell's SkillLineAbility rows; SkillLine 270 = every hunter family (CreatureFamily.SkillLine_1 =
  270), any other = CreatureFamily.SkillLine_0 (Cat = family 2, skill line 209).
- AcquireMethod 1 on the teach row = the hunter has it from the start (Growl 1 and 2).
NOT in DB2 (server data): which ranks the pet trainer sells. Design (Sparring 10-12, wiki + research A/B): the pet
trainer sells Growl, Great Stamina, Natural Armor and the five resistances; everything else comes from taming a beast
that knows it. TRAINER below is that list, by English pet-spell name.
Run: `run forever_petdata` (dry) / `run forever_petdata --write`.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gamedata as gd  # noqa: E402

import csv  # noqa: E402
import io  # noqa: E402
import urllib.parse  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, "Modules", "ForeverPetData.lua")
BEAST_TRAINING_LINE = "261"
BEAST_TRAINING_SPELL = "5149"
ALL_FAMILIES_LINE = "270"
TRAINER = {"Growl", "Great Stamina", "Natural Armor", "Arcane Resistance", "Fire Resistance", "Frost Resistance",
           "Nature Resistance", "Shadow Resistance"}
# Forever-new pet skills: left out until measured in the game (design Sparring 10-12). In DB2 most have pet level 1 and
# 0 training points on every rank (measured 10 Dec), which cannot be what the Beast Training window asks.
SKIP = {"Swipe", "Dismember", "Web", "Tendon Rip", "Dust Cloud", "Lava Breath", "Pinch", "Thunderstomp", "Mine!",
        "Savage Rend", "Trickster's Dance"}


def table(name, build):
    url = "https://wago.tools/db2/%s/csv?%s" % (name, urllib.parse.urlencode({"build": build}))
    data, _ = gd.fetch(url, os.path.join(gd.CACHE, "db2", build, "%s.enUS.csv" % name), None)
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig", "replace"))))


def table_loc(name, build, locale):
    q = {"build": build}
    if locale != "enUS":
        q["locale"] = locale
    url = "https://wago.tools/db2/%s/csv?%s" % (name, urllib.parse.urlencode(q))
    data, _ = gd.fetch(url, os.path.join(gd.CACHE, "db2", build, "%s.%s.csv" % (name, locale)), None)
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig", "replace"))))


# UnitCreatureFamily("pet") gives the family NAME in the client's language; this maps it back to the family id.
LOCALES = ("enUS", "deDE", "frFR", "esES", "esMX", "ptBR", "itIT", "ruRU", "koKR", "zhCN", "zhTW")


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main(argv):
    write = "--write" in argv
    build = gd.latest_build(gd.PRODUCT["forever"])
    sla = table("SkillLineAbility", build)
    effects = table("SpellEffect", build)
    levels = {r["SpellID"]: r for r in table("SpellLevels", build) if r.get("DifficultyID", "0") == "0"}
    names = {r["ID"]: r["Name_lang"] for r in table("SpellName", build)}
    spell = {r["ID"]: r for r in table("Spell", build)}
    fams = table("CreatureFamily", build)

    hunter_fams = sorted(int(f["ID"]) for f in fams if f["SkillLine_1"] == ALL_FAMILIES_LINE)
    line_to_fam = {}
    for f in fams:
        if f["SkillLine_1"] == ALL_FAMILIES_LINE:
            line_to_fam.setdefault(f["SkillLine_0"], []).append(int(f["ID"]))

    learn = {}
    for e in effects:
        if e["Effect"] == "36" and e["EffectTriggerSpell"] not in ("", "0"):
            learn.setdefault(e["SpellID"], e["EffectTriggerSpell"])

    by_spell = {}
    for r in sla:
        by_spell.setdefault(r["Spell"], []).append(r)

    rows, problems = [], []
    for r in sla:
        if r["SkillLine"] != BEAST_TRAINING_LINE or r["Spell"] == BEAST_TRAINING_SPELL:
            continue
        t = r["Spell"]
        p = learn.get(t)
        if not p:
            problems.append("%s %s: no learn-spell effect" % (t, names.get(t, "?")))
            continue
        lvl = levels.get(t, {}).get("SpellLevel")
        if lvl in (None, ""):
            problems.append("%s %s: no SpellLevels row" % (t, names.get(t, "?")))
            continue
        fam_rows = [x for x in by_spell.get(p, []) if x["SkillLine"] == ALL_FAMILIES_LINE or x["SkillLine"] in line_to_fam]
        if not fam_rows:
            problems.append("%s -> %s %s: pet spell on no hunter family line" % (t, p, names.get(p, "?")))
            continue
        tps = sorted({int(x["CharacterPoints_1"] or 0) for x in fam_rows})
        if len(tps) > 1:
            problems.append("%s -> %s %s: different costs per family %s (highest used)" % (t, p, names.get(p, "?"), tps))
        if any(x["SkillLine"] == ALL_FAMILIES_LINE for x in fam_rows):
            fam = None
        else:
            fam = sorted({f for x in fam_rows for f in line_to_fam[x["SkillLine"]]})
        sub = (spell.get(p, {}).get("NameSubtext_lang") or spell.get(t, {}).get("NameSubtext_lang") or "")
        m = re.search(r"(\d+)", sub)
        rank = int(m.group(1)) if m else 0
        name = names.get(p, "?")
        if name in SKIP:
            continue
        rows.append({"t": int(t), "p": int(p), "lvl": int(lvl), "tp": tps[-1], "fam": fam, "name": name,
                     "rank": rank, "src": "trainer" if name in TRAINER else "tame",
                     "auto": r["AcquireMethod"] == "1"})

    # Rank 0 = no "Rank N" subtext: number them by level within the same ability.
    by_name = {}
    for x in rows:
        by_name.setdefault(x["name"], []).append(x)
    for lst in by_name.values():
        lst.sort(key=lambda x: (x["lvl"], x["tp"], x["t"]))
        if any(x["rank"] == 0 for x in lst):
            for i, x in enumerate(lst, 1):
                x["rank"] = i
    rows.sort(key=lambda x: (x["name"], x["rank"]))

    out = ["-- GENERATED by tools/forever_petdata.py from Blizzard data (wago.tools DB2, Forever build %s)." % build,
           "-- Do not edit by hand: run `run forever_petdata --write`.",
           "-- t = Beast Training teach spell, p = pet spell it teaches, lvl = pet level needed, tp = training points,",
           "-- fam = pet families that can learn it (nil = every hunter family), src = trainer | tame, auto = known from",
           "-- the start. name = English name, only for reading this file (the game shows its own).",
           "local _, ns = ...",
           "if not ns.IS_FOREVER then",
           "\treturn",
           "end",
           "ns.FOREVER_PET_HUNTER_FAMILIES = { %s }" % ", ".join(str(f) for f in hunter_fams),
           "-- Family name as the client says it (UnitCreatureFamily) -> family id, every client language.",
           "ns.FOREVER_PET_FAMILY_BY_NAME = {"]
    by_name_fam = {}
    hunter_set = set(hunter_fams)
    for loc in LOCALES:
        for f in table_loc("CreatureFamily", build, loc):
            fid = int(f["ID"])
            n = (f.get("Name_lang") or "").strip()
            if fid in hunter_set and n:
                if n in by_name_fam and by_name_fam[n] != fid:
                    problems.append("family name %r is %d and %d" % (n, by_name_fam[n], fid))
                by_name_fam.setdefault(n, fid)
    for n in sorted(by_name_fam):
        out.append("\t[%s] = %d," % (lua_str(n), by_name_fam[n]))
    out += ["}", "ns.FOREVER_PET_TEACH = {"]
    for x in rows:
        fam = "nil" if x["fam"] is None else "{ %s }" % ", ".join(str(f) for f in x["fam"])
        out.append("\t{ t = %d, p = %d, lvl = %d, tp = %d, rank = %d, src = %s,%s fam = %s, name = %s }," % (
            x["t"], x["p"], x["lvl"], x["tp"], x["rank"], lua_str(x["src"]), " auto = true," if x["auto"] else "",
            fam, lua_str(x["name"])))
    out.append("}")
    text = "\n".join(out) + "\n"

    print("Forever build %s: %d teach spells, %d abilities, %d problems" % (build, len(rows), len(by_name), len(problems)))
    for pr in problems:
        print("  problem: " + pr)
    for n in sorted(by_name):
        lst = by_name[n]
        print("  %-22s %-7s %s" % (n, lst[0]["src"], "  ".join("R%d L%d %dTP" % (x["rank"], x["lvl"], x["tp"]) for x in lst)))
    if write:
        tmp = OUT + ".tmp"
        with io.open(tmp, "w", encoding="utf-8", newline="") as f:
            f.write(text)
        os.replace(tmp, OUT)
        print("written: " + OUT)
    else:
        print("dry run (add --write to write %s)" % OUT)


if __name__ == "__main__":
    main(sys.argv[1:])
