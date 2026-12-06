# SurrounDead-Modding

Scaffold for new SurrounDead UE4SS Lua mods (game 0.8.0, UE4SS 4.0.0).

```
./new-mod.sh Foo            # creates ./SD-KranesFoo (git init -b main, remote LeeKrane/SD-KranesFoo, no commit)
./new-mod.sh Foo /tmp/x "Kranes Foo"   # custom target and Nexus title
tests/smoke.sh              # checks the scaffold end to end (needs lua, luac, rg, unzip, python3, git 2.28+)
```

`template/` is the skeleton. `__MOD__` (`SD-KranesFoo`) and `__TITLE__` (`Kranes Foo`) are substituted; `TODO` markers in README, NEXUS.bbcode and TESTING.md are yours to fill. `MODPACK.md` is the modpack install guide and mod registry. Sibling `SD-*` dirs are separate repos and ignored here.
