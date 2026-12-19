extends CanvasLayer
@onready var building_hp_bar: ProgressBar = $ProgressBar
var hp_difference

func _ready() -> void:
	#Building hp bar setup
	building_hp_bar.max_value = GameManager.building_hit_points
	building_hp_bar.value = GameManager.building_hit_points

func _process(delta: float) -> void:
	if building_hp_bar.value > GameManager.building_hit_points:
		hp_difference =  building_hp_bar.value - GameManager.building_hit_points
		building_hp_bar.value -= hp_difference *0.1
	else:
		pass
		
