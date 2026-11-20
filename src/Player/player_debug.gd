extends CharacterBody2D

var spriteNodePosTween: Tween

@onready var right_raycast: RayCast2D = $RightRaycast
@onready var backward_raycast: RayCast2D = $BackwardRaycast
@onready var left_raycast: RayCast2D = $LeftRaycast
@onready var forward_raycast: RayCast2D = $ForwardRaycast

@onready var facingDirection: int #Do in radians or angles? maybe there is built in function - rotatioN!
const FORWARD: String = "forward"
const BACKWARD: String = "backward"
const LEFT: String = "left"
const RIGHT: String = "right"
#https://www.peanuts-code.com/en/tutorials/gd0010_2d_grid_based_movement/ -fololw this guide

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Centering position to center of grid space
	position = position.snapped(Vector2.ONE * globals.TILE_SIZE)
	#position += Vector2.ONE * globals.TILE_SIZE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#checking if player is allowed to move
	if forward_raycast.is_colliding():
		print("Forward raycast colliding")
	if backward_raycast.is_colliding():
		print("Backward raycast colliding")
	if right_raycast.is_colliding():
		print("Right raycast colliding")
	if left_raycast.is_colliding():
		print("Left raycast colliding")
	global_position = global_position.snapped(globals.TILE_SIZE_VECTOR) #+ globals.TILE_SIZE_VECTOR/2.0
	if globals.playerCanMove:
		if Input.is_action_pressed("Up_Input") and !forward_raycast.is_colliding():
			if(checkCanMove(FORWARD)):
				move()
		if Input.is_action_just_pressed("Left_Input"):
			pass 
			#rotate right
			#add move function that checks if player can move by checking forward raycast



func checkCanMove(direction:String) -> bool:
	if direction == FORWARD:
		if forward_raycast.is_colliding():
			return false
		else:
			return true
	elif direction == BACKWARD:
		if backward_raycast.is_colliding():
			return false
		else:
			return true
	elif direction == RIGHT:
		if right_raycast.is_colliding():
			return false
		else:
			return true
	elif direction == LEFT:
		if left_raycast.is_colliding():
			return false
		else:
			return true
	else:
		printerr("Should not have gotten here, something went wrong with the logic or an incorrect string was inputted") 
		return false
			

func move() ->void:
	#not going to support strafe movement, only move in direction facing - less animation possibly needed
	#and is less work for now
	#I should code it so implementing strafing isn't too difficult if I decide to commit to it
	#This does mean my direction == ... stuff isn't actually too useful as I should only ever be moving forward.
	#Which is fine, I can make it else return true or adjust the code entirely if I want to, but its fine I may have
	#use of the code for checking even if its not for movement.
	
	#This works as rotation uses radians by default, and radians go from 0 - 2pi, which if u check the link here:
	#https://upload.wikimedia.org/wikipedia/commons/7/71/Sine_cosine_one_period.svg
	#You can see that the radians will then correlate to the directions they should face.
	#This works assuming rotation of 0 means the sprite is facing upwards.
	#If not you would have to make an offset.:
	#https://godotforums.org/d/28444-moving-in-a-direction/2
	var angleOffset = deg_to_rad(-90)
	var direction = Vector2(cos(global_rotation + angleOffset), sin(global_rotation + angleOffset))
	position += direction * globals.TILE_SIZE
	print("moving")
	#this function should also handle signals/method to make environment move based on player movement
	
