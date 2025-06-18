extends Control
@onready var controller: Node = $".."
@onready var btn_buy_sword2: Button = $HBoxContainer/VBoxContainer/btnBuySword2
@onready var btn_buy_bow2: Button = $HBoxContainer/VBoxContainer2/btnBuyBow2


func unlock(btn):
	btn.disabled = false
