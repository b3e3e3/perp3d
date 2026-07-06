extends Node3D

@export var player: Player


func _ready() -> void:
    await get_tree().create_timer(2.0).timeout
    var event: Node = preload("res://eventqueue/test_event.tscn").instantiate()
    add_child(event)