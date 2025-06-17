extends Node

@onready var pause_menu: Control = $PauseMenu
@onready var shop_menu: Control = $ShopMenu
var is_paused = false
var is_shopping = false
@onready var fsm_menus: Node = $fsmMenus
@onready var world: Node3D = $".."
@onready var player: CharacterBody3D = $"../Player"


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dbg_restart"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("act_shop"):
		toggle_shop()
	

func toggle_shop():
	shop_menu.visible = not shop_menu.visible
	get_tree().paused = not get_tree().paused
