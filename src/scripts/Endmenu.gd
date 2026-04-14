extends "res://src/scripts/Menu.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func _on_restart_clicked():
	hideMenu()
	get_tree().paused = false
	get_tree().reload_current_scene()

#requires edits to seeding method, will change on further updates.
#func _on_restartSeed_clicked():
#	hideMenu()
#	get_tree().paused = false

func _on_close_clicked():
	hideMenu()
	get_tree().quit()
