extends Control

@onready var play = $play
@onready var characterAnimation = $CharacterBody2D/character
@onready var character = $CharacterBody2D

const GRAVITY = 1400.0
const JUMP_VELOCITY = -600.0
const GROUND_Y = 315.0  # Adjust this number to match your grass height

func _physics_process(delta: float) -> void:
	# Apply gravity
	character.velocity.y += GRAVITY * delta
	character.position.y += character.velocity.y * delta

	# Stop falling when feet hit the ground line
	if character.position.y >= GROUND_Y:
		character.position.y = GROUND_Y
		character.velocity.y = 0.0

	# Jump only when standing on the ground line
	if Input.is_action_just_pressed("ui_accept") and character.position.y == GROUND_Y:
		character.velocity.y = JUMP_VELOCITY
		
	


func _on_play_pressed() -> void:
	play.queue_free();
	characterAnimation.play("run")
