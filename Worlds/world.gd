extends Node3D

@onready var treasure: Node3D = $Treasure
@onready var player: CharacterBody3D = $Player
@onready var death_camera: Camera3D = $DeathCamera
@onready var respawn_pad: Node3D = $RespawnPad
@onready var controller: Node = %Controller
