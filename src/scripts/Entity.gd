extends CharacterBody2D
@export var speed = 500 #player base speed, enemy speeds based off this
var hp: float
var hpMax: float
var type
var weapon
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_body_entered(body):
	pass

func take_dmg(dmg: int):
	hp -= dmg
	print(dmg, " damage taken")
	if hp <= 0:
		die()

func die():
	pass

func drop_weapon(weapon):
	if weapon:
		var dropped_weapon_data = weapon.data
		var dropped_weapon_scene = weapon.data.droppedScene
		$WeaponHolder.remove_child(weapon)
		weapon = null
		var dropped = dropped_weapon_scene.instantiate()
		dropped.weaponData = dropped_weapon_data
		get_parent().add_child(dropped)
		dropped.global_position = global_position
