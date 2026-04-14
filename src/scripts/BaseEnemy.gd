extends "res://src/scripts/Entity.gd"
var speed_mult
var weaponChoice
var weaponTypeAmount = 2
var dmg_mult
var player: Node2D
signal died
# structural declaration of pathing function for heuristics, will be made different by enemy class.
# Examples, Ranged, melee, magic enemies path differently.
func _Pathing(delta: float):
	pass
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	type = "enemy"
	add_to_group("enemy")
	var room = get_parent()
	if room:
		connect("died", Callable(room, "_on_enemy_died"))
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body):
	body.take_dmg(5)

func attack(dir: Vector2):
	var hitbox = weapon.attack_scene.instantiate()
	get_parent().add_child(hitbox)
	# Calculate final damage
	hitbox.damage = weapon.base_damage * dmg_mult
	hitbox.global_position = global_position + dir * 24
	hitbox.rotation = dir.angle()

func die():
	if randi()%10 < 3 :
		drop_weapon(weapon)
	emit_signal("died")
	queue_free()

func is_alive():
	return hp > 0
