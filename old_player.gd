extends PathFollow3D
class_name Player


# @export var speed: float = 0.05

# @onready var current_path: Path3D = %Path1 # DEBUG

# var mat: Material # DEBUG


# func _ready():
# 	mat = %DebugPlayerMesh.material_override
# 	%DebugPlayerMesh.material_override = null

# func _process(_delta: float) -> void:
# 	_process_movement()	
# 	_process_transition_areas()

# func _process_movement() -> void:
# 	var move := Input.get_axis(&"move_left", &"move_right")
# 	progress += speed * move # TODO: body movement and not frame-dependent shit move like this

# func _process_transition_areas() -> void:
# 	# find path transitions by checking for overlapping areas (collision mask filters out the right areas)
# 	var trans_areas: Array = %TransitionDetectorArea.get_overlapping_areas()
	
# 	# DEBUG: update visuals
# 	%DebugPlayerMesh.material_override = null if trans_areas.is_empty() else mat

# 	if trans_areas.is_empty(): return
	
# 	var area: Area3D = trans_areas[0]
# 	if not _is_valid_transition_area(area): return
	
# 	# get path metadata from transition area
# 	var path: Path3D = area.get_node(area.get_meta(&"path"))
	
# 	# DEBUG: switch track when key pressed
# 	if Input.is_action_just_pressed(&"debug_switch"):
# 		switch_track(path)

# func _is_valid_transition_area(area: Area3D):
# 	return area.has_meta(&"path")

# func switch_track(new_path: Path3D):
# 	var new_progress := new_path.curve.get_closest_offset(global_position)

# 	reparent(new_path)

# 	current_path = new_path
# 	progress = new_progress
