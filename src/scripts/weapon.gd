extends Node2D
@export var data: weapon_Res
var holder: Node2D #who is holding the weapon
var attackCooldown = false
var alt_attackCooldown = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func damage_calc() -> int:
	var prod
	if holder.get("stren")!= null:
		prod = data.base_dmg * holder.stren
	if holder.get("dmg_mult")!=null:
		prod = data.base_dmg * holder.dmg_mult
	else:
		prod = data.base_dmg
	return prod

func initialize(res: weapon_Res):
	data = res

func attack(dir: Vector2):
	if attackCooldown:
		return
	
	attackCooldown = true
	var hb = data.attack_scene.instantiate()
	hb.type = holder.type
	hb.dmg = damage_calc()
	hb.direct = dir
	holder.add_child(hb)
	await get_tree().create_timer(data.tba).timeout
	attackCooldown = false
	
func alt_attack(dir: Vector2):
	if alt_attackCooldown:
		return
	alt_attackCooldown = true
	var hb = data.alt_attack_scene.instantiate()
	hb.type = holder.type
	hb.dmg = damage_calc()
	hb.direct = dir
	holder.add_child(hb)
	await get_tree().create_timer(data.alt_tba).timeout
	alt_attackCooldown = false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
