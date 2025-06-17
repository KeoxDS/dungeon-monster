extends "res://AbstractScripts/state_machine.gd"

@onready var sword: Node3D = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/Sword"
@onready var bow: Node3D = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/Bow"
@onready var sentry: Node3D = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/Sentry"
@onready var weapons = [sword,bow,sentry]
var sword_damage = 5
var sword_speed = 0.2
var sword_knockback = 5

var bow_speed = 0.4
var arrow_damage = 5
var arrow_speed = 30
var arrow_knockback = 5

func _ready() -> void:
	add_state("melee")
	add_state("ranged")
	add_state("place_sentry")
	call_deferred("set_state", states.melee)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("wpn_melee"):
		set_state(states.melee)
		
	if Input.is_action_just_pressed("wpn_ranged"):
		set_state(states.ranged)
	
	if Input.is_action_just_pressed("wpn_sentry"):
		set_state(states.place_sentry)

func hide_all_weapons():
	for wpn in weapons:
		wpn.visible = false

func _enter_state(new_state,old_state):
	match new_state:
		states.melee:
			hide_all_weapons()
			sword.visible = true
		states.ranged:
			hide_all_weapons()
			bow.visible = true
		states.place_sentry:
			hide_all_weapons()
			sentry.visible = true
