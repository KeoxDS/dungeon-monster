extends "res://AbstractScripts/state_machine.gd"

var target
@onready var nav: NavigationAgent3D = $"../../NavigationAgent3D"
var sentry
func _ready() -> void:
	add_state("idle")
	add_state("treasure_seeking")
	add_state("angered")
	add_state("angered_sentry")
	call_deferred("set_state", states.treasure_seeking)

func _get_transition(delta):
	match state:
		states.angered:
			if !is_instance_valid(target) or [target.fsm_move.states.disabled].has(target.fsm_move.state):
				return states.treasure_seeking
			nav.target_position = target.global_position
		states.angered_sentry:
			if !is_instance_valid(sentry):
				return states.treasure_seeking
			nav.target_position = sentry.global_position
		states.treasure_seeking:
			nav.target_position = parent.world.treasure.global_position

func _on_area_detect_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		set_state(states.angered)
		target = body
