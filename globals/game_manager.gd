
extends Node

@export var starting_building_hit_points: int = 100
@export var starting_ball_damage: int = 1
var current_ball_damage: int
@export var ball_damage_increase: int
@export var money_gain: int = 1000

var current_building_hit_points: int
var current_money: int = 0:
	set(x):
		current_money = x
		money_changed.emit()

signal money_changed

var dog_price: int
@export var start_dog_price: int
@export var dog_price_modififier: float
var ball_price: int
@export var start_ball_price: int
@export var ball_price_modififier: float
var faster_canon_price
@export var start_faster_canon_price: int
@export var faster_canon_price_modififier: float
var ball_damage_price
@export var start_damage_price: int
@export var ball_damage_price_modififier: float
var doghouse_price: int
@export var start_doghouse_price: int
@export var doghouse_price_modififier: float
var dogfood_price: int
@export var start_dogfood_price: int
@export var dogfood_price_modififier: float
var back_pack_price
@export var start_back_pack_price: int
@export var back_pack_price_modififier: float

var dog_count: int = 0
var ball_count: int = 0
var ball_damage_count: int = 0
var villa_bought: bool = false
var food_bought: bool = false
var cannon_bought: bool = false
var backpack_bought: bool = false

const DOG_PRICES: Array[int] = [0, 20, 29, 42, 60, 88, 128, 185, 269, 390]
const BALL_PRICES: Array[int] = [0, 12, 13, 15, 16, 18, 21, 23, 26, 29, 33, 37, 41, 46, 52, 58, 65, 73, 82, 92, 103, 115, 129, 145, 162, 182, 204, 228, 255, 286, 320]
const BALL_DAMAGE_PRICES: Array[int] = [80, 136, 231, 393, 668]
const DOG_VILLA_PRICE: int = 240
const DOG_FOOD_PRICE: int = 400
const CANNON_UPGRADE_PRICE: int = 1000
const BACKPACK_PRICE: int = 1400
func _ready() -> void:
	new_game()


func new_game():
	current_money = 0
	current_building_hit_points = starting_building_hit_points
	dog_price = 0
	ball_price = 0
	faster_canon_price = start_faster_canon_price
	ball_damage_price = start_damage_price
	doghouse_price = start_doghouse_price
	dogfood_price = start_dogfood_price
	current_ball_damage = starting_ball_damage
	back_pack_price = start_back_pack_price

func damage_building(ball_damage):
	current_money += money_gain
	current_building_hit_points = current_building_hit_points - ball_damage
