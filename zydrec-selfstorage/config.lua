-- Choose a layout for each location. The settings apply to all players.

StorageEntitySets = {
    --[[
        Garage layouts
        * empty  (no furniture or loose props)
        * basic  (only the original stocked shelf)
        * full   (the unique layout for this garage)
    ]]
    garages = {
        [1]  = 'empty',
        [2]  = 'empty',
        [3]  = 'empty',
        [4]  = 'empty',
        [5]  = 'empty',
        [6]  = 'empty',
        [7]  = 'basic',
        [8]  = 'basic',
        [9]  = 'basic',
        [10] = 'basic',
        [11] = 'basic',
        [12] = 'full',
        [13] = 'full',
        [14] = 'full',
        [15] = 'full',
        [16] = 'full',
    },

    --[[
        Maintenance room layouts
        * empty  (no furniture or loose props)
        * basic  (workbench, empty shelves, ceiling light and switch)
        * full   (workbenches, shelves and tools)
    ]]
    maintenance = {
        [1] = 'empty',
        [2] = 'basic',
        [3] = 'full',
    },

    --[[
        Electrical room layouts
        * empty  (no furniture or loose props)
        * basic  (electrical panels, switch, outlets and a desk)
        * full   (electrical equipment, desk and storage)
    ]]
    electrical = {
        [1] = 'empty',
        [2] = 'basic',
        [3] = 'full',
    },
}