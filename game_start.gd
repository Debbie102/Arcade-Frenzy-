extends Area3D
@onready var player = get_tree().get_nodes_in_group("player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_timer_timeout() -> void:
	SignalBus.emit_signal("game_start")
	queue_free()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		$Timer.start()
		$what.visible = true
