extends Control
@onready var controller: Node = $".."


func _on_btn_back_pressed() -> void:
	controller.toggle_pause()
	pass # Replace with function body.


func _on_btn_quit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
