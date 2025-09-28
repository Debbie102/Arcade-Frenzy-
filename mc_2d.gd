extends CharacterBody2D
@onready var game = get_node("/root/Arcade_Machine/TextureRect/Control/Node")
@onready var anim_tree = $AnimatedSprite2D/AnimationTree
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var jumping
var event = false
var ducking
var platform = false
func _ready() -> void:
	if game != null:
		game.platform_game.connect(_on_game_load)
	
func _on_game_load():
	platform = true
	
func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("space_bar"):
		jumping = true
	elif Input.is_action_just_released("space_bar"):
		jumping = false
	if Input.is_action_just_pressed("crouch"):
		ducking = true
	elif Input.is_action_just_released("crouch"):
		ducking = false
	if platform == false:
		var direction = Input.get_vector("move_left","move_right","move_up","move_down")
		velocity = direction * 600

		var input_vector = direction
	else:
		if Input.is_action_pressed("move_down"):
			velocity.y += 300
			pass
		elif Input.is_action_pressed("move_up"):
			velocity.y -= 300
			pass
	move_and_slide()

	if velocity.length() == 0.0:
		anim_tree.get("parameters/playback").travel("idle")
	else:
		anim_tree.get("parameters/playback").travel("walk")
		#anim_tree.set("parameters/idle/blend_position",input_vector)
		#anim_tree.set("parameters/walk/blend_position",input_vector)
		
func _process(delta):
	_update_animation_parameters()

func _update_animation_parameters():
	if Input.is_action_just_pressed("space_bar"):
		anim_tree["parameters/conditions/jump"] = true
		anim_tree["parameters/conditions/is_idle"] = false
		
		anim_tree["parameters/conditions/is_walking"] = false
	if ducking == true:
		pass
		anim_tree["parameters/conditions/duck"] = true
		anim_tree["parameters/conditions/is_idle"] = false
		anim_tree["parameters/conditions/is_walking"] = false
	else:
		anim_tree["parameters/conditions/duck"] = false

		anim_tree["parameters/conditions/jump"] = false
		anim_tree["parameters/conditions/is_idle"] = true
		anim_tree["parameters/conditions/is_walking"] = true
	
