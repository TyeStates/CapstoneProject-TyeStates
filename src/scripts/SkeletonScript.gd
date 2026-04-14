extends "res://src/scripts/MeleeEnemy.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	hpMax = 100
	hp = 100
	speed_mult = 1.05 #1.1x player speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	super._physics_process(delta)
