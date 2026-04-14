extends "res://src/scripts/Entity.gd"
var screensize
# health, resilience, dexterity, strength intelligence
var resi
var dex
var stren 
var intel
@export var defaultWeapon: weapon_Res
var heldWeapon
@export var pickupEnabled: bool
@onready var hp_label = $Camera2D/CanvasLayer/Control/hpDisplay # health display
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#default stats
	type = "player"
	add_to_group("player")
	resi = 1.0
	dex = 1.0
	stren = 1.0
	intel = 1.0
	hpMax = 100.0 * resi
	hp = hpMax
	heldWeapon = defaultWeapon.heldScene.instantiate()
	heldWeapon.data = defaultWeapon
	heldWeapon.holder = self
	$WeaponHolder.add_child(heldWeapon)
	screensize = get_viewport_rect().size
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# dex multiplies move speed, dex cannot go higher than 2
	if Input.is_action_pressed("move right"):
		velocity.x = dex*speed
	if Input.is_action_pressed("move left"):
		velocity.x = -dex*speed
	if Input.is_action_pressed("move up"):
		velocity.y = -dex*speed
	if Input.is_action_pressed("move down"):
		velocity.y = dex*speed
	if Input.is_action_just_pressed("attack"):
		attack(position.direction_to(get_global_mouse_position()).normalized())
		print("kashing")
	if Input.is_action_just_pressed("attack_alt"):
		alt_attack(position.direction_to(get_global_mouse_position()).normalized())
	if Input.is_action_pressed("spellcast"):
		pass
	if Input.is_action_just_released("move right"):
		velocity = Vector2.ZERO
	if Input.is_action_just_released("move left"):
		velocity = Vector2.ZERO
	if Input.is_action_just_released("move up"):
		velocity = Vector2.ZERO
	if Input.is_action_just_released("move down"):
		velocity = Vector2.ZERO
	move_and_slide()
	hp_label.text = "%.1f/%.1f" % [hp, hpMax]
	if hp <= 0:
		die()



func attack(dir: Vector2):
	heldWeapon.attack(dir)

func pickup(item):
	print("pickup")
	if item.item_type == "passive":
		pickup_passive(item.itemData)
	else:
		pickup_weapon(item.weaponData)
	
func pickup_passive(item):
	resi += item.resiMod
	dex += item.dexMod
	stren += item.strenMod
	intel += item.intelMod
	
	if item.heal == true:
		hp += item.healAmount
		if hp > hpMax:
			hp = hpMax
	

func pickup_weapon(droppedWeapon: weapon_Res):
	drop_weapon(heldWeapon)
	heldWeapon = droppedWeapon.heldScene.instantiate()
	heldWeapon.data = droppedWeapon
	heldWeapon.holder = self
	$WeaponHolder.add_child(heldWeapon)
	
func alt_attack(dir: Vector2):
	heldWeapon.alt_attack(dir)

func take_dmg(dmg: int):
	super.take_dmg(dmg)
	$CollisionShape2D.disabled = true
	await get_tree().create_timer(0.8).timeout
	$CollisionShape2D.disabled = false
	

func die():
	get_parent().end()
