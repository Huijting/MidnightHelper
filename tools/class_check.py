# -*- coding: utf-8 -*-
"""The Forever class checker: every class / direction / level / layout of "What to press", against Blizzard's data.

Rob, 30 Nov 2026, via Sparring 30-11: "Nu passen we elke keer dingen aan die ik aan het spelen ben, maar hoe doen we dat
met andere klasses die ik niet speel? … Anders dan moet ik echt alles gaan spelen" → plan → "Ja, jouw advies." (step 1:
checks 2, 4, 6 and 1 of the plan; 3 and 5 later). It only REPORTS. Nothing is changed by it.

Each check is a kind of mistake found by playing (30 Nov 2026), now looked for in every class:
  C1  the first step of the order costs something you do not have when a fight starts (Rage, combo points), and no line
      explains it and nothing before it gives Rage            DB2 SpellPower (PowerType 1 Rage in tenths, 4 combo points)
  C2  a "next swing" attack (Maul, Heroic Strike, Raptor Strike, Cleave …) in the order without a line that says it lands
      on your next swing                                        DB2 SpellMisc Attributes_0 bit 0x4
  C4  a macro that changes form / stance / stealth and then reads a form condition in the same press (the /cancelform
      bug: Rob measured "T1 0 0"), or a castsequence into a form without "!"                text of the macros only
  C6  a "Spell (**Key**)" on the panel whose key's macro does not cast that spell                text of the macros only
  C8  a spell cast from range right after Prowl/Stealth in the order (Prowl -> Faerie Fire, Rob GEMETEN 30 Nov: it breaks
      Prowl before any opener)                       DB2 SpellMisc RangeIndex (2 = melee) and Attributes_1 0x20
  C9  combo-point builders in the rows and no finisher, while you know one (Rob's Cat 20: Claw, Rip known, no Rip)
                                                     DB2 SpellEffect 30/MiscValue 4, SpellPower type 4
  C10 a spell in a role's Simple order that comes later than the role starts, without "from N" (or another N)
                                                     trainer list + tools/forever_spellsource_data.lua
  C7  for a player who has not done the class quests yet, MH picks a role whose form/stance you do not know and does not
      name the class quest (30 Nov 2026: Rob's Druid at 20 without the Cat quest)   the same screen, only trainer spells
Every DB2 check first proves itself on spells that are sure to be in and out (positive and negative control). A failed
control = that check says nothing ("control broken"), never a silent pass.

Usage (front door):  run class_check            report (FOUT = a real mistake of a known kind, NAKIJKEN = look at it)
                     run class_check --keep     also keep the raw dump (tools' cache folder) for reading
"""
import io
import os
import re
import shutil
import subprocess
import sys
from collections import OrderedDict, defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import gamedata as gd  # noqa: E402
import forever_reagents as fr  # noqa: E402

LUA_DEFAULT = r"C:\Users\RobHu\AppData\Local\Programs\Lua\bin\lua.exe"
# 30 Dec 2026: a file of its own per run. MEASURED: two runs writing the same file mix the classes' screens and give
# false FOUT lines (a Warrior panel with Druid keys, just before the 6.3.0 tag). --keep keeps the old fixed name.
DUMP = os.path.join(gd.CACHE, "class_check_dump.txt" if "--keep" in sys.argv
                    else "class_check_dump_%d.txt" % os.getpid())

