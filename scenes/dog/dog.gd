class_name Dog
extends Area2D
var start_pos: Vector2 = Vector2.ZERO
var dog_hut_pos: Vector2 = Vector2.ZERO
var food_pos: Vector2 = Vector2.ZERO
## only put normal sprites in here and name the backpack ones XXXXBackpack as siblings
@export var dog_sprites: Array[Sprite2D]
var my_sprite: Sprite2D
var has_backpack: bool = false
var is_seeking: bool = true
var has_balls: int = 0
var sleep_time: float = 3
var speed: float = 250
var anim_playing: Tween = null
signal finished_fetching
var walking_anim: Tween = null
var trips_left: int = 1
@export var walk_anim_player: AnimationPlayer
signal going_to_sleep
signal waking_up
var walking_paused: bool = false
@onready var game: Game = $".."
var food_available: bool = false
@onready var munch_player: AudioStreamPlayer = $"../MunchPlayer"
@onready var bark_player: AudioStreamPlayer = $"BarkPlayer"
@onready var ball_pickup_player: AudioStreamPlayer = $"../BallPickupPlayer"

func _ready() -> void:
	for sprite in dog_sprites:
		sprite.hide()


func _physics_process(delta: float) -> void:
	if game.game_over:
		return
	var movement = Vector2.RIGHT * speed * delta * (1.5 if game.food_bought else 1.)
	if not is_seeking:
		movement *= -1
	if not walking_paused and not is_animation_playing():
		global_position += movement

func face_right() -> void:
	my_sprite.flip_h = true

func face_left() -> void:
	my_sprite.flip_h = false

func add_backpack() -> void:
	if not my_sprite.name.ends_with("Backpack"):
		my_sprite.hide()
		my_sprite = get_node(my_sprite.name + "Backpack")
		my_sprite.show()
		has_backpack = true


func is_animation_playing() -> bool:
	if anim_playing and anim_playing.is_running():
		return true
	return false
func pause_walking_until(continue_signal: Signal) -> void:
	walk_anim_player.stop()
	await continue_signal
	walk_anim_player.play()

func play_pickup_anim() -> Tween:
	if anim_playing:
		anim_playing.kill()
	var tween = create_tween()
	var seeking_mult:float = 1 if is_seeking else -1
	tween.tween_property(my_sprite, "rotation_degrees",30 * seeking_mult, 0.2)
	tween.tween_property(my_sprite, "rotation_degrees",0, 0.3)
	anim_playing = tween
	pause_walking_until(anim_playing.finished)
	return tween

func change_to_sprite(sprite_name: StringName) -> void:
	if my_sprite:
		my_sprite.hide()
	my_sprite = get_node(str(sprite_name))
	if my_sprite.name.ends_with("Backpack"):
		has_backpack = true
	my_sprite.show()
	my_sprite.flip_h = is_seeking
	walk_anim_player.root_node = my_sprite.get_path()

func start_seeking():
	is_seeking = true
	my_sprite.flip_h = is_seeking

func stop_seeking():
	is_seeking = false
	my_sprite.flip_h = is_seeking

func go_sleep() -> Tween:
	if anim_playing:
		anim_playing.kill()
	if game.game_over:
		return
	walking_paused = true
	set_deferred("collision_mask", 10)
	anim_playing = create_tween()
	anim_playing.tween_property(self, "global_position", dog_hut_pos + Vector2.DOWN * 100, 1.5)
	anim_playing.tween_property(self, "scale", Vector2.ONE * 0.01, 0.5)
	anim_playing.parallel()
	anim_playing.tween_property(self, "global_position", dog_hut_pos, 0.5)
	anim_playing.tween_callback(hide)
	anim_playing.tween_callback(going_to_sleep.emit)
	anim_playing.tween_callback(
		func():
			get_tree().create_timer(6 if not game.villa_bought else 3).timeout.connect(go_eat)
	)
	return anim_playing

func go_eat() -> Tween:
	if anim_playing:
		anim_playing.kill()
	if game.game_over:
		return
	face_right()
	show()
	start_seeking()
	var seeking_mult:float = 1 if is_seeking else -1
	waking_up.emit()
	trips_left = 1 if not game.villa_bought else 3
	anim_playing = create_tween()
	anim_playing.tween_property(self, "global_position", dog_hut_pos + Vector2.DOWN * 50, 0.7)
	anim_playing.parallel()
	anim_playing.tween_property(self, "scale", Vector2.ONE, 0.5)
	anim_playing.tween_property(self, "global_position", food_pos + Vector2.LEFT * 100, 1)
	anim_playing.tween_property(my_sprite, "rotation_degrees",30 * seeking_mult, 0.2)
	anim_playing.parallel().tween_callback(munch_player.play)
	anim_playing.tween_property(my_sprite, "rotation_degrees",20 * seeking_mult, 0.1)
	anim_playing.tween_property(my_sprite, "rotation_degrees",30 * seeking_mult, 0.1)
	anim_playing.tween_property(my_sprite, "rotation_degrees",20 * seeking_mult, 0.1)
	anim_playing.tween_property(my_sprite, "rotation_degrees",30 * seeking_mult, 0.1)
	anim_playing.tween_property(my_sprite, "rotation_degrees",0, 0.3)
	anim_playing.tween_property(self, "global_position", start_pos, 1)
	anim_playing.tween_callback(set_deferred.bind("collision_mask", 14))
	anim_playing.tween_callback(set_deferred.bind("walking_paused", false))
	return anim_playing

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("building"):
		stop_seeking()
	elif body.is_in_group("ball"):
		if body.is_queued_for_deletion():
			return
		if has_balls < (3 if has_backpack else 1):
			body.queue_free()
			play_pickup_anim()
			ball_pickup_player.play()
			has_balls += 1
			if has_balls >= (3 if has_backpack else 1):
				anim_playing.finished.connect(stop_seeking)


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("launcher") and not is_seeking:
		(area as Launcher).add_balls(has_balls)
		has_balls = 0
		finished_fetching.emit()
		trips_left -= 1
		ball_pickup_player.play()
		var tween = play_pickup_anim()
		if trips_left <= 0:
			tween.finished.connect(go_sleep)
		else:
			tween.finished.connect(start_seeking)

var scale_tween: Tween = null

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				bark_player.play()
				if not (scale_tween and scale_tween.is_running()):
					var prev_scale: Vector2 = my_sprite.scale
					scale_tween = my_sprite.create_tween()
					scale_tween.set_trans(Tween.TRANS_BOUNCE)
					scale_tween.set_ease(Tween.EASE_IN_OUT)
					scale_tween.tween_property(my_sprite, "scale", prev_scale * 0.9, 0.1)
					scale_tween.tween_property(my_sprite, "scale", prev_scale, 0.1)
