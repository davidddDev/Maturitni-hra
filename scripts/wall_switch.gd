extends "res://scripts/interactable.gd"
@export var light_path: NodePath
@onready var room_light: PointLight2D = get_node(light_path)

func get_prompt() -> String:
	return "[E] Turn off" if room_light.visible else "[E] Turn on"

func interact(_player: CharacterBody2D) -> void:
	room_light.visible = not room_light.visible
