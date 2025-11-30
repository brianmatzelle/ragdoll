# Terminal Commands Cheat Sheet

Quick reference for running your Godot project from the command line.

## 🚀 Running the Game

```bash
# Run game (standard)
godot .

# Run with console output
godot --verbose .

# Run specific scene
godot scenes/main.tscn

# Run in windowed mode
godot --resolution 1280x720 .

# Run with remote debugging
godot --remote-debug tcp://127.0.0.1:6007 .
```

## 🛠️ Development Commands

```bash
# Open Godot editor
godot --editor .

# Check scripts for errors (no execution)
godot --check-only .

# Run headless (no window, useful for CI)
godot --headless .

# Export project
godot --export-release "iOS" builds/ragdoll.ipa
godot --export-release "macOS" builds/ragdoll.dmg
godot --export-release "Linux/X11" builds/ragdoll.x86_64

# List available export presets
godot --export-list
```

## 📱 Mobile Development

```bash
# iOS export (creates Xcode project)
godot --export "iOS" builds/ragdoll.xcodeproj
open builds/ragdoll.xcodeproj

# Android export
godot --export "Android" builds/ragdoll.apk

# Install on connected Android device
adb install builds/ragdoll.apk

# View Android logs
adb logcat -s godot
```

## 🧪 Testing & Debugging

```bash
# Run with verbose physics debug
godot --verbose --debug-physics .

# Run with FPS display
godot --debug-fps .

# Profile performance
godot --profiler .

# Memory profiling
godot --memory-profiler .
```

## 📦 Project Management

```bash
# Validate project.godot file
godot --check-only .

# Clean build files
rm -rf .godot/
rm -rf .import/
rm -rf builds/

# Reimport all assets
godot --editor --quit .
```

## 🔧 Advanced Commands

```bash
# Run with custom resolution
godot --resolution 1920x1080 --fullscreen false .

# Disable audio
godot --audio-driver Dummy .

# Use specific rendering backend
godot --rendering-driver opengl3 .
godot --rendering-driver vulkan .

# Set log level
godot --verbose --debug .

# Run script directly (for testing)
godot --script path/to/script.gd
```

## 📊 Automation & CI/CD

```bash
# Run unit tests (if using GUT or similar)
godot --headless --script addons/gut/gut_cmdln.gd

# Batch export all platforms
godot --export-release "iOS" builds/ios/ragdoll.ipa
godot --export-release "Android" builds/android/ragdoll.apk
godot --export-release "macOS" builds/macos/ragdoll.dmg
godot --export-release "Linux/X11" builds/linux/ragdoll.x86_64
godot --export-release "Windows Desktop" builds/windows/ragdoll.exe

# Create export templates directory
mkdir -p ~/.local/share/godot/templates/4.3.stable
```

## 🎮 Quick Start Workflow

```bash
# 1. Edit scripts in VSCode
code scripts/player.gd

# 2. Test immediately
godot .

# 3. If errors, check console
godot --verbose . 2>&1 | grep -i error

# 4. Export for iOS testing
godot --export "iOS" builds/ragdoll.xcodeproj && open builds/ragdoll.xcodeproj
```

## 💡 Pro Tips

### Alias for Convenience
Add to `~/.zshrc`:
```bash
alias g='godot'
alias ge='godot --editor .'
alias gr='godot .'
alias gv='godot --verbose .'
```

Then use:
```bash
ge    # Open editor
gr    # Run game
gv    # Run with logs
```

### Watch for Changes
```bash
# Auto-run when .gd files change (requires fswatch)
fswatch -o scripts/**/*.gd | xargs -n1 -I{} godot --quit .
```

### Quick Iteration Loop
```bash
# Keep editor open in background
godot --editor . &

# Edit in VSCode
code .

# Press F5 in Godot to test after saving
```

## 🐛 Troubleshooting

```bash
# "Command not found: godot"
export PATH="/Applications/Godot.app/Contents/MacOS:$PATH"

# Clear cache if things break
rm -rf .godot/ .import/

# Reset editor settings
rm -rf ~/.local/share/godot/

# Check Godot version
godot --version

# Verify export templates installed
ls ~/.local/share/godot/templates/
```

## 📚 More Info
- [Command Line Tutorial](https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html)
- [Export Guide](https://docs.godotengine.org/en/stable/tutorials/export/index.html)


