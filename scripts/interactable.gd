extends Node2D

@export var prompt := "[E] Inspect"
@onready var area: Area2D = $Area2D

func _ready() -> void:
	add_to_group("interactables")

func can_interact(body: CharacterBody2D) -> bool:
	return is_visible_in_tree() and area.overlaps_body(body)

func interaction_position() -> Vector2:
	return $Area2D/CollisionShape2D.global_position

func get_prompt() -> String:
	return prompt

func interact(_player: CharacterBody2D) -> void:
	pass

func say(message: String) -> void:
	var textbox = get_tree().get_first_node_in_group("textbox")
	if is_instance_valid(textbox):
		textbox.add_text(message)
