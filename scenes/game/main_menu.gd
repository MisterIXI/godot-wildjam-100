extends Control
@export_file("*.tscn") var game: String
@onready var credits_box: MarginContainer = $"Credits Box"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(game)


func _on_credits_button_pressed() -> void:
	credits_box.visible = true


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_back_credits_button_pressed() -> void:
	credits_box.visible = false
