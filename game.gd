extends Node
var jumping: bool = false
var velocity: float = 0.0
var gravity: float = 500.0
var jump_strength: float = -375.0
var rng: RandomNumberGenerator = RandomNumberGenerator.new()
var enemies: Array = []
var health = 100
var spawn_timer: Timer  # Reference to the spawn timer
var crouching = false
var enemy = load("res://enemy_s.tscn")
var count = 1
signal platform_game
func _ready() -> void:
	emit_signal("platform_game")
	SignalBus.player_hit.connect(_on_player_hit)
	$Health.add_theme_font_size_override("font_size", 50)
	$MC2D.position.x = 400
	rng.randomize()

	# Create and configure the enemy spawn timer
	spawn_timer = Timer.new()
	spawn_timer.wait_time = 2.5
	spawn_timer.autostart = true
	spawn_timer.one_shot = false
	spawn_timer.connect("timeout", Callable(self, "_on_spawn_timer_timeout"))
	add_child(spawn_timer)

func _on_spawn_timer_timeout() -> void:
	if health > 0:
		var heights = ['high', 'mid', 'low']
		var random_index = rng.randi_range(0, heights.size() - 1)
		spawn_enemy(heights[random_index])

func spawn_enemy(height) -> void:
	var enemy_spawn = enemy.instantiate()
	enemy_spawn.name = "enemy" + str(count)
	count += 1
	if height == 'high':
		enemy_spawn.position = $Marker2D.position
	elif height == 'mid':
		enemy_spawn.position = $Marker2D2.position
	elif height == 'low':
		enemy_spawn.position = $Marker2D3.position
	
	add_child(enemy_spawn)
	enemies.append(enemy_spawn)

func _physics_process(delta: float) -> void:
	if health <= 0:
		$blackout.visible = true
		$gameover.visible = true
		if not spawn_timer.is_stopped():
			spawn_timer.stop()
		$Timer.start()
		get_tree().change_scene_to_file("res://arcade.tscn")
	else:
		$blackout.visible = false
		$gameover.visible = false
		$Health.text = 'Health: ' + str(health)

		# Apply gravity
		if not jumping and $MC2D.position.y >= 370:
			velocity = 0.0
		else:
			velocity += gravity * delta

		# Apply velocity
		$MC2D.position.y += velocity * delta

		# Ground collision
		if $MC2D.position.y >= 470:
			$MC2D.position.y = 470
			velocity = 0.0
			jumping = false

		# Move enemies backward and check for collision
	

			
func _on_player_hit():
	if crouching:
			
		health -= 5
	
	else:
		
		health -= 10
		
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("space_bar") and not jumping:
		jumping = true
		velocity = jump_strength
	if event.is_action_pressed('restart'):
		health = 100
		spawn_timer.start()
	if event.is_action_pressed("crouch"):
		crouching = true
	if event.is_action_released('crouch') :
		crouching = false


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://arcade.tscn")
