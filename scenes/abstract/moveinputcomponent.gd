class_name MovementInputComponent
extends Node

@export var move_comp: MovementComponent

func _physics_process(delta: float):
	var input_vec := Input.get_vector("leftMove","rightMove","forwardMove","backMove")
	if Input.is_action_just_pressed("jump") and move_comp.actor.is_on_floor():
		move_comp.velocity.y += 125.0
	move_comp.velocity += Vector3(input_vec.x,0.0,input_vec.y) * 3.0
	move_comp.velocity = clamp(move_comp.velocity,Vector3(-28.0,-28.0,-28.0),Vector3(28.0,28.0,28.0))
