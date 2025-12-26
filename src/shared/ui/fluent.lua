--[[
    Fluent UI Library Loader
    Handles loading Fluent UI and its addons (SaveManager, InterfaceManager)
]]

local FluentLoader = {}

function FluentLoader.load()
    local success, result = pcall(function()
        local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/enowhub/flluent-extended/refs/heads/master/main.lua"))()
        local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/enowhub/flluent-extended/master/Addons/SaveManager.lua"))()
        local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/enowhub/flluent-extended/master/Addons/InterfaceManager.lua"))()
        
        if not Fluent then
            error("Failed to load Fluent UI library")
        end
        
        if not SaveManager then
            error("Failed to load SaveManager addon")
        end
        
        if not InterfaceManager then
            error("Failed to load InterfaceManager addon")
        end
        
        -- Disable default notifications if needed
        Fluent.Notify = function() end
        
        return {
            Fluent = Fluent,
            SaveManager = SaveManager,
            InterfaceManager = InterfaceManager
        }
    end)
    
    if not success then
        error("[FluentLoader] " .. tostring(result))
    end
    
    return result
end

return FluentLoader
