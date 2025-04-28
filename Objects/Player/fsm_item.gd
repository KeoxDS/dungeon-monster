extends "res://AbstractScripts/state_machine.gd"

@onready var sword: Node3D = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/Sword"
@onready var bow: Node3D = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/Bow"
@onready var weapons = [sword,bow]

func _ready() -> void:
	add_state("melee")
	add_state("ranged")
	call_deferred("set_state", states.melee)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("wpn_melee"):
		set_state(states.melee)
		print("MELEE")
		
	if Input.is_action_just_pressed("wpn_ranged"):
		set_state(states.ranged)
		print("RANGED")

func hide_all_weapons():
	for wpn in weapons:
		wpn.visible = false
		print(wpn)

func _enter_state(new_state,old_state):
	match new_state:
		states.melee:
			hide_all_weapons()
			sword.visible = true
		states.ranged:
			hide_all_weapons()
			bow.visible = true
