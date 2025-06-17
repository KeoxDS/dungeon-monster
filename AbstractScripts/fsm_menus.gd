extends "res://AbstractScripts/state_machine.gd"

@onready var pause_menu: Control = $"../PauseMenu"
@onready var shop_menu: Control = $"../ShopMenu"
@onready var sentry_menu: Control = $"../SentryMenu"


func _ready() -> void:
	add_state("normal")
	add_state("paused")
	add_state("shopping")
	add_state("sentrying")
	call_deferred("set_state", states.normal)

func _get_transition(delta):
	match state:
		states.normal:
			if Input.is_action_just_pressed("ui_cancel"):
				return states.paused
			if Input.is_action_just_pressed("act_shop"):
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
			get_tree().paused = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		states.paused:
			pause_menu.visible = true
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		states.shopping:
			shop_menu.visible = true
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		states.sentrying:
			sentry_menu.visible = true
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_btn_back_pressed() -> void:
	set_state(states.normal)
