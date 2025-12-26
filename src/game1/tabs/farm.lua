--[[
    Game1 - Farm Tab
    
    Tab for farming features.
]]

local FarmTab = {}

--[[
    Create farm tab UI
    @param tab table - Tab instance from Fluent
    @param functions table - Functions module
    @return table - Tab instance
]]
function FarmTab:Create(tab, functions)
    -- Auto farm toggle
    tab:AddToggle("AutoFarm", {
        Title = "Auto Farm",
        Default = false,
        Callback = function(value)
            if value then
                functions.farm:Start()
            else
                functions.farm:Stop()
            end
        end
    })
    
    -- Farm settings
    tab:AddSlider("FarmSpeed", {
        Title = "Farm Speed",
        Description = "Adjust farming speed",
        Default = 5,
        Min = 1,
        Max = 10,
        Rounding = 0,
        Callback = function(value)
            -- TODO: Update farm speed
        end
    })
    
    tab:AddDropdown("FarmMode", {
        Title = "Farm Mode",
        Values = {"Normal", "Fast", "Safe"},
        Default = 1,
        Callback = function(value)
            -- TODO: Change farm mode
        end
    })
    
    return tab
end

return FarmTab
