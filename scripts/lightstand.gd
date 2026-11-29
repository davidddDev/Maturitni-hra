extends Node2D

@onready var light: PointLight2D = $PointLight2D
@onready var sprite: Sprite2D = $Sprite2D

@export var unlit_texture: Texture2D
@export var lit_texture: Texture2D

var player_inside := false
var body_player: CharacterBody2D = null

var turned_on := false:
	set(value):
		turned_on = value
		light.visible = turned_on
		sprite.texture = lit_texture if turned_on else unlit_texture

		if body_player:
			body_player.set_flashlight_blocked(turned_on)


func _ready() -> void:
	turned_on = false


func _process(_delta: float) -> void:
	if player_inside and Input.is_action_just_pressed("interact"):
		turned_on = !turned_on

		if body_player:
			if turned_on:
				body_player.show_interact_prompt("[E] Turn off")
			else:
				body_player.show_interact_prompt("[E] Turn on")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_inside = true
		body_player = body

		body_player.set_flashlight_blocked(turned_on)

		if turned_on:
			body_player.show_interact_prompt("[E] Turn off")
		else:
			body_player.show_interact_prompt("[E] Turn on")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == body_player:
		body_player.set_flashlight_blocked(false)
		body_player.hide_interact_prompt()

		player_inside = false
		body_player = null
