if type(Config) ~= 'table' then
    print('[zydrec-selfstorage] Missing Config table. Transfer your settings to the new config.lua.')
    return
end

-- Ordered by the original full layouts in storage-units-full.jpg.
local garageLayouts = {
    'Moving', 'Mechanic', 'Warehouse', 'Painting',
    'Camping', 'Furniture', 'CarWash', 'Workshop',
    'Rehearsal', 'Salvage', 'Archive', 'Gym',
    'Market', 'Surf', 'Electronics', 'TableTennis',
}

-- Bounds are half-extents in the local coordinates of each interior.
local unitTypes = {
    Garages = {
        ipl = 'zydrec_selfstorage_milo_%02d',
        lightPrefix = 'zydrec_ss_a_',
        bounds = { name = 'storage_unit', x = 2.8109, y = 3.2490, z = 1.9261 },
        layouts = { basic = 'zydrec_selfstorage_original' },
    },
    Maintenance = {
        ipl = 'zydrec_selfstorage_maint_milo_%d',
        lightPrefix = 'zydrec_ss_maint_',
        bounds = { name = 'maint', x = 2.1125, y = 3.0446, z = 1.4526 },
        layouts = { basic = 'zydrec_selfstorage_maint_basic', full = 'zydrec_selfstorage_maint_furnished' },
    },
    Electrical = {
        ipl = 'zydrec_selfstorage_elec_milo_%d',
        lightPrefix = 'zydrec_ss_elec_',
        bounds = { name = 'electrical_room', x = 1.9904, y = 3.6831, z = 1.6053 },
        layouts = { basic = 'zydrec_selfstorage_elec_basic', full = 'zydrec_selfstorage_elec_furnished' },
    },
}

for index, name in ipairs(garageLayouts) do
    unitTypes.Garages.layouts[name:lower()] = ('zydrec_selfstorage_set_%02d'):format(index)
end

-- Room centre (x, y, z) and local X axis (cos, sin) from the placement rotation.
local roomCentres = {
    Garages = {
        [1] = { -73.2219, -1193.5170, 28.5808, -1.00000, 0.00000 },
        [2] = { -73.5495, -1208.8805, 28.9691, 0.70296, -0.71123 },
        [3] = { -64.7555, -1196.8444, 28.8021, -0.70639, 0.70783 },
        [4] = { -59.0871, -1202.5217, 29.1759, -0.70639, 0.70783 },
        [5] = { -68.3292, -1214.1628, 29.4774, 0.70296, -0.71123 },
        [6] = { -53.7677, -1207.8512, 29.5262, -0.70639, 0.70783 },
        [7] = { -50.7695, -1216.0904, 29.6292, 0.00000, 1.00000 },
        [8] = { -53.9697, -1231.4832, 29.7684, 0.68113, 0.73216 },
        [9] = { -69.4727, -1224.4903, 29.7843, -0.62561, -0.78013 },
        [10] = { -58.2027, -1236.0366, 29.8330, 0.68113, 0.73216 },
        [11] = { -75.1224, -1231.5379, 29.9364, -0.62561, -0.78013 },
        [12] = { -63.5042, -1241.7357, 29.9775, 0.68113, 0.73216 },
        [13] = { -73.7566, -1246.5706, 29.9997, 1.00000, 0.00000 },
        [14] = { -47.5047, -1235.6917, 30.2611, 0.00000, -1.00000 },
        [15] = { -47.5048, -1242.0729, 30.2621, 0.00000, -1.00000 },
        [16] = { -47.5048, -1252.5782, 30.1672, 0.00000, -1.00000 },
    },
    Maintenance = {
        [1] = { -78.5753, -1193.8649, 28.0701, 1.00000, 0.00000 },
        [2] = { -67.1983, -1245.2570, 29.6418, -0.68109, -0.73220 },
        [3] = { -78.9163, -1246.2637, 29.5607, -1.00000, 0.00000 },
    },
    Electrical = {
        [1] = { -65.1477, -1217.8457, 29.2759, -0.70308, 0.71111 },
        [2] = { -50.3815, -1228.0681, 29.4325, -0.68099, -0.73229 },
        [3] = { -47.8393, -1247.3293, 30.0352, 0.00000, 1.00000 },
    },
}

