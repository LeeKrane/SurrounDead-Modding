# KranesDevRC

Dev-only UE4SS bridge, never shipped. Every 300 ms it runs `~/sdrc/cmd.lua` in the game thread, deletes it, and appends `OK <result>` or `ERR <error>`, then `--END--`, to `~/sdrc/out.txt`. `OUT(s)` in a command appends a line.

Enable only while testing: `devtools/devrc.sh on`, restart the game; `devtools/devrc.sh off` afterwards (also deletes a pending `cmd.lua`).

Send a command: `devtools/devrc.sh send cmd.lua` or pipe Lua on stdin; it prints the result. By hand: write `cmd.lua.tmp`, then rename it to `cmd.lua` so the game never reads a partial file.
