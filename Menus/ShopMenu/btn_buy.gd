extends Button
@onready var shop_menu: Control = $"../../.."

enum Tiers {stone, copper}
@export var item_tier :Tiers
enum Items {sword, bow, sentry, health}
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
	if item_type == Items.sentry:
		text = "Buy 1 Turret: " + str(price) + " Gold"
		return
	if item_type == Items.health:
		text = "Restore HP: " + str(price) + " Gold"
		return
	text = "Buy " + tier_name + " " + item_name + ": " + str(price) + " Gold"

func _on_pressed() -> void:
	var player = shop_menu.controller.player
	if player.gold >= price:
		player.remove_gold(price)
		if item_type == Items.sentry:
			player.sentries += 1
			return
		if item_type == Items.health:
			player.hp = player.HP
			return
		
		disabled = true
		match item_type:
			Items.sword:
				player.fsm_item.sword_damage = damage
				player.fsm_item.sword_speed = speed
				player.fsm_item.sword_knockback = knockback
				if item_tier == Tiers.stone:
					shop_menu.unlock(shop_menu.btn_buy_sword2)
			Items.bow:
				player.fsm_item.arrow_damage = damage
				player.fsm_item.bow_speed = speed
				player.fsm_item.arrow_speed = projectile_speed
				player.fsm_item.arrow_knockback = knockback
				if item_tier == Tiers.stone:
					shop_menu.unlock(shop_menu.btn_buy_bow2)
		player.fsm_item.buy_new_tier(item_name,tier_name)
