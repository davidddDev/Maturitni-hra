extends "res://scripts/interactable.gd"

var interaction_count := 0
var inspect_texts: Array[String] = ["A dry plant.", "Something in the soil."]

func interact(_player: CharacterBody2D) -> void:
	if GameState.has_item("room_key"):
		say("Nothing else.")
		return
	if interaction_count < inspect_texts.size():
		say(inspect_texts[interaction_count])
		interaction_count += 1
	else:
		GameState.add_item("room_key")
		say("A key.")
