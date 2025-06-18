extends CharacterBody3D


## Specifics
@export var HP := 25
@export var can_shoot = false
@export var SPEED = 5
@export var damage_dealt = 5
@export var knockback_strength = 15
@export var gold_dropped = 1

var hp
## Special Cases
@export var is_rogue := false
@export var knockback_resistance := 1
## Imports
@onready var fsm_move: Node3D = $StateMachines/fsmMove
@onready var fsm_anger: Node3D = $StateMachines/fsmAnger
@onready var mesh_instance: MeshInstance3D = $MeshInstance3D
@onready var world: Node3D = $"../.."
@onready var tmr_shoot_cooldown: Timer = $Timers/tmrShootCooldown
const FIREBALL = preload("res://Objects/Projectiles/Fireball.tscn")
const GOLD_COIN = preload("res://Objects/Gold/GoldCoin.tscn")
@onready var lbl_hp: Label3D = $lblHP

func _ready() -> void:
	# We create a unique material for each enemy, because if we don't, when we change one enemy's
	# color (like when an enemy is hurt) all enemies with the same material will change color.
	var unique_material = mesh_instance.get_active_material(0).duplicate() # Duplicate the original material
	mesh_instance.material_override = unique_material # Assign the unique material to this enemy's mesh
	hp = HP

func take_damage(damage, knockback_direction, knockback_strength):
	fsm_move.set_state(fsm_move.states.hurt)
	hp -= damage
	if knockback_strength > 0 and knockback_resistance < 10:
		velocity = knockback_direction * knockback_strength / knockback_resistance
	if hp <= 0:
		die()

func die():
	var scatter_radius = 1
	for amount in gold_dropped:
		var coin = GOLD_COIN.instantiate()
		get_parent().add_child(coin)
		var offset = Vector3.ZERO
		offset.x = randf_range(-scatter_radius, scatter_radius)
		offset.z = randf_range(-scatter_radius, scatter_radius)
		coin.global_position = global_position + offset
	queue_free()

func _physics_process(delta: float) -> void:
	if global_position.y < -20:
		if [fsm_anger.states.angered].has(fsm_anger.state):
			fsm_anger.target.add_gold(gold_dropped * 2)
			queue_free()
	if can_shoot:
		if world.player.global_position.distance_to(global_position) < 50:
			shoot()
			can_shoot = false
			tmr_shoot_cooldown.start(1)
		
	# Update the hp label
	lbl_hp.text = "HP: " + str(hp)

func shoot():
	var projectile = FIREBALL.instantiate()
	world.add_child(projectile)
	projectile.global_position = global_position
	projectile.direction = (world.player.global_transform.origin - global_transform.origin).normalized()
	projectile.shooter = self
	projectile.speed = 15.0

	
	
func _on_area_attack_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		body.take_damage(damage_dealt,fsm_move.direction, knockback_strength)
	pass # Replace with function body.


func _on_tmr_shoot_cooldown_timeout() -> void:
	can_shoot = true
	pass # Replace with function body.
