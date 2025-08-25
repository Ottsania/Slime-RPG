extends Area2D

var reload := true
var can_reload := true

signal wizard_firebolt

func _ready():
	Glo.wizard_turn.connect(wizard_turn)
	visible = true

func wizard_turn():
	await get_tree().create_timer(0.01).timeout
	$Pivot/Staff.firebolt()
	if Glo.weapon == "Fire" && Glo.phase == "Wizard":
		$Pivot/Staff.firebolt()
		reload = true
		can_reload = false
		await get_tree().create_timer(2.99).timeout
		can_reload = true





#func throw():

	#const SPELL = preload("res://firebolt.tscn")
	#var new_spell = SPELL.instantiate()
	#new_spell.global_position = %ThrowingPoint.global_position
	#new_spell.global_rotation = %ThrowingPoint.global_rotation
	#%ThrowingPoint.add_child(new_spell)

func _physics_process(delta):
	if Glo.weapon == "Fire" && Glo.phase == "Wizard" && reload:
			look_at(get_global_mouse_position())
			$Pivot/Staff.firebolt()
	else:
		$Pivot/Staff.invisible()


func _input(event):
	if Glo.weapon == "Fire" && Glo.phase == "Wizard":
		if Input.is_action_just_pressed("left_click"):
			if reload == true:
				if Glo.mana >= 5:
					#throw()
					wizard_firebolt.emit()
					#$Pivot/Staff.firebolt() Plays the staff animation
					$Pivot/Staff.invisible()
					reload = false
					await get_tree(). create_timer(3.0). timeout
					if can_reload:
						if Glo.phase == "Wizard":
							$Pivot/Staff.firebolt()
						reload = true
