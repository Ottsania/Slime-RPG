extends Area2D

# NOT IN USE!
var reload = true

#func throw():
	#const POTION = preload("res://potion_01.tscn")
	#var new_potion = POTION.instantiate()
	#new_potion.global_position = %ThrowingPoint.global_position
	#new_potion.global_rotation = %ThrowingPoint.global_rotation
	#%ThrowingPoint.add_child(new_potion)

func _physics_process(delta):
	look_at(get_global_mouse_position())
	

func _input(event):
	if Input.is_action_just_pressed("left_click"):
		if reload == true:
			#throw()
			$Pivot/Sprite2D.position.x += 1000
			reload = false
			await get_tree(). create_timer(3.0). timeout
			$Pivot/Sprite2D.position.x -= 1000
			reload = true

# NOT IN USE!
