extends Node3D
const KNIGHT = preload("res://Objects/Enemy/Knight.tscn")
const MAGE = preload("res://Objects/Enemy/Mage.tscn")
const ROGUE = preload("res://Objects/Enemy/Rogue.tscn")

@export var spawn_timeline: Array[SpawnEvent]
var current_event_index: int = 0
@onready var controller: Node = %Controller

func start_wave():
	current_event_index = 0
	print(name + " has started its wave.")

func _process(delta: float) -> void:
	if not controller.wave_active:
		return
	if spawn_timeline.is_empty() or current_event_index >= spawn_timeline.size():
		return

	var wave_timer = controller.wave_timer
	var current_event = spawn_timeline[current_event_index]
	# Check if the wave timer has reached the event's timestamp.
	if wave_timer >= current_event.time_stamp:
		# Check if an enemy scene has actually been assigned to this event.
		if current_event.enemy_scene:
			spawn_enemy(current_event.enemy_scene)
		current_event_index += 1

func spawn_enemy(enemy_scene: PackedScene):
	var new_enemy = enemy_scene.instantiate()
	get_parent().add_child(new_enemy)
	new_enemy.global_position = self.global_position
