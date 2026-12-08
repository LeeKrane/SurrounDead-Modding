#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mods="${SD_MODS:-$HOME/.local/share/Steam/steamapps/common/SurrounDead/SurrounDead/Binaries/Win64/ue4ss/Mods}"
rc="${SDRC_DIR:-$HOME/sdrc}"
link="$mods/KranesDevRC"
restart() { if pgrep -f SurrounDead-Win64 >/dev/null; then echo "game running: restart it to apply"; fi; }
case "${1:-}" in
  on) mkdir -p "$rc"; ln -sfn "$here/KranesDevRC" "$link"; echo on; restart ;;
  off) rm -f "$link" "$rc/cmd.lua" "$rc/cmd.lua.tmp"; echo off; restart ;;
  status) if [ -L "$link" ]; then echo on; else echo off; fi ;;
  send)
    [ -L "$link" ] || { echo "devrc is off" >&2; exit 1; }
    rm -f "$rc/out.txt"
    cat "${2:--}" > "$rc/cmd.lua.tmp"
    mv "$rc/cmd.lua.tmp" "$rc/cmd.lua"
    for _ in $(seq 100); do
      sleep 0.3
      if grep -q -- '--END--' "$rc/out.txt" 2>/dev/null; then grep -v -- '--END--' "$rc/out.txt"; exit 0; fi
    done
    echo "timeout: game not running or not in the game thread" >&2; exit 1 ;;
  *) echo "usage: devrc.sh on|off|status|send [file]" >&2; exit 2 ;;
esac
