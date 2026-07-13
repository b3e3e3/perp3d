extends PlayerState


func state_physics_process(delta: float) -> void:
	player.process_gravity(delta)
	player.process_movement(delta)

	process_glomp(delta)

	if player.body.is_on_floor():
		state_machine.change_state(idle_state)