local lightModes = { on = true, off = true }
local roofParts = {
    Footbridge = 'roof_footbridge',
    RooftopLadder = 'rooftop_ladder',
    WestTramLadder = 'roof_tram_west',
    EastTramLadder = 'roof_tram_east',
}

local resourceName = GetCurrentResourceName()
local loadedIpls = {}
local storageUnits = {}

-- Cover the storage yard, roofs and east-facing units below the tram tracks.
local minX, minY, minZ = -86.0, -1258.0, 24.5
local maxX, maxY, maxZ = -35.5, -1189.0, 34.8
local blockNPCSpawns = Config.BlockNPCSpawns ~= false
local scenarioBlock

local function inYard(x, y, z, margin, height)
    return x >= minX - margin and x <= maxX + margin
        and y >= minY - margin and y <= maxY + margin
        and z >= minZ - height and z <= maxZ + height
end

if blockNPCSpawns then
    AddEventHandler('populationPedCreating', function(x, y, z)
        if inYard(x, y, z, 0, 0) then CancelEvent() end
    end)
end

-- GetInteriorAtCoords can return a nearby interior even outside the doorway.
local function containsPoint(unit, point)
    local centre, bounds = unit.centre, unit.bounds
    local x, y = point.x - centre[1], point.y - centre[2]
    local cos, sin = centre[4], centre[5]
    return math.abs(point.z - centre[3]) < bounds.z
        and math.abs(x * cos + y * sin) < bounds.x
        and math.abs(y * cos - x * sin) < bounds.y
end

local function interiorAt(unit)
    local c = unit.centre
    return GetInteriorAtCoords(c[1], c[2], c[3])
end

local function readyInterior(unit)
    local id = interiorAt(unit)
    if id ~= 0 and IsInteriorReady(id) then return id end
end

local function findStorageUnit(pos)
    for _, unit in ipairs(storageUnits) do
        if containsPoint(unit, pos) then return unit end
    end
end

-- Reconcile only the local on-foot player inside a storage unit.
-- In particular, a camera switch or a teleport can bypass the doorway.
local tracked

local function releaseRoom()
    if not tracked then return end
    if tracked.cameraForced then ClearRoomForGameViewport() end
    if tracked.pedForced and DoesEntityExist(tracked.ped)
        and GetInteriorFromEntity(tracked.ped) == tracked.id then
        ClearRoomForEntity(tracked.ped)
    end
    tracked = nil
end

local function trackRoom(ped, pos)
    if tracked and (tracked.ped ~= ped or not containsPoint(tracked.unit, pos)) then
        releaseRoom()
    end

    -- RefreshInterior can briefly replace the handle while the camera is inside.
    if tracked and not IsInteriorReady(tracked.id) then
        if tracked.lightView and containsPoint(tracked.unit, GetGameplayCamCoord()) then
            local id = readyInterior(tracked.unit)
            if not id then return end
            tracked.id = id
        else
            releaseRoom()
        end
    end
    if tracked then return tracked end

    local unit = findStorageUnit(pos)
    if not unit then return end
    local id = readyInterior(unit)
    if not id then return end

    tracked = { unit = unit, ped = ped, id = id, key = GetHashKey(unit.bounds.name) }
    return tracked
end

local function updateRoom(ped, pos, spawned)
    local room = trackRoom(ped, pos)
    if not room then return end

    if GetInteriorFromEntity(ped) ~= room.id or GetRoomKeyFromEntity(ped) ~= room.key then
        ForceRoomForEntity(ped, room.id, room.key)
        room.pedForced = true
    end

    -- The first frame can still report the previous camera position and room.
    -- Prepare on the far-view camera input and cover direct mode changes too.
    local mode = GetFollowPedCamViewMode()
    local inside = containsPoint(room.unit, GetGameplayCamCoord())
    local preparing = mode == 2 and room.viewMode == 2
        and inside and (IsControlJustPressed(0, 0) or IsControlJustReleased(0, 0))
    local entering = mode == 4 and room.viewMode ~= nil and room.viewMode ~= 4
    room.viewMode = mode

    -- Spawning inside bypasses the doorway in every view mode. Keep the
    -- viewport in the room until the camera crosses back through the door.
    if not inside then room.lightView = false end
    local needsRoom = inside and (spawned or room.cameraForced
        or GetInteriorFromPrimaryView() ~= room.id or GetRoomKeyForGameViewport() ~= room.key)
    if room.lightView or preparing or entering or needsRoom then
        ForceRoomForGameViewport(room.id, room.key)
        room.cameraForced = true
    elseif room.cameraForced then
        ClearRoomForGameViewport()
        room.cameraForced = false
    end
