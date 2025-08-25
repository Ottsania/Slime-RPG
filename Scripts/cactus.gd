extends CharacterBody2D

var health: float = 60 # cactus' health
var attacking: bool = false # If the cactus is currently doing its attack
var speed: float = 25.0 # The cactus' speed, changes during its attack
var in_combat: bool = false # If the cactus is chasing the player
var new_cactus_check: bool = true # not fully sure tbh
var axe_check: bool = false # If the cactus has been very recently hurt by an axe swing
var out_of_time: bool = false # If it is too late to start an attack
var cactus_turn: bool = false # If it is the cactus' turn
var player_check: bool = false # If a player is within the cactus' chase range

var baited: bool = false
var eaten: bool = false

var element: String = "grass"
@onready var player = get_node("/root/Main/Player")


func _ready():
	$FireTimer.paused = true

func _physics_process(_delta):
	if Glo.phase == "worm":
		$DamageTimer.paused = false
	else:
		$DamageTimer.paused = true
	
	if eaten && Glo.worm_count == 0:
		worm_burrowed()
	
	$HealthBar.value = health
	
	if baited && Glo.phase == "worm":
		baited = false
		const WORM = preload("res://Scenes/worm.tscn")
		var new_worm = WORM.instantiate()
		new_worm.global_position = global_position
		add_child(new_worm)
	
	# Label used for debugging
	#$Label.text = str(player_check)
	
	if in_combat && !player_check && !eaten: # if the player escapes the cactus' chase range
		in_combat = false                    # whilst not being eaten by a worm
		Glo.cactus_count -= 1
	
	
	# If it is the player or cactus' turn, and they have seen the player...
	if (Glo.phase == "player" || Glo.phase == "cactus") && in_combat && !eaten:
		# Travel directly towards the player
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()
		if !attacking: $AnimatedSprite2D.play("walk") # Jumping animation if chasing the player...
	else: if !attacking && !eaten: $AnimatedSprite2D.play("idle") # Idle animation if not (unless doing an attack)
	
	# If it is the cactus' turn, they see the player and there is time to do a full attack...
	if Glo.phase == "cactus" && !out_of_time && in_combat && !eaten:
		# Check if the player is in the detection box...
		var overlapping_bodies = $Detectionbox.get_overlapping_bodies()
		for body in overlapping_bodies:
			if body.has_method("player"):
				if attacking == false: # and the cactus is not already attacking...
					attacking = true
					$AnimatedSprite2D.play("attack") # then attack
					await get_tree().create_timer(0.2).timeout
					const SPINE = preload("res://Scenes/spine.tscn")
					var new_spine1 = SPINE.instantiate()
					var new_spine2 = SPINE.instantiate()
					var new_spine3 = SPINE.instantiate()
					new_spine1.position.x = $Centre/Left.position.x
					new_spine1.position.y = $Centre/Left.position.y -7.5
					new_spine1.rotation = $Centre/Left.rotation
					new_spine2.position.x = $Centre/Right.position.x
					new_spine2.position.y = $Centre/Right.position.y -6.5
					new_spine2.rotation = $Centre/Right.rotation
					new_spine3.position = $Centre/Up.position
					new_spine3.rotation = $Centre/Up.rotation
					add_child(new_spine1)
					add_child(new_spine2)
					add_child(new_spine3)
					await get_tree().create_timer(1).timeout
					attacking = false
	#				speed = 15.0 # First slowing down an jumping into the air
	#				$Hitbox.disabled = true
	#				await get_tree().create_timer(1.2).timeout
	#				$Hurtbox/CollisionShape2D.disabled = false 
	#				speed = 0.0 # then landing and damaging the player if they are nearby
	#				$Hitbox.disabled = false 
	#				await get_tree().create_timer(0.4).timeout
	#				$Hurtbox/CollisionShape2D.disabled = true
	#				await get_tree().create_timer(0.4).timeout
	#				speed = 30.0 # then getting back up and beginning to chase the player again
	#				attacking = false 

	if in_combat && !eaten && (Glo.phase == "cactus" || Glo.phase == "player"):
		if element == "burning":
			$FireTimer.paused = false
		if element != "burning":
			$FireTimer.paused = true
	else:
		$FireTimer.paused = true
	# If the player is in the hurtbox during the attack, they take damage
	#var overlapping_enemies = $Hurtbox.get_overlapping_bodies()
	#for enemy in overlapping_enemies:
	#	if enemy.has_method("player"):
	#		enemy.take_damage(5, "cactus")
	
	if Glo.phase != "cactus":
		cactus_turn = false
		out_of_time = false

	if Glo.phase == "paused":
		axe_check = false
	
	if Glo.phase == "cactus":
		if !cactus_turn:
			cactus_turn_start()

	if Glo.phase == "paused" && !attacking && !eaten:
		$AnimatedSprite2D.play("paused")

	if health <= 0:
		await get_tree().create_timer(0.001).timeout
		Glo.cactus_count -= 1
		if baited:
			# this should probably just drop the bait, as it wouldn't
			# just disappear
			Glo.worm_count -= 1
		queue_free()
	
	
