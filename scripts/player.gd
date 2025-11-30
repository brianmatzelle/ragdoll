extends Node3D

## Player controller for ragdoll sandbox game
## Handles camera movement, weapon selection, and shooting
##
## Can be attached to:
##   - A Node3D with a Camera3D child named "Camera3D"
##   - Directly to a Camera3D node

@export var mouse_sensitivity: float = 0.3
@export var camera_distance: float = 5.0
@export var shoot_force: float = 500.0

var current_weapon: String = "gun"
var is_mobile: bool = false
var camera: Camera3D

func _ready():
	# Auto-detect camera setup
	if has_node("Camera3D"):
		# Camera3D is a child node
		camera = $Camera3D
	else:
		# Try to find any Camera3D in the scene and use it
		camera = get_viewport().get_camera_3d()
		if not camera:
			push_error("Player script needs a Camera3D! Add one as child named 'Camera3D' or ensure one exists in scene")
			return
	
	# Detect if running on mobile
	is_mobile = OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")
	
	if not is_mobile:
		# Capture mouse on desktop
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	print("Player ready - Mobile: ", is_mobile, " Camera: ", camera.name)

func _input(event):
	if not camera:
		return
		
	# Desktop mouse look
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))
		camera.rotate_x(deg_to_rad(-event.relative.y * mouse_sensitivity))
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-80), deg_to_rad(80))
	
	# Shoot input
	if event.is_action_pressed("shoot"):
		shoot()
	
	# Release mouse on desktop (for debugging)
	if event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _process(delta):
	# Mobile touch look (if you add touch controls)
	if is_mobile:
		handle_mobile_look(delta)

func handle_mobile_look(delta):
	# TODO: Implement touch-based camera rotation
	# You can use get_viewport().get_mouse_position() for simple dragging
	pass

func shoot():
	if not camera:
		push_error("Cannot shoot - no camera!")
		return
		
	print("Shooting with: ", current_weapon)
	
	# Raycast from camera center
	var space_state = get_world_3d().direct_space_state
	var from = camera.global_position
	var to = from + (-camera.global_transform.basis.z * 1000)
	
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	
	var result = space_state.intersect_ray(query)
	
	if result:
		print("Hit: ", result.collider.name)
		
		# Apply force if it's a RigidBody
		if result.collider is RigidBody3D:
			var direction = (to - from).normalized()
			var impact_position = result.position
			result.collider.apply_impulse(direction * shoot_force, impact_position - result.collider.global_position)
			
			# Optional: Create impact effect
			create_impact_effect(impact_position)

func create_impact_effect(position: Vector3):
	# TODO: Add particle effect or visual feedback at impact point
	pass

func switch_weapon(weapon_name: String):
	current_weapon = weapon_name
	print("Switched to: ", weapon_name)
