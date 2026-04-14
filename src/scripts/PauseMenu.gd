extends "res://src/scripts/Menu.gd"

func _on_click_unpause():
	get_tree().paused = false
	hideMenu()

func _on_click_quit():
	get_tree().quit()

func _on_click_restart():
	hideMenu()
	get_tree().paused = false
	get_tree().reload_current_scene()
