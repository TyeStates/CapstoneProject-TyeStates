extends Area2D

@export var target_room: int
@export var spawn_id: String = "default"

var is_open = false
func _on_body_entered(body: CharacterBody2D):
	if is_open:
		if body.type == "player":
			print("ENTERED", body)
			get_tree().current_scene.load_room(target_room, spawn_id)
	else:
		print("Entered", is_open)

func open():
	is_open = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if spawn_id == "default":
		spawn_id = name
	add_to_group("doors")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
