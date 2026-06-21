extends Area3D

@export var from: Path3D
@export var to: Path3D


func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D):
    if not from:
        push_error('No "from" path specified')
        return
    elif not to:
        push_error('No "to" path specified')
        return

    if not body is Player: return

    
    