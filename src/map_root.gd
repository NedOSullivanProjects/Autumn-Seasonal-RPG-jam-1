extends Node2D

@onready var world = $TestWorld

# Called when the node enters the scene tree for the first time.
# Each map should? have a node that is placed to signify the starting position of the player
func _ready() -> void:
	generateMapInfo()
	pass # Replace with function body.
	#Need to use get_used_cells() on tilemapLayer to get all tile locations (returns array of vector positions)
	#Need to then find way to link tile placed to appropriate sprite and have WallSprite have different sprites to switch between


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func parseMapInfo():
	pass
	

func generateMapInfo() -> void:
	#Perfect, works just how i want it to, it records and prints out in the order it was placed (I think?)
	#Either way, ceiling and floor share the same locations which is perfect as that's how they've been placed
	#Also doesn't care if I've placed items above the line - doesn't go negative as first values
	#Returns relative position
	var walls: Array[TileMapLayer] = world.getWalls()
	var floors:Array[TileMapLayer] = world.getFloors()
	var ceilings:Array[TileMapLayer] = world.getCeilings()
	#get_used_cells
	var firstWalls = walls[0].get_used_cells()
	var firstCeiling = ceilings[0].get_used_cells()
	var firstFloor = floors[0].get_used_cells()
	print(str(firstWalls))
	print("\n")
	print(str(firstCeiling))
	print("\n")
	print(str(firstFloor))
	pass