end

-- Reacquire the interior after resurrection, even if the ped handle was reused.
-- The regular camera loop also covers late streaming and custom spawn systems.
AddEventHandler('playerSpawned', function()
    releaseRoom()
    local ped = PlayerPedId()
    if IsGameplayCamRendering() and not IsPedInAnyVehicle(ped, false) then
        updateRoom(ped, GetEntityCoords(ped), true)
    end
end)

-- Request the doors and shells alongside the light sets before reaching the yard.
local unitModels = {
    Garages = {
        'zydrec_prop_garage_door', 'zydrec_selfstorage_gdoor_trim',
        'zydrec_selfstorage_proxy_a', 'zydrec_selfstorage_proxy_a_off',
        'zydrec_selfstorage_shell_a', 'zydrec_selfstorage_shell_a_dark',
        'zydrec_selfstorage_decal_a', 'zydrec_selfstorage_decal_a_dark',
        'zydrec_selfstorage_a_shade', 'v_ind_cs_striplight',
    },
    Maintenance = {
        'zydrec_prop_maint_door_1', 'zydrec_prop_maint_door_2', 'zydrec_prop_maint_door_3',
        'zydrec_selfstorage_maint_shell',
        'zydrec_selfstorage_maint_proxy', 'zydrec_selfstorage_maint_proxy_off',
        'zydrec_selfstorage_maint_unlit', 'xm3_int3_ceiling_cagelight001',
    },
    Electrical = {
        'zydrec_prop_elec_door_1', 'zydrec_prop_elec_door_2', 'zydrec_prop_elec_door_3',
        'zydrec_selfstorage_elec_shell',
        'zydrec_selfstorage_elec_proxy', 'zydrec_selfstorage_elec_proxy_off',
    },
}
local modelPool = {}
local preloading = false

local function unpinUnit(unit)
    if unit.pinnedId and IsValidInterior(unit.pinnedId) then
        UnpinInterior(unit.pinnedId)
    end
    unit.pinnedId = nil
end

-- Each door belongs to its interior portal. Start loading the interior before
-- the door comes into range and keep it resident while moving between units.
local function streamUnits(pos)
    for _, unit in ipairs(storageUnits) do
        local c = unit.centre
        local dx, dy, dz = pos.x - c[1], pos.y - c[2], pos.z - c[3]
        local distanceSq = dx * dx + dy * dy + dz * dz
        if unit.pinnedId and not IsValidInterior(unit.pinnedId) then
            unit.pinnedId = nil
        end
        if unit.pinnedId then
            if distanceSq > 55 * 55 then unpinUnit(unit) end
        elseif distanceSq < 35 * 35 then
            local id = interiorAt(unit)
            if id ~= 0 and IsValidInterior(id) then
                PinInteriorInMemory(id)
                unit.pinnedId = id
            end
        end
    end
end

local function preloadUnits(enabled)
    if preloading == enabled then return end
    preloading = enabled
    if not enabled then
        for _, unit in ipairs(storageUnits) do unpinUnit(unit) end
    end
    for hash in pairs(modelPool) do
        if enabled then
            RequestModel(hash)
        else
            SetModelAsNoLongerNeeded(hash)
        end
    end
end

-- Keep the placement loaded while changing entity sets. Removing an occupied IPL detaches the player
-- and camera from the room and also removes its collision.
local function activeLight(interior, prefix)
    if interior == 0 or not IsInteriorReady(interior) then return end
    for mode in pairs(lightModes) do
        if IsInteriorEntitySetActive(interior, prefix .. mode) then return mode end
    end
end

-- Each IPL starts empty with the white light set. Check the other layouts
-- only when acquiring an interior or restoring a missing layout.
local function needsLayoutUpdate(room, interior)
    if room.layout and not IsInteriorEntitySetActive(interior, room.layout) then return true end
    if room.checkedId == interior then return false end
    for _, name in pairs(room.layouts) do
        if name ~= room.layout and IsInteriorEntitySetActive(interior, name) then
            return true
        end
    end
    room.checkedId = interior
    return false
