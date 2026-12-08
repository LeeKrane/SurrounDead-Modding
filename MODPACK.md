# SurrounDead modpack

SurrounDead (Steam 1645820) modpack, game 0.8.0 only. Mods are not stored here: install each from its link.

## Setup

Game folder: `~/.local/share/Steam/steamapps/common/SurrounDead` (Linux), `C:\Program Files (x86)\Steam\steamapps\common\SurrounDead` (Windows). Mods go into `SurrounDead/Binaries/Win64` (holds `dwmapi.dll` and `ue4ss/`).

- **Linux (Proton):** force a Proton version in Steam, Properties, Compatibility before the first install. Set the launch option `WINEDLLOVERRIDES="dwmapi=n,b" %command%` (with another UE4SS-based loader: `"dwmapi,dsound=n,b"`); without it mods have no effect. Check `ue4ss/UE4SS.log` for fresh timestamps.
- **Windows:** extract the mod archive into `Binaries\Win64`, replacing files. No launch option.
- Install SDCoop first: the upstream 0.12.5 archive provides the only UE4SS (4.0.0). Never run a second UE4SS: any mod shipping its own overwrites `dwmapi.dll` and `mods.txt`.
- Same game and mod versions for all players. Back up saves first. Mods for 0.7.1g crash 0.8.0.
- Paks go into `SurrounDead/Content/Paks/mods/` (create it; Linux paths are case-sensitive). Lua mods go into `Binaries/Win64/ue4ss/Mods/`.
- Uninstall by deleting the installed files. To remove UE4SS, delete `dwmapi.dll` and `ue4ss/`.
- Antivirus may delete helper executables: whitelist the game folder.
- Unverified: SDCoop's Steam helper under Proton (use IP joining otherwise).

## Mods

