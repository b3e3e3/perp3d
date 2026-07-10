extends Node

static var toast_scene := preload("res://dialog/toast.tscn")

@onready var canvas: CanvasLayer = CanvasLayer.new()

func _ready() -> void:
	add_child(canvas)

# TODO: this init pattern fucking sucks... update... maybe???
func create_toast(dialog: ToastResource) -> ToastDialog:
	var toast = toast_scene.instantiate().with_resource(dialog)
	add(toast)
	return toast

func add(dialog: Node):
	canvas.add_child(dialog)

func remove(dialog: Node):
	canvas.remove_child(dialog)