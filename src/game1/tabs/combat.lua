--[[
    Game1 - Combat Tab
    
    Tab for combat features.
]]

local CombatTab = {}

--[[
    Create combat tab UI
    @param tab table - Tab instance from Fluent
    @param functions table - Functions module
    @return table - Tab instance
]]
function CombatTab:Create(tab, functions)
    -- Auto attack toggle
    tab:AddToggle("AutoAttack", {
        Title = "Auto Attack",
        Default = false,
        Callback = function(value)
            if value then
                functions.combat:EnableAutoAttack()
            else
                functions.combat:DisableAutoAttack()
            end
        end
    })
    
    -- Combat settings
    tab:AddSlider("AttackSpeed", {
        Title = "Attack Speed",
        Description = "Adjust attack speed",
        Default = 0.5,
        Min = 0.1,
        Max = 2,
        Rounding = 1,
        Callback = function(value)
            functions.combat.AttackSpeed = value
        end
    })
    
    tab:AddToggle("AutoTarget", {
        Title = "Auto Target",
        Default = false,
        Callback = function(value)
            -- TODO: Enable auto targeting
        end
    })
    
    return tab
end

return CombatTab
