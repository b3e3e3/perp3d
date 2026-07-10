extends Node


func create_item_acquire_event(item: ItemResource) -> EventRover:
    var event: Node = preload("res://events/item_acquire_event.tscn").instantiate()
    event.get_node(^"ItemGiver").item = item

    return event