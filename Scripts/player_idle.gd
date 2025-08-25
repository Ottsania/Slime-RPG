extends State
class_name PlayerIdle

@export var player: Player
@export var animate: AnimatedSprite2D

signal baited

func enter():
	if player.player_direction.x < 0: #left
		animate.play("side_idle")
		animate.flip_h = true
	
	elif player.player_direction.x > 0:
		animate.play("side_idle")
		animate.flip_h = false
	
	elif player.player_direction.y > 0:
		animate.play("front_idle")
	
	elif player.player_direction.y < 0:
		animate.play("back_idle")


func _on_next_transitions() -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if Glo.phase == "paused":
		transition.emit("paused")
	
	elif Input.is_action_pressed("left_click") && (Glo.phase == "player"):
			if player.current_tool == "axe":
				transition.emit("axe")
		
			elif player.current_tool == "wand" && !player.cooldown && player.mana > 4:
				transition.emit("wandbolt")
			
			elif player.current_tool == "worm" && !player.bait_cooldown:
				player.bait_cooldown = true
				baited.emit()
				const BAIT = preload("res://Scenes/worm_bait.tscn")
				var new_bait = BAIT.instantiate()
				new_bait.global_position = player.thrower_position
				new_bait.global_rotation = player.thrower_rotation
				player.add_child(new_bait)
				await get_tree().create_timer(0.8).timeout
	

	if Glo.phase != "paused":
		if direction != Vector2(0,0):
			if player.current_tool == "none":
				transition.emit("walk")
		
			elif player.current_tool == "axe":
				transition.emit("axe")
		
			elif player.current_tool == "wand":
				transition.emit("wand")
			
			elif player.current_tool == "worm":
				transition.emit("worm")
