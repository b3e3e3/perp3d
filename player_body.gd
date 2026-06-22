extends CharacterBody3D

@export var speed := 5.0

@onready var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var current_path: Path3D = %Path1 # DEBUG


func _physics_process(delta: float) -> void:
	_process_movement(delta)

func _process_movement(delta: float) -> void:
	var move := Input.get_axis(&"move_left", &"move_right")

	velocity = _get_velocity_along_path(move * speed * delta)

	move_and_slide()

func _get_velocity_along_path(move: float):
	var offset := current_path.curve.get_closest_offset(global_position)
	var tangent := current_path.curve.sample_baked_with_rotation(offset).basis.z

	return tangent * move
