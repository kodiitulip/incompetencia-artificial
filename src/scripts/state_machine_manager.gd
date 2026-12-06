class_name StateMachineManager
extends Node

signal state_changed(state: State)

@export var initial_state: State

var states: Array[State] = []
var _current_state: State
var _active: bool = true

func _ready() -> void:
	child_entered_tree.connect(_on_child_entered)
	child_exiting_tree.connect(_on_child_exiting)
	
	set_physics_process(_active)
	
	for child in get_children():
		if child is not State: continue
		states.append(child as State)
	for state in states:
		state.state_exiting.connect(_on_state_exiting)
	if not initial_state or not states.has(initial_state):
		initial_state = states.get(0) as State

func _physics_process(delta: float) -> void:
	_current_state.physics_process(delta)


func enter_state(state: State) -> void:
	if not state or _current_state == state or not states.has(state): return
	if _current_state:
		_current_state.exit()
	
	_current_state = state
	_current_state.enter()
	
	state_changed.emit(_current_state)


func disable() -> void:
	_active = false
	set_physics_process(_active)


func enable() -> void:
	_active = true
	set_physics_process(_active)


func is_enabled() -> bool:
	return _active


func _on_child_entered(node: Node) -> void:
	if node is not State: return
	(node as State).state_exiting.connect(_on_state_exiting)
	states.append(node as State)


func _on_child_exiting(node: Node) -> void:
	if node is not State: return
	(node as State).state_exiting.disconnect(_on_state_exiting)
	states.remove_at(states.find(node))


func _on_state_exiting(new_state: State) -> void:
	enter_state(new_state)
