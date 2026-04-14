extends "res://src/scripts/BaseEnemy.gd"

var AttackRange #range within which enemy does an attack
var attacking
@export var meleeWeapons: Array[weapon_Res]
#all melee enemies share same pathing 
func _Pathing(delta):
	player = get_tree().get_first_node_in_group("player")
	if not player:
		return
	if attacking == true:
		return
	var target = player.global_position
	var direction = global_position.direction_to(target)
	var dist_to_targ = global_position.distance_to(target)
	
	if dist_to_targ <= AttackRange:
		await get_tree().create_timer(0.75).timeout
		attack(direction)
		
	else:
		velocity = speed * speed_mult * direction
		move_and_slide()
	
	
func attack(dir: Vector2):
	if attacking:
		return
	attacking = true
	weapon.attack(dir)
	await get_tree().create_timer(0.75).timeout
	attacking = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	randomize()
	weaponChoice = meleeWeapons.pick_random()
	weapon = weaponChoice.heldScene.instantiate()
	weapon.data = weaponChoice
	weapon.holder = self
	AttackRange = weaponChoice.AttackRange
	$WeaponHolder.add_child(weapon)
	$WeaponHolder.get_child(0).scale = Vector2(0.3,0.3)

func _physics_process(delta: float) -> void:
	_Pathing(delta)
