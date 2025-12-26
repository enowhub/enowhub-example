--[[
    Game2 - Quest Tab
]]

local QuestTab = {}

function QuestTab:Create(ui, functions)
    local tab = ui:CreateTab("Quest")
    
    tab:AddToggle("Auto Quest", false, function(enabled)
        if enabled then
            functions.Quest:Start()
        else
            functions.Quest:Stop()
        end
    end)
    
    tab:AddSeparator()
    
    tab:AddLabel("Quests Completed: 0")
    
    return tab
end

return QuestTab
