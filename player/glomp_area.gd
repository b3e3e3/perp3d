extends Area3D
class_name GlompArea

signal glomped(what: GlompableArea)
signal unglomped

@onready var player := owner as Player
var glomped_area: GlompableArea


func _on_area_entered(area: Area3D) -> void:
	if glomped_area:
		return
	
	if area is GlompableArea:
		glomped_area = area
		(area as GlompableArea).get_glomped(player)
		glomped.emit(area)

func unglomp() -> void:
	if not glomped_area:
		return
	print("Unglomped %s" % [glomped_area.name])
	glomped_area.unglomp()
	glomped_area = null
	unglomped.emit()

func _on_player_jumped() -> void:
	unglomp()
	# TODO: decouple
