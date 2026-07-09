extends Control
class_name ToastDialog


var _message := "Shit acquired!"
@export var message: String:
    get:
        return _message
    set(val):
        _message = val
        update_message()


func _ready() -> void:
    update_message()

func set_message(new_message: String) -> void:
    message = new_message

func update_message() -> void:
    %Label.text = message