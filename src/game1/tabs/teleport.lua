--[[
    Game1 - Teleport Tab
    
    Tab for teleportation features.
]]

local TeleportTab = {}

--[[
    Create teleport tab UI
    @param tab table - Tab instance from Fluent
    @param functions table - Functions module
    @return table - Tab instance
]]
function TeleportTab:Create(tab, functions)
    -- Location buttons
    tab:AddButton({
        Title = "Spawn",
        Description = "Teleport to spawn",
        Callback = function()
            functions.teleport:ToLocation("Spawn")
        end
    })
    
    tab:AddButton({
        Title = "Shop",
        Description = "Teleport to shop",
        Callback = function()
            functions.teleport:ToLocation("Shop")
        end
    })
    
    tab:AddButton({
        Title = "Farm Area",
        Description = "Teleport to farm area",
        Callback = function()
            functions.teleport:ToLocation("Farm")
        end
    })
    
    -- Player teleport
    tab:AddInput("PlayerName", {
        Title = "Player Name",
        Default = "",
        Placeholder = "Enter player name",
        Callback = function(value)
            if value ~= "" then
                functions.teleport:ToPlayer(value)
            end
        end
    })
    
    return tab
end

return TeleportTab
