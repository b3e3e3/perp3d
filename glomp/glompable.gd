@tool
extends Area3D
class_name GlompableArea

@export var glomp_point_position: Vector3:
    get:
        return glomp_point.position
    set(val):
        glomp_point.position = val

var glomp_point := Node3D.new()
var remote_transform := RemoteTransform3D.new()


func _enter_tree() -> void:
    add_child(glomp_point)
    glomp_point.add_child(remote_transform)
    print("Added glomp point")

func get_glomped(player: Player) -> void:
    remote_transform.remote_path = player.body.get_path()

func unglomp() -> void:
    remote_transform.remote_path = ^""