# Numbers / cases that are right on purpose, with the reason. Printed, never silently dropped.
# key: (check, class, English spell name)
IGNORE = {
    # 30 Nov 2026 (Hunter check T2, both rounds GEMETEN): the talent tree says 25 (TraitCond 42836, after Deterrence),
    # SpellLevels and Wowhead say 30; the text says "from 25 or 30 (the sources differ)" on purpose. The checker
    # simulates no talents (open gap), so it only sees 30.
    ("C10", "HUNTER", "Counterattack"): "talent tree 25 vs SpellLevels 30; the text names both on purpose",
    # Druid check ronde B (30 Nov 2026, GEMETEN): Lacerate is a Feral talent, 15 points = level 25 (TraitCond); the
    # trainer/SpellLevels row says 34. The checker simulates no talents (open gap), so it only sees 34.
    ("C10", "DRUID", "Lacerate"): "talent at 25 (TraitCond 15 points); the checker sees only the trainer/SpellLevels 34",
    # 30 Nov 2026 (GEMETEN, bouwchat): Mana Tide Totem 16190 is a Restoration talent, TraitCond 42810 = 15 points
    # (tree 1082) = level 25; SpellLevels 17354 (rank 2, trainer) = 38. The text's "from 25" is right.
    ("C10", "SHAMAN", "Mana Tide Totem"): "talent at 25 (TraitCond 42810, 15 points); rank 2 at the trainer is 38",
    # 11 Dec 2026 (Bouwchat 11-12 (3), C10 sweep): Insect Swarm is a Balance talent, tier 4 = 25 (tree GEMETEN in
    # docs/forever/DRUID_ROLES_2026-11-16.md line 117; DB2 SpellLevels says "requires 20"). The text's 25 follows MH's
    # rule "talent levels are the earliest", like Lacerate.
    ("C10", "DRUID", "Insect Swarm"): "talent tier 4 = 25 (DRUID_ROLES doc); SpellLevels says 20",
}
# 11 Dec 2026 (Bouwchat 11-12 (3), C10 sweep): names in a SIDE REMARK of one role's Simple order, not a step of it. Key:
# (check, class, role title prefix, English spell name). Only that role; the class's other roles are still checked.
IGNORE_ROLE = {
    ("C10", "HUNTER", "Survival", "Aimed Shot"): "side remark: Strider Kick shares a cooldown with it",
    ("C10", "HUNTER", "Survival", "Multi-Shot"): "side remark: Strider Kick shares a cooldown with it",
    ("C10", "ROGUE", "Subtlety", "Evasion"): "side remark: Preparation (from 30) makes it ready again",
    # 30 Dec 2026: the text names the levels in words ("level 8 to 11" / "level 8 to 13", ORDER_UNTIL), no "from 8"
    ("C10", "MAGE", "Fire", "Arcane Missiles"): "the text says 'level 8 to 11' (a step only then)",
    ("C10", "MAGE", "Frost", "Arcane Missiles"): "the text says 'level 8 to 13' (a step only then)",
}

# Spells that give Rage at once: a Rage step after one of these is fine (Enrage, GEMETEN ronde B 30 Nov; Bloodrage and
# Charge: their own tooltips, AFGELEID until a control measures them).
RAGE_GIVERS = {"Enrage", "Bloodrage", "Charge"}
# Form / stance / stealth spells (English names), for C4.
FORMS = ["Bear Form", "Dire Bear Form", "Cat Form", "Travel Form", "Aquatic Form", "Moonkin Form", "Battle Stance",
         "Defensive Stance", "Berserker Stance", "Stealth", "Prowl", "Shadowform", "Ghost Wolf"]
COND = re.compile(r"\[[^\]]*(bonusbar|stance|form|stealth)[^\]]*\]")


def lua_exe():
    return shutil.which("lua") or shutil.which("lua5.1") or (LUA_DEFAULT if os.path.isfile(LUA_DEFAULT) else None)


