--[[
    Game2 - Boss Functions
    
    Module for auto boss farming.
]]

local Boss = {}

Boss.Active = false
Boss.CurrentBoss = nil

--[[
    Start auto boss
]]
function Boss:Start()
    if self.Active then return end
    
    self.Active = true
    print("[Boss] Auto boss started")
    
    -- TODO: Implement boss farming loop
    spawn(function()
        while self.Active do
            -- 1. Find boss
            -- 2. Teleport to boss
            -- 3. Attack boss
            -- 4. Collect loot
            
            wait(1)
        end
    end)
end

--[[
    Stop auto boss
]]
function Boss:Stop()
    self.Active = false
    print("[Boss] Auto boss stopped")
end

return Boss
