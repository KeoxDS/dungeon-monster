extends Node

@onready var pause_menu: Control = $PauseMenu


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		toggle_pause()
	if Input.is_action_just_pressed("dbg_restart"):
		get_tree().reload_current_scene()

func toggle_pause():
	pause_menu.visible = not pause_menu.visible
	get_tree().paused = not get_tree().paused
	if get_tree().paused:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE # Make the cursor not leave the screen
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
