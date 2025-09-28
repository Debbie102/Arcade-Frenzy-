extends Area2D

@onready var player = get_tree().get_nodes_in_group("player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= 300 * delta
	pass


func _on_body_entered(body) -> void:
	if body.is_in_group("player"):
		SignalBus.emit_signal("player_hit")
		queue_free()
	pass # Replace with function body.


func _on_area_entered(area: Area2D) -> void:
	queue_free()
