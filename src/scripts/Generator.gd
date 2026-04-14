extends Object
class_name Generator

const OPPOSITE := {
	"North": "South", 
	"South": "North", 
	"East": "West", 
	"West": "East"
}
#used for seeded randomization
var rng = RandomNumberGenerator.new()
# dungeon generation heuristic, takes prebuilt rooms and arranges them randomly.
func generate(runSeed: int, roomDefs: Array, roomCount: int) -> Dictionary:
	#seed randomization.
	rng.seed = runSeed
	#used to store directional data for the rooms along with connections
	var graph = {}
	#stores the rooms themselves
	var rooms = [] 
	var frontier = []
	#store unused connections in paths
	var unusedDoors = {}
	generateStart(roomDefs, graph, rooms, unusedDoors, frontier)
	for newId in range(2,roomCount):
		#safety check
		for f in frontier.duplicate():
			if unusedDoors[f].is_empty():
				frontier.erase(f)
		if frontier.is_empty():
			push_error("room gen failed, no paths")
			break
		#get parent data for branch beginning.
		var parent_id = frontier[rng.randi_range(0, frontier.size() - 1)]
		var parent_doors = unusedDoors[parent_id]
		#select door and get information about its direction.
		var dir = parent_doors[rng.randi_range(0,parent_doors.size()-1)]
		var opp = OPPOSITE[dir]
		# potential rooms to attach to parent
		var candidates = []
		#find candidate rooms
		for r in roomDefs:
			if r["doors"].has(opp):
				candidates.append(r)
		
		# pick from candidates, then append to array
		var room_def = candidates[rng.randi_range(0, candidates.size() - 1)]
		rooms.append(room_def)
		#graph entry creation
		graph[newId] = {}
		#connect rooms
		graph[parent_id][dir] = newId
		graph[newId][opp] = parent_id
		#log unused doors for new room and erase now used door from parent. 
		unusedDoors[newId] = room_def["doors"].duplicate()
		unusedDoors[newId].erase(opp)
		unusedDoors[parent_id].erase(dir)
		#update frontier
		if unusedDoors[parent_id].is_empty():
			frontier.erase(parent_id)
		frontier.append(newId)
	print(graph)
	return{
		"graph": graph,
		"rooms": rooms
	}

#legacy code used in a linear room series, caused crashes so I moved to branching paths
#func find_Compatible(roomA, roomB) -> String:
#	for dir in roomA["doors"]:
#		var opposite = OPPOSITE[dir]
#		if roomB["doors"].has(opposite):
#			return dir
#	return ""

#function to generate starting room
func generateStart(roomDefs, graph, rooms, unused_doors, frontier):
	
	rooms.append(roomDefs[0])
	graph[0] = {}
	unused_doors[0] = roomDefs[0]["doors"].duplicate()

	var first_dir = unused_doors[0][rng.randi_range(0, unused_doors[0].size() - 1)]
	var first_opposite = OPPOSITE[first_dir]

	var candidates = []
	for r in roomDefs:
		if r["doors"].has(first_opposite):
			candidates.append(r)

	var first_room = candidates[rng.randi_range(0, candidates.size() - 1)]
	rooms.append(first_room)

	graph[1] = {}
	graph[0][first_dir] = 1
	graph[1][first_opposite] = 0

	unused_doors[0].erase(first_dir)
	unused_doors[1] = first_room["doors"].duplicate()
	unused_doors[1].erase(first_opposite)

	frontier.append(0)
	frontier.append(1)

	#remove from frontier if no more possible branchees
	if unused_doors[0].is_empty():
		frontier.erase(0)


# a fisher yates shuffle to ensure no repeat rooms. 
func SeededShuffle(arr: Array, rand: RandomNumberGenerator) -> void:
	for i in range(arr.size() - 1, 0, -1):
		var j = rand.randi_range(0, i)
		var temp = arr[i]
		arr[i] = arr[j]
		arr[j] = temp
