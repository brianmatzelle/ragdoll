# Ragdoll Sandbox Game

A simple 3D physics-based game where players use weapons against ragdolls, built with Godot 4.

## 🎮 Game Concept
- Player has weapons (gun, explosives, etc.)
- 3D ragdoll target across the room
- Physics-based interactions
- Cross-platform: iOS primary, desktop secondary

## 🛠️ Tech Stack
- **Engine**: Godot 4.3+
- **Language**: GDScript (Python-like)
- **Platforms**: iOS, macOS, Windows, Linux
- **IDE**: VSCode with Godot extensions

## 📋 Prerequisites

### 1. Install Godot 4
```bash
# macOS (Homebrew)
brew install --cask godot

# Or download from: https://godotengine.org/download/macos/
```

### 2. Install VSCode Extensions
- **godot-tools** (for GDScript syntax highlighting and LSP)
- **Godot Files** (for .tscn file viewing)

### 3. Configure Godot for Command Line
```bash
# Add Godot to PATH (adjust path to your Godot installation)
# Add to ~/.zshrc:
export PATH="/Applications/Godot.app/Contents/MacOS:$PATH"

# Test it works
godot --version
```

## 🚀 Project Setup

### Initialize Project
```bash
# The project.godot file defines this as a Godot project
# Open project in Godot editor
godot --editor .

# Or run without editor (headless)
godot --headless .
```

### Run from Terminal
```bash
# Run the game
godot .

# Run specific scene
godot main.tscn

# Export for iOS
godot --export-release "iOS" builds/ragdoll.ipa
```

## 📁 Project Structure
```
ragdoll/
├── project.godot          # Project configuration
├── scenes/                # Game scenes
│   ├── main.tscn         # Main game scene
│   ├── player.tscn       # Player controller
│   ├── ragdoll.tscn      # Ragdoll character
│   └── weapons/          # Weapon scenes
├── scripts/              # GDScript files
│   ├── player.gd
│   ├── ragdoll.gd
│   └── weapon.gd
├── assets/               # 3D models, textures, sounds
│   ├── models/
│   ├── textures/
│   └── sounds/
└── export_presets.cfg    # Export settings for platforms

```

## 🎯 Development Workflow

### 1. VSCode-First Approach
- Edit `.gd` scripts in VSCode
- Godot auto-reloads on save
- Use Godot editor only for scene setup/debugging

### 2. Terminal Commands
```bash
# Run game with console output
godot --verbose .

# Run with remote debugging
godot --remote-debug tcp://127.0.0.1:6007

# Check for script errors
godot --check-only .
```

### 3. iOS Development
```bash
# Export template (first time only)
godot --export-template-manager

# Build for iOS
godot --export "iOS" builds/ragdoll.xcodeproj

# Then open Xcode and deploy to device
open builds/ragdoll.xcodeproj
```

## 🧩 Key Godot Concepts for Beginners

### Nodes & Scenes
- **Node**: Basic building block (like React components)
- **Scene**: Collection of nodes (like a component tree)
- Everything is a scene tree

### Physics Nodes (Important for Ragdoll)
- **RigidBody3D**: Dynamic physics object (your ragdoll)
- **CollisionShape3D**: Define collision boundaries
- **PhysicalBone3D**: Individual ragdoll limbs
- **Skeleton3D**: Bone structure for ragdoll

### Common Node Types
- **Node3D**: Base 3D object (like a Transform)
- **Camera3D**: Player view
- **MeshInstance3D**: 3D model renderer
- **Area3D**: Trigger zones (weapon impact detection)

## 📚 Next Steps
1. Open project in Godot editor to visualize scene tree
2. Start with `scenes/main.tscn` and `scripts/player.gd`
3. Check out official Godot 3D tutorial: https://docs.godotengine.org/en/stable/getting_started/first_3d_game/
4. Study ragdoll physics examples in Godot demos

## 🔗 Resources
- [Godot Docs](https://docs.godotengine.org/)
- [Godot iOS Export Guide](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html)
- [GDScript Basics](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)
- [3D Physics Tutorial](https://docs.godotengine.org/en/stable/tutorials/physics/physics_introduction.html)

## 🐛 Troubleshooting
- **"Command not found: godot"**: Add Godot to PATH (see Prerequisites)
- **iOS export fails**: Install Xcode Command Line Tools (`xcode-select --install`)
- **VSCode GDScript not working**: Install godot-tools extension and configure LSP


