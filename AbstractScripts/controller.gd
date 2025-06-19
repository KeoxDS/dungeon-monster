extends Node

@onready var pause_menu: Control = $PauseMenu
@onready var shop_menu: Control = $ShopMenu
var is_paused = false
var is_shopping = false
@onready var fsm_menus: Node = $fsmMenus
@onready var world: Node3D = $".."
@onready var player: CharacterBody3D = $"../Player"
@onready var lbl_ready: Label = $lblReady

var wave_active: bool = false
var wave_timer: float = 0.0
var wave1_duration: float = 330.0



func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dbg_restart"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("act_ready"):
		start_wave()
	if Input.is_action_just_pressed("fullscreen"):
		var current_mode = DisplayServer.window_get_mode()
		if current_mode == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func start_wave():
	lbl_ready.visible = false
	wave_active = true
	get_tree().call_group("Spawners", "start_wave")



func _process(delta: float) -> void:
	if not wave_active:
		return
	if wave_timer >= wave1_duration:
		fsm_menus.set_state(fsm_menus.states.game_won)
	if [fsm_menus.states.normal].has(fsm_menus.state):
		wave_timer += delta
	


func _on_btn_restart_pressed() -> void:
	get_tree().reload_current_scene()
	
	pass # Replace with function body.
