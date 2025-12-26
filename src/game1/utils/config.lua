--[[
    Game1 - Configuration Manager
    
    Module to manage configuration and settings.
]]

local Config = {}

-- Default configuration
Config.Defaults = {
    AutoFarm = false,
    AutoCollect = false,
    SafeMode = true,
    FarmSpeed = 5,
    AttackSpeed = 0.5,
    CollectRadius = 50,
    Notifications = true,
    floatingButtonPosition = nil
}

-- Current configuration (data property for compatibility)
Config.data = {}

--[[
    Load configuration
]]
function Config:Load()
    -- Load from defaults
    for key, value in pairs(self.Defaults) do
        self.data[key] = value
    end
    
    print("[Config] Configuration loaded")
end

--[[
    Save configuration
]]
function Config:Save()
    -- TODO: Save to file or datastore
    print("[Config] Configuration saved")
end

function Config.save()
    Config:Save()
end

--[[
    Reset to defaults
]]
function Config:Reset()
    self.data = {}
    self:Load()
    
    print("[Config] Configuration reset to defaults")
end

--[[
    Get config value
    @param key string - Config key
    @return any - Config value
]]
function Config:Get(key)
    return self.data[key]
end

--[[
    Set config value
    @param key string - Config key
    @param value any - Config value
]]
function Config:Set(key, value)
    self.data[key] = value
end

-- Auto-load on require
Config:Load()

return Config
