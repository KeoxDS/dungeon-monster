extends CharacterBody3D

## Mouse
const MOUSE_SENS = 0.3
var HP = 50
var hp
var gold = 0
var sentries = 1
var is_shopping = false
## Imports
@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var camera_view_model: Camera3D = $Head/Camera3D/SubViewportContainer/SubViewport/CameraViewModel
@onready var viewmodel_viewport: SubViewport = $Head/Camera3D/SubViewportContainer/SubViewport
@onready var lbl_hp: Label = %lblHP
@onready var lbl_treasure_hp: Label = %lblTreasureHP
@onready var lbl_sentries: Label = %lblSentries
@onready var lbl_gold: Label = %lblGold
@onready var lbl_timer: Label = %lblTimer
@onready var lbl_wave_duration: Label = %lblWaveDuration
@onready var tmr_respawn_duration: Timer = $Timers/tmrRespawnDuration

@onready var fsm_move: Node3D = $StateMachines/fsmMove
@onready var fsm_attack: Node3D = $StateMachines/fsmAttack
@onready var fsm_item: Node3D = $StateMachines/fsmItem
@onready var world: Node3D = $".."
@onready var controller: Node = $"../Controller"

func _ready():
	hp = HP
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Make the cursor not leave the screen
	viewmodel_viewport.size = DisplayServer.window_get_size()

func respawn():
	fsm_move.set_state(fsm_move.states.idle)
	global_position = world.respawn_pad.global_position
	world.death_camera.current = false
	camera.current = true
	camera_view_model.current = true
	hp = HP

func _input(event: InputEvent) -> void:
	# Mouse Movement
	if ![fsm_move.states.disabled].has(fsm_move.state):
		if event is InputEventMouseMotion:
			rotate_y(-deg_to_rad(event.relative.x * MOUSE_SENS)) 
			head.rotate_x(-deg_to_rad(event.relative.y * MOUSE_SENS)) # Look up and down
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89)) # Limit how much we can look up and down
	if Input.is_action_just_pressed("dbg_die"):
		die()

func _physics_process(delta: float) -> void:
	camera_view_model.global_transform = camera.global_transform #update the camera of the viewmodels to have the same position as the enviroment camera, to match lighting and fix some bugs
	lbl_treasure_hp.text = "Treasure Left: " + str(world.treasure.hp)
	lbl_sentries.text = "Sentries: " + str(sentries)
	lbl_timer.text = "Time: " + str(int(controller.wave_timer))
	lbl_wave_duration.text = "Wave Duration: " + str(int(controller.wave1_duration))
	lbl_hp.text = "HP: " + str(hp)
	if global_position.y < -15:
		die()
func take_damage(damage, knockback_direction, knockback_strength):
	hp -= damage
	fsm_move.set_state(fsm_move.states.hurt)
	velocity = knockback_direction * knockback_strength 
	if hp<= 0:
		die()

func die():
	fsm_move.set_state(fsm_move.states.disabled)
	global_position = Vector3(999,999,999)
	camera.current = false
	camera_view_model.current = false
	world.death_camera.current = true
	tmr_respawn_duration.start()
	
	
func add_gold(new_gold):
	gold += new_gold
	lbl_gold.text = "Gold: " + str(gold)

func remove_gold(removed_gold):
	gold -= removed_gold
	lbl_gold.text = "Gold: " + str(gold)

func _on_tmr_respawn_duration_timeout() -> void:
	respawn()
	pass # Replace with function body.
