class_name FollowTargetState
extends State

const MASS: float = 10.0
const ARRIVE_DISTANCE: float = 2.0

@export var speed: float = 50.0
@export var target_radius: float = 50.0
@export var state_on_arive_at_point: State
@export var movement_component: MovementComponent

var target: Node2D
var _path: PackedVector2Array
var _next_point: Vector2

func _ready() -> void:
	target = owner.get('target') as Node2D


func enter() -> void:
	if not target:
		state_exiting.emit(state_on_arive_at_point)
		return
	_path = movement_component.find_path_from_actor(target.position)
	if _path.size() >= 2:
		_next_point = _path.get(1)
	else:
		state_exiting.emit(state_on_arive_at_point)


func exit() -> void:
	_clear_path()


func physics_process(_delta: float) -> void:
	if not target or not movement_component.is_in_range(target.position, target_radius):
		state_exiting.emit(state_on_arive_at_point)
		return
	var arrived = movement_component.move_to(_next_point)
	if not arrived: return
	_path.remove_at(0)
	_path = movement_component.find_path_from_actor(target.position)
	if _path.size() < 2:
		state_exiting.emit(state_on_arive_at_point)
		return
	_next_point = _path.get(1)


func _clear_path():
	if not _path.is_empty():
		_path.clear()
