--[[
    Game1 - Main Tab
    
    Main tab containing information and quick actions.
]]

local MainTab = {}

--[[
    Create main tab UI
    @param tab table - Tab instance from Fluent
    @return table - Tab instance
]]
function MainTab:Create(tab)
    -- Welcome section
    tab:AddParagraph({
        Title = "Welcome to Game1 Script Hub!",
        Content = "Version: 1.0.0\nAuthor: EnowHub"
    })
    
    tab:AddButton({
        Title = "Initialize All",
        Description = "Start all features",
        Callback = function()
            print("[Main] Initializing all features...")
        end
    })
    
    tab:AddButton({
        Title = "Stop All",
        Description = "Stop all running features",
        Callback = function()
            print("[Main] Stopping all features...")
        end
    })
    
    return tab
end

return MainTab
