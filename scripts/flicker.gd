extends PointLight2D
var elapsed := 0.0
var next_change := 2.0
func _process(delta: float) -> void:
	elapsed += delta
	if elapsed >= next_change:
		elapsed = 0.0
		energy = 0.15 if energy > 0.2 else 1.15
		next_change = randf_range(0.08, 0.16) if energy < 0.2 else randf_range(2.0, 6.0)
