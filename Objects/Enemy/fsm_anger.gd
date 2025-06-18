extends "res://AbstractScripts/state_machine.gd"

var target
@onready var nav: NavigationAgent3D = $"../../NavigationAgent3D"
var sentry
func _ready() -> void:
	add_state("idle")
	add_state("treasure_seeking")
	add_state("angered")
	add_state("angered_sentry")
	add_state("stalk")
	add_state("assassinate")
	call_deferred("set_state", states.treasure_seeking)

func _get_transition(delta):
	match state:
		states.angered:
			if !is_instance_valid(target) or [target.fsm_move.states.disabled].has(target.fsm_move.state):
				return states.treasure_seeking
			if parent.is_rogue:
				return states.stalk
			nav.target_position = target.global_position
		states.angered_sentry:
			if !is_instance_valid(sentry):
				return states.treasure_seeking
			nav.target_position = sentry.global_position
		states.treasure_seeking:
			nav.target_position = parent.world.treasure.global_position
		states.stalk:
			nav.target_position = find_player_back()
			if nav.is_navigation_finished():
				return states.assassinate
		states.assassinate:
			nav.target_position = find_player_back()

func _enter_state(new_state, old_state):
	match state:
		states.stalk:
			toggle_rogue(false)
		states.assassinate:
			toggle_rogue(true)

func toggle_rogue(rogue_mode):
	parent.visible = rogue_mode
	parent.set_collision_layer_value(3, rogue_mode)
	parent.set_collision_mask_value(1, rogue_mode)
	%areaAttack.set_collision_mask_value(1, rogue_mode)

func find_player_back():
	var player_pos = target.global_position
	var behind_vector = target.global_transform.basis.z #player's back vector, opposite of his front
	var ideal_target_pos = player_pos + (behind_vector * 5)
	return ideal_target_pos

func _on_area_detect_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		set_state(states.angered)
		target = body
