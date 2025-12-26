/**
 * EnowHub Build System - Sample Version
 * 
 * Build system to compile and obfuscate Lua scripts
 * using Prometheus obfuscator.
 * 
 * Usage:
 *   node build.js --all              # Build all games
 *   node build.js --game game1       # Build specific game
 *   node build.js --watch            # Watch mode
 *   node build.js --clean            # Clean build folder
 */

const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');
const chokidar = require('chokidar');
const chalk = require('chalk');

// Configuration
const CONFIG = {
    srcDir: path.join(__dirname, 'src'),
    buildDir: path.join(__dirname, 'build'),
    originalDir: path.join(__dirname, 'original'),
    prometheusDir: path.join(__dirname, 'prometheus'),
    games: ['game1', 'game2']
};

/**
 * Ensure directories exist
 */
function ensureDirectories() {
    [CONFIG.buildDir, CONFIG.originalDir].forEach(dir => {
        if (!fs.existsSync(dir)) {
            fs.mkdirSync(dir, { recursive: true });
        }
    });
}

/**
 * Read Lua file with compatibility fixes
 */
function readLuaFile(filePath) {
    if (fs.existsSync(filePath)) {
        let content = fs.readFileSync(filePath, 'utf8');
        // Remove 'continue' statements (Lua 5.1 doesn't support continue)
        content = content.replace(/^(\s*)continue\s*$/gm, '$1-- continue (removed for Lua 5.1 compatibility)');
        return content;
    }
    return '';
}

/**
 * Build shared modules
 */
function buildSharedModules(category, namespace) {
    const output = [];
    const sharedPath = path.join(CONFIG.srcDir, 'shared', category);
    
    if (!fs.existsSync(sharedPath)) {
        return output;
    }
    
    output.push(`-- Shared ${category.charAt(0).toUpperCase() + category.slice(1)}`);
    output.push(`${namespace} = {}`);
    
    processSharedDirectory(sharedPath, namespace, category, output);
    
    output.push('');
    return output;
}

/**
 * Process shared directory recursively
 */
function processSharedDirectory(dirPath, namespace, category, output) {
    const items = fs.readdirSync(dirPath);
    
    for (const item of items) {
        const itemPath = path.join(dirPath, item);
        const stat = fs.statSync(itemPath);
        
        if (stat.isDirectory()) {
            // Handle subfolder
            const subNamespace = `${namespace}.${item}`;
            output.push('');
            output.push(`${subNamespace} = {}`);
            processSharedDirectory(itemPath, subNamespace, `${category}/${item}`, output);
        } else if (item.endsWith('.lua')) {
            // Handle lua file
            const moduleName = path.basename(item, '.lua');
            const content = readLuaFile(itemPath);
            const relativePath = itemPath.replace(path.join(CONFIG.srcDir, 'shared') + path.sep, '').replace(/\\/g, '/');
            
            output.push('');
            output.push(`-- shared/${relativePath}`);
            output.push(`${namespace}.${moduleName} = (function()`);
            output.push(content);
            output.push('end)()');
        }
    }
}

/**
 * Build project modules
 */
function buildProjectModules(projectPath, category, namespace) {
    const output = [];
    const categoryPath = path.join(projectPath, category);
    
    if (!fs.existsSync(categoryPath)) {
        return output;
    }
    
    output.push(`-- ${category.charAt(0).toUpperCase() + category.slice(1)} Modules`);
    output.push(`local ${namespace} = {}`);
    
    // Filter out index.lua files - they're only for development
    const files = fs.readdirSync(categoryPath).filter(f => f.endsWith('.lua') && f !== 'index.lua');
    
    for (const file of files) {
        const moduleName = path.basename(file, '.lua');
        const content = readLuaFile(path.join(categoryPath, file));
        
        output.push('');
        output.push(`-- ${category}/${file}`);
        output.push(`${namespace}.${moduleName} = (function()`);
        output.push(content);
        output.push('end)()');
    }
    
    output.push('');
    return output;
}

