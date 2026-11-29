extends Node2D

@export var next_room_path: String = "res://scenes/room_2.tscn"

var player_inside := false
var player_ref: CharacterBody2D = null

@onready var textbox = get_node("/root/Game/Textbox")


func _process(_delta):
	if player_inside and Input.is_action_just_pressed("interact"):
		if GameState.has_key:
			get_tree().change_scene_to_file(next_room_path)
		else:
			textbox.add_text("The door is locked.")


func _on_area_2d_body_entered(body):
	if body is CharacterBody2D:
		player_inside = true
		player_ref = body
		player_ref.show_interact_prompt("[E] Open")


func _on_area_2d_body_exited(body):
	if body == player_ref:
		player_ref.hide_interact_prompt()
		player_inside = false
		player_ref = null
