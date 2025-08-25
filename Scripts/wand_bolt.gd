extends State
class_name WandBolt

@export var player: Player

var attack

func enter():
	player.on_cooldown(3.0)
	player.mana -= 5
	attack = true
	const SPELL = preload("res://Scenes/firebolt.tscn")
	var new_spell = SPELL.instantiate()
	new_spell.global_position = player.thrower_position
	new_spell.global_rotation = player.thrower_rotation
	player.add_child(new_spell)
	await get_tree().create_timer(0.8).timeout
	attack = false


func _on_next_transitions() -> void:
	if !attack:
		var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
		if direction == Vector2(0,0):
			transition.emit("idle")
		else:
			transition.emit("wand")