def dump():
    exe = lua_exe()
    if not exe:
        gd.die("no Lua found (PATH or %s)" % LUA_DEFAULT)
    os.makedirs(os.path.dirname(DUMP), exist_ok=True)
    r = subprocess.run([exe, os.path.join(HERE, "class_check_dump.lua"), ROOT.replace("\\", "/") + "/", DUMP],
                       capture_output=True)
    out = (r.stdout + r.stderr).decode("utf-8", "replace").strip()
    if r.returncode != 0:
        gd.die("dump failed: " + out)
    print("dump: " + out)
    ids, screens, cur = {}, [], None
    roles = []
    with io.open(DUMP, encoding="utf-8") as f:
        for line in f:
            p = line.rstrip("\n").split("\t")
            t = p[0]
            if t == "I":
                ids[p[1]] = [int(x) for x in p[2].split(",") if x]
            elif t == "R":  # 30 Nov 2026 (step 2, C10): a role text
                roles.append({"cls": p[1], "band": int(p[2]), "from": int(p[3]), "title": p[4],
                              "body": p[5].replace(" || ", "\n")})
            elif t == "N":  # 30 Nov 2026 (step 2, C9): spells known on this screen
                cur["known"] = set(x for x in p[1].split(",") if x)
            elif t == "F":  # 30 Nov 2026: the same screen just after levelling, before the trainer
                cur["fresh"] = {"lay": cur["lay"] + " vers", "cls": cur["cls"], "band": cur["band"], "lv": cur["lv"],
                                "seq": [], "seq2": [], "keep": [], "situ": [], "known": set(), "dropped": int(p[1])}
            elif t == "FQ":
                cur["fresh"]["seq"].append({"en": p[2], "code": p[3], "label": p[4]})
            elif t == "FP":
                cur["fresh"]["seq2"].append({"en": p[2], "code": p[3], "label": p[4]})
            elif t == "FK":
                cur["fresh"]["keep"].append({"en": p[1], "code": p[2]})
            elif t == "FU":
                cur["fresh"]["situ"].append({"text": p[1], "ens": []})
            elif t == "FN":
                cur["fresh"]["known"] = set(x for x in p[1].split(",") if x)
            elif t == "S":
                cur = {"lay": p[1], "cls": p[2], "band": int(p[3]), "lv": int(p[4]), "seq": [], "keep": [], "situ": [],
                       "seq2": [], "tips": {}, "macro": {}, "text": "", "err": None}
                screens.append(cur)
            elif t == "Q":
                cur["seq"].append({"en": p[2], "code": p[3], "label": p[4]})
            elif t == "P":  # 30 Nov 2026: the "N or more enemies" row
                cur["seq2"].append({"en": p[2], "code": p[3], "label": p[4]})
            elif t == "T":  # 30 Nov 2026 (klus 9): an icon's tooltip note in the order rows
                cur["tips"][p[1]] = p[2]
            elif t == "W":  # 30 Nov 2026 (C7): the same screen without one class-quest form
                cur.setdefault("nq", []).append({"removed": p[1], "form": p[2], "known": p[3] == "1",
                                                 "cq": p[4] == "1", "alt": p[5] == "1", "avail": p[6] == "1"})
            elif t == "K":
                cur["keep"].append({"en": p[1], "code": p[2]})
            elif t == "U":
                cur["situ"].append({"text": p[1], "ens": [x for x in p[2].split(",") if x]})
            elif t == "M":
                cur["macro"][p[1]] = p[2]
            elif t == "X":
                cur["text"] = p[1]
            elif t == "E":
                cur["err"] = p[1]
    return ids, screens, roles


def db2(build):
    power = defaultdict(list)  # spell -> [(type, cost)]
    for r in fr.rows(build, "SpellPower"):
        power[fr.I(r["SpellID"])].append((fr.I(r["PowerType"]), fr.I(r["ManaCost"])))
    attr0, attr1, rng = {}, {}, {}
    for r in fr.rows(build, "SpellMisc"):
        sid = fr.I(r["SpellID"])
        attr0[sid], attr1[sid], rng[sid] = fr.I(r["Attributes_0"]), fr.I(r["Attributes_1"]), fr.I(r["RangeIndex"])
    # 30 Nov 2026 (step 2, C9): a builder gives combo points (Effect 30 Energize, MiscValue 4 = combo points; GEMETEN
    # Claw 1082: 30/4/1, Enrage 5229: 30/1 = Rage)
    builder = set()
    for r in fr.rows(build, "SpellEffect"):
        if fr.I(r["Effect"]) == 30 and fr.I(r["EffectMiscValue_0"]) == 4:
            builder.add(fr.I(r["SpellID"]))
    return power, attr0, attr1, rng, builder


def first_id(ids, en):
    lst = ids.get(en) or []
    return lst[0] if lst else None


class Report:
    def __init__(self):
        self.items = OrderedDict()  # (kind, check, cls, band, lay, msg) -> levels

    def add(self, kind, check, s, msg):
        key = (kind, check, s["cls"], s["band"], s["lay"], msg)
        self.items.setdefault(key, []).append(s["lv"])

    @staticmethod
    def ranges(lvs):
        lvs = sorted(set(lvs))
        out, a = [], lvs[0]
        for i in range(1, len(lvs) + 1):
            if i == len(lvs) or lvs[i] != lvs[i - 1] + 1:
                out.append("%d" % a if a == lvs[i - 1] else "%d-%d" % (a, lvs[i - 1]))
                if i < len(lvs):
                    a = lvs[i]
        return ",".join(out)

    def show(self):
        by = defaultdict(list)
        for (kind, check, cls, band, lay, msg), lvs in self.items.items():
            by[cls].append((kind, check, band, lay, msg, lvs))
        n = {"FOUT": 0, "NAKIJKEN": 0}
        for cls in sorted(by):
            print("\n== %s" % cls)
            for kind, check, band, lay, msg, lvs in sorted(by[cls], key=lambda x: (x[0] != "FOUT", x[1], x[2], x[3])):
                n[kind] += 1
                print("  %-8s %s  richting %d  %-4s  level %s: %s" % (kind, check, band, lay, self.ranges(lvs), msg))
        return n


