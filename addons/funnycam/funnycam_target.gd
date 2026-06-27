@tool
extends Node3D
class_name FunnyCamTarget


@export var follow_target: Node3D
var _follow_offset: Vector3 = Vector3.ZERO
@export var follow_offset: Vector3:
	get:
		return _follow_offset
	set(val):
		_follow_offset = val
@export var follow_distance: float = 7.0

@export var look_at_target: Node3D
var _look_at_offset: Vector3 = Vector3.ZERO
@export var look_at_offset: Vector3:
	get:
		return _look_at_offset
	set(val):
		_look_at_offset = val


@export var force_priority: bool = false
@export var priority: int:
	get:
		return _priority
	set(val):
		_priority = val
		get_tree().call_group(&"FunnyCam", &"priority_changed", self)

var _priority: int


func _enter_tree() -> void:
	add_to_group(&"FunnyCam", true)

func _exit_tree() -> void:
	remove_from_group(&"FunnyCam")
