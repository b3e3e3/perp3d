extends Node3D

@export var player: Player


func _ready() -> void:
    await get_tree().create_timer(2.0).timeout

    var item = preload("res://items/cool_item.tres")

    add_child(ItemAcquireEvent.create(item))