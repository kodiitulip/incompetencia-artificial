class_name MovementComponent
extends Node

@export var mass: float = 10.0
@export var speed: float = 50.0
@export var actor: CharacterBody2D


func is_in_range(local_position: Vector2, max_radius: float) -> bool:
	var dist: float = actor.position.distance_to(local_position) 
	return dist < max_radius


func move_to(local_position: Vector2, threshold: float = 4.0) -> bool:
	var desired_velocity: Vector2 = (local_position - actor.position).normalized() * speed
	var steering: Vector2 = desired_velocity - actor.velocity
	actor.velocity += steering / mass
	return actor.position.distance_squared_to(local_position) < threshold


func find_path_from_actor(end: Vector2) -> PackedVector2Array:
	return MainGrid.find_path(actor.position, end)


func stop() -> void:
	actor.velocity = Vector2.ZERO
