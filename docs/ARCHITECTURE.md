# Architecture Guide

## Overview

EnowHub uses a modular architecture that separates concerns based on function and responsibility. Each game has a consistent structure to facilitate maintenance and development.

## Folder Structure

```
src/
├── game1/              # Game-specific code
│   ├── init.lua        # Entry point
│   ├── functions/      # Business logic
│   ├── tabs/           # UI components
│   └── utils/          # Game-specific utilities
├── game2/              # Another game
└── shared/             # Shared utilities
    ├── utils.lua       # Common utilities
    └── ui.lua          # UI library
```

## Separation of Concerns

### 1. Functions (Business Logic)

The `functions/` folder contains all business logic:
- **farm.lua** - Auto farming logic
- **combat.lua** - Combat/fighting logic
- **teleport.lua** - Teleportation logic
- **collect.lua** - Item collection logic

**Principles:**
- No UI code here
- Pure logic and state management
- Reusable and testable

**Example:**
```lua
-- ✅ GOOD: Pure logic
function Farm:Start()
    self.Active = true
    spawn(function()
        while self.Active do
            self:FindTarget()
            self:AttackTarget()
            wait(0.1)
        end
    end)
end

-- ❌ BAD: Mixed with UI
function Farm:Start()
    self.Active = true
    UI:ShowNotification("Farm started") -- Don't do this!
end
```

### 2. Tabs (UI Components)

The `tabs/` folder contains UI components:
- **main.lua** - Main tab
- **farm.lua** - Farm tab
- **combat.lua** - Combat tab
- **settings.lua** - Settings tab

**Principles:**
- Only UI creation and event handling
- Call functions from `functions/` modules
- No business logic here

**Example:**
```lua
-- ✅ GOOD: UI calls function
tab:AddToggle("Auto Farm", false, function(enabled)
    if enabled then
        functions.Farm:Start()
    else
        functions.Farm:Stop()
    end
end)

-- ❌ BAD: Business logic in UI
tab:AddToggle("Auto Farm", false, function(enabled)
    -- Don't implement farm logic here!
    while enabled do
        -- farming code...
    end
end)
```

### 3. Utils (Utilities)

The `utils/` folder contains helper functions:
- **config.lua** - Configuration management
- **logger.lua** - Logging utilities
- **validator.lua** - Input validation

**Principles:**
- Stateless helper functions
- Reusable across modules
- No side effects

### 4. Shared (Cross-Game)

The `shared/` folder contains code used by all games:
- **utils.lua** - Common utilities
- **ui.lua** - UI library wrapper
- **network.lua** - Network utilities

## Module Pattern

Each module uses a consistent pattern:

```lua
-- Module definition
local ModuleName = {}

-- State (if needed)
ModuleName.Active = false
ModuleName.Config = {}

-- Public methods
function ModuleName:PublicMethod()
    -- Implementation
end

-- Private methods (local)
local function privateMethod()
    -- Implementation
end

-- Export
return ModuleName
```

## Data Flow

```
User Input (UI)
    ↓
Tab Handler
    ↓
Function Module (Business Logic)
    ↓
Shared Utils (if needed)
    ↓
Roblox API
```

## Best Practices

### 1. Single Responsibility
Each module is responsible for only one thing:
- Farm module → Farming logic
- Combat module → Combat logic
- UI module → UI creation

### 2. Dependency Injection
Pass dependencies as parameters:

```lua
-- ✅ GOOD
function Tab:Create(ui, functions)
    -- Use injected dependencies
end

-- ❌ BAD
function Tab:Create()
    local functions = require(...) -- Don't require inside
end
```

### 3. Error Handling
Always handle errors:

```lua
function Module:DoSomething()
    if not self:Validate() then
        warn("[Module] Validation failed!")
        return false
    end
    
    local success, error = pcall(function()
        -- Risky operation
    end)
    
    if not success then
        warn("[Module] Error:", error)
        return false
    end
    
    return true
end
```

### 4. State Management
Manage state clearly:

```lua
local Module = {
    -- State variables
    Active = false,
    CurrentTarget = nil,
    
    -- Configuration
    Config = {
        Speed = 5,
        Range = 50
    }
}
```

## Testing Strategy

1. **Unit Tests** - Test individual functions
2. **Integration Tests** - Test module interactions
3. **Manual Tests** - Test in actual game

## Performance Considerations

1. **Avoid Tight Loops** - Always use `wait()` in loops
2. **Cleanup Connections** - Disconnect events when done
3. **Lazy Loading** - Load modules only when needed
4. **Caching** - Cache frequently accessed data

## Security

1. **Validate Inputs** - Always validate user inputs
2. **Safe Teleport** - Check for valid positions
3. **Anti-Detection** - Implement delays and randomization
4. **Error Handling** - Don't expose internal errors

## Extensibility

To add a new feature:

1. Create module in `functions/`
2. Create tab in `tabs/`
3. Export in `index.lua`
4. Update `init.lua` to load module

Example:
```lua
-- functions/newfeature.lua
local NewFeature = {}
function NewFeature:Start() end
return NewFeature

-- tabs/newfeature.lua
local NewFeatureTab = {}
function NewFeatureTab:Create(ui, functions) end
return NewFeatureTab

-- functions/index.lua
Functions.NewFeature = require(script.Parent.newfeature)

-- tabs/index.lua
Tabs.NewFeature = require(script.Parent.newfeature)
```
