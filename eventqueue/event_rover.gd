extends Node
class_name EventRover

signal event_finished


var state := EventQueue.State.PROCESSING


func _enter_tree() -> void:
    EventQueue.events.append(self)
    event_finished.connect(_on_event_finished)
    LimboConsole.print_line("Event %s started" % [name])

func _exit_tree() -> void:
    EventQueue.events.erase(self)
    event_finished.disconnect(_on_event_finished)

func finish_event() -> void:
    state = EventQueue.State.IDLE
    LimboConsole.print_line("Event %s finished" % [name])
    event_finished.emit()

func _on_event_finished() -> void:
    queue_free()