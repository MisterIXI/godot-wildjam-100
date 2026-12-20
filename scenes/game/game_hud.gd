extends CanvasLayer
@onready var building_hp_bar: ProgressBar = $ProgressBar
@onready var hp_bar_label: Label = building_hp_bar.get_node("HPLabel")
@onready var money_label: Label = $MarginContainer/VBoxContainer/Button3/MoneyLabel
@onready var cash_player: AudioStreamPlayer = $"../CashPlayer"
var hp_difference
@onready var dog_controller: DogController = $"../DogController"
@onready var game: Game = $".."
@onready var launcher: Launcher = $"../Launcher"

@export var dog_button: Button
@export var ball_button: Button
@export var faster_canon_button: Button
@export var ball_damage_button: Button
@export var better_doghouse_button: Button
@export var better_dogfood_button: Button
@export var backpack_button: Button

var building_bar_tween: Tween = null

func _ready() -> void:
	#Building hp bar setup
	building_hp_bar.max_value = game.BUILDING_START_HP
	building_hp_bar.value = 0
	game.money_changed.connect(update_upgrade_buttons)
	game.building_damaged.connect(_on_building_damaged)
	_on_building_damaged()
	update_upgrade_buttons()


func _on_building_damaged() -> void:
	if building_bar_tween and building_bar_tween.is_running():
		building_bar_tween.kill()
	building_bar_tween = building_hp_bar.create_tween()
	building_bar_tween.set_ease(Tween.EASE_OUT)
	building_bar_tween.tween_method(func(x):
		building_hp_bar.value = x
		hp_bar_label.text = str(int(x))
	, building_hp_bar.value, game.building_hp, 0.5)

func update_upgrade_buttons() -> void:
	money_label.text = str(game.current_money) + " $"
	if game.dog_count >= game.DOG_PRICES.size():
		dog_button.text = "SOLD OUT"
		dog_button.disabled = true
	else:
		var price: int = game.DOG_PRICES[game.dog_count]
		dog_button.text = "+1 Dog " + str(price) + " $"
		dog_button.disabled = game.current_money < price

	if game.ball_count >= game.BALL_PRICES.size():
		ball_button.text = "SOLD OUT"
		ball_button.disabled = true
	else:
		var price: int = game.BALL_PRICES[game.ball_count]
		ball_button.text = "+1 Ball " + str(price) + " $"
		ball_button.disabled = game.current_money < price

	if game.cannon_bought:
		faster_canon_button.text = "SOLD OUT"
		faster_canon_button.disabled = true
	else:
		var price: int = game.CANNON_UPGRADE_PRICE
		faster_canon_button.text = "Better cannon " + str(price) + " $"
		faster_canon_button.disabled = game.current_money < price
	
	if game.ball_damage_count >= game.BALL_DAMAGE_PRICES.size():
		ball_damage_button.text = "SOLD OUT"
		ball_damage_button.disabled = true
	else:
		var price: int = game.BALL_DAMAGE_PRICES[game.ball_damage_count]
		ball_damage_button.text = "+2 Ball Damage " + str(price) + " $"
		ball_damage_button.disabled = game.current_money < price
	
	if game.villa_bought:
		better_doghouse_button.text = "SOLD OUT"
		better_doghouse_button.disabled = true
	else:
		var price: int = game.DOG_VILLA_PRICE
		better_doghouse_button.text = "Better Doghouse " + str(price) + " $"
		better_doghouse_button.disabled = game.current_money < price

	if game.food_bought:
		better_dogfood_button.text = "SOLD OUT"
		better_dogfood_button.disabled = true
	else:
		var price: int = game.DOG_FOOD_PRICE
		better_dogfood_button.text = "Better Dogfood " + str(price) + " $"
		better_dogfood_button.disabled = game.current_money < price
	
	if game.backpack_bought:
		backpack_button.text = "SOLD OUT"
		backpack_button.disabled = true
	else:
		var price: int = game.BACKPACK_PRICE
		backpack_button.text = "Dog Backpack " + str(price) + " $"
		backpack_button.disabled = game.current_money < price
		

func _on_dog_button_pressed() -> void:
	dog_controller.spawn_dog()
	game.dog_count += 1
	game.current_money -= game.DOG_PRICES[game.dog_count -1]
	cash_player.play()

func _on_ball_button_pressed() -> void:
	game.spawn_ball()
	game.ball_count += 1
	game.current_money -= game.BALL_PRICES[game.ball_count -1]
	cash_player.play()

func _on_faster_canon_button_pressed() -> void:
	launcher.upgrade()
	game.cannon_bought = true
	game.current_money -= game.CANNON_UPGRADE_PRICE
	cash_player.play()

func _on_ball_damage_button_pressed() -> void:
	game.ball_damage += game.BALL_DMG_INCREASE
	game.ball_damage_count += 1
	game.current_money -= game.BALL_DAMAGE_PRICES[game.ball_damage_count - 1]
	cash_player.play()

func _on_better_doghouse_button_pressed() -> void:
	dog_controller.buy_villa()
	game.villa_bought = true
	game.current_money -= game.DOG_VILLA_PRICE
	cash_player.play()

func _on_better_dogfood_button_pressed() -> void:
	dog_controller.buy_food()
	game.food_bought = true
	game.current_money -= game.DOG_FOOD_PRICE
	cash_player.play()

func _on_dog_backpack_button_pressed() -> void:
	dog_controller.buy_backpacks()
	game.backpack_bought = true
	game.current_money -= game.BACKPACK_PRICE
	cash_player.play()
