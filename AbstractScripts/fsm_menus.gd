extends "res://AbstractScripts/state_machine.gd"

@onready var pause_menu: Control = $"../PauseMenu"
@onready var shop_menu: Control = $"../ShopMenu"
@onready var sentry_menu: Control = $"../SentryMenu"


func _ready() -> void:
	add_state("normal")
	add_state("paused")
	add_state("shopping")
	add_state("sentrying")
	add_state("game_won")
	add_state("game_lost")
	call_deferred("set_state", states.normal)

func _get_transition(delta):
	match state:
		states.normal:
			if Input.is_action_just_pressed("ui_cancel"):
				return states.paused
			if Input.is_action_just_pressed("act_shop") and get_parent().player.is_shopping:
				return states.shopping
		states.paused:
			if Input.is_action_just_pressed("ui_cancel"):
				return states.normal
		states.shopping:
			if (Input.is_action_just_pressed("act_shop") or 
			Input.is_action_just_pressed("ui_cancel")):
				return states.normal 
		states.sentrying:
			if Input.is_action_just_pressed("ui_cancel"):
				return states.normal

func _enter_state(new_state,old_state):
	match new_state:
		states.normal:
			pause_menu.visible = false
			shop_menu.visible = false
			sentry_menu.visible = false
			$"../GameWon".visible = false
			$"../GameLost".visible = false
			get_tree().paused = false
			
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		states.paused:
			view_basic_menu(pause_menu)
		states.shopping:
			view_basic_menu(shop_menu)
		states.sentrying:
			view_basic_menu(sentry_menu)
		states.game_won:
			view_basic_menu($"../GameWon")
		states.game_lost:
			view_basic_menu($"../GameLost")


func view_basic_menu(menu):
	menu.visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
func _on_btn_back_pressed() -> void:
	set_state(states.normal)


func _on_btn_continue_pressed() -> void:
	set_state(states.normal)
	pass # Replace with function body.
