extends Area3D

signal glomped(what: Node3D)

@onready var player := owner as Player
var glomped_area: GlompableArea


func _on_area_entered(area: Area3D) -> void:
	if glomped_area:
		return
	
	if area is GlompableArea:
		var glomp := area as GlompableArea
		glomped_area = glomp
		glomp.get_glomped(player)

		# TODO: decouple
		player.state = Player.State.GLOMP
		player.body.velocity = Vector3.ZERO
		player.velocity = Vector3.ZERO

		glomped.emit(glomp)


func _on_player_jumped() -> void:
	if not glomped_area:
		return
	print("Unglomped %s" % [glomped_area.name])
	glomped_area.unglomp()
	glomped_area = null
	# TODO: decouple
	player.state = Player.State.NORMAL
