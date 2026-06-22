extends PathFollow3D

@export var body: CharacterBody3D
@export var speed: float = 5.0
@export var jump_force: float = 5.0
@export var accel: float = 1.5
@export var decel: float = 1.5
@export_flags_3d_physics var collision_mask: int

@onready var col_cast: ShapeCast3D = %CollisionCast

var collision_margin: float = 0.15
var velocity: Vector3


func _ready() -> void:
	col_cast.collision_mask = collision_mask

func _physics_process(delta: float) -> void:
	var input := Input.get_axis(&"move_left", &"move_right")

	apply_gravity(delta)

	try_move(input * speed, delta)
	if Input.is_action_just_pressed(&"jump"):
		jump()

	body.move_and_slide()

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
	
	col_cast.target_position = collision_margin * sign(velocity.x) * Vector3.FORWARD
	print(col_cast.target_position)
	if col_cast.is_colliding():
		print(col_cast.get_collider(0).name)
		velocity.x = 0.0
	
	progress += velocity.x * delta
