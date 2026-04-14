extends Node

var run_seed
@onready var player = $Player
@onready var room_Cont = $RoomContainer
@onready var pauseMenu = $CanvasLayer/PauseMenu
@onready var endMenu = $CanvasLayer/EndMenu
@export var End_Menu: PackedScene
var current_room: Node2D = null
var room_states := {}
var current_room_id = 0
var manager: DungeonManager
var gen: Generator
var roomInfo = [
	{"scene": "Start_room", "doors": ["North","South","East","West"], "starts_cleared": true},
	{"scene": "SquireRoom", "doors": ["South"]},
	{"scene": "LongRoomA", "doors": ["East","West"]},
	{"scene": "BatRoomA", "doors":["North","South","East"]},
	{"scene": "knightRoom", "doors": ["East","West"]},
	{"scene": "BasicCombatRoomA", "doors": ["West"]},
	{"scene": "BasicCombatRoomB", "doors": ["South","East","West"]},
	{"scene": "LShapeRoom", "doors": ["West","East","South"]},
	{"scene": "BasicCombatRoomC", "doors": ["North","East","West"]},
	{"scene": "BasicCombatRoomD", "doors": ["East","West"]},
	{"scene": "BasicCombatRoomE", "doors": ["North","South","West"]},
	{"scene": "BasicCombatRoomF", "doors": ["North"]},
	{"scene": "BasicCombatRoomG", "doors": ["East"]},
	{"scene": "KnightRoomB", "doors": ["West"]},
	{"scene": "BatRoomB", "doors": ["North","East"]},
	{"scene": "SlimeSwarmRoom", "doors": ["North","West"]},
	{"scene": "SquireRoomB", "doors": ["South","East"]},
	{"scene": "BatRoomC", "doors": ["South","West"]},
	{"scene": "BigRoom", "doors": ["South","East","North","West"]}
] 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gen = Generator.new()
	manager = DungeonManager.new()
	# sets temporary seed by date and time to randomize to run seed
	randomize()
	# randi() returns 32 bit int. Perfect for desired seed size
	run_seed = randi()
	var SeedString = "%08X"%run_seed
	print(SeedString)
	var dungeon = gen.generate(run_seed, roomInfo, 10)
	manager.set_Data(dungeon, self)
	
	#load start room
	manager.current_room_id = 0
	load_room(0, "default")


	
func load_room(room_id: int, spawn_id: String = "default"):
	if current_room:
		room_states[current_room_id] = current_room.get_state()

	# Remove old room
	room_Cont.get_children().map(func(c): c.queue_free())
	
	# Load new room
	var scenepath = "res://src/Scenes/rooms/%s.tscn" % manager.rooms[room_id]["scene"]
	var scene = load(scenepath)
	var room = scene.instantiate()
	room_Cont.add_child(room)

	# Restore state if visited
	if room_id in room_states:
		room.apply_state(room_states[room_id])
	# currently only affects start room. Can affect other rooms in future when 
	# adding maze or puzzle rooms.  
	else:
		var def = manager.rooms[room_id]
		if def.has("starts_cleared") and def["starts_cleared"]:
			room.completed = true
			room.enemiesDead = true
			room.open_doors()
			

	manager.current_room_id = room_id
	manager.room_config(room)
	
	# Move player to the correct spawn point
	var spawnDir = spawn_id
	if spawn_id != "default":
		spawnDir = manager.OPPOSITE.get(spawn_id, "default")
	var path = "spawnPoints/%s" % spawnDir
	if room.has_node(path):
		var spawn_point = room.get_node(path)
		player.global_position = spawn_point.global_position
	else: #should never happen
		push_error("Spawn point not found: %s" % path)
	
	# Update tracking
	current_room = room
	current_room_id = room_id


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pause()
	
	if Input.is_action_just_pressed("restart"):
		restart()

func restart():
	get_tree().reload_current_scene()


func end():
	get_tree().paused = true
	endMenu.display()
	
	
# pauses game by altering the base class data of the scene, paused.
#  This is a toggle for that value. 
func pause():
	if get_tree().paused:
		get_tree().paused = false
		pauseMenu.hideMenu()
	else:
		get_tree().paused = true
		pauseMenu.display()
	
	
