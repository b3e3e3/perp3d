extends Node
class_name State

signal entered
signal exited

var state_machine: StateMachine


func state_enter() -> void:
    pass

func state_process(_delta: float) -> void:
    pass

func state_physics_process(_delta: float) -> void:
    pass

func state_exit() -> void:
    pass