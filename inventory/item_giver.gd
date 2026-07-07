extends Node
class_name ItemGiver

@export var item: ItemResource


func _ready() -> void:
	Inventory.current.add_item(item)
