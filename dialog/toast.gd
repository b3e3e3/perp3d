extends Control
class_name ToastDialog

@export var dialog: ToastResource

func with_resource(resource: ToastResource) -> ToastDialog:
	dialog = resource
	return self

func _ready() -> void:
	update_message(dialog.message)
	dialog.message_changed.connect(_on_dialog_message_changed)

	await get_tree().create_timer(dialog.lifetime).timeout
	Dialog.remove(self)

func _on_dialog_message_changed(message: String) -> void:
	update_message(message)

func update_message(message: String) -> void:
	%Label.text = message