extends Control
@onready var controller: Node = $".."


func unlock(btn1, btn2):
	if controller.player.gold >= btn1.price:
		btn2.disabled = false

func _on_btn_buy_bow_1_pressed() -> void:
	unlock($HBoxContainer/VBoxContainer2/btnBuyBow1,$HBoxContainer/VBoxContainer2/btnBuyBow2)

func _on_btn_buy_sword_1_pressed() -> void:
	unlock($HBoxContainer/VBoxContainer/btnBuySword1,$HBoxContainer/VBoxContainer/btnBuySword2)
