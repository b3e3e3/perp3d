extends Node


func create_toast(message: String) -> ToastDialog:
	var toast: ToastDialog = preload("res://dialog/toast.tscn").instantiate()
	toast.set_message(message)
	return toast
