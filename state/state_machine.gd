extends Node
class_name StateMachine

@export var current_state: State


func _enter_tree() -> void:
	for c in get_children():
		if not c is State:
			LimboConsole.error("Child %s of %s is not State." % [c.name, name])
			continue
		(c as State).state_machine = self

func _ready() -> void:
	if not current_state:
		current_state = get_child(0)
	current_state.state_enter()

func change_state(new_state: State) -> void:
	current_state.state_exit()
	current_state.exited.emit()

	current_state = new_state
	
	current_state.state_enter()
	current_state.entered.emit()

func _process(delta: float) -> void:
	if current_state:
		current_state.state_process(delta)
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.state_physics_process(delta)
