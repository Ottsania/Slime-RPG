extends State
class_name PlayerPaused

@export var player: Player
@export var animate: AnimatedSprite2D

func enter():
	
	player.current_tool = "none"
	
	if player.player_direction.x < 0: #left
		animate.play("side_paused")
		animate.flip_h = true
	
	elif player.player_direction.x > 0:
		animate.play("side_paused")
		animate.flip_h = false
	
	elif player.player_direction.y > 0:
		animate.play("front_paused")
	
	elif player.player_direction.y < 0:
		animate.play("back_paused")

func _on_next_transitions() -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if Glo.phase != "paused":
		if direction == Vector2(0,0):
			transition.emit("idle")
		else:
			transition.emit("walk")
