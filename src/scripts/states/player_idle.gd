class_name PlayerIdleState
extends State

@export var state_on_target_moved: State
@export var movement_component: MovementComponent

var target: Node2D

var _last_target_pos: Vector2

func _ready() -> void:
	target = owner.get('target')
	if target:
		_last_target_pos = target.position


func enter() -> void:
	movement_component.stop()


func exit() -> void:
	pass


func physics_process(_delta: float) -> void:
	if target and target.position != _last_target_pos:
		state_exiting.emit(state_on_target_moved)
		_last_target_pos = target.position
