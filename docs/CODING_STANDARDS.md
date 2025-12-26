# Coding Standards

## Overview

This document explains the coding standards that should be followed to maintain consistency and code quality.

## Naming Conventions

### Variables
```lua
-- ✅ GOOD: camelCase for local variables
local playerName = "John"
local isActive = true
local currentTarget = nil

-- ❌ BAD
local PlayerName = "John"  -- PascalCase for variables
local is_active = true     -- snake_case
```

### Functions
```lua
-- ✅ GOOD: PascalCase for public methods
function Module:StartFarming()
end

-- ✅ GOOD: camelCase for local functions
local function findNearestTarget()
end

-- ❌ BAD
function Module:start_farming()  -- snake_case
end
```

### Modules
```lua
-- ✅ GOOD: PascalCase for module names
local FarmModule = {}
local CombatSystem = {}

-- ❌ BAD
local farm_module = {}
local combatsystem = {}
```

### Constants
```lua
-- ✅ GOOD: UPPER_CASE for constants
local MAX_DISTANCE = 100
local DEFAULT_SPEED = 5

-- ❌ BAD
local maxDistance = 100
```

## Code Structure

### Module Template
```lua
--[[
    Module Name - Brief Description
    
    Detailed description of what this module does.
    
    @author Your Name
    @version 1.0.0
]]

local ModuleName = {}

-- Constants
local CONSTANT_VALUE = 100

-- State
ModuleName.Active = false
ModuleName.Config = {}

-- Private functions
local function privateHelper()
    -- Implementation
end

-- Public methods
--[[
    Method description
    @param paramName type - Parameter description
    @return type - Return value description
]]
function ModuleName:PublicMethod(paramName)
    -- Implementation
end

-- Export
return ModuleName
```

### Function Documentation
```lua
--[[
    Start auto farming
    
    This function initializes the farming loop and begins
    automatically farming the nearest targets.
    
    @param options table - Configuration options
        - speed number - Farm speed (1-10)
        - mode string - Farm mode ("Normal", "Fast", "Safe")
    @return boolean - Success status
]]
function Farm:Start(options)
    -- Implementation
end
```

## Code Style

### Indentation
- Use **4 spaces** (not tabs)
- Consistent indentation in all files

```lua
-- ✅ GOOD
function Module:Method()
    if condition then
        doSomething()
    end
end

-- ❌ BAD (inconsistent)
function Module:Method()
  if condition then
      doSomething()
  end
end
```

### Line Length
- Maximum **100 characters** per line
- Break long lines with proper indentation

```lua
-- ✅ GOOD
local result = someFunction(
    parameter1,
    parameter2,
    parameter3
)

-- ❌ BAD
local result = someFunction(parameter1, parameter2, parameter3, parameter4, parameter5)
```

### Spacing
```lua
-- ✅ GOOD: Space after commas, around operators
local x = 1 + 2
local array = {1, 2, 3}
if x == 1 then end

-- ❌ BAD
local x=1+2
local array={1,2,3}
if x==1 then end
```

### Blank Lines
```lua
-- ✅ GOOD: Blank lines between logical sections
function Module:Method1()
    -- Implementation
end

function Module:Method2()
    -- Implementation
end

-- ❌ BAD: No separation
function Module:Method1()
    -- Implementation
end
function Module:Method2()
    -- Implementation
end
```

## Best Practices

### 1. Error Handling
```lua
-- ✅ GOOD: Always handle errors
function Module:DoSomething()
    if not self:Validate() then
        warn("[Module] Validation failed")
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

-- ❌ BAD: No error handling
function Module:DoSomething()
    -- Just do it, what could go wrong?
    riskyOperation()
end
```

### 2. Nil Checks
```lua
-- ✅ GOOD: Check for nil
local character = player.Character
if not character then
    warn("Character not found")
    return
end

local humanoid = character:FindFirstChild("Humanoid")
if not humanoid then
    warn("Humanoid not found")
    return
end

-- ❌ BAD: Assume everything exists
local humanoid = player.Character.Humanoid  -- Can error!
```

