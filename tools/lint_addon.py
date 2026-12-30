#!/usr/bin/env python3
"""
Midnight Helper — addon data-integrity linter (Design Spec 06).

Catches the bug classes the changelog keeps showing — missing/typo'd locale
keys, unregistered files, duplicate keys, tabs that fall out of the search
index — BEFORE they ship. It touches no game data; it only guards that what the
code *names* actually *exists* (never-lie: no silently-broken displays).

Report-first, no auto-fix. HARD checks fail the build (exit 1); SOFT checks only
inform (locale parity, since EN fallback is by design).

Pure stdlib, regex-based (like the repo's other tools — no Lua runtime).

Usage:
    python tools/lint_addon.py                 # run all checks
    python tools/lint_addon.py --parity        # also print the full parity table
    python tools/lint_addon.py --dump-keys L   # print every defined key for locale L
"""

from __future__ import annotations

import os
import glob
import re
import sys

# ⚠️ Force UTF-8 out, so the caller never needs `python -X utf8 ...`.
#
# Every permission rule in .claude/settings.json matches a command STRING. Adding a
# flag makes a different string, so a rule written for the bare call cannot match it
# and Rob gets a prompt. On 11 Aug the report's `·` separators came out as `Â·` on his
# console, I reached for `-X utf8`, and that one extra flag was enough. The fix belongs
# in the script: the command line stays one fixed, matchable string.
for _stream in (sys.stdout, sys.stderr):
    try:
        _stream.reconfigure(encoding="utf-8", errors="replace")
    except (AttributeError, ValueError):
        pass

LOCALES = ["enUS", "deDE", "frFR", "esES", "ptBR", "itIT", "nlNL", "ruRU"]
LOCALE_FILE_RE = re.compile(r"^(deDE|frFR|esES|ptBR|itIT|nlNL|ruRU)\.lua$")

# A defined key: `KEY =` or `["KEY"] =` at (mostly) top-level of a locale table.
KEY_BARE_RE = re.compile(r'^\s*([A-Z][A-Z0-9_]+)\s*=')
# Unanchored twins, for keys and values that sit behind a one-line fill("deDE", { ... }).
# See the long note at the CTX_FILL_RE branches: the anchored versions above set the locale
# context from such a line and then found nothing on it, because ^ had already been passed.
KEY_ANY_RE = re.compile(r'\b([A-Z][A-Z0-9_]+)\s*=')
VALUE_ANY_RE = re.compile(r'\b([A-Z][A-Z0-9_]+)\s*=\s*\x22((?:[^\x22\\]|\\.)*)\x22')
KEY_BRACKET_RE = re.compile(r'^\s*\[\s*"([A-Z][A-Z0-9_]+)"\s*\]\s*=')
# Inline batch style: `deDE.KEY = "..."` possibly several per line (semicolons).
KEY_DOTTED_RE = re.compile(r'\b(?:deDE|frFR|esES|ptBR|itIT|nlNL|ruRU|enUS)\.([A-Z][A-Z0-9_]+)\s*=')

# Context switches inside multi-locale files.
CTX_MERGE_RE = re.compile(r'merge\(\s*ns\._mhLocales(?:\s+and\s+ns\._mhLocales)?\.(\w+)\s*,')
CTX_FILL_RE = re.compile(r'fill\(\s*"(\w+)"\s*,')
CTX_ENUS_TABLE_RE = re.compile(r'ns\._mhLocales\.enUS\s*=\s*\{')
CTX_DOTTED_LOCAL_RE = re.compile(r'local\s+(\w+)\s*=\s*ns\._mhLocales\.(\w+)\s+or')

# References.
REF_RE = re.compile(r'(?:ns:L|[^A-Za-z0-9_]VL)\(\s*(["\'])([A-Z][A-Z0-9_]+)\1')
# Dynamic reference we cannot statically resolve, e.g. ns:L("PRE_"..x).
REF_DYNAMIC_RE = re.compile(r'(?:ns:L|[^A-Za-z0-9_]VL)\(\s*["\'][A-Z0-9_]*["\']?\s*\.\.')
# Several files alias the resolver to a bare local -- `local function L(key)` in
# NavSearch, `local L = ...` elsewhere -- then call L("SOME_KEY"). Those calls never
# matched REF_RE, leaving 39 key references across six files unchecked. Found on
# 2026-07-22 while adding the side panels to the search index: four brand-new
# undefined keys went in and this check still reported zero missing. Nothing was
# broken at the time, but an undefined key renders as a raw key name on screen,
# which is the exact failure check [1] exists to catch.
"""Aliases the resolver is wrapped in, per file.

`L` and `SL` are locally-defined shorthands for ns:L / ns:SafeL. Neither matched
REF_RE, so their key references were never validated: 39 behind L(), 68 behind
SL(). Found on 2026-07-22 -- four brand-new undefined keys were added to
NavSearch and this check still reported zero missing. Nothing was broken at the
time, but an undefined key renders as a raw key name on screen, which is the
exact failure check [1] exists to catch.

Only trusted in a file that defines the alias itself, so an unrelated function
of the same name elsewhere cannot invent references.
"""
ALIAS_DEF_RE = re.compile(r'^\s*local (?:function )?(S?L)\b', re.M)
ALIAS_REF_RE = re.compile(r'(?<![\w.:])(S?L)\(\s*(["\'])([A-Z][A-Z0-9_]+)\2')


def repo_root() -> str:
    return os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def read_lines(path: str) -> list[str]:
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        return fh.read().splitlines()


def locale_files(root: str) -> list[str]:
    d = os.path.join(root, "Locales")
    return [os.path.join(d, f) for f in sorted(os.listdir(d)) if f.endswith(".lua")]


def module_files(root: str) -> list[str]:
    """Every .lua under Modules/, SUBFOLDERS INCLUDED.

    ⚠️ Until 16 Oct 2026 six checks read `Modules/*.lua` only, so `Modules/Travel/` (the
    travel module, fase 1-4 of docs/TRAVEL_DESIGN_2026-10-16.md) was invisible to them:
    [18] called ROUTE_FINISHED_FMT "never mentioned in code" while TravelRoute.lua uses
    it, and [1] could not see a key TravelRoute asks for and enUS lacks. A new subfolder
    is picked up by this one function, not by six globs that each have to remember."""
    return sorted(glob.glob(os.path.join(root, "Modules", "**", "*.lua"), recursive=True))


def collect_locale_keys(paths: list[str]):
    """Return defined[locale] -> {key: [(relpath, lineno), ...]}."""
    root = repo_root()
    defined = {loc: {} for loc in LOCALES}

    def add(loc, key, rel, ln):
        if loc not in defined:
            return
        defined[loc].setdefault(key, []).append((rel, ln))

    for path in paths:
        base = os.path.basename(path)
        try:
            rel = os.path.relpath(path, root).replace("\\", "/")
        except ValueError:
            rel = base  # external file on another drive
        if rel.startswith(".."):
            rel = base
        lines = read_lines(path)

        file_locale = None
        m = LOCALE_FILE_RE.match(base)
        if m:
            file_locale = m.group(1)  # whole-file context: this locale's OVERRIDES
        is_enus_file = base == "enUS.lua"

        ctx = file_locale or ("enUS" if is_enus_file else None)
        for i, line in enumerate(lines, 1):
            # context switches (multi-locale files)
            cm = CTX_MERGE_RE.search(line)
            if cm:
                ctx = cm.group(1)
            cf = CTX_FILL_RE.search(line)
            if cf:
                ctx = cf.group(1)
                # 🔴 A ONE-LINE fill() CARRIES ITS KEYS ON THE SAME LINE, and this scanner
                # missed every one until 2 Sep 2026. KEY_BARE_RE is anchored with ^ and used
                # with match(), so `fill("deDE", { FOO = "bar" })` set the context and then
                # found nothing -- the key sat behind the brace.
                #
                # MEASURED by changing nothing but the layout: writing the same five
                # translations across multiple lines moved every language by exactly one
                # (deDE 3101 -> 3102 translated, 419 -> 418 English). Same strings, different
                # number. CHANGELOG_ASK, DISCORD_NUDGE_BTN, WAY_PORTAL_HINT, ST_SEASON_SOON
                # and PROMPT_WORD_* are all written this way and were counted as English.
                for km in KEY_ANY_RE.finditer(line[cf.end():]):
                    add(ctx, km.group(1), rel, i)
            if CTX_ENUS_TABLE_RE.search(line):
                ctx = "enUS"
            cl = CTX_DOTTED_LOCAL_RE.search(line)
            if cl:
                ctx = cl.group(2)

            # dotted inline assignments carry their own locale
            for dm in KEY_DOTTED_RE.finditer(line):
                # locale prefix is captured group-less; re-extract prefix
                pref = re.match(r'\s*.*?\b(deDE|frFR|esES|ptBR|itIT|nlNL|ruRU|enUS)\.', line)
                if pref:
                    add(pref.group(1), dm.group(1), rel, i)

            if ctx is None:
                continue
            kb = KEY_BARE_RE.match(line)
            if kb:
                add(ctx, kb.group(1), rel, i)
                continue
            kk = KEY_BRACKET_RE.match(line)
            if kk:
                add(ctx, kk.group(1), rel, i)

    return defined


def collect_references(root: str):
    """Return (static_refs: {key: [(rel,line)]}, dynamic_count, dynamic_prefixes).

    📌 The prefixes are new on 2 Sep 2026 and they used to be thrown away. When a call reads
    ns:L("DELVE_TIP_" .. slug) this function counted one dynamic reference and discarded the
    literal — so check [1] knew a blind spot existed but not what was inside it, and check
    [18] had no way to tell a runtime-built name from a dead one. The prefix is the answer to
    both, and it was already in hand.
    """
    static = {}
    dynamic = 0
    dyn_prefixes = set()
    targets = []
    for name in ("UI.lua", "Core.lua"):
        p = os.path.join(root, name)
        if os.path.isfile(p):
            targets.append(p)
    targets += module_files(root)
    for p in targets:
        rel = os.path.relpath(p, root).replace("\\", "/")
        lines = read_lines(p)
        aliases = set(ALIAS_DEF_RE.findall("\n".join(lines)))
        for i, line in enumerate(lines, 1):
            for m in REF_RE.finditer(line):
                # a literal followed by `..` is a dynamic key prefix, not a key
                if line[m.end():].lstrip().startswith(".."):
                    dynamic += 1
                    dyn_prefixes.add(m.group(2))
                    continue
                static.setdefault(m.group(2), []).append((rel, i))
            if aliases:
                for m in ALIAS_REF_RE.finditer(line):
                    if m.group(1) not in aliases:
                        continue  # this file does not define that alias
                    if line[m.end():].lstrip().startswith(".."):
                        dynamic += 1
                        dyn_prefixes.add(m.group(3))
                        continue
                    static.setdefault(m.group(3), []).append((rel, i))
    return static, dynamic, dyn_prefixes


def parse_toc(root: str) -> set[str]:
    """Every .lua file a game loads: the retail toc AND the Forever toc. Since 5 Dec 2026 (code review C1) the Forever
    files that stop at the top on retail are only in MidnightHelper_Camelot.toc, so reading one toc would call them
    unregistered and their ns functions undefined."""
    files = set()
    for name in ("MidnightHelper.toc", "MidnightHelper_Camelot.toc"):
        toc = os.path.join(root, name)
        if not os.path.exists(toc):
            continue
        for line in read_lines(toc):
            s = line.strip()
            if s.lower().endswith(".lua") and not s.startswith("#"):
                files.add(s.replace("\\", "/"))
    return files


_TOP_GUARD_RE = re.compile(r"^if\s+not\s+ns\.IS_FOREVER\b")
_TOP_ALLOWED_RE = re.compile(r"^(local\s+[\w, ]+\s*=\s*(\.\.\.|[\w.]+)\s*$|local\s+[\w, ]+\s*$)")


def stops_at_top_on_retail(path: str) -> bool:
    """True if the file's first real statement (after `local _, ns = ...`, plain local aliases and comments) is
    `if not ns.IS_FOREVER ... then return end` (one line) or that `if` followed by a bare `return` and `end`."""
    lines = read_lines(path)
    in_long = False
    for n, raw in enumerate(lines):
        s = raw.strip()
        if in_long:
            in_long = "]]" not in s
            continue
        if not s:
            continue
        if s.startswith("--[["):
            in_long = "]]" not in s
            continue
        if s.startswith("--"):
            continue
        if _TOP_GUARD_RE.match(raw):
            if re.search(r"\bthen\s+return\s+end\s*$", s):
                return True
            return n + 2 < len(lines) and lines[n + 1].strip() == "return" and lines[n + 2].strip() == "end"
        if _TOP_ALLOWED_RE.match(s):
            continue
        return False
    return False


# Generated knowledge data (RFC-002) is written to Modules/ but is deliberately NOT in the
# .toc while the feature is being built: it is compiled and tested, and nothing reaches a
# player yet. Skipping the .toc check needs BOTH signals below, so a hand-written file can
# never drift out of the .toc unnoticed by leaning on this exemption.
#
# GENERATED DATA ONLY. This was briefly widened to cover hand-written runtime modules as
# well, which weakened the check and blocked the addon session with two HARD orphans. The
# right home for unfinished, unregistered runtime code is tools/, not an exemption here —
# tools/ is excluded from the release zip and needs no .toc entry at all. Do not widen this
# again: if a Lua file belongs in Modules/, it belongs in the .toc.
PENDING_TOC_PREFIX = "Modules/KnowledgeData_"
GENERATED_MARKER = "GENERATED FILE"


def _is_pending_generated(root: str, rel: str) -> bool:
    if not rel.startswith(PENDING_TOC_PREFIX):
        return False
    try:
        with open(os.path.join(root, rel), encoding="utf-8") as fh:
            head = fh.read(2000)
    except OSError:
        return False
    return GENERATED_MARKER in head


def find_orphans(root: str, toc_files: set[str]):
    """Returns (orphans, pending). Orphans are HARD. Pending files are reported as a SOFT
    note, so a deliberately unregistered file stays visible instead of silently exempt."""
    orphans, pending = [], []
    paths = module_files(root)
    loc = os.path.join(root, "Locales")
    if os.path.isdir(loc):
        paths += [os.path.join(loc, f) for f in sorted(os.listdir(loc)) if f.endswith(".lua")]
    for p in paths:
        rel = os.path.relpath(p, root).replace("\\", "/")
        if rel not in toc_files:
            if _is_pending_generated(root, rel):
                pending.append(rel)
            else:
                orphans.append(rel)
    return orphans, pending


def collect_indexed_tabs(root: str) -> set[str]:
    """Tab ids the search index can actually reach.

    The `tab()` helper is the common form, but entries needing a context hint call
    `add()` with a bare `OpenTab("id")` instead -- so count that too, or the check
    reports a tab as unreachable at the very moment it was made reachable."""
    p = os.path.join(root, "Modules", "NavSearch.lua")
    ids = set()
    if os.path.isfile(p):
        for line in read_lines(p):
            for m in re.finditer(r'\btab\(\s*"[^"]+"\s*,\s*"([^"]+)"'
                                 r'|\bOpenTab\(\s*"([a-z][a-z0-9_]*)"', line):
                ids.add(m.group(1) or m.group(2))
    return ids


