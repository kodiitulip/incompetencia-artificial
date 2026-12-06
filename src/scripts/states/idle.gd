class_name IdleState
extends State

@export var timer_cooldown: float = 5.0
@export var state_on_cooldown: State
@export var state_on_target_found: State
@export var movement_component: MovementComponent

var _timer: Timer

func _ready() -> void:
	_timer = Timer.new()
	_timer.wait_time = timer_cooldown
	_timer.timeout.connect(_on_timer_timeout)
	add_child(_timer)


func enter() -> void:
	_timer.start()
	movement_component.stop()


func exit() -> void:
	_timer.stop()


func physics_process(_delta: float) -> void:
	if 'target' not in owner: return
	var target: Node2D = owner.get('target') as Node2D
	if target and movement_component.is_in_range(target.position, 50.0):
		state_exiting.emit(state_on_target_found)


func _on_timer_timeout() -> void:
	state_exiting.emit(state_on_cooldown)
