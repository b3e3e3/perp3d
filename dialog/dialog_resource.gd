extends Resource
class_name DialogResource

signal message_changed(new_message: String)

var _message := "Shit acquired!"
@export var message: String:
	get:
		return _message
	set(val):
		_message = val
		message_changed.emit(val)