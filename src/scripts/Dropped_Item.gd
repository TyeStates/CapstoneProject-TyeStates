extends "res://src/scripts/item.gd"
@export var itemDataPath: String
var itemData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	itemData = load(itemDataPath)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
