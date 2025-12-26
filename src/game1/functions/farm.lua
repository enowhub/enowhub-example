--[[
    Game1 - Farm Functions
    
    This module contains all logic for auto farming.
]]

local Farm = {}

-- State management
Farm.Active = false
Farm.CurrentTarget = nil

--[[
    Start auto farm
    @param options table - Farm configuration options
]]
function Farm:Start(options)
    if self.Active then
        warn("[Farm] Already running!")
        return
    end
    
    self.Active = true
    print("[Farm] Starting auto farm...")
    
    -- TODO: Implement farm loop
    -- Hint: 
    -- 1. Find nearest target
    -- 2. Move to target
    -- 3. Attack/collect
    -- 4. Repeat
    
    spawn(function()
        while self.Active do
            -- Your farm logic here
            
            wait(0.1)
        end
    end)
end

--[[
    Stop auto farm
]]
function Farm:Stop()
    self.Active = false
    self.CurrentTarget = nil
    print("[Farm] Stopped auto farm")
end

--[[
    Find nearest farmable target
    @return Instance|nil - The nearest target or nil
]]
function Farm:FindNearestTarget()
    -- TODO: Implement target finding logic
    -- Hint: Loop through workspace, check distance, filter by name/type
    
    return nil
end

--[[
    Move player to target position
    @param position Vector3 - Target position
]]
function Farm:MoveTo(position)
    -- TODO: Implement movement logic
    -- Hint: Use HumanoidRootPart.CFrame or Humanoid:MoveTo()
end

return Farm
