extends Node
@export var building_hit_points: float = 100.


# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func damage_building(ball_damage):
	building_hit_points = building_hit_points - ball_damage
