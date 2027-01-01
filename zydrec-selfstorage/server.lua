if type(Config) ~= 'table' then
    print('[zydrec-selfstorage] Missing Config table. Transfer your settings to the new config.lua.')
    return
end

local resourceName = GetCurrentResourceName()
local rooms = {}

-- SetLighting accepts strings, numbers and booleans. Clients always receive 'on' or 'off'.
local lightModes = {
    on = 'on', [1] = 'on', [true] = 'on',
    off = 'off', [0] = 'off', [false] = 'off',
}

-- Register every door on the map, even if its config entry is missing.
-- Match the client's default of 'on' for missing or invalid light settings.
local function loadRooms(group, count)
    local settings = type(Config[group]) == 'table' and Config[group] or {}
    local units = {}

    for index = 1, count do
        local config = settings[index]
        local light = type(config) == 'table' and config.light
        units[index] = {
            key = ('%s:light:%s:%d'):format(resourceName, group, index),
            mode = type(light) == 'string' and lightModes[light:lower()] or 'on',
        }
    end

    rooms[group:lower()] = units
end

-- Clear temporary changes on stop and startup so each session starts with the configured lights.
local function clearLightingOverrides()
    for _, units in pairs(rooms) do
        for _, room in ipairs(units) do
            if GlobalState[room.key] ~= nil then GlobalState[room.key] = nil end
        end
    end
end

-- Both 'garage' and 'garages' refer to the same numbered doors.
local function findRoom(group, index)
    if type(group) ~= 'string' or type(index) ~= 'number' then return nil end

    group = group:lower()
    if group == 'garage' then group = 'garages' end
    local units = rooms[group]
    return units and units[index]
end

loadRooms('Garages', 16)
loadRooms('Maintenance', 3)
loadRooms('Electrical', 3)
clearLightingOverrides()

-- Read the local mode because GlobalState only holds changes made through SetLighting.
exports('GetLighting', function(group, index)
    local room = findRoom(group, index)
    return room and room.mode
end)

exports('SetLighting', function(group, index, mode)
    local room = findRoom(group, index)
    if not room then return false end

    if type(mode) == 'string' then mode = mode:lower() end
    mode = lightModes[mode]
    if not mode then return false end

    -- Republish repeated values so clients can restore the light after streaming.
    room.mode = mode
    GlobalState[room.key] = mode
    return true
end)

AddEventHandler('onResourceStop', function(name)
    if name == resourceName then clearLightingOverrides() end
end)
