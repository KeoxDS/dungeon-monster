extends "res://AbstractScripts/state_machine.gd"
@onready var anim_attacks: AnimationPlayer = $"../../Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel/AnimAttacks"
@onready var tmr_attack_duration: Timer = $"../../Timers/tmrAttackDuration"
@onready var rc_melee: RayCast3D = $"../../Head/RCMelee"
@onready var fsm_item: Node3D = $"../fsmItem"
@onready var tmr_shoot_cooldown: Timer = $"../../Timers/tmrShootCooldown"

const ARROW = preload("res://Objects/Projectiles/Arrow.tscn")
var melee_range_enemies = []
const SENTRY = preload("res://Objects/Traps/Sentry.tscn")
var looked_at_sentry

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("act_manage_sentry"):
		rc_melee.force_raycast_update()
		if rc_melee.is_colliding():
			var collider = rc_melee.get_collider()
			if collider.is_in_group("Sentries"):
				parent.controller.fsm_menus.set_state(parent.controller.fsm_menus.states.sentrying)
				looked_at_sentry = collider

func _ready() -> void:
	add_state("idle")
	add_state("attack")
	call_deferred("set_state", states.idle)

func shoot():
	var arrow = ARROW.instantiate()
	parent.get_parent().add_child(arrow)
	arrow.global_position = parent.head.global_position
	var arrow_dir = -parent.camera.global_transform.basis.z.normalized()
	arrow.direction = arrow_dir
	arrow.speed = fsm_item.arrow_speed
	arrow.damage = fsm_item.arrow_damage
	arrow.shooter = parent
	arrow.knockback_strength = fsm_item.arrow_knockback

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
					tmr_attack_duration.start(fsm_item.sword_speed)
					melee_sweep()
				fsm_item.states.ranged:
					if tmr_shoot_cooldown.is_stopped():
						shoot()
						tmr_shoot_cooldown.start(fsm_item.bow_speed)
				fsm_item.states.place_sentry:
					if parent.sentries > 0:
						place_sentry(false)
						parent.sentries -=1
				fsm_item.states.move_sentry:
					if parent.sentries > 0:
						place_sentry(true)
						parent.sentries -=1
					
				
			
func melee_sweep():
	for enemy in melee_range_enemies:
		enemy.take_damage(fsm_item.sword_damage,-parent.camera.global_transform.basis.z.normalized(), fsm_item.sword_knockback) #First arg is the damage we deal, second the knockback direction)
	pass

func place_sentry(is_moved):
	
	var sentry = SENTRY.instantiate()
	parent.get_parent().add_child(sentry)
	sentry.global_position = parent.global_position
	if is_moved:
		sentry.hp = fsm_item.moved_sentry_hp
		fsm_item.set_state(fsm_item.states.melee)
	print(sentry.global_position)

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
