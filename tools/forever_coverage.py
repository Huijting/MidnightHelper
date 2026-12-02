# -*- coding: utf-8 -*-
"""Forever coverage: does Midnight Helper SAY something about every spell a character can have on level 1-60?

Rob, 2 Dec 2026, via Sparring 02-12: "Maar eigenlijk moeten we dat dus voor alles en voor iedereen hebben ... elke keer
ontdekken we weer kleine dingetjes nieuws die we dan weer compleet opnieuw moeten uitzoeken." -> "ik zeg ja".
Cause: a Troll Warrior saw Berserking on Shift-E and "What to press" said nowhere when to press it.

The universe (Blizzard's own data, DB2 wowf via wago.tools, the same cache as forever_spellsource.py):
  class   SkillLineAbility rows with this class's bit in ClassMask and no race mask (trainer, auto, quest, talent).
  race    SkillLineAbility rows with a race mask (racials); per playable Forever race, ClassMask -1/0 = every class.
  Left out on purpose, and counted (never silently): passive spells (SpellMisc Attributes_0 0x40: nothing to press),
  spells above level 60, Season-of-Discovery runes, riding, spec switch, transmog, languages, and the per-spell list in
  tools/forever_coverage_skip.json ("not needed", each with a reason).
Ranks are one spell (same English name).

Two questions per spell, in MH's own English texts:
  EXPLAINED  named (by English name or as a <S:id> token of any of its ranks) in Modules/ForeverHowToPlay.lua (this
             class's blocks of CLASSES, ROLES, PLANS + COMMON) or in an enUS FHOWTO_/FWIW_/FDONOW_/FTALENT_/FORDER_
             string, or for a racial in this race's FRACE_ strings. The key block tables (ForeverBlock_*) do NOT count:
             a key is not an explanation.
  PANEL      in what "What to press" builds its rows from: this class's ORDER_EXTRA, AOE_ORDER, KEEP_ALWAYS, KEEP_ONE
             and the "Simple order" parts of its CLASSES/ROLES text. (AFGELEID from the code; panel_dump shows the
             screens themselves.)
Controls in the same run (a coverage check that says "all fine" proves nothing without them):
  positive  Wrath (Druid) EXPLAINED+PANEL, Heroic Strike (Warrior) EXPLAINED+PANEL, Berserking (Troll) EXPLAINED via
            its <S:20554> token; negative  a name that is nowhere ("Zzz Made Up") is NOT explained.

Usage (front door):  run forever_coverage                  report to stdout
                     run forever_coverage --write          also docs/forever/DEKKING_GATEN.md + the lint baseline
                     run forever_coverage --lint           one summary line + new gaps vs tools/forever_coverage_baseline.json
"""
import io
import json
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
HOWTO = os.path.join(ROOT, "Modules", "ForeverHowToPlay.lua")
ENUS = os.path.join(ROOT, "Locales", "enUS.lua")
TRAINER = os.path.join(ROOT, "Modules", "ForeverTrainerData.lua")
SKIP = os.path.join(HERE, "forever_coverage_skip.json")
BASELINE = os.path.join(HERE, "forever_coverage_baseline.json")
REPORT = os.path.join(ROOT, "docs", "forever", "DEKKING_GATEN.md")
SKIP_NAME = re.compile(r"^(Engrave |Journeyman Riding|Apprentice Riding|Expert Riding|Artisan Riding|Secrets of |"
                       r"Activate (Primary|Secondary) Spec|Equip Transmog|Language |Dual Wield$|Plate Mail$|Mail$|"
                       r"Leather$|Cloth$|Shield$|Block$|Parry$|Dodge$|Wands?$|Bows?$|Guns?$|Crossbows?$|Thrown$|Daggers$|"
                       r"Staves$|Polearms$|Fist Weapons$|(One|Two)-Handed )")
