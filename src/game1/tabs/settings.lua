--[[
    Game1 - Settings Tab
    
    Tab for configuration and settings.
]]

local SettingsTab = {}

--[[
    Create settings tab UI
    @param tab table - Tab instance from Fluent
    @param config table - Config object
    @return table - Tab instance
]]
function SettingsTab:Create(tab, config)
    -- General settings
    tab:AddParagraph({
        Title = "General Settings",
        Content = "Configure general script settings"
    })
    
    tab:AddToggle("SafeMode", {
        Title = "Safe Mode",
        Default = config:Get("SafeMode") or true,
        Callback = function(value)
            config:Set("SafeMode", value)
        end
    })
    
    tab:AddToggle("Notifications", {
        Title = "Notifications",
        Default = config:Get("Notifications") or true,
        Callback = function(value)
            config:Set("Notifications", value)
        end
    })
    
    -- Performance settings
    tab:AddParagraph({
        Title = "Performance",
        Content = "Adjust performance settings"
    })
    
    tab:AddSlider("FPSCap", {
        Title = "FPS Cap",
        Default = 60,
        Min = 30,
        Max = 240,
        Rounding = 0,
        Callback = function(value)
            -- TODO: Set FPS cap
        end
    })
    
    tab:AddToggle("LowGraphics", {
        Title = "Low Graphics",
        Default = false,
        Callback = function(value)
            -- TODO: Toggle low graphics mode
        end
    })
    
    -- Actions
    tab:AddButton({
        Title = "Save Config",
        Description = "Save current configuration",
        Callback = function()
            config:Save()
            print("[Settings] Config saved!")
        end
    })
    
    tab:AddButton({
        Title = "Reset Config",
        Description = "Reset to default settings",
        Callback = function()
            config:Reset()
            print("[Settings] Config reset!")
        end
    })
    
    return tab
end

return SettingsTab
