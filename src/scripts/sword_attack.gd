extends "res://src/scripts/Hitboxes.gd"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = direct.angle()
	anim.play("Sword_attack")

func _enableHitbox() -> void:
	super._enableHitbox()

func _disableHitbox() -> void:
	super._disableHitbox()

func _AnimationEnd(_name: String) -> void:
	super._AnimationEnd(name)

func _on_body_entered(body):
	super._on_body_entered(body)
