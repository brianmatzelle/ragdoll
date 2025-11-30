extends Node3D

## Main game scene
## Manages game state, UI, and coordinates player/ragdoll interactions

@onready var player = $Player
@onready var ragdoll = $Ragdoll
@onready var ui = $UI

var score: int = 0
var game_state: String = "playing"

func _ready():
	print("=== Ragdoll Sandbox Game Started ===")
	print("Platform: ", OS.get_name())
	print("Mobile: ", OS.has_feature("mobile"))
	print("Controls: ", "Touch" if OS.has_feature("mobile") else "Mouse + Keyboard")
	
	setup_game()

func setup_game():
	# Initialize game elements
	if ragdoll:
		ragdoll.activate_ragdoll()
	
	# Set up UI
	update_score_display()

func _process(delta):
	# Game loop logic
	if Input.is_action_just_pressed("ui_accept"):
		reset_game()

func reset_game():
	print("Resetting game...")
	score = 0
	update_score_display()
	
	if ragdoll:
		ragdoll.reset_position()

func update_score_display():
	# TODO: Update UI label when UI scene is created
	pass

func on_ragdoll_hit(body_part: String, force: float):
	"""Called when ragdoll is hit by weapon"""
	score += int(force / 10)
	update_score_display()
	print("Hit: ", body_part, " Force: ", force, " Score: ", score)

func _input(event):
	# Global input handling
	if event.is_action_pressed("ui_cancel"):
		# Show pause menu or exit
		pass
