extends CanvasLayer
@onready var items: Label = $Panel/Items

func _ready() -> void:
	GameState.inventory_changed.connect(refresh)
	refresh()

func refresh() -> void:
	var names: PackedStringArray = []
	for id in GameState.inventory:
		names.append(GameState.item_name(id))
	items.text = "INVENTORY  /  " + ("Empty" if names.is_empty() else "  |  ".join(names))
