extends CharacterBody3D

## Mouse
const MOUSE_SENS = 0.3
## Imports
@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var camera_view_model: Camera3D = $Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel
@onready var viewmodel_viewport: SubViewport = $Head/Camera3D/SubViewportContainer/SubViewport

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Make the cursor not leave the screen
	viewmodel_viewport.size = DisplayServer.window_get_size()

func _input(event: InputEvent) -> void:
	# Mouse Movement
	if event is InputEventMouseMotion:
		rotate_y(-deg_to_rad(event.relative.x * MOUSE_SENS)) 
		head.rotate_x(-deg_to_rad(event.relative.y * MOUSE_SENS)) # Look up and down
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89)) # Limit how much we can look up and down

func _physics_process(delta: float) -> void:
	camera_view_model.global_transform = camera.global_transform #update the camera of the viewmodels to have the same position as the enviroment camera, to match lighting and fix some bugs

func take_damage(damage, knockback_direction):
	velocity = knockback_direction * 20
