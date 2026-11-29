extends CanvasLayer

const ICONS := {
	"room_key": preload("res://assets/ui/apartment_key.png"),
	"maintenance_key": preload("res://assets/ui/maintenance_key.png")
}

@onready var slots: Array[Node] = $Bar.get_children()

func _ready() -> void:
	GameState.inventory_changed.connect(refresh)
	refresh()

func refresh() -> void:
	for i in range(slots.size()):
		var slot := slots[i] as Panel
		var id := GameState.inventory[i] if i < GameState.inventory.size() else ""
		var icon := slot.get_node("Icon") as TextureRect
		icon.texture = ICONS.get(id)
		slot.tooltip_text = GameState.item_name(id) if not id.is_empty() else ""
