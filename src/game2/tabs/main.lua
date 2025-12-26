--[[
    Game2 - Main Tab
]]

local MainTab = {}

function MainTab:Create(ui)
    local tab = ui:CreateTab("Main")
    
    tab:AddLabel("Welcome to Game2 Script Hub!")
    tab:AddLabel("Version: 1.0.0")
    
    tab:AddSeparator()
    
    tab:AddButton("Initialize", function()
        print("[Game2] Initializing features...")
    end)
    
    return tab
end

return MainTab
