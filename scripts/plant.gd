extends Node2D

var player_inside := false
var player_ref: CharacterBody2D = null

var text_index := 0
var interaction_count := 0
var key_found := false

var inspect_texts: Array[String] = [
	"It's still alive somehow.",
	"The leaves feel cold.",
	"There is fresh soil in the pot."
]

@onready var textbox = get_node("/root/Game/Textbox")


func _process(_delta):
	if player_inside and Input.is_action_just_pressed("interact"):
		if key_found:
			textbox.add_text("There is nothing else in the soil.")
			return

		interaction_count += 1

		if interaction_count >= 4:
			key_found = true
			GameState.has_key = true
			textbox.add_text("Something falls from the soil.")
			textbox.add_text("You found a small key.")
			return

		textbox.add_text(inspect_texts[text_index])

		text_index += 1

		if text_index >= inspect_texts.size():
			text_index = 0


func _on_area_2d_body_entered(body):
	if body is CharacterBody2D:
		player_inside = true
		player_ref = body
		player_ref.show_interact_prompt("[E] Inspect")


func _on_area_2d_body_exited(body):
	if body == player_ref:
		player_ref.hide_interact_prompt()
		player_inside = false
		player_ref = null
