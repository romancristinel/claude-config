#!/usr/bin/env bash
# Împachetează fiecare skills/<nume>/ (cu SKILL.md) în dist/<nume>.skill pentru upload în claude.ai.
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$SRC/dist"
python3 - "$SRC" <<'PY'
import sys, zipfile, pathlib
src = pathlib.Path(sys.argv[1]); out = src / "dist"; n = 0
for d in sorted((src / "skills").iterdir()):
    if not (d.is_dir() and (d / "SKILL.md").is_file()):
        continue
    target = out / f"{d.name}.skill"
    with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(d.rglob("*")):
            if f.is_file():
                z.write(f, pathlib.Path(d.name) / f.relative_to(d))
    print(f"  {target.relative_to(src)}"); n += 1
print(f"{n} skill(s) împachetate." if n else "Niciun skill cu SKILL.md în skills/.")
PY
