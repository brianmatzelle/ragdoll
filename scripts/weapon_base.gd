extends Node3D

## Base class for all weapons
## Inherit from this for specific weapon types (gun, explosive, etc.)

class_name WeaponBase

@export var weapon_name: String = "Base Weapon"
@export var damage: float = 10.0
@export var force: float = 500.0
@export var fire_rate: float = 0.5  # Seconds between shots
@export var ammo: int = -1  # -1 = infinite

var can_fire: bool = true
var current_ammo: int

signal weapon_fired(weapon_name: String)
signal ammo_changed(current: int, max: int)

func _ready():
	current_ammo = ammo

func fire(from: Vector3, direction: Vector3) -> bool:
	"""
	Attempt to fire the weapon
	Returns true if successful, false if on cooldown or out of ammo
	"""
	if not can_fire:
		return false
	
	if ammo != -1 and current_ammo <= 0:
		print("Out of ammo!")
		return false
	
	# Perform the actual firing logic
	_do_fire(from, direction)
	
	# Handle ammo
	if ammo != -1:
		current_ammo -= 1
		ammo_changed.emit(current_ammo, ammo)
	
	# Start cooldown
	can_fire = false
	await get_tree().create_timer(fire_rate).timeout
	can_fire = true
	
	weapon_fired.emit(weapon_name)
	return true

func _do_fire(from: Vector3, direction: Vector3):
	"""
	Override this in child classes to implement weapon-specific behavior
	"""
	print("Base weapon fired - override _do_fire() in child class")

func reload():
	"""Reset ammo to max"""
	current_ammo = ammo
	ammo_changed.emit(current_ammo, ammo)
	print(weapon_name, " reloaded!")


