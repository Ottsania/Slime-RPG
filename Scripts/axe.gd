extends State
class_name PlayerAxe

@export var player: Player
@export var animate: AnimatedSprite2D
@export var Slashguide: Sprite2D
@export var ChargeTimer: Timer

@export var speed: int = 50

var axe_count: int
var mouse_pos: Vector2
var charging: bool = false
var attacking: bool

func enter():
	charging = false
	attacking = false

func Physics_Update(_delta: float):
	if player.frozen:
		speed = 0
	
	if !player.frozen:
		if charging:
			if ChargeTimer.time_left < 2:
				speed = 0
			else:
				speed = 5
		else:
			speed = 50
	
	
	
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	player.velocity = direction * speed
	player.move_and_slide()
	
	if direction.x < 0: #left
		animate.play("side_walk") # will be replaced with axe_side_walk later!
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
	
	if Glo.phase == "player":
		if Input.is_action_pressed("left_click"):
			if !charging:
				axe_charging()

		if !Input.is_action_pressed("left_click"):
			
			if charging:
				axe_swing()
	
	
	mouse_pos = player.get_global_mouse_position()
	if charging:
		if mouse_pos.x < player.position.x:
			if ChargeTimer.time_left >= 4 || ChargeTimer.time_left == 0:
				Slashguide.scale = Vector2(1,1)
				Slashguide.flip_h = true
				Slashguide.position.x = -12
				
			elif ChargeTimer.time_left < 4 && ChargeTimer.time_left >= 2:
				Slashguide.scale = Vector2(2,2)
				Slashguide.flip_h = true
				Slashguide.position.x = -25
				
			elif ChargeTimer.time_left < 2:
				Slashguide.scale = Vector2(3,3)
				Slashguide.flip_h = true
				Slashguide.position.x = -49
				if ChargeTimer.time_left < 0.6:
					speed = 0
	
		elif ChargeTimer.time_left >= 4 || ChargeTimer.time_left == 0:
			Slashguide.scale = Vector2(1,1)
			Slashguide.flip_h = false
			Slashguide.position.x = 12
				
		elif ChargeTimer.time_left < 4 && ChargeTimer.time_left >= 2:
			Slashguide.scale = Vector2(2,2)
			Slashguide.flip_h = false
			Slashguide.position.x = 25
				
		elif ChargeTimer.time_left < 2:
			Slashguide.scale = Vector2(3,3)
			Slashguide.flip_h = false
			Slashguide.position.x = 51
			if ChargeTimer.time_left < 0.6:
				speed = 0



func axe_charging():
	axe_count += 1
	if !player.cooldown && player.stamina >= 3: #Axe Swinging
		charging = true
		speed = 5
		ChargeTimer.start(5)
		ChargeTimer.paused = false
		Slashguide.visible = true
	
func axe_swing():
	axe_count += 1
	if !player.cooldown && player.stamina >= 3 && charging:
		charging = false
		Slashguide.visible = false
		speed = 50
				
		if ChargeTimer.time_left >= 4 || ChargeTimer.time_left == 0:
			ChargeTimer.stop()
			player.on_cooldown(2.0)
			player.swing_size = "small"
			player.stamina -= 3
			attacking = true
				
		elif ChargeTimer.time_left < 4 && ChargeTimer.time_left >= 2:
			ChargeTimer.stop()
			player.on_cooldown(2.5)
			player.swing_size = "medium"
			player.stamina -= 5
			attacking = true
				
		elif ChargeTimer.time_left < 2:
			ChargeTimer.stop()
			player.on_cooldown(3.0)
			player.swing_size = "large"
			player.stamina -= 7
			attacking = true


func _on_next_transitions() -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	
	if Glo.phase == "paused":
		Slashguide.visible = false
		speed = 50
		ChargeTimer.stop()
		transition.emit("paused")
	
	elif player.current_tool == "wand":
		transition.emit("wand")
	
	elif player.current_tool == "worm":
		transition.emit("worm")
	
	elif player.current_tool == "none":
		transition.emit("walk")
	
	elif attacking:
		transition.emit("axeswing")
	
	elif direction == Vector2(0,0) && !charging:
		transition.emit("idle")
