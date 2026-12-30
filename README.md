# Vinewood Self Storage

A FiveM MLO under the Olympic Freeway in Los Santos. Choose `disabled`, `empty`, `basic` or `full` independently for each of the 16 garages, 3 maintenance rooms and 3 electrical rooms.

**Zydrec** · Original creator · [Original map](https://github.com/Zydrec/ff-selfstorage) · [Discord](https://discord.gg/kp5C6J47vj)<br>
**PYTN** · Fork author and maintainer · [Showcase](https://medal.tv/games/gta-v/clips/1C3C9o77kG6jGk9iVeZ?invite=cr-MSxsRzQsMjQwMDgzNjc) · [Discord](https://discord.gg/pytn)

[View the floor plan](storage-units-map.jpg) to find all 22 entrances. Maintenance rooms 2 and 3 are on either side of garage 13.

## Layout previews

Each garage has a unique `full` layout. The fourth row shows garages 13–16, including the surf gear, TV and audio repair shop, and table tennis room on the east side.

[![Full layouts for garages 01–16, with furnished maintenance and electrical rooms below](storage-units-full.jpg)](storage-units-full.jpg)

All 16 garages share the same layout in each of the two modes below. Select any Blender preview to view it at full size.

| Basic | Empty |
| --- | --- |
| [![Garage with the stocked shelf, maintenance room with a workbench and electrical room with panels and a desk](storage-units-basic.jpg)](storage-units-basic.jpg) | [![Garage, maintenance room and electrical room without furniture or loose props](storage-units-empty.jpg)](storage-units-empty.jpg) |

## Installation

1. Download and extract the repository ZIP.
2. Copy the `zydrec-selfstorage` folder containing `fxmanifest.lua` into your server's `resources` folder.
3. Disable any previous version. In `server.cfg`, place the map before scripts that depend on its interiors.

## Room settings

Edit [config.lua](zydrec-selfstorage/config.lua) to choose a layout for each location. The `basic` layout keeps the original stocked shelf in garages, the workbench and empty shelves in maintenance rooms, and electrical panels, a switch, outlets and a desk in electrical rooms.

Set an entry to `'disabled'` to replace the entire interior with a fixed, closed door. For example, `[3] = 'disabled',` under `Config.Garages` closes garage 3. The same setting works under `Config.Maintenance` and `Config.Electrical`. Each group has its own numbering.

Use the numbers on the garage signs to match each door to its configuration entry. Garages 14, 15 and 16 run north to south along the east side. The `empty` layout keeps the doors and ceiling lights in place and leaves the space free of furniture and loose props.

## Roof access

Set `Config.RoofAccess = false` in [config.lua](zydrec-selfstorage/config.lua) to remove the footbridge, the ladder beside garage 7 and both ladders to the tram tracks. Set it to `true` (the default) to restore all four together.

## Updates

### 2.1.0

- Added the option to close off individual garages and rooms (`disabled`).
- Added the option to toggle the footbridge and ladders (`Config.RoofAccess`).
- Fixed lighting in garages and maintenance rooms.
- Corrected garage boundaries.
- Reorganized `config.lua`.
- Organized `stream/` by file type.

**Upgrading from 2.0.0?** Replace the entire resource and transfer your settings to the new `config.lua`.

### 2.0.0

- Added layout options for each garage and room in `config.lua` (`empty`, `basic`, `full`).
- Added unique interiors to garages 14–16.
- Added a third maintenance room beside garage 13.
- Numbered the maintenance and electrical room doors.
- Improved garage door lighting.
- Connected the rooftops with a wooden footbridge.
- Added a roof ladder beside garage 7 and two ladders to the tram tracks.
- Blocked ambient NPC spawns across the facility.
- Added update notifications to the server console.

**Upgrading from 1.3.0?** Replace the entire resource. Update any door lock references to the new maintenance and electrical door models ending in `_1`, `_2` or `_3`.

### 1.3.0

- Added unique interiors to garages 1–13.
- Swapped three pairs of garage numbers.
- Added the `zydrec_` prefix to custom MLO assets.

**Upgrading?** Swap housing labels and door lock names for **2 ↔ 3**, **8 ↔ 9** and **10 ↔ 11**. Keep rentals and stashes tied to their original doors.

## License

Free to use, modify and share for FiveM with credit to **Zydrec**. No resale or inclusion in paid products or asset packs. See the [license](license.md).
