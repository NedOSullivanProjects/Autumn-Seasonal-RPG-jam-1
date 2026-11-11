extends Node

var playerCanMove = true

const PLAYER_MOVE_PX = 16
const TILE_SIZE_VECTOR: Vector2 = Vector2(16,16)
const TILE_SIZE = 16

func setPlayerCanMove(value: bool) -> void:
	playerCanMove = value

func getPlayerCanMove() -> bool:#dont really need to use this method, but definitely use the setter method
	return playerCanMove

func cutsceneToggle(value: bool) ->void:
	playerCanMove = !value


func menuToggle(value: bool) -> void:
	playerCanMove = !value
