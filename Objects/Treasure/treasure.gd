extends Node3D

var hp = 100
var enemies_in_range := []
var can_take_damage = false
var damage = 5
@onready var tmr_damage_tick: Timer = $tmrDamageTick
@onready var world: Node3D = $".."

func _physics_process(delta: float) -> void:
	if can_take_damage == true and !enemies_in_range.is_empty():
		take_damage(damage)
		tmr_damage_tick.start(1)
		can_take_damage = false

func take_damage(damage):
	hp -= damage * enemies_in_range.size()
	if hp <= 0:
		world.controller.fsm_menus.set_state(world.controller.fsm_menus.states.game_lost)

func _on_area_hurt_box_body_entered(body: Node3D) -> void:
	enemies_in_range.append(body)
	can_take_damage = true

func _on_area_hurt_box_body_exited(body: Node3D) -> void:
	enemies_in_range.erase(body)

func _on_tmr_damage_tick_timeout() -> void:
	can_take_damage = true
