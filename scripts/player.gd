extends CharacterBody2D

@export var speed := 245.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var light: PointLight2D = $PointLight2D
@onready var interact_label: Label = $InteractLabel
var target

func _ready() -> void:
	if GameState.spawn_pending:
		global_position = GameState.spawn_position
		GameState.spawn_pending = false
	light.visible = GameState.flashlight_on
	interact_label.hide()
	$Camera2D.reset_smoothing()

func _physics_process(delta: float) -> void:
	var direction := Vector2(Input.get_axis("move_left", "move_right"), Input.get_axis("move_up", "move_down")).normalized()
	if dialogue_open():
		direction = Vector2.ZERO
	var desired := Vector2(direction.x * speed, direction.y * speed * 0.60)
	velocity = velocity.move_toward(desired, 1700.0 * delta)
	if dialogue_open():
		velocity = Vector2.ZERO
	if direction != Vector2.ZERO:
		if abs(direction.y) > abs(direction.x):
			animated_sprite.flip_h = false
			animated_sprite.play("walk_s" if direction.y > 0 else "walk_w")
		else:
			animated_sprite.flip_h = direction.x < 0
			animated_sprite.play("walk")
	else:
		animated_sprite.pause()
	move_and_slide()

func dialogue_open() -> bool:
	var textbox = get_tree().get_first_node_in_group("textbox")
	return is_instance_valid(textbox) and textbox.is_busy()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("light"):
		GameState.flashlight_on = not GameState.flashlight_on
		light.visible = GameState.flashlight_on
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
		interact_label.show()
		if Input.is_action_just_pressed("interact"):
			target.interact(self)
	else:
		interact_label.hide()
