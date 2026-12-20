extends VBoxContainer

@export var master_vol: HSlider
@export var sfx_vol: HSlider
@export var music_vol: HSlider
@onready var master_label: Label = master_vol.get_node("../Label")
@onready var sfx_label: Label = sfx_vol.get_node("../Label")
@onready var music_label: Label = music_vol.get_node("../Label")
@onready var pock_player: AudioStreamPlayer = $"PockPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	master_vol.value_changed.connect(_on_vol_slider_change.bind("Master"))
	sfx_vol.value_changed.connect(_on_vol_slider_change.bind("SFX"))
	music_vol.value_changed.connect(_on_vol_slider_change.bind("Music"))
	master_vol.value = 0.5
	sfx_vol.value = 1.
	music_vol.value = 1.


func _on_vol_slider_change(new_value, bus_label) -> void:
	var bus_index: int = AudioServer.get_bus_index(bus_label)
	AudioServer.set_bus_volume_linear(bus_index, new_value)
	pock_player.play()
	if bus_label == "Master":
		master_label.text = str(int(new_value * 100)) + "%"
	elif bus_label == "SFX":
		sfx_label.text = str(int(new_value * 100)) + "%"
	elif bus_label == "Music":
		music_label.text = str(int(new_value * 100)) + "%"

func _on_check_button_toggled(toggled_on: bool) -> void:
	if GlobalSettings.fullscreen == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		print("Set Fullsceen")
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		print("Set Windowed")
	GlobalSettings.fullscreen = not GlobalSettings.fullscreen
