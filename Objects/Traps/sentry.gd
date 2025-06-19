extends CharacterBody3D

@onready var head: Node3D = $Head
const ARROW = preload("res://Objects/Projectiles/Pellet.tscn")
var can_shoot = true
@onready var tmr_shoot_cooldown: Timer = $tmrShootCooldown
var enemies_in_firing_range = []
var HP = 30
var hp 
@onready var lbl_hp: Label3D = $lblHP
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var enemies_in_range := []
var can_take_damage := false
@onready var tmr_damage_tick: Timer = $tmrDamageTick
@onready var lbl_interact: Label3D = $lblInteract
var player_is_looking = false
@onready var muzzle: Marker3D = $Muzzle
@onready var rc_detect_enemy: RayCast3D = $Muzzle/rcDetectEnemy

func _ready() -> void:
	hp = HP

func take_damage(damage):
	hp -= damage * enemies_in_range.size()
	if hp <= 0:
		queue_free()

func get_closest_entity(entity_group :Array):
	var entities = entity_group
	var closest_entity = null
	var min_distance = INF
	for entity in entities:
		if is_instance_valid(entity): # This prevents errors if an enemy is destroyed while still in our list.
			var distance = global_position.distance_squared_to(entity.global_position)
			if distance < min_distance:
				min_distance = distance
				closest_entity = entity
	return closest_entity

func _physics_process(delta: float) -> void:
	# Take Damage logic
	if can_take_damage == true and !enemies_in_range.is_empty():
		take_damage(5)
		tmr_damage_tick.start(1)
		can_take_damage = false
	
	# Firing logic
	if !enemies_in_firing_range.is_empty():
		var closest_enemy = get_closest_entity(enemies_in_firing_range)
		if is_instance_valid(closest_enemy):
			head.look_at(closest_enemy.global_position)
			if tmr_shoot_cooldown.is_stopped() and has_line_of_sight(closest_enemy):
				shoot(closest_enemy)
				tmr_shoot_cooldown.start()
	else:
		head.look_at(Vector3(0,0,0))
		#$Head/MeshInstance3D2.rotate_z(0)

	# Update the hp label
	lbl_hp.text = "HP: " + str(hp)
	
	velocity.x = 0
	velocity.z = 0
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()

func has_line_of_sight(target: Node3D) -> bool:
	rc_detect_enemy.target_position = rc_detect_enemy.to_local(target.global_position)
	rc_detect_enemy.force_raycast_update()
	# If the raycast is colliding with something (which can only be terrain, then the line of sight is blocked.
	if rc_detect_enemy.is_colliding():
		return false # Blocked by terrain
	# If it's not colliding, the path is clear.
	return true

func shoot(target):
	var projectile = ARROW.instantiate()
	get_parent().add_child(projectile)
	projectile.global_position = $Muzzle.global_position
	projectile.direction = (target.global_position - global_position).normalized()
	projectile.shooter = self
	projectile.is_sentry_bullet = true




func _on_area_detect_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemies"):
		if !body.is_rogue: #rogue is too mysterious for the sentry
			enemies_in_firing_range.append(body)


func _on_area_detect_body_exited(body: Node3D) -> void:
	if body in enemies_in_firing_range:
		enemies_in_firing_range.erase(body)


func _on_area_hurt_box_body_entered(body: Node3D) -> void:
	enemies_in_range.append(body)
	can_take_damage = true


func _on_area_hurt_box_body_exited(body: Node3D) -> void:
	enemies_in_range.erase(body)


func _on_tmr_damage_tick_timeout() -> void:
	can_take_damage = true
