Config = {}

-- Set to false to allow ambient NPCs to spawn at the facility.
Config.BlockNPCSpawns = true

-- Set each part to false to remove it.
Config.RoofAccess = {
    Footbridge = true,
    RooftopLadder = true,  -- From the yard to the roof beside garage 7
    WestTramLadder = true, -- From the west roof to the tram tracks
    EastTramLadder = true, -- From the east roof to the tram tracks
}

-- Keep the door numbers in brackets unchanged. Edit only layout and light for each room.
--[[
    Garage layouts
    * empty  (no furniture or loose props)
    * basic  (only the original stocked shelf)
    * full   (this garage's original furnished layout)

    Lighting options
    * on  (lights on)
    * off (lights off)

    Named layouts in preview order (storage-units-full.jpg)
    01 Moving      02 Mechanic    03 Warehouse    04 Painting
    05 Camping     06 Furniture   07 CarWash      08 Workshop
    09 Rehearsal   10 Salvage     11 Archive      12 Gym
    13 Market      14 Surf        15 Electronics  16 TableTennis

    Example for garage 3
    [3] = { layout = 'Surf',   light = 'on' },
    Names are case-insensitive and can be reused across garages.
]]
Config.Garages = {
    [1]  = { layout = 'empty',  light = 'on' },
    [2]  = { layout = 'empty',  light = 'on' },
    [3]  = { layout = 'empty',  light = 'on' },
    [4]  = { layout = 'empty',  light = 'on' },
    [5]  = { layout = 'empty',  light = 'on' },
    [6]  = { layout = 'empty',  light = 'on' },
    [7]  = { layout = 'empty',  light = 'on' },
    [8]  = { layout = 'empty',  light = 'on' },
    [9]  = { layout = 'basic',  light = 'on' },
    [10] = { layout = 'basic',  light = 'on' },
    [11] = { layout = 'basic',  light = 'on' },
    [12] = { layout = 'basic',  light = 'on' },
    [13] = { layout = 'full',   light = 'on' },
    [14] = { layout = 'full',   light = 'on' },
    [15] = { layout = 'full',   light = 'on' },
    [16] = { layout = 'full',   light = 'on' },
}

--[[
    Maintenance room layouts
    * empty  (no furniture or loose props)
    * basic  (workbench, empty shelves, ceiling light and switch)
    * full   (workbenches, shelves and tools)

    Lighting options
    * on  (lights on)
    * off (lights off)
]]
Config.Maintenance = {
    [1] = { layout = 'empty',  light = 'on' },
    [2] = { layout = 'basic',  light = 'on' },
    [3] = { layout = 'full',   light = 'on' },
}

--[[
    Electrical room layouts
    * empty  (no furniture or loose props)
    * basic  (electrical panels, switch, outlets and a desk)
    * full   (electrical equipment, desk and storage)

    Lighting options
    * on  (lights on)
    * off (lights off)
]]
Config.Electrical = {
    [1] = { layout = 'empty',  light = 'on' },
    [2] = { layout = 'basic',  light = 'on' },
    [3] = { layout = 'full',   light = 'on' },
}
