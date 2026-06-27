extends Node

@onready var current_camera: FunnyCamTarget = %HorizontalCam


func _ready() -> void:
	current_camera.priority = 100

func _on_player_path_switched(_new_path: Path3D):
	current_camera.priority = 0
	current_camera = %HorizontalCam if current_camera == %VerticalCam else %VerticalCam
	current_camera.priority = 10
