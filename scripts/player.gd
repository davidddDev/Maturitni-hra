extends CharacterBody2D

@export var speed := 245.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var light: PointLight2D = $PointLight2D
@onready var flashlight: Sprite2D = $Flashlight
@onready var interact_label: Label = $Prompt/InteractLabel
@onready var camera: Camera2D = $Camera2D
var target
var facing := 1.0

func _ready() -> void:
	if GameState.spawn_pending:
		global_position = GameState.spawn_position
		GameState.spawn_pending = false
	reset_physics_interpolation()
	animated_sprite.play("idle_right")
	update_flashlight()
	camera.reset_smoothing()

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if dialogue_open():
		direction = Vector2.ZERO
		velocity = Vector2.ZERO
	var desired := Vector2(direction.x * speed, direction.y * speed * 0.60)
	velocity = velocity.move_toward(desired, 2400.0 * delta)
	if direction.x != 0.0:
		facing = signf(direction.x)
	move_and_slide()
	camera.position.x = facing * 65.0
	var moving := get_real_velocity().length() > 12.0
	var side := "left" if facing < 0.0 else "right"
	var next_animation := StringName(("walk_" if moving else "idle_") + side)
	if animated_sprite.animation != next_animation:
		animated_sprite.play(next_animation)
	animated_sprite.speed_scale = 1.0 if not moving else clampf(get_real_velocity().length() / speed, 0.65, 1.0)
	update_flashlight()

func update_flashlight() -> void:
	light.visible = GameState.flashlight_on
	flashlight.visible = GameState.flashlight_on
	flashlight.flip_h = facing < 0.0
	flashlight.position = Vector2(35.0 * facing, -145.0)
	light.rotation = 0.0 if facing > 0.0 else PI
	light.position = flashlight.position + Vector2((25.0 + 512.0 * light.texture_scale) * facing, 0.0)

func dialogue_open() -> bool:
	var textbox = get_tree().get_first_node_in_group("textbox")
	return is_instance_valid(textbox) and textbox.is_busy()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("light") and not dialogue_open():
		GameState.flashlight_on = not GameState.flashlight_on
		update_flashlight()
	if dialogue_open():
		interact_label.hide()
		return
	target = null
	var best: float = INF
	for object in get_tree().get_nodes_in_group("interactables"):
		if object.can_interact(self):
			var distance: float = global_position.distance_squared_to(object.interaction_position())
			if distance < best:
				best = distance
				target = object
	if is_instance_valid(target):
		interact_label.text = target.get_prompt()
		var screen_position := get_global_transform_with_canvas() * Vector2(0, -350)
		interact_label.position = screen_position - interact_label.size * 0.5
		interact_label.show()
		if Input.is_action_just_pressed("interact"):
			target.interact(self)
	else:
		interact_label.hide()
