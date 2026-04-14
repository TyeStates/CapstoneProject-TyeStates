extends "res://src/scripts/item.gd"
@export var weaponDataPath: String
var weaponData
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	weaponData = load(weaponDataPath)

func _on_body_entered(body):
	super._on_body_entered(body)
	
func _on_body_exited(body):
	super._on_body_exited(body)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super._process(delta)
