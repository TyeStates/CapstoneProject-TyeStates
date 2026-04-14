extends "res://src/scripts/MeleeEnemy.gd"
#miniboss type enemy, designed for single encounters with mild support

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	hpMax = 200
	hp = 200
	speed_mult = 1.1 #1.1x player speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	
