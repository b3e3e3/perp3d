extends Node
class_name EventRover

signal event_started
signal event_finished

var state := EventQueue.State.PROCESSING


func _enter_tree() -> void:
    EventQueue.add_event(self)
    event_finished.connect(_on_event_finished)
    event_started.emit()

    LimboConsole.print_line("Event %s started" % [name])

func _exit_tree() -> void:
    EventQueue.remove_event(self)
    event_finished.disconnect(_on_event_finished)

func finish_event() -> void:
    state = EventQueue.State.IDLE
    event_finished.emit()

    LimboConsole.print_line("Event %s finished" % [name])

func _on_event_finished() -> void:
    queue_free()