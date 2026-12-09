extends Control

@onready var play = $play
@onready var characterAnimation = $CharacterBody2D/character
@onready var character = $CharacterBody2D
@onready var obstacleNode = preload("res://obstacles.tscn")
@onready var parallax = $Parallax2D
var gap = 200
var OBSTACLES = []
func _ready() -> void:
	parallax.autoscroll.x = 0
	for i in range(3):
		if(OBSTACLES.size() == 0):
			var obstacles = obstacleNode.instantiate()
			obstacles.visible = true
			obstacles.position.x = 1000
			self.add_child(obstacles)
			OBSTACLES.append(obstacles)
		else:
			var obstacles = obstacleNode.instantiate()
			obstacles.visible =true
			obstacles.position.x = OBSTACLES[OBSTACLES.size() - 1].position.x + gap
			self.add_child(obstacles)
			OBSTACLES.append(obstacles)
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
		
	

# Obstacles


func _on_play_pressed() -> void:
	play.queue_free();
	parallax.autoscroll.x = -100
	
	characterAnimation.play("run")
