extends Control

@onready var platformer = load("res://game.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$glitch.play("glitch")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	$glitch.stop()
	$glitch.visible = false
	var platformer_inst = platformer.instantiate()
	$TextureRect/Control.add_child(platformer_inst)
	$Timer.stop()
	
