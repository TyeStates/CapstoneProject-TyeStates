extends Area2D

var item_type
var playerInRange = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_body_entered(body):
	print("entered")
	if body.has_method("pickup"):
		print("In range") 
		playerInRange = body
		

func _on_body_exited(body):
	if body == playerInRange:
		playerInRange = null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if playerInRange && Input.is_action_just_pressed("pickup"):
		playerInRange.pickup(self)
		queue_free()