/**
 * Replace require statements
 */
function replaceRequireStatements(code) {
    let processed = code;
    
    // Shared modules with subfolders
    processed = processed.replace(/require\(script\.Parent\.shared\.ui\.tabs\.(\w+)\)/g, 'Shared.UI.tabs.$1');
    processed = processed.replace(/require\(script\.Parent\.shared\.ui\.(\w+)\)/g, 'Shared.UI.$1');
    processed = processed.replace(/require\(script\.Parent\.shared\.core\.(\w+)\)/g, 'Shared.Core.$1');
    processed = processed.replace(/require\(script\.Parent\.shared\.utils\.(\w+)\)/g, 'Shared.Utils.$1');
    
    // Project modules
    processed = processed.replace(/require\(script\.functions\.(\w+)\)/g, 'Functions.$1');
    processed = processed.replace(/require\(script\.tabs\.(\w+)\)/g, 'Tabs.$1');
    processed = processed.replace(/require\(script\.utils\.(\w+)\)/g, 'Utils.$1');
    
    return processed;
}

/**
 * Combine all Lua files for a game into single file
 */
function combineGameFiles(gameName) {
    console.log(chalk.blue(`📦 Combining files for ${gameName}...`));
    
    const gameDir = path.join(CONFIG.srcDir, gameName);
    const initFile = path.join(gameDir, 'init.lua');
    
    if (!fs.existsSync(initFile)) {
        console.error(chalk.red(`❌ init.lua not found for ${gameName}`));
        return null;
    }
    
    let output = [];
    output.push('-- EnowHub - ' + gameName);
    output.push('-- Built with modular system');
    output.push('-- DO NOT EDIT THIS FILE DIRECTLY - Edit files in src/ folder');
    output.push('');
    
    // Build shared modules
    console.log(chalk.gray('  Building shared modules...'));
    output.push('-- Shared Modules');
    output.push('local Shared = {}');
    output.push('');
    
    output = output.concat(buildSharedModules('ui', 'Shared.UI'));
    output = output.concat(buildSharedModules('core', 'Shared.Core'));
    output = output.concat(buildSharedModules('utils', 'Shared.Utils'));
    
    // Build project modules
    console.log(chalk.gray('  Building project modules...'));
    output = output.concat(buildProjectModules(gameDir, 'functions', 'Functions'));
    output = output.concat(buildProjectModules(gameDir, 'tabs', 'Tabs'));
    output = output.concat(buildProjectModules(gameDir, 'utils', 'Utils'));
    
    // Add main initialization
    console.log(chalk.gray('  Adding main initialization...'));
    output.push('-- Main Initialization');
    
    let processedInit = readLuaFile(initFile);
    processedInit = replaceRequireStatements(processedInit);
    
    output.push(processedInit);
    
    const outputContent = output.join('\n');
    const outputPath = path.join(CONFIG.originalDir, `${gameName}.lua`);
    fs.writeFileSync(outputPath, outputContent);
    
    console.log(chalk.green(`✅ Combined: ${outputPath}`));
    return outputPath;
}

/**
 * Obfuscate Lua file using Prometheus
 */
function obfuscateFile(inputPath, gameName) {
    console.log(chalk.blue(`🔒 Obfuscating ${gameName}...`));
    
    const outputPath = path.join(CONFIG.buildDir, `${gameName}.lua`);
    const prometheusCliPath = path.join(CONFIG.prometheusDir, 'cli.lua');
    
    if (fs.existsSync(prometheusCliPath)) {
        try {
            // Prometheus CLI usage: lua cli.lua --preset <preset> <input> --out <output>
            const command = `lua "${prometheusCliPath}" --preset Minify "${inputPath}" --out "${outputPath}"`;
            
            execSync(command, {
                stdio: 'pipe',
                encoding: 'utf8'
            });
            
            console.log(chalk.green(`✅ Obfuscated: ${outputPath}`));
            return outputPath;
        } catch (error) {
            console.log(chalk.yellow(`⚠️  Prometheus obfuscation failed, copying original...`));
            console.log(chalk.gray(`   Error: ${error.message}`));
            fs.copyFileSync(inputPath, outputPath);
            return outputPath;
        }
    } else {
        console.log(chalk.yellow(`⚠️  Prometheus not found at: ${prometheusCliPath}`));
        console.log(chalk.gray('   Copying original to build...'));
        fs.copyFileSync(inputPath, outputPath);
        return outputPath;
    }
}

