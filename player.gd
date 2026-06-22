extends PathFollow3D

@export var body: CharacterBody3D
@export var speed: float = 5.0
@export var jump_force: float = 5.0
@export var accel: float = 1.5
@export var decel: float = 1.5
@export_flags_3d_physics var collision_mask: int

@onready var current_path: Path3D = %Path1 # DEBUG
@onready var cast: ShapeCast3D = %CollisionCast

var collision_margin: float = 0.15
var velocity: Vector3


func _ready() -> void:
	cast.collision_mask = collision_mask

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	movement_process(delta)
	if not transition_area_process():
		jump_process(delta)
	
	body.move_and_slide()

func transition_area_process() -> bool:
	var areas: Array = %TransitionDetectorArea.get_overlapping_areas()
	if not areas.is_empty():
		var area: Area3D = areas[0]
		if not area.has_meta(&"path"):
			return false

		var path: Path3D = area.get_node(area.get_meta(&"path"))
		if Input.is_action_just_pressed(&"debug_switch"):
			switch_paths(path)

	return not areas.is_empty()

func jump_process(delta: float) -> void:
	if Input.is_action_just_pressed(&"jump"):
		jump()

func movement_process(delta: float)	-> void:
	var input := Input.get_axis(&"move_left", &"move_right")

	try_move(input * speed, delta)

func apply_gravity(delta: float) -> void:
	if body.is_on_floor(): return
	body.velocity += body.get_gravity() * delta

func jump() -> void:
	if not body.is_on_floor(): return
	body.velocity.y = jump_force

func try_move(move: float, delta: float):
	if velocity.x + move == 0.0: return

	var move_delta := delta * (decel if move == 0.0 else accel)
	if move_delta == 0.0:
		velocity.x = move
	else:
		velocity.x = move_toward(velocity.x, move, move_delta)
	
	cast.target_position = collision_margin * sign(velocity.x) * Vector3.FORWARD
	if cast.is_colliding():
		velocity.x = 0.0
	
	progress += velocity.x * delta

func switch_paths(new_path: Path3D) -> void:
	var new_progress := new_path.curve.get_closest_offset(global_position)

	reparent(new_path)

	current_path = new_path
	progress = new_progress
