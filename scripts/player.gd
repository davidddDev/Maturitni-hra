extends CharacterBody2D

const SPEED = 350.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var light: PointLight2D = $PointLight2D
@onready var interact_label: Label = $InteractLabel

var light_on := false
var flashlight_blocked := false


func _ready() -> void:
	light.visible = false
	interact_label.hide()


func _physics_process(_delta: float) -> void:
	var direction := Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	).normalized()

	velocity = direction * SPEED

	if direction != Vector2.ZERO:
		if abs(direction.y) > abs(direction.x):
			if direction.y > 0:
				animated_sprite.play("walk_s")
			else:
				animated_sprite.play("walk_w")
		else:
			animated_sprite.play("walk")
			animated_sprite.flip_h = direction.x < 0

	move_and_slide()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("light"):
		if flashlight_blocked:
			turn_flashlight_off()
			return

		light_on = !light_on
		light.visible = light_on


func show_interact_prompt(text: String = "[E]") -> void:
	interact_label.text = text
	interact_label.show()


func hide_interact_prompt() -> void:
	interact_label.hide()


func turn_flashlight_off() -> void:
	light_on = false
	light.visible = false


func set_flashlight_blocked(blocked: bool) -> void:
	flashlight_blocked = blocked

	if flashlight_blocked:
		turn_flashlight_off()
