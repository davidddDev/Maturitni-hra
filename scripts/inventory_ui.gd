extends CanvasLayer
@onready var items: Label = $Panel/Items

func _ready() -> void:
	GameState.inventory_changed.connect(refresh)
	refresh()

func refresh() -> void:
	var names: PackedStringArray = []
	for id in GameState.inventory:
		names.append(GameState.item_name(id))
	$Panel.visible = not names.is_empty()
	items.text = "  |  ".join(names)
