class_name DogController
extends Node


@export var dog_scene: PackedScene
@onready var parent: Node2D = get_parent()
@export var spawn_point_dog: Marker2D

var dog_sprite_count: int = 9
var dogs: Array[Dog] = []

var available_dogs: Array[StringName] = []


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
	dog.global_position = spawn_point_dog.global_position
	
