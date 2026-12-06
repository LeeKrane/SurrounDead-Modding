#!/usr/bin/env bash
set -euo pipefail
version="${1:?usage: scripts/build.sh v<version>}"
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"
python3 - "$root" "$version" <<'PY'
import os, re, sys, zipfile
root, version = sys.argv[1:3]
mod = [m for m in os.listdir(os.path.join(root, "mods")) if not m.startswith(".")]
assert len(mod) == 1, mod
mod = mod[0]
src = os.path.join(root, "mods", mod)
out = os.path.join(root, "dist", f"{mod}-{version}.zip")
dev = re.compile(r"^(selftest|probe|dev)([_-].*)?\.lua$")
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    for d, _, files in sorted(os.walk(src)):
        for f in sorted(files):
            if dev.match(f):
                continue
            p = os.path.join(d, f)
            z.write(p, os.path.join(mod, os.path.relpath(p, src)))
print(out)
PY
