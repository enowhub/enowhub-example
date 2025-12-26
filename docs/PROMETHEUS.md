# Prometheus Obfuscator Guide

## Overview

Prometheus is a Lua obfuscator used to protect code from reverse engineering.

## Installation

### Option 1: Include in Project
```bash
# Clone Prometheus ke folder prometheus/
git clone https://github.com/Levno7/Prometheus.git prometheus
```

### Option 2: Global Installation
```bash
# Install globally
git clone https://github.com/Levno7/Prometheus.git
cd Prometheus
# Add to PATH
```

## Usage

### Basic Command
```bash
lua prometheus/cli.lua --input original/game1.lua --output build/game1.lua
```

### With Options
```bash
lua prometheus/cli.lua \
  --input original/game1.lua \
  --output build/game1.lua \
  --preset Strong \
  --LuaVersion LuaU
```

## Presets

### Minify
- Minimal obfuscation
- Fast execution
- Smaller file size
- **Use for:** Development testing

```bash
--preset Minify
```

### Weak
- Basic obfuscation
- Good performance
- Moderate protection
- **Use for:** Public releases

```bash
--preset Weak
```

### Medium
- Balanced obfuscation
- Decent performance
- Good protection
- **Use for:** Premium scripts

```bash
--preset Medium
```

### Strong
- Maximum obfuscation
- Slower execution
- Best protection
- **Use for:** Private/exclusive scripts

```bash
--preset Strong
```

## Options

### Lua Version
```bash
--LuaVersion Lua51    # Standard Lua 5.1
--LuaVersion LuaU     # Roblox Luau (recommended)
```

### Random Seed
```bash
--Seed 12345          # Reproducible obfuscation
```

### Custom Config
```bash
--config config.json  # Use custom configuration
```

## Configuration File

Create `prometheus-config.json`:
```json
{
  "LuaVersion": "LuaU",
  "VarNamePrefix": "",
  "NameGenerator": "MangledShuffled",
  "PrettyPrint": false,
  "Seed": 0,
  "Steps": [
    {
      "Name": "Vmify",
      "Settings": {}
    },
    {
      "Name": "ConstantArray",
      "Settings": {
        "Treshold": 1,
        "StringsOnly": true,
        "Shuffle": true,
        "Rotate": true,
        "LocalWrapperTreshold": 1
      }
    }
  ]
}
```

Usage:
```bash
lua prometheus/cli.lua --input input.lua --config prometheus-config.json
```

## Integration with Build System

### In build.js
```javascript
function obfuscateFile(inputPath, gameName) {
    const outputPath = path.join(CONFIG.buildDir, `${gameName}.lua`);
    
    const command = `lua ${CONFIG.prometheusDir}/cli.lua ` +
        `--input "${inputPath}" ` +
        `--output "${outputPath}" ` +
        `--preset Strong ` +
        `--LuaVersion LuaU`;
    
    try {
        execSync(command, { stdio: 'inherit' });
        console.log(chalk.green(`✅ Obfuscated: ${outputPath}`));
        return outputPath;
    } catch (error) {
        console.error(chalk.red(`❌ Obfuscation failed: ${error.message}`));
        return null;
    }
}
```

## Best Practices

### 1. Test Before Obfuscating
Always test original code first:
```bash
# Test original
lua original/game1.lua

# If works, then obfuscate
npm run build
```

### 2. Keep Original Files
Never delete original files:
```
original/          # Keep these!
├── game1.lua
└── game2.lua

build/             # Obfuscated versions
├── game1.lua
└── game2.lua
```

### 3. Use Appropriate Preset
- Development: `Minify`
- Testing: `Weak`
- Production: `Medium` or `Strong`

### 4. Version Control
Don't commit obfuscated files:
```gitignore
# .gitignore
build/
original/
```

### 5. Backup Before Major Changes
```bash
# Backup before obfuscating
cp -r original/ backup/
npm run build
```

## Troubleshooting

### Error: "lua: command not found"
Install Lua:
```bash
# Windows (with Chocolatey)
choco install lua

# Linux
sudo apt-get install lua5.1

# macOS
brew install lua
```

### Error: "module not found"
Check Prometheus installation:
```bash
# Verify Prometheus exists
ls prometheus/cli.lua

# If not, clone it
git clone https://github.com/Levno7/Prometheus.git prometheus
```

### Obfuscated Code Not Working
1. Test original code first
2. Try weaker preset
3. Check for syntax errors
4. Verify Lua version compatibility

### Performance Issues
1. Use weaker preset
2. Disable heavy obfuscation steps
3. Optimize original code first

## Advanced Configuration

### Custom Steps
```json
{
  "Steps": [
    {
      "Name": "Vmify",
      "Settings": {
        "Treshold": 0.5
      }
    },
    {
      "Name": "ConstantArray",
      "Settings": {
        "Treshold": 1,
        "StringsOnly": false
      }
    },
    {
      "Name": "WrapInFunction",
      "Settings": {}
    },
    {
      "Name": "SplitStrings",
      "Settings": {
        "Treshold": 0.5
      }
    }
  ]
}
```

### Selective Obfuscation
Protect only sensitive parts:
```lua
-- Original code
local function publicFunction()
    -- This can be readable
end

-- Obfuscate this part
local sensitiveCode = [[
    -- Critical logic here
]]
loadstring(game:HttpGet("obfuscated-url"))()
```

## Performance Comparison

| Preset | File Size | Execution Speed | Protection Level |
|--------|-----------|-----------------|------------------|
| None   | 100%      | 100%            | 0%               |
| Minify | 80%       | 95%             | 20%              |
| Weak   | 120%      | 85%             | 50%              |
| Medium | 150%      | 70%             | 75%              |
| Strong | 200%      | 50%             | 95%              |

## Security Notes

1. **Obfuscation ≠ Encryption**
   - Can still be reverse engineered
   - Just makes it harder

2. **Don't Rely Solely on Obfuscation**
   - Use server-side validation
   - Implement anti-cheat
   - Monitor for abuse

3. **Update Regularly**
   - Deobfuscation tools improve
   - Update Prometheus regularly
   - Change obfuscation patterns

## Resources

- [Prometheus GitHub](https://github.com/Levno7/Prometheus)
- [Prometheus Documentation](https://levno7.github.io/Prometheus/)
- [Lua Obfuscation Guide](https://www.lua.org/pil/)
