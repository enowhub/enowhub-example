--[[
    Game2 - Quest Functions
    
    Module for auto quest completion.
]]

local Quest = {}

Quest.Active = false
Quest.CurrentQuest = nil

--[[
    Start auto quest
]]
function Quest:Start()
    if self.Active then return end
    
    self.Active = true
    print("[Quest] Auto quest started")
    
    -- TODO: Implement quest loop
    spawn(function()
        while self.Active do
            -- 1. Find available quest
            -- 2. Accept quest
            -- 3. Complete objectives
            -- 4. Turn in quest
            
            wait(1)
        end
    end)
end

--[[
    Stop auto quest
]]
function Quest:Stop()
    self.Active = false
    print("[Quest] Auto quest stopped")
end

return Quest
