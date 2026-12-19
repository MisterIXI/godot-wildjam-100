class_name Ball
extends RigidBody2D
var ball_strength_mult: float = 1.0
var has_hit_building: bool = false
#Nathis addition
@export var ball_damage: float = 0.3

func calc_ball_strength() -> float:
	var result: float = linear_velocity.length() * ball_strength_mult
	print("Ball strength: %.4f" % [result])
	return result

func toggle_collision_state() -> void:
	# Enable collision layer
	set_deferred("collision_layer", 2)
	set_deferred("collision_mask", 11)
	# Disable contact monitor for performance reasons
	set_deferred("contact_monitor", false)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("building"):
		has_hit_building = true
		toggle_collision_state()
		(body as Building).ball_hit(calc_ball_strength(), global_position + Vector2.RIGHT * 25)
		#Nathis addition
		GameManager.damage_building(ball_damage)
