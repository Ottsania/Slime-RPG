extends CharacterBody2D

var speed = 50
var reload = true
var test = true

func _ready():
	$PlayerAnimation.front_idle()

func _physics_process(delta):
	if Input.is_action_just_pressed("left_click"):
		if test == true:
			speed = 0
			await get_tree().create_timer(0.8).timeout
			speed = 50
			test = false
			await get_tree().create_timer(2.2).timeout
			test = true
		
	else:
		

		var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
		velocity = direction * speed
		move_and_slide()
	
		if direction.x > 0 && speed == 50:
			$PlayerAnimation.side_walk()
			$PlayerAnimation.flip_h = false
	
		if direction.x < 0 && speed == 50:
			$PlayerAnimation.side_walk()
			$PlayerAnimation.flip_h = true
	
		if direction.y > 0 && direction.x == 0 && speed == 50:
			$PlayerAnimation.front_walk()
	
		if direction.y < 0 && direction.x == 0 && speed == 50:
			$PlayerAnimation.back_walk()
		
func _input(event):
	
	if Input.is_action_just_pressed("left_click"):
		if reload == true:
			if abs(get_global_mouse_position().x - position.x) < 50:
				if (get_global_mouse_position().y - position.y > 0):
					$PlayerAnimation.front_attack()
				else:
					$PlayerAnimation.back_attack()
			
			else:
				if (get_global_mouse_position().x - position.x) < 0:
					$PlayerAnimation.flip_h = true
					$PlayerAnimation.side_attack()
				else:
					$PlayerAnimation.flip_h = false
					$PlayerAnimation.side_attack()
			reload = false
			await get_tree(). create_timer(3.0). timeout
			reload = true
		
		
	if Input.is_action_just_released("move_left") && speed == 50 || Input.is_action_just_released("move_right") && speed == 50:
			$PlayerAnimation.side_idle()
		
	if Input.is_action_just_released("move_down") && speed == 50:
		$PlayerAnimation.front_idle()
		
	if Input.is_action_just_released("move_up") && speed == 50:
		$PlayerAnimation.back_idle()
	
	
