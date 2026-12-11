extends Control
@onready var play = $play
@onready var characterAnimation = $CharacterBody2D/character
@onready var character = $CharacterBody2D
@onready var obstacleNode = preload("res://obstacles.tscn")
@onready var parallax = $Parallax2D
var speed = 1
var gap = 100
var scoreMultiplier = 0.1
var score = 0
var state = false
var OBSTACLES = []
func _game_over(body):
	if(body == character):
		characterAnimation.play('idle');
		parallax.autoscroll.x = 0
		$Label.visible = true
		$retry.visible = true
		state = false
func _deploy_obstacles(own):
	own.queue_free()
	OBSTACLES.erase(own)
	var obstacles = obstacleNode.instantiate()
	var diffGap = randi_range(5,8)*gap
	obstacles.position.x = OBSTACLES[OBSTACLES.size() -1].position.x + diffGap
	obstacles.position.y = 530
	self.add_child(obstacles)
	obstacles.get_node("notifier").screen_exited.connect(_deploy_obstacles.bind(obstacles))
	obstacles.get_node('Area2D').body_entered.connect(_game_over)
	OBSTACLES.append(obstacles)
func _ready() -> void:
	parallax.autoscroll.x = 0
	for i in range(3):
		if(OBSTACLES.size() == 0):
			var obstacles = obstacleNode.instantiate()
			
			obstacles.position.x = 1000
			obstacles.position.y = 530
			self.add_child(obstacles)
			obstacles.get_node("notifier").screen_exited.connect(_deploy_obstacles.bind(obstacles))
			obstacles.get_node('Area2D').body_entered.connect(_game_over)
			OBSTACLES.append(obstacles)
		else:
			var obstacles = obstacleNode.instantiate()
			
			obstacles.position.y = 530
			var diffGap = randi_range(5,8)*gap
			obstacles.position.x = OBSTACLES[OBSTACLES.size() - 1].position.x + diffGap
			self.add_child(obstacles)
			obstacles.get_node("notifier").screen_exited.connect(_deploy_obstacles.bind(obstacles))
			obstacles.get_node('Area2D').body_entered.connect(_game_over)
			OBSTACLES.append(obstacles)
const GRAVITY = 1400.0
const JUMP_VELOCITY = -800.0
const GROUND_Y = 315.0 
func _create_obstacles():
	var obstacles = obstacleNode.instantiate()
	obstacles.position.y = 530
	obstacles.position.x = character.position.x + 900
	self.add_child(obstacles)
	OBSTACLES.append(obstacles)
	obstacles.get_node("notifier").screen_exited.connect(_deploy_obstacles.bind(obstacles))
	obstacles.get_node('Area2D').body_entered.connect(_game_over)
	for i in range(4):
		var newObstacles = obstacleNode.instantiate()
		newObstacles.position.y = 530
		var diffGap = randi_range(5,8)*gap
		newObstacles.position.x = OBSTACLES[OBSTACLES.size() - 1].position.x + diffGap
		self.add_child(newObstacles)
		OBSTACLES.append(newObstacles)
		
		newObstacles.get_node("notifier").screen_exited.connect(_deploy_obstacles.bind(newObstacles))
		newObstacles.get_node('Area2D').body_entered.connect(_game_over)
func _physics_process(delta: float) -> void:
	# Apply gravity
	
	character.velocity.y += GRAVITY * delta
	character.position.y += character.velocity.y * delta

	# Stop falling when feet hit the ground line
	if character.position.y >= GROUND_Y :
		if(state):
			characterAnimation.play("run")
		character.position.y = GROUND_Y
		character.velocity.y = 0.0

	# Jump only when standing on the ground line
	if Input.is_action_just_pressed("ui_accept") and character.position.y == GROUND_Y:
		characterAnimation.play("jump")
		$jump.play()
		character.velocity.y = JUMP_VELOCITY
	
	
func _free():
	for i in OBSTACLES:
		i.queue_free()
# Obstacles
func _process(delta: float) -> void:
	if state:
		$score.text = 'Score: {score}'.format({"score":round(score+scoreMultiplier)})
		score += scoreMultiplier
		for i in OBSTACLES:
			i.position.x -= (350 * speed) * delta

func _on_play_pressed() -> void:
	play.queue_free();
	state = true
	characterAnimation.speed_scale=2
	
		
	parallax.autoscroll.x = -350 * speed
	
	characterAnimation.play("run")


func _on_retry_pressed() -> void:
	$Label.visible = false
	$retry.visible = false
	score = 0
	parallax.autoscroll.x = -350 * speed
	character.position.x = 100
	state = true


func _on_option_button_item_selected(index: int) -> void:
	if(index + 1 == speed):
		print('returned')
		return
	speed = index + 1
	
	if(index == 0):
		gap = 100;
		scoreMultiplier = 0.1
		_free()
		OBSTACLES.clear()
		_create_obstacles()
	elif(index == 1):
		gap = 150
		scoreMultiplier = 0.4
		_free()
		OBSTACLES.clear()
		_create_obstacles()
	elif(index == 2):
		gap = 250
		scoreMultiplier = 0.6
		_free()
		OBSTACLES.clear()
		_create_obstacles()
	if state:
		parallax.autoscroll.x = -350 * speed
	
		
		
