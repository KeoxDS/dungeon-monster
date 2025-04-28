extends CharacterBody3D


## Specifics
var HP = 25
var hp
## Imports
@onready var fsm_move: Node3D = $StateMachines/fsmMove
@onready var fsm_anger: Node3D = $StateMachines/fsmAnger
@onready var mesh_instance: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	# We create a unique material for each enemy, because if we don't, when we change one enemy's
	# color (like when an enemy is hurt) all enemies with the same material will change color.
	var unique_material = mesh_instance.get_active_material(0).duplicate() # Duplicate the original material
	mesh_instance.material_override = unique_material # Assign the unique material to this enemy's mesh
	
	hp = HP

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