def collect_selecttab_ids(root: str) -> dict:
    """Best-effort: tab ids the addon can navigate to.

    Originally only `SelectTab("id")`. That missed `profacademy`, which is reached
    through a `navTab` data field -- the profession course sat in the UI with no
    way to search for it until Rob went looking on 2026-07-22. Destinations are
    declared in data as often as they are called, so read both."""
    ids = {}
    targets = [os.path.join(root, n) for n in ("UI.lua", "Core.lua")]
    targets += module_files(root)
    for p in targets:
        if not os.path.isfile(p):
            continue
        rel = os.path.relpath(p, root).replace("\\", "/")
        for i, line in enumerate(read_lines(p), 1):
            for m in re.finditer(r'(?:SelectTab|OpenTab)\(\s*"([a-z][a-z0-9_]*)"'
                                 r'|navTab\s*=\s*"([a-z][a-z0-9_]*)"', line):
                ids.setdefault(m.group(1) or m.group(2), (rel, i))
    return ids


def find_undefined_ns_calls(root: str, toc_files: set[str]) -> list[tuple]:
    """`ns.Foo(...)` where ns.Foo is never defined anywhere.

    Every call site guards with `if ns.Foo then`, which is good practice and also
    the perfect hiding place: a function that was never written simply never runs,
    and the guard makes that look deliberate.

    FOUND 2026-07-22: the "Advice goal: Allround / Gold / Self-sufficient" buttons
    on the Professions overview called ns.MH_SetProfAdvisorGoal and
    ns.MH_GetProfAdvisorGoal. Neither exists. Three buttons with tooltips explaining
    what each one picks, and clicking them did nothing -- shipped that way, in front
    of the user, with no error anywhere.

    Definitions counted: `function ns.Foo`, `function ns:Foo`, and `ns.Foo = ...`.
    Calls inside comments are skipped, or the very comment explaining that a
    function does not exist would report it.
    """
    defined: set[str] = set()
    called: dict[str, tuple] = {}
    files = []
    for rel in sorted(toc_files):
        path = os.path.join(root, rel.replace("\\", os.sep))
        if path.endswith(".lua") and os.path.isfile(path):
            files.append(path)

    for p in files:
        text = "\n".join(read_lines(p))
        for m in re.finditer(r'function ns[.:](\w+)', text):
            defined.add(m.group(1))
        for m in re.finditer(r'^\s*ns\.(\w+)\s*=', text, re.M):
            defined.add(m.group(1))

    # --[[ ]] blocks must go too, keeping the line count intact so numbers stay
    # right. Without this the file-header comment explaining that a function does
    # NOT exist reports that very function -- which is exactly what happened on the
    # first run of this check.
    block_re = re.compile(r"--\[(=*)\[.*?\]\1\]", re.S)
    for p in files:
        rel = os.path.relpath(p, root).replace("\\", "/")
        text = "\n".join(read_lines(p))
        text = block_re.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), text)
        for i, line in enumerate(text.split("\n"), 1):
            code = line.split("--", 1)[0] if not line.lstrip().startswith("--") else ""
            for m in re.finditer(r'(?<![\w.])ns[.:](\w+)\s*\(', code):
                called.setdefault(m.group(1), (rel, i))

    return [(name, where[0], where[1]) for name, where in sorted(called.items())
            if name not in defined]


def find_colon_call_on_dot_function(root: str, toc_files: set[str]) -> list[tuple]:
    """`ns:Foo(x)` where Foo is declared `function ns.Foo(param)`.

    Lua turns `ns:Foo(x)` into `ns.Foo(ns, x)`, so the FIRST parameter silently
    becomes the namespace table and every real argument shifts one place right.
    Valid syntax, no error, wrong values -- `luac -p` is happy.

    THIS COST TWO DAYS IN JULY 2026. `ns:QueueMidnightToast({...})` made spec = ns,
    so three different toasts queued an empty notification. While ApplyToastContent
    still had a hardcoded fallback title, that empty spec rendered as "Trovehunter
    Bounty detected!" -- in a follower dungeon, where no bounty exists. The hunt for
    the phantom sender never found it, because the sender looked correct at every
    call site. Found 2026-07-22 by reading the definition next to the call.

    Only definitions WITH parameters are reported. A zero-parameter function simply
    ignores the extra argument, so `ns:Foo()` on `function ns.Foo()` is harmless and
    there are 22 of those here -- flagging them would bury the six that matter.
    A name declared anywhere as `function ns:Foo` is exempt: it wants self.
    """
    dot: dict[str, tuple] = {}
    colon_defs: set[str] = set()
    files = []
    for rel in sorted(toc_files):
        path = os.path.join(root, rel.replace("\\", os.sep))
        if path.endswith(".lua") and os.path.isfile(path):
            files.append(path)
    for p in files:
        text = "\n".join(read_lines(p))
        for m in re.finditer(r'^\s*function ns\.(\w+)\s*\(([^)]*)\)', text, re.M):
            params = [x.strip() for x in m.group(2).split(",") if x.strip()]
            dot[m.group(1)] = (os.path.relpath(p, root).replace("\\", "/"), params)
        for m in re.finditer(r'^\s*function ns:(\w+)\s*\(', text, re.M):
            colon_defs.add(m.group(1))

    out = []
    for p in files:
        rel = os.path.relpath(p, root).replace("\\", "/")
        for i, line in enumerate(read_lines(p), 1):
            for m in re.finditer(r'(?<![\w.:])ns:(\w+)\s*\(', line):
                name = m.group(1)
                if name in colon_defs or name not in dot:
                    continue
                decl_file, params = dot[name]
                if not params:
                    continue  # extra arg is ignored; not a defect
                out.append((rel, i, name, params[0], decl_file))
    return out


def find_use_before_local(root: str, toc_files: set[str]) -> list[tuple]:
    """Calls to a `local function` BEFORE it is declared.

    Lua resolves an undeclared name as a GLOBAL, so calling a local function that
    is defined further down the same file is not a syntax error -- it is a nil
    call at runtime, and `luac -p` passes it happily. This bit us three times in
    one day (boss-window prompt, dispel section, Moxie probe); the last reached
    Rob as a live crash. HARD, because it always throws once that path runs.

    Forward declarations (`local foo` earlier, assigned later) are legitimate and
    are NOT flagged -- the name is already in scope by then.
    """
    hits = []
    def_re = re.compile(r"^[ \t]*local[ \t]+function[ \t]+([A-Za-z_]\w*)[ \t]*\(", re.M)
    fwd_re = re.compile(r"^[ \t]*local[ \t]+([A-Za-z_][\w, \t]*?)[ \t]*$", re.M)
    # ⚠️ TABLES ARE **NOT** COVERED, AND THAT WAS TRIED AND REVERTED ON 27 AUG 2026.
    #
    # The bug that prompted it: `local castLog = {}` sat beside the code that fills it,
    # ~100 lines below the diagnostic that reads it, so `#castLog` there was a global
    # lookup and /mh glow threw the moment Rob ran it. This check had caught a local
    # FUNCTION in the very same edit and walked straight past the table.
    #
    # Two attempts, both worse than the gap. Allowing indentation gave 2320 hits: with no
    # notion of scope, a `local value` inside one function matches `value(...)` inside
    # another, and every library lit up. Restricting to file scope still gave 70, because
    # short names (`f`, `icon`, `en`) exist BOTH at file scope and as an inner local, and
    # a regex cannot tell which one a given line means.
    #
    # Local functions are catchable because `local function Foo` is a distinctive,
    # rarely-shadowed shape. Values are not. Left uncovered deliberately rather than
    # shipping a check that cries wolf seventy times — that is how a linter stops being
    # read at all.
    block_re = re.compile(r"--\[(=*)\[.*?\]\1\]", re.S)

    def strip_block_comments(src: str) -> str:
        """Blank out --[[ ]] blocks, keeping line count so numbers stay right.

        Without this, prose mentioning a helper ("See inTrackedInstance().") in a
        file header reads as a call and reports a false positive.
        """
        def blank(m):
            return re.sub(r"[^\n]", " ", m.group(0))

        return block_re.sub(blank, src)
    for rel in sorted(toc_files):
        path = os.path.join(root, rel.replace("\\", os.sep))
        if not path.endswith(".lua") or not os.path.isfile(path):
            continue
        try:
            with open(path, encoding="utf-8", errors="replace") as fh:
                text = fh.read()
        except OSError:
            continue
        text = strip_block_comments(text)
        lines = text.splitlines()
        declared = {}  # name -> earliest line on which it is in scope
        for m in def_re.finditer(text):
            name = m.group(1)
            ln = text.count(chr(10), 0, m.start()) + 1
            if name not in declared or ln < declared[name]:
                declared[name] = ln
        for m in fwd_re.finditer(text):  # forward decls legitimise earlier use
            ln = text.count(chr(10), 0, m.start()) + 1
            for nm in m.group(1).replace(" ", "").replace(chr(9), "").split(","):
                if nm and (nm not in declared or ln < declared[nm]):
                    declared[nm] = ln
        for name, decl_ln in declared.items():
            call_re = re.compile(r"(?<![\w.:])" + re.escape(name) + r"[ \t]*\(")
            for cm in call_re.finditer(text):
                ln = text.count(chr(10), 0, cm.start()) + 1
                if ln >= decl_ln:
                    continue
                src = lines[ln - 1] if ln - 1 < len(lines) else ""
                if src.lstrip().startswith("--"):
                    continue
                hits.append((rel, ln, name, decl_ln))
    return hits


def find_broken_locale_strings(root: str) -> list[tuple]:
    """Locale entries whose quotes make Lua read something other than a string.

    HARD, and the most expensive bug this linter has ever missed. On 2026-07-21
    one line went in unescaped:

        TRACKCEIL_SEE_CODEX = "Codex > Professions > "%s" walks through ...",

    Lua reads that as a string, then `%` (modulo), then `s "..."` -- a CALL of the
    nil global `s`. Loading enUS.lua aborts on that line, so every key below it
    never registers and ns:L returns key names. Rob's entire interface rendered as
    MAIN_TITLE, TAB_SETTINGS and so on, and the addon was unusable for a day.

    Nothing caught it: it is valid Lua syntax, so `luac -p` passes, and the key
    itself exists so the missing-key check is happy too.

    Method: walk each table line the way Lua's parser would, consuming KEY = "value"
    pairs left to right. A line that stops matching before its end has a quote in
    the wrong place. Several pairs on one line are fine -- TranslationsS2.lua packs
    four language labels per line, and a naive quote count flags all of them.
    """
    # \x22 is the double quote; written as an escape so the pattern needs no juggling.
    pair_re = re.compile(r'\s*[A-Za-z_][A-Za-z0-9_]*\s*=\s*\x22(?:[^\x22\\]|\\.)*\x22\s*,?')
    entry_re = re.compile(r'^\s*[A-Za-z_][A-Za-z0-9_]*\s*=\s*\x22')
    block_re = re.compile(r"--\[\[.*?\]\]", re.S)

    hits = []
    for path in locale_files(root):
        try:
            with open(path, encoding="utf-8", errors="replace") as fh:
                text = fh.read()
        except OSError:
            continue
        # Blank block comments but keep line numbering intact.
        text = block_re.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), text)
        rel = os.path.relpath(path, root)
        for lineno, raw in enumerate(text.split("\n"), 1):
            line = raw.rstrip()
            if not entry_re.match(line):
                continue  # not a table entry: code, comment or continuation
            pos = 0
            while pos < len(line):
                m = pair_re.match(line, pos)
                if not m or m.end() == pos:
                    break
                pos = m.end()
            if pos < len(line):
                hits.append((rel, lineno, line[pos:pos + 50]))
    return hits



def check_and_guard_truncation(root):
    """`local a, b = f and f()` — the guard silently throws away every return
    value but the first.

    Lua's `and`/`or` yield a single value, so guarding a multi-return call this
    way is a bug that cannot be seen by reading the line: the first variable is
    filled correctly and every later one is nil. On 17 Aug 2026 the Delve
    Coach's hazard heading read "(?)" for exactly this reason -- the zone name
    was the second return of three.

    Only flags calls with NO arguments, where `X and X()` is a pure existence
    guard. `f and f(x)` on a multi-assignment is the same trap, but the pattern
    is rarer and this stays a check with no false positives.

    🔴 IT READ COMMENTS AS CODE UNTIL 2 SEP 2026, and failed the build on a line
    that was documentation. CurioAdvicePanel.lua explained the trap by quoting the
    wrong version of the line above the right one -- the single most useful thing
    to write next to a fix -- and this check turned that into a HARD failure.

    📌 The incentive is what makes it worth fixing rather than reworded around: a
    checker that punishes documenting its own subject teaches people to delete the
    explanation. Comments are skipped now.

    ⚠️ The skip is a plain `--` search, so a `--` inside a string earlier on the
    line would hide a real hit. That is a false NEGATIVE on a line shape nobody in
    this repo writes, traded against a false positive that just stopped a build.
    """
    hits = []
    pat = re.compile(
        r'local\s+([A-Za-z_][\w]*\s*(?:,\s*[A-Za-z_][\w]*\s*)+)=\s*'
        r'([\w.:]+)\s+and\s+\2\(\s*\)')
    paths = [os.path.join(root, "Core.lua"), os.path.join(root, "UI.lua")]
    paths += module_files(root)
    for path in paths:
        if not os.path.exists(path):
            continue
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            text = fh.read()
        for n, line in enumerate(text.splitlines(), 1):
            m = pat.search(line)
            if not m:
                continue
            comment = line.find("--")
            if comment != -1 and m.start() > comment:
                continue
            names = [v.strip() for v in m.group(1).split(",") if v.strip()]
            hits.append((os.path.basename(path), n, m.group(2), len(names)))
    return hits


AND_FALSE_OR_RE = re.compile(r"\band\s+false\s+or\b")
_LUA_STRING_RE = re.compile(r"\x22(?:[^\x22\\]|\\.)*\x22|'(?:[^'\\]|\\.)*'")


def _and_false_or_in_code(line: str) -> bool:
    """True when the CODE part of a Lua line holds `X and false or Y` (strings and the comment removed)."""
    code = _LUA_STRING_RE.sub('""', line)
    cut = code.find("--")
    if cut != -1:
        code = code[:cut]
    return AND_FALSE_OR_RE.search(code) is not None