# FRACE_ too for CLASS spells: a class spell only some races get (old priest race spells) is explained in "Your race".
EXPLAIN_PREFIX = ("FHOWTO_", "FWIW_", "FDONOW_", "FTALENT_", "FORDER_", "FRACE_")
PANEL_TABLES = ("ORDER_EXTRA", "AOE_ORDER", "KEEP_ALWAYS", "KEEP_ONE")
TEXT_TABLES = ("CLASSES", "ROLES", "PLANS")


def read(p):
    return io.open(p, encoding="utf-8").read()


def table_text(src, name):
    """The text of `local NAME = {` up to its closing `}` at column 0."""
    m = re.search(r"(?m)^local %s = \{" % name, src)
    if not m:
        return ""
    end = re.search(r"(?m)^\}", src[m.end():])
    return src[m.end(): m.end() + (end.start() if end else len(src))]


def strip_comments(text):
    """The text without Lua line comments (-- … outside a "string"). 2 Dec 2026: a comment in ORDER_EXTRA that NAMED a
    spell ("Frenzied Regeneration already has the Bear's line") counted it as panel; a comment is never on screen."""
    out = []
    for line in text.split("\n"):
        q, cut = False, len(line)
        for i, ch in enumerate(line):
            if ch == '"' and (i == 0 or line[i - 1] != "\\"):
                q = not q
            elif not q and line.startswith("--", i):
                cut = i
                break
        out.append(line[:cut])
    return "\n".join(out)


# Spells whose What to press line the CODE builds, not a table (GEMETEN in ForeverHowToPlay.lua): the Bear's "Low on
# health?" line uses Frenzied Regeneration from 36 (EarlyBlock, `formBy["Frenzied Regeneration"]`).
# The Shaman's Magma Totem is the tooltip on Searing Totem in the row for more enemies (FHOWTO_EARLY_MAGMA_TIP_FMT,
# EarlyBlock tips; A+B 2 Dec 2026: that covers it, no own line).
# The Rogue's Instant Poison (stack b, 2 Dec 2026) is an ITEM line in Keep on (the `token == "ROGUE"` branch before
# the KEEP_ALWAYS loop); the spell row (the recipe) is never a button.
CODE_PANEL = {"DRUID": ["Frenzied Regeneration"], "SHAMAN": ["Magma Totem"], "ROGUE": ["Instant Poison"]}


def class_segments(text):
    """{ CLASS: text } from a table body keyed by class token (multi-line or inline)."""
    out = defaultdict(str)
    marks = [(m.start(), m.group(1)) for m in re.finditer(r"(?<![A-Za-z_])(%s) = \{" % "|".join(CLASS_BIT), text)]
    for i, (pos, c) in enumerate(marks):
        stop = marks[i + 1][0] if i + 1 < len(marks) else len(text)
        out[c] += text[pos:stop] + "\n"
    return out


def simple_order_parts(text):
    parts = re.findall(r"Simple order[^\n]*?(?:\]\]|\n)(.*?)(?:\*\*Per 10 levels|\]\])", text, re.S)
    parts += re.findall(r'\{\s*"Simple order[^"]*",\s*\[\[(.*?)\]\]', text, re.S)
    return "\n".join(parts)


def enus_strings():
    """{ key: text } of enUS.lua (single-line string values)."""
    out = {}
    for m in re.finditer(r'(?m)^\t([A-Z0-9_]+)\s*=\s*"((?:[^"\\]|\\.)*)"', read(ENUS)):
        out[m.group(1)] = m.group(2)
    return out


def trainer_ids():
    out, cur = defaultdict(dict), None
    for line in read(TRAINER).splitlines():
        m = re.match(r"^\t([A-Z]+) = \{", line)
        if m:
            cur = m.group(1)
            continue
        m = re.search(r"\{ l = (\d+), id = (\d+),", line)
        if cur and m:
            out[cur][int(m.group(2))] = int(m.group(1))
    return out


def race_prefixes(src):
    """{ race id: FRACE prefix } from RACE_INFO in ForeverHowToPlay.lua."""
    out = {}
    body = table_text(src, "RACE_INFO")
    for m in re.finditer(r'\[(\d+)\] = \{ base = \{ "(FRACE_[A-Z]+)_', body):
        out[int(m.group(1))] = m.group(2)
    return out


