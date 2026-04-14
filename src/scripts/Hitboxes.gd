extends Node2D
# this structure is taken mainly from deadcells
@onready var hitbox = $Area2D
@onready var anim = $AnimationPlayer 
@export var type: String
var dmg := 0
var direct := Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _enableHitbox() -> void:
	hitbox.monitoring = true

func _disableHitbox() -> void:
	hitbox.monitoring = false

func _AnimationEnd(name: String) -> void:
	queue_free()
	
func _apply_dmg(body):
	if body.has_method("take_dmg") && type != body.type:
		body.take_dmg(dmg)

func _on_body_entered(body):
	_apply_dmg(body)
