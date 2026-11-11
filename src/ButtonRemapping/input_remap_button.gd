extends Button
class_name InputReMapButton

#from https://www.youtube.com/watch?v=of9O44xr0Go
#may not imeplement custom inputs but class is here if i choose to
#Important, this doesn't support persistent data, will have to implement myself
#(https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html) <- could be helpful

@export var action: String #example ui_up, can create custom actions as well to use for actions
@export var actionEventIndex: int = 0 #the position of the button in the action, so if 
#you have 3 options for ui_up in this order: up_arrow, W, up_dpad, changing item 0 to "I" would make the
#list I, W, up_dpad


const CONTROLLER_LABELS: Dictionary = { #Godot doesn't have fetchable normal text for controllers, define some here
		JoyButton.JOY_BUTTON_A: "A",
		JoyButton.JOY_BUTTON_B: "B",
		JoyButton.JOY_BUTTON_X: "X",
		JoyButton.JOY_BUTTON_Y: "Y",
		JoyButton.JOY_BUTTON_LEFT_SHOULDER: "LB",
		JoyButton.JOY_BUTTON_RIGHT_SHOULDER: "RB",
		JoyButton.JOY_BUTTON_LEFT_STICK: "L3",
		JoyButton.JOY_BUTTON_RIGHT_STICK: "R3",
		JoyButton.JOY_BUTTON_DPAD_UP: "↑",
		JoyButton.JOY_BUTTON_DPAD_DOWN: "↓",
		JoyButton.JOY_BUTTON_DPAD_LEFT: "←",
		JoyButton.JOY_BUTTON_DPAD_RIGHT: "→",
		JoyButton.JOY_BUTTON_START: "Start",
		JoyButton.JOY_BUTTON_GUIDE: "Select"
}


func _ready() -> void:
	toggle_mode = true
	#To ensure text is set properly when game runs, we pass _toggled(false)
	#we will want to implement a system for loading inputs on game launch after this I think
	_toggled(false)

func _toggled(toggled_on: bool) -> void:
	#checking if this instance of input_remap_button has action defined, or if the action exists in the project setting input map
	if !action or !InputMap.has_action(action):
		return
	
	#If we want to change keybind change text to awaiting input
	if toggled_on:
		text = "Awaiting Input!"
		return
	#if our index map is greater or equal to the size of the list of actions, that means one of our possible options is unassigned
	if actionEventIndex >= InputMap.action_get_events(action).size():
		text = "Unassigned"
		return
	
	var input = InputMap.action_get_events(action)
	if input is InputEventJoypadButton:
		#if we have a defined text to match the given button, fetch that text
		if CONTROLLER_LABELS.has(input.button_index):
			text = CONTROLLER_LABELS.get(input.button_index)
		#if not we use filler text where we display raw button text as string
		else:
			text = "Button " + str(input.button_index)
	elif InputEventKey:
		if input.physical_keycode != 0: #checks if button inputted is a physical key
			text = OS.get_keycode_string(input.physical_keycode)
		else:
			text = OS.get_keycode_string(input.keycode)

#method for handling inputs other than using inputmap or something idk
func _unhandled_input(event: InputEvent) -> void:
	if !InputMap.has_action(action) or !is_pressed():
		return
	
	#button pressed is a valid keyboard key or controller button
	if event.is_pressed() and (event is InputEventKey or event is InputEventJoypadButton):
		var actionEventsList = InputMap.action_get_events(action)
		#checking if actionEventIndex is within the list, if so, clear item to be replaced
		#only time it wouldnt be is if we are extending action event size or something
		if actionEventIndex < actionEventsList.size():
			InputMap.action_erase_event(action, actionEventsList[actionEventIndex])
			
		InputMap.action_add_event(action, event)
		actionEventIndex = InputMap.action_get_events(action).size() -1
		button_pressed = false
		release_focus()

#if event is from mouse button then cancel
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		button_pressed = false
		release_focus()
