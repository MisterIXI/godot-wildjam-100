extends VBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




func _on_check_button_toggled(toggled_on: bool) -> void:
	if GlobalSettings.fullscreen == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		print("Set Fullsceen")
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		print("Set Windowed")
	GlobalSettings.fullscreen = not GlobalSettings.fullscreen
