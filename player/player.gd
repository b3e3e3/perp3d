extends PathFollow3D
class_name Player

signal jumped

enum State {
	NORMAL,
	GLOMP,
}

@export var body: CharacterBody3D

@export_category("Physics")
@export var jump_force: float = 5.0
@export var ground_physics: PlayerPhysics
@export var air_physics: PlayerPhysics

@export_category("Collision")
@export_flags_3d_physics var collision_mask: int

@onready var cast: ShapeCast3D = %CollisionCast
@onready var current_physics: PlayerPhysics = ground_physics

var collision_margin: float = 0.15
var velocity: Vector3

var state := State.NORMAL


func _ready() -> void:
	cast.collision_mask = collision_mask

func _physics_process(delta: float) -> void:
	if body.is_on_floor():
		current_physics = ground_physics
	else:
		current_physics = air_physics

	match state:
		State.NORMAL:
			process_gravity(delta)
			if body.is_on_floor():
				process_jump(delta)
			process_movement(delta)
		State.GLOMP:
			process_jump(delta)
			if not velocity.is_zero_approx():
				state = State.NORMAL
	
	body.move_and_slide()

func _on_path_switched(new_path: Path3D):
	var new_progress := new_path.curve.get_closest_offset(global_position)
	# var pos := body.global_position
	reparent(new_path)
	body.position = Vector3.ZERO
	# TODO: FORCE MOVE
	# (func():
	# 	body.global_position.y = pos.y
	# ).call_deferred()
	progress = new_progress

func process_jump(_delta: float) -> void:
	if Input.is_action_just_pressed(&"jump"):
		jump()

func process_movement(delta: float)	-> void:
	var input := Input.get_axis(&"move_left", &"move_right")

	try_move(input * current_physics.speed, delta)

func jump(must_be_on_floor: bool = true) -> void:
	body.velocity.y = jump_force
	jumped.emit()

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

func process_gravity(delta: float) -> void:
	if body.is_on_floor(): return
	body.velocity += body.get_gravity() * delta
