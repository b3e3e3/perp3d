extends State
class_name PlayerState

@onready var player: Player = owner as Player

@export var idle_state: PlayerState
@export var jump_state: PlayerState
@export var glomp_state: PlayerState

var is_glomping: bool:
	get:
		return glomp_state.glomp_area.glomped_area != null


# func _enter_tree() -> void:
# 	glomp_state.glomp_area.glomped.connect(_on_glomp_area_glomped)

# func _exit_tree() -> void:
# 	glomp_state.glomp_area.glomped.disconnect(_on_glomp_area_glomped)

# func _on_glomp_area_glomped(what: GlompableArea) -> void:
# 	glomp_state.glomp_area.glomped_area.get_glomped(player)

func process_jump(_delta: float, must_be_on_floor: bool = true) -> void:
	if not must_be_on_floor or player.body.is_on_floor():
		if Input.is_action_just_pressed(&"jump"):
			state_machine.change_state(jump_state)

func process_glomp(_delta: float) -> void:
# func _physics_process(_delta: float) -> void:
	if is_glomping and state_machine.current_state != glomp_state:
		state_machine.change_state(glomp_state)
