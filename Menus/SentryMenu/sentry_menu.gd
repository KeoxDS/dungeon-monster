extends Control

@onready var player = $"../../Player"
@onready var fsm_menus: Node = $"../fsmMenus"


func _on_btn_move_pressed() -> void:
	fsm_menus.set_state(fsm_menus.states.normal)
	player.fsm_attack.looked_at_sentry.queue_free()
	player.sentries += 1
	player.fsm_item.set_state(player.fsm_item.states.place_sentry)
