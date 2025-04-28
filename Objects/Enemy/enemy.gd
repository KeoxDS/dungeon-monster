extends CharacterBody3D


## Specifics
var MAX_HP = 10
var hp
## Imports
@onready var fsm_move: Node3D = $StateMachines/fsmMove

func _ready() -> void:
	hp = MAX_HP

func take_damage(damage):
	fsm_move.set_state(fsm_move.states.hurt)
	hp -= damage
	if hp <= 0:
		queue_free()
