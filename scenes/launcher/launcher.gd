class_name Launcher
extends Area2D
@export var canon_angle: Curve
@export var canon_spread: Curve
@export_range(1500., 2500.) var strength: float = 1500:
	set(v):
		strength = v
		queue_redraw()
		
@export var ball_scene: PackedScene
@onready var tube: Sprite2D = $"BallTube"
var loaded_balls: int = 0
var max_rotation_range: Vector2 = Vector2(-30,-15)
var rotating_downwards: bool = false
@export var rotation_speed: float = 7.0
@onready var parent = get_parent()
var ball_debug_cd: float = 0.3
var ball_cd: float = 1.2
var current_cd: float = ball_cd
@onready var fump_player: AudioStreamPlayer = $"../FumpPlayer"


func _physics_process(delta: float) -> void:
	# print("Going downwards: ", rotating_downwards, " | degrees: ", tube.rotation_degrees)
	# if rotating_downwards:
	# 	tube.rotation_degrees = move_toward(tube.rotation_degrees, max_rotation_range.y, rotation_speed * delta)
	# 	if tube.rotation_degrees >= max_rotation_range.y:
	# 		rotating_downwards = false
	# else:
	# 	tube.rotation_degrees = move_toward(tube.rotation_degrees, max_rotation_range.x, rotation_speed * delta)
	# 	if tube.rotation_degrees <= max_rotation_range.x + 0.001:
	# 		rotating_downwards = true
	ball_debug_cd -= delta
	if ball_debug_cd <= 0:
		ball_debug_cd = 0.8
	# 	loaded_balls += 1
	current_cd -= delta
	if loaded_balls > 0 and current_cd <= 0:
		loaded_balls -= 1
		current_cd = ball_cd
		shoot_ball()

func shoot_ball() -> void:
	var angle: float = canon_angle.sample_baked(strength)
	var spread: float = canon_spread.sample_baked(strength)
	tube.rotation_degrees = randf_range(angle - spread, angle + spread)
	var ball:RigidBody2D = ball_scene.instantiate()
	parent.add_child(ball)
	ball.global_position = tube.global_position
	ball.rotation = tube.rotation
	ball.apply_impulse(ball.transform.x * strength)
	fump_player.play()
	# get_tree().create_timer(2.5).timeout.connect(ball.queue_free)

func add_balls(number: int) -> void:
	loaded_balls += number

func upgrade() -> void:
	ball_cd = 0.3
	pass

# func _draw() -> void:
# 	var angle: float = canon_angle.sample_baked(strength)
# 	var spread: float = canon_spread.sample_baked(strength)
# 	draw_line(tube.position, tube.position + Vector2.RIGHT.rotated(deg_to_rad(angle)) * 150,Color.RED, 5)
# 	draw_line(tube.position, tube.position + Vector2.RIGHT.rotated(deg_to_rad(angle)).rotated(deg_to_rad(-spread)) * 150,Color.BLUE, 5)
# 	draw_line(tube.position, tube.position + Vector2.RIGHT.rotated(deg_to_rad(angle)).rotated(deg_to_rad(spread)) * 150,Color.BLUE, 5)
# 	pass
