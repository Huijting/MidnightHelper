"""tools/fcq_check.py — offline check of Modules/ForeverClassQuests.lua (17 Nov 2026, Bouwchat 17-11).

Runs tools/fcq_check.lua with the Lua interpreter: every class x race x faction, levels 1-60, every quest state.
Then checks that every FCQ_* key the module names (and every key the walk used) exists in enUS.lua and nlNL.lua.
Proves the code runs and the texts exist; NOT that quest ids, places or names are right (only the game does).
Use: `run fcq_check` via tools/_probe.py (job in probe_job.txt).
"""
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

TOOLS = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(TOOLS)
LUA = r"C:\Users\RobHu\AppData\Local\Programs\Lua\bin\lua.exe"
MODULE = os.path.join(REPO, "Modules", "ForeverClassQuests.lua")
# 27 Dec 2026: one process per class, side by side (one process for all took 4 minutes).
CLASSES = ["DRUID", "WARLOCK", "WARRIOR", "SHAMAN", "ROGUE", "HUNTER", "PALADIN", "PRIEST", "MAGE"]
WORKERS = max(1, (os.cpu_count() or 4) - 2)  # leave two cores for the game and the pc


def has_key(text, key):
    return re.search(r"^\s*" + re.escape(key) + r"\s*=", text, re.M) is not None


def main():
    def one(cls):
        return cls, subprocess.run([LUA, os.path.join(TOOLS, "fcq_check.lua"), MODULE, cls],
                                   capture_output=True, text=True, encoding="utf-8", errors="replace")
    used, bad, total = set(), False, 0
    with ThreadPoolExecutor(WORKERS) as pool:
        for cls, res in pool.map(one, CLASSES):
            errors = 0
            for line in res.stdout.splitlines():
                if line.startswith("KEY:"):
                    used.add(line[4:])
                elif line.startswith("ERROR "):
                    errors += 1
                    if errors <= 5:
                        print(line)
                else:
                    print(line)
            if res.stderr.strip():
                print("STDERR:", res.stderr.strip())
            m = re.search(r"^runs (\d+), errors (\d+)", res.stdout, re.M)
            runs = int(m.group(1)) if m else 0
            total += runs
            # a class that walked almost nothing is a broken check, not a clean one
            if res.returncode != 0 or errors or runs < 1000 or int(m.group(2)):
                bad = True
                print(f"{cls}: FAIL ({errors} errors, {runs} runs, exit {res.returncode})")
    print(f"all classes: {total} runs")

    mod = open(MODULE, encoding="utf-8").read()
    written = set(re.findall(r'"(FCQ_[A-Z0-9_]+)"', mod))
    keys = sorted(written | used)
    for loc in ("enUS", "nlNL"):
        text = open(os.path.join(REPO, "Locales", loc + ".lua"), encoding="utf-8").read()
        missing = [k for k in keys if not has_key(text, k)]
        print(f"{loc}: {len(keys)} FCQ keys (named in the module or used by the walk), missing {len(missing)}: {missing}")
        bad = bad or bool(missing)
    # Positive control: a key that certainly exists must be found by the same test.
    en = open(os.path.join(REPO, "Locales", "enUS.lua"), encoding="utf-8").read()
    print("control FCQ_LINE_FMT found:", has_key(en, "FCQ_LINE_FMT"))
    print("RESULT:", "FAIL" if bad else "OK")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
