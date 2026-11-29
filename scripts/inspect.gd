extends "res://scripts/interactable.gd"
@export_multiline var message := "Nothing unusual."
func interact(_player: CharacterBody2D) -> void:
	say(message)
