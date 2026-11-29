extends Node2D

var player_inside := false
var player_ref: CharacterBody2D = null

var text_index := 0

var inspect_texts: Array[String] = [
	"A child's painting. The birds seem strangely alive.",
	"The birds are looking in the same direction.",
	"The paint is still wet."
]

@onready var textbox = get_node("/root/Game/Textbox")


func _process(_delta: float) -> void:
	if player_inside and Input.is_action_just_pressed("interact"):
		textbox.add_text(inspect_texts[text_index])
		text_index += 1

		if text_index >= inspect_texts.size():
			text_index = 0


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_inside = true
		player_ref = body
		player_ref.show_interact_prompt("[E] Inspect")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player_ref:
		player_ref.hide_interact_prompt()
		player_inside = false
		player_ref = null
