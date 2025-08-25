extends CharacterBody2D

var health: float = 20 # fires health
var attacking := false # If the fire is currently doing its attack
var speed := 80.0 # The fires speed, changes during its attack
var in_combat := false # If the fire is chasing the player
var new_fire_check = true # not fully sure tbh
var axe_check := false # If the fire has been very recently hurt by an axe swing
var out_of_time := false # If it is too late to start an attack
var fire_turn := false # If it is the fires turn
var player_check := false # If a player is within the fires chase range


var direction
var player_direction
var player_rotation

#var baited: bool = false
#var eaten: bool = false

var attacked: bool = false

@onready var player = get_node("/root/Main/Player")


#notes

# make the fire turn around faster the further they are from the player,
# also maybe have them slow down when further away for faster turning,
# probably using multiple area2d's



func _ready():
	pass

func _physics_process(delta):
	$HealthBar.value = int(health)
	
	# Label used for debugging
	#$Label.text = str(player_check)
	
	#var direction = global_position.direction_to(player.global_position)
	
	direction = Vector2.LEFT.rotated(rotation)
	player_direction = global_position.direction_to(player.global_position)
	
	
	
	if Glo.phase == "fire" && !(direction.x == 0 && direction.y == 0):
		$FireTimer.paused = false
		#speed += 0.2
	else:
		#if Glo.phase == "paused" || !in_combat:
		$FireTimer.paused = true
		#speed = 20
	
	if in_combat && !player_check: # if the player escapes the fires chase range
		in_combat = false                    # whilst not being eaten by a worm
		Glo.fire_count -= 1
	
	#if in_combat && (Glo.phase != "paused" && Glo.phase != "fire"):
		#$FireTimer.paused = false
	
	# If it is the player or fires turn, and they have seen the player...
	if Glo.phase == "fire" && in_combat:
		
		# Travel directly towards the player
		#velocity = direction * speed
		
		
		
		
		position += direction * speed * delta
		move_and_slide()
		
		
		if !attacking: $AnimatedSprite2D.play("chasing") # Jumping animation if chasing the player...
	else: if !attacking: $AnimatedSprite2D.play("idle") # Idle animation if not (unless doing an attack)
	
	# If it is the fires turn, they see the player and there is time to do a full attack...
	if Glo.phase == "fire" && !out_of_time && in_combat:
		# Check if the player is in the detection box...
		pass
		#var overlapping_bodies = $DetectionBox.get_overlapping_bodies()
		#for body in overlapping_bodies:
			#if body.has_method("player"):
				#pass
				# attack / damage code goes here ~
				
				
				#if attacking == false: # and the fire is not already attacking...
					#attacking = true
					#$"Green fire".play("attack") # then attack
					#speed = 15.0 # First slowing down an jumping into the air
					#$Hitbox.disabled = true
					#await get_tree().create_timer(1.2).timeout
					#$Hurtbox/CollisionShape2D.disabled = false 
					#speed = 0.0 # then landing and damaging the player if they are nearby
					#$Hitbox.disabled = false 
					#await get_tree().create_timer(0.4).timeout
					#$Hurtbox/CollisionShape2D.disabled = true
					#await get_tree().create_timer(0.4).timeout
					#speed = 30.0 # then getting back up and beginning to chase the player again
					#attacking = false 
	
	# If the player is in the hurtbox during the attack, they take damage
	var overlapping_enemies = $Hurtbox.get_overlapping_bodies()
	for enemy in overlapping_enemies:
		if enemy.has_method("player") && Glo.phase != "paused":
			if !attacked:
				attacked = true
				enemy.take_damage(2.5, "fire")
				await get_tree().create_timer(0.5).timeout
				attacked = false
	
	if Glo.phase != "fire":
		fire_turn = false
		out_of_time = false

	if Glo.phase == "paused":
		axe_check = false
	
	if Glo.phase == "fire":
		if !fire_turn:
			fire_turn_start()

	if Glo.phase == "paused" && !attacking:
		$AnimatedSprite2D.pause()
	else: 
		$AnimatedSprite2D.play()

func take_damage(damage, source):
	if Glo.phase == "player":
		$HealthBar.show()
		if player_check:
			$Sightbox/CollisionShape2D.set_deferred("disabled", true)
			if !in_combat:
				in_combat = true
				if new_fire_check:
					new_fire_check = false
					if !Glo.in_combat:
						Glo.first_strike = true
					Glo.fire_count += 1
	
		if source == "firebolt":
			health += damage + Glo.firebolt_chain
			if health >= 20:
				health = 20


		if source == "axe":
			if !axe_check:
				axe_check = true
				health -= (damage / 2)
				if health <= 0:
					Glo.fire_count -= 1
					queue_free()
				else:
					await get_tree().create_timer(1).timeout
					axe_check = false


func _on_sightbox_body_entered(body):
	if body.has_method("player") && player_check:
		$Sightbox/CollisionShape2D.set_deferred("disabled", true)
		in_combat = true
		$HealthBar.show()
		if new_fire_check:
			new_fire_check = false
			Glo.fire_count += 1

# Determines when the fire should not start an attack, to make sure the attacks are finished
# by the start of the players turn
func fire_turn_start():
	fire_turn = true
	attacked = false
	await get_tree().create_timer(3.8).timeout
	out_of_time = true

# Used to determine when the player leaves the fires chase range
func _on_searchbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_check = true

func _on_searchbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_check = false
		$Sightbox/CollisionShape2D.set_deferred("disabled",false)
		new_fire_check = true

func _on_fire_timer_timeout() -> void:
	const FIRE = preload("res://Scenes/fire_field.tscn")
	var new_fire = FIRE.instantiate()
	new_fire.global_position = global_position
	add_child(new_fire)
	
	#if Glo.phase != "fire":
	#	speed += 1


func _on_rotate_timer_timeout() -> void:
	#player_direction = get_angle_to(player.global_position)
	#print(get_angle_to(player.global_position))
	
	if Glo.phase == "fire":
		rotate(-((get_angle_to(player.global_position))/40))
	#if rotation < player_direction:
	#	rotation += 1
	#else: 
	#	if rotation > player_direction:
	#		rotation -= 1
	
	
	#rotate(direction)
	
	#if direction.x > get_angle_to(player.global_position):
	#	rotation_degrees -= 3
	#	print("down")
	#else:
	#	if direction.x < get_angle_to(player.global_position):
	#		rotation_degrees += 3
	#		print("up")
