extends PlayerState

@export var fall_state: PlayerState


func state_physics_process(_delta: float) -> void:
    player.jump()
    state_machine.change_state(fall_state)