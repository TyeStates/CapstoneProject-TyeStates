extends "res://src/scripts/Hitboxes.gd"

func _ready() -> void:
	rotation = direct.angle()
	anim.play("spear_alt_attack")

func _enableHitbox() -> void:
	super._enableHitbox()

func _disableHitbox() -> void:
	super._disableHitbox()

func _AnimationEnd(_name: String) -> void:
	super._AnimationEnd(_name)

func _on_body_entered(body):
	super._on_body_entered(body)
