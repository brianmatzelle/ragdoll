extends WeaponBase

## Explosive weapon (grenade, rocket, etc.)
## Spawns a projectile that explodes on impact

@export var projectile_speed: float = 20.0
@export var explosion_radius: float = 5.0
@export var explosion_force: float = 1000.0

# Reference to projectile scene (set this in editor)
@export var projectile_scene: PackedScene

func _ready():
	weapon_name = "Explosive"
	damage = 50.0
	force = 1000.0
	fire_rate = 1.0
	ammo = 10
	super._ready()

func _do_fire(from: Vector3, direction: Vector3):
	"""Spawn explosive projectile"""
	print("Launching explosive...")
	
	# For now, just create a simple projectile without a scene
	# TODO: Create proper projectile scene with model/effects
	create_simple_projectile(from, direction)

func create_simple_projectile(from: Vector3, direction: Vector3):
	"""Create a basic RigidBody projectile"""
	var projectile = RigidBody3D.new()
	projectile.position = from
	
	# Add collision shape
	var collision = CollisionShape3D.new()
	var shape = SphereShape3D.new()
	shape.radius = 0.2
	collision.shape = shape
	projectile.add_child(collision)
	
	# Add visual mesh
	var mesh_instance = MeshInstance3D.new()
	var sphere_mesh = SphereMesh.new()
	sphere_mesh.radius = 0.2
	sphere_mesh.height = 0.4
	mesh_instance.mesh = sphere_mesh
	projectile.add_child(mesh_instance)
	
	# Add to scene
	get_tree().root.add_child(projectile)
	
	# Apply velocity
	projectile.linear_velocity = direction * projectile_speed
	
	# Connect collision signal
	projectile.body_entered.connect(_on_projectile_hit.bind(projectile))
	
	# Auto-destroy after 10 seconds
	await get_tree().create_timer(10.0).timeout
	if is_instance_valid(projectile):
		projectile.queue_free()

func _on_projectile_hit(body: Node, projectile: RigidBody3D):
	"""Called when projectile hits something"""
	print("Explosive hit: ", body.name)
	
	var explosion_center = projectile.global_position
	explode(explosion_center)
	
	# Destroy projectile
	projectile.queue_free()

func explode(center: Vector3):
	"""Create explosion effect and apply radial force"""
	print("BOOM at ", center)
	
	# Find all RigidBody3D objects within explosion radius
	var space_state = get_world_3d().direct_space_state
	var query = PhysicsShapeQueryParameters3D.new()
	
	var sphere = SphereShape3D.new()
	sphere.radius = explosion_radius
	query.shape = sphere
	query.transform = Transform3D(Basis(), center)
	query.collide_with_bodies = true
	
	var results = space_state.intersect_shape(query)
	
	for result in results:
		if result.collider is RigidBody3D:
			var body = result.collider as RigidBody3D
			var direction = (body.global_position - center).normalized()
			var distance = body.global_position.distance_to(center)
			
			# Force falls off with distance
			var falloff = 1.0 - (distance / explosion_radius)
			var final_force = explosion_force * falloff
			
			body.apply_impulse(direction * final_force, Vector3.ZERO)
			print("  Explosion hit: ", body.name, " Force: ", final_force)
	
	# TODO: Add particle effects, sound, screen shake


