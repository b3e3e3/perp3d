extends Node
class_name ItemGiver

signal item_given

@export var item: ItemResource
@export var notify: bool = true


func _init(item_to_give: ItemResource = null) -> void:
	if not item_to_give: return
	if item:
		LimboConsole.warn("Warning: ItemGiver %s already has item %s. Overwriting with %s in constructor" % [name, item.name, item_to_give.name])
	item = item_to_give

# func _enter_tree() -> void:
# 	add_to_group(&"Toast")

func give_item() -> void:
	Inventory.current.add_item(item)
	item_given.emit()
	if notify:
		var dialog := ToastResource.new()
		dialog.message = "%s acquired!!" % [item.name]
		Dialog.create_toast(dialog)
	# 	add_child(Dialog.create_toast("%s acquired!!" % [item.name]))
