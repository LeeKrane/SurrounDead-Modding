#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
lua="${LUA:-lua}"; luac="${LUAC:-luac}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
out="$tmp/SD-KranesSmokeTest"
"$here/new-mod.sh" SmokeTest "$out"

if rg -F -e __MOD__ -e __TITLE__ -e __YEAR__ "$out" --hidden --glob '!.git'; then echo "placeholder left"; exit 1; fi
grep -q "Krane's Smoke Test" "$out/NEXUS.bbcode"
git -C "$out" symbolic-ref --short HEAD | grep -qx main
git -C "$out" remote get-url origin | grep -qx "git@github.com:LeeKrane/SD-KranesSmokeTest.git"
[ -x "$out/scripts/build.sh" ]
grep -qx "## v0.1" "$out/CHANGELOG.md"

find "$out/mods" -name '*.lua' -exec "$luac" -p {} +
(cd "$out/mods/SD-KranesSmokeTest/Scripts" && "$lua" selftest.lua)
for bad in 'LoopAsync(1, f)' 'ExecuteWithDelay(1, f)' 'ExecuteAsync(f)' 'ExecuteInGameThread(function() end)'; do
    printf '%s\n' "$bad" > "$out/mods/SD-KranesSmokeTest/Scripts/bad.lua"
    if (cd "$out/mods/SD-KranesSmokeTest/Scripts" && "$lua" selftest.lua >/dev/null 2>&1); then echo "selftest missed off-thread call: $bad"; exit 1; fi
done
rm "$out/mods/SD-KranesSmokeTest/Scripts/bad.lua"
grep -q 'log.verbose = cfg.debug == true' "$out/mods/SD-KranesSmokeTest/Scripts/main.lua"
touch "$out/mods/SD-KranesSmokeTest/Scripts/probe.lua" "$out/mods/SD-KranesSmokeTest/Scripts/dev.lua" "$out/mods/SD-KranesSmokeTest/Scripts/devices.lua"
(cd "$out" && scripts/build.sh v0.1)
zip="$out/dist/SD-KranesSmokeTest-v0.1.zip"
list="$(unzip -Z1 "$zip")"
! echo "$list" | grep -qvE '^SD-KranesSmokeTest/' || { echo "bad top folder"; exit 1; }
! echo "$list" | grep -qE '/(selftest|probe|dev)([_-][^/]*)?\.lua$' || { echo "dev file shipped"; exit 1; }
echo "$list" | grep -qx 'SD-KranesSmokeTest/enabled.txt'
echo "$list" | grep -qx 'SD-KranesSmokeTest/Scripts/devices.lua'
echo "$list" | grep -qx 'SD-KranesSmokeTest/Scripts/log.lua'

"$here/new-mod.sh" Esc "$tmp/esc" "A/B & C" >/dev/null
grep -qF "[size=5][b]A/B & C[/b][/size]" "$tmp/esc/NEXUS.bbcode"
grep -q "Copyright (c) $(date +%Y) Krane" "$out/LICENSE"
if "$here/new-mod.sh" SmokeTest "$out" 2>/dev/null; then echo "overwrote existing"; exit 1; fi
mkdir -p "$tmp/Mods"
export SD_MODS="$tmp/Mods" SDRC_DIR="$tmp/sdrc"
"$here/devtools/devrc.sh" on >/dev/null
[ "$(readlink "$tmp/Mods/KranesDevRC")" = "$here/devtools/KranesDevRC" ] || { echo "devrc on: no link"; exit 1; }
"$here/devtools/devrc.sh" status | grep -qx on
touch "$tmp/sdrc/cmd.lua"
"$here/devtools/devrc.sh" off >/dev/null
[ ! -e "$tmp/Mods/KranesDevRC" ] && [ ! -e "$tmp/sdrc/cmd.lua" ] || { echo "devrc off left files"; exit 1; }
"$here/devtools/devrc.sh" status | grep -qx off
if "$here/new-mod.sh" bad-name "$tmp/x" 2>/dev/null; then echo "accepted bad name"; exit 1; fi
echo "smoke ok"
