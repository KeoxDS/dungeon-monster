extends Button
@onready var shop_menu: Control = $"../../.."

enum Tiers {stone, copper}
@export var item_tier :Tiers
enum Items {sword, bow, sentry}
@export var item_type :Items
@export var price :int

@export var damage: float
@export var speed: float
@export var knockback: float
@export var projectile_speed: float
var item_name
var tier_name
func _ready() -> void:
	item_name = (Items.find_key(item_type))
	tier_name = (Tiers.find_key(item_tier))
	text = "Buy " + tier_name + " " + item_name + ": " + str(price) + " Gold"

func _on_pressed() -> void:
	var player = shop_menu.controller.player
	if player.gold >= price:
		disabled = true
		match item_type:
			Items.sword:
				player.fsm_item.sword_damage = damage
				player.fsm_item.sword_speed = speed
				player.fsm_item.sword_knockback = knockback
			Items.bow:
				player.fsm_item.arrow_damage = damage
				player.fsm_item.bow_speed = speed
				player.fsm_item.arrow_speed = projectile_speed
				player.fsm_item.arrow_knockback = knockback
		player.fsm_item.buy_new_tier(item_name,tier_name)
