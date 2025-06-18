extends Area3D

@export var speed := 30.0
var velocity = Vector3.ZERO
var direction = Vector3()
var shooter
var is_sentry_bullet = false
@export var knockback_strength := 15
@export var damage := 5
func _physics_process(delta: float) -> void:
	# If the shooter is killed
	if not is_instance_valid(shooter):
		queue_free()
		return # exit the function immediately to prevent further errors
	# Despawn the arrow if it's too far from the shooter
	if global_position.distance_to(shooter.global_position) > 50:
		call_deferred("queue_free") 
	
	# Set the initial velocity based on the direction
	velocity = direction * speed
	# Make the projectile align to where it's directed
	look_at(global_transform.origin + direction, Vector3.UP)
	# Move the projectile
	global_transform.origin += velocity * delta
	


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemies"):
		if [body.fsm_anger.states.idle, body.fsm_anger.states.treasure_seeking,
		body.fsm_anger.states.angered].has(body.fsm_anger.state):
			if is_sentry_bullet:
				body.fsm_anger.sentry = shooter # Anger the enemy
				body.fsm_anger.set_state(body.fsm_anger.states.angered_sentry)
		if [body.fsm_anger.states.idle, body.fsm_anger.states.treasure_seeking].has(body.fsm_anger.state):
			body.fsm_anger.target = shooter # Anger the enemy
			body.fsm_anger.set_state(body.fsm_anger.states.angered)
	if !body.is_in_group("Terrain"):
		body.take_damage(damage, direction, knockback_strength)
	queue_free()
