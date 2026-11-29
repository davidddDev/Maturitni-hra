extends "res://scripts/interactable.gd"

var text_index := 0
var inspect_texts: Array[String] = [
	"A drawing of birds.",
	"Signed M.",
	"No date."
]

func interact(_player: CharacterBody2D) -> void:
	say(inspect_texts[text_index])
	text_index = (text_index + 1) % inspect_texts.size()
