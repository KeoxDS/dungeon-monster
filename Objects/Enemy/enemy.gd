extends CharacterBody3D


## Specifics
var MAX_HP = 25
var hp
## Imports
@onready var fsm_move: Node3D = $StateMachines/fsmMove

func _ready() -> void:
	hp = MAX_HP

func take_damage(damage, knockback_direction):
	fsm_move.set_state(fsm_move.states.hurt)
	hp -= damage
	velocity = knockback_direction * 50
	if hp <= 0:
		queue_free()


func _on_area_attack_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		body.take_damage(5,fsm_move.direction)
	pass # Replace with function body.
