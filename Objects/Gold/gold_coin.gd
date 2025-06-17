extends CharacterBody3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
var rotation_speed = 3

func _physics_process(delta: float) -> void:
	mesh_instance_3d.rotate_y(rotation_speed * delta)
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	move_and_slide()


func _on_area_3d_body_entered(body: Node3D) -> void:
	body.add_gold(1)
	queue_free()
	pass # Replace with function body.
