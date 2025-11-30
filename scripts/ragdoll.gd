extends Node3D

## Simple ragdoll character
## Uses RigidBody3D with multiple collision shapes for realistic physics

@export var ragdoll_mass: float = 70.0
@export var joint_stiffness: float = 0.5

var body_parts: Array[RigidBody3D] = []
var is_active: bool = true

func _ready():
	setup_ragdoll()
	print("Ragdoll initialized with ", body_parts.size(), " body parts")

func setup_ragdoll():
	# Get all RigidBody3D children (body parts)
	for child in get_children():
		if child is RigidBody3D:
			body_parts.append(child)
			child.mass = ragdoll_mass / body_parts.size()

func activate_ragdoll():
	"""Enable physics simulation"""
	is_active = true
	for part in body_parts:
		part.freeze = false

func deactivate_ragdoll():
	"""Disable physics simulation"""
	is_active = false
	for part in body_parts:
		part.freeze = true

func apply_force_to_part(part_name: String, force: Vector3, position: Vector3 = Vector3.ZERO):
	"""Apply force to a specific body part"""
	for part in body_parts:
		if part.name == part_name:
			part.apply_impulse(force, position)
			break

func reset_position():
	"""Reset ragdoll to initial position"""
	position = Vector3(0, 2, -5)
	for part in body_parts:
		part.linear_velocity = Vector3.ZERO
		part.angular_velocity = Vector3.ZERO
