extends CanvasLayer
@onready var building_hp_bar: ProgressBar = $ProgressBar
@onready var money_label: Label = $MarginContainer/VBoxContainer/Button3/MoneyLabel
var hp_difference

@export var dog_button: Button
@export var ball_button: Button
@export var faster_canon_button: Button
@export var ball_damage_button: Button
@export var better_doghouse_button: Button
@export var better_dogfood_button: Button

@export var dog_controller: DogController
@export var game: Game

func _ready() -> void:
	#Building hp bar setup
	building_hp_bar.max_value = GameManager.starting_building_hit_points
	building_hp_bar.value = GameManager.starting_building_hit_points
	dog_button.text = "+1 Dog " + str(GameManager.start_dog_price) + " $"
	ball_button.text = "+1 Ball " + str(GameManager.start_ball_price) + " $"
	faster_canon_button.text = "Faster Canon " + str(GameManager.start_faster_canon_price) + " $"
	ball_damage_button.text = "+1 Ball damage " + str(GameManager.start_damage_price) + " $"
	better_doghouse_button.text = "Better Doghouse " + str(GameManager.start_doghouse_price) + " $"
	better_dogfood_button.text = "Better Dogfood " + str(GameManager.start_dogfood_price) + " $"
	GameManager.money_changed.connect(update_upgrade_buttons)
	update_upgrade_buttons()


func update_upgrade_buttons() -> void:
	money_label.text = str(GameManager.current_money) + "$"
	if building_hp_bar.value > GameManager.current_building_hit_points:
		hp_difference =  building_hp_bar.value - GameManager.current_building_hit_points
		building_hp_bar.value -= hp_difference *0.1
	if GameManager.current_money < GameManager.dog_price:
		dog_button.disabled = true
	else:
		dog_button.disabled = false

	if GameManager.current_money < GameManager.ball_price:
		ball_button.disabled = true
	else:
		ball_button.disabled = false

	if GameManager.current_money < GameManager.faster_canon_price:
		faster_canon_button.disabled = true
	else:
		faster_canon_button.disabled = false

	if GameManager.current_money < GameManager.ball_damage_price:
		ball_damage_button.disabled = true
	else:
		ball_damage_button.disabled = false

	if GameManager.current_money < GameManager.doghouse_price:
		better_doghouse_button.disabled = true
	else:
		better_doghouse_button.disabled = false
		
	if GameManager.current_money < GameManager.dogfood_price:
		better_dogfood_button.disabled = true
	else:
		better_dogfood_button.disabled = false

func _on_ball_damage_button_pressed() -> void:
	GameManager.current_ball_damage += 1
	GameManager.current_money -= GameManager.ball_damage_price
	GameManager.ball_damage_price *= GameManager.ball_damage_price_modififier
	GameManager.ball_damage_price = int(GameManager.ball_damage_price)
	ball_damage_button.text = "+1 Ball damage " + str(GameManager.ball_damage_price) + " $"
	


func _on_dog_button_pressed() -> void:
	GameManager.current_money -= GameManager.dog_price
	dog_controller.spawn_dog()
	dog_button.text = "+1 Dog " + str(GameManager.start_dog_price) + " $"



func _on_ball_button_pressed() -> void:
	GameManager.current_money -= GameManager.ball_price
	
