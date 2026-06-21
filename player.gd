extends PathFollow3D
class_name Player


@export var speed: float = 0.05

@onready var current_path: Path3D = %Path1 # DEBUG

var mat: Material


func _is_valid_transition_area(area: Area3D):
	return area.has_meta(&"path1") and area.has_meta(&"path2")

func _ready():
	mat = $MeshInstance3D.material_override
	$MeshInstance3D.material_override = null

func _process(_delta: float) -> void:
	var move := Input.get_axis(&"move_left", &"move_right")
	progress += speed * move # TODO: body movement and not frame-dependent shit move like this
	
	# find path transitions by checking for overlapping areas (collision mask filters out the right areas)
	var trans_areas: Array = %TransitionDetectorArea.get_overlapping_areas()

	for area in trans_areas:
		# get path metadata from transition area
		if not _is_valid_transition_area(area): continue
		
		var path1: Path3D = area.get_node(area.get_meta(&"path1"))
		var path2: Path3D = area.get_node(area.get_meta(&"path2"))
		
		# DEBUG: switch track when key pressed
		if Input.is_action_just_pressed(&"debug_switch"):
			switch_track(path1 if current_path == path2 else path2)

	# DEBUG: update visuals
	$MeshInstance3D.material_override = null if trans_areas.is_empty() else mat

func switch_track(new_path: Path3D):
	var new_progress := new_path.curve.get_closest_offset(global_position)

	reparent(new_path)

	current_path = new_path
	progress = new_progress