func take_damage(damage, source):
	if Glo.phase == "player":
		$HealthBar.show()
		if player_check:
			$Sightbox/CollisionShape2D.set_deferred("disabled", true)
			if !in_combat:
				in_combat = true
				if new_cactus_check:
					new_cactus_check = false
					if !Glo.in_combat:
						Glo.first_strike = true
					Glo.cactus_count += 1
	
		if source == "firebolt":
			health -= damage
			
			if element == "grass fire" || element == "burning":
				if $ElementBar.value < 100:
					$ElementBar.value += 25
					if $ElementBar.value >= 100:
						$ElementBar.value = 100
						element = "burning"
						
			elif element == "grass":
				$ElementBar.visible = true
				$ElementBar.get("theme_override_styles/fill").bg_color = Color.CRIMSON
				$ElementBar.value += 50
				element = "grass fire"
		
		
		if source == "axe":
			if !axe_check:
				axe_check = true
				health -= damage
				await get_tree().create_timer(1).timeout
				axe_check = false

func _on_sightbox_body_entered(body):
	if body.has_method("player") && player_check:
		$Sightbox/CollisionShape2D.set_deferred("disabled", true)
		in_combat = true
		$HealthBar.show()
		if new_cactus_check:
			new_cactus_check = false
			Glo.cactus_count += 1

# Determines when the cactus should not start an attack, to make sure the attacks are finished
# by the start of the players turn
func cactus_turn_start():
	cactus_turn = true
	await get_tree().create_timer(3.8).timeout
	out_of_time = true

# Used to determine when the player leaves the cactus' chase range
func _on_searchbox_body_entered(_body: Node2D) -> void:
	player_check = true

func _on_searchbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_check = false
		$Sightbox/CollisionShape2D.set_deferred("disabled",false)
		new_cactus_check = true

func worm_baited():
	baited = true
	$HealthBar.show()
	if player_check:
		$Sightbox/CollisionShape2D.set_deferred("disabled", true)
		if !in_combat:
			in_combat = true
			if new_cactus_check:
				new_cactus_check = false
				Glo.cactus_count += 1

func worm_eaten():
	eaten = true
	$Hitbox.set_deferred("disabled", true)
	$DamageTimer.start(1)
	$AnimatedSprite2D.play("invisible")
	$HealthBar.show()
	$Sightbox/CollisionShape2D.set_deferred("disabled", true)
	Glo.cactus_count -= 1
	if new_cactus_check:
		new_cactus_check = false
		Glo.cactus_count += 1

func _on_damage_timer_timeout() -> void:
	if health > 0:
		health -= 2
	if health <= 0:
		$HealthBar.hide()

func worm_burrowed():
	if health <= 0:
		queue_free()
	else:
		eaten = false
		$DamageTimer.stop()
		$Hitbox.disabled = false
		Glo.cactus_count += 1


		


func _on_fire_timer_timeout() -> void:
	if $ElementBar.value <= 0:
		$ElementBar.value = 0
		$ElementBar.visible = false
		element = "grass"
	else:
		$ElementBar.value -= 20
		health -= 5
	
	
