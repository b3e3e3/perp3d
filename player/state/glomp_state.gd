extends PlayerState

@export var glomp_area: GlompArea


func state_enter() -> void:
	player.body.velocity = Vector3.ZERO
	player.velocity = Vector3.ZERO

func state_physics_process(delta: float) -> void:
	process_jump(delta, false)

func state_exit() -> void:
	glomp_area.unglomp()

# TODO
func process_jump(_delta: float, must_be_on_floor: bool = true) -> void:
	if not must_be_on_floor or player.body.is_on_floor():
		if Input.is_action_just_pressed(&"jump"):
			state_machine.change_state(jump_state)