| Mod | Link | Install | Notes |
|---|---|---|---|
| SDCoop | https://github.com/Chepchek/SurrounDead-Coop/releases (dev fork: [LeeKrane/SD-Coop](https://github.com/LeeKrane/SD-Coop) `main`, kept in sync with upstream) | extract the [0.12.5 archive](https://github.com/Chepchek/SurrounDead-Coop/releases/tag/v0.12.5) into the game folder (UE4SS, Steam helper); it replaces `ue4ss/Mods/SDCoop/config.ini`: back that up first and put it back; last step: copy [`addons/SDCoop/scripts/sdc_vehseats.lua`](addons/SDCoop/scripts/sdc_vehseats.lua) from this repo over `ue4ss/Mods/SDCoop/scripts/sdc_vehseats.lua` (our own extra-seats script with measured rows, rebased on 0.12.5; not upstream); uninstall: delete `dwmapi.dll` and `ue4ss/` | v0.12.5; co-op, alpha; includes the large-inventory restore fix (upstream since 0.12.4); all players need the same version (0.12.5 changed the network messages); `ue4ss/Mods/SDCoop/keys.ini` holds your per-host player key: never share it; config `ue4ss/Mods/SDCoop/config.ini` |
| MiniMap | https://www.nexusmods.com/surroundead/mods/161 | `Minimap/` | needs a GPS; settings `config.lua` |
| Scavenger's QoL | https://www.nexusmods.com/surroundead/mods/182 | `ScavengersQoL/` | regular zip, not zDEV; settings `Scripts/config.lua` |
| SD Stacks | https://www.nexusmods.com/surroundead/mods/163 | `SD_Stacks/` (adjustable version, no pak) | conflicts with any mod editing item data assets (Krane's Bigger Containers and SD Armory edit some; check stacks still apply) |
| SD Storage | https://www.nexusmods.com/surroundead/mods/164 | `SD_Storage/` | after loading a save, wait about 15 s |
| Krane's Bigger Backpacks | https://www.nexusmods.com/surroundead/mods/193 | `SD-KranesBiggerBackpacks/` (unzip into `ue4ss/Mods/`; delete an old `KranesBiggerBackpacks/` folder) | v0.4; own mod ([source](https://github.com/LeeKrane/SD-KranesBiggerBackpacks)); doubles all 13 backpacks; host grows bags from older saves in place (worn, nested, vehicles, storage, ground), nested bags keep their items; all players need the same version; empty bags before removing |
| Krane's Status Warning | https://www.nexusmods.com/surroundead/mods/195 | `SD-KranesStatusWarning/` (unzip into `ue4ss/Mods/`; delete the old `SD-KranesVitalWarning/`) | v0.4; own mod ([source](https://github.com/LeeKrane/SD-KranesStatusWarning)); popup and beep when Health, Hunger, Thirst or Radiation run low, and when equipped gear, attachments, batteries or respirator filters wear down; client-side only; settings `Scripts/config.lua` |
| Krane's Skip Intro | https://www.nexusmods.com/surroundead/mods/196 | `SD-KranesSkipIntro/` (unzip into `ue4ss/Mods/`) | v1.1; own mod ([source](https://github.com/LeeKrane/SD-KranesSkipIntro)); skips the "Press any key" screen; optional: delete `Content/Movies/UE5 Intro.mp4` to skip the intro video; settings `Scripts/config.lua`; Linux only tested |
| Krane's Vanity Slots | https://www.nexusmods.com/surroundead/mods/197 | `SD-KranesVanitySlots/` (unzip into `ue4ss/Mods/`) | v0.3; own mod ([source](https://github.com/LeeKrane/SD-KranesVanitySlots)); vanity looks for worn slots, or hide a slot; wardrobe Ctrl+F2 with inventory open; works with SDCoop; all players need the same version; settings `Scripts/config.lua` |
| CL50 NVG Enhancer | https://www.nexusmods.com/surroundead/mods/128 | pak `CL50_NVG_ENHANCER_P.pak` | untested |
| Nailed Bat - Restored | https://www.nexusmods.com/surroundead/mods/185 | `TH_RestoredNailedBat_Probe/` + pak `TH_RestoredNailedBat_P.pak` | recipe missing: reopen the bench or press F8 |
| SD Armory VanillaPlus SMG to Sidearm | https://www.nexusmods.com/surroundead/mods/186 | pak `SD_Armory_VanillaPlus_SMGtoSidearm_P.pak` | v1.0.0; about 1.15x damage on about 48 firearms, lower RPM on some; AR45, MP5, BlackOps MP5, Vector, P90 move to the sidearm slot; all players need the pak; built for 0.8.0 except `BP_BenelliM4Pickup` (642 bytes in the game, 648 in the pak): suspect if crashes continue |
| Krane's Bigger Containers | https://www.nexusmods.com/surroundead/mods/199 | pak `KranesBiggerContainers_P.pak` + `SD-KranesBiggerContainers/` (unzip into `ue4ss/Mods/`); from source: `python3 build.py --install` (needs repak, see its README) | v0.2; own mod ([source](https://github.com/LeeKrane/SD-KranesBiggerContainers)); ammo tin, large toolbox, lunch box, med bag 10x10; military secure container, weapons case 10x20; host grows containers from older saves in place (inventory, nested, stashes); all players need the same version; empty the containers before removing; build aborts after a game update until the patch table is redone; untested: nested containers, stashes and vehicles, co-op clients |
| Vicinity Loot | https://www.nexusmods.com/surroundead/mods/191 | `VicinityLoot/`; local patch: in `Scripts/main.lua` give `BindKey` a third `modName` argument and pass `ModifierKey[modName]` to `RegisterKeyBind` (empty table without one), then bind with `Config.LootModifier` and `Config.ReportModifier` | v1.1.0; `^` pulls loot from bodies within 60 m into the nearest body, Ctrl+F3 logs a report; `Scripts/config.lua`: `LootKey = 0xC0`, `LootModifier = ""`, `ReportKey = "F3"`, `ReportModifier = "CONTROL"` (the stock `BACKSLASH` key does nothing on a German keyboard, stock F11 is taken); open: host only in co-op (untested on clients); enlarged body may not show the extra rows (fix: sync `ContainersSettings` rows like SD_Storage, trivial) |
| AutoSortLoot | https://www.nexusmods.com/surroundead/mods/138 | `AutoSortLoot/` (C++ DLL in `dlls/`) | v1.0.7; F9 sorts inventory into matching containers; settings `AutoSortLoot.ini`; overlaps ScavengersQoL Tidy (I), use one at a time; open: host only in co-op (untested on clients) |

Co-op: SDCoop with Krane's Bigger Backpacks (short test) and with Krane's Vanity Slots were tried together. Dropped: SurrounSync (conflicts with SDCoop), 0.7.1g-only mods, Richer Traders, Black Ops Large Coyote Backpack, Use SMGs as Sidearm, Surprise Raids, POI Outbreaks and SWHub (not co-op safe; removed while hunting UE4SS crashes).
