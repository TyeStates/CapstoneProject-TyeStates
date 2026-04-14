extends "res://src/scripts/BaseEnemy.gd"
#Supporting enemy, slow, low hp, high damage, area control
@onready var anim = $AnimationPlayer
@onready var attackZone = $Area2D
var attacking
var range = 300
var dmg

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	hpMax = 40
	hp = 40
	dmg = 50
	speed_mult = 0.6 #slower than player

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	player = get_tree().get_first_node_in_group("player")
	if not player:
		return
	if attacking == true:
		return
	var target = player.global_position
	var direction = global_position.direction_to(target)
	var dist_to_targ = global_position.distance_to(target)
	if dist_to_targ < range:
		attacking = true
		anim.play("Slime_Attack")
	else:
		velocity = speed * speed_mult * direction
		move_and_slide()

func attack_end():
	attacking = false

func enable_attack_zone():
	attackZone.monitoring = true
	attackZone.get_node("SlimeAttack").disabled = false

func disable_attack_zone():
	attackZone.monitoring = false
	attackZone.get_node("SlimeAttack").disabled = true

func _on_Area2D_body_entered(body):
	if body.is_in_group("player"):
		body.take_damage(dmg)
