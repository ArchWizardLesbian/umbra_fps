extends CharacterBody3D


const SPEED = 2.35
const JUMP_VELOCITY = 5.5
const MOUSE_SENSITIVITY = 0.002

const SPEED_CAP = 9.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y += JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("leftMove", "rightMove", "forwardMove", "backMove")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = move_toward(velocity.x, direction.x * SPEED * SPEED_CAP, SPEED)
		velocity.z = move_toward(velocity.z, direction.z * SPEED * SPEED_CAP, SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		$playerEyes.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		$playerEyes.rotation.x = clampf($playerEyes.rotation.x,deg_to_rad(-85),deg_to_rad(85))
	if event.is_action_released("menuButton"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
