extends Area3D

var speed = 30.0
var velocity = Vector3.ZERO
var direction = Vector3()
var shooter
func _physics_process(delta: float) -> void:
	if global_position.distance_to(shooter.global_position) > 50:
		queue_free() 
	
	# Set the initial velocity based on the direction
	velocity = direction * speed
	# Make the projectile align to where it's directed
	look_at(global_transform.origin + direction, Vector3.UP)
	# Move the projectile
	global_transform.origin += velocity * delta
	


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemies"):
		body.take_damage(5, direction)
		queue_free()
	if body.is_in_group("Terrain"):
		queue_free()
