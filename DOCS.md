# Server exports

Call these exports from a server script to read or change the lighting in a storage unit.

| `group` | `index` (door number) |
| --- | --- |
| `'garage'` or `'garages'` | 1–16 |
| `'maintenance'` | 1–3 |
| `'electrical'` | 1–3 |

Pass the door number as an integer. Group names and lighting modes are case-insensitive.

## `GetLighting(group, index)`

Returns the current mode (`'on'` or `'off'`), or `nil` if the group or door number is invalid.

```lua
local mode = exports['zydrec-selfstorage']:GetLighting('garage', 5)
```

## `SetLighting(group, index, mode)`

Use `'on'`, `1` or `true` to turn the light on. Use `'off'`, `0` or `false` to turn it off.

Returns `true` on success, including when switching the light off, or `false` if any argument is invalid.

```lua
local success = exports['zydrec-selfstorage']:SetLighting('garage', 5, false)
```

Changes sync to all players, including those who join later. Restarting the resource restores the defaults from `config.lua`.
