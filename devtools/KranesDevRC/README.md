# KranesDevRC

Dev-only UE4SS bridge, never shipped. Every 300 ms it runs `~/sdrc/cmd.lua` in the game thread, deletes it, and appends `OK <result>` or `ERR <error>`, then `--END--`, to `~/sdrc/out.txt`. `OUT(s)` in a command appends a line.

Install: `ln -s "$PWD" <game>/SurrounDead/Binaries/Win64/ue4ss/Mods/KranesDevRC`, then restart the game.

Send a command: write it to `cmd.lua.tmp`, then rename it to `cmd.lua` so the game never reads a partial file.
