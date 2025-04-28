extends "res://AbstractScripts/state_machine.gd"

## Speeds
var speed = 5.0
const SPEED_WALK = 5.0
const SPEED_SPRINT = 9.0
const JUMP_HEIGHT = 5.0
## Physics
var FRICTION = 200
var friction
var lerp_speed = 10.0
var air_lerp_speed = 3.0
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity") # Get the gravity from the project settings to be synced with RigidBody nodes.
var direction = Vector3.ZERO
## Other
var default_color
## Imports
@onready var mesh_instance: MeshInstance3D = $"../../MeshInstance3D"
@onready var tmr_hurt_duration: Timer = $"../../Timers/tmrHurtDuration"
@onready var fsm_anger: Node3D = $"../fsmAnger"
@onready var nav: NavigationAgent3D = $"../../NavigationAgent3D"

func _ready() -> void:
	friction = FRICTION
	default_color = mesh_instance.material_override.albedo_color
	add_state("idle")
	add_state("walk")
	add_state("sprint")
	add_state("jump")
	add_state("hurt")
	call_deferred("set_state", states.idle)

func _handle_movement(delta):
	
	if [fsm_anger.states.angered].has(fsm_anger.state):
		direction = nav.get_next_path_position() - parent.global_position
		direction = direction.normalized()
		
		parent.velocity = parent.velocity.lerp(direction * speed, delta * 10)
	parent.move_and_slide()

func _handle_gravity(delta):
	if not parent.is_on_floor():
		parent.velocity.y -= gravity * delta

func _state_logic(delta):
	_handle_gravity(delta)
	_handle_movement(delta)

func _get_transition(delta):
	match state:
		states.hurt:
			if tmr_hurt_duration.is_stopped():
				return states.idle

func _enter_state(new_state,old_state):
	match new_state:
		states.idle:
			mesh_instance.material_override.albedo_color = default_color
		states.walk:
			if parent.is_on_floor(): # We don't want to change speed while in the air 
				speed = SPEED_WALK
		states.sprint:
			if parent.is_on_floor(): # We don't want to change speed while in the air 
				speed = SPEED_SPRINT
		states.jump:
			parent.velocity.y = JUMP_HEIGHT
		states.hurt:
			mesh_instance.material_override.albedo_color = Color.ALICE_BLUE
			tmr_hurt_duration.start(0.2)
			
			
