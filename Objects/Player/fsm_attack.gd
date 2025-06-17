extends "res://AbstractScripts/state_machine.gd"
@onready var anim_attacks: AnimationPlayer = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/AnimAttacks"
@onready var tmr_attack_duration: Timer = $"../../Timers/tmrAttackDuration"
@onready var rc_melee: RayCast3D = $"../../Head/RCMelee"
@onready var fsm_item: Node3D = $"../fsmItem"
const ARROW = preload("res://Objects/Projectiles/Arrow.tscn")
var melee_range_enemies = []

func _ready() -> void:
	add_state("idle")
	add_state("attack")
	call_deferred("set_state", states.idle)

func shoot():
	var arrow = ARROW.instantiate()
	arrow.global_position = parent.head.global_position
	var arrow_dir = -parent.camera.global_transform.basis.z.normalized()
	arrow.direction = arrow_dir
	arrow.shooter = parent
	parent.get_parent().add_child(arrow)

func _get_transition(delta):
	match state:
		states.idle:
			if Input.is_action_just_pressed("attack1"):
				return states.attack
		states.attack:
			if tmr_attack_duration.is_stopped():
				return states.idle

func _enter_state(new_state,old_state):
	match new_state:
		states.idle:
			pass
		states.attack:
			anim_attacks.play("RESET")
			match fsm_item.state:
				fsm_item.states.melee:
					anim_attacks.play("sword_attack")
					tmr_attack_duration.start(0.05)
					melee_sweep()
					#if rc_melee.is_colliding():
						#deal_melee_damage()
				fsm_item.states.ranged:
					shoot()
				
			
func melee_sweep():
	for enemy in melee_range_enemies:
		enemy.take_damage(5,-parent.camera.global_transform.basis.z.normalized(), 15) #First arg is the damage we deal, second the knockback direction)
	pass

#func deal_melee_damage():
	#var collider = rc_melee.get_collider()
	#collider.take_damage(5, -parent.camera.global_transform.basis.z.normalized()) #First arg is the damage we deal, second the knockback direction
	#

func _on_anim_attacks_animation_finished(anim_name: StringName) -> void:
	anim_attacks.play("RESET")
	pass # Replace with function body.


func _on_area_melee_body_entered(body: Node3D) -> void:
	melee_range_enemies.append(body)


func _on_area_melee_body_exited(body: Node3D) -> void:
	melee_range_enemies.erase(body)
	pass # Replace with function body.


func _on_tmr_hurt_duration_timeout() -> void:
	pass # Replace with function body.
