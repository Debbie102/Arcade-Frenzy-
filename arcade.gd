extends Node3D
var game_start = load("res://game_start.tscn")
var enemy = load("res://enemy_3d.tscn")
@onready var player_camera = $MC_3d/Camera3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rand = randi_range(1,5)
	_spawn_enemy(rand)
	_game_init(rand)
	SignalBus.game_start.connect(_on_game_start)
	player_camera.make_current()
func _game_init(rand_pos):
	var game_inst = game_start.instantiate()
	if rand_pos == 1:
		game_inst.position = $pos.position
	elif rand_pos == 2:
		game_inst.position = $pos2.position
	elif rand_pos == 3:
		game_inst.position = $pos3.position
	elif rand_pos == 4:
		game_inst.position = $pos4.position
	elif rand_pos == 5:
		game_inst.position = $pos5.position
	add_child(game_inst)
func _spawn_enemy(rand_pos):
	var enemy_inst = enemy.instantiate()
	
	if rand_pos == 1:
		enemy_inst.position = $pos.position
	elif rand_pos == 2:
		enemy_inst.position = $pos2.position
	elif rand_pos == 3:
		enemy_inst.position = $pos3.position
	elif rand_pos == 4:
		enemy_inst.position = $pos4.position
	elif rand_pos == 5:
		enemy_inst.position = $pos5.position
	add_child(enemy_inst)
func _on_game_start():
	get_tree().change_scene_to_file("res://arcade_machine.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
