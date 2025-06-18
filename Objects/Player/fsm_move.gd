extends "res://AbstractScripts/state_machine.gd"

## Speeds
var speed_crt = 5.0
const SPEED_WALK = 5.0
const SPEED_SPRINT = 10.0
const JUMP_HEIGHT = 5.0
## Physics
var lerp_speed = 10.0
var air_lerp_speed = 3.0
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity") # Get the gravity from the project settings to be synced with RigidBody nodes.
var direction = Vector3.ZERO
var input_dir = Vector2(0,0)
## Imports
@onready var tmr_hurt_duration: Timer = $"../../Timers/tmrHurtDuration"
@onready var pnl_hurt: Panel = $"../../HUD/pnlHurt"


func _ready() -> void:
	add_state("idle")
	add_state("walk")
	add_state("sprint")
	add_state("jump")
	add_state("hurt")
	add_state("disabled")
	call_deferred("set_state", states.idle)

func _handle_movement(delta):
	if ![states.hurt].has(state):
		# Get Input Direction
		input_dir = Input.get_vector("mv_left", "mv_right", "mv_forward", "mv_backward")
		
		# Change smoothly the direction we are heading. While the player is on floor let the direction change
		# faster, if the player is in the air, change it slower.
		if parent.is_on_floor():
			direction = lerp(direction,(parent.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(),delta * lerp_speed)
		else:
			if input_dir != Vector2.ZERO: # If we are holding any button down we can have some control in the air
				direction = lerp(direction,(parent.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(),delta * air_lerp_speed)
		
		# Apply direction
		var acceleration = delta * lerp_speed * 2
		parent.velocity.x = move_toward(parent.velocity.x,direction.x * speed_crt,acceleration)
		parent.velocity.z = move_toward(parent.velocity.z,direction.z * speed_crt,acceleration)
	parent.move_and_slide()

func _handle_gravity(delta):
	if not parent.is_on_floor():
		parent.velocity.y -= gravity * delta

func _state_logic(delta):
	if ![states.disabled].has(state):
		_handle_movement(delta)
		_handle_gravity(delta)

func _get_transition(delta):
	match state:
		states.idle:
			if input_dir != Vector2(0,0): # If we start moving
				return states.walk
			if Input.is_action_just_pressed("mv_jump") and parent.is_on_floor():
				return states.jump
		states.walk:
			if input_dir == Vector2(0,0):
				return states.idle
			if Input.is_action_pressed("mv_sprint"):
				return states.sprint
			if Input.is_action_just_pressed("mv_jump") and parent.is_on_floor():
				return states.jump
		states.sprint:
			if input_dir == Vector2(0,0):
				return states.idle
			if Input.is_action_just_released("mv_sprint"):
				return states.walk
			if Input.is_action_just_pressed("mv_jump") and parent.is_on_floor():
				return states.jump
		states.jump:
			if parent.is_on_floor():
				if input_dir != Vector2.ZERO: #If we are moving
					if Input.is_action_pressed("mv_sprint"):
						return states.sprint
					else:
						return states.walk
				else:
					return states.idle
		states.hurt:
			if tmr_hurt_duration.is_stopped():
				return states.idle
		states.disabled:
			%lblRespawn.text = "Respawning in: " + str(int(%tmrRespawnDuration.time_left))

func _enter_state(new_state,old_state):
	match new_state:
		states.idle:
			pass
		states.walk:
			if parent.is_on_floor(): # We don't want to change speed while in the air 
				speed_crt = SPEED_WALK
		states.sprint:
			if parent.is_on_floor(): # We don't want to change speed while in the air 
				speed_crt = SPEED_SPRINT
		states.jump:
			parent.velocity.y = JUMP_HEIGHT
		states.hurt:
			tmr_hurt_duration.start(0.2)
			pnl_hurt.visible = true
		states.disabled:
			%lblRespawn.visible = true

func _exit_state(old_state, new_state):
	match old_state:
		states.disabled:
			%lblRespawn.visible = false

func _on_tmr_hurt_duration_timeout() -> void:
	pnl_hurt.visible = false
	pass # Replace with function body.
