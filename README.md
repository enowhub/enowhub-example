# EnowHub Example - Sample Project

This project is a sample template to learn the structure and architecture of EnowHub/Enowsploit.

## 📁 Project Structure

```
enowhub-example/
├── build/              # Build output
├── original/           # Original scripts before obfuscation
├── src/               # Main source code
│   ├── game1/         # Example game 1
│   ├── game2/         # Example game 2
│   └── shared/        # Shared utilities and functions
├── prometheus/        # Lua obfuscator (Prometheus)
├── docs/              # Complete documentation
├── build.js           # Build system
└── package.json       # Dependencies

```

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Build Project
```bash
# Build all games
npm run build

# Build specific game
npm run build:game1
npm run build:game2
```

### 3. Development Mode
```bash
# Watch mode for development
npm run dev
```

## 📚 Documentation

See `docs/` folder for complete documentation:
- [Architecture Guide](docs/ARCHITECTURE.md) - Project architecture explanation
- [Build System](docs/BUILD_SYSTEM.md) - How the build system works
- [Coding Standards](docs/CODING_STANDARDS.md) - Code writing standards
- [Module System](docs/MODULE_SYSTEM.md) - Modular system used

## 🎯 Project Goals

This project is designed to demonstrate:
1. Modular Lua structure for Roblox exploits
2. Build system with Node.js
3. Obfuscation with Prometheus
4. Development best practices
5. Separation of concerns (tabs, functions, utils)

## 📝 Implementation Tasks

Implement the empty functions in:
- `src/game1/functions/*.lua`
- `src/game2/functions/*.lua`

Follow the existing patterns and read the documentation before coding.

## ⚠️ Note

This is a sample project. All functions are still skeletons/placeholders.
Your task is to implement the actual logic.
