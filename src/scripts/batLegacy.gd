extends "res://src/scripts/BaseEnemy.gd"

var special = "flying"
var dmg
var attackRange
var swooping
var swoop_dist #target distance
var distance_Swooped = 0 #traveled distance
var swoop_dir
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	type = "enemy"
	add_to_group("enemy")
	hpMax = 20
	hp = hpMax
	dmg = 10
	speed_mult = 1.15
	attackRange = 500
	swoop_dist = 900
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _physics_process(delta: float) -> void:
	player = get_tree().get_first_node_in_group("player")
	if not player:
		return
	var target = player.position
	var direction = position.direction_to(target)
	if swooping:
		swoop(direction, delta)
	elif position.distance_to(target) <= attackRange:
		swoop(direction, delta)
	else:
		velocity = direction*speed*speed_mult
	move_and_slide()


func _on_body_entered(body):
	if body.is_in_group("player"):
		body.take_dmg(dmg)
		
func swoop(dir: Vector2, delta: float):
	if not swooping:
		swooping = true
		distance_Swooped = 0
		swoop_dir = dir.normalized() #set direction for swoop
	velocity = swoop_dir * speed * (speed_mult+0.05)
	distance_Swooped += velocity.length()*delta
	if distance_Swooped >= swoop_dist:
		swooping = false
