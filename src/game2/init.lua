--[[
    Game2 - Main Entry Point
    
    Second game example with the same structure.
]]

local Game2 = {
    Name = "Game2 Script Hub",
    Version = "1.0.0",
    Author = "EnowHub"
}

-- Initialize
function Game2:Initialize()
    print("[Game2] Initializing...")
    
    -- TODO: Load modules
    -- TODO: Create UI
    -- TODO: Setup features
    
    print("[Game2] Initialized successfully!")
end

-- Cleanup
function Game2:Cleanup()
    print("[Game2] Cleaning up...")
    
    -- Stop all functions
    if Functions.Boss then Functions.Boss:Stop() end
    if Functions.Quest then Functions.Quest:Stop() end
    
    print("[Game2] Cleanup complete!")
end

Game2:Initialize()

return Game2
