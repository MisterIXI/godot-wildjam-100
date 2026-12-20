class_name Building
extends StaticBody2D
var particle_emitters: Array[GPUParticles2D] = []
@export var impact_particle_scene: PackedScene
@onready var building_sprite: Sprite2D = $"BuildingSprite"
var wiggle_tween: Tween = null
const PARTICLE_EMITTER_COUNT: int = 15
@onready var game: Game = $".."
@onready var ball_hit_player: AudioStreamPlayer = $"../BallHitPlayer"

func _ready() -> void:
	for i in range(PARTICLE_EMITTER_COUNT):
		var emitter = impact_particle_scene.instantiate()
		add_child(emitter)
		particle_emitters.append(emitter)



func _impact_wiggle() -> void:
	if wiggle_tween:
		wiggle_tween.kill()
	wiggle_tween = create_tween()
	wiggle_tween.tween_property(building_sprite, "rotation_degrees", 1.0, 0.05)
	wiggle_tween.set_trans(Tween.TRANS_ELASTIC)
	wiggle_tween.set_ease(Tween.EASE_OUT)
	wiggle_tween.tween_property(building_sprite, "rotation_degrees", 0.0, 0.1)

func _particle_at_pos(ball_strength: float, pos: Vector2) -> void:
	# skip particle if busy
	if not particle_emitters.front().emitting:
		var emitter: GPUParticles2D = particle_emitters.pop_front()
		emitter.amount_ratio = max(0.3, 20 / ball_strength)
		emitter.global_position = pos
		emitter.emitting = true
		particle_emitters.push_back(emitter)

func ball_hit(impact_pos: Vector2) -> void:
	game.building_hp -= game.ball_damage
	_particle_at_pos(game.ball_damage, impact_pos)
	_impact_wiggle()
	ball_hit_player.play()
	game.current_money += game.ball_damage
