extends Node
class_name State

@warning_ignore("unused_signal")
signal transition

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass

func _on_next_transitions() -> void:
	pass

func enter() -> void:
	pass

func exit() -> void:
	pass