def main():
    b = gd.latest_build("wowf")
    print("forever build %s" % b)
    ids, screens, roles = dump()
    power, attr0, attr1, rng, builder = db2(b)
    rep = Report()
    errs = [s for s in screens if s["err"]]
    print("screens %d, panel errors %d" % (len(screens), len(errs)))
    for s in errs[:5]:
        print("  ERROR %s %s %d %d: %s" % (s["lay"], s["cls"], s["band"], s["lv"], s["err"][:160]))

    def rage(en):
        sid = first_id(ids, en)
        return sid and any(t == 1 and c > 0 for t, c in power.get(sid, []))

    def combo(en):
        sid = first_id(ids, en)
        return sid and any(t == 4 for t, c in power.get(sid, []))

    def nextswing(en):
        sid = first_id(ids, en)
        return sid is not None and bool(attr0.get(sid, 0) & 0x4)

    # ---- controls (GEMETEN 30 Nov 2026: Maul 6807 Rage 150 + bit 0x4; Eviscerate 2098 a combo-point row; Wrath 5176,
    # Sinister Strike 1752 neither)
    ctl = {
        "C1 rage": rage("Maul") and not rage("Wrath"),
        "C1 combo": combo("Eviscerate") and not combo("Sinister Strike"),
        "C2": nextswing("Maul") and nextswing("Heroic Strike") and not nextswing("Wrath"),
    }
    synth_bad = "#showtooltip | /cancelform [bonusbar:3] | /cast [bonusbar:3,@player] Rejuvenation; Healing Touch"
    synth_ok = "#showtooltip | /cast [bonusbar:3,@player] Rejuvenation; [nobonusbar:1/2/3] Healing Touch"

    def c4(body):
        lines = [l.strip() for l in body.split(" | ")]
        changed = False
        for l in lines:
            if changed and COND.search(l):
                return "after a form/stance change in the same press it reads %s" % COND.search(l).group(0)
            if l.startswith("/cancelform") or l.startswith("/cancelaura"):
                changed = True
            m = re.match(r"/cast(?:sequence)?\s+(?:\[[^\]]*\]\s*)?(?:reset=\S+\s+)?(.*)$", l)
            if m:
                for part in re.split(r"[;,]", m.group(1)):
                    name = re.sub(r"^\s*(\[[^\]]*\]\s*)*", "", part).strip()
                    if l.startswith("/castsequence") and name.lstrip("!") in FORMS and not name.startswith("!"):
                        return "castsequence into %s without \"!\" (a press while in it switches it off)" % name
                    if name.lstrip("!") in FORMS and l.startswith("/cast ") and len(lines) > lines.index(l) + 1:
                        changed = True
        return None

    ctl["C4"] = c4(synth_bad) is not None and c4(synth_ok) is None
    # C6 is a plain "does the key's macro name the spell" test: proven on one pair that is in and one that is not.
    ctl["C6"] = ("Maul" in "#showtooltip | /cast [bonusbar:3] Maul; Wrath") and not ("Maul" in "#showtooltip | /cast Wrath")
    # C7 (30 Nov 2026, Rob's Druid at 20 without the Cat class quest: the Cat order with only Faerie Fire left): for a
    # player who has not done the class quests, MH picks a role whose form/stance you do not know yet, and the panel does
    # not name the class quest that gives it. (A first version looked for an EMPTY row and missed Rob's case: Faerie Fire
    # stayed. Proven by switching the fix off.) Control: the no-quest run must really differ somewhere, and the rule must
    # fire on a made-up bad screen and not on good ones.
    def c7(v):
        """None, or why: the picked role's form is unknown and (another reached role's form IS known, or the panel
        does not name the class quest)."""
        if v["form"] == "-" or v["known"]:
            return None
        if v["alt"]:
            return "MH picks the %s role while you have the form of another role of this direction" % v["form"]
        # a form nobody can have yet at this level (Fury 20-29: Berserker Stance comes at 30) has no quest to name
        if not v["cq"] and v.get("avail", True):
            return "MH picks the %s role and does not name the class quest for its form" % v["form"]
        return None

    # ---- step 2 (30 Nov 2026, Rob: "Doen we 1, 2 en 3 tot level 60"): C8, C9, C10
    def anyid(en, test):
        return any(test(i) for i in ids.get(en, []))

    def is_builder(en):
        return anyid(en, lambda i: i in builder)

    def is_spender(en):
        return anyid(en, lambda i: any(t == 4 for t, c in power.get(i, [])))

    def ranged(en):  # cast from range (not RangeIndex 2 = melee) and not "does not break stealth" (Attributes_1 0x20)
        i = first_id(ids, en)
        return i is not None and rng.get(i, 2) != 2 and not (attr1.get(i, 0) & 0x20)

    STEALTH = {"Prowl", "Stealth"}

    def c8(seq_en):
        for a, b2 in zip(seq_en, seq_en[1:]):
            if a in STEALTH and ranged(b2):
                return "%s right after %s: cast from range, it breaks %s before any opener (Rob GEMETEN for Faerie " \
                       "Fire)" % (b2, a, a)
        return None

    # earliest level per spell name and class: trainer list, auto, quest (tools/forever_spellsource_data.lua)
    import forever_spellsource as fss
    tr = fss.trainer_ids()
    src = defaultdict(dict)
    try:
        t = io.open(fss.OUT, encoding="utf-8").read()
        for blk in re.finditer(r"\t([A-Z]+) = \{\n\t\tauto = \{([^}]*)\},\n\t\tquest = \{([^}]*)\}", t):
            for part in (blk.group(2), blk.group(3)):
                for sid, lv in re.findall(r"\[(\d+)\] = (\d+)", part):
                    src[blk.group(1)][int(sid)] = int(lv)
    except OSError:
        print("  C10: no spell source file (run forever_spellsource --write)")

    splv = {}
    for r in fr.rows(b, "SpellLevels"):
        splv.setdefault(fr.I(r["SpellID"]), fr.I(r["BaseLevel"]) or fr.I(r["SpellLevel"]))

    def earliest(en, cls):
        lv = [tr.get(cls, {}).get(i) for i in ids.get(en, [])] + [src[cls].get(i) for i in ids.get(en, [])]
        lv = [x for x in lv if x]
        if not lv:
            return None  # not this class's spell
        # rank 1 from a talent (Mortal Strike 12294): not in the trainer list or the source, only its higher ranks are;
        # then rank 1's own DB2 level (SpellLevels), when it has one
        r1 = (ids.get(en) or [None])[0]
        if r1 and r1 not in tr.get(cls, {}) and r1 not in src[cls] and splv.get(r1, 0) > 1:
            lv.append(splv[r1])
        return min(lv)

    ctl["C8"] = ranged("Faerie Fire") and not ranged("Claw") and c8(["Prowl", "Faerie Fire"]) is not None \
        and c8(["Prowl", "Claw"]) is None
    ctl["C9"] = is_builder("Claw") and is_builder("Sinister Strike") and not is_builder("Wrath") \
        and is_spender("Rip") and is_spender("Eviscerate") and not is_spender("Claw")
    ctl["C10"] = earliest("Rake", "DRUID") == 24 and earliest("Claw", "DRUID") == 20 and \
        earliest("Wrath", "DRUID") == 1 and earliest("Wrath", "WARRIOR") is None
    print("  C10 talent rank 1: Mortal Strike earliest %s (talent 40 expected)" % earliest("Mortal Strike", "WARRIOR"))
    variants = sum(len(s.get("nq", [])) for s in screens)
    ctl["C7"] = variants > 0 and bool(c7({"form": "cat", "known": False, "cq": True, "alt": True})) \
        and bool(c7({"form": "cat", "known": False, "cq": False, "alt": False})) \
        and not c7({"form": "bear", "known": False, "cq": True, "alt": False}) \
        and not c7({"form": "bear", "known": True, "cq": False, "alt": True}) \
        and not c7({"form": "berserker", "known": False, "cq": False, "alt": False, "avail": False})
    print("  C7: %d screen variants without one class-quest form" % variants)
    for k, v in ctl.items():
        print("  control %-9s -> %s" % (k, "OK" if v else "FAIL (this check says nothing)"))

    label_pat = re.compile(r"([A-Z][A-Za-z' :-]+?) \(\*\*([^*]+)\*\*\)")
    c6_checked = 0
    for s in screens:
        if s["err"]:
            continue
        cls = s["cls"]
        seq = s["seq"]
        situ_text = " ".join(u["text"] for u in s["situ"])
        # C1: first step needs Rage / combo points
        if seq and ctl["C1 rage"] and ctl["C1 combo"]:
            first = seq[0]["en"]
            before = {k["en"] for k in s["keep"]}
            explained = "No Rage yet?" in situ_text
            if rage(first) and not explained and not (before & RAGE_GIVERS) and ("C1", cls, first) not in IGNORE:
                rep.add("FOUT", "C1", s, "first step %s costs Rage (SpellPower, type 1) and a fight starts with 0; "
                        "no line explains it and nothing before it gives Rage" % first)
            # NAKIJKEN, not FOUT: a "Keep on" spell that costs Rage — out of a fight you have 0 (ronde B, 30 Nov: Rage runs
            # away outside a fight), so "switch it on before" cannot work; in a fight it can.
            for k in s["keep"]:
                # explained when the Keep-on line carries the note (FHOWTO_EARLY_KEEP_RAGE, 30 Nov 2026)
                said = "costs Rage" in s["text"]
                if rage(k["en"]) and not said and ("C1", cls, k["en"]) not in IGNORE:
                    rep.add("NAKIJKEN", "C1", s, "Keep on: %s costs Rage, and out of a fight you have 0 — "
                            "the line reads as 'before the fight'" % k["en"])
            if combo(first) and ("C1", cls, first) not in IGNORE:
                rep.add("FOUT", "C1", s, "first step %s needs combo points (SpellPower type 4) and a fight starts "
                        "with 0" % first)
        # C2: next-swing attack without a "next swing" line. 30 Nov 2026 (klus 9, Rob: "Uiteraard volg ik je advies
        # weer."): the explanation moved into the icon's tooltip, which counts as explained; both order rows are checked.
        if ctl["C2"]:
            for k in seq + s["seq2"]:
                if nextswing(k["en"]) and ("C2", cls, k["en"]) not in IGNORE:
                    said = any(k["en"] in u["text"] and "next swing" in u["text"] for u in s["situ"]) or \
                        "next swing" in s["tips"].get(k["en"], "")
                    if not said:
                        rep.add("FOUT", "C2", s, "%s (%s) is a next-swing attack (SpellMisc bit 0x4) and no line "
                                "says it lands on your next swing" % (k["en"], k["label"]))
        # C8: a ranged cast right after Prowl/Stealth in the order row
        if ctl["C8"]:
            for row in (seq, s.get("seq2", [])):
                why = c8([k["en"] for k in row])
                if why and ("C8", cls, "") not in IGNORE:
                    rep.add("FOUT", "C8", s, why)
        # C9: combo builders in the rows, a spender you know, and no spender in the rows
        if ctl["C9"]:
            rows_en = [k["en"] for k in seq + s.get("seq2", [])]
            if any(is_builder(e) for e in rows_en) and not any(is_spender(e) for e in rows_en):
                known_sp = sorted(e for e in s.get("known", ()) if is_spender(e))
                if known_sp and ("C9", cls, "") not in IGNORE:
                    rep.add("FOUT", "C9", s, "builds combo points (%s) but no finisher in the row, while you know %s"
                            % (", ".join(e for e in rows_en if is_builder(e)), ", ".join(known_sp)))
        # 30 Nov 2026 (Sparring for Rob: "Ja op de extra variant zonder trainerbezoek"): C1, C8, C9 again on the same
        # screen just after levelling, before the trainer (layout "<lay> vers"; Rob's Druid at 20 without Shred)
        fs = s.get("fresh")
        if fs:
            fseq = fs["seq"]
            fsitu = " ".join(u["text"] for u in fs["situ"])
            if fseq and ctl["C1 rage"] and ctl["C1 combo"]:
                first = fseq[0]["en"]
                if rage(first) and "No Rage yet?" not in fsitu and not ({k["en"] for k in fs["keep"]} & RAGE_GIVERS) \
                        and ("C1", cls, first) not in IGNORE:
                    rep.add("FOUT", "C1", fs, "first step %s costs Rage and a fight starts with 0; no line explains it"
                            % first)
                if combo(first) and ("C1", cls, first) not in IGNORE:
                    rep.add("FOUT", "C1", fs, "first step %s needs combo points and a fight starts with 0" % first)
            if ctl["C8"]:
                for row in (fseq, fs["seq2"]):
                    why = c8([k["en"] for k in row])
                    if why and ("C8", cls, "") not in IGNORE:
                        rep.add("FOUT", "C8", fs, why)
            if ctl["C9"]:
                rows_en = [k["en"] for k in fseq + fs["seq2"]]
                if any(is_builder(e) for e in rows_en) and not any(is_spender(e) for e in rows_en):
                    known_sp = sorted(e for e in fs["known"] if is_spender(e))
                    if known_sp and ("C9", cls, "") not in IGNORE:
                        rep.add("FOUT", "C9", fs, "builds combo points (%s) but no finisher in the row, while you "
                                "know %s" % (", ".join(e for e in rows_en if is_builder(e)), ", ".join(known_sp)))
        # C7: empty order without the class-quest spells
        for v in s.get("nq", []) if ctl["C7"] else []:
            why = c7(v)
            if why and ("C7", cls, v["removed"]) not in IGNORE:
                rep.add("FOUT", "C7", s, "without %s (class quest): %s" % (v["removed"], why))
        # C4: macro reads a form condition after changing form
        if ctl["C4"]:
            for code, body in s["macro"].items():
                why = c4(body)
                if why:
                    rep.add("FOUT", "C4", s, "macro %s: %s  [%s]" % (code, why, body[:140]))
        # C6: "Spell (**Key**)" on the panel whose key does not cast it
        lab2code = {k["label"]: k["code"] for k in seq}
        for m in label_pat.finditer(s["text"]):
            # 30 Dec 2026: "Open with Garrote (1) instead" = the spell Garrote; only this lead-in goes off
            name, label = re.sub(r"^Open with ", "", m.group(1).strip()), m.group(2)
            code = lab2code.get(label) or label.upper()
            body = s["macro"].get(code)
            if body is None or not ctl["C6"]:
                continue
            c6_checked += 1
            if name not in body and ("C6", cls, name) not in IGNORE:
                rep.add("FOUT", "C6", s, "the panel says %s (%s), but key %s casts: %s" % (name, label, code, body[:120]))
    print("  C6 checked %d spell+key pairs" % c6_checked)
    # C10 (step 2, 30 Nov 2026): a spell in a role's "Simple order" that comes later than the role starts, without (or
    # with another) "from N". Names: every spell name, longest match wins ("Shield" inside "Shield Block" is not counted);
    # names of 3 letters too (Rip). The level: the first "from N"/"at N" after the name, before the next spell name.
    c10_checked = 0
    if ctl["C10"]:
        # 30 Nov 2026 (Warrior check T13): passive talents the texts name but ForeverSpellIds does not know. They only end
        # the span of the name before them ("Defensive Stance … With Vanguard (from 25)" is Vanguard's 25, not the stance's).
        # 11 Dec 2026: + Maelstrom Weapon ("Lightning Bolt at 5 stacks of Maelstrom Weapon (from 35)" is the talent's 35).
        # 30 Dec 2026: + Missile Barrage ("Arcane Missiles (3). Missile Barrage (from 15) lights up?" is the talent's 15).
        stop_words = {"Vanguard", "Bastion", "Improved Slam", "Tactical Mastery", "Eclipse", "Maelstrom Weapon", "Missile Barrage"}
        allnames = sorted(set(ids) | stop_words, key=len, reverse=True)
        for r in roles:
            m = re.search(r"\*\*Simple order[^\n]*\*\*\n(.*?)\n\*\*", r["body"], re.S)
            if not m:
                continue
            text = m.group(1)
            spots = []
            taken = [False] * len(text)
            for nm in allnames:
                for mm in re.finditer(r"(?<![A-Za-z])%s(?![A-Za-z])" % re.escape(nm), text):
                    a, z = mm.span()
                    if not any(taken[a:z]):
                        spots.append((a, z, nm))
                        for i in range(a, z):
                            taken[i] = True
            spots.sort()
            fake = {"lay": "text", "cls": r["cls"], "band": r["band"], "lv": r["from"]}
            # 11 Dec 2026 (Bouwchat 11-12 (3), C10 sweep): a name is judged ONCE per role, on the first "from N" any of its
            # mentions carries. Before, every mention was judged on its own, so a repeat in the same sentence ("pick
            # Lacerate and Primal Bite yourself", after "Primal Bite (**3**, from 40)") was reported as a missing level.
            # A LEAD-IN before the name counts too, but only as "it is not promised earlier": the sentence the name stands
            # in starts with "From N" ("6. From 20: Shadowburn", "From 34 that key is Explosive Trap"), or has "(from N):"
            # before it in that sentence ("Several enemies (from 14): …"). A lead-in N above the data is a condition of the step
            # (Searing Pain "From 25 (Demonic Brand)"), never reported; one below the data is a FOUT like any other.
            said_by_name, lead_by_name, seen_names = {}, {}, set()
            for j, (a, z, nm) in enumerate(spots):
                end = spots[j + 1][0] if j + 1 < len(spots) else len(text)
                line_end = text.find("\n", z)
                end = min(end, line_end if line_end >= 0 else len(text))
                # (?![\d%]): "at 20% health" is no level (Paladin check T10, 30 Nov 2026); "at 5 stacks" neither (11 Dec)
                m_said = re.search(r"\b(?:from|at)\s+(\d+)(?![\d%])(?!\s+stacks)", text[z:end])
                if m_said and nm not in said_by_name:
                    said_by_name[nm] = int(m_said.group(1))
                line_start = text.rfind("\n", 0, a) + 1
                before = text[line_start:a]
                sentence = re.split(r"[.!]\s+(?=[A-Z0-9])", before)[-1]
                m_lead = re.match(r"\s*(?:\d+\.\s*)?From\s+(\d+)\b", sentence) or \
                    re.search(r"\(from\s+(\d+)\):", sentence)
                # only on the name's FIRST mention: "Fire Blast (**5**) … From 25 each Fire Blast gives …" is Heating Up's 25
                if m_lead and nm not in seen_names:
                    lead_by_name[nm] = int(m_lead.group(1))
                seen_names.add(nm)
            judged = set()
            for j, (a, z, nm) in enumerate(spots):
                if nm in stop_words or nm in judged:
                    continue
                judged.add(nm)
                lv = earliest(nm, r["cls"])
                if lv is None:
                    continue  # not this class's spell (a pet's, an item, another class's name in a sentence)
                if any(k[0] == "C10" and k[1] == r["cls"] and r["title"].startswith(k[2]) and k[3] == nm
                       for k in IGNORE_ROLE):
                    continue
                c10_checked += 1
                said = said_by_name.get(nm)
                lead = lead_by_name.get(nm)
                if said is None and lead is not None:
                    if lead < lv and ("C10", r["cls"], nm) not in IGNORE:
                        rep.add("FOUT", "C10", fake, "%s: %s stands after 'From %d', but nobody has it before %d (data)"
                                % (r["title"], nm, lead, lv))
                    continue
                # FOUT = the text promises the spell EARLIER than anyone can have it; NAKIJKEN = no "from N" (the row
                # shows only what you know, so this is text hygiene) or a later N than the data
                if lv > r["from"] and said is None and ("C10", r["cls"], nm) not in IGNORE:
                    rep.add("NAKIJKEN", "C10", fake, "%s: %s comes at %d (data), the role starts at %d, the text says no "
                            "'from %d'" % (r["title"], nm, lv, r["from"], lv))
                elif said is not None and said < lv and ("C10", r["cls"], nm) not in IGNORE:
                    rep.add("FOUT", "C10", fake, "%s: %s says 'from %d', but nobody has it before %d (data)"
                            % (r["title"], nm, said, lv))
                elif said is not None and said > lv and ("C10", r["cls"], nm) not in IGNORE:
                    rep.add("NAKIJKEN", "C10", fake, "%s: %s says 'from %d', the data says %d" % (r["title"], nm, said, lv))
    print("  C10 checked %d spell names in the role orders" % c10_checked)
    for k, why in IGNORE.items():
        print("  on purpose %s: %s" % ("/".join(k), why))
    for k, why in IGNORE_ROLE.items():
        print("  on purpose %s: %s" % ("/".join(k), why))
    n = rep.show()
    print("\nRESULT: %d FOUT, %d NAKIJKEN (grouped by class/direction/layout; levels as ranges)" % (n["FOUT"], n["NAKIJKEN"]))
    if "--keep" not in sys.argv:
        try:
            os.remove(DUMP)
        except OSError:
            pass


if __name__ == "__main__":
    main()
