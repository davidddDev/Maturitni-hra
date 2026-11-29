extends "res://scripts/interactable.gd"

@export_file("*.tscn") var next_room_path := "res://scenes/room_2.tscn"
@export var required_item := "room_key"
@export var locked_text := "The door is locked. I need a key."
var transitioning := false

func get_prompt() -> String:
	return "[E] Open"

func interact(_player: CharacterBody2D) -> void:
	if transitioning:
		return
	if not required_item.is_empty() and not GameState.has_item(required_item):
		say(locked_text)
		return
	transitioning = true
	var result := get_tree().change_scene_to_file(next_room_path)
	if result != OK:
		transitioning = false
		say("I cannot go there yet.")
