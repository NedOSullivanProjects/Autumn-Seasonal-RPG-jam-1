extends Node2D


var tileMapLayerChildrens: Array[TileMapLayer] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#for child: Node in self.get_children():
		#if child is TileMapLayer:
			#tileMapLayerChildrens.push_back(child)
#no errors maybe this code is good :) 

func updateChildrenNodes() -> void:
	tileMapLayerChildrens.clear()
	for child: Node in self.get_children():
		if child is TileMapLayer:
			tileMapLayerChildrens.push_back(child)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#Need to check if its empty
func getCeilings():
	updateChildrenNodes()
	return tileMapLayerChildrens
