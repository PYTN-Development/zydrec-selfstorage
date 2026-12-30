-- Keep one active placement per location.
local variants = { empty = 'bare', basic = 'basic', full = 'milo' }
local selected = {}

-- Cover the storage yard, roofs and east-facing units below the tram tracks.
local minX, minY, minZ = -86.0, -1258.0, 24.5
local maxX, maxY, maxZ = -35.5, -1189.0, 34.8
local scenarioBlock

-- Random pedestrians can also spawn away from fixed scenario points.
AddEventHandler('populationPedCreating', function(x, y, z)
    if x >= minX and x <= maxX and y >= minY and y <= maxY and z >= minZ and z <= maxZ then
        CancelEvent()
    end
end)

local function selectPlacement(group, index, prefix, suffix)
    local settings = StorageEntitySets and StorageEntitySets[group]
    local mode = type(settings) == 'table' and settings[index]

    -- Preserve layouts when an older config is restored after an upgrade.
    if mode == 'unfurnished' then mode = 'empty' end
    if mode == 'furnished' then mode = 'full' end
    if not variants[mode] then
        print(('[zydrec-selfstorage] Invalid config.lua value for %s[%d]. Using full.'):format(group, index))
        mode = 'full'
    end

    local base = 'zydrec_selfstorage_' .. prefix
    for option, variant in pairs(variants) do
        if option ~= mode then
            local other = base .. variant .. '_' .. suffix
            if IsIplActive(other) then RemoveIpl(other) end
        end
    end

    local chosen = base .. variants[mode] .. '_' .. suffix
    RequestIpl(chosen)
    selected[#selected + 1] = chosen
end

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(250) end

    -- Each client blocks pedestrian scenarios locally and leaves vehicles alone.
    scenarioBlock = AddScenarioBlockingArea(minX, minY, minZ, maxX, maxY, maxZ, false, true, true, false)

    for index = 1, 16 do
        selectPlacement('garages', index, '', ('%02d'):format(index))
    end
    for index = 1, 3 do
        selectPlacement('maintenance', index, 'maint_', index)
    end
    for index = 1, 3 do
        selectPlacement('electrical', index, 'elec_', index)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    if scenarioBlock and scenarioBlock >= 0 then
        RemoveScenarioBlockingArea(scenarioBlock, false)
        scenarioBlock = nil
    end
    for _, name in ipairs(selected) do
        RemoveIpl(name)
    end
end)