class Corpus:
    EUREKA = set()  # <S:EUREKA> = the Gnome's Eureka! of each class (ForeverHowToPlay.lua EUREKA table)

    def __init__(self, text):
        self.text = text
        self.ids = {int(x) for x in re.findall(r"<S:(\d+)>", text)}
        if "<S:EUREKA>" in text:
            self.ids |= Corpus.EUREKA

    def has(self, name, ids):
        if ids & self.ids:
            return True
        return re.search(r"(?<![A-Za-z'])%s(?![A-Za-z])" % re.escape(name), self.text) is not None


def main():
    args = sys.argv[1:]
    write, lint = "--write" in args, "--lint" in args
    I = fr.I
    b = gd.latest_build("wowf")
    names = {I(r["ID"]): r["Name_lang"] for r in fr.rows(b, "SpellName")}
    level = {}
    for r in fr.rows(b, "SpellLevels"):
        if I(r.get("DifficultyID")) == 0 or I(r["SpellID"]) not in level:
            level[I(r["SpellID"])] = I(r["BaseLevel"]) or I(r["SpellLevel"])
    passive = set()
    for r in fr.rows(b, "SpellMisc"):
        if I(r.get("Attributes_0")) & 0x40:
            passive.add(I(r["SpellID"]))
    races = {}
    for r in fr.rows(b, "ChrRaces"):
        races[I(r["ID"])] = (r["Name_lang"], I(r["PlayableRaceBit"]))
    tr = trainer_ids()
    # What a Forever character can really GET (else SkillLineAbility also holds Season-of-Discovery runes, test spells
    # and unused rows): MH's trainer list, forever_spellsource_data.lua (auto + quest), and talents (TraitDefinition).
    gettable = defaultdict(set)
    for c, d in tr.items():
        gettable[c] |= set(d)
    ss = read(os.path.join(HERE, "forever_spellsource_data.lua"))
    for blk in re.finditer(r"(?m)^\t([A-Z]+) = \{(.*?)^\t\},", ss, re.S):
        gettable[blk.group(1)] |= {int(x) for x in re.findall(r"\[(\d+)\] =", blk.group(2))}
    talent = {I(r.get("SpellID")) for r in fr.rows(b, "TraitDefinition")} - {0}
    category = {I(r["ID"]): I(r.get("CategoryID")) for r in fr.rows(b, "SkillLine")}
    skip_list = json.load(io.open(SKIP, encoding="utf-8")) if os.path.isfile(SKIP) else {}
    skip_list.pop("_about", None)

    src = read(HOWTO)
    m = re.search(r"(?m)^local EUREKA = \{([^}]*)\}", src)
    Corpus.EUREKA = {int(x) for x in re.findall(r"= (\d+)", m.group(1))} if m else set()
    prefixes = race_prefixes(src)
    texts = {t: class_segments(table_text(src, t)) for t in TEXT_TABLES}
    panels = {t: class_segments(strip_comments(table_text(src, t))) for t in PANEL_TABLES}
    common = table_text(src, "COMMON")
    strings = enus_strings()
    global_explain = "\n".join(v for k, v in strings.items() if k.startswith(EXPLAIN_PREFIX))
    explain = {c: Corpus(common + "\n" + global_explain + "\n" + "\n".join(texts[t][c] for t in TEXT_TABLES))
               for c in CLASS_BIT}
    # 2 Dec 2026 (sorting of the 209, confirmed blind spot): a Keep on line can NAME a second spell through its note
    # (KEEP_NOTE: Rockbiter's note names Flametongue Weapon 8024, the armor note names Mage Armor 6117). Those ids are
    # in the panel too. NOT the KEEP_ON set itself: that is a filter (where a spell goes IF it is on a key), not a list
    # of what the panel shows.
    note_ids = " ".join("<S:%s>" % i for i in re.findall(r'\{\s*"FHOWTO_[A-Z0-9_]+",\s*(\d+)',
                                                         table_text(src, "KEEP_NOTE")))
    panel = {c: Corpus("\n".join(panels[t][c] for t in PANEL_TABLES) + "\n" +
                       "\n".join(simple_order_parts(texts[t][c]) for t in ("CLASSES", "ROLES")) + "\n" + note_ids +
                       "\n" + "\n".join(CODE_PANEL.get(c, [])))
             for c in CLASS_BIT}
    # the same check without the code list, for the positive control below (proves the comment no longer counts)
    druid_bare = Corpus("\n".join(panels[t]["DRUID"] for t in PANEL_TABLES))
    race_explain = {rid: Corpus("\n".join(v for k, v in strings.items() if k.startswith(pre + "_")))
                    for rid, pre in prefixes.items()}
    # 2 Dec 2026: RACE_SITU (ForeverHowToPlay.lua) = the race spells' own lines in What to press, per race id
    race_panel = defaultdict(str)
    body = table_text(src, "RACE_SITU")
    for m in re.finditer(r"\[(\d+)\] = \{(.*?)\n", body):
        race_panel[int(m.group(1))] += m.group(2)

    # the universe
    ids_of = defaultdict(set)  # name -> every id with that name in the rows we keep
    cls_sp = defaultdict(dict)  # class -> name -> (min level, source)
    race_sp = defaultdict(dict)  # race id -> name -> (min level, classes or None)
    dropped = defaultdict(int)
    bit_to_race = {bit: rid for rid, (_, bit) in races.items() if rid in prefixes}
    for r in fr.rows(b, "SkillLineAbility"):
        sp, mask = I(r["Spell"]), I(r["ClassMask"])
        nm = names.get(sp, "")
        if not nm:
            continue
        # A rank written into the name ("Instant Poison II", "Deadly Poison V") is the same spell as rank I.
        nm = re.sub(r" (II|III|IV|V|VI|VII|VIII)$", "", nm)
        rmask = (I(r.get("RaceMasks_1")) << 32) | (I(r.get("RaceMasks_0")) & 0xFFFFFFFF)
        if SKIP_NAME.match(nm):
            dropped["name rule (runes, riding, languages, weapon/armor skills ...)"] += 1
            continue
        if sp in passive:
            dropped["passive (nothing to press)"] += 1
            continue
        lv = level.get(sp) or 1
        if lv > 60:
            dropped["above level 60"] += 1
            continue
        racial_line = category.get(I(r["SkillLine"])) == 9  # "Racial - Troll" ...; 7 = class lines
        if rmask and not racial_line and mask > 0:
            # a class spell only some races get (faction teleports, old priest race spells): a CLASS spell here
            rmask = 0
        if rmask:
            if not racial_line:
                dropped["race mask but not a racial skill line, no class (banners, mounts, test rows)"] += 1
                continue
            hit = [rid for bit, rid in bit_to_race.items() if rmask & (1 << bit)]
            if not hit:
                continue
            classes = None if mask in (0, -1) else {c for c, cb in CLASS_BIT.items() if mask & cb}
            for rid in hit:
                old = race_sp[rid].get(nm)
                cl = classes if old is None else (None if (old[1] is None or classes is None) else old[1] | classes)
                race_sp[rid][nm] = (min(lv, old[0]) if old else lv, cl)
            ids_of[nm].add(sp)
            continue
        if mask <= 0:
            continue
        for c, cb in CLASS_BIT.items():
            if mask & cb:
                if sp not in gettable[c] and sp not in talent:
                    dropped["class row nobody can get (no trainer/auto/quest/talent: runes, test rows)"] += 1
                    continue
                src_kind = ("trainer" if sp in tr.get(c, {}) else "talent" if sp in talent else
                            "auto" if I(r["AcquireMethod"]) == 2 else "quest")
                old = cls_sp[c].get(nm)
                if not old or lv < old[0]:
                    cls_sp[c][nm] = (lv, src_kind if not old else old[1])
                ids_of[nm].add(sp)
    for c, d in tr.items():  # trainer spells that have no SkillLineAbility row for the class
        for sp, lv in d.items():
            nm = names.get(sp)
            nm = nm and re.sub(r" (II|III|IV|V|VI|VII|VIII)$", "", nm)
            if nm and sp not in passive and lv <= 60 and not SKIP_NAME.match(nm) and nm not in cls_sp[c]:
                cls_sp[c][nm] = (lv, "trainer")
                ids_of[nm].add(sp)

    def skipped(scope, nm):
        return skip_list.get(scope, {}).get(nm) or skip_list.get("ALL", {}).get(nm)

    gaps = []  # (group, scope, name, level, source, explained, panel)
    for c in CLASS_BIT:
        for nm, (lv, kind) in sorted(cls_sp[c].items(), key=lambda x: (x[1][0], x[0])):
            if skipped(c, nm):
                continue
            e, p = explain[c].has(nm, ids_of[nm]), panel[c].has(nm, ids_of[nm])
            if not e or not p:
                gaps.append(("class", c, nm, lv, kind, e, p))
    for rid in sorted(race_sp):
        rname = races[rid][0]
        for nm, (lv, cl) in sorted(race_sp[rid].items(), key=lambda x: (x[1][0], x[0])):
            if skipped("RACE_%d" % rid, nm):
                continue
            # a class spell on a racial line (Comprehend Scroll for the Mage) may be explained in the class texts too
            e = (race_explain.get(rid) and race_explain[rid].has(nm, ids_of[nm])) or \
                (cl and any(explain[c].has(nm, ids_of[nm]) for c in cl))
            p = any(panel[c].has(nm, ids_of[nm]) for c in (cl or CLASS_BIT)) or \
                Corpus(race_panel.get(rid, "")).has(nm, set())
            if not e or not p:
                gaps.append(("race", "%s (%d)" % (rname, rid), nm, lv, ",".join(sorted(cl)) if cl else "all classes",
                             bool(e), p))

    # controls
    ok = True
    ctl_lines = []

    def ctl(label, cond):
        nonlocal ok
        ok = ok and bool(cond)
        ctl_lines.append("  control %-58s -> %s" % (label, "OK" if cond else "FAIL"))

    ctl("DRUID Wrath in the universe", "Wrath" in cls_sp["DRUID"])
    ctl("DRUID Wrath EXPLAINED and PANEL", explain["DRUID"].has("Wrath", ids_of["Wrath"]) and
        panel["DRUID"].has("Wrath", ids_of["Wrath"]))
    ctl("WARRIOR Heroic Strike EXPLAINED and PANEL", explain["WARRIOR"].has("Heroic Strike", ids_of["Heroic Strike"])
        and panel["WARRIOR"].has("Heroic Strike", ids_of["Heroic Strike"]))
    ctl("Troll (8) Berserking in the universe", "Berserking" in race_sp.get(8, {}))
    ctl("Troll Berserking EXPLAINED via <S:20554>", race_explain.get(8) and race_explain[8].has("Berserking", {20554}))
    ctl("MAGE Mage Armor in PANEL via its Keep on note (KEEP_NOTE 6117)",
        panel["MAGE"].has("Mage Armor", ids_of["Mage Armor"]))
    ctl("DRUID Frenzied Regeneration NOT panel from a comment, YES via CODE_PANEL",
        not druid_bare.has("Frenzied Regeneration", set()) and panel["DRUID"].has("Frenzied Regeneration", set()))
    ctl("DRUID Barkskin in PANEL (a real situ entry survives the comment strip)",
        druid_bare.has("Barkskin", set()))
    ctl("negative: 'Zzz Made Up' NOT explained", not explain["DRUID"].has("Zzz Made Up", set()))
    ctl("passive filter keeps out something", dropped["passive (nothing to press)"] > 0)

    key = lambda g: "%s|%s|%s" % (g[1], g[2], "E" if g[5] else "-")  # noqa: E731
    base = set(json.load(io.open(BASELINE, encoding="utf-8"))) if os.path.isfile(BASELINE) else set()
    # The lint only raises a NEW spell that is explained nowhere: "not in What to press" is often right on purpose
    # (Revive, Aquatic Form, tracking are no fight buttons); the report lists them for Rob to choose.
    new = [g for g in gaps if key(g) not in base and not g[5]]
    n_noexp = sum(1 for g in gaps if not g[5])
    n_nopanel = sum(1 for g in gaps if g[5] and not g[6])
    if lint:
        print("COVERAGE %d gaps: %d not explained anywhere, %d explained but not in What to press; %d new vs baseline; "
              "controls %s" % (len(gaps), n_noexp, n_nopanel, len(new), "OK" if ok else "FAIL"))
        for g in new[:25]:
            print("  NEW  %s %s: %s (level %d)%s" % (g[0], g[1], g[2], g[3], "" if g[5] else " — not explained"))
        if not ok:
            print("\n".join(ctl_lines))
        return
    print("forever build %s" % b)
    for k, v in sorted(dropped.items()):
        print("left out: %-60s %d rows" % (k, v))
    print("\n".join(ctl_lines))
    lines = report_lines(b, gaps, races, ok, dropped)
    print("\n".join(lines))
    if write:
        if not ok:
            gd.die("not writing: a control failed")
        t = "\n".join(lines) + "\n"
        io.open(REPORT + ".tmp", "w", encoding="utf-8", newline="\n").write(t)
        os.replace(REPORT + ".tmp", REPORT)
        bl = json.dumps(sorted(key(g) for g in gaps), indent=0, ensure_ascii=False) + "\n"
        io.open(BASELINE + ".tmp", "w", encoding="utf-8", newline="\n").write(bl)
        os.replace(BASELINE + ".tmp", BASELINE)
        print("written %s and %s" % (REPORT, BASELINE))


