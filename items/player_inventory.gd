extends Resource
class_name PlayerInventory

signal item_added(item: ItemResource)
signal item_removed(item: ItemResource)

@export var items: Array[ItemResource]

var owner: Player


func add_item(item: ItemResource, notify: bool = true) -> void:
	LimboConsole.print_line("Adding %s to inventory" % [item.name])
	items.append(item)
	
	if notify:
		item_added.emit(item)

func remove_item(item: ItemResource, notify: bool = true) -> void:
	LimboConsole.print_line("Removing %s from inventory" % [item.name])
	items.erase(item)

	if notify:
		item_removed.emit(item)
