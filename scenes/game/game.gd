class_name Game
extends Node2D

@export var ball_scene: PackedScene
@export var ball_spawn_point: Marker2D
@export var dog_controller: DogController

var current_money: int = 0:
	set(x):
		current_money = x
		money_changed.emit()

signal money_changed

var ball_damage: int = 10
const BALL_DMG_INCREASE = 2
const DOG_FOOD_SPEED_MULT = 1.5


var dog_count: int = 0
var ball_count: int = 0
var ball_damage_count: int = 0
var villa_bought: bool = false
var food_bought: bool = false
var cannon_bought: bool = false
var backpack_bought: bool = false

const DOG_PRICES: Array[int] = [0, 20, 29, 42, 60, 88, 128, 185, 269, 390]
const BALL_PRICES: Array[int] = [0, 0, 0, 12, 13, 15, 16, 18, 21, 23, 26, 29, 33, 37, 41, 46, 52, 58, 65, 73, 82, 92, 103, 115, 129, 145, 162, 182, 204, 228, 255, 286, 320]
const BALL_DAMAGE_PRICES: Array[int] = [50, 80, 101, 115,186, 213, 278, 350, 398, 435, 512, 623, 741, 871, 1014, 1014, 1132, 1345, 1465, 1712, 1931, 2031, 2158, 2310]
const DOG_VILLA_PRICE: int = 240
const DOG_FOOD_PRICE: int = 400
const CANNON_UPGRADE_PRICE: int = 1000
const BACKPACK_PRICE: int = 1400

const BUILDING_START_HP: int = 20000
var building_hp: int = BUILDING_START_HP:
	set(x):
		building_hp = x
		building_damaged.emit()

signal building_damaged
var game_over: bool = false

@onready var building: Building = $Building
@onready var building_ending: StaticBody2D = $BuildingEnding
@onready var animation_player: AnimationPlayer = $BuildingEnding/AnimationPlayer
@onready var hp_label: Label = $GameHUD/ProgressBar/HPLabel
@onready var game_hud: CanvasLayer = $GameHUD
@onready var newspaper: Control = $GameHUD/Newspaper
@onready var news_animation_player: AnimationPlayer = $GameHUD/Newspaper/NewsAnimationPlayer

func _ready() -> void:
	building_damaged.connect(_on_building_damaged)

func _on_building_damaged() -> void:
	if building_hp <= 0:
		hp_label.visible = false
		building.queue_free()
		building_ending.visible = true
		newspaper.visible = true
		
		news_animation_player.play("News intro")
		animation_player.play("EndingExplosion")
		game_over = true
		dog_controller.stop_dogs()


func spawn_ball() -> void:
	var ball: Ball = ball_scene.instantiate()
	add_child(ball)
	ball.global_position = ball_spawn_point.global_position + Vector2.RIGHT * randf() * 300.
	ball.linear_velocity.x = randf() * 300 + 100
	ball.toggle_collision_state()
	
