class_name MovementInputComponent
extends Node

@export var move_comp: MovementComponent

@export var speed_mult: float
@export var jump_mult: float

func _physics_process(delta: float):

	var input_vec := Input.get_vector("leftMove","rightMove","forwardMove","backMove")

	var tempvel = Vector3(input_vec.x,0.0,input_vec.y)

	if Input.is_action_just_pressed("jump") and move_comp.actor.is_on_floor():
		tempvel.y += 52.5 * jump_mult
		move_comp.grav_jump_flow = -1.0

	tempvel = tempvel.normalized()
	tempvel = clamp(tempvel,Vector3(-56.0,-256.0,-56.0),Vector3(56.0,256.0,56.0))
	tempvel = tempvel.normalized()
	tempvel *= speed_mult
	tempvel = clamp(tempvel,Vector3(-56.0,-256.0,-56.0),Vector3(56.0,256.0,56.0))

	move_comp.velocity = lerp(tempvel, move_comp.velocity, 0.9)
	move_comp.velocity.y += tempvel.y
