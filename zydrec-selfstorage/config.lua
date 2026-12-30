-- These settings apply to all players.
Config = {}

-- Set to false to remove the footbridge and all three ladders.
Config.RoofAccess = true

--[[
    Garage layouts
    * disabled (fixed door, no interior)
    * empty  (no furniture or loose props)
    * basic  (only the original stocked shelf)
    * full   (the unique layout for this garage)
]]
Config.Garages = {
    [1]  = 'disabled',
    [2]  = 'disabled',
    [3]  = 'disabled',
    [4]  = 'disabled',
    [5]  = 'empty',
    [6]  = 'empty',
    [7]  = 'empty',
    [8]  = 'empty',
    [9]  = 'basic',
    [10] = 'basic',
    [11] = 'basic',
    [12] = 'basic',
    [13] = 'full',
    [14] = 'full',
    [15] = 'full',
    [16] = 'full',
}

--[[
    Maintenance room layouts
    * disabled (fixed door, no interior)
    * empty  (no furniture or loose props)
    * basic  (workbench, empty shelves, ceiling light and switch)
    * full   (workbenches, shelves and tools)
]]
Config.Maintenance = {
    [1] = 'empty',
    [2] = 'basic',
    [3] = 'full',
}

--[[
    Electrical room layouts
    * disabled (fixed door, no interior)
    * empty  (no furniture or loose props)
    * basic  (electrical panels, switch, outlets and a desk)
    * full   (electrical equipment, desk and storage)
]]
Config.Electrical = {
    [1] = 'empty',
    [2] = 'basic',
    [3] = 'full',
}