def check_and_false_or(root):
    """[29] `X and false or Y` - in Lua that is ALWAYS Y, because `false or Y` is Y. Rob, 18 Nov 2026 (via sparring,
    "ja" on adding this check): the pattern was found five times that day - the Forever quiet-helper switches
    (DbFlag), two settings, the aura facade and the ready check - after ForeverRanks.lua had already met it on 12 Nov.
    Each time a switch could not be turned off or "absent" read as "unknown", silently. Comments and strings are
    skipped (the fixes explain the trap in a comment next to the line). Returns (hits, control_ok): the control runs
    the same matcher on a line that must hit and two that must not."""
    control_ok = (_and_false_or_in_code("\tns.db.x = (not v) and false or nil")
                  and not _and_false_or_in_code("\t-- was `(not v) and false or nil` = always nil")
                  and not _and_false_or_in_code('\tprint("a and false or b")'))
    paths = sorted(glob.glob(os.path.join(root, "*.lua")))
    paths += module_files(root)
    paths += sorted(glob.glob(os.path.join(root, "Addons", "**", "*.lua"), recursive=True))
    hits = []
    seen = set()
    for path in paths:
        if path in seen or not os.path.exists(path):
            continue
        seen.add(path)
        for n, line in enumerate(read_lines(path), 1):
            if _and_false_or_in_code(line):
                hits.append((os.path.relpath(path, root).replace("\\", "/"), n, line.strip()))
    return hits, control_ok


_GLOBAL_ASSIGN_RE = re.compile(r"^([A-Za-z_]\w*)\s*=(?!=)")
_GLOBAL_FUNC_RE = re.compile(r"^function\s+([A-Za-z_]\w*)\s*\(")
_LOCAL_DECL_RE = re.compile(r"^\s*local\s+(?:function\s+)?([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)")
_STR_RE = re.compile(r"\"(?:[^\"\\]|\\.)*\"|'(?:[^'\\]|\\.)*'")
# Globals the game itself asks for by name: key-binding labels, slash commands, our SavedVariables.
_GLOBAL_OK_RE = re.compile(r"^(BINDING_\w+|SLASH_\w+|MidnightHelper\w*|_G)$")


def _global_leaks_in(lines):
    """Top-level (column 0, brace depth 0, outside a long string/comment) `Name = ...` or `function Name(` that is
    not `local`. Yields (lineno, name, text)."""
    depth, in_long = 0, False
    declared = set()  # `local a, b` earlier in the file: a later `a = ...` fills that local, it leaks nothing
    for n, line in enumerate(lines, 1):
        if in_long:
            if "]]" in line:
                in_long = False
                line = line.split("]]", 1)[1]
            else:
                continue
        dm = _LOCAL_DECL_RE.match(line)
        if dm:
            declared.update(x.strip() for x in dm.group(1).split(","))
        if depth == 0:
            m = _GLOBAL_ASSIGN_RE.match(line) or _GLOBAL_FUNC_RE.match(line)
            if (m and not _GLOBAL_OK_RE.match(m.group(1)) and m.group(1) not in declared
                    and m.group(1) not in ("local", "return", "end")):
                yield n, m.group(1), line.strip()
        code = _STR_RE.sub('""', line)
        if "[[" in code and "]]" not in code.split("[[", 1)[1]:
            in_long = True
            code = code.split("[[", 1)[0]
        code = code.split("--", 1)[0]
        depth = max(0, depth + code.count("{") - code.count("}"))


_POSTCALL_RE = re.compile(r"AddTooltipPostCall\s*,?\s*\(?[^,]*,\s*(function\s*\(\s*[^)]*\)|[A-Za-z_]\w*)")
_FIELD_USE_RE = re.compile(r"\b(data|tooltipData)\s*(\.\s*\w+|\[)")
_SECRET_GUARD_RE = re.compile(r"issecretvalue|\bReadable\s*\(|\bSecret\s*\(|\bClean\s*\(|\bUsable\s*\(")
_POSTCALL_BODY = 30


def _postcall_unguarded(body_lines):
    """True when a tooltip PostCall body reads a field of its tooltip data but has no secret-value check."""
    text = "\n".join(line.split("--", 1)[0] for line in body_lines)
    return bool(_FIELD_USE_RE.search(text)) and not _SECRET_GUARD_RE.search(text)


def check_tooltip_secret_guard(root):
    """[35] (6 Dec 2026, Rob via Sparring 06-12: "de Discord-fout, ja, die mag natuurlijk gerepareerd worden en alle
    zestien tooltplekken nalopen"). A player's error: ForeverProfGuide's Spell PostCall compared `data.id` while
    Forever's damage meter showed a spell tooltip with a SECRET id in combat. Every TooltipDataProcessor PostCall whose
    callback (inline, or a named local function) reads a field of its data (`data.x`, `tooltipData.x`, `data[...]`)
    must check for a secret value first (issecretvalue or a helper named Readable/Secret/Clean/Usable) within its first
    30 lines. HARD. Returns (hits, control_ok)."""
    control_ok = (_postcall_unguarded(["function(tooltip, data)", "if data.id ~= 5 then return end"])
                  and not _postcall_unguarded(["function(tooltip, data)", "local id = data.id",
                                               "if issecretvalue(id) then return end"])
                  and not _postcall_unguarded(["function(tooltip)", "local _, link = tooltip:GetItem()"]))
    paths = sorted(glob.glob(os.path.join(root, "*.lua"))) + module_files(root)
    hits, seen = [], set()
    for path in paths:
        if path in seen or not os.path.exists(path):
            continue
        seen.add(path)
        lines = read_lines(path)
        for n, line in enumerate(lines, 1):
            if line.lstrip().startswith("--"):
                continue
            m = _POSTCALL_RE.search(line)
            if not m:
                continue
            cb = m.group(1)
            if cb.startswith("function"):
                body = lines[n - 1:n - 1 + _POSTCALL_BODY]
            else:
                start = None
                for i, l2 in enumerate(lines):
                    if re.match(r"\s*(local\s+)?function\s+" + re.escape(cb) + r"\s*\(", l2):
                        start = i
                        break
                if start is None:
                    continue  # a callback we cannot find (a field of a table): not judged
                body = lines[start:start + _POSTCALL_BODY]
            check_tooltip_secret_guard.judged += 1
            if _postcall_unguarded(body):
                hits.append((os.path.relpath(path, root).replace("\\", "/"), n, cb[:40]))
    return hits, control_ok


check_tooltip_secret_guard.judged = 0


_ENGLISH_TIP_RE = re.compile(
    r"\b(?:text|lower|txt|t|left|clean|line|leftText)(?::lower\(\))?:(?:find|match)\(\s*\"([^\"]*)\"")
# Known on 23 Dec 2026 (file, literal): the English rules an English client uses, or already sent to Rob as a proposal.
_ENGLISH_TIP_KNOWN = {
    ("Openables.lua", "use:"), ("Openables.lua", "open to"), ("Openables.lua", "collect%s+%d"),
    ("Openables.lua", "teaches you"), ("Openables.lua", "knowledge"), ("Openables.lua", "study"),
    ("Openables.lua", "read"), ("Openables.lua", "this appearance"), ("Openables.lua", "collection"),
    ("VaultAdvisor.lua", "unique"),  # only after the client's own ITEM_UNIQUE
    # The English rule; the other languages are handled right next to it (23 Dec 2026).
    ("TierSet.lua", "Set:"), ("VaultAdvisor.lua", "Adventurer"),
}


def _english_tip_words(line):
    """The literals a Lua line compares tooltip text with, when they hold an English word of 3+ letters."""
    code = line.split("--", 1)[0]
    return [w for w in _ENGLISH_TIP_RE.findall(code) if re.search(r"[A-Za-z]{3}", re.sub(r"%.|\|[A-Za-z]\w*", "", w))]


def check_english_tooltip_words(root):
    """[36] (klus 10, Sparring 21-12, 23 Dec 2026). A module that reads tooltip lines (`leftText`) and compares one with a
    fixed English word finds nothing on a German or French client: Openables.lua missed crest packs, study items and
    mounts there. Use an id, item class or the client's own GlobalString. SOFT. Returns (hits, control_ok)."""
    control_ok = (_english_tip_words('if lower:find("teaches you", 1, true) then') == ["teaches you"]
                  and not _english_tip_words('if text:find(ITEM_OPENABLE, 1, true) then')
                  and not _english_tip_words('local n = t:match("^(%d+)/(%d+)$")')
                  and not _english_tip_words('-- lower:find("teaches you")'))
    hits = []
    for path in sorted(set(glob.glob(os.path.join(root, "*.lua")) + module_files(root))):
        lines = read_lines(path)
        if not any("leftText" in l for l in lines):
            continue
        for n, line in enumerate(lines, 1):
            for w in _english_tip_words(line):
                if (os.path.basename(path), w) not in _ENGLISH_TIP_KNOWN:
                    hits.append((os.path.relpath(path, root).replace("\\", "/"), n, w))
    return hits, control_ok


def check_global_leaks(root):
    """[33] (code review A3, 5 Dec 2026): a name set at the top of a file without `local` lands in _G, where any other
    addon can overwrite it or be overwritten by it. Returns (hits, control_ok)."""
    control_ok = (len(list(_global_leaks_in(["Foo = 1"]))) == 1
                  and len(list(_global_leaks_in(["function Bar(x)", "end"]))) == 1
                  and not list(_global_leaks_in(["local Foo = 1", "local t = {", "Key = 1", "}", "SLASH_MH1 = '/mh'",
                                                 "local a, Fill", "Fill = function()", "end"])))
    paths = sorted(glob.glob(os.path.join(root, "*.lua"))) + module_files(root)
    paths += sorted(glob.glob(os.path.join(root, "Locales", "*.lua")))
    hits, seen = [], set()
    for path in paths:
        if path in seen or not os.path.exists(path):
            continue
        seen.add(path)
        for n, name, text in _global_leaks_in(read_lines(path)):
            hits.append((os.path.relpath(path, root).replace("\\", "/"), n, text))
    return hits, control_ok


def _toc_files(path):
    out = []
    for line in read_lines(path):
        s = line.strip()
        if s and not s.startswith("#"):
            out.append(s.replace("/", "\\").lower())
    return out


def _out_of_order(order):
    """Indexes of `order` (a list of numbers) NOT in one longest increasing run: the fewest entries to move."""
    import bisect
    tails, tails_i, prev = [], [], [-1] * len(order)
    for i, v in enumerate(order):
        k = bisect.bisect_left(tails, v)
        if k == len(tails):
            tails.append(v)
            tails_i.append(i)
        else:
            tails[k] = v
            tails_i[k] = i
        prev[i] = tails_i[k - 1] if k else -1
    keep, i = set(), tails_i[-1] if tails_i else -1
    while i != -1:
        keep.add(i)
        i = prev[i]
    return [i for i in range(len(order)) if i not in keep]


def check_toc_sync(root):
    """[34] (code review C4, 5 Dec 2026): MidnightHelper_Camelot.toc is kept by hand and says "Keep the order of
    MidnightHelper.toc". Reports (a) shared files in another order (the fewest to move) and (b) files the Forever toc
    loads that the retail toc does not AND that do not stop at the top on retail (code review C1: only files that do
    nothing on retail may be Forever-only; anything else could be something retail code needs). Returns (moved,
    only_forever_unguarded, control_ok)."""
    control_ok = _out_of_order([0, 1, 2, 3]) == [] and _out_of_order([0, 2, 1, 3]) in ([1], [2])
    retail = _toc_files(os.path.join(root, "MidnightHelper.toc"))
    forever = _toc_files(os.path.join(root, "MidnightHelper_Camelot.toc"))
    pos = {f: i for i, f in enumerate(retail)}
    shared = [f for f in forever if f in pos]
    moved = [shared[i] for i in _out_of_order([pos[f] for f in shared])]
    only_forever = [f for f in forever if f not in pos and f.endswith(".lua")
                    and not stops_at_top_on_retail(os.path.join(root, f.replace("\\", os.sep)))]
    return moved, only_forever, control_ok


VALUE_BARE_RE = re.compile(r'^\s*([A-Z][A-Z0-9_]+)\s*=\s*\x22((?:[^\x22\\]|\\.)*)\x22')
VALUE_BRACKET_RE = re.compile(
    r'^\s*\[\s*\x22([A-Z][A-Z0-9_]+)\x22\s*\]\s*=\s*\x22((?:[^\x22\\]|\\.)*)\x22')

FORMAT_RE = re.compile(r"%(?:\d+\$)?[sdfg%]")
COLOUR_OPEN_RE = re.compile(r"\|c[0-9a-fA-F]{8}")
COLOUR_CLOSE_RE = re.compile(r"\|r")


# Fill-only merges: they set a key only where the pack has nothing of its own, or
# still carries a verbatim copy of the English. A key they define on top of such a
# copy is the merge working, not a clash -- see the header of Translations2026.lua.
FILL_FILES = {"Locales/Translations2026.lua", "Locales/TranslationsS2.lua"}


def value_at(root: str, rel: str, lineno: int):
    """The string a single-line `KEY = "value"` sets at rel:lineno, or None."""
    try:
        lines = read_lines(os.path.join(root, rel))
    except OSError:
        return None
    if not 1 <= lineno <= len(lines):
        return None
    hit = VALUE_BARE_RE.match(lines[lineno - 1]) or VALUE_BRACKET_RE.match(lines[lineno - 1])
    return hit.group(2) if hit else None


def collect_locale_values(root: str) -> dict:
    """defined[locale] -> {key: (value, rel, lineno)} for single-line entries.

    Deliberately simpler than collect_locale_keys: only entries whose whole
    `KEY = "value"` fits on one line are captured, because those are the ones a
    translator edits. A multi-line concatenation is skipped rather than guessed at.
    """
    values = {loc: {} for loc in LOCALES}
    for path in locale_files(root):
        base = os.path.basename(path)
        rel = os.path.relpath(path, root).replace("\\", "/")
        m = LOCALE_FILE_RE.match(base)
        ctx = m.group(1) if m else ("enUS" if base == "enUS.lua" else None)
        for i, line in enumerate(read_lines(path), 1):
            cm = CTX_MERGE_RE.search(line)
            if cm:
                ctx = cm.group(1)
            cf = CTX_FILL_RE.search(line)
            if cf:
                ctx = cf.group(1)
                # 🔴 THE SAME BLIND SPOT AS collect_locale_keys, AND HERE IT FAILS THE OTHER
                # WAY. This function feeds checks [13] (translations that break their own
                # markup) and [15] (keys that must stay English). Missing a line there is not
                # a miscount -- it is a FALSE ALL-CLEAR: a one-line fill with an unbalanced
                # |cff…|r or a translated proper noun sailed straight through both.
                # Found on 2 Sep while fixing the counting version three hundred lines up.
                if ctx in values:
                    for vm in VALUE_ANY_RE.finditer(line[cf.end():]):
                        values[ctx].setdefault(vm.group(1), (vm.group(2), rel, i))
            if CTX_ENUS_TABLE_RE.search(line):
                ctx = "enUS"
            cl = CTX_DOTTED_LOCAL_RE.search(line)
            if cl:
                ctx = cl.group(2)
            if ctx not in values:
                continue
            hit = VALUE_BARE_RE.match(line) or VALUE_BRACKET_RE.match(line)
            if hit:
                values[ctx].setdefault(hit.group(1), (hit.group(2), rel, i))
    return values


