extends "res://scripts/interactable.gd"
@export var item_id := "maintenance_key"
@export var pickup_text := "A maintenance key. Someone left it here."

func _ready() -> void:
	super._ready()
	if GameState.has_item(item_id):
		queue_free()

func get_prompt() -> String:
	return "[E] Pick up"

func interact(_player: CharacterBody2D) -> void:
	GameState.add_item(item_id)
	say(pickup_text)
	queue_free()
