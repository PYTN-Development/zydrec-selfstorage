local resource = GetCurrentResourceName()
local repository = 'PYTN-Development/zydrec-selfstorage'

local function parseVersion(value)
    if type(value) ~= 'string' then return end
    local major, minor, patch = value:match('^[vV]?(%d+)%.(%d+)%.(%d+)$')
    if major then
        return { tonumber(major), tonumber(minor), tonumber(patch) }
    end
end

local installed = GetResourceMetadata(resource, 'version', 0)
local current = parseVersion(installed)
if not current then return end

-- Check once on the server. An unavailable release feed should not affect the map.
local url = 'https://api.github.com/repos/' .. repository .. '/releases/latest'
PerformHttpRequest(url, function(status, body)
    if status ~= 200 or type(body) ~= 'string' then return end

    local ok, release = pcall(json.decode, body)
    if not ok or type(release) ~= 'table' or release.draft or release.prerelease then return end

    local latest = parseVersion(release.tag_name)
    if not latest then return end

    for i = 1, 3 do
        if latest[i] < current[i] then return end
        if latest[i] > current[i] then
            print(('^3[%s] Update available (%s -> %s). https://github.com/%s/releases/latest^7')
                :format(resource, installed, release.tag_name, repository))
            return
        end
    end
end, 'GET', '', { ['User-Agent'] = 'zydrec-selfstorage' })
