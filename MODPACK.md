# SurrounDead modpack

SurrounDead (Steam 1645820) modpack, game 0.8.0 only. Mods are not stored here: install each from its link.

## Setup

Game folder: `~/.local/share/Steam/steamapps/common/SurrounDead` (Linux), `C:\Program Files (x86)\Steam\steamapps\common\SurrounDead` (Windows). Mods go into `SurrounDead/Binaries/Win64` (holds `dwmapi.dll` and `ue4ss/`).

- **Linux (Proton):** force a Proton version in Steam, Properties, Compatibility before the first install. Set the launch option `WINEDLLOVERRIDES="dwmapi=n,b" %command%` (with another UE4SS-based loader: `"dwmapi,dsound=n,b"`); without it mods have no effect. Check `ue4ss/UE4SS.log` for fresh timestamps.
- **Windows:** extract the mod archive into `Binaries\Win64`, replacing files. No launch option.
- Install SDCoop first: the upstream 0.12.3 archive provides the only UE4SS (4.0.0). Never run a second UE4SS: any mod shipping its own overwrites `dwmapi.dll` and `mods.txt`.
- Same game and mod versions for all players. Back up saves first. Mods for 0.7.1g crash 0.8.0.
- Paks go into `SurrounDead/Content/Paks/mods/` (create it; Linux paths are case-sensitive). Lua mods go into `Binaries/Win64/ue4ss/Mods/`.
- Uninstall by deleting the installed files. To remove UE4SS, delete `dwmapi.dll` and `ue4ss/`.
- Antivirus may delete helper executables: whitelist the game folder.
- Unverified: SDCoop's Steam helper under Proton (use IP joining otherwise); the fork's overlay on the 0.12.3 archive.

## Mods

| Mod | Link | Install | Notes |
|---|---|---|---|
| SDCoop (fork) | https://github.com/LeeKrane/SD-Coop (branch `fix-large-inventory-restore`; fork of [Chepchek/SurrounDead-Coop](https://github.com/Chepchek/SurrounDead-Coop), no release yet) | first extract the upstream [0.12.3 archive](https://github.com/Chepchek/SurrounDead-Coop/releases/tag/v0.12.3) into the game folder (UE4SS, Steam helper), then replace `ue4ss/Mods/SDCoop` with the fork's `mods/SDCoop`; uninstall: delete `dwmapi.dll` and `ue4ss/` | co-op, alpha; fixes restoring large inventories; includes vehicle seats (no extra script); config `ue4ss/Mods/SDCoop/config.ini`; host and clients must run the same build |
| MiniMap | https://www.nexusmods.com/surroundead/mods/161 | `Minimap/` | needs a GPS; settings `config.lua` |
| Scavenger's QoL | https://www.nexusmods.com/surroundead/mods/182 | `ScavengersQoL/` | regular zip, not zDEV; settings `Scripts/config.lua` |
| SD Crafting | https://www.nexusmods.com/surroundead/mods/165 | `SD_Crafting/` + pak `SD_Crafting_P.pak` | conflicts with mods editing `DT_CraftingTableTypes` or loot tables |
| SD Stacks | https://www.nexusmods.com/surroundead/mods/163 | `SD_Stacks/` (adjustable version, no pak) | conflicts with any mod editing item data assets |
| SD Storage | https://www.nexusmods.com/surroundead/mods/164 | `SD_Storage/` | after loading a save, wait about 15 s |
| KranesBiggerBackpacks | https://www.nexusmods.com/surroundead/mods/193 | `KranesBiggerBackpacks/` | v0.2; own mod ([source](https://github.com/LeeKrane/SD-KranesBiggerBackpacks)); doubles all 13 backpacks; empty bags before removing |
| KranesVitalWarning | https://github.com/LeeKrane/SD-KranesVitalWarning/releases | `SD-KranesVitalWarning/` (unzip into `ue4ss/Mods/`) | v0.1; own mod; popup and sound when Health, Hunger, Thirst or Radiation run low; client-side only; settings `Scripts/config.lua` |
| KranesSkipIntro | https://www.nexusmods.com/surroundead/mods/196 | `SD-KranesSkipIntro/` (unzip into `ue4ss/Mods/`) | v1.0; own mod ([source](https://github.com/LeeKrane/SD-KranesSkipIntro)); skips the "Press any key" screen; optional: delete `Content/Movies/UE5 Intro.mp4` to skip the intro video; settings `Scripts/config.lua`; Linux only tested |
| KranesVanitySlots | https://www.nexusmods.com/surroundead/mods/197 | `SD-KranesVanitySlots/` (unzip into `ue4ss/Mods/`) | v0.1; own mod ([source](https://github.com/LeeKrane/SD-KranesVanitySlots)); vanity looks for worn slots, wardrobe Ctrl+F2 with inventory open; works with SDCoop; all players need the same version; settings `Scripts/config.lua` |
| CL50 NVG Enhancer | https://www.nexusmods.com/surroundead/mods/128 | pak `CL50_NVG_ENHANCER_P.pak` | untested |
| Nailed Bat - Restored | https://www.nexusmods.com/surroundead/mods/185 | `TH_RestoredNailedBat_Probe/` + pak `TH_RestoredNailedBat_P.pak` | recipe missing: reopen the bench or press F8; untested with SD Crafting |

Co-op: SDCoop with KranesBiggerBackpacks (short test) and with KranesVanitySlots were tried together. Dropped: SurrounSync (conflicts with SDCoop), 0.7.1g-only mods, Richer Traders, Black Ops Large Coyote Backpack, Use SMGs as Sidearm.
