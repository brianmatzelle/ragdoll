# Getting Started - Your First Steps

## 🎯 Goal
Create a simple 3D scene with a ragdoll you can shoot at.

## Step 1: Install Godot
```bash
# Install via Homebrew
brew install --cask godot

# Verify installation
godot --version
```

## Step 2: Open Project in Godot Editor
```bash
cd /Users/brianmatzelle/projects/active/ragdoll
godot --editor .
```

## Step 3: Create Your First Scene

### A. Create Main Scene
1. In Godot: **Scene → New Scene → 3D Scene**
2. Rename root node to "Main"
3. Attach script: `scripts/main.gd`

### B. Add Player Camera
1. Add child node: **Camera3D**
2. Name it "Player"
3. Set position: `(0, 2, 5)`
4. Set rotation: `(-10, 0, 0)`
5. Attach script: `scripts/player.gd`

### C. Add Lighting
1. Add **DirectionalLight3D**
2. Set rotation: `(-45, 45, 0)`
3. Enable shadows

### D. Add Ground
1. Add **StaticBody3D** → name "Ground"
2. Add child **CollisionShape3D**
3. Set shape: **BoxShape3D**
4. Set scale: `(10, 0.1, 10)`
5. Add child **MeshInstance3D**
6. Set mesh: **BoxMesh**
7. Set material: Gray color

### E. Add Simple Ragdoll (Temporary)
For now, create a simple test object:
1. Add **RigidBody3D** → name "Ragdoll"
2. Set position: `(0, 2, -5)`
3. Add child **CollisionShape3D** (to RigidBody3D)
4. Set shape: **CapsuleShape3D**
5. Add child **MeshInstance3D** (also to RigidBody3D, sibling of CollisionShape3D)
6. Set mesh: **CapsuleMesh**
7. Attach script `scripts/ragdoll.gd` to the RigidBody3D node

**Node tree should look like:**
```
Ragdoll (RigidBody3D)
├── CollisionShape3D
└── MeshInstance3D
```

### F. Save Scene
- Save as `scenes/main.tscn`
- Set as main scene: **Project → Project Settings → Run → Main Scene**

## Step 4: Test in Editor
- Press **F5** or click Play button
- You should see:
  - Gray ground
  - Capsule in the distance
  - Click to shoot (applies force to ragdoll)

## Step 5: Run from Terminal
```bash
# Close editor, then:
godot .

# Or with verbose output:
godot --verbose .
```

## Step 6: Edit Scripts in VSCode
```bash
# Open project in VSCode
code .

# Edit scripts in /scripts/ folder
# Godot will auto-reload when you save
```

## 🎨 Next Steps - Making it Better

### 1. Create Proper Ragdoll (Later)
You'll want to replace the capsule with an actual ragdoll:
- Use **Skeleton3D** with **PhysicalBone3D** nodes
- Or import a 3D model with bones
- Connect body parts with **PinJoint3D** or **Generic6DOFJoint3D**

### 2. Add More Weapons
- Create `scripts/weapon_gun.gd`, `scripts/weapon_explosive.gd`
- Add UI buttons for weapon switching

### 3. Add Mobile Touch Controls
- Create on-screen joystick for camera
- Add shoot button
- Implement in `player.gd` → `handle_mobile_look()`

### 4. Add Visual Effects
- Particle effects for impacts
- Sound effects
- Blood splatter (if desired)

### 5. Export to iOS
```bash
# First time: Download iOS export templates
godot --export-template-manager

# Create export preset (do this in editor once)
# Then export:
godot --export "iOS" builds/ragdoll.xcodeproj

# Open in Xcode:
open builds/ragdoll.xcodeproj
```

## 📚 Learning Resources

### Essential Godot Tutorials
1. **Official 3D Tutorial**: https://docs.godotengine.org/en/stable/getting_started/first_3d_game/
2. **Physics Introduction**: https://docs.godotengine.org/en/stable/tutorials/physics/physics_introduction.html
3. **GDScript Basics**: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html

### Ragdoll Physics Tutorials
- Search YouTube: "Godot 4 ragdoll physics"
- Look for tutorials using **PhysicalBone3D** and **Skeleton3D**

### Mobile Export
- **iOS Export Guide**: https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html
- **Mobile Optimization**: https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html

## 🐛 Common Issues

### "godot: command not found"
Add to `~/.zshrc`:
```bash
export PATH="/Applications/Godot.app/Contents/MacOS:$PATH"
```

### Scripts not working
- Make sure script is attached to node in scene tree
- Check Godot console for errors (bottom panel in editor)

### iOS export fails
- Install Xcode: `xcode-select --install`
- Download iOS export templates in Godot editor

### VSCode GDScript not highlighting
- Install extension: `geequlim.godot-tools`
- Configure LSP in settings (already done in `.vscode/settings.json`)

## 💡 Pro Tips

1. **Use Editor for Scene Setup, VSCode for Scripting**
   - Scene tree is visual - use Godot editor
   - Scripts are text - use VSCode

2. **Keep Editor Running in Background**
   - Edit `.gd` files in VSCode
   - Save file → Godot auto-reloads
   - Press F5 to test immediately

3. **Print Debug Often**
   ```gdscript
   print("Player position: ", global_position)
   ```

4. **Read Error Messages**
   - Godot's errors are usually clear
   - Check bottom panel in editor

5. **Start Simple, Iterate**
   - Get basic shooting working first
   - Add complexity gradually
   - Don't worry about perfect ragdoll physics yet

---

**You're ready to build! Start with Step 2 and work through the scene creation. 🚀**


