extends State
class_name AxeSwing

@export var player: Player
@export var animate: AnimatedSprite2D

var swinging: bool = true

@export var Slash1: AnimatedSprite2D
@export var Slash2: AnimatedSprite2D
@export var Slash3: AnimatedSprite2D

@export var Hit1: CollisionPolygon2D
@export var Hit2: CollisionPolygon2D
@export var Hit3: CollisionPolygon2D
@export var Hit4: CollisionPolygon2D
@export var Hit5: CollisionPolygon2D
@export var Hit6: CollisionPolygon2D

@export var Hit1M: CollisionPolygon2D
@export var Hit2M: CollisionPolygon2D
@export var Hit3M: CollisionPolygon2D
@export var Hit4M: CollisionPolygon2D
@export var Hit5M: CollisionPolygon2D
@export var Hit6M: CollisionPolygon2D

@export var Hit1L: CollisionPolygon2D
@export var Hit2L: CollisionPolygon2D
@export var Hit3L: CollisionPolygon2D
@export var Hit4L: CollisionPolygon2D
@export var Hit5L: CollisionPolygon2D
@export var Hit6L: CollisionPolygon2D


@export var Hit1F: CollisionPolygon2D
@export var Hit2F: CollisionPolygon2D
@export var Hit3F: CollisionPolygon2D
@export var Hit4F: CollisionPolygon2D
@export var Hit5F: CollisionPolygon2D
@export var Hit6F: CollisionPolygon2D

@export var Hit1FM: CollisionPolygon2D
@export var Hit2FM: CollisionPolygon2D
@export var Hit3FM: CollisionPolygon2D
@export var Hit4FM: CollisionPolygon2D
@export var Hit5FM: CollisionPolygon2D
@export var Hit6FM: CollisionPolygon2D

@export var Hit1FL: CollisionPolygon2D
@export var Hit2FL: CollisionPolygon2D
@export var Hit3FL: CollisionPolygon2D
@export var Hit4FL: CollisionPolygon2D
@export var Hit5FL: CollisionPolygon2D
@export var Hit6FL: CollisionPolygon2D

var mouse_pos
var flipped



func enter():
	swinging = true
	
	mouse_pos = player.get_global_mouse_position()
	if mouse_pos.x < player.position.x:
		Slash1.flip_h = true
		Slash1.position.x = -12
		Slash2.flip_h = true
		Slash2.position.x = -25
		Slash3.flip_h = true
		Slash3.position.x = -49
		flipped = true
	
	else:
		Slash1.flip_h = false
		Slash1.position.x = 12
		Slash2.flip_h = false
		Slash2.position.x = 25
		Slash3.flip_h = false
		Slash3.position.x = 51
		flipped = false
	
	
	if player.swing_size == "small":
		Slash1.slash()
		
		if !flipped:
			Hit1.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1.disabled = true
			Hit2.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2.disabled = true
			Hit3.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3.disabled = true
			Hit4.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4.disabled = true
			Hit5.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5.disabled = true
			Hit6.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6.disabled = true
						
		elif flipped:
			Hit1F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1F.disabled = true
			Hit2F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2F.disabled = true
			Hit3F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3F.disabled = true
			Hit4F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4F.disabled = true
			Hit5F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5F.disabled = true
			Hit6F.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6F.disabled = true
		
	elif player.swing_size == "medium":
		Slash2.slash()
			
		if !flipped:
			Hit1M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1M.disabled = true
			Hit2M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2M.disabled = true
			Hit3M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3M.disabled = true
			Hit4M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4M.disabled = true
			Hit5M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5M.disabled = true
			Hit6M.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6M.disabled = true
			
		elif flipped:
			Hit1FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1FM.disabled = true
			Hit2FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2FM.disabled = true
			Hit3FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3FM.disabled = true
			Hit4FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4FM.disabled = true
			Hit5FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5FM.disabled = true
			Hit6FM.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6FM.disabled = true
		
	elif player.swing_size == "large":
		Slash3.slash()
		if !flipped:
			Hit1L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1L.disabled = true
			Hit2L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2L.disabled = true
			Hit3L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3L.disabled = true
			Hit4L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4L.disabled = true
			Hit5L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5L.disabled = true
			Hit6L.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6L.disabled = true
						
		elif flipped:
			Hit1FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit1FL.disabled = true
			Hit2FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit2FL.disabled = true
			Hit3FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit3FL.disabled = true
			Hit4FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit4FL.disabled = true
			Hit5FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit5FL.disabled = true
			Hit6FL.disabled = false
			await get_tree(). create_timer(0.0625). timeout
			Hit6FL.disabled = true
		
	player.swing_size = "none"
	Slash1.invisible()
	Slash2.invisible()
	Slash3.invisible()
	swinging = false

func Physics_Update(_delta: float):
	pass

func _on_next_transitions() -> void:
	if !swinging:
		var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
		if direction == Vector2(0,0):
			transition.emit("idle")
		else:
			transition.emit("axe")
		
	if Glo.phase == "paused":
		transition.emit("paused")