end

local function applyLayout(room, interior)
    for _, name in pairs(room.layouts) do
        if name ~= room.layout and IsInteriorEntitySetActive(interior, name) then
            DeactivateInteriorEntitySet(interior, name)
        end
    end
    if room.layout and not IsInteriorEntitySetActive(interior, room.layout) then
        ActivateInteriorEntitySet(interior, room.layout)
    end
    room.checkedId = interior
end

local function waitForGarageShell(room)
    local shell = room.mode == 'off' and 'zydrec_selfstorage_shell_a_dark' or 'zydrec_selfstorage_shell_a'
    local hash = GetHashKey(shell)
    if HasModelLoaded(hash) then return end

    if not room.retried and GetGameTimer() - room.changedAt >= 500 then
        RequestModel(hash)
        room.retried = true
        print(('[zydrec-selfstorage] Waiting for %s before switching %s.'):format(shell, room.key))
    end
    return room.retried and 100 or 0
end

-- RefreshInterior can reset the viewport in the same frame.
local function prepareView(room, interior)
    if not tracked or tracked.unit ~= room or tracked.ped ~= PlayerPedId() then return end
    if not IsGameplayCamRendering() or IsPedInAnyVehicle(tracked.ped, false) then return end

    tracked.id = interior
    tracked.lightView = true
    updateRoom(tracked.ped, GetEntityCoords(tracked.ped))
end

-- Spread initial furnishing across frames when the entire yard streams in.
local lastRefreshFrame

local function applyRoom(room)
    local interior = interiorAt(room)
    local active = activeLight(interior, room.lightPrefix)
    if not active then
        room.checkedId, room.readyId = nil, nil
        -- A command may arrive just before streaming finishes.
        if room.requestedAt and GetGameTimer() - room.requestedAt < 500 then return 0 end
        return
    end

    local changeLight = active ~= room.mode
    if not changeLight and not needsLayoutUpdate(room, interior) then
        room.readyId = nil
        return
    end

    -- A streamed interior can be replaced between frames during a map reload.
    -- Confirm the same ready instance twice before changing its entity sets.
    if room.readyId ~= interior then
        room.readyId = interior
        room.changedAt = GetGameTimer()
        room.retried = false
        return 0
    end

    local frame = GetFrameCount()
    if frame == lastRefreshFrame then return 0 end

    if changeLight and room.group == 'Garages' then
        local delay = waitForGarageShell(room)
        if delay then return delay end
    end
    room.readyId = nil

    prepareView(room, interior)
    -- For a light switch, check the layout only once the shell is ready.
    if not changeLight or needsLayoutUpdate(room, interior) then
        applyLayout(room, interior)
    end
    if changeLight then
        ActivateInteriorEntitySet(interior, room.lightPrefix .. room.mode)
        DeactivateInteriorEntitySet(interior, room.lightPrefix .. active)
    end
    lastRefreshFrame = frame
    RefreshInterior(interior)
    if tracked and tracked.id == interior and tracked.lightView and IsInteriorReady(interior) then
        updateRoom(tracked.ped, GetEntityCoords(tracked.ped))
    end
end

-- Read the latest state after replication so rapid changes share one timer.
local function scheduleSync(room, delay)
    if room.pending then return end
    room.pending = true
    SetTimeout(delay, room.sync)
end

local function syncRoom(room)
    room.pending = false
    if not preloading then
        room.readyId = nil
        return
    end

    local mode = GlobalState[room.key]
    if not lightModes[mode] then mode = room.defaultLight end
    if room.mode ~= mode then
        room.mode = mode
        room.readyId = nil
    end

    local delay = applyRoom(room)
    if delay then
        scheduleSync(room, delay)
    else
        room.requestedAt = nil
    end
end

-- An IPL can stream back in with its original light without a new state event.
local function checkRooms()
    for _, room in ipairs(storageUnits) do
        if not room.pending then syncRoom(room) end
    end
end

local function watchLighting(room)
    room.sync = function()
        if room.handler then syncRoom(room) end
    end

    -- The callback receives the new value before GlobalState exposes it.
    room.handler = AddStateBagChangeHandler(room.key, 'global', function()
        room.requestedAt = GetGameTimer()
        scheduleSync(room, 0)
    end)
