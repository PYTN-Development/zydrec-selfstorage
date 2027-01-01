# Vinewood Self Storage

A FiveM MLO under the Olympic Freeway in Los Santos. Customize each of the 16 garages, 3 maintenance rooms and 3 electrical rooms.

Each unit has its own lighting and a wall switch near the entrance. A wooden footbridge connects the rooftops. One ladder leads up from the yard beside garage 7, and two more connect the roofs to the tram tracks.

**Zydrec** · Original creator · [Original map](https://github.com/Zydrec/ff-selfstorage) · [Discord](https://discord.gg/kp5C6J47vj)<br>
**PYTN** · Fork author and maintainer · [Showcase](https://medal.tv/games/gta-v/clips/1C3C9o77kG6jGk9iVeZ?invite=cr-MSxsRzQsMjQwMDgzNjc) · [Discord](https://discord.gg/pytn)

[Installation](#installation) · [Floor plan](storage-units-map.jpg) · [Documentation](DOCS.md) · [Changelog](#changelog) · [License](license.md)

## Installation

1. Download the `.zip` file and extract it.
2. Drag the `zydrec-selfstorage` folder into your server's `resources` folder.
3. Open `server.cfg` and add this line before any scripts that use the map.

   ```cfg
   ensure zydrec-selfstorage
   ```

4. Save `server.cfg` and start your server.

You can change the room layouts, lighting, roof access and NPC spawns in [config.lua](zydrec-selfstorage/config.lua).

## Layout previews

Each garage can use any of the 16 furnished layouts below. Several garages can share the same layout while keeping their own doors and numbers.

[![Full layouts for garages 01–16, with furnished maintenance and electrical rooms below](storage-units-full.jpg)](storage-units-full.jpg)

Garages, maintenance rooms and electrical rooms also come in basic and empty layouts.

| Basic | Empty |
| --- | --- |
| [![Garage with the stocked shelf, maintenance room with a workbench and electrical room with panels and a desk](storage-units-basic.jpg)](storage-units-basic.jpg) | [![Garage, maintenance room and electrical room without furniture or loose props](storage-units-empty.jpg)](storage-units-empty.jpg) |

## Changelog

### 3.0.0

- Added a choice of 16 furnished layouts per garage.
- Reduced interior YMAPs to one per room.
- Removed the `disabled` layout to avoid 22 extra YMAPs for fixed doors.
- Added separate toggles for the footbridge and each ladder.
- Made NPC spawn blocking optional.
- Added on/off lighting per garage and room.
- Added a single wall switch to each garage and room.
- Added synced lighting exports.
- Adjusted character lighting at doorways.
- Improved room detection on spawn and in first person.
- Removed duplicate outdoor lights.

### 2.1.0

- Added the option to close off individual garages and rooms (`disabled`).
- Added the option to toggle the footbridge and ladders (`Config.RoofAccess`).
- Fixed lighting in garages and maintenance rooms.
- Corrected garage boundaries.
- Reorganized `config.lua`.
- Organized `stream/` by file type.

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

### 1.3.0

- Added unique interiors to garages 1–13.
- Swapped three pairs of garage numbers.
- Added the `zydrec_` prefix to custom MLO assets.