def check_translation_markup(root):
    """[13] A translation that breaks its own formatting, or drops a name.

    Rob, 19 aug, on hearing that five languages sit at 82%: "moeten we niet meer
    vertalen??" The answer is yes, and the reason this check comes first is that
    2935 strings are about to be written that nobody in this project can read back.
    Neither Rob nor I can judge Portuguese prose. Both of the ways a translation
    genuinely BREAKS, as opposed to reading awkwardly, are mechanical:

      * Format specifiers. `%s` and `%d` are filled in by the code. Drop one and
        the sentence loses its number; add one and string.format throws. This is
        the same class of fault as the unescaped quote in check [7], which cost a
        day of Rob's interface rendering as raw key names.
      * Colour markup. `|cffffcc00...|r` must balance. An unclosed one bleeds its
        colour over everything printed after it.

    HARD, both of them, because they are not opinions.

    A third failure is real but softer: translating a proper noun Blizzard owns.
    "Corrosive Coin" rendered as "Korrosive Münze" cannot be found in the player's
    own game -- CLAUDE.md collects these rules and they were written by hand. It is
    SOFT because a legitimate translation may reword around a term, and a check
    that cries wolf gets switched off.
    """
    values = collect_locale_values(root)
    enus = values.get("enUS", {})

    # Names that must survive verbatim when enUS uses them.
    #
    # ⚠️ THIS LIST STARTED WRONG AND THE FIRST RUN PROVED IT. "Great Vault" and
    # "Midnight Helper" were in it and produced 215 warnings, every one of them
    # false: Blizzard localises the Great Vault itself (German players read "Große
    # Schatzkammer" in their own game, so translating it is CORRECT), and a title
    # need not repeat the addon's name. A check that shouts 215 times on its first
    # run is a check nobody will read twice.
    #
    # What is left are names Blizzard does NOT localise -- zone and currency names
    # that the player will search for verbatim in their own client. "Raid", "Vault"
    # and "Tier" are deliberately absent: they are ordinary words in five of these
    # languages.
    # ⚠️ "Coiled Isle" REMOVED 22 aug 2026, for exactly the reason Great Vault was
    # removed above: Blizzard localises it. Zone 16365 is Die Gewundene Insel /
    # Île Annelée / Isla Serpenteante / A Ilha Enrolada / Isola Serpeggiante, each
    # with its own page in Blizzard's own locale data. A German player searching
    # their map for "Coiled Isle" finds nothing, so keeping it English is the
    # failure this check exists to catch — the list had it backwards.
    #
    # The test for this list is not "is it a proper noun" but "does Blizzard leave
    # it in English". Zone names: localised. Currency names like Corrosive Coin:
    # not, verified across all seven packs. When in doubt, look it up per language
    # before adding a name here; a wrong entry teaches five translators to write
    # something the player cannot find.
    # "Atal'Utek" left this list on 11 Oct 2026: measured, the itIT client writes "Atal'utek" and ruRU
    # "Атал'Утек" (wago UiMap 2509), and place names now follow the client (CLAUDE.md, Localization).
    # 20 Oct 2026: Corrosive Coin/Soul left too. Measured (docs/CLIENT_NAMES_2026-10-20.md, wago 12.1.5.70448):
    # every client localises them (de Korrosive Münze / Ätzende Seele ...), and Rob's rule is that the client
    # name always wins. The list is empty now; add a name only after measuring that Blizzard keeps it English.
    KEEP = []

    hard, soft = [], []
    for loc in LOCALES:
        if loc == "enUS":
            continue
        for key, (val, rel, ln) in sorted(values[loc].items()):
            src = enus.get(key)
            if not src:
                continue
            en = src[0]
            if en == val:
                continue  # untranslated copy; check [5] already counts those

            if sorted(FORMAT_RE.findall(en)) != sorted(FORMAT_RE.findall(val)):
                hard.append((loc, key, rel, ln, "format specifiers differ from enUS"))

            # ⚠️ A DOUBLED BACKSLASH BEFORE n. Lua reads `\\n` as a literal backslash
            # followed by the letter n, so the player reads "\n" as text where a
            # paragraph break belongs. Found 19 Aug in 362 places across deDE, esES,
            # frFR and ptBR -- almost all of them in the Academy, which is the
            # teaching content this addon is built around. enUS, nlNL and itIT were
            # correct, so it was one generation run and not a convention.
            #
            # Checked against the string itself rather than against enUS: there is no
            # sentence in any language where a literal backslash-n is wanted.
            if "\\\\n" in val:
                hard.append((loc, key, rel, ln,
                             "\\\\n renders as literal text, not a line break"))

            # ⚠️ THREE backslashes before a quote, not two. 116 of these across the
            # same four packs, mostly the Academy's party-chat lines, where the
            # player read \"like this\" with the slashes showing.
            #
            # The count matters and is why this is measured rather than eyeballed:
            # the first repair attempt assumed two, removed one, left two, and every
            # quote then closed its own string. All four packs failed luac and had
            # to be reverted. Reading escaping off a rendered view is how that
            # happened; the fix came from counting the bytes.
            if ("\\" * 3 + '"') in val:
                hard.append((loc, key, rel, ln,
                             "three backslashes before a quote; one is an escape"))

            # ⚠️ Measured against enUS, NOT against zero. The first version demanded
            # that opens equal closes and immediately flagged six faithful
            # translations of FPS_HIGHER_IN_RAID -- whose ENGLISH original opens
            # three colours and closes two, on purpose, because |r resets to default
            # rather than to the previous colour. The translations were copying the
            # original correctly. What matters is whether a translation drifted from
            # its source, not whether the source suits a tidy rule.
            if (len(COLOUR_OPEN_RE.findall(val)) - len(COLOUR_CLOSE_RE.findall(val))
                    != len(COLOUR_OPEN_RE.findall(en)) - len(COLOUR_CLOSE_RE.findall(en))):
                hard.append((loc, key, rel, ln, "colour markup drifted from enUS"))

            for name in KEEP:
                if name in en and name not in val:
                    soft.append((loc, key, rel, ln, f'"{name}" was translated away'))
    return hard, soft


def check_command_list(root):
    """Commands shown to players in Modules/CommandList.lua that nothing routes.

    The list is a promise: it appears in the Tools room with a description, so an
    entry the addon no longer answers to is the same fault as the Alt+M line in
    the welcome popup -- telling someone to type something that does nothing.
    Verified against Core.lua and every module, because routing lives in both
    (/mh skip is in Achievements.lua, /mh items in DelveItemsPopup.lua).
    """
    src_path = os.path.join(root, "Modules", "CommandList.lua")
    if not os.path.exists(src_path):
        return []
    with open(src_path, "r", encoding="utf-8", errors="replace") as fh:
        src = fh.read()
    cmds = re.findall(r'cmd = "(/mh[^"]*)"', src)

    routes = ""
    for path in [os.path.join(root, "Core.lua")] + module_files(root):
        if not os.path.isfile(path):
            continue
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            routes += fh.read()

    missing = []
    for full in cmds:
        arg = full[3:].strip()
        if not arg:
            continue                      # bare /mh opens the main window
        first = arg.split()[0]
        patterns = (
            'msg == "%s"' % arg, 'msg == "%s"' % first,
            'line == "%s"' % arg, 'line == "%s"' % first,
            'msg:match("^%s' % first,
            # Core's second slash block compares the lower-cased text (e.g. Forever /mh travel); 11 Nov 2026.
            'msg:lower() == "%s"' % arg, 'msg:lower() == "%s"' % first,
        )
        if not any(p in routes for p in patterns):
            missing.append(full)
    return missing


def check_keybind_wish_conflicts(root):
    """Two spells in the same spec asking for the same key.

    `bindKey` is how the AoE twin rule is written down -- "Blizzard belongs on
    Shift+2 because Flurry is on 2". The allocator grants those wishes before
    anything else may take the key, so the only remaining way one can fail is
    two spells in one spec wanting the same key, which nothing can satisfy.

    Found by a throwaway harness on 7 Aug 2026: 8 such conflicts across 7 specs,
    including Warrior asking three separate spells to sit on Ctrl+F1. Nothing in
    the build noticed, and nothing would have. This is the check that means we
    never have to go looking for them again.

    An entry with no `specs` applies to every spec of its class, so it is
    compared against all of them.
    """
    out = []
    for path in sorted(glob.glob(os.path.join(root, "Modules", "KeybindRoles_*.lua"))):
        cls = os.path.basename(path)[len("KeybindRoles_"):-len(".lua")]
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            src = fh.read()

        # One entry per line, read line by line. A single regex over the whole file
        # cannot do this: the body itself contains braces (`specs = { 71, 72 }`), so
        # a non-greedy match stops at the FIRST closing brace and truncates the spec
        # list to nothing -- which is exactly how the first version of this check
        # reported zero conflicts while a harness was finding eight.
        # `blockAs = { [spec] = { ..., bindKey = "x" } }` (healer round, 5 Oct 2026): on that spec the
        # block's wish REPLACES the entry's own one, so the plain bindKey must not count there, and the
        # blockAs key counts for that spec only. Without this the check read the first bindKey on the
        # line and reported two false conflicts (Priest 257 Shift+2, Shaman 264 Shift+1).
        entries = []          # (name, bindKey, [specs] or None, excludes, specs that blockAs overrides)
        all_specs = set()
        for line in src.splitlines():
            m = re.match(r'\s*\["([^"]+)"\]\s*=\s*\{(.*)\}', line)
            if not m:
                continue
            name, body = m.group(1), m.group(2)
            blk = re.search(r'blockAs\s*=\s*\{.*?\}\s*\}', body)
            plain = body.replace(blk.group(0), "") if blk else body
            as_specs = {}
            if blk:
                for sid, inner in re.findall(r'\[(\d+)\]\s*=\s*\{([^}]*)\}', blk.group(0)):
                    bk = re.search(r'bindKey\s*=\s*"([^"]+)"', inner)
                    as_specs[int(sid)] = bk.group(1) if bk else None
            specs_m = re.search(r'specs\s*=\s*\{([^}]*)\}', plain)
            specs = None
            if specs_m:
                specs = [int(x) for x in re.findall(r'\d+', specs_m.group(1))]
                all_specs.update(specs)
            excl_m = re.search(r'excludes\s*=\s*"([^"]+)"', plain)
            excl_name = excl_m.group(1) if excl_m else None
            bind_m = re.search(r'bindKey\s*=\s*"([^"]+)"', plain)
            if bind_m:
                entries.append((name, bind_m.group(1), specs, excl_name, set(as_specs)))
            for sid, bk in as_specs.items():
                all_specs.add(sid)
                if bk:
                    entries.append((name, bk, [sid], excl_name, set()))

        for spec in sorted(all_specs):
            seen = {}
            excl = {}
            for name, key, specs, excludes, skip in entries:
                if (specs is None or spec in specs) and spec not in skip:
                    seen.setdefault(key, []).append(name)
                    if excludes:
                        excl[name] = excludes
            for key, names in sorted(seen.items()):
                if len(names) < 2:
                    continue
                # A pair that can never both be known may share a key. Two reasons
                # produce that, and `excludes` covers both: a real override (Death
                # Sweep IS Blade Dance under Metamorphosis) and a talent choice node
                # (Arms picks Bladestorm OR Ravager, never both). Neither shows up in
                # FindSpellOverrideByID as the same thing, but the consequence for a
                # keyboard layout is identical.
                remaining = []
                for n in sorted(names):
                    partner = excl.get(n)
                    if partner and partner in names:
                        continue      # declared mutually exclusive with someone here
                    remaining.append(n)
                if len(remaining) > 1:
                    out.append((cls, spec, key, remaining))
    return out

def check_emoji_in_strings(root):
    """[14] An emoji in a SHIPPED string, which WoW's font cannot draw.

    Caught on Rob's screen 25 aug 2026: the tier guide's two warning bullets rendered
    as two empty boxes, because the client has no glyph for U+26A0. In a Lua COMMENT
    the same character is harmless and this repo is full of them -- they never reach a
    screen. So the distinction this check makes is comment versus string, not
    file-by-file.

    Colour codes are the alternative that always works: |cffffd100Note:|r renders in
    every locale and needs no font support.

    ⚠️ THE FIRST VERSION FLAGGED 62 ARROWS. It matched every symbol block, which caught
    the "→" in Codex, DungeonGuide and RitualTips -- strings that have shipped for
    months and that Rob has never once reported as broken, because the arrow renders
    fine. A check that cries wolf 62 times is worse than no check: it teaches everyone
    to run past section [14].

    So the test is narrow and matches what actually fails. Emoji presentation is the
    problem: U+FE0F after a symbol (that is what makes ⚠️ an emoji rather than a plain
    warning sign), and the astral emoji planes. Plain arrows and typographic symbols
    stay legal.
    """
    hits = []
    loc = os.path.join(root, "Locales")
    if not os.path.isdir(loc):
        return hits
    bad = re.compile("[←-⯿]️"          # symbol + emoji selector
                     "|[\U0001F000-\U0001FAFF]")      # astral emoji
    for fn in sorted(os.listdir(loc)):
        if not fn.endswith(".lua"):
            continue
        with open(os.path.join(loc, fn), "r", encoding="utf-8",
                  errors="replace") as fh:
            for ln, line in enumerate(fh, 1):
                if line.lstrip().startswith("--"):
                    continue
                # Only the quoted VALUE, never the key or a trailing comment.
                m = re.match(r'\s*\[?"?([A-Za-z0-9_]+)"?\]?\s*=\s*"(.*)"\s*,?\s*$',
                             line)
                if not m:
                    continue
                found = bad.search(m.group(2))
                if found:
                    hits.append((os.path.join("Locales", fn), ln, m.group(1),
                                 found.group(0)))
    return hits


def check_keep_english(root):
    """[15] A key that must stay English, translated anyway.

    Locales/KeepEnglish.lua lists keys where Blizzard's own UI shows that exact string --
    achievement titles above all. Translating one invents a name the game never used, and
    the player's own Achievements pane then disagrees with us. The rule has been in
    CLAUDE.md since 14 aug 2026 and was broken in five of six packs on 29 aug, so writing
    it down again was never going to be enough.

    ⚠️ IT DID NOT SURVIVE BEING FOLLOWED, WHICH IS WHY THIS EXISTS. `fill()` replaces a
    value identical to enUS, because the packs copy every English string at load and a
    "is it nil" test could never fire. That rescued ~400 real translations per language --
    and it also means a key left in English ON PURPOSE looks exactly like a placeholder.
    itIT kept "Veteran of the Dawn" correctly and Translations2026 overwrote it. Intent
    had to become data; this is the half that catches the next lapse.

    Compares each pack's literal assignment against enUS. Anything that differs is a
    translation of a name Blizzard owns.
    """
    hits = []
    loc = os.path.join(root, "Locales")
    keep_path = os.path.join(loc, "KeepEnglish.lua")
    if not os.path.isfile(keep_path):
        return hits
    with open(keep_path, "r", encoding="utf-8", errors="replace") as fh:
        keep_src = fh.read()
    # Two tables, and the second is the one Carola's case needs: ns.KEEP_ENGLISH holds keys
    # Blizzard owns in EVERY language, ns.KEEP_ENGLISH_FOR holds ones settled per language
    # (crest ranks are English in nlNL because there is no Dutch client, and an open question
    # in esES/ptBR/itIT — so those are absent rather than guessed).
    keep, keep_for = set(), {}
    cur = None
    for line in keep_src.splitlines():
        s = line.strip()
        if s.startswith("--"):
            continue
        if re.match(r'ns\.KEEP_ENGLISH\s*=', s):
            cur = "__global__"
            continue
        if re.match(r'ns\.KEEP_ENGLISH_FOR\s*=', s):
            cur = None
            continue
        m = re.match(r'([a-z]{2}[A-Z]{2})\s*=\s*\{', s)
        if m:
            cur = m.group(1)
            continue
        m = re.match(r'([A-Z][A-Z0-9_]+)\s*=\s*"', s)
        if m and cur:
            if cur == "__global__":
                keep.add(m.group(1))
            else:
                keep_for.setdefault(cur, set()).add(m.group(1))
    if not keep and not keep_for:
        return hits
    every = keep | set().union(*keep_for.values()) if keep_for else set(keep)

    def literals(fn):
        out = {}
        p = os.path.join(loc, fn)
        if not os.path.isfile(p):
            return out
        with open(p, "r", encoding="utf-8", errors="replace") as fh:
            for ln, line in enumerate(fh, 1):
                if line.lstrip().startswith("--"):
                    continue
                m = re.match(r'\s*\[?"?([A-Za-z0-9_]+)"?\]?\s*=\s*"((?:[^"\\]|\\.)*)"',
                             line)
                if m and m.group(1) in every:
                    out.setdefault(m.group(1), []).append((ln, m.group(2)))
        return out

    english = {k: v[0][1] for k, v in literals("enUS.lua").items() if v}
    for fn in sorted(os.listdir(loc)):
        if not fn.endswith(".lua") or fn in ("enUS.lua", "KeepEnglish.lua"):
            continue
        # A pack file is that language; a fill file carries every language, and the whole
        # point of the per-language table is that the answer differs, so a fill file is only
        # judged against the global list.
        m = re.match(r'^([a-z]{2}[A-Z]{2})\.lua$', fn)
        file_lang = m.group(1) if m else None
        for key, rows in literals(fn).items():
            want = english.get(key)
            if want is None:
                continue
            applies = key in keep
            if not applies and file_lang:
                applies = key in keep_for.get(file_lang, ())
            if not applies:
                continue
            for ln, got in rows:
                if got != want:
                    hits.append((os.path.join("Locales", fn), ln, key, got, want))
    return hits


# [30] Rob's own character names in anything players or the public see (26 Nov 2026, Sparring 26-11: the 5.11.0
# release text named one of his characters, and a player-facing example in 7 languages had shipped since 5.10.0).
# The names are read LIVE from the WTF folders on this machine (one folder per character), so no list of them is ever
# written into the repo, which goes to GitHub. No WTF folder (another machine): the check says it did not run.
# What is checked: every text file the release zip ships (the .pkgmeta ignore list, mirrored below) plus the public
# texts RELEASE_NOTES.md, CURSEFORGE_DESCRIPTION.md and docs/CURSEFORGE_*.md.
PRIVATE_SKIP_DIRS = {".git", ".github", "tools", "docs", "site", "data", "dist", ".cursor", ".claude"}
PRIVATE_SKIP_FILES = {".cursorrules", ".gitattributes", ".gitignore", ".pkgmeta", ".luarc.json", "CLAUDE.md",
                      "README.md", "CHANGELOG.md", "RELEASE_CHECKLIST.md"}
PRIVATE_TEXT_EXT = (".lua", ".toc", ".xml", ".md", ".txt", ".json", ".html", ".css", ".js")
# Public on purpose (the CurseForge author name in the .toc), or plain words that are also a surname here.
PRIVATE_ALLOW = {"twelveinchy", "whatever", "little", "helper"}
# A test character named after the addon itself: its name is the addon's, not private.
PRIVATE_ALLOW_PAIRS = {"midnight helper"}


def private_names(root: str):
    """The names to look for, from the WTF folders next to this AddOns folder. @return (names, where) or ([], why)."""
    wow = os.path.abspath(os.path.join(root, "..", "..", "..", ".."))  # .../World of Warcraft
    acc_roots = glob.glob(os.path.join(wow, "_*_", "WTF", "Account", "*"))
    names, seen_dirs = set(), 0
    for acc in acc_roots:
        if not os.path.isdir(acc) or os.path.basename(acc) == "SavedVariables":
            continue
        for realm in os.listdir(acc):
            rdir = os.path.join(acc, realm)
            if realm == "SavedVariables" or not os.path.isdir(rdir):
                continue
            for char in os.listdir(rdir):
                if not os.path.isdir(os.path.join(rdir, char)):
                    continue
                seen_dirs += 1
                if "-" in char:
                    # Forever: "First-Last". The pair (space or dash) always; the last name alone when it is distinctive.
                    first, last = char.split("-", 1)
                    if f"{first} {last}".lower() in PRIVATE_ALLOW_PAIRS:
                        continue
                    names.add(f"{first} {last}")
                    names.add(f"{first}-{last}")
                    if len(last) >= 6 and last.lower() not in PRIVATE_ALLOW:
                        names.add(last)
                elif len(char) >= 6 and char.lower() not in PRIVATE_ALLOW:
                    names.add(char)
    if not names:
        return [], f"no character folders found under {wow} (another machine?)"
    return sorted(names, key=len, reverse=True), f"{len(names)} name forms from {seen_dirs} character folders"


def private_files(root: str):
    out = []
    for dirpath, dirnames, filenames in os.walk(root):
        rel_dir = os.path.relpath(dirpath, root)
        if rel_dir == ".":
            dirnames[:] = [d for d in dirnames if d not in PRIVATE_SKIP_DIRS]
        for fn in filenames:
            rel = os.path.normpath(os.path.join(rel_dir, fn)) if rel_dir != "." else fn
            if rel_dir == "." and fn in PRIVATE_SKIP_FILES:
                continue
            if fn.lower().endswith(PRIVATE_TEXT_EXT):
                out.append(rel)
    for extra in ["RELEASE_NOTES.md", "CURSEFORGE_DESCRIPTION.md"] + [
            os.path.relpath(p, root) for p in glob.glob(os.path.join(root, "docs", "CURSEFORGE_*.md"))]:
        if os.path.isfile(os.path.join(root, extra)) and extra not in out:
            out.append(extra)
    return out


def check_private_names(root: str):
    """@return hits [(rel, line, name, text)], info {ran, why, control_ok, files}"""
    names, why = private_names(root)
    info = {"ran": bool(names), "why": why, "control_ok": True, "files": 0}
    if not names:
        return [], info
    rx = re.compile(r"(?<![A-Za-z])(" + "|".join(re.escape(n) for n in names) + r")(?![A-Za-z])", re.IGNORECASE)
    # Control: the pattern must find a known name in a planted line, and must not fire on a plain sentence.
    sample = names[0]
    info["control_ok"] = bool(rx.search(f"x {sample} y")) and not rx.search("Midnight Helper shows the way there.")
    hits = []
    files = private_files(root)
    info["files"] = len(files)
    for rel in files:
        try:
            with open(os.path.join(root, rel), encoding="utf-8", errors="replace") as fh:
                for n, line in enumerate(fh, 1):
                    m = rx.search(line)
                    if m:
                        hits.append((rel, n, m.group(1), line.strip()))
        except OSError:
            continue
    return hits, info


# [37] The names of the people and chats behind MH, inside a Lua string (24 Dec 2026, Rob via Sparring 24-12: "Ja doe
# maar"; "(Rob, 15 Oct)" and "(Rob, live)" stood in two tips players read, in 8 languages). Comments may name a source;
# a string may not. Case-sensitive on purpose: "rob" is a plain English word.
PEOPLE_RX = re.compile(r"(?<!\w)(Rob|Robs|Cisca|Carola|René|Sparring|Bouwchat|(?<!github\.com/)Huijting)(?!\w)")
# Strings that name someone on purpose: (file, exact part of the string) -> why.
PEOPLE_OK = {}
_LUA_TOKEN_RX = re.compile(r'''--\[(=*)\[.*?\]\1\]|--[^\n]*|(?P<s>\[(?P<e>=*)\[.*?\](?P=e)\]'''
                           r'''|"(?:[^"\\\n]|\\.)*"|'(?:[^'\\\n]|\\.)*')''', re.S)


def people_in_strings(text: str):
    """@return [(line, name, string)] for every Lua string literal (comments skipped) that names one of us."""
    out = []
    for m in _LUA_TOKEN_RX.finditer(text):
        s = m.group("s")
        hit = PEOPLE_RX.search(s) if s else None
        if hit:
            out.append((text.count("\n", 0, m.start("s") + hit.start()) + 1, hit.group(1), s))
    return out


def check_hardcore_texts(root: str):
    """[38] Every "find" piece in ForeverHardcoreTexts.lua must stand exactly once in that language's text file.
    @return problems, pairs judged, control_ok (30 Dec 2026)"""
    src = open(os.path.join(root, "Modules", "ForeverHardcoreTexts.lua"), encoding="utf-8").read().replace("\r\n", "\n")
    bad, judged, langs = [], 0, 0
    counts = {}
    # two lists in one file: FOREVER_HARDCORE_TEXTS and FOREVER_SELFFOUND_TEXTS
    lists = re.findall(r"^ns\.(\w+) = \{\n(.*?)^\}$", src, re.M | re.S)
    blocks = [(name, m.group(1), m.group(2)) for name, part in lists
              for m in re.finditer(r"^\t(\w{4}) = \{\n(.*?)^\t\},$", part, re.M | re.S)]
    for name, code, body in blocks:
        rel = "Modules/ForeverHowToPlay.lua" if code == "enUS" else f"Locales/ForeverHowToPlay_{code}.lua"
        text = open(os.path.join(root, rel), encoding="utf-8").read()
        pairs = re.findall(r'^\t\t\{ "([^"\n]+)",\n\t\t\t"([^"\n]+)" \},$', body, re.M)
        langs += 1
        counts.setdefault(name, {})[code] = len(pairs)
        judged += len(pairs)
        if len(pairs) != body.count("\t\t{ "):
            bad.append(f"{code}: a line this check cannot read")
        for i, (find, _) in enumerate(pairs, 1):
            n = text.count(find)
            if n != 1:
                bad.append(f"{code} {i}: {n}x in {rel}: {find[:70]!r}")
    for name, per in counts.items():
        if len(set(per.values())) > 1:
            bad.append(f"{name}: not the same number of lines per language: {per}")
    return bad, judged, len(lists) == 2 and langs == 16 and judged >= 176


def check_people_names(root: str):
    """@return hits [(rel, line, name, string)], control_ok, files"""
    ctl = people_in_strings('-- Rob, "Rob"\nx = "a (Rob, live)" --[[ "Cisca" ]]\ny = "rob the Robot"\nz = [[by Cisca]]')
    ok = [(n, w) for n, w, _ in ctl] == [(2, "Rob"), (4, "Cisca")]
    hits, files = [], 0
    for rel in private_files(root):
        path = os.path.join(root, rel)
        if rel.endswith(".lua"):
            with open(path, encoding="utf-8", errors="replace") as fh:
                found = people_in_strings(fh.read())
        elif rel in ("RELEASE_NOTES.md", "CURSEFORGE_DESCRIPTION.md"):
            with open(path, encoding="utf-8", errors="replace") as fh:
                found = [(n, PEOPLE_RX.search(l).group(1), l) for n, l in enumerate(fh, 1) if PEOPLE_RX.search(l)]
        else:
            continue
        files += 1
        for n, w, s in found:
            if not any(f == rel.replace("\\", "/") and part in s for f, part in PEOPLE_OK):
                hits.append((rel, n, w, s))
    return hits, ok, files


def check_class(root) -> int:
    """[31] Run tools/class_check.py when a Forever file changed (git status); return the number of SOFT notes."""
    import subprocess
    try:
        st = subprocess.run(["git", "-C", root, "status", "--porcelain"], capture_output=True, timeout=60)
        changed = [l[3:].strip() for l in st.stdout.decode("utf-8", "replace").splitlines() if len(l) > 3]
    except Exception as e:  # noqa: BLE001
        print(f"\n[31] Forever class checker: NOT CHECKED — git status failed ({e})")
        return 1
    forever = [p for p in changed if "Forever" in p or "class_check" in p]
    if not forever:
        print("\n[31] Forever class checker: not run (no Forever file changed; `run class_check` runs it by hand)")
        return 0
    try:
        r = subprocess.run([sys.executable, os.path.join(root, "tools", "class_check.py")], capture_output=True,
                           timeout=600)
        out = r.stdout.decode("utf-8", "replace")
    except Exception as e:  # noqa: BLE001
        print(f"\n[31] Forever class checker: NOT CHECKED — {e}")
        return 1
    m = re.search(r"RESULT: (\d+) FOUT, (\d+) NAKIJKEN", out)
    bad_ctl = [l.strip() for l in out.splitlines() if l.strip().startswith("control") and "FAIL" in l]
    if not m:
        print("\n[31] Forever class checker: NOT CHECKED — no result line (exit %s)" % r.returncode)
        for l in (out + r.stderr.decode("utf-8", "replace")).splitlines()[-5:]:
            print("     " + l[:140])
        return 1
    fout, nak = int(m.group(1)), int(m.group(2))
    print(f"\n[31] Forever class checker: {fout} FOUT, {nak} NAKIJKEN  (SOFT; {len(forever)} Forever file(s) changed; "
          f"controls {'OK' if not bad_ctl else 'FAILED: ' + '; '.join(bad_ctl)})")
    for l in out.splitlines():
        if l.startswith("  FOUT") or l.startswith("  NAKIJKEN"):
            print("     SOFT " + l.strip()[:150])
    return fout + nak + (1 if bad_ctl else 0)


def check_coverage(root) -> int:
    """[32] tools/forever_coverage.py --lint when a Forever file changed: a spell nobody explains, NEW vs the baseline.
    Rob via Sparring 02-12 (2 Dec 2026): "eigenlijk moeten we dat dus voor alles en voor iedereen hebben" -> "ik zeg ja";
    the check runs in the lint "zodat een nieuwe spell zonder uitleg vanzelf opvalt". SOFT."""
    import subprocess
    try:
        st = subprocess.run(["git", "-C", root, "status", "--porcelain"], capture_output=True, timeout=60)
        changed = [l[3:].strip() for l in st.stdout.decode("utf-8", "replace").splitlines() if len(l) > 3]
    except Exception as e:  # noqa: BLE001
        print(f"\n[32] Forever coverage: NOT CHECKED — git status failed ({e})")
        return 1
    if not [p for p in changed if "Forever" in p or "forever_coverage" in p or "Locales/enUS.lua" in p]:
        print("\n[32] Forever coverage: not run (no Forever file changed; `run forever_coverage` runs it by hand)")
        return 0
    try:
        r = subprocess.run([sys.executable, os.path.join(root, "tools", "forever_coverage.py"), "--lint"],
                           capture_output=True, timeout=600)
        out = r.stdout.decode("utf-8", "replace")
    except Exception as e:  # noqa: BLE001
        print(f"\n[32] Forever coverage: NOT CHECKED — {e}")
        return 1
    m = re.search(r"COVERAGE (\d+) gaps: (\d+) not explained anywhere, (\d+) explained but not in What to press; "
                  r"(\d+) new vs baseline; controls (\w+)", out)
    if not m:
        print("\n[32] Forever coverage: NOT CHECKED — no result line (exit %s)" % r.returncode)
        for l in (out + r.stderr.decode("utf-8", "replace")).splitlines()[-5:]:
            print("     " + l[:140])
        return 1
    new, ctl = int(m.group(4)), m.group(5)
    print(f"\n[32] Forever coverage: {m.group(2)} spells explained nowhere, {m.group(3)} not in What to press; "
          f"{new} NEW (SOFT; controls {ctl}; list: docs/forever/DEKKING_GATEN.md)")
    for l in out.splitlines()[1:]:
        print("     SOFT " + l.strip()[:150])
    return new + (0 if ctl == "OK" else 1)


