extends "res://scripts/interactable.gd"

var text_index := 0
var inspect_texts: Array[String] = [
	"A child's painting. The birds seem strangely alive.",
	"The birds are looking in the same direction.",
	"The paint is still wet."
]

func interact(_player: CharacterBody2D) -> void:
	say(inspect_texts[text_index])
	text_index = (text_index + 1) % inspect_texts.size()
