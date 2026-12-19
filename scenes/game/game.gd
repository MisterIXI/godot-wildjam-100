class_name Game
extends Node2D

@export var ball_scene: PackedScene
@export var ball_spawn_point: Marker2D

func spawn_ball() -> void:
	var ball: Ball = ball_scene.instantiate()
	add_child(ball)
	ball.global_position = ball_spawn_point.global_position + Vector2.RIGHT * randf() * 300.
	ball.linear_velocity.x = randf() * 300 + 100
	ball.toggle_collision_state()
