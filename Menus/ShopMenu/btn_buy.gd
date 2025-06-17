extends Button

@export var price :int
enum Items {sword, bow, sentry}
@export var item_type :Items
enum Tiers {stone, copper}
@export var item_tier :Tiers

func _ready() -> void:
	var item_name = (Items.find_key(item_type))
	var tier_name = (Tiers.find_key(item_tier))
	text = "Buy " + tier_name + " " + item_name + ": " + str(price) + " Gold"


func _on_pressed() -> void:
	pass # Replace with function body.
