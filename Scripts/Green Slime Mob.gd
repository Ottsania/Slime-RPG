extends CharacterBody2D

var health := 10 # Slimes health
var attacking := false # If the slime is currently doing its attack
var speed := 30.0 # The slimes speed, changes during its attack
var in_combat := false # If the slime is chasing the player
var new_slime_check = true # not fully sure tbh
var axe_check := false # If the slime has been very recently hurt by an axe swing
var out_of_time := false # If it is too late to start an attack
var slime_turn := false # If it is the slimes turn
var player_check := false # If a player is within the slimes chase range

var baited: bool = false
var eaten: bool = false

var attacked: bool = false

var element: String = "slime"


@onready var player = get_node("/root/Main/Player")


func _ready():
	pass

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
	
	if in_combat && !player_check && !eaten: # if the player escapes the slimes chase range
		in_combat = false                    # whilst not being eaten by a worm
		Glo.slime_count -= 1
	
	
	# If it is the player or slimes turn, and they have seen the player...
	if (Glo.phase == "player" || Glo.phase == "slime") && in_combat && !eaten:
		# Travel directly towards the player
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()
		if !attacking: $"Green Slime".play("jump") # Jumping animation if chasing the player...
	else: if !attacking && !eaten: $"Green Slime".play("idle") # Idle animation if not (unless doing an attack)
	
	# If it is the slimes turn, they see the player and there is time to do a full attack...
	if Glo.phase == "slime" && !out_of_time && in_combat && !eaten:
		# Check if the player is in the detection box...
		var overlapping_bodies = $DetectionBox.get_overlapping_bodies()
		for body in overlapping_bodies:
			if body.has_method("player"):
				if attacking == false: # and the slime is not already attacking...
					attacking = true
					$"Green Slime".play("attack") # then attack
					speed = 15.0 # First slowing down an jumping into the air
					$Hitbox.disabled = true
					await get_tree().create_timer(1.2).timeout
					$Hurtbox/CollisionShape2D.disabled = false 
					speed = 0.0 # then landing and damaging the player if they are nearby
					$Hitbox.disabled = false 
					await get_tree().create_timer(0.4).timeout
					$Hurtbox/CollisionShape2D.disabled = true
					await get_tree().create_timer(0.4).timeout
					speed = 30.0 # then getting back up and beginning to chase the player again
					attacking = false 
	
	# If the player is in the hurtbox during the attack, they take damage
	var overlapping_enemies = $Hurtbox.get_overlapping_bodies()
	for enemy in overlapping_enemies:
		if enemy.has_method("player"):
			if !attacked:
				attacked = true
				enemy.take_damage(5, "slime")
	
	if Glo.phase != "slime":
		slime_turn = false
		out_of_time = false

	if Glo.phase == "paused":
		axe_check = false
	
	if Glo.phase == "slime":
		if !slime_turn:
			slime_turn_start()

	if Glo.phase == "paused" && !attacking && !eaten:
		$"Green Slime".play("paused")

func take_damage(damage, source):
	if Glo.phase == "player":
		$HealthBar.show()
		if player_check:
			$Sightbox/CollisionShape2D.set_deferred("disabled", true)
			if !in_combat:
				in_combat = true
				if new_slime_check:
					new_slime_check = false
					if !Glo.in_combat:
						Glo.first_strike = true
					Glo.slime_count += 1
	
		if source == "firebolt":
			health -= damage
			
			if element == "fire slime":
				if $ElementBar.value < 100:
					$ElementBar.value += 25
					if $ElementBar.value >= 100:
						$ElementBar.value = 0
						$ElementBar.visible = false
						element = "slime"
						fire_slime_spawn()
						
			elif element == "slime":
				$ElementBar.visible = true
				$ElementBar.value = 25
				$ElementBar.get("theme_override_styles/fill").bg_color = Color.LIGHT_CORAL
				element = "fire slime"
			

		if source == "axe":
			if !axe_check:
				if element == "frozen":
					pass
				else:
					axe_check = true
					health -= damage
					await get_tree().create_timer(1).timeout
					axe_check = false
	
	if health <= 0:
		Glo.slime_count -= 1
		if baited:
			Glo.worm_count -= 1
		queue_free()

func _on_sightbox_body_entered(body):
	if body.has_method("player") && player_check:
		$Sightbox/CollisionShape2D.set_deferred("disabled", true)
		in_combat = true
		$HealthBar.show()
		if new_slime_check:
			new_slime_check = false
			Glo.slime_count += 1

# Determines when the slime should not start an attack, to make sure the attacks are finished
# by the start of the players turn
func slime_turn_start():
	slime_turn = true
	attacked = false
	await get_tree().create_timer(3.8).timeout
	out_of_time = true

# Used to determine when the player leaves the slimes chase range
func _on_searchbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_check = true

func _on_searchbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_check = false
		$Sightbox/CollisionShape2D.set_deferred("disabled",false)
		new_slime_check = true

func worm_baited():
	baited = true
	$HealthBar.show()
	if player_check:
		$Sightbox/CollisionShape2D.set_deferred("disabled", true)
		if !in_combat:
			in_combat = true
			if new_slime_check:
				new_slime_check = false
				Glo.slime_count += 1

func worm_eaten():
	eaten = true
	#$Hitbox.set_deferred("disabled",true)
	set_collision_layer_value(2,0)
	set_collision_layer_value(8,1)
	$DamageTimer.start(1)
	$"Green Slime".play("invisible")
	$HealthBar.show()
	$Sightbox/CollisionShape2D.set_deferred("disabled", true)
	Glo.slime_count -= 1
	if new_slime_check:
		new_slime_check = false
		Glo.slime_count += 1

#func _on_damage_timer_timeout() -> void:
#	if health > 0:
#		health -= 2
#	if health <= 0:
#		$HealthBar.hide()

func worm_burrowed():
	if health <= 0:
		queue_free()
	else:
		eaten = false
		$DamageTimer.stop()
		$Hitbox.disabled = false
		Glo.slime_count += 1


func _on_damage_timer_timeout() -> void:
	if health > 0:
		health -= 2
	if health <= 0:
		$HealthBar.hide()

func fire_slime_spawn():
	pass
	
	# summon a fire slime friendly to the player
