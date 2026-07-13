extends PlayerState

@export var move_state: PlayerState


func state_physics_process(delta: float) -> void:
	player.process_gravity(delta)
	player.process_movement(delta)
	process_jump(delta)

	if not player.velocity.is_zero_approx():
		state_machine.change_state(move_state)
