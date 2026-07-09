extends Node
class_name ItemGiver

signal item_given(item: ItemResource)

@export var item: ItemResource


func _init(item_to_give: ItemResource = null) -> void:
	if not item_to_give: return
	if item:
		LimboConsole.warn("Warning: ItemGiver %s already has item %s. Overwriting with %s in constructor" % [name, item.name, item_to_give.name])
	item = item_to_give

func _ready() -> void:
	Inventory.current.add_item(item)
	item_given.emit(item)
