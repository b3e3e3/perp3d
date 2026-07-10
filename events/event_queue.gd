extends Node

enum State {
	IDLE,
	PROCESSING,
}

var events: Array[EventRover]


func _process(delta: float) -> void:
	process_events(delta)

func add_event(event: EventRover) -> void:
	events.append(event)

func remove_event(event: EventRover) -> void:
	events.erase(event)

func process_events(_delta: float) -> void:
	if not has_events(): return

	for e in events:
		if e.state == State.IDLE:
			events.erase(e)
			break

func has_events() -> bool:
	return not events.is_empty()
