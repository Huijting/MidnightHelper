# -*- coding: utf-8 -*-
"""The nightly check (C1 + C2) WITHOUT Claude: run by GitHub Actions (.github/workflows/nightcheck.yml).

Trial from 10 Dec 2026 (Sparring 10-12, on Rob's "Ik volg jouw advies op" about usage): the same fixed scripts the
Claude routine "MH nachtcontrole" runs, next to it. On 17 Dec the two logs are compared (docs/NACHTCONTROLE.md against
docs/NACHTCONTROLE_ACTIONS.md). The Claude routine stays on until then.

What it does, in order:
  C1  tools/event_snapshot.py --out <temp> --write  (a FRESH event list of live/ptr/forever from Gethe/wow-ui-source)
      then tools/event_check.py against that temp list (MH_EVENT_SNAPSHOT), and compares the fresh builds with the
      snapshot in the repo ("behind" = the bouwchat should run `run event_snapshot --write`).
  C2  tools/data_check.py --c2  (every number against the newest DB2 on wago.tools).
Rules:
  - A part that fails (network, wago down, exit code, missing RESULT line, positive control FAILED) is written as
    "NIET GEDRAAID (<reason>)", NEVER as clean. Its open points are then left as they were (not closed, not renewed).
  - Every point is "nieuw" or "al open sinds <date>"; the open list lives in docs/NACHTCONTROLE_ACTIONS.json.
  - It only writes docs/NACHTCONTROLE_ACTIONS.md (one entry per run, newest at the bottom) and that json file.
  - It reports, never repairs. Everything is "nakijken", never "fout".
Usage (local or CI):  python tools/nightcheck_actions.py [--dry]   (--dry prints the entry and writes nothing)
"""
import datetime
import io
import json
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
LOG = os.path.join(ROOT, "docs", "NACHTCONTROLE_ACTIONS.md")
STATE = os.path.join(ROOT, "docs", "NACHTCONTROLE_ACTIONS.json")
REPO_SNAP = os.path.join(HERE, "blizzard_events_snapshot.json")
HEADER = """# Nachtcontrole via GitHub Actions — events en spel-nummers (C1 + C2), PROEF

Logboek van `.github/workflows/nightcheck.yml` + `tools/nightcheck_actions.py` (sinds 10 dec 2026, proef; Sparring
10-12 op Robs "Ik volg jouw advies op" over verbruik). Zelfde vaste scripts als de Claude-routine (`docs/NACHTCONTROLE.md`),
zonder Claude. Op **17 dec** vergelijken we beide logboeken; de Claude-routine blijft tot dan aan.

- Netwerk weg, wago niet bereikbaar, een script faalt of een positieve controle faalt = **NIET GEDRAAID**, nooit schoon.
- Per punt: **nieuw** of **al open sinds <datum>** (lijst in `docs/NACHTCONTROLE_ACTIONS.json`).
- Meldt alleen, repareert nooit. Alles is "nakijken", nooit "fout". Nieuwste regel onderaan.

---
"""


def run(cmd, env=None):
    """(exit code, output). A crash or timeout is a failed run, never a clean one."""
    try:
        p = subprocess.run([sys.executable] + cmd, cwd=ROOT, env=env, capture_output=True, timeout=1500)
        out = (p.stdout or b"").decode("utf-8", "replace") + (p.stderr or b"").decode("utf-8", "replace")
        return p.returncode, out
    except Exception as e:  # noqa: BLE001
        return 99, "could not run %s: %s" % (" ".join(cmd), e)


def reason_of(out, rc):
    for pat in (r"gamedata: (.+)", r"(urlopen error .+)", r"(HTTP Error \d+[^\n]*)", r"(positive control FAILED[^\n]*)",
                r"(NOT CHECKED[^\n]*)", r"([A-Za-z]*Error: [^\n]+)"):
        m = re.search(pat, out)
        if m:
            return m.group(1).strip()[:160]
    return "exit code %d" % rc


def c1(env):
    tmp = os.path.join(tempfile.mkdtemp(prefix="mh_c1_"), "events.json")
    rc, out = run(["tools/event_snapshot.py", "--out", tmp, "--write"], env)
    if rc != 0 or not os.path.isfile(tmp):
        return {"ran": False, "why": "eventlijst ophalen: " + reason_of(out, rc)}
    e2 = dict(env)
    e2["MH_EVENT_SNAPSHOT"] = tmp
    rc, out = run(["tools/event_check.py"], e2)
    if rc != 0 or "positive control" not in out:
        return {"ran": False, "why": "event_check: " + reason_of(out, rc)}
    if "positive control" in out and ": OK" not in out.split("positive control", 1)[1].splitlines()[0]:
        return {"ran": False, "why": "positieve controle C1 FAILED"}
    with open(tmp, encoding="utf-8") as fh:
        fresh = json.load(fh)["branches"]
    builds = {b: fresh[b]["build"] for b in fresh}
    behind = []
    try:
        with open(REPO_SNAP, encoding="utf-8") as fh:
            repo = json.load(fh)["branches"]
        for b, v in builds.items():
            rb = repo.get(b, {}).get("build")
            if rb != v:
                behind.append("%s %s -> %s" % (b, rb, v))
    except Exception as e:  # noqa: BLE001
        behind.append("repo-snapshot onleesbaar: %s" % e)
    items = {}
    game = "?"
    for line in out.splitlines():
        m = re.match(r"^(retail|Forever) \(", line)
        if m:
            game = m.group(1)
        m = re.match(r"^\s+nakijken\s+(\S+)\s+(.*)$", line)
        if m:
            items["C1 %s %s" % (game, m.group(1))] = m.group(2).strip()
    return {"ran": True, "builds": builds, "behind": behind, "items": items}


def c2(env):
    rc, out = run(["tools/data_check.py", "--c2"], env)
    if "RESULT:" not in out:
        return {"ran": False, "why": reason_of(out, rc)}
    if rc != 0 or "positive controls OK" not in out:
        return {"ran": False, "why": reason_of(out, rc)}
    builds = {}
    m = re.search(r"SpellName: ([^)]*)\)", out)
    if m:
        for part in m.group(1).split(";")[0].split(","):
            bits = part.split()
            if len(bits) == 2:
                builds[bits[0]] = bits[1]
    blind = re.search(r"blind spot: (\d+)", out)
    npc = re.search(r"npc lines:\s+(\d+)", out)
    items = {}
    kind = "?"
    for line in out.splitlines():
        m = re.match(r"^\s{2}(\w+)\s+\d+ distinct numbers", line)
        if m:
            kind = m.group(1)
        m = re.match(r"^\s+nakijken\s+(\d+)\s+(.*)$", line)
        if m:
            items["C2 %s %s" % (kind, m.group(1))] = m.group(2).strip()
        m = re.match(r"^\s+\.\.\. and (\d+) more", line)
        if m:
            items["C2 %s (+%s niet getoond)" % (kind, m.group(1))] = ""
    return {"ran": True, "builds": builds, "items": items,
            "blind": blind.group(1) if blind else "?", "npc": npc.group(1) if npc else "?"}


def mark(items, state, today):
    """Lines '   nakijken KEY — where (nieuw | al open sinds D)' and the new open list for these keys."""
    lines, now = [], {}
    for k, where in sorted(items.items()):
        since = state.get(k)
        now[k] = since or today
        lines.append("  - nakijken `%s` %s — %s" % (k, ("(" + where + ")") if where else "",
                                                     "al open sinds %s" % since if since else "**nieuw**"))
    return lines, now


def main():
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8", errors="replace")
    dry = "--dry" in sys.argv[1:]
    env = dict(os.environ)
    # Never trust a cached builds list: an old list would make a dead wago look alive.
    cache = os.path.join(env.get("LOCALAPPDATA") or os.path.expanduser("~"), "MidnightHelper", "gamedata_cache")
    try:
        os.remove(os.path.join(cache, "builds.json"))
    except OSError:
        pass
    now = datetime.datetime.now(datetime.timezone.utc)
    today = now.date().isoformat()
    try:
        with open(STATE, encoding="utf-8") as fh:
            state = json.load(fh).get("open", {})
    except Exception:  # noqa: BLE001
        state = {}

    r1, r2 = c1(env), c2(env)
    run_id = env.get("GITHUB_RUN_ID", "lokaal")
    head = "- [%s] 🤖 **Actions-nachtcontrole** (run %s) — " % (now.strftime("%Y-%m-%d %H:%M UTC"), run_id)
    parts, sub, new_state = [], [], {}
    for name, r in (("C1", r1), ("C2", r2)):
        if not r["ran"]:
            parts.append("%s: **NIET GEDRAAID** (%s)" % (name, r["why"]))
            # keep this part's open points as they were: not seen is not closed
            new_state.update({k: v for k, v in state.items() if k.startswith(name + " ")})
            continue
        lines, keep = mark(r["items"], {k: v for k, v in state.items() if k.startswith(name + " ")}, today)
        new_state.update(keep)
        fresh = sum(1 for k in r["items"] if k not in state)
        b = r["builds"]
        bs = "live %s / ptr %s / forever %s" % (b.get("live", "?"), b.get("ptr", "?"), b.get("forever", "?"))
        if name == "C1":
            parts.append("C1: %d nakijken (%d nieuw), controle OK, builds %s, snapshot repo: %s" % (
                len(r["items"]), fresh, bs, ("achter (" + "; ".join(r["behind"]) + ")") if r["behind"] else "actueel"))
        else:
            parts.append("C2: %d nakijken (%d nieuw), controle OK, blinde vlek %s, npc-regels %s, builds %s" % (
                len(r["items"]), fresh, r["blind"], r["npc"], bs))
        sub += lines
        closed = sorted(k for k in state if k.startswith(name + " ") and k not in r["items"])
        if closed:
            sub.append("  - niet meer gezien (%s): %s" % (name, ", ".join("`%s`" % k for k in closed)))
    entry = head + ". ".join(parts) + "." + ("\n" + "\n".join(sub) if sub else "") + "\n"
    print(entry)
    if dry:
        return 0 if (r1["ran"] and r2["ran"]) else 2
    if not os.path.isfile(LOG):
        with open(LOG + ".tmp", "w", encoding="utf-8", newline="\n") as fh:
            fh.write(HEADER)
        os.replace(LOG + ".tmp", LOG)
    with open(LOG, encoding="utf-8") as fh:
        text = fh.read()
    with open(LOG + ".tmp", "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text.rstrip("\n") + "\n\n" + entry)
    os.replace(LOG + ".tmp", LOG)
    with open(STATE + ".tmp", "w", encoding="utf-8", newline="\n") as fh:
        json.dump({"updated": today, "open": new_state}, fh, indent=1, sort_keys=True)
        fh.write("\n")
    os.replace(STATE + ".tmp", STATE)
    # Exit 0 even when a part did not run: the log line IS the report, and the push must still happen.
    return 0


if __name__ == "__main__":
    sys.exit(main())
