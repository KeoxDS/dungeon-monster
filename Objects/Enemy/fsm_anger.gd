extends "res://AbstractScripts/state_machine.gd"

var target
@onready var nav: NavigationAgent3D = $"../../NavigationAgent3D"

func _ready() -> void:
	add_state("idle")
	add_state("treasure_seeking")
	add_state("angered")
	call_deferred("set_state", states.treasure_seeking)

func _get_transition(delta):
	match state:
		states.angered:
			nav.target_position = target.global_position
		states.treasure_seeking:
			nav.target_position = parent.world.treasure.global_position

func _on_area_detect_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		set_state(states.angered)
		target  = body