### 3. Magic Numbers
```lua
-- ✅ GOOD: Use named constants
local MAX_HEALTH = 100
local RESPAWN_TIME = 5

if health > MAX_HEALTH then
    health = MAX_HEALTH
end

-- ❌ BAD: Magic numbers
if health > 100 then
    health = 100
end
```

### 4. Comments
```lua
-- ✅ GOOD: Explain WHY, not WHAT
-- Delay to prevent rate limiting
wait(1)

-- ✅ GOOD: Complex logic explanation
-- Calculate distance using Pythagorean theorem
-- because Magnitude is expensive in tight loops
local dx = x2 - x1
local dy = y2 - y1
local distance = math.sqrt(dx*dx + dy*dy)

-- ❌ BAD: Obvious comments
-- Add 1 to x
x = x + 1

-- ❌ BAD: Commented code (remove it!)
-- local oldCode = doSomething()
```

### 5. DRY (Don't Repeat Yourself)
```lua
-- ✅ GOOD: Extract common logic
local function teleportTo(position)
    local character = getCharacter()
    if character then
        character.HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

teleportTo(Vector3.new(0, 10, 0))
teleportTo(Vector3.new(100, 10, 0))

-- ❌ BAD: Repeated code
local character = getCharacter()
if character then
    character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
end

local character = getCharacter()
if character then
    character.HumanoidRootPart.CFrame = CFrame.new(100, 10, 0)
end
```

### 6. Early Returns
```lua
-- ✅ GOOD: Early returns reduce nesting
function Module:Process()
    if not self.Active then return end
    if not self:Validate() then return end
    
    -- Main logic here
    self:DoWork()
end

-- ❌ BAD: Deep nesting
function Module:Process()
    if self.Active then
        if self:Validate() then
            -- Main logic here
            self:DoWork()
        end
    end
end
```

### 7. Table Construction
```lua
-- ✅ GOOD: Clear table structure
local config = {
    Speed = 5,
    Range = 100,
    Enabled = true
}

-- ✅ GOOD: Array with trailing comma
local items = {
    "Item1",
    "Item2",
    "Item3",
}

-- ❌ BAD: Inconsistent formatting
local config = {Speed=5,Range=100,
Enabled=true}
```

## Anti-Patterns to Avoid

### 1. Global Variables
```lua
-- ❌ BAD: Global pollution
myVariable = 123

-- ✅ GOOD: Local variables
local myVariable = 123
```

### 2. Tight Loops
```lua
-- ❌ BAD: No wait in loop
while true do
    doSomething()
end

-- ✅ GOOD: Always wait
while true do
    doSomething()
    wait(0.1)
end
```

### 3. God Objects
```lua
-- ❌ BAD: One module does everything
local Everything = {
    farm = function() end,
    combat = function() end,
    teleport = function() end,
    ui = function() end,
    -- 100 more functions...
}

-- ✅ GOOD: Separate concerns
local Farm = require("farm")
local Combat = require("combat")
local Teleport = require("teleport")
```

## Git Commit Messages

Format:
```
<type>: <subject>

<body>

<footer>
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Code style (formatting)
- `refactor`: Code refactoring
- `test`: Tests
- `chore`: Maintenance

Examples:
```
feat: add auto boss farming

Implemented auto boss detection and farming loop
with configurable attack patterns.

Closes #123

---

fix: teleport causing character death

Added safety checks before teleporting to prevent
falling through map or spawning in walls.

---

docs: update architecture guide

Added section about module patterns and
dependency injection.
```

## Code Review Checklist

Before submitting code:
- [ ] Follows naming conventions
- [ ] Has proper documentation
- [ ] Includes error handling
- [ ] No magic numbers
- [ ] No repeated code
- [ ] Proper indentation
- [ ] No trailing whitespace
- [ ] Tested in game
- [ ] No console errors
- [ ] Follows module pattern
