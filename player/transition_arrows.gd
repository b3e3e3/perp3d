extends Node3D


func _on_player_areas_changed(areas: Array, trans_area: TransitionArea) -> void:
	if areas.is_empty():
		visible = false
		return
	visible = true

	var area: Area3D = areas[0]
	
	update_arrows(area, trans_area.current_path)

func update_arrows(area: Area3D, new_path: Path3D):
	var arrows := {&"path1": $ArrowHor, &"path2": $ArrowVer}

	for k in arrows:
		var dir = area.get_meta(k+&"_dir")
		var arrow: Node3D = arrows[k]
		
		var is_current_path := area.get_node(area.get_meta(k)) == new_path
		arrow.visible = not is_current_path
		if is_current_path:
			continue

		var label: Label3D = arrow.get_node(^"Label")
		label.visible = not is_current_path
		label.text = "E" if dir == "right" else "Q"
		label.modulate = Color.HOT_PINK if dir == "right" else Color.SEA_GREEN
		
		var mesh: MeshInstance3D = arrow.get_node(^"Mesh")
		mesh.material_override.albedo_color = label.modulate
		mesh.material_override.albedo_color.a = 0.3 if is_current_path else 1.0

		if area.has_meta(k+&"_dir"):
			arrow.scale.z = 1 if dir == "right" else -1
