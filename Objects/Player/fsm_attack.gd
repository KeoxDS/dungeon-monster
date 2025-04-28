extends "res://AbstractScripts/state_machine.gd"
@onready var anim_attacks: AnimationPlayer = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/AnimAttacks"
@onready var tmr_attack_duration: Timer = $"../../Timers/tmrAttackDuration"
@onready var rc_melee: RayCast3D = $"../../Head/RCMelee"
@onready var fsm_item: Node3D = $"../fsmItem"
const ARROW = preload("res://Objects/Arrows/Arrow.tscn")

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
					if rc_melee.is_colliding():
						deal_melee_damage()
				fsm_item.states.ranged:
					shoot()
				
			
		

func deal_melee_damage():
	var collider = rc_melee.get_collider()
	collider.take_damage(5, -parent.camera.global_transform.basis.z.normalized()) #First arg is the damage we deal, second the knockback direction
	

func _on_anim_attacks_animation_finished(anim_name: StringName) -> void:
	anim_attacks.play("RESET")
	pass # Replace with function body.
