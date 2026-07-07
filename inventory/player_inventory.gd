extends Resource
class_name PlayerInventory

@export var items: Array[ItemResource]

var owner: Player


func add_item(new_item: ItemResource) -> void:
    LimboConsole.print_line("Adding %s to inventory" % [new_item.name])
    items.append(new_item)

func remove_item(item: ItemResource) -> void:
    LimboConsole.print_line("Removing %s from inventory" % [item.name])
    items.erase(item)