/**
 * Build a single game
 */
function buildGame(gameName) {
    console.log(chalk.yellow(`\n🚀 Building ${gameName}...\n`));
    
    const combinedFile = combineGameFiles(gameName);
    if (!combinedFile) return false;
    
    const obfuscatedFile = obfuscateFile(combinedFile, gameName);
    return obfuscatedFile !== null;
}

/**
 * Build all games
 */
function buildAll() {
    console.log(chalk.cyan('🏗️  Building all games...\n'));
    
    let success = 0;
    let failed = 0;
    
    CONFIG.games.forEach(game => {
        if (buildGame(game)) {
            success++;
        } else {
            failed++;
        }
    });
    
    console.log(chalk.cyan(`\n📊 Build Summary: ${success} success, ${failed} failed`));
}

/**
 * Clean build directory
 */
function clean() {
    console.log(chalk.yellow('🧹 Cleaning build directory...'));
    
    if (fs.existsSync(CONFIG.buildDir)) {
        fs.rmSync(CONFIG.buildDir, { recursive: true });
        fs.mkdirSync(CONFIG.buildDir);
    }
    
    if (fs.existsSync(CONFIG.originalDir)) {
        fs.rmSync(CONFIG.originalDir, { recursive: true });
        fs.mkdirSync(CONFIG.originalDir);
    }
    
    console.log(chalk.green('✅ Clean complete'));
}

/**
 * Watch mode for development
 */
function watchMode() {
    console.log(chalk.cyan('👀 Watch mode enabled...\n'));
    
    const watcher = chokidar.watch(CONFIG.srcDir, {
        ignored: /(^|[\/\\])\../,
        persistent: true
    });
    
    watcher.on('change', (filePath) => {
        console.log(chalk.yellow(`\n📝 File changed: ${filePath}`));
        
        // Determine which game to rebuild
        const gameName = path.relative(CONFIG.srcDir, filePath).split(path.sep)[0];
        
        if (CONFIG.games.includes(gameName)) {
            buildGame(gameName);
        } else if (gameName === 'shared') {
            // If shared file changed, rebuild all games
            console.log(chalk.yellow('Shared file changed, rebuilding all games...'));
            buildAll();
        }
    });
    
    console.log(chalk.green('✅ Watching for changes...'));
}

// Main execution
function main() {
    const args = process.argv.slice(2);
    
    ensureDirectories();
    
    if (args.includes('--clean')) {
        clean();
    } else if (args.includes('--watch')) {
        buildAll();
        watchMode();
    } else if (args.includes('--game')) {
        const gameIndex = args.indexOf('--game') + 1;
        const gameName = args[gameIndex];
        
        if (CONFIG.games.includes(gameName)) {
            buildGame(gameName);
        } else {
            console.error(chalk.red(`❌ Unknown game: ${gameName}`));
            console.log(chalk.yellow(`Available games: ${CONFIG.games.join(', ')}`));
        }
    } else if (args.includes('--all')) {
        buildAll();
    } else {
        console.log(chalk.yellow('Usage:'));
        console.log('  node build.js --all              # Build all games');
        console.log('  node build.js --game <name>      # Build specific game');
        console.log('  node build.js --watch            # Watch mode');
        console.log('  node build.js --clean            # Clean build');
    }
}

main();
