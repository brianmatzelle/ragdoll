extends WeaponBase

## Hitscan gun weapon
## Instantly raycasts and applies force to hit target

@export var max_range: float = 1000.0
@export var bullet_spread: float = 0.0  # Degrees of random spread

func _ready():
	weapon_name = "Gun"
	damage = 10.0
	force = 500.0
	fire_rate = 0.2
	ammo = -1  # Infinite ammo
	super._ready()

func _do_fire(from: Vector3, direction: Vector3):
	"""Perform hitscan raycast"""
	var space_state = get_world_3d().direct_space_state
	
	# Apply spread if configured
	var spread_direction = direction
	if bullet_spread > 0:
		spread_direction = apply_spread(direction, bullet_spread)
	
	var to = from + (spread_direction * max_range)
	
	# Create raycast query
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	
	var result = space_state.intersect_ray(query)
	
	if result:
		print("Gun hit: ", result.collider.name)
		
		# Apply force if it's a RigidBody
		if result.collider is RigidBody3D:
			var impact_direction = spread_direction
			var impact_position = result.position
			var relative_position = impact_position - result.collider.global_position
			
			result.collider.apply_impulse(
				impact_direction * force,
				relative_position
			)
			
			print("  Applied force: ", force, " at ", relative_position)
	else:
		print("Gun missed")

func apply_spread(direction: Vector3, spread_degrees: float) -> Vector3:
	"""Apply random spread to direction vector"""
	var spread_rad = deg_to_rad(spread_degrees)
	var random_x = randf_range(-spread_rad, spread_rad)
	var random_y = randf_range(-spread_rad, spread_rad)
	
	# Rotate direction by random amounts
	var spread_dir = direction.rotated(Vector3.UP, random_x)
	spread_dir = spread_dir.rotated(direction.cross(Vector3.UP).normalized(), random_y)
	
	return spread_dir.normalized()


