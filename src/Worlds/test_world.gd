extends Node2D

#This node needs to handle loading and extracting useful information from map nodes

@onready var floorNode = $Floors
@onready var wallNode: = $Walls
@onready var ceilingNode = $Ceilings
func getFloors() -> Array[TileMapLayer]:
	return floorNode.getFloors()

func getWalls() -> Array[TileMapLayer]:
	return wallNode.getWalls()

func getCeilings() -> Array[TileMapLayer]:
	
	return ceilingNode.getCeilings()
