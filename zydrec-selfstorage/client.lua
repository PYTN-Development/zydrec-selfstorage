if type(Config) ~= 'table' then
    print('[zydrec-selfstorage] Missing Config table. Transfer your settings to the new config.lua.')
    return
end

-- Keep one active placement per location.
local variants = { disabled = 'static', empty = 'bare', basic = 'basic', full = 'milo' }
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

local function loadPlacement(name)
    RequestIpl(name)
    selected[#selected + 1] = name
end

local function selectPlacement(group, index, prefix, suffix)
    local settings = Config[group]
    local mode = type(settings) == 'table' and settings[index]

    if not variants[mode] then
        print(('[zydrec-selfstorage] Invalid config.lua value for Config.%s[%d]. Using full.'):format(group, index))
        mode = 'full'
    end

    local base = 'zydrec_selfstorage_' .. prefix
    for option, variant in pairs(variants) do
        if option ~= mode then
            local other = base .. variant .. '_' .. suffix
            if IsIplActive(other) then RemoveIpl(other) end
        end
    end

    loadPlacement(base .. variants[mode] .. '_' .. suffix)
end

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(250) end

    -- Each client blocks pedestrian scenarios locally and leaves vehicles alone.
    scenarioBlock = AddScenarioBlockingArea(minX, minY, minZ, maxX, maxY, maxZ, false, true, true, false)

    local roof = 'zydrec_selfstorage_roof_access'
    if Config.RoofAccess == false then
        if IsIplActive(roof) then RemoveIpl(roof) end
    else
        loadPlacement(roof)
    end

    for index = 1, 16 do
        selectPlacement('Garages', index, '', ('%02d'):format(index))
    end
    for index = 1, 3 do
        selectPlacement('Maintenance', index, 'maint_', index)
    end
    for index = 1, 3 do
        selectPlacement('Electrical', index, 'elec_', index)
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
