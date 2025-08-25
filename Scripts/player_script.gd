extends CharacterBody2D
class_name Player

var dash_range: float = 50.0
var dashable: bool = true

var health: float = 25
var mana: int = 100
var stamina: float = 10

var player_direction: Vector2
var current_tool = "none"

var thrower_position: Vector2
var thrower_rotation: float

var cooldown: float = false
var bait_cooldown: float = false

var sprint: bool = true

var freezing: int = 0
var frozen :bool = false

var swing_size: String = "none"
var mouse_pos: Vector2
var charging: bool

var damage_count: int = 0

var spell_shielding: bool = false

var sprite_cooldown: bool = false
var field_cooldown: bool = false

var blink: bool = true
var spellshield: bool = false

var invulnerable: bool = false

var element: String = "none"

signal slime_attacked
signal cactus_attacked


func _process(_delta: float) -> void:
	
	if Glo.worm_count == 0:
		bait_cooldown = false
	
	$UI/StaminaBar.value = stamina
	$UI/StaminaBar/StaminaCount.text = str(int(stamina))
	$UI/HealthBar.value = health
	$UI/HealthBar/HealthCount.text = str(int(health))
	$UI/ManaBar.value = mana
	$UI/ManaBar/ManaCount.text = str(mana)
	
	if $ChargeTimer.time_left < 0.5:
		$ChargeTimer.paused = true
	
	if Glo.phase != "paused": #stamina regenerates automatically when the game is unpaused,
		if stamina < 10: # and is faster while not in combat
			if Glo.phase == "explore": 
				stamina += 0.02
			else: 
				stamina += 0.01
	
	if Glo.phase != "paused":
		if dashable:
			$UI/Dash.show()
		else:
			$UI/Dash.hide()
	
	
	$Marker2D.look_at(get_global_mouse_position())
	thrower_position = $Marker2D/Thrower.global_position
	thrower_rotation = $Marker2D/Thrower.global_rotation

	if Glo.phase == "paused":
		damage_count = 0
		$SpellShield2/AnimatedSprite2D.visible = false
		$SpellShield2/CollisionShape2D.set_deferred("disabled", true)
	
	if mana > 100:
		mana = 100
	



func _input(_event): 
	
	
	# Dash code, maybe shorten in future
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if Input.is_action_just_pressed("shift"):
		if mana >= 10 && dashable == true && Glo.phase != "paused" && !spell_shielding:
			if blink || Glo.phase == "player" || Glo.phase == "explore":
				mana -= 10
				dashable = false
				const DASH = preload("res://Scenes/dash_effect.tscn")
				var new_dash = DASH.instantiate()
				new_dash.global_position.x = global_position.x
				new_dash.global_position.y = (global_position.y - 10)
				add_child(new_dash)
				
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
					if direction.y == 0:
						$PlayerAnimation.play("invisible")
						invulnerable = true
						frozen = true
						await get_tree().create_timer(0.4).timeout
						invulnerable = false
						if direction.y == 0 && direction.x == 0:
							$PlayerAnimation.play("front_idle")
						frozen = false
						await get_tree().create_timer(0.6).timeout
						dashable = true
				
				await get_tree().create_timer(1.0).timeout
				dashable = true
			
			elif spellshield && Glo.phase != "player" && Glo.phase != "explore":
				spell_shield()
				mana -= 10
				dashable = false
				await get_tree().create_timer(1.0).timeout
				dashable = true
	
		elif spell_shielding && mana >= 10:
			mana -= 10
			counterspell()

func take_damage(damage, enemy):
	if enemy == "fire" && !sprite_cooldown && !invulnerable:
		sprite_cooldown = true
		if field_cooldown:
			health -= (damage / 2)
		else:
			health -= damage
		await get_tree().create_timer(0.49).timeout
		sprite_cooldown = false
	
	if enemy == "fire_field" && !field_cooldown && !sprite_cooldown && !invulnerable:
		field_cooldown = true
		health -= damage
		await get_tree().create_timer(0.49).timeout
		field_cooldown = false
	
	
	if enemy == "slime" && Glo.phase == "slime" && !invulnerable:
		health -= damage
		if damage_count == 0:
			damage_count = 1
			await get_tree().create_timer(0.1).timeout
			slime_attacked.emit()
	if enemy == "spine" && Glo.phase == "cactus" && !invulnerable:
		health -= damage
		damage_count += 1
		if damage_count >= 3:
			cactus_attacked.emit()
			print("check")
	


func player():
	pass # for enemy detection

#func start_timer(time):
#	$Cooldown.start(time)
#	$Cooldown.paused = false

func on_cooldown(time: float):
	if !cooldown:
		cooldown = true
		await get_tree().create_timer(time).timeout
		cooldown = false
	else: print("too many cooldowns error")

func spell_shield():
	spell_shielding = true
	$SpellShield/AnimatedSprite2D.visible = true
	$SpellShield/CollisionShape2D.disabled = false
	await get_tree().create_timer(0.2).timeout
	spell_shielding = false
	$SpellShield/AnimatedSprite2D.visible = false
	$SpellShield/CollisionShape2D.set_deferred("disabled", true)

func counterspell():
	
	const COUNTERSPELL = preload("res://Scenes/counterspell.tscn")
	var new_counterspell = COUNTERSPELL.instantiate()
	#new_counterspell.global_position = global_position
	add_child(new_counterspell)
	
	$SpellShield/AnimatedSprite2D.visible = false
	$SpellShield/CollisionShape2D.set_deferred("disabled", true)
	#spell_absorb = true
	
	#$SpellShield2/AnimatedSprite2D.visible = true
	#$SpellShield2/CollisionShape2D.disabled = false
	##$SpellShield2/AnimatedSprite2D.scale.x = 3.5
	##$SpellShield2/CollisionShape2D.scale.x = 5
	##$SpellShield2/AnimatedSprite2D.scale.y = 3.5
	##$SpellShield2/CollisionShape2D.scale.y = 5
	#await get_tree().create_timer(1).timeout
	#shield_speed = 0
	#spell_absorb = false
	#$SpellShield2/AnimatedSprite2D.visible = false
	#$SpellShield2/CollisionShape2D.set_deferred("disabled", true)
	#$SpellShield2/AnimatedSprite2D.scale.x = 0.7
	#$SpellShield2/CollisionShape2D.scale.x = 1
	#$SpellShield2/AnimatedSprite2D.scale.y = 0.7
	#$SpellShield2/CollisionShape2D.scale.y = 1
	
		#enlarging shield that moves with the player
		#this part needs to be in physics process
	#if spell_absorb && Glo.phase != "paused":
		#
		#shield_speed += delta * 1
#
		#$SpellShield2/AnimatedSprite2D.scale.x = lerp(0.7, 3.5, shield_speed)
		#$SpellShield2/CollisionShape2D.scale.x = lerp(1, 5, shield_speed)
		#$SpellShield2/AnimatedSprite2D.scale.y = lerp(0.7, 3.5, shield_speed)
		#$SpellShield2/CollisionShape2D.scale.y = lerp(1, 5, shield_speed)
	
