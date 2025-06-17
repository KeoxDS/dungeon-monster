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

const wood = preload("res://Assets/Materials/mat_wooden.tres")
const stone = preload("res://Assets/Materials/mat_stone.tres")
const copper = preload("res://Assets/Materials/mat_copper.tres")

var moved_sentry_hp :int
func _ready() -> void:
	add_state("melee")
	add_state("ranged")
	add_state("place_sentry")
	add_state("move_sentry")
	call_deferred("set_state", states.melee)
	#sword.get_node("MeshInstance3D").material_override = MAT_COPPER

func buy_new_tier(weapon :String, material :String):
	self[weapon].get_node("MeshInstance3D").material_override = self[material]

func _input(event: InputEvent) -> void:
	if ![states.move_sentry].has(state):
		if Input.is_action_just_pressed("wpn_melee"):
			set_state(states.melee)
			
		if Input.is_action_just_pressed("wpn_ranged"):
			set_state(states.ranged)
		
		if Input.is_action_just_pressed("wpn_sentry"):
			if parent.sentries > 0:
				set_state(states.place_sentry)

func _get_transition(delta):
	match state:
		states.place_sentry:
			if parent.sentries <= 0:
				return states.melee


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
		states.move_sentry:
			hide_all_weapons()
			sentry.visible = true
