extends CharacterBody3D
# How fast the player moves in meters per second.
@export var speed = 7
# The downward acceleration when in the air, in meters per second squared.
@export var fall_acceleration = 75
var target_velocity = Vector3.ZERO

const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:
	if velocity.length() == 0.0:
		$AnimatedSprite3D.play("idle")
	else:
		$AnimatedSprite3D.play("walk")
	# Add the gravity.
	var direction = Vector3.ZERO

	# We check for each move input and update the direction accordingly.
	if Input.is_action_pressed("move_right"):
		$AnimatedSprite3D.flip_h = false
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		$AnimatedSprite3D.flip_h = true
		direction.x -= 1
	if Input.is_action_pressed("move_up"):
		# Notice how we are working with the vector's x and z axes.
		# In 3D, the XZ plane is the ground plane.
		direction.z -= 1
	if Input.is_action_pressed("move_down"):
		direction.z += 1
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Setting the basis property will affect the rotation of the node.
		
	# Ground Velocity
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed

	# Vertical Velocity
	if not is_on_floor(): # If in the air, fall towards the floor. Literally gravity
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)

	# Moving the Character
	velocity = target_velocity
	move_and_slide()
