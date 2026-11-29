extends "res://scripts/interactable.gd"
@export var unlit_texture: Texture2D
@export var lit_texture: Texture2D
@onready var light: PointLight2D = $PointLight2D
@onready var sprite: Sprite2D = $Sprite2D
var turned_on := false

func _ready() -> void:
	super._ready()
	update_light()

func update_light() -> void:
	light.visible = turned_on
	sprite.texture = lit_texture if turned_on else unlit_texture

func get_prompt() -> String:
	return "[E] Turn off" if turned_on else "[E] Turn on"

func interact(_player: CharacterBody2D) -> void:
	turned_on = not turned_on
	update_light()
