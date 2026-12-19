class_name Ball
extends RigidBody2D
var ball_strength_mult: float = 1.0
var has_hit_building: bool = false
#Nathis addition
@export var ball_damage: int = 1

func calc_ball_strength() -> float:
	var result: float = linear_velocity.length() * ball_strength_mult
	print("Ball strength: %.4f" % [result])
	return result

func _on_body_entered(body: Node) -> void:
	print("what")
	if body.is_in_group("building"):
		has_hit_building = true
		# Enable collision layer
		set_deferred("collision_layer", 2)
		set_deferred("collision_mask", 3)
		# Disable contact monitor for performance reasons
		set_deferred("contact_monitor", false)
		(body as Building).ball_hit(calc_ball_strength(), global_position + Vector2.RIGHT * 25)
		#Nathis addition
		GameManager. damage_building(ball_damage)
