class_name GuardCharacter
extends CharacterBody2D


@export var patrol_points: Array[Marker2D]
@export var target: Node2D

@onready var state_machine_manager: StateMachineManager = $StateMachineManager as StateMachineManager
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D as AnimatedSprite2D


func _ready() -> void:
	state_machine_manager.enter_state(state_machine_manager.initial_state)


func _physics_process(_delta: float) -> void:
	if velocity.x != 0:
		animated_sprite_2d.flip_h = velocity.x < 0
	if not velocity.is_zero_approx():
		animated_sprite_2d.play("walk")
	else:
		animated_sprite_2d.play("idle")
	move_and_slide()
