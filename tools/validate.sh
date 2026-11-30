#!/bin/bash
# Checks that every skill has a SKILL.md with a matching name and a description, a manifest entry,
# and an eval file with at least two cases. Also checks the manifest does not point at missing files.
# Exit 0 = all pass, 1 = a check failed, 2 = could not run.
export PATH=/opt/homebrew/bin:/usr/local/bin:$PATH
ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
command -v python3 >/dev/null || { echo "COULD NOT RUN: python3 missing"; exit 2; }
[ -f "$ROOT/manifest.json" ] || { echo "COULD NOT RUN: manifest.json missing"; exit 2; }
python3 -I - "$ROOT" <<'PY'
import json, os, re, sys
root = sys.argv[1]; bad = []
m = json.load(open(os.path.join(root, "manifest.json")))
listed = {s["name"]: s for s in m["skills"]}
dirs = sorted(d for d in os.listdir(os.path.join(root, "skills")) if os.path.isdir(os.path.join(root, "skills", d)))
if not dirs: bad.append("no skills found, a check with nothing to check proves nothing")
for d in dirs:
    p = os.path.join(root, "skills", d, "SKILL.md")
    if not os.path.isfile(p): bad.append(f"{d}: SKILL.md missing"); continue
    t = open(p).read()
    fm = re.match(r"^---\n(.*?)\n---\n", t, re.S)
    if not fm: bad.append(f"{d}: no frontmatter"); continue
    name = re.search(r"^name:\s*(.+)$", fm.group(1), re.M); desc = re.search(r"^description:\s*(.+)$", fm.group(1), re.M)
    if not name or name.group(1).strip() != d: bad.append(f"{d}: frontmatter name does not match folder")
    if not desc or len(desc.group(1).strip()) < 20: bad.append(f"{d}: description missing or too short")
    if d not in listed: bad.append(f"{d}: not in manifest.json")
    e = os.path.join(root, "evals", d + ".md")
    if not os.path.isfile(e): bad.append(f"{d}: eval file missing")
    elif len(re.findall(r"^## Case ", open(e).read(), re.M)) < 2: bad.append(f"{d}: fewer than 2 eval cases")
for n, s in listed.items():
    for k in ("path", "eval"):
        if not os.path.isfile(os.path.join(root, s[k])): bad.append(f"{n}: manifest {k} points at a missing file")
    if n not in dirs: bad.append(f"{n}: in manifest but no skill folder")
if not os.path.isfile(os.path.join(root, m.get("guardrails", "x"))): bad.append("guardrails file missing")
print(f"validate: {len(dirs)} skills, {len(listed)} manifest entries, " + ("PASS" if not bad else "FAIL"))
for b in bad: print("  -", b)
sys.exit(1 if bad else 0)
PY
