class_name MovementComponent
extends Node

@export var velocity: Vector3
@export var vel_spin: Vector3

@export var vel_falloff: float = 1.079
@export var vel_spin_falloff: float = 1.079

@export var actor: Node3D


func _physics_process(delta: float):

#basic velocity reductors
	velocity /= vel_falloff

	if actor is CharacterBody3D and not actor.is_on_floor():
		velocity += actor.get_gravity()

	actor.velocity = velocity
	actor.move_and_slide()
