extends "res://scripts/interactable.gd"

var text_index := 0
var inspect_texts: Array[String] = [
	"It's locked.",
	"The wood feels damp.",
	"Something inside smells rotten."
]

func interact(_player: CharacterBody2D) -> void:
	say(inspect_texts[text_index])
	text_index = (text_index + 1) % inspect_texts.size()
