extends CharacterBody2D

enum States {IDLE, RUNNING, FIREBOLT, AXE}
var state: States = States.IDLE
# make a state based machine!

var base_speed := 50
var speed := 50
var reload := true
var attacking := false
var dashable := true
var dash_range := 50
var can_reload := true
var can_reload_dash := true
var charging := false

signal slime_attacked
signal wizard_dash
signal wizard_firebolt_connector
signal wizard_axe_1_connector

func _ready():
	Glo.wizard_turn.connect(wizard_turn)

func wizard_turn():
	end_wizard_turn()
	reload = true
	dashable = true
	can_reload = false
	can_reload_dash = false
	await get_tree().create_timer(0.99).timeout
	can_reload_dash = true

	if Glo.weapon == "Fire":
		await get_tree().create_timer(2).timeout
		can_reload = true

	if Glo.weapon == "Axe":
		await get_tree().create_timer(2).timeout
		can_reload = true

func end_wizard_turn():
	await get_tree().create_timer(6).timeout
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction.x < 0:
		$WizardAnimation.side_paused()
	
	if direction.x > 0:
		$WizardAnimation.side_paused()
	
	if direction.x == 0:
		if direction.y < 0:
			$WizardAnimation.back_paused()
		else: $WizardAnimation.front_paused()



func _physics_process(delta):
	
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if Glo.phase != "Paused":
		
		if !attacking:
			if state == States.RUNNING:
			
				velocity = direction * speed
				move_and_slide()

				if direction.x > 0 && speed == 50:
					$WizardAnimation.side_walk()
					$WizardAnimation.flip_h = false

				if direction.x < 0 && speed == 50:
					$WizardAnimation.side_walk()
					$WizardAnimation.flip_h = true

				if direction.y > 0 && direction.x == 0 && speed == 50:
					$WizardAnimation.front_walk()

				if direction.y < 0 && direction.x == 0 && speed == 50:
					$WizardAnimation.back_walk()

func _input(event):
	#if Glo.phase == "Wizard":

	if Glo.phase == "Wizard" || Glo.phase == "Slime" || Glo.phase == "Explore":
		if Input.is_action_just_released("move_left") && speed == 50:
				$WizardAnimation.side_idle()
		
		if Input.is_action_just_released("move_right") && speed == 50:
			$WizardAnimation.side_idle()
			$WizardAnimation.flip_h = false
			
		if Input.is_action_just_released("move_down") && speed == 50:
			$WizardAnimation.front_idle()
			$WizardAnimation.flip_h = true
		
		if Input.is_action_just_released("move_up") && speed == 50:
			$WizardAnimation.back_idle()
		
		var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
		if Input.is_action_just_pressed("shift"):
			if Glo.mana >= 10 && dashable == true && !(direction.y == 0 && direction.x == 0):
				Glo.mana -= 10
				wizard_dash.emit()
				if direction.x < 0:
					if direction.y == 0: position.x -= dash_range
					if direction.y < 0:
						position.x -= dash_range/2
						position.y -= dash_range/2
					if direction.y > 0:
						position.x -= dash_range/2
						position.y += dash_range/2
		
				if direction.x > 0:
					if direction.y == 0: position.x += dash_range
					if direction.y < 0:
						position.x += dash_range/2
						position.y -= dash_range/2
					if direction.y > 0:
						position.x += dash_range/2
						position.y += dash_range/2
				if direction.x == 0:
					if direction.y < 0: position.y -= dash_range
					if direction.y > 0: position.y += dash_range
				dashable = false
				await get_tree().create_timer(1.0).timeout
				dashable = true

func short_attack():
	pass



func take_damage(damage, enemy):
	if Glo.phase == "Slime":
		Glo.health -= damage
		if enemy == "slime": slime_attacked.emit()

func _on_spell_thrower_wizard_firebolt():
	attacking = true
	speed = 0
	wizard_firebolt_connector.emit()
	Glo.mana -= 5
	if abs(get_global_mouse_position().x - position.x) < 50:
		if (get_global_mouse_position().y - position.y > 0):
			$WizardAnimation.front_attack()
		else:
			$WizardAnimation.back_attack()
			
	else:
		if (get_global_mouse_position().x - position.x) < 0:
			$WizardAnimation.flip_h = true
			$WizardAnimation.side_attack()
		else:
			$WizardAnimation.flip_h = false
			$WizardAnimation.side_attack()
	await get_tree(). create_timer(0.8). timeout
	speed = base_speed
	attacking = false


func _on_wooden_axe_wizard_axe_charge() -> void:
	attacking = true #Check this~ pls
	speed = 0
	$WizardAnimation.side_idle()


func _on_wooden_axe_wizard_axe_1() -> void:
	wizard_axe_1_connector.emit()
	Glo.stamina -= 3
	attacking = true
	speed = 0
	if (get_global_mouse_position().x - position.x) < 0:
		$WizardAnimation.flip_h = true
		$WizardAnimation.side_attack()
	else:
		$WizardAnimation.flip_h = false
		$WizardAnimation.side_attack()
						
	await get_tree(). create_timer(0.8). timeout
	speed = base_speed
	attacking = false

func _on_wooden_axe_wizard_axe_2() -> void:
	if (get_global_mouse_position().x - position.x) < 0:
		$WizardAnimation.flip_h = true
		$WizardAnimation.side_attack_mid()
	else:
		$WizardAnimation.flip_h = false
		$WizardAnimation.side_attack_mid()
				
	await get_tree(). create_timer(1.5). timeout
	speed = base_speed
	attacking = false

func _on_wooden_axe_wizard_axe_3() -> void:
	if (get_global_mouse_position().x - position.x) < 0:
		$WizardAnimation.flip_h = true
		$WizardAnimation.side_attack_mid()
	else:
		$WizardAnimation.flip_h = false
		$WizardAnimation.side_attack_mid()
				
	await get_tree(). create_timer(2). timeout
	speed = base_speed
	attacking = false
	reload = true
	#Remember to add what happens when time runs out.

func wizard():
	pass
