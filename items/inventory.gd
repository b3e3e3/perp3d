extends Node

var current: PlayerInventory = preload("res://items/main_inventory.tres")


# func _enter_tree() -> void:
#     current.item_added.connect(_on_item_added)

# func _exit_tree() -> void:
#     current.item_added.disconnect(_on_item_added)

# func _on_item_added(item: ItemResource) -> void:
#     var toast = Toast.create_toast("%s acquired!!" % [item.name])
#     add_child(toast)