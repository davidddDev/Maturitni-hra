extends "res://scripts/interactable.gd"

var interaction_count := 0
var inspect_texts: Array[String] = ["It's still alive somehow.", "The soil looks freshly disturbed."]

func interact(_player: CharacterBody2D) -> void:
	if GameState.has_item("room_key"):
		say("There is nothing else in the soil.")
		return
	if interaction_count < inspect_texts.size():
		say(inspect_texts[interaction_count])
		interaction_count += 1
	else:
		GameState.add_item("room_key")
		say("A small key was buried in the soil. I should try the door.")
