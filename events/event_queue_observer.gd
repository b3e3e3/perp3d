extends Node
class_name EventQueueObserver


func _enter_tree() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
    owner.process_mode = Node.PROCESS_MODE_DISABLED if EventQueue.has_events() else Node.PROCESS_MODE_INHERIT
        