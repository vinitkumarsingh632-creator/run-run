extends Control

@onready var play = $play
@onready var characterAnimation = $CharacterBody2D/character


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	play.queue_free();
	characterAnimation.play("run")
