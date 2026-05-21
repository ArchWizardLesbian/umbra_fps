class_name MovementComponent
extends Node

@export var velocity: Vector3
@export var vel_spin: Vector3

@export var vel_falloff: float = 1.079
@export var vel_spin_falloff: float = 1.079

@export var grav_jump_flow: float = 1.0

@export var actor: Node3D


func _physics_process(delta: float):

#basic velocity reductors
	velocity /= vel_falloff

	if actor is CharacterBody3D and not actor.is_on_floor():
		velocity += actor.get_gravity() * min(1.0, grav_jump_flow)
		grav_jump_flow = lerp(grav_jump_flow, 1.0, 0.12)
		print(velocity)

	actor.velocity = velocity
	actor.move_and_slide()

	if actor.is_on_floor():
		grav_jump_flow = 0.5
