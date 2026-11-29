extends PointLight2D

@export var react_to_player := false
@onready var normal_energy := energy
@onready var player := get_tree().get_first_node_in_group("player") as Node2D
var remaining := 5.0
var reacted := false

func _process(delta: float) -> void:
	if react_to_player and not reacted and is_instance_valid(player):
		if absf(player.global_position.x - global_position.x) < 350.0:
			reacted = true
			remaining = 0.0
	remaining -= delta
	if remaining > 0.0:
		return
	if energy > normal_energy * 0.25:
		energy = normal_energy * 0.03
		$TubeGlow.hide()
		remaining = randf_range(0.12, 0.25)
	else:
		energy = normal_energy
		$TubeGlow.show()
		remaining = randf_range(5.0, 10.0)
