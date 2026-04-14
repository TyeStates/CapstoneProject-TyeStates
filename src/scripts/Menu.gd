extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func display():
	visible = true

func hideMenu():
	visible = false 
