extends Node
signal inventory_changed
var inventory: Array[String] = []
var entered_room_2 := false
var flashlight_on := false
var flags: Dictionary = {}
const ITEM_NAMES := {"room_key": "Apartment key", "maintenance_key": "Maintenance key"}

func add_item(id: String) -> void:
	if not inventory.has(id):
		inventory.append(id)
		inventory_changed.emit()

func has_item(id: String) -> bool:
	return inventory.has(id)

func remove_item(id: String) -> void:
	if inventory.has(id):
		inventory.erase(id)
		inventory_changed.emit()

func item_name(id: String) -> String:
	return str(ITEM_NAMES.get(id, id))

var spawn_pending := false
var spawn_position := Vector2.ZERO