end

local function pollInterval(nearby)
    if tracked then return 0 end
    if nearby then return 50 end
    if preloading then return 250 end
    return 750
end

local function watchRoom()
    local lastCheck, lastStream
    while true do
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        local nearby = inYard(pos.x, pos.y, pos.z, 0, 0)
        preloadUnits(inYard(pos.x, pos.y, pos.z, 55, 15))

        if preloading then
            local now = GetGameTimer()
            if not lastStream or now < lastStream or now - lastStream >= 250 then
                streamUnits(pos)
                lastStream = now
            end
            if not lastCheck or now < lastCheck or now - lastCheck >= 1000 then
                checkRooms()
                lastCheck = now
            end
        else
            lastCheck, lastStream = nil, nil
        end
        if nearby and not IsPedInAnyVehicle(ped, false) and IsGameplayCamRendering() then
            updateRoom(ped, pos)
        else
            releaseRoom()
        end
        Wait(pollInterval(nearby))
    end
end

local function loadPlacement(name)
    RequestIpl(name)
    loadedIpls[#loadedIpls + 1] = name
end

local function resolveLighting(value, setting)
    if value == nil then return 'on' end
    if type(value) == 'string' then
        local mode = value:lower()
        if lightModes[mode] then return mode end
    end
    print(('[zydrec-selfstorage] Invalid %s. Choose on or off. Using on.'):format(setting))
    return 'on'
end

local function resolveLayout(group, index, layout, setting)
    local name = type(layout) == 'string' and layout:lower()
    if name == 'empty' then return nil end
    local sets = unitTypes[group].layouts
    if sets[name] then return sets[name] end
    if name ~= 'full' then
        print(('[zydrec-selfstorage] Invalid layout for %s. Using full.'):format(setting))
    end
    return sets.full or sets[garageLayouts[index]:lower()]
end

local function loadRooms(group)
    local definition = unitTypes[group]
    local settings = type(Config[group]) == 'table' and Config[group] or {}
    for _, name in ipairs(unitModels[group]) do
        modelPool[GetHashKey(name)] = true
    end

    for index, centre in ipairs(roomCentres[group]) do
        local setting = ('Config.%s[%d]'):format(group, index)
        local config = settings[index]
        if type(config) ~= 'table' then
            print(('[zydrec-selfstorage] Missing or invalid %s. Using full with the light on.'):format(setting))
            config = { layout = 'full' }
        end

        local room = {
            key = ('%s:light:%s:%d'):format(resourceName, group, index),
            group = group,
            centre = centre,
            bounds = definition.bounds,
            lightPrefix = definition.lightPrefix,
            layouts = definition.layouts,
            layout = resolveLayout(group, index, config.layout, setting),
            defaultLight = resolveLighting(config.light, 'light for ' .. setting),
        }
        storageUnits[#storageUnits + 1] = room
        watchLighting(room)
        loadPlacement(definition.ipl:format(index))
    end
end

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(250) end

    if blockNPCSpawns then
        scenarioBlock = AddScenarioBlockingArea(minX, minY, minZ, maxX, maxY, maxZ, false, true, true, false)
    end

    loadPlacement('zydrec_selfstorage_lights_on')

    for part, suffix in pairs(roofParts) do
        local name = 'zydrec_selfstorage_' .. suffix
        local enabled = Config.RoofAccess
        if type(enabled) == 'table' then enabled = enabled[part] end
        if enabled == false then
            if IsIplActive(name) then RemoveIpl(name) end
        else
            loadPlacement(name)
        end
    end

    loadRooms('Garages')
    loadRooms('Maintenance')
    loadRooms('Electrical')
    CreateThread(watchRoom)
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= resourceName then return end
    releaseRoom()
    if scenarioBlock and scenarioBlock >= 0 then
        RemoveScenarioBlockingArea(scenarioBlock, false)
        scenarioBlock = nil
    end
    for _, room in ipairs(storageUnits) do
        RemoveStateBagChangeHandler(room.handler)
        room.handler = nil
    end
    preloadUnits(false)
    for _, name in ipairs(loadedIpls) do
        RemoveIpl(name)
    end
end)
