#!/usr/bin/env bash
set -euo pipefail
usage() { echo "usage: new-mod.sh <Name> [target-dir] [\"Nexus Title\"]" >&2; exit 2; }
name="${1:-}"; [ -n "$name" ] || usage
[[ "$name" =~ ^[A-Z][A-Za-z0-9]+$ ]] || { echo "Name must match ^[A-Z][A-Za-z0-9]+\$" >&2; exit 2; }
here="$(cd "$(dirname "$0")" && pwd)"
mod="SD-Kranes$name"
target="${2:-$here/$mod}"
[ ! -e "$target" ] || { echo "exists: $target" >&2; exit 1; }
owner="Krane"
title="${3:-}"
[ -n "$title" ] || title="$owner's $(sed -E 's/([a-z0-9])([A-Z])/\1 \2/g' <<<"$name")"

mkdir -p "$target"
trap 'rm -rf "$target"' ERR
cp -a "$here/template/." "$target/"
mv "$target/mods/__MOD__" "$target/mods/$mod"
t="$(printf '%s' "$title" | sed 's/[\/&\\]/\\&/g')"
grep -rlI -e __MOD__ -e __TITLE__ -e __YEAR__ "$target" | while read -r f; do
  sed -i -e "s/__MOD__/$mod/g" -e "s/__TITLE__/$t/g" -e "s/__YEAR__/$(date +%Y)/g" "$f"
done
git -C "$target" init -q -b main
git -C "$target" remote add origin "git@github.com:LeeKrane/$mod.git"
trap - ERR
echo "$target"
