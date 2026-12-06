extends CharacterBody2D

@export var target: Node2D
@export var movement_component: MovementComponent
@export var state_machine_manager: StateMachineManager

func _ready() -> void:
	state_machine_manager.enter_state(state_machine_manager.initial_state)


func _physics_process(_delta: float) -> void:
	move_and_slide()
