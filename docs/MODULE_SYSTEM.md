# Module System

## Overview

EnowHub uses a module system to organize code into reusable and maintainable units.

## Module Pattern

### Basic Module
```lua
local ModuleName = {}

function ModuleName:Method()
    -- Implementation
end

return ModuleName
```

### Module with State
```lua
local ModuleName = {
    -- Public state
    Active = false,
    Config = {}
}

-- Private state (local)
local privateData = {}

function ModuleName:PublicMethod()
    -- Can access both public and private
    self.Active = true
    privateData.value = 123
end

return ModuleName
```

## Loading Modules

### Require Pattern
```lua
-- Load module
local Farm = require(script.Parent.farm)

-- Use module
Farm:Start()
```

### Index Pattern
```lua
-- functions/index.lua
local Functions = {}

Functions.Farm = require(script.Parent.farm)
Functions.Combat = require(script.Parent.combat)
Functions.Teleport = require(script.Parent.teleport)

return Functions

-- Usage in init.lua
local Functions = require(script.functions.index)
Functions.Farm:Start()
```

## Module Types

### 1. Function Modules (Business Logic)

**Purpose:** Implement game features and logic

**Structure:**
```lua
local Feature = {}

-- State
Feature.Active = false

-- Methods
function Feature:Start()
    self.Active = true
    -- Implementation
end

function Feature:Stop()
    self.Active = false
end

return Feature
```

**Examples:**
- `farm.lua` - Farming logic
- `combat.lua` - Combat logic
- `teleport.lua` - Teleportation

### 2. Tab Modules (UI)

**Purpose:** Create UI components

**Structure:**
```lua
local Tab = {}

function Tab:Create(ui, functions)
    local tab = ui:CreateTab("Name")
    
    -- Add UI elements
    tab:AddToggle("Feature", false, function(enabled)
        if enabled then
            functions.Feature:Start()
        else
            functions.Feature:Stop()
        end
    end)
    
    return tab
end

return Tab
```

**Examples:**
- `main.lua` - Main tab
- `farm.lua` - Farm tab
- `settings.lua` - Settings tab

### 3. Utility Modules

**Purpose:** Helper functions

**Structure:**
```lua
local Utils = {}

function Utils:HelperFunction(param)
    -- Pure function, no side effects
    return result
end

return Utils
```

**Examples:**
- `utils.lua` - General utilities
- `config.lua` - Configuration
- `logger.lua` - Logging

## Module Communication

### Direct Call
```lua
-- In tab module
function Tab:Create(ui, functions)
    tab:AddButton("Start", function()
        functions.Farm:Start()  -- Direct call
    end)
end
```

### Event System
```lua
-- Event emitter module
local Events = {}
local listeners = {}

function Events:On(event, callback)
    listeners[event] = listeners[event] or {}
    table.insert(listeners[event], callback)
end

function Events:Emit(event, ...)
    if listeners[event] then
        for _, callback in ipairs(listeners[event]) do
            callback(...)
        end
    end
end

return Events

-- Usage
Events:On("FarmStarted", function()
    print("Farm started!")
end)

Events:Emit("FarmStarted")
```

### Shared State
```lua
-- State module
local State = {
    Player = {
        Level = 1,
        Gold = 0
    },
    Game = {
        Running = false
    }
}

return State

-- Usage in modules
local State = require(shared.state)
State.Player.Gold = State.Player.Gold + 100
```

## Dependency Injection

### Constructor Injection
```lua
-- Module with dependencies
local Feature = {}

function Feature.new(dependencies)
    local self = setmetatable({}, {__index = Feature})
    
    self.utils = dependencies.utils
    self.config = dependencies.config
    
    return self
end

function Feature:DoSomething()
    self.utils:Log("Doing something")
end

return Feature

-- Usage
local feature = Feature.new({
    utils = Utils,
    config = Config
})
```

### Method Injection
```lua
-- Pass dependencies as parameters
function Tab:Create(ui, functions, config)
    -- Use injected dependencies
end
```

## Module Lifecycle

### Initialization
```lua
local Module = {}

function Module:Initialize()
    print("[Module] Initializing...")
    
    -- Setup state
    self.Active = false
    self.Connections = {}
    
    -- Load configuration
    self:LoadConfig()
    
    print("[Module] Initialized")
end

return Module
```

