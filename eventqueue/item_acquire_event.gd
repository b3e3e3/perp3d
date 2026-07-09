extends EventRover
class_name ItemAcquireEvent


static func create(item: ItemResource) -> ItemAcquireEvent:
	var event: Node = preload("res://eventqueue/item_acquire_event.tscn").instantiate()
	event.get_node(^"ItemGiver").item = item
	return event


func _on_item_given(item: ItemResource) -> void:
	var toast := Dialog.create_toast("%s acquired!" % [item.name])
	$CanvasLayer.add_child(toast)
