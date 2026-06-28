extends Node3D

var counter := 0.0

@onready var mesh_base_pos: Vector3 = $MeshContainer.position


func _enter_tree() -> void:
	visible = false

func _physics_process(delta: float) -> void:
	# position.y = mesh_base_pos.y + sin(counter * 5) * 0.09
	$MeshContainer.rotation.z += delta * 3.2
	counter += delta

func _on_player_areas_changed(areas: Array, trans_area: TransitionArea) -> void:
	if areas.is_empty():
		visible = false
		return
	visible = true

	var area: Area3D = areas[0]
	
	update_arrows(area, trans_area.current_path)

func update_arrows(area: Area3D, new_path: Path3D):
	for k in [&"path1", &"path2"]:
		var dir = area.get_meta(k+&"_dir")
		
		var is_current_path := area.get_node(area.get_meta(k)) == new_path
		# visible = is_current_path
		
		if is_current_path:
			continue
		
		# rotation_degrees.y = -90.0 if dir == "right" else 0.0
		# if is_current_path else 0.0

		var new_color := Color.HOT_PINK if dir == "right" else Color.SEA_GREEN

		# var label: Label3D = $Label
		# label.visible = not is_current_path
		# label.text = "E" if dir == "right" else "Q"
		# label.modulate = new_color
		
		$MeshContainer/Mesh.material_override.albedo_color = new_color
		$MeshContainer/Mesh.material_override.albedo_color.a = 0.3 if is_current_path else 1.0

		if area.has_meta(k+&"_dir"):
			$MeshContainer.scale.z *= -1 if dir == "right" else 1


func _on_player_path_switched(new_path: Path3D, area: TransitionArea) -> void:
	var axis_to_scale := {
		TransitionArea.Axis.HOR: 1,
		TransitionArea.Axis.VER: -1,
	}
	
	$MeshContainer.scale.z = axis_to_scale[area.current_axis]
