extends Control

@export_file("*.tscn") var menu: String



func _on_button_pressed() -> void:
	get_tree().change_scene_to_file(menu)
