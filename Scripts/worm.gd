extends State
class_name Worm

@export var player: Player
@export var animate: AnimatedSprite2D

var speed: int = 50

signal baited

func Physics_Update(_delta: float):
	if player.frozen:
		speed = 0
	else:
		speed = 50
	
	
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	player.velocity = direction * speed
	player.move_and_slide()
	
	if direction.x < 0: #left
		animate.play("side_walk")
		animate.flip_h = true
	
	elif direction.x > 0:
		animate.play("side_walk")
		animate.flip_h = false
	
	elif direction.y > 0:
		animate.play("front_walk")
	
	elif direction.y < 0:
		animate.play("back_walk")
	
	
	if direction != Vector2(0,0):
		player.player_direction = direction

func _on_next_transitions() -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if Glo.phase == "paused":
		transition.emit("paused")
	
	elif player.current_tool == "axe":
		transition.emit("axe")
	
	elif player.current_tool == "wand":
		transition.emit("wand")
	
	elif player.current_tool == "none":
		transition.emit("walk")

	if direction == Vector2(0,0):
		transition.emit("idle")
	
	if Input.is_action_just_pressed("left_click") && !player.bait_cooldown:
		player.bait_cooldown = true
		baited.emit()
		const BAIT = preload("res://Scenes/worm_bait.tscn")
		var new_bait = BAIT.instantiate()
		new_bait.global_position = player.thrower_position
		new_bait.global_rotation = player.thrower_rotation
		player.add_child(new_bait)
		await get_tree().create_timer(0.8).timeout