### Cleanup
```lua
function Module:Cleanup()
    print("[Module] Cleaning up...")
    
    -- Stop all activities
    self:Stop()
    
    -- Disconnect events
    for _, connection in ipairs(self.Connections) do
        connection:Disconnect()
    end
    
    -- Clear state
    self.Active = false
    self.Connections = {}
    
    print("[Module] Cleanup complete")
end
```

## Best Practices

### 1. Single Responsibility
Each module has only one responsibility:
```lua
-- ✅ GOOD: Focused module
local Farm = {}
function Farm:Start() end
function Farm:Stop() end
return Farm

-- ❌ BAD: Too many responsibilities
local Everything = {}
function Everything:Farm() end
function Everything:Combat() end
function Everything:Teleport() end
function Everything:UI() end
return Everything
```

### 2. Minimal Dependencies
```lua
-- ✅ GOOD: Few dependencies
local Farm = {}
function Farm:Start()
    -- Self-contained logic
end
return Farm

-- ❌ BAD: Too many dependencies
local Farm = {}
function Farm:Start()
    require(module1)
    require(module2)
    require(module3)
    -- ...
end
return Farm
```

### 3. Clear Interface
```lua
-- ✅ GOOD: Clear public API
local Module = {}

-- Public methods (documented)
function Module:Start() end
function Module:Stop() end
function Module:GetStatus() end

-- Private methods (local)
local function internalHelper() end

return Module
```

### 4. Immutable Exports
```lua
-- ✅ GOOD: Return new table
local Module = {}
-- Define methods
return Module

-- ❌ BAD: Modify existing table
_G.Module = _G.Module or {}
-- This pollutes global scope
```

## Module Examples

### Complete Function Module
```lua
--[[
    Auto Farm Module
    
    Handles automatic farming of targets.
]]

local Farm = {
    -- Public state
    Active = false,
    CurrentTarget = nil,
    
    -- Configuration
    Config = {
        Speed = 5,
        Range = 100
    }
}

-- Private state
local connections = {}
local stats = {
    farmed = 0,
    startTime = 0
}

-- Private functions
local function findTarget()
    -- Implementation
end

local function attackTarget(target)
    -- Implementation
end

-- Public methods
function Farm:Start()
    if self.Active then
        warn("[Farm] Already running")
        return false
    end
    
    self.Active = true
    stats.startTime = tick()
    
    spawn(function()
        while self.Active do
            local target = findTarget()
            if target then
                self.CurrentTarget = target
                attackTarget(target)
                stats.farmed = stats.farmed + 1
            end
            wait(0.1)
        end
    end)
    
    return true
end

function Farm:Stop()
    self.Active = false
    self.CurrentTarget = nil
end

function Farm:GetStats()
    return {
        Farmed = stats.farmed,
        Runtime = tick() - stats.startTime
    }
end

return Farm
```

### Complete Tab Module
```lua
--[[
    Farm Tab
    
    UI for farm features.
]]

local FarmTab = {}

function FarmTab:Create(ui, functions)
    local tab = ui:CreateTab("Farm")
    
    -- State
    local farmActive = false
    local statsLabel = nil
    
    -- Controls
    tab:AddToggle("Auto Farm", false, function(enabled)
        farmActive = enabled
        
        if enabled then
            functions.Farm:Start()
        else
            functions.Farm:Stop()
        end
    end)
    
    tab:AddSeparator()
    
    -- Settings
    tab:AddSlider("Speed", 1, 10, 5, function(value)
        functions.Farm.Config.Speed = value
    end)
    
    tab:AddSeparator()
    
    -- Stats
    statsLabel = tab:AddLabel("Farmed: 0")
    
    -- Update stats
    spawn(function()
        while true do
            if farmActive then
                local stats = functions.Farm:GetStats()
                statsLabel:Update(string.format(
                    "Farmed: %d | Time: %.1fs",
                    stats.Farmed,
                    stats.Runtime
                ))
            end
            wait(1)
        end
    end)
    
    return tab
end

return FarmTab
```

## Testing Modules

### Unit Test Example
```lua
-- test_farm.lua
local Farm = require("farm")

-- Test initialization
assert(Farm.Active == false, "Should start inactive")

-- Test start
Farm:Start()
assert(Farm.Active == true, "Should be active after start")

-- Test stop
Farm:Stop()
assert(Farm.Active == false, "Should be inactive after stop")

print("All tests passed!")
```
