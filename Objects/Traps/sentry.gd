extends CharacterBody3D

@onready var head: Node3D = $Head
const ARROW = preload("res://Objects/Projectiles/Pellet.tscn")
var can_shoot = true
@onready var tmr_shoot_cooldown: Timer = $tmrShootCooldown
var enemies_in_range = []
var HP = 30
var hp 
@onready var lbl_hp: Label3D = $lblHP
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	hp = HP
	print("Sentry" + str(global_position))

func take_damage(damage, knockback_direction, knockback_strength):
	hp -= damage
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
	if !enemies_in_range.is_empty():
		var closest_enemy = get_closest_entity(enemies_in_range)
		if is_instance_valid(closest_enemy):
			head.look_at(closest_enemy.global_position)
			if tmr_shoot_cooldown.is_stopped():
				shoot(closest_enemy)
				tmr_shoot_cooldown.start(0.5)
	else:
		head.look_at(Vector3(0,0,0))
		#$Head/MeshInstance3D2.rotate_z(0)

	# Update the hp label
	lbl_hp.look_at(get_viewport().get_camera_3d().global_position)
	lbl_hp.rotate_y(deg_to_rad(180))
	lbl_hp.text = "HP: " + str(hp)
	
	velocity.x = 0
	velocity.z = 0
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()



func shoot(target):
	var projectile = ARROW.instantiate()
	get_parent().add_child(projectile)
	projectile.global_position = $Muzzle.global_position
	projectile.direction = (target.global_position - global_position).normalized()
	projectile.shooter = self


func _on_area_detect_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemies"):
		enemies_in_range.append(body)


func _on_area_detect_body_exited(body: Node3D) -> void:
	if body in enemies_in_range:
		enemies_in_range.erase(body)
