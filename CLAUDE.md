# SurrounDead mods

Each `SD-*` dir is its own git repo, tracked here as a submodule (the pin only moves when you commit it here). New mod: `./new-mod.sh <Name>` (see README.md). Scaffold changes: edit `template/`, run `tests/smoke.sh`.

Conventions and Release checklist apply to `SD-Kranes*` mods built from this scaffold. SD-Coop follows its own files. Do not retrofit existing mods unless asked.

## Game facts
- SurrounDead 0.8.0 (Steam 1645820, UE 5.6.1), UE4SS 4.0.0. Linux runs via Proton, launch option `WINEDLLOVERRIDES="dwmapi=n,b" %command%`.
- Install path: `SurrounDead/Binaries/Win64/ue4ss/Mods/<Name>/` with `enabled.txt` and `Scripts/`. Load check: fresh timestamps in `ue4ss/UE4SS.log`; grep with `rg -F "[SD-KranesX]"`.
- Never ship UE4SS inside a mod: a second copy overwrites `dwmapi.dll` and `mods.txt`.
- Pull `UE4SS.log` yourself.
- Only pre-hooks fire; post-hooks never do. Wrap every game call in `pcall`.
- Run Lua only on the game thread: `LoopInGameThreadWithDelay` and `ExecuteInGameThreadWithDelay`, never `LoopAsync`, `ExecuteWithDelay` or `ExecuteAsync`. Pass named functions, not inline ones. Off-thread Lua corrupts the mod's Lua state and crashes later (`Ref was not function`, access violation at a tiny address). Prefer polling with `FindAllOf` over `NotifyOnNewObject`, which can fire on the loading thread. The template selftest rejects the three off-thread calls and inline callbacks to `ExecuteInGameThread`.
- Ctrl+R hot reload and Ctrl+H header dump crash the game. Restart after every Lua edit.
- F5 is the game's save key, F1-F3 taken by the Keybinds mod. Use Ctrl+F-keys for hotkeys.
- Nexus returns 403 to fetches.
- Dev loop: symlink `mods/<Name>` into the game's `Mods/` folder. For scripted in-game tests run `devtools/devrc.sh on` (game-thread Lua bridge, see `devtools/KranesDevRC/README.md`), and `devtools/devrc.sh off` when testing ends. It is never left enabled or shipped.

## Conventions
- Repo, mod folder, zip, log prefix: `SD-Kranes<Name>`. Remote `git@github.com:LeeKrane/SD-Kranes<Name>.git`, branch `main`.
- Tags `vMAJOR.MINOR`, first release `v0.1`. The tag is the only version source.
- Every mod has `debug = false` in `config.lua`; verbose lines go through `log.debug` (prefix `[SD-Kranes<Name>] debug:`), always-on lines through `log.info`.
- Lua: 4-space indent, `require` for modules, logic in pure modules so `selftest.lua` runs under plain Lua. `selftest.lua`, `probe.lua`/`probe_*`/`probe-*`, `dev.lua`/`dev_*`/`dev-*` are never zipped. Probes live in `probe/` outside `mods/`.
- LICENSE MIT "Krane"; add other holders only when the mod derives from their work.
- Public docs: mention SDCoop only if the mod's behaviour depends on co-op; client-side mods do not mention it or multiplayer. No hot-reload, FPS or unrelated-crash warnings.
- `CHANGELOG.md`: newest version first, one `## vX.Y` heading per release, one short line per change in plain player words (what changed in game, no code, file or setting names).
- README, NEXUS.bbcode and TESTING.md must agree. Mark a case tested only once the user tested it.
- Install text says extract into `Mods/`, never the game root. UE4SS cannot be linked as a Nexus requirement.

## MODPACK.md
Install guide and registry for the SurrounDead 0.8.0 modpack: one table row per mod (link, install path, notes). Third-party mods are documented, not vendored: no mod source, game files, UE4SS binaries or release archives in this repo. Update a mod's row in the same change whenever its behavior, dependencies or config change. Commits touching only the pack are descriptive of what changed in the pack.

## Release checklist
1. Run `devtools/devrc.sh off`. Remove probes, diagnostics, plans, specs, HANDOFF. No "former version" wording; no stale "not tested" lines.
2. Add `showcase.jpg` (compressed from PNG) near the top of README.
3. Add the version's section to `CHANGELOG.md`.
4. Squash to one commit `add mod`, tag `v0.1`, push. Fix after release: amend, force-push, re-tag, delete the old release.
5. CI builds the GitHub release zip. The user uploads it by hand on Nexus with the NEXUS.bbcode text; write the file-options text; the Nexus changelog is the `CHANGELOG.md` section.
6. LAST step, after the Nexus page is live: add or update the mod's row (version, Nexus link, install, notes) in `MODPACK.md`.
