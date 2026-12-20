extends TextureRect

@export var dog_scene: PackedScene
@export var ball_scene: PackedScene

@onready var right_spawn: Marker2D = $"Node2D/RightSpawn"
@onready var left_spawn: Marker2D = $"Node2D/LeftSpawn"
var dog_active: bool = false
@onready var root_2d: Node2D = $"Node2D"

func _ready() -> void:
	dog_sequence()
	get_tree().create_timer(3).timeout.connect(dog_sequence)

func _physics_process(delta: float) -> void:
	pass
	
func dog_sequence() -> void:
	var pos: Vector2 = left_spawn.global_position + Vector2.UP * 300
	var ball:RigidBody2D = ball_scene.instantiate()
	ball.rotation_degrees = randf_range(-10,10)	+ -45
	root_2d.add_child(ball)
	ball.global_position = pos
	ball.apply_impulse(ball.transform.x * (1200 + randf_range(-100,100)))
	# Enable collision layer
	ball.set_deferred("collision_layer", 2)
	# ball.set_deferred("collision_mask", 11)
	# Disable contact monitor for performance reasons
	ball.set_deferred("contact_monitor", false)
	var dog: Dog = dog_scene.instantiate()
	root_2d.add_child(dog)
	dog.global_position = left_spawn.global_position + Vector2.LEFT * 200
	dog.change_to_sprite(dog.dog_sprites.pick_random().name)
	dog.start_seeking()
	dog.get_node("VisibleOnScreenNotifier2D").screen_exited.connect(
		func():
			get_tree().create_timer(2).timeout.connect(dog_sequence)
			dog.queue_free()
	)
