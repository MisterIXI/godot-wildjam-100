class_name DogController
extends Node
@onready var game: Game = $".."
@export var start_pos: Marker2D
@export var dog_hut: Sprite2D
@export var dog_villa: Sprite2D
@export var dog_food: Sprite2D
@export var dog_steak: Sprite2D

@export var sleep_particles: GPUParticles2D

@export var dog_scene: PackedScene
@onready var parent: Node2D = get_parent()
@export var spawn_point_dog: Marker2D

var dog_sprite_count: int = 9
var dogs: Array[Dog] = []
var sleeping_dogs: int = 0
var available_dogs: Array[StringName] = []

@onready var snore_player: AudioStreamPlayer = $"../SnorePlayer"

func _ready() -> void:
	snore_player.finished.connect(_on_snore_finished)

func _on_dog_sleeping() -> void:
	if game.game_over:
		return
	sleeping_dogs += 1
	if sleeping_dogs == 1:
		sleep_particles.emitting = true
		if not snore_player.playing:
			snore_player.play()

func _on_snore_finished() -> void:
	if game.game_over:
		return
	if sleeping_dogs >= 1:
		if not snore_player.playing:
			snore_player.play()

func _on_dog_waking_up() -> void:
	sleeping_dogs -= 1
	if sleeping_dogs <= 0:
		sleep_particles.emitting = false
		snore_player.stop()

func spawn_dog() -> void:
	var dog: Dog = dog_scene.instantiate()
	if dogs.is_empty():
		available_dogs.append_array(dog.dog_sprites.map(func(d): return d.name))
		available_dogs.shuffle()
	if available_dogs.is_empty():
		dog.queue_free()
		push_warning("No more dogs available...")
		return
	parent.add_child(dog)
	dogs.append(dog)
	dog.change_to_sprite(available_dogs.pop_back())
	dog.face_right()
	dog.start_pos = start_pos.global_position
	dog.dog_hut_pos = dog_hut.global_position
	dog.food_pos = dog_food.global_position
	dog.going_to_sleep.connect(_on_dog_sleeping)
	dog.waking_up.connect(_on_dog_waking_up)
	dog.global_position = spawn_point_dog.global_position
	if game.backpack_bought:
		dog.add_backpack()


func buy_backpacks() -> void:
	for dog in dogs:
		dog.add_backpack()

func buy_villa() -> void:
	dog_hut.hide()
	dog_villa.show()

func buy_food() -> void:
	dog_food.hide()
	dog_steak.show()

func stop_dogs() -> void:
	for dog in dogs:
		dog.walking_paused = true

