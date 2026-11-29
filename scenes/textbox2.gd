extends CanvasLayer

signal textbox_finished

var START_TEXTS: Array[String] = [
	"The key turns.",
	"The lock clicks.",
	"",
	"The darkness beyond feels endless.",
	"",
	"Demo Finished",
	"",
	"Thank you for playing."
]

@onready var textbox_container: MarginContainer = $TextboxContainer
@onready var start_symbol: Label = $TextboxContainer/MarginContainer/HBoxContainer/Start
@onready var end_symbol: Label = $TextboxContainer/MarginContainer/HBoxContainer/End
@onready var label: Label = $TextboxContainer/MarginContainer/HBoxContainer/Label

enum State {
	READY,
	READING,
	FINISHED
}

var current_state := State.READY
var tween: Tween
var text_speed := 0.05
var text_queue: Array[String] = []
var current_text := ""


func _ready() -> void:
	hide_textbox()
	text_queue = START_TEXTS.duplicate()
	_show_next_text()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		match current_state:
			State.READING:
				finish_text_instantly()

			State.FINISHED:
				if text_queue.is_empty():
					end_symbol.text = ""
				else:
					_show_next_text()


func hide_textbox() -> void:
	start_symbol.text = ""
	end_symbol.text = ""
	label.text = ""
	label.visible_characters = 0
	textbox_container.hide()


func show_textbox() -> void:
	start_symbol.text = "*"
	end_symbol.text = ""
	textbox_container.show()


func _show_next_text() -> void:
	if text_queue.is_empty():
		current_state = State.FINISHED
		return

	current_text = text_queue.pop_front()

	if tween:
		tween.kill()

	label.text = current_text
	label.visible_characters = 0

	show_textbox()
	current_state = State.READING

	tween = create_tween()
	tween.tween_property(
		label,
		"visible_characters",
		current_text.length(),
		max(current_text.length() * text_speed, 0.01)
	)

	tween.finished.connect(_on_text_finished)


func finish_text_instantly() -> void:
	if tween:
		tween.kill()

	label.visible_characters = label.text.length()
	_on_text_finished()


func _on_text_finished() -> void:
	end_symbol.text = "v"
	current_state = State.FINISHED
