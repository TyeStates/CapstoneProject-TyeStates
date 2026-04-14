extends Node2D

var enemiesDead = false
var completed = false
var enemies := []

# note, right now, I can't tell if this does anything. It didn't under testing
#I altered enemies to directly make these calls signal calls found in e.connect
# on ready of room, when enemies join the room, run _on_node_added
func _ready() -> void:
	get_tree().connect("node_added", Callable(self, "_on_node_added"))
	enemies = get_tree().get_nodes_in_group("enemy")
	for e in enemies:
		e.connect("died", Callable(self, "_on_enemy_died"))


func _on_enemy_died():
	enemies = enemies.filter(func(e): return e.is_alive())
	print("enemy died")
	if enemies.is_empty() and not completed:
		enemiesDead = true
		open_doors()

func getCompletion() -> Dictionary:
	return {
		"enemiesDead": enemiesDead,
		"completed": completed
		}

func apply_state(state: Dictionary):
	enemiesDead = state.enemiesDead
	completed = state.completed
	if completed:
		open_doors()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_node_added(node):
	if node.is_in_group("enemy"):
		node.connect("died", Callable(self, "_on_enemy_died"))

func get_state():
	return {
		"enemiesDead": enemiesDead,
		"completed": completed
		}

func get_doors() -> Array:
	return $Doors.get_children()

func open_doors():
	for child in $Doors.get_children():
		child.open()