def main() -> int:
    root = repo_root()
    args = sys.argv[1:]
    lf = locale_files(root)
    defined = collect_locale_keys(lf)
    values = collect_locale_values(root)
    static_refs, dynamic, dyn_prefixes = collect_references(root)
    toc_files = parse_toc(root)
    orphans, pending_toc = find_orphans(root, toc_files)

    if "--dump-keys" in args:
        loc = args[args.index("--dump-keys") + 1]
        for k in sorted(defined.get(loc, {})):
            print(k)
        return 0

    hard = 0
    soft = 0
    print("=" * 70)
    print("Midnight Helper — addon lint")
    print("=" * 70)

    # 1. Missing locale keys (HARD)
    enus = set(defined["enUS"])
    missing = sorted(k for k in static_refs if k not in enus)
    print(f"\n[1] Missing enUS keys (referenced by ns:L/VL but undefined): {len(missing)}")
    for k in missing[:60]:
        rel, ln = static_refs[k][0]
        print(f"    HARD  {k}   first ref {rel}:{ln}")
    if len(missing) > 60:
        print(f"    ... and {len(missing) - 60} more")
    hard += len(missing)
    print(f"    (statically checked {len(static_refs)} distinct keys; "
          f"{dynamic} dynamic refs skipped — blind spot, not checked)")

    # 2. Unregistered files (HARD)
    print(f"\n[2] Files not registered in .toc: {len(orphans)}")
    for o in orphans:
        print(f"    HARD  {o}")
    hard += len(orphans)
    for p in pending_toc:
        print(f"    SOFT  {p}   generated, not registered yet — deliberate (RFC-002)")
    soft += len(pending_toc)

    # 3. Duplicate keys within a locale (HARD)
    dup_total = 0
    fill_ok = 0
    dead_fill = 0
    print("\n[3] Duplicate keys within a locale (last-wins silent override):")
    for loc in LOCALES:
        dups = {k: v for k, v in defined[loc].items() if len(v) > 1}
        real, dead, benign = {}, {}, 0
        for k, sites in dups.items():
            fills = [s for s in sites if s[0] in FILL_FILES]
            owners = [s for s in sites if s[0] not in FILL_FILES]
            if len(fills) < 1 or len(owners) != 1:
                real[k] = sites          # two owners, or two fills: someone loses
                continue
            owner_value = value_at(root, owners[0][0], owners[0][1])
            en_value = (values.get("enUS", {}).get(k) or (None,))[0]
            if owner_value is not None and owner_value == en_value:
                benign += 1              # the fill replaces an English copy: by design
            else:
                dead[k] = sites          # the fill can never apply -- worse than a dup
        fill_ok += benign
        dead_fill += len(dead)
        dup_total += len(real) + len(dead)
        if real or dead or benign:
            parts = []
            if real:
                parts.append(f"{len(real)} duplicated")
            if dead:
                parts.append(f"{len(dead)} fill never applies")
            if benign:
                parts.append(f"{benign} fill over an English copy (by design)")
            print(f"    {loc}: " + ", ".join(parts))
            for k, sites in list(sorted(real.items()))[:12]:
                where = "  ".join(f"{r}:{n}" for r, n in sites)
                print(f"      HARD  {k}   {where}")
            for k, sites in list(sorted(dead.items()))[:12]:
                where = "  ".join(f"{r}:{n}" for r, n in sites)
                print(f"      HARD  {k}   the pack already translates this, so the "
                      f"fill is dead code   {where}")
    if dup_total == 0 and fill_ok == 0:
        print("    none")
    print(f"    (fill-only files: {', '.join(sorted(FILL_FILES))} — a key they set on top "
          f"of an English copy is the merge doing its job, not a duplicate)")
    hard += dup_total

    # 4. Search-index coverage (SOFT for now — best-effort)
    indexed = collect_indexed_tabs(root)
    seltabs = collect_selecttab_ids(root)
    not_indexed = sorted(t for t in seltabs if t not in indexed)
    print(f"\n[4] Tabs used via SelectTab but missing from NavSearch index: "
          f"{len(not_indexed)}  (SOFT/best-effort)")
    for t in not_indexed:
        rel, ln = seltabs[t]
        print(f"    warn  {t}   e.g. {rel}:{ln}")
    print(f"    (indexed tabs: {len(indexed)}; SelectTab ids seen: {len(seltabs)})")
    soft += len(not_indexed)

    # 5. Locale parity (SOFT — EN fallback is by design)
    print("\n[5] Locale parity (enUS keys without a native translation):")
    print(f"    enUS defines {len(enus)} keys")
    for loc in LOCALES:
        if loc == "enUS":
            continue
        gap = enus - set(defined[loc])
        pct = 100 * (len(enus) - len(gap)) / max(1, len(enus))
        print(f"    {loc}: {len(defined[loc]):5d} translated · "
              f"{len(gap):5d} still English · {pct:5.1f}% covered")
        soft += 0  # informational only
    if "--parity" in args:
        for loc in LOCALES:
            if loc == "enUS":
                continue
            gap = sorted(enus - set(defined[loc]))
            print(f"\n    --- {loc} missing {len(gap)} ---")
            for k in gap:
                print(f"      {k}")

    print("\n" + "=" * 70)

    # 6. Local function called before it is declared (HARD -- runtime nil call)
    ubl = find_use_before_local(root, toc_files)
    print(f"\n[6] Local function called before its declaration: {len(ubl)}")
    for rel, ln, name, decl in ubl[:40]:
        print(f"    HARD  {rel}:{ln}  calls {name}()  declared line {decl}")
    if len(ubl) > 40:
        print(f"    ... and {len(ubl) - 40} more")
    hard += len(ubl)

    # 7. Locale strings whose quoting changes what Lua reads (HARD -- kills the file)
    broken = find_broken_locale_strings(root)
    print(f"\n[7] Locale strings Lua would not read as intended: {len(broken)}")
    for rel, ln, rest in broken[:20]:
        print(f"    HARD  {rel}:{ln}  parsing stops at: {rest}")
    if len(broken) > 20:
        print(f"    ... and {len(broken) - 20} more")
    hard += len(broken)

    # 8. ns:Foo() on a dot-declared function (HARD -- silently shifts every argument)
    shifted = find_colon_call_on_dot_function(root, toc_files)
    print(f"\n[8] Colon call on a dot-declared ns function: {len(shifted)}")
    for rel, ln, name, first, decl in shifted[:20]:
        print(f"    HARD  {rel}:{ln}  ns:{name}(...) -> {first} becomes ns   ({decl})")
    if len(shifted) > 20:
        print(f"    ... and {len(shifted) - 20} more")
    hard += len(shifted)

    # 9. ns.Foo() called but never defined (HARD -- a dead control the user can click)
    undef = find_undefined_ns_calls(root, toc_files)
    print(f"\n[9] ns functions called but never defined: {len(undef)}")
    for name, rel, ln in undef[:20]:
        print(f"    HARD  ns.{name}()   {rel}:{ln}")
    if len(undef) > 20:
        print(f"    ... and {len(undef) - 20} more")
    hard += len(undef)

    # 10. Every command listed in Modules/CommandList.lua must actually be routed
    # (HARD -- the list is shown to players, so an entry that no longer works is
    # the addon telling someone to type something that does nothing). Added 6 Aug
    # 2026 with the list itself: three promises had to be corrected that week
    # because nothing checked them.
    listed = check_command_list(root)
    print(f"\n[10] Commands listed to players but not routed: {len(listed)}")
    for cmd in listed[:20]:
        print(f"    HARD  {cmd}   listed in Modules/CommandList.lua")
    hard += len(listed)

    # 11. Two spells in one spec asking for the same key (HARD since 7 Aug 2026).
    #
    # A throwaway harness found 8 of these across 7 specs that morning, including
    # Warrior asking three spells to sit on Ctrl+F1. Nothing in the build noticed.
    # It ran SOFT for exactly as long as it took to work out what each one was,
    # because this file cannot see the difference between a real clash and a
    # harmless one on its own.
    #
    # Now it can, and all eight are settled, so it fails the build:
    #   - Three were DEAD DATA. Carve went in 11.0.0, Butchery and Void Bolt in
    #     12.0.0, and four more Survival abilities with them. Two spells that do
    #     not exist were fighting over Shift+1.
    #   - Two pairs genuinely cannot coexist and now say so with `excludes`:
    #     Death Sweep IS Blade Dance under Metamorphosis, and Arms picks
    #     Bladestorm OR Ravager from one choice node.
    #   - Three were real and got real keys: Frostscythe moved off Howling
    #     Blast's Shift+1, Crash Lightning off Chain Lightning's, and the three
    #     Warrior cooldowns lost a wish for a key the standard reserves for the
    #     player's trinket anyway.
    #
    # So a hit here now means one of two things, and both deserve a stopped
    # build: a new clash, or a spell that stopped existing.
    conflicts = check_keybind_wish_conflicts(root)
    print(f"\n[11] Spells in one spec wanting the same key: {len(conflicts)}")
    for cls, spec, key, names in conflicts[:20]:
        print(f"    HARD  {cls} spec {spec}: {key} wanted by {', '.join(names)}")
    hard += len(conflicts)

    # [12] The guard that eats return values. Invisible by reading: the first
    # variable is right and the rest are nil, so the bug shows up as a "?" or a
    # missing label somewhere far from the line that caused it.
    trunc = check_and_guard_truncation(root)
    print(f"\n[12] Multi-assignment behind an `and` guard: {len(trunc)}")
    for fname, line, call, count in trunc[:20]:
        print(f"    HARD  {fname}:{line}  {call}() feeds {count} names, "
              f"but `and` returns only the first")
    hard += len(trunc)

    tm_hard, tm_soft = check_translation_markup(root)
    print(f"\n[13] Translations that break their own markup: {len(tm_hard)}")
    for loc, key, rel, ln, why in tm_hard[:20]:
        print(f"    HARD  {loc}  {key}   {rel}:{ln}  — {why}")
    hard += len(tm_hard)
    print(f"     proper nouns translated away: {len(tm_soft)}  (SOFT)")
    for loc, key, rel, ln, why in tm_soft[:12]:
        print(f"    warn  {loc}  {key}   {rel}:{ln}  — {why}")
    soft += len(tm_soft)

    emoji = check_emoji_in_strings(root)
    print(f"\n[14] Emoji inside a string the player sees: {len(emoji)}")
    for rel, ln, key, ch in emoji[:20]:
        print(f"    HARD  {rel}:{ln}  {key}  contains {ch!r} — WoW's font draws an empty box")
    hard += len(emoji)

    keepen = check_keep_english(root)
    print(f"\n[15] Keys that must stay English, translated anyway: {len(keepen)}")
    for rel, ln, key, got, want in keepen[:20]:
        print(f"    HARD  {rel}:{ln}  {key}  is {got!r} — Blizzard's own name is {want!r}")
    hard += len(keepen)

    # ------------------------------------------------------------------
    # [16] The mirror of [10]: routed but neither listed nor classified.
    #
    # 🔴 Check [10] has always asked whether every LISTED command is routed, and the
    # answer has always been yes. On 18 Aug 2026 the comment in CommandList.lua wrote
    # down the mirror question — "nobody asked" — added nine missing features by hand,
    # and stopped there. Two weeks later five more had slipped past, including
    # `/mh discord`, which carried NavSearch keywords that could never match because
    # NavSearch indexes MH_COMMANDS and nothing else. A manual fix to a recurring drift
    # buys one fortnight; this is the check that was named and not built.
    #
    # ns.MH_UNLISTED_ON_PURPOSE holds the developer probes and the aliases of listed
    # commands. Anything routed, unlisted and not in there is a command nobody
    # classified — which is the only question this check asks.
    # ⚠️ "\n".join, not "".join: read_lines() ends in splitlines(), so the endings are
    # already gone and gluing with "" puts the whole file on one line — which made the
    # exclusion set below look absent and this check scream about all 108. My own
    # scanner reading something other than what I assumed, for the second time today.
    core_src = "\n".join(read_lines(os.path.join(root, "Core.lua")))
    cmdlist_src = "\n".join(read_lines(os.path.join(root, "Modules", "CommandList.lua")))
    routed_names = set(re.findall(r'msg\s*==\s*"([a-z0-9_]+)"', core_src))
    routed_names |= set(re.findall(r'msg:match\(\s*"\^([a-z0-9_]+)', core_src))
    listed_names = set(re.findall(r'cmd\s*=\s*"/mh\s+([a-z0-9_]+)', cmdlist_src))
    # `[\r\n]+\}` and not `\n\}`: this file is CRLF, which CLAUDE.md warns about and
    # which silently made the set look absent on the first run.
    m_excl = re.search(r'MH_UNLISTED_ON_PURPOSE\s*=\s*\{(.*?)[\r\n]+\}', cmdlist_src, re.S)
    excluded = set(re.findall(r'"([a-z0-9_]+)"', m_excl.group(1))) if m_excl else set()
    unclassified = sorted(routed_names - listed_names - excluded)
    # The counts print every run on purpose. A "0" here is only meaningful if the three
    # sets were actually read; on the first run the exclusion regex silently matched
    # nothing and the check reported all 108 as broken. Numbers that add up are the
    # positive control — a 0 beside "0 classified" would be the tell.
    print(f"\n[16] Commands routed but neither listed nor classified: {len(unclassified)}"
          f"\n     ({len(routed_names)} routed · {len(listed_names)} listed · "
          f"{len(excluded)} classified as unlisted-on-purpose)")
    for name in unclassified[:20]:
        print(f"    HARD  /mh {name}  — add it to MH_COMMANDS, or to MH_UNLISTED_ON_PURPOSE")
    if not m_excl:
        print("    HARD  MH_UNLISTED_ON_PURPOSE not found — this check cannot mean anything")
        hard += 1
    hard += len(unclassified)

    # [17] GitHub issue templates must parse, or the "new issue" page silently loses them.
    # ⚠️ A broken template does not error anywhere WE look -- GitHub just drops it from the
    # chooser and the reporter gets a blank box, which is exactly the state that produced zero
    # issues in four months. Added 31 Aug 2026 with bug_report.yml, because "I read it carefully"
    # is not a check.
    tdir = os.path.join(root, ".github", "ISSUE_TEMPLATE")
    tpl = sorted(f for f in os.listdir(tdir) if f.endswith((".yml", ".yaml"))) \
        if os.path.isdir(tdir) else []
    broken, unchecked = [], False
    try:
        import yaml
        for f in tpl:
            try:
                with open(os.path.join(tdir, f), encoding="utf-8") as fh:
                    yaml.safe_load(fh)
            except Exception as e:
                broken.append((f, str(e).splitlines()[0]))
    except ImportError:
        unchecked = True

    print(f"\n[17] GitHub issue templates that parse: "
          f"{'not checked (no PyYAML)' if unchecked else f'{len(tpl) - len(broken)}/{len(tpl)}'}")
    for f, why in broken:
        print(f"    HARD  .github/ISSUE_TEMPLATE/{f} — {why}")
    hard += len(broken)
    if not tpl:
        # Not fatal, but say it out loud: silence here could mean "all fine" or "wrong folder".
        print("    SOFT  no templates found — check the path before believing this is clean")
        soft += 1

    # ------------------------------------------------------------------
    # [18] The mirror of [1]: DEFINED but never mentioned anywhere in code.
    #
    # 🔴 Check [1] has always asked "is every key we call actually defined?" and the answer
    # has always been yes. Nobody asked the other way round until 2 Sep 2026, when B6 went
    # looking for DELVE_TIP_UNMEASURED to add a line to it and found it in all seven language
    # files and in no code path at all. Nobody has ever seen that string. It was translated
    # seven times, counted as done by every audit, and shown to no one.
    #
    # That is the same shape as [16] versus [10], and as the fill() shadow measurement of
    # 30 Jul: this repo keeps building the forward check and leaving the mirror unbuilt.
    #
    # ⚠️ SOFT, AND A CANDIDATE LIST RATHER THAN A VERDICT. Two reasons it cannot be hard:
    #   1. Keys can be built at runtime ("DELVE_TIP_" .. slug). Check [1] counts those as a
    #      blind spot every run, and every one of them would look dead here.
    #   2. A key mentioned in a data table (descKey = "CMDLIST_REPORT") is live, so the scan
    #      below looks for the bare string ANYWHERE outside the language packs rather than
    #      only inside ns:L(). Coarse on purpose: it over-counts references, which means it
    #      under-reports dead keys. Missing one costs nothing; calling a live key dead would
    #      get a real string deleted.
    code_paths = [os.path.join(root, "Core.lua"), os.path.join(root, "UI.lua"),
                  os.path.join(root, "Locales", "Locale.lua")]
    code_paths += module_files(root)
    code_paths += sorted(glob.glob(os.path.join(root, "Addons", "**", "*.lua"), recursive=True))
    mentioned = set()
    for p in code_paths:
        if not os.path.isfile(p):
            continue
        for m in re.finditer(r'\b([A-Z][A-Z0-9_]{3,})\b',
                             "\n".join(read_lines(p))):
            mentioned.add(m.group(1))

    # ✅ THE PREFIXES ARE NOW MEASURED, NOT GUESSED. This used to hold a hand-written tuple
    # ("CHANGELOG_", "LANG_LABEL_", "BINDING_") -- my guess at what gets built at runtime,
    # which is precisely the kind of list that is wrong in ways nobody notices. collect_
    # references() already saw every `ns:L("PREFIX_" .. x)` call while counting check [1]'s
    # blind spot; it simply threw the literal away. It hands them over now, so this check
    # excludes the prefixes the code ACTUALLY builds.
    DYNAMIC_PREFIXES = tuple(sorted(dyn_prefixes)) + ("CHANGELOG_", "LANG_LABEL_", "BINDING_")
    # 16 Nov 2026: `<KEY>_1217` is never named in code on purpose -- Locales/Locale.lua ns:L
    # swaps it in for <KEY> on a 12.1.7+ client (k .. "_1217"). It is live exactly when its
    # base key is. Without this the patch-day texts were listed as dead.
    def _patch_variant_live(k):
        # 30 Dec 2026: the same for `<KEY>_HC` and `<KEY>_HCNOTE` (a Hardcore realm, ns._hcOn) and `<KEY>_SF`
        # (a Self-Found character, ns._sfOn).
        return any(k.endswith(s) and k[:-len(s)] in mentioned for s in ("_1217", "_HC", "_HCNOTE", "_SF"))
    unreachable = sorted(k for k in enus
                         if k not in mentioned
                         and not _patch_variant_live(k)
                         and not k.startswith(DYNAMIC_PREFIXES))

    # 📌 GROUPED, BECAUSE A FLAT LIST OF 226 IS A LIST NOBODY READS. The first run printed
    # exactly that, and it buried the one key this check was built for underneath a hundred
    # DELVE_CHAT_<slug>_ROUTE siblings that are obviously assembled at runtime.
    #
    # The signal is the SHAPE of the group: a family of forty is a constructed name, while a
    # LONE key nobody mentions is the suspicious one -- DELVE_TIP_UNMEASURED has no siblings,
    # which is exactly why it was dead and they are not.
    families: dict[str, list[str]] = {}
    for k in unreachable:
        parts = k.split("_")
        families.setdefault("_".join(parts[:2]) if len(parts) > 2 else k, []).append(k)
    singles = sorted(k for fam in families.values() if len(fam) == 1 for k in fam)
    groups = sorted(((p, len(v)) for p, v in families.items() if len(v) > 1),
                    key=lambda t: -t[1])

    print(f"\n[18] enUS keys defined but never mentioned in code: {len(unreachable)}  (SOFT)")
    print(f"     (scanned {len(code_paths)} code files; {len(mentioned)} distinct "
          f"upper-case tokens seen)")
    print(f"     runtime-built prefixes excluded, read from the code rather than guessed: "
          f"{', '.join(sorted(dyn_prefixes)) or '(none found)'}")
    if groups:
        print(f"     families (almost certainly built at runtime — {len(groups)} of them):")
        for p, n in groups[:8]:
            print(f"       {p}_*  ×{n}")
        if len(groups) > 8:
            print(f"       ... and {len(groups) - 8} more families")
    print(f"     🔴 LONE keys with no siblings — these are the ones worth reading: {len(singles)}")
    for k in singles[:30]:
        print(f"     SOFT  {k}")
    if len(singles) > 30:
        print(f"     ... and {len(singles) - 30} more")
    soft += 1 if singles else 0

    # ------------------------------------------------------------------
    # [19] Raid tip spell ids, held against DBM's own boss mods.
    #
    # 🔴 WHY DBM AND NOT US. Rob ran a Coiled Isle encounter on 2 Sep 2026 and could not
    # follow our advice. Ula'tek measured by hand: of four ids one drove a real DBM
    # warning, one sat in an aura-sound option (the DoT of a DIFFERENT cast, under our
    # line saying "dodge"), one only in a --TODO comment, and one existed in no
    # installed addon. Our own tip text ends with "She never appeared on the PTR" --
    # honest, and printed after four lines that read as fact.
    #
    # Rob picked the yardstick and the argument is right: DBM's ids are exercised every
    # week in real pulls by people who hear about it the moment a warning fires on the
    # wrong thing. Ours came from datamining, here from before the boss existed.
    #
    # 📌 BASELINE, NOT A WALL. 31 ids fail today. A check that fails the build on all of
    # them gets switched off within a week and then catches nothing; one that says
    # nothing is equally useless. So the measured backlog is SOFT and anything NOT in
    # tools/tip_baseline.json is NEW and HARD. It cannot fix the existing mess, but
    # it stops the next id being written the way 1290779 was -- and the file shrinks as
    # lines are rewritten.
    #
    # ⚠️ ABSENT is a strong flag, never proof: DBM warns only on what it chooses to warn
    # on. What it does prove is that nobody held the id against that mod.
    try:
        import json as _json
        import tip_audit as _audit
        rows, _ = _audit.classify()
        base_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                 "tip_baseline.json")
        known = {}
        if os.path.exists(base_path):
            with open(base_path, encoding="utf-8") as fh:
                known = (_json.load(fh) or {}).get("known") or {}
        known_pairs = set()
        for k, entries in known.items():
            for e in entries:
                known_pairs.add((k, e[0]))

        # ⚠️ KEEP THIS TUPLE IN STEP WITH tip_audit's verdicts. On 3 Sep 2026 the audit
        # gained "AURA-OF" (DBM has the id, but as the aura of a DIFFERENT cast — the
        # Ula'tek trap that started the whole audit) and this list did not, so the one
        # finding it was built to catch vanished from the lint output while the report
        # still printed it. A new verdict that its consumer does not know about is a
        # check that got quieter, not stricter.
        bad = [(k, i, v) for (k, i, v) in rows if v in ("ABSENT", "WEAK", "AURA-OF")]
        fresh = [t for t in bad if (t[0], t[1]) not in known_pairs]
        stale = [p for p in known_pairs
                 if p not in {(k, i) for (k, i, _v) in bad}]

        print(f"\n[19] Raid tip spell ids not backed by a DBM warning: "
              f"{len(bad)} ({len(fresh)} new)")
        for k, i, v in fresh[:20]:
            print(f"    HARD  {k}  {i}  {v} — not in the measured baseline, so this is "
                  f"newly written. Check DBM's mod before shipping it.")
        hard += len(fresh)
        if bad and not fresh:
            print(f"     all {len(bad)} are the known backlog "
                  f"(tools/tip_baseline.json) — SOFT")
            soft += 1
        if stale:
            # Not a failure: it means somebody fixed a line. Say so, and ask for the
            # baseline to shrink, or it slowly becomes a licence for anything.
            print(f"     ✅ {len(stale)} baseline entr{'y' if len(stale) == 1 else 'ies'} "
                  f"no longer fail — remove them from tip_baseline.json")
    except Exception as exc:  # noqa: BLE001
        # A checker that dies quietly is worse than no checker. Say why.
        print(f"\n[19] Raid tip spell ids: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [20] A keybind entry that names a spell id in its own comment, without carrying it.
    #
    # 🔴 WHY THIS EXISTS — 7 Sep 2026, and it is the cheapest lesson of the week.
    # KeybindRoles_Priest.lua had `["Void Eruption"] = { ... }` with `228260` written in the
    # trailing comment ON THE SAME LINE. Blizzard renamed the spell to Voidform in 12.0.0; the
    # id never changed. The lookup goes by name, so the entry stopped matching, F1 silently
    # went to Power Infusion, and the cheat sheet printed a name no player could find. Had that
    # number been an `id` field instead of a comment, the rename would have broken nothing.
    #
    # The same shape hit the Hunter (Multi-Shot replaced by Wild Thrash) and the Druid (spells
    # never added at all). One maintenance problem, three classes, and all three failed silently
    # -- `0 did not fit` every time, because nothing falls over when nothing is placed.
    #
    # So: if the comment already knows the number, the entry must carry it. Machine-checkable,
    # and it would have caught the Priest case the day it was written.
    #
    # ⚠️ SOFT on purpose. The id migration is deliberately incremental (Paladin was the pilot),
    # so failing the build on it would block work rather than guide it. It names files and
    # counts, which is what makes a backlog shrink.
    #
    # 🔴 AND DO NOT AUTO-FILL FROM THIS. The number in a comment is a CANDIDATE, not the
    # entry's id: those comments also carry talent ids, cooldown durations in milliseconds and
    # ids of related spells ("JustAC SpellCooldowns 5217=30s"). Taking the first big number and
    # writing it into the table would be exactly the plausible guess this repo forbids. Fill
    # them the way the Druid, Priest and Hunter entries were filled: from a client dump, one
    # class at a time. This check says WHERE to look, not what to write.
    #
    # 📌 "A WRONG ID IS WORSE THAN NONE" USED TO STAND HERE UNQUALIFIED, and it was measured
    # the same evening -- so here is what it actually costs, because the size of the risk is
    # what decides how carefully these get filled.
    #
    # Prot Paladin: the spellbook reports `Blessed Hammer` under base id 35395, since it
    # overrides Crusader Strike. `byId[35395]` therefore found the *Crusader Strike* entry
    # (specs {70}); Rob is spec 66, so it failed the spec test -- and because the lookup picked
    # its winner before testing, `["Blessed Hammer"]` (specs {66}) was never tried. Unclassified.
    #
    # ✅ That shadowing is fixed (`KeybindAutoMap.lua`, 7 Sep): the candidates are walked in the
    # same order as before and the first one that ALSO passes the spec test wins. So a wrong id
    # now falls back to the name in every case where the entry it hit belongs to another spec.
    #
    # ⚠️ WHICH NARROWS THE RULE RATHER THAN RETIRING IT. A wrong id is still worse than none
    # when the entry it lands on passes the spec test too -- same class, same spec, wrong spell.
    # That case is rarer and it is silent, so the instruction is unchanged: fill from a dump.
    # 📌 And the DATA is not what needed repairing here, which is why the migration rule in
    # SPEC_32 §5c stands as written: carry the id you measured, and never a guessed one.
    try:
        missing_ids = []
        for path in sorted(glob.glob(os.path.join(root, "Modules", "KeybindRoles_*.lua"))):
            rel = os.path.relpath(path, root).replace("\\", "/")
            with open(path, "r", encoding="utf-8", errors="replace") as fh:
                for n, line in enumerate(fh, 1):
                    m = re.match(r'\s*\["([^"]+)"\]\s*=\s*\{(.*)\}\s*,?\s*(--.*)?$', line)
                    if not m:
                        continue
                    name, body, comment = m.group(1), m.group(2), m.group(3) or ""
                    if re.search(r'\bid\s*=\s*\d+', body):
                        continue
                    # Five digits or more: spell ids are big, and this avoids reading
                    # priorities, spec ids and key numbers as if they were spell ids.
                    nums = [int(x) for x in re.findall(r'\b(\d{5,})\b', comment)]
                    if nums:
                        missing_ids.append((rel, n, name, nums))

        print(f"\n[20] Keybind entries naming a spell id in the comment but not carrying it: "
              f"{len(missing_ids)}  (SOFT)")
        if missing_ids:
            print("     A renamed spell breaks these silently — the id is already known here.")
            per_file = {}
            for rel, _n, _name, _nums in missing_ids:
                per_file[rel] = per_file.get(rel, 0) + 1
            for rel in sorted(per_file, key=lambda k: -per_file[k]):
                print(f"       {per_file[rel]:>3}  {rel}")
            for rel, n, name, nums in missing_ids[:8]:
                print(f"     SOFT  {rel}:{n}  {name} → id = {nums[0]}")
            if len(missing_ids) > 8:
                print(f"     ... and {len(missing_ids) - 8} more")
            soft += 1
    except Exception as exc:  # noqa: BLE001
        # Same rule as [19]: a checker that dies quietly is worse than no checker.
        print(f"\n[20] Keybind id migration: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [21] A foreign-language block built on every client.
    #
    # 16 Oct 2026, measured by Rob: 48,137 KB after login, 23,592 KB after collectgarbage(). The packs
    # deDE/frFR/esES/ptBR/itIT/ruRU/esMX only exist on that client, but the mixed files wrote
    # `fill("deDE", { ... })` / `merge(ns._mhLocales and ns._mhLocales.deDE, { ... })` — Lua builds the
    # table BEFORE the call can see the pack is missing, so every client built every language and threw
    # it away. All 497 blocks now start `if ns._mhLocales and ns._mhLocales.XX then`, checked byte for
    # byte against a dump of every pack for all 8 client locales. A new block without that guard leaks
    # again — HARD, because the fix is one line and the leak is invisible.
    try:
        ungated = []
        call = re.compile(r'^\s*(fill\("(deDE|frFR|esES|ptBR|itIT|ruRU|esMX)"|'
                          r'merge\(ns\._mhLocales and ns\._mhLocales\.(deDE|frFR|esES|ptBR|itIT|ruRU|esMX)\b)')
        for path in sorted(glob.glob(os.path.join(root, "Locales", "*.lua"))):
            rel = os.path.relpath(path, root).replace("\\", "/")
            with open(path, "r", encoding="utf-8", errors="replace") as fh:
                for n, line in enumerate(fh, 1):
                    if call.match(line):
                        ungated.append((rel, n, line.strip()[:70]))
        print(f"\n[21] Foreign-language blocks built on every client (no pack check in front): {len(ungated)}")
        if ungated:
            print("     Start the line with `if ns._mhLocales and ns._mhLocales.XX then` and end the call with ` end`.")
            for rel, n, text in ungated[:8]:
                print(f"     HARD  {rel}:{n}  {text}")
            if len(ungated) > 8:
                print(f"     ... and {len(ungated) - 8} more")
            hard += 1
    except Exception as exc:  # noqa: BLE001
        print(f"\n[21] Ungated language blocks: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [22] C3 (plan deel 2, 10 Nov 2026): RELEASE_NOTES.md and docs/SITE_SEIN.md name only commands the code routes and
    # Locales keys that exist. Italic labels in the release text are matched to Locales text and SHOWN with their key:
    # an existence check cannot tell which window a word belongs to (the 3 Nov "Skip" fault: TOUR_CM_SKIP exists, on
    # the welcome tour). See tools/release_text_check.py.
    try:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import release_text_check as rtc
        c3_hard, c3_soft, c3_labels, c3_info = rtc.run(root)
        print(f"\n[22] Release text and site noticeboard name things that exist: {len(c3_hard)} HARD, "
              f"{len(c3_soft)} to check  (control {'OK' if c3_info['control_ok'] else 'FAILED'})")
        for h in c3_hard[:20]:
            print(f"     HARD  {h}")
        for s in c3_soft[:20]:
            print(f"     SOFT  {s}")
        for rel, n, lab, hits in c3_labels[:20]:
            print(f"     label {rel}:{n}  *{lab}* -> " + ", ".join(f"{k} ({f})" for k, f in hits[:2]))
        hard += len(c3_hard) + (0 if c3_info["control_ok"] else 1)
        soft += len(c3_soft)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[22] Release text: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [23] C1 (plan deel 2, 10 Nov 2026): every literal RegisterEvent name against Blizzard's own event list
    # (tools/blizzard_events_snapshot.json). "nakijken", never HARD: how complete that list is was not measured.
    # The 8 Aug 2026 fault (LEARNED_SPELL_IN_TAB) is the positive control. See tools/event_check.py.
    try:
        import event_check as evc
        c1_lines, c1_total, c1_stale, c1_ok = evc.run(root)
        print(f"\n[23] Registered events not in Blizzard's list: {c1_total} to check  "
              f"(control {'OK' if c1_ok else 'FAILED'})")
        for line in c1_lines[:40]:
            print(f"     {line}")
        for s in c1_stale:
            print(f"     SOFT  STALE {s}")
        soft += c1_total + len(c1_stale) + (0 if c1_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[23] Registered events: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [24] CLAUDE.md length (plan deel 7, Rob 11 Nov 2026: "350 is goed"). It grew 521 -> 543 lines in three days; the
    # longer it gets, the more of it is skimmed. Rule for trimming: a lesson only leaves CLAUDE.md when a script enforces
    # it or it is pure history (then it goes to docs/CLAUDE_HISTORIE.md). SOFT: a reminder, never a blocker.
    claude_limit = 350
    claude_md = os.path.join(root, "CLAUDE.md")
    if os.path.isfile(claude_md):
        with open(claude_md, encoding="utf-8", errors="replace") as fh:
            claude_lines = sum(1 for _ in fh)
        over = claude_lines > claude_limit
        print(f"\n[24] CLAUDE.md length: {claude_lines} lines (limit {claude_limit})")
        if over:
            print(f"     SOFT  {claude_lines - claude_limit} over: move enforced or historical text to "
                  f"docs/CLAUDE_HISTORIE.md")
            soft += 1
    else:
        print("\n[24] CLAUDE.md length: NOT CHECKED — file not found")
        soft += 1

    # [25] C5 (opdracht 7, Rob 11 Nov 2026 "Ja, bouw het"): every named window on UIParent can be resized with
    # Shift+scroll, or is exempt with a reason. See tools/window_check.py.
    try:
        import window_check as wc
        c5_lines, c5_hard, c5_soft, c5_ok = wc.run(root)
        print(f"\n[25] Windows that cannot be resized: {c5_hard}  (control {'OK' if c5_ok else 'FAILED'})")
        for line in c5_lines:
            print(f"     {line}")
        hard += c5_hard + (0 if c5_ok else 1)
        soft += c5_soft
    except Exception as exc:  # noqa: BLE001
        print(f"\n[25] Windows: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [26] /mh selftest's number list (Modules/SelftestData.lua) is generated by `run data_check --emit` from the same
    # scanner as C2. Out of date = the in-game selftest checks an old list. SOFT: regenerate, never a blocker.
    try:
        import data_check as dc
        current = dc.selftest_current()
        print(f"\n[26] Selftest number list up to date: {'yes' if current else 'NO'}")
        if not current:
            print("     SOFT  run `run data_check --emit` and commit Modules/SelftestData.lua")
            soft += 1
    except Exception as exc:  # noqa: BLE001
        print(f"\n[26] Selftest list: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [27] Commands only WE use (/mh selftest, /mh partytest, probes) never in the text players read for the current
    # version: RELEASE_NOTES.md, docs/CURSEFORGE_<ver>.md, the in-game CHANGELOG_<ver>_* lines. Rob, 12 Nov 2026 ("Ja,
    # bouw dat"), after 5.1.0 announced /mh selftest. The list is DEV_ONLY in tools/release_text_check.py. HARD.
    # Proof: the two 5.1.0 lines (commit eb3e22a removed them) must be caught; counter-proof: off switches must not.
    try:
        import release_text_check as rtc
        d_hard, d_info = rtc.dev_only_check(root)
        print(f"\n[27] Commands only we use, in player text (v{d_info['version']}): {len(d_hard)} HARD  "
              f"(control {'OK' if d_info['control_ok'] else 'FAILED'}: proof {d_info['proof']}/2, "
              f"counter {d_info['counter']})")
        print(f"     read: {', '.join(d_info['files'])} ({d_info['changelog_lines']} changelog lines)")
        for h in d_hard:
            print(f"     HARD  {h}  -> leave it out, or move it to CHANGELOG.md")
        for m in d_info["missing"]:
            print(f"     SOFT  {m} — file missing, not checked")
        for w in d_info["stale"]:
            print(f"     SOFT  DEV_ONLY '{w}' — nothing routes this command any more: remove it from the list")
        hard += len(d_hard) + (0 if d_info["control_ok"] else 1)
        soft += len(d_info["missing"]) + len(d_info["stale"])
    except Exception as exc:  # noqa: BLE001
        print(f"\n[27] Dev-only commands: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [28] Buttons whose text is probably wider than the button (Rob, 12 Nov 2026, via sparring: "Ja, bouw dat"; the
    # 21.png "Weapon trainers" case). An estimate from the locale packs: SOFT. See tools/button_width_check.py.
    try:
        import button_width_check as bwc
        b_lines, b_n, b_ok, (b_proof, b_counter) = bwc.run(root)
        print(f"\n[28] Buttons probably too narrow for their text: {b_n}  (SOFT; control "
              f"{'OK' if b_ok else 'FAILED'}: proof {b_proof}, counter-proof {b_counter})")
        for line in b_lines:
            print(f"     {line}")
        soft += 1 if b_n else 0
        hard += 0 if b_ok else 1
    except Exception as exc:  # noqa: BLE001
        print(f"\n[28] Button widths: NOT CHECKED — {type(exc).__name__}: {exc}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1

    # [29] `X and false or Y` is always Y in Lua (Rob, 18 Nov 2026, via sparring: "ja"). HARD.
    afo, afo_ok = check_and_false_or(root)
    print(f"\n[29] `and false or` (always the right-hand value in Lua): {len(afo)}  "
          f"(control {'OK' if afo_ok else 'FAILED'})")
    for rel, n, text in afo:
        print(f"     HARD  {rel}:{n}  {text[:110]}")
    hard += len(afo) + (0 if afo_ok else 1)

    # [30] Rob's own character names in shipped or public text (Sparring 26-11, 26 Nov 2026). HARD.
    pv, pv_info = check_private_names(root)
    if not pv_info["ran"]:
        print(f"\n[30] Own character names in shipped/public text: NOT CHECKED — {pv_info['why']}")
        print("     SOFT  this check proves nothing this run; do not read silence as clean")
        soft += 1
    else:
        print(f"\n[30] Own character names in shipped/public text: {len(pv)}  "
              f"(control {'OK' if pv_info['control_ok'] else 'FAILED'}; {pv_info['why']}; {pv_info['files']} files)")
        for rel, n, name, text in pv[:40]:
            print(f"     HARD  {rel}:{n}  {text[:110]}")
        hard += len(pv) + (0 if pv_info["control_ok"] else 1)

    # [31] The Forever class checker (tools/class_check.py; Rob via Sparring 30 Nov 2026: "a en be ja", then "class_check
    # in de lint als SOFT [31], alleen bij Forever-bestanden in de commit"). SOFT: it reports kinds of mistakes, never blocks.
    soft += check_class(root)
    # [32] Forever coverage (tools/forever_coverage.py; Rob via Sparring 02-12, 2 Dec 2026: "ik zeg ja"): a NEW spell
    # that no MH text explains (vs tools/forever_coverage_baseline.json). SOFT.
    soft += check_coverage(root)

    # [33] Top-level globals without `local` (code review A3; Sparring 05-12, 5 Dec 2026: "een echt globaal lek: dat
    # mag HARD"). HARD: the first run found 0 after skipping forward-declared locals (`local X` ... `X = function`).
    # A deliberate global the game looks up by name goes into _GLOBAL_OK_RE, with the reason.
    try:
        gl, gl_ok = check_global_leaks(root)
        print(f"\n[33] Top-level names without `local` (land in _G): {len(gl)}  "
              f"(control {'OK' if gl_ok else 'FAILED'})")
        for rel, n, text in gl[:40]:
            print(f"     HARD  {rel}:{n}  {text[:110]}")
        hard += len(gl) + (0 if gl_ok else 1)
    except Exception as exc:  # noqa: BLE001 - a broken check must say so, not stop the lint
        print(f"\n[33] Top-level globals: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [34] The two toc files in step (code review C4; Rob via Sparring 05-12, 5 Dec 2026: "ik denk dat die 3 er nog
    # voor kunnen"). SOFT: a different order is only a risk when a file uses something a later file defines.
    try:
        tm, tf, t_ok = check_toc_sync(root)
        print(f"\n[34] Forever toc vs retail toc: {len(tm)} in another order, {len(tf)} only in the Forever toc "
              f"without a top `if not ns.IS_FOREVER` stop  (SOFT; control {'OK' if t_ok else 'FAILED'})")
        for f in tm[:40]:
            print(f"     SOFT  order: {f}")
        for f in tf[:20]:
            print(f"     SOFT  only Forever, runs on retail too?: {f}")
        soft += (1 if tm or tf else 0) + (0 if t_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[34] Toc sync: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [35] Tooltip PostCalls must check tooltip data for secret values (6 Dec 2026, a player's Discord error). HARD.
    try:
        ts, ts_ok = check_tooltip_secret_guard(root)
        print(f"\n[35] Tooltip PostCalls that read their data without a secret-value check: {len(ts)}  "
              f"({check_tooltip_secret_guard.judged} PostCall sites judged; control {'OK' if ts_ok else 'FAILED'})")
        for rel, n, cb in ts[:40]:
            print(f"     HARD  {rel}:{n}  callback {cb}")
        hard += len(ts) + (0 if ts_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[35] Tooltip secret guard: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [36] Tooltip text compared with a fixed English word (klus 10, 23 Dec 2026). SOFT.
    try:
        et, et_ok = check_english_tooltip_words(root)
        print(f"\n[36] Tooltip text compared with a fixed English word (blind on other client languages): {len(et)}  "
              f"(SOFT; control {'OK' if et_ok else 'FAILED'})")
        for rel, n, w in et[:40]:
            print(f"     SOFT  {rel}:{n}  \"{w}\"")
        soft += (1 if et else 0) + (0 if et_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[36] English tooltip words: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [37] Our own names in a string players can read (Rob via Sparring 24-12, 24 Dec 2026). HARD.
    try:
        pn, pn_ok, pn_files = check_people_names(root)
        print(f"\n[37] Names of the people behind MH in a string: {len(pn)}  "
              f"({pn_files} files; control {'OK' if pn_ok else 'FAILED'})")
        for rel, n, w, s in pn[:60]:
            at = max(0, s.find(w) - 50)
            print(f"     HARD  {rel}:{n}  ...{s[at:at + 110]!r}")
        hard += len(pn) + (0 if pn_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[37] Names in strings: NOT CHECKED — {type(exc).__name__}: {exc}")
        soft += 1

    # [38] The Hardcore versions of the class texts still fit those texts (30 Dec 2026). HARD.
    try:
        hb, hb_n, hb_ok = check_hardcore_texts(root)
        print(f"\n[38] Hardcore text swaps that no longer fit the class texts: {len(hb)}  "
              f"({hb_n} swaps judged; control {'OK' if hb_ok else 'FAILED'})")
        for line in hb[:40]:
            print(f"     HARD  {line}")
        hard += len(hb) + (0 if hb_ok else 1)
    except Exception as exc:  # noqa: BLE001
        print(f"\n[38] Hardcore texts: NOT CHECKED — {type(exc).__name__}: {exc}")
        hard += 1

    print("=" * 70)
    print(f"HARD issues: {hard}   SOFT notes: {soft}")
    print("=" * 70)
    return 1 if hard else 0


if __name__ == "__main__":
    sys.exit(main())
