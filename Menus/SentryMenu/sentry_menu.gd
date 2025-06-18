extends Control

@onready var player = $"../../Player"
@onready var fsm_menus: Node = $"../fsmMenus"
var repair_price := 2

func _on_btn_move_pressed() -> void:
	fsm_menus.set_state(fsm_menus.states.normal)
	player.fsm_item.moved_sentry_hp = player.fsm_attack.looked_at_sentry.hp
	player.fsm_attack.looked_at_sentry.queue_free()
	player.sentries += 1
	player.fsm_item.set_state(player.fsm_item.states.move_sentry)


func _on_btn_destroy_pressed() -> void:
	fsm_menus.set_state(fsm_menus.states.normal)
	player.fsm_attack.looked_at_sentry.queue_free()
	

func _on_btn_repair_pressed() -> void:
	if player.gold >= repair_price:
		fsm_menus.set_state(fsm_menus.states.normal)
		player.fsm_attack.looked_at_sentry.hp = player.fsm_attack.looked_at_sentry.HP
		player.remove_gold(repair_price)


func _on_btn_destroy_2_pressed() -> void:
	fsm_menus.set_state(fsm_menus.states.normal)
