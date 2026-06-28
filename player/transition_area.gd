# TODO:
# - player should be able to switch tracks with WASD too perhaps?

extends Area3D
class_name TransitionArea

enum Axis {
	HOR,
	VER,
}

signal path_switched(new_path: Path3D)
signal areas_changed(areas: Array)

# @onready var player: Player = owner
@export var current_path: Path3D

var current_axis := Axis.HOR
var areas: Array = []


func _ready() -> void:
	if current_path == null:
		var path := owner.get_parent()
		if path is Path3D:
			current_path = path

	area_entered.connect(_on_transition_area_entered)
	area_exited.connect(_on_transition_area_exited)

func _unhandled_input(event: InputEvent) -> void:
	for area in areas:
		for p in [&"path1", &"path2"]:
			var path: Path3D = area.get_node(area.get_meta(p))
			if path == current_path:
				continue

			var dir: StringName = area.get_meta(p + &"_dir")
			# var key := &"trans_primary" if dir == &"left" else &"trans_secondary"

			var dir_to_key := {}

			match current_axis:
				Axis.HOR:
					dir_to_key = {
						&"left": &"move_down",
						&"right": &"move_up",
					}
				Axis.VER:
					dir_to_key = {
						&"right": &"move_down",
						&"left": &"move_up",
					}

			print(current_axis)
			# if event.is_action_pressed(key) and path != current_path:
			# 	switch_paths(path)
			# 	break
			if event.is_action_pressed(dir_to_key[dir]):
				switch_paths(path)
				break

func _on_transition_area_entered(area: Area3D) -> void:
	# print("Area is valid? %s." % [is_valid_transition_area(area)])
	if not is_valid_transition_area(area): return
	# print("Adding...")
	areas.append(area)
	areas_changed.emit(areas)


func is_valid_transition_area(area: Area3D):
	return area.has_meta(&"path1") and area.has_meta(&"path2")

func switch_paths(new_path: Path3D) -> void:
	current_path = new_path
	current_axis = Axis.HOR if current_axis == Axis.VER else Axis.VER
	path_switched.emit(new_path)

func get_transition_areas() -> Array:
	return %TransitionDetectorArea.get_overlapping_areas()


func _on_transition_area_exited(area: Area3D) -> void:
	# print("Area in areas? %s." % [area in areas])
	if not area in areas: return
	# print("Erasing...")
	areas.erase(area)
	areas_changed.emit(areas)
