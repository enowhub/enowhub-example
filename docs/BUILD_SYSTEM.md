# Build System Documentation

## Overview

Build system uses Node.js to automate the process:
1. Combining multiple Lua files
2. Obfuscation with Prometheus
3. Output management

## Architecture

```
Source Files (src/)
    ↓
Combine (build.js)
    ↓
Original File (original/)
    ↓
Obfuscate (Prometheus)
    ↓
Build Output (build/)
```

## Commands

### Build All Games
```bash
npm run build
# or
node build.js --all
```

### Build Specific Game
```bash
npm run build:game1
# or
node build.js --game game1
```

### Watch Mode (Development)
```bash
npm run dev
# or
node build.js --watch
```

### Clean Build
```bash
npm run clean
# or
node build.js --clean
```

## Build Process

### 1. File Combining

Build system combines all Lua files into one:

```javascript
function combineGameFiles(gameName) {
    // 1. Read init.lua as base
    let combined = fs.readFileSync(initFile, 'utf8');
    
    // 2. Read and append all function files
    // 3. Read and append all tab files
    // 4. Read and append all util files
    
    // 5. Write to original/
    fs.writeFileSync(outputPath, combined);
}
```

**Order of combining:**
1. `init.lua` (base)
2. `utils/*.lua` (utilities first)
3. `functions/*.lua` (business logic)
4. `tabs/*.lua` (UI last)

### 2. Obfuscation

Uses Prometheus to obfuscate:

```javascript
function obfuscateFile(inputPath, gameName) {
    // Call Prometheus CLI
    execSync(`lua prometheus/cli.lua --input ${inputPath} --output ${outputPath}`);
}
```

**Prometheus Options:**
- `--preset` - Obfuscation preset (Minify, Weak, Medium, Strong)
- `--LuaVersion` - Target Lua version (Lua51, LuaU)
- `--Seed` - Random seed for obfuscation

### 3. Output Management

Files are saved to:
- `original/` - Combined but not obfuscated
- `build/` - Final obfuscated output

## Configuration

Edit `CONFIG` object in `build.js`:

```javascript
const CONFIG = {
    srcDir: path.join(__dirname, 'src'),
    buildDir: path.join(__dirname, 'build'),
    originalDir: path.join(__dirname, 'original'),
    prometheusDir: path.join(__dirname, 'prometheus'),
    games: ['game1', 'game2']
};
```

## Watch Mode

Watch mode uses `chokidar` to monitor file changes:

```javascript
function watchMode() {
    const watcher = chokidar.watch(CONFIG.srcDir, {
        ignored: /(^|[\/\\])\../,
        persistent: true
    });
    
    watcher.on('change', (filePath) => {
        // Determine which game to rebuild
        const gameName = extractGameName(filePath);
        buildGame(gameName);
    });
}
```

**Behavior:**
- Watches all files in `src/`
- Rebuilds only affected game
- Shows colored console output

## Error Handling

Build system handles errors gracefully:

```javascript
try {
    const result = buildGame(gameName);
    if (result) {
        console.log(chalk.green('✅ Build successful'));
    } else {
        console.error(chalk.red('❌ Build failed'));
    }
} catch (error) {
    console.error(chalk.red('❌ Error:', error.message));
}
```

## Extending Build System

### Add New Game

1. Create folder in `src/newgame/`
2. Add to `CONFIG.games` array:
```javascript
games: ['game1', 'game2', 'newgame']
```

### Add Build Step

Add new function and call in `buildGame()`:

```javascript
function customBuildStep(gameName) {
    // Your custom logic
}

function buildGame(gameName) {
    combineGameFiles(gameName);
    customBuildStep(gameName);  // Add here
    obfuscateFile(gameName);
}
```

### Add CLI Option

Add to argument parsing:

```javascript
if (args.includes('--custom')) {
    // Handle custom option
}
```

## Performance Tips

1. **Incremental Builds** - Only rebuild changed games
2. **Parallel Builds** - Build multiple games simultaneously
3. **Caching** - Cache unchanged files
4. **Minification** - Minify before obfuscation

## Troubleshooting

### Build Fails

1. Check if all source files exist
2. Verify Lua syntax in source files
3. Check Prometheus installation
4. Review error messages in console

### Obfuscation Issues

1. Verify Prometheus is installed
2. Check Lua version compatibility
3. Try different obfuscation presets
4. Test with `--preset Minify` first

### Watch Mode Not Working

1. Check if `chokidar` is installed
2. Verify file permissions
3. Check if files are in `src/` directory

## Best Practices

1. **Always test original before obfuscating**
2. **Keep backups of working builds**
3. **Use version control (git)**
4. **Document custom build steps**
5. **Test in actual game environment**

## Integration with CI/CD

Example GitHub Actions workflow:

```yaml
name: Build
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: actions/setup-node@v2
      - run: npm install
      - run: npm run build
      - uses: actions/upload-artifact@v2
        with:
          name: builds
          path: build/
```
