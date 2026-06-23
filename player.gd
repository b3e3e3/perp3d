extends PathFollow3D

@export var body: CharacterBody3D

@export_category("Physics")
@export var jump_force: float = 5.0
@export var ground_physics: PlayerPhysics
@export var air_physics: PlayerPhysics


@export_category("Collision")
@export_flags_3d_physics var collision_mask: int

@onready var cast: ShapeCast3D = %CollisionCast
@onready var current_camera: PhantomCamera3D = %HorizontalCam
@onready var current_path: Path3D = %Path1 # DEBUG
@onready var current_physics: PlayerPhysics = ground_physics


# @onready var _offset: Vector3 = body.global_position - global_position

var collision_margin: float = 0.15
var velocity: Vector3


func _ready() -> void:
	cast.collision_mask = collision_mask

func _physics_process(delta: float) -> void:
	if body.is_on_floor():
		current_physics = ground_physics
	else:
		current_physics = air_physics

	process_gravity(delta)
	process_jump(delta)
	process_movement(delta)

	process_transitions()

func process_transitions() -> void:
	var areas := get_transition_areas()

	process_transition_areas(areas)
	process_transition_arrows(areas)

func process_transition_areas(areas: Array) -> void:
	if areas.is_empty():
		return

	var area: Area3D = areas[0]
	if not is_valid_transition_area(area):
		return

	for p in [&"path1", &"path2"]:
		var path: Path3D = area.get_node(area.get_meta(p))

		var dir: StringName = area.get_meta(p + &"_dir")
		var key := &"trans_primary" if dir == &"left" else &"trans_secondary"

		if Input.is_action_just_pressed(key) and path != current_path:
			switch_paths(path)
			break

func process_transition_arrows(areas: Array) -> void:
	if areas.is_empty():
		%Arrows.visible = false
		return
	%Arrows.visible = true

	var area: Area3D = areas[0]
	if not is_valid_transition_area(area):
		return
	
	var arrows := {&"path1": %ArrowHor, &"path2": %ArrowVer}
	
	for k in arrows:
		var dir = area.get_meta(k+&"_dir")
		var arrow: Node3D = arrows[k]
		
		var is_current_path := area.get_node(area.get_meta(k)) == current_path
		# arrow.visible = not is_current_path
		# if is_current_path:
		# 	continue

		var label: Label3D = arrow.get_node(^"Label")
		label.visible = not is_current_path
		label.text = "E" if dir == "right" else "Q"
		label.modulate = Color.HOT_PINK if dir == "right" else Color.SEA_GREEN
		
		var mesh: MeshInstance3D = arrow.get_node(^"Mesh")
		mesh.material_override.albedo_color = label.modulate
		mesh.material_override.albedo_color.a = 0.3 if is_current_path else 1.0

		if area.has_meta(k+&"_dir"):
			arrow.scale.z = 1 if dir == "right" else -1

func is_valid_transition_area(area: Area3D):
	return area.has_meta(&"path1") and area.has_meta(&"path2")

func process_jump(_delta: float) -> void:
	if Input.is_action_just_pressed(&"jump"):
		jump()

func process_movement(delta: float)	-> void:
	var input := Input.get_axis(&"move_left", &"move_right")

	try_move(input * current_physics.speed, delta)
	body.move_and_slide()

func jump() -> void:
	if not body.is_on_floor(): return
	body.velocity.y = jump_force

func try_move(move: float, delta: float):
	var dir = sign(move if velocity.x == 0.0 else velocity.x)
	# print("move %s, vel %s, dir %s" % [move, velocity.x, dir])

	if velocity.x == 0.0 and move == 0.0:
		return

	var decelerating: bool = move == 0.0# or (velocity.x != 0.0 and sign(move) != sign(velocity.x))
	var move_delta := delta * (current_physics.decel if decelerating else current_physics.accel)
	
	if move_delta < 0:
		velocity.x = move
	else:
		velocity.x = move_toward(velocity.x, move, move_delta)
	
	cast.target_position = collision_margin * dir * Vector3.RIGHT
	if cast.is_colliding():
		velocity.x = 0.0
	
	progress += velocity.x * delta

func switch_paths(new_path: Path3D) -> void:
	var new_progress := new_path.curve.get_closest_offset(global_position)

	reparent(new_path)
	body.position = Vector3.ZERO

	current_camera.priority = 0
	current_camera = %HorizontalCam if current_camera == %VerticalCam else %VerticalCam
	current_camera.priority = 10

	current_path = new_path
	progress = new_progress

func get_transition_areas() -> Array:
	return %TransitionDetectorArea.get_overlapping_areas()

func process_gravity(delta: float) -> void:
	if body.is_on_floor(): return
	body.velocity += body.get_gravity() * delta
