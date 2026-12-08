# SurrounDead-Modding

Scaffold for new SurrounDead UE4SS Lua mods (game 0.8.0, UE4SS 4.0.0).

```
./new-mod.sh Foo            # creates ./SD-KranesFoo (git init -b main, remote LeeKrane/SD-KranesFoo, no commit)
./new-mod.sh Foo /tmp/x "Krane's Foo"   # custom target and Nexus title
devtools/devrc.sh on|off    # enable the KranesDevRC test bridge only while testing in game
tests/smoke.sh              # checks the scaffold end to end (needs lua, luac, rg, unzip, python3, git 2.28+)
```

`template/` is the skeleton. `__MOD__` (`SD-KranesFoo`) and `__TITLE__` (`Krane's Foo`) are substituted; `TODO` markers in README, NEXUS.bbcode and TESTING.md are yours to fill. `MODPACK.md` is the modpack install guide and mod registry. `SD-*` dirs are git submodules (each its own repo). After creating a mod's GitHub repo and pushing, register it with `git submodule add git@github.com:LeeKrane/<SD-KranesFoo>.git SD-KranesFoo`; bump pins with `git submodule update --remote` and commit.
