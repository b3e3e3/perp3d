@tool
extends Node
class_name FunnyCamHost

@onready var camera: Camera3D = get_parent()

var current_target: FunnyCamTarget = null


func _enter_tree() -> void:
	add_to_group(&"FunnyCam", true)

func _exit_tree() -> void:
	remove_from_group(&"FunnyCam")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if current_target == null:
		return
	
	camera_look_at_target(delta)
	camera_follow_target(delta)
	

func camera_look_at_target(delta: float):
	var target_position := current_target.look_at_target.global_position + current_target.look_at_offset
	# camera.look_at(target_position)

	var direction: Vector3 = camera.global_position.direction_to(target_position)
	var target: Basis = Basis.looking_at(direction)

	camera.basis = camera.basis.slerp(target, delta * 15)

func camera_follow_target(delta: float):
	var dir := camera.global_position.direction_to(current_target.follow_target.global_position)
	var target_position: Vector3 = (current_target.follow_target.global_position + current_target.follow_offset ) - (dir * current_target.follow_distance)
	# camera.global_position = current_target.global_position
	# var target_position := current_target.follow_target.global_position + (current_target.follow_offset).normalized() * current_target.follow_distance
	camera.global_position = camera.global_position.lerp(target_position, delta * 5)

func priority_changed(target: FunnyCamTarget):
	print("Priority has changed!")
	var cameras := get_tree().get_nodes_in_group(&"FunnyCam")
	
	cameras.erase(self)
	cameras.sort_custom(func(a, b):
		for c in [a, b]:
			if not c is FunnyCamTarget:
				push_error("%s is not a FunnyCamTarget" % [c])
		
		return a.priority > b.priority
	)
	print("Highest priority: %s (%s)" % [cameras[0].priority, cameras[0].name])

	current_target = cameras[0]

	# var tween := get_tree().create_tween()
	# tween.set_ease(Tween.EaseType.EASE_IN_OUT)
	# tween.set_trans(Tween.TransitionType.TRANS_SINE)
	# tween.tween_property(camera, ^"global_position", current_target.global_position, 0.7)
		
