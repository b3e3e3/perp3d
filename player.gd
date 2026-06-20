extends PathFollow3D

@export var speed: float = 0.05
@export var min_switch_distance: float = 0.2

@onready var current_track: Path3D = %Path1
@onready var other_track: Path3D = %Path2

var mat: Material

func _ready():
	mat = $MeshInstance3D.material_override
	$MeshInstance3D.material_override = null

func _process(_delta: float) -> void:
	var move := Input.get_axis(&"move_left", &"move_right")
	progress += speed * move
	
	if is_in_switch_range(other_track):
		$MeshInstance3D.material_override = mat
	else: $MeshInstance3D.material_override = null

	if Input.is_action_just_pressed("debug_switch"):
		switch_track(other_track)

func is_in_switch_range(new_track: Path3D):
	var pos1 := global_position * Vector3(1, 0, 1)
	var pos2 := new_track.curve.get_closest_point(pos1) * Vector3(1, 0, 1)
	
	return abs(pos1.distance_to(pos2)) < min_switch_distance

func switch_track(new_track: Path3D):   
	var new_progress := new_track.curve.get_closest_offset(global_position)
	if not is_in_switch_range(new_track): return

	reparent(new_track)
	
	other_track = current_track
	current_track = new_track
	progress = new_progress
