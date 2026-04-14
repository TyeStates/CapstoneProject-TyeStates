extends Object
class_name DungeonManager

const OPPOSITE := {
	"North": "South", 
	"South": "North", 
	"East": "West", 
	"West": "East",
	"default": "default"
}

var graph: Dictionary
var rooms: Array 
var current_room_id: int = 0
var session: Node2D #this attaches to game session

func set_Data(data: Dictionary, game_session: Node) -> void:
	graph = data["graph"]
	rooms = data["rooms"]
	session = game_session
	
func current_room() -> String:
	return rooms[current_room_id]["scene"]

func load_start():
	session.load_room(current_room(), "default")

func room_config(instance: Node2D):
	var connections = graph[current_room_id]
	for door in instance.get_doors():
		var dir = door.spawn_id
		
		if connections.has(dir):
			var next_id = connections[dir]
			door.target_room = next_id
		else:
			door.queue_free()


		
	