def report_lines(b, gaps, races, ok, dropped):
    L = ["# Dekking: noemt MH elke spell? (generated by tools/forever_coverage.py, DB2 wowf %s)" % b, "",
         "Niet met de hand bewerken: `run forever_coverage --write` maakt dit opnieuw. Controles: %s." %
         ("OK" if ok else "FOUT"), "",
         "- **niet uitgelegd** = de spell staat nergens in How you play / What is what / Do this now / de rassen-tekst.",
         "- **niet in Wat druk je in** = wel uitgelegd, maar niet in een volgorde-rij, Als het nodig is of Keep on.",
         "- Bron: trainer = MH's trainerlijst; auto = krijg je vanzelf; quest = een learn-spell (class-quest, boek); "
         "talent = TraitDefinition. Level = BaseLevel uit DB2 (bij talenten vaak 1: dat is niet het echte level).",
         "- Teller: alleen \"niet uitgelegd\" telt in de lint als nieuw gat (`[32]`); \"niet in Wat druk je in\" is vaak "
         "terecht (Revive, Aquatic Form, tracking zijn geen gevechtsknoppen) en is hier om uit te kiezen.", ""]
    for grp, title in (("race", "Ras-spells"), ("class", "Per class")):
        sub = [g for g in gaps if g[0] == grp]
        L.append("## %s (%d)" % (title, len(sub)))
        by = defaultdict(list)
        for g in sub:
            by[g[1]].append(g)
        for scope in sorted(by):
            rows = by[scope]
            ne = [g for g in rows if not g[5]]
            np_ = [g for g in rows if g[5] and not g[6]]
            L.append("")
            L.append("### %s — %d niet uitgelegd, %d niet in Wat druk je in" % (scope, len(ne), len(np_)))
            if ne:
                L.append("- niet uitgelegd: " + ", ".join("%s (%d, %s)" % (g[2], g[3], g[4]) for g in ne))
            if np_:
                L.append("- niet in Wat druk je in: " + ", ".join("%s (%d)" % (g[2], g[3]) for g in np_))
        L.append("")
    return L


if __name__ == "__main__":
    main()
