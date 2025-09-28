extends Area3D

@onready var player = get_tree().get_nodes_in_group("player")
const SPEED = 5.0
const JUMP_VELOCITY = 4.5



func _physics_process(delta: float) -> void:
	$AnimatedSprite3D.play("idle")


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		queue_free()
