# Vinewood Self Storage

A FiveM MLO under the Olympic Freeway in Los Santos. Choose `empty`, `basic` or `full` independently for each of the 16 garages, 3 maintenance rooms and 3 electrical rooms.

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

## Room furnishings

Edit [config.lua](zydrec-selfstorage/config.lua) to choose a layout for each location. The `basic` layout keeps the original stocked shelf in garages, the workbench and empty shelves in maintenance rooms, and electrical panels, a switch, outlets and a desk in electrical rooms.

For example, set `[3] = 'basic',` under `garages` to give garage 3 just the shelf.

Use the numbers on the garage signs to match each door to its configuration entry. Garages 14, 15 and 16 run north to south along the east side. The `empty` layout keeps the doors and ceiling lights in place and leaves the space free of furniture and loose props.

## Updates

### 2.0.0

- Added unique interiors to garages 14, 15 and 16.
- Added a 3rd maintenance room beside garage 13.
- Numbered all maintenance and electrical room doors.
- Added `config.lua` to choose `empty`, `basic` or `full` for each garage and room.
- Improved the lighting on the garage doors.
- Added a roof ladder beside garage 7.
- Added a wooden footbridge between the two rooftops.
- Added a ladder from each rooftop to the tram tracks.
- Blocked ambient NPC spawns throughout the storage facility.
- Added a server console notice when a newer version is available on GitHub.

*Maintenance and electrical door model names now end in `_1`, `_2` or `_3` to match the room numbers.*

**Upgrading?** Replace the entire resource so the client scripts and stream files match.

### 1.3.0

- Renamed all custom MLO assets to use the `zydrec_` prefix.
- Added unique interiors to all 13 garages.
- Swapped three pairs of garage numbers for a more logical sequence.

**Upgrading?** Update your housing labels and door lock names for **2 ↔ 3**, **8 ↔ 9** and **10 ↔ 11**. Keep existing rentals and stashes tied to the same doors.

## License

Free to use, modify and share for FiveM with credit to **Zydrec**. No resale or inclusion in paid products or asset packs. See the [license](license.md).
