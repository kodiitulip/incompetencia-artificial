@abstract
class_name State
extends Node

@warning_ignore("unused_signal")
signal state_exiting(next_state: State)

var actor: CharacterBody2D

@abstract func enter() -> void;

@abstract func exit() -> void;

@abstract func physics_process(delta: float) -> void;
