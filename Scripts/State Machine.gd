extends Node
class_name StateMachine

@export var initial_state : State

var states : Dictionary = {}
var current_state : State
var current_state_name : String

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transition.connect(transition_to)

	if initial_state:
		initial_state.enter()
		current_state = initial_state
		current_state_name = current_state.name.to_lower()
		print("Current State: ", current_state_name)

func _process(delta : float) -> void:
	if current_state:
		current_state.Update(delta)

func _physics_process(delta : float) -> void:
	if current_state:
		current_state.Physics_Update(delta)
		current_state._on_next_transitions()

func transition_to(state_name : String) -> void:
	if state_name == current_state.name.to_lower():
		return
	
	var new_state = states.get(state_name.to_lower())
	
	if !new_state:
		return
	
	if current_state:
		current_state.exit()
	
	new_state.enter()
	
	current_state = new_state
	current_state_name = current_state.name.to_lower()
	print("Current State: ", current_state_name)
