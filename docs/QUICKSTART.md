# Quick Start Guide

## For Sample Project

Welcome! This document will help you get started with the EnowHub infrastructure development.

## Prerequisites

1. **Node.js** - For build system
2. **Lua** - For Prometheus obfuscator
3. **Text Editor** - VS Code recommended
4. **Git** - For version control

## Setup Project

### 1. Install Dependencies
```bash
cd enowhub-example
npm install
```

### 2. Explore Structure
```
enowhub-example/
├── src/           # Your code goes here
├── build/         # Build output (auto-generated)
├── docs/          # Documentation (read this!)
└── build.js       # Build system
```

### 3. Read Documentation
Read this documentation in order:
1. [ARCHITECTURE.md](ARCHITECTURE.md) - Understand project structure
2. [MODULE_SYSTEM.md](MODULE_SYSTEM.md) - Learn module pattern
3. [CODING_STANDARDS.md](CODING_STANDARDS.md) - Follow coding standards
4. [BUILD_SYSTEM.md](BUILD_SYSTEM.md) - How to build project

## Your First Task

### Task 1: Implement Farm Function

File: `src/game1/functions/farm.lua`

**TODO:**
1. Implement `FindNearestTarget()` function
2. Implement `MoveTo()` function
3. Complete the farm loop in `Start()` method

**Hints:**
```lua
function Farm:FindNearestTarget()
    local player = game.Players.LocalPlayer
    local character = player.Character
    if not character then return nil end
    
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return nil end
    
    local nearestTarget = nil
    local nearestDistance = math.huge
    
    -- TODO: Loop through workspace
    -- TODO: Find objects with specific name/tag
    -- TODO: Calculate distance
    -- TODO: Return nearest one
    
    return nearestTarget
end
```

### Task 2: Create UI Tab

File: `src/game1/tabs/farm.lua`

**TODO:**
1. Add more UI controls
2. Add statistics display
3. Connect to farm functions

**Example:**
```lua
-- Add dropdown for farm mode
tab:AddDropdown("Farm Mode", {"Normal", "Fast", "Safe"}, function(selected)
    functions.Farm.Config.Mode = selected
end)

-- Add statistics
local statsLabel = tab:AddLabel("Farmed: 0")

-- Update stats every second
spawn(function()
    while true do
        local stats = functions.Farm:GetStats()
        statsLabel:Update("Farmed: " .. stats.Farmed)
        wait(1)
    end
end)
```

### Task 3: Test Your Code

```bash
# Build game1
npm run build:game1

# Check output
# File should be in: build/game1.lua
```

## Development Workflow

### 1. Write Code
Edit files di `src/game1/`

### 2. Test Locally
```bash
# Watch mode for auto-rebuild
npm run dev
```

### 3. Build
```bash
# Build all
npm run build

# Or build specific game
npm run build:game1
```

### 4. Test in Game
- Copy file from `build/game1.lua`
- Load in Roblox executor
- Test all features

## Common Patterns

### Pattern 1: Toggle Feature
```lua
-- In function module
local Feature = {}
Feature.Active = false

function Feature:Start()
    if self.Active then return end
    self.Active = true
    
    spawn(function()
        while self.Active do
            -- Your logic
            wait(0.1)
        end
    end)
end

function Feature:Stop()
    self.Active = false
end

return Feature

-- In tab module
tab:AddToggle("Feature", false, function(enabled)
    if enabled then
        functions.Feature:Start()
    else
        functions.Feature:Stop()
    end
end)
```

### Pattern 2: Configuration
```lua
-- In function module
local Feature = {
    Config = {
        Speed = 5,
        Range = 100
    }
}

-- In tab module
tab:AddSlider("Speed", 1, 10, 5, function(value)
    functions.Feature.Config.Speed = value
end)
```

### Pattern 3: Statistics
```lua
-- In function module
local stats = {
    count = 0,
    startTime = 0
}

function Feature:Start()
    stats.startTime = tick()
    -- ...
end

function Feature:GetStats()
    return {
        Count = stats.count,
        Runtime = tick() - stats.startTime
    }
end

-- In tab module
local label = tab:AddLabel("Stats: 0")

spawn(function()
    while true do
        local stats = functions.Feature:GetStats()
        label:Update(string.format(
            "Count: %d | Time: %.1fs",
            stats.Count,
            stats.Runtime
        ))
        wait(1)
    end
end)
```

## Debugging Tips

### 1. Use Print Statements
```lua
print("[Module] Starting...")
print("[Module] Target found:", target)
print("[Module] Distance:", distance)
```

### 2. Check for Nil
```lua
if not character then
    warn("[Module] Character is nil!")
    return
end
```

### 3. Use pcall for Errors
```lua
local success, error = pcall(function()
    -- Risky code
end)

if not success then
    warn("[Module] Error:", error)
end
```

### 4. Test in Parts
Don't test everything at once. Test per function:
```lua
-- Test 1: Can find target?
local target = Farm:FindNearestTarget()
print("Target:", target)

-- Test 2: Can move to target?
if target then
    Farm:MoveTo(target.Position)
end

-- Test 3: Full loop
Farm:Start()
```

## Getting Help

### 1. Read Documentation
Everything is in the `docs/` folder

### 2. Check Examples
Look at existing code in `src/game1/`

### 3. Ask Questions
Don't hesitate to ask!

## Next Steps

After completing Task 1-3:

1. **Implement Combat Module**
   - File: `src/game1/functions/combat.lua`
   - Implement auto attack logic

2. **Implement Teleport Module**
   - File: `src/game1/functions/teleport.lua`
   - Add more locations

3. **Create Game2**
   - Copy pattern from game1
   - Implement boss farming
   - Implement quest system

4. **Add New Features**
   - Think of new features
   - Create new modules
   - Add UI tabs

## Resources

- [Lua Documentation](https://www.lua.org/manual/5.1/)
- [Roblox API Reference](https://create.roblox.com/docs/reference/engine)
- [Prometheus Obfuscator](https://github.com/Levno7/Prometheus)

## Checklist

Before submitting code:
- [ ] Code follows naming conventions
- [ ] Added comments for complex logic
- [ ] Tested in actual game
- [ ] No errors in console
- [ ] Build successful
- [ ] Documentation updated (if needed)

Good luck! 🚀
