class_name PatrolState
extends State

@export var speed: float = 50.0
@export var state_on_arive_at_point: State
@export var state_on_target_found: State
@export var movement_component: MovementComponent

var _last_patrol_target: Marker2D
var _next_point: Vector2
var _path: PackedVector2Array


func enter() -> void:
	var patrol_points: Array[Marker2D] = (owner as GuardCharacter).patrol_points
	var next_target_idx = (patrol_points.find(_last_patrol_target) + 1) % patrol_points.size()
	_last_patrol_target = patrol_points.get(next_target_idx)
	_path = movement_component.find_path_from_actor(_last_patrol_target.position)
	if _path.size() >= 2:
		_next_point = _path.get(1)
	else:
		state_exiting.emit(state_on_arive_at_point)


func exit() -> void:
	_clear_path()


func physics_process(_delta: float) -> void:
	var target := owner.get('target') as Node2D
	if target and movement_component.is_in_range(target.position, 50.0):
		state_exiting.emit(state_on_target_found)
		return
	var arrived = movement_component.move_to(_next_point)
	if not arrived: return
	_path.remove_at(0)
	if _path.is_empty():
		state_exiting.emit(state_on_arive_at_point)
		return
	_next_point = _path.get(0)


func _clear_path():
	if not _path.is_empty():
		_path.clear()
