extends Node

#stuff
var player_turn: bool = false
var player_selection: bool = true
var slime_selection: bool = false
var worm_selection: bool = false
var cactus_selection: bool = false
var fire_selection: bool = false

#worm stuff
var bait_cooldown: bool = false
var worm_skip: bool = false

#speedrun timers
var gametime: float
var realtime: float

#turn order stuff
var player_speed: float = 60
var player_combat_speed: float = 40
var player_exploration_speed: float = 60
var slime_speed: float = 45
var slime_default_speed: float = 45
var worm_speed: float = 50
var worm_default_speed: float = 50
var cactus_speed: float = 55
var cactus_default_speed: float = 55
var fire_speed: float = 58
var fire_default_speed: float = 58

#defense spells
var blink: bool = true
var counterspell: bool = false

@export var player: Player

func _input(_event):
	if player_selection:
		if Input.is_action_just_pressed("number_1"):
			firebolt_starter()

		if Input.is_action_just_pressed("number_2"):
			axe_starter()
	
		if Input.is_action_just_pressed("number_3"):
			if !bait_cooldown:
				bait_starter()
			else:
				player_worm_starter()
	
		if Input.is_action_just_pressed("number_0"):
			explore_starter()
	
	if slime_selection || cactus_selection || fire_selection || worm_selection:
		if Input.is_action_just_pressed("number_1"):
			blink_starter()
		
		if Input.is_action_just_pressed("number_2"):
			counterspell_starter()

	if Input.is_action_just_pressed("space_bar"):
		if slime_selection:
			slime_starter()
		elif cactus_selection:
			cactus_starter()
		
		elif worm_selection:
			worm_starter()
		
		elif fire_selection:
			fire_starter()

func _on_firebolt_starter_pressed():
	firebolt_starter()

func _on_slime_starter_pressed():
	slime_starter()

func _on_axe_starter_pressed():
	axe_starter()

func _on_explore_starter_pressed() -> void:
	explore_starter()

func _on_bait_starter_pressed() -> void:
	bait_starter()

func _on_player_worm_starter_pressed() -> void:
	player_worm_starter()

func _on_worm_starter_pressed() -> void:
	worm_starter()

func _on_cactus_starter_pressed() -> void:
	cactus_starter()

func _on_fire_starter_pressed() -> void:
	fire_starter()

func _on_blink_starter_pressed() -> void:
	blink_starter()

func _on_counterspell_starter_pressed() -> void:
	counterspell_starter()

func firebolt_starter():
	if Glo.phase == "paused":
		$TurnTimer.paused = false
		$UI/Hotbar.hide()
		player_selection = false
	
	Glo.phase = "player"
	player.current_tool = "wand"
	player.sprint = false
	$TurnTimer.start(6)
	$UI/Top/TurnTracker.show()
	player_speed = player_combat_speed

func axe_starter():
	
	if Glo.phase == "paused":
		$TurnTimer.paused = false
		$UI/Hotbar.hide()
		player_selection = false
	
	Glo.phase = "player"
	player.current_tool = "axe"
	player.sprint = false
	$TurnTimer.start(6)
	$UI/Top/TurnTracker.show()
	player_speed = player_combat_speed

func bait_starter():
	if Glo.phase == "paused":
		$TurnTimer.paused = false
		$UI/Hotbar.hide()
		player_selection = false
	
	Glo.phase = "player"
	player.current_tool = "worm"
	player.sprint = false
	$TurnTimer.start(6)
	$UI/Top/TurnTracker.show()
	player_speed = player_combat_speed

func player_worm_starter():
	$TurnTimer.paused = false
	$UI/Hotbar.hide()
	player_selection = false
	
	Glo.phase = "worm"
	player.current_tool = "none"
	$TurnTimer.start(6)
	$UI/Top/TurnTracker.show()
	worm_speed = 0
	player_speed = player_combat_speed

func slime_starter():
	$TurnTimer.paused = false
	$UI/Hotbar.hide()
	Glo.phase = "slime"
	$TurnTimer.start(6)
	$UI/Top/SlimeStarter.hide()
	$UI/Top/BlinkStarter.hide()
	$UI/Top/CounterspellStarter.hide()
	slime_selection = false
	$UI/Top/TurnTracker.show()

func cactus_starter():
	$TurnTimer.paused = false
	$UI/Hotbar.hide()
	Glo.phase = "cactus"
	$TurnTimer.start(6)
	$UI/Top/CactusStarter.hide()
	$UI/Top/BlinkStarter.hide()
	$UI/Top/CounterspellStarter.hide()
	cactus_selection = false
	$UI/Top/TurnTracker.show()

func explore_starter():
	player.sprint = true
	player.current_tool = "none"
	player_speed = player_exploration_speed
	if Glo.phase == "paused":
		player_selection = false
		$UI/Hotbar.hide()
	
	else: 
		Glo.phase = "explore"
		$UI/Top/TurnTracker.hide()

func worm_starter():
	$TurnTimer.paused = false
	Glo.phase = "worm"
	
	player_turn_start()
	$TurnTimer.start(6)
	$UI/Top/WormStarter.hide()
	$UI/Top/BlinkStarter.hide()
	$UI/Top/CounterspellStarter.hide()
	worm_selection = false
	$UI/Top/TurnTracker.show()
	player_speed = player_combat_speed

func fire_starter():
	$TurnTimer.paused = false
	$UI/Hotbar.hide()
	Glo.phase = "fire"
	$TurnTimer.start(6)
	$UI/Top/FireStarter.hide()
	$UI/Top/BlinkStarter.hide()
	$UI/Top/CounterspellStarter.hide()
	fire_selection = false
	$UI/Top/TurnTracker.show()

func blink_starter():
	blink = true
	counterspell = false
	
	player.blink = true
	player.spellshield = false
	
	$UI/Top/BlinkStarter.button_pressed = true
	$UI/Top/CounterspellStarter.button_pressed = false

func counterspell_starter():
	counterspell = true
	blink = false
	
	player.spellshield = true
	player.blink = false
	
	$UI/Top/CounterspellStarter.button_pressed = true
	$UI/Top/BlinkStarter.button_pressed = false


func player_turn_start():
	$TurnTimer.paused = false
	$TurnTimer.start(6)
	$UI/Hotbar.hide()
	
	$UI/Top/WormStarter.hide()
	$UI/Top/FireStarter.hide()
	$UI/Top/BlinkStarter.hide()
	$UI/Top/CounterspellStarter.hide()

func _process(_delta):
	#game info
	$UI/Top/Stats/Phase.text = Glo.phase
	$UI/Top/Stats/Tool.text = player.current_tool
	$UI/Top/Stats/Slime.text = str(Glo.slime_count)
	$UI/Top/Stats/Worm.text = str(Glo.worm_count)
	$UI/Top/Stats/Cactus.text = str(Glo.cactus_count)
	$UI/Top/Stats/Fire.text = str(Glo.fire_count)
	
	$UI/Top/Stats/PlayerSpeed.text = str(player_speed)
	$UI/Top/Stats/SlimeSpeed.text = str(slime_speed)
	$UI/Top/Stats/WormSpeed.text = str(worm_speed)
	$UI/Top/Stats/CactusSpeed.text = str(cactus_speed)
	$UI/Top/Stats/FireSpeed.text = str(fire_speed)
	
	
	#error messages
	if Glo.slime_count < 0:
		print("slime count error")
	
	if Glo.worm_count < 0:
		print("worm count error")
	
	if Glo.fire_count < 0:
		print("fire_count_error")
	
	#displays current tool only if it is usable
	if player.current_tool == "wand":
		$Player/UI/AxeCooldown.hide()
		$Player/UI/WormCooldown.hide()
		if player.cooldown:
			$Player/UI/FireboltCooldown.hide()
		else:
			$Player/UI/FireboltCooldown.show()
	
	elif player.current_tool == "axe":
		$Player/UI/FireboltCooldown.hide()
		$Player/UI/WormCooldown.hide()
		if player.cooldown:
			$Player/UI/AxeCooldown.hide()
		else:
			$Player/UI/AxeCooldown.show()
	
	elif player.current_tool == "worm":
		$Player/UI/AxeCooldown.hide()
		$Player/UI/FireboltCooldown.hide()
		if Glo.worm_count > 0:
			$Player/UI/WormCooldown.hide()
		else:
			$Player/UI/WormCooldown.show()
	
	elif player.current_tool == "none":
		$Player/UI/AxeCooldown.hide()
		$Player/UI/FireboltCooldown.hide()
		$Player/UI/WormCooldown.hide()
	
	
	if Glo.worm_count == 0:
		$UI/Hotbar/PlayerWormStarter.hide()
		$UI/Hotbar/BaitStarter.show()
		bait_cooldown = false
	
	#turn timer code
	$UI/Top/TurnTracker.value = $TurnTimer.time_left
	$UI/Top/TurnTracker/TurnCount.text = str(int($TurnTimer.time_left))
	#$UI/Top/Checker.text = Glo.phase
	
	# if the player is not in combat, with a weapon out, and spotted by enemy
	if ($TurnTimer.paused && Glo.phase != "paused") && Glo.in_combat:
		
		print("battle start")
		Glo.phase = "paused"
		$UI/Hotbar.hide()
		player_selection = false
		$UI/Top/TurnTracker.show()
		if Glo.first_strike:
			player_speed -= 30
			Glo.first_strike = false
	
	
#	if Glo.phase == "Paused" && Glo.slime_count >= 1:
#		$TurnTimer.paused = false
#		Glo.phase = "Slime"
#		$TurnTimer.start(6)
#		$UI/SlimeStarter.hide()
#		enemy_selection = false
#		$UI/TurnTracker.show()
#		$UI/Hotbar.hide()
#		player_selection = false
#		$UI/FireboltCooldown.hide()
#		await get_tree(). create_timer(3.8). timeout
#		Glo.slime_out_of_time.emit()


	# if the player is not in combat without a weapon 
	# equipped and is spotted by enemy (or sprints in combat)
	
	
	if !Glo.in_combat: #when the last creature dies
		no_enemies_remain()
	
	if Glo.slime_count == 0:
		slime_speed = slime_default_speed
	
	if Glo.worm_count == 0:
		worm_speed = worm_default_speed
	
	if Glo.cactus_count == 0:
		cactus_speed = cactus_default_speed
	
	if Glo.fire_count == 0:
		fire_speed = fire_default_speed
	
	if Glo.phase == "paused":
		if player_speed != 0 && slime_speed != 0 && worm_speed != 0 && cactus_speed != 0 && fire_speed != 0:
			player_speed -= 1
			if Glo.slime_count >= 1:
				slime_speed -= 1
			if Glo.worm_count >= 1:
				worm_speed -= 1
			if Glo.cactus_count >= 1:
				cactus_speed -= 1
			if Glo.fire_count >= 1:
				fire_speed -= 1
	
		if player_speed == 0:
			player_selection = true
			$UI/Hotbar.show()
	
		elif slime_speed == 0 && Glo.slime_count >= 1:
			slime_selection = true
			$UI/Top/SlimeStarter.show()
			$UI/Top/BlinkStarter.show()
			$UI/Top/CounterspellStarter.show()
	
		elif worm_speed == 0 && Glo.worm_count >= 1:
			worm_selection = true
			$UI/Top/WormStarter.show()
			$UI/Top/BlinkStarter.show()
			$UI/Top/CounterspellStarter.show()
		
		elif cactus_speed == 0 && Glo.cactus_count >= 1:
			cactus_selection = true
			$UI/Top/CactusStarter.show()
			$UI/Top/BlinkStarter.show()
			$UI/Top/CounterspellStarter.show()
		
		elif fire_speed == 0 && Glo.fire_count >= 1:
			fire_selection = true
			$UI/Top/FireStarter.show()
			$UI/Top/BlinkStarter.show()
			$UI/Top/CounterspellStarter.show()
	



func _on_turn_timer_timeout():
	
	if Glo.phase == "player" && player_speed == 0:
		player_speed = player_combat_speed
	elif Glo.phase == "slime" && slime_speed == 0:
		slime_speed = slime_default_speed
	elif Glo.phase == "worm" && worm_speed == 0:
		worm_speed = worm_default_speed
	elif Glo.phase == "cactus" && cactus_speed == 0:
		cactus_speed = cactus_default_speed
	elif Glo.phase == "fire" && fire_speed == 0:
		fire_speed = fire_default_speed
	
	Glo.phase = "paused"
	player.current_tool = "none"
	
	
	#if Glo.phase == "player": 
	#	Glo.phase = "paused"
	#	$Player.current_tool = "none"
		
	#	if Glo.slime_count >= 1:
	#		$UI/Top/SlimeStarter.show()
	#		slime_selection = true
	#		worm_skip = false
		
	#	elif Glo.worm_count >= 1: #if no slimes, maybe go to worm
	#		$UI/Top/WormStarter.show()
	#		worm_selection = true

	#elif Glo.phase == "slime": 
	#	Glo.phase = "paused"
		
	#	if Glo.worm_count >= 1: # after slimes, go to worm or player
	#		worm_selection = true
	#		$UI/Top/WormStarter.show()
		
	#	else:
	#		$UI/Hotbar.show()
	#		player_selection = true
	
	#elif Glo.phase == "worm":
	#	Glo.phase = "paused"
		
	#	if worm_skip && Glo.slime_count >= 1: #if slimes were skipped by worm, go to slimes, else player
	#		$UI/Top/SlimeStarter.show()
	#		slime_selection = true
	#		worm_skip = false
		
	#	else:
	#		player_selection = true
	#		$UI/Hotbar.show()

func no_enemies_remain(): #The last enemy just died
	$TurnTimer.paused = true
	$TurnTimer.start(6)
	$UI/Top/TurnTracker.hide()
	$UI/Top/SlimeStarter.hide()
	slime_selection = false
	cactus_selection = false
	worm_selection = false
	fire_selection = false
	$UI/Hotbar.show()
	player_selection = true
	if Glo.phase != "player":
		Glo.phase = "explore"


#func no_enemies_found(): #The player tried to attack, but when their attack ended 
 # no enemies wanted to attack, returing to out of combat, is this still needed?
#	$TurnTimer.paused = true
#	$UI/Top/TurnTracker.hide()
#	$UI/Top/SlimeStarter.hide()
#	slime_selection = false
#	$UI/Hotbar.show()
#	player_selection = true
#	if Glo.phase != "player":
#		Glo.phase = "explore"


func _on_player_slime_attacked() -> void: # when you get hit by 1 or more slimes
	Glo.phase = "paused"
	$TurnTimer.stop()
	slime_speed = slime_default_speed

func _on_player_cactus_attacked() -> void: # when you take 3 hits from cactus, ending turn
	Glo.phase = "paused"
	$TurnTimer.stop()
	cactus_speed = cactus_default_speed

func _on_worm_baited() -> void: # when you toss worm bait
	$UI/Hotbar/BaitStarter.hide()
	$UI/Hotbar/PlayerWormStarter.show()
	bait_cooldown = true


func _on_idle_baited() -> void: # when you toss worm bait while idle (not moving)
	$UI/Hotbar/BaitStarter.hide()
	$UI/Hotbar/PlayerWormStarter.show()
	bait_cooldown = true

# do we need this?
#func combat_start():
#	$TurnTimer.paused = true
#	$UI/Top/SlimeStarter.hide()
#	$UI/Hotbar.hide()
#	player_selection = false
#	slime_selection = false
#	worm_selection = false
#	cactus_selection = false
#	$UI/Top/TurnTracker.show()
#	slime_speed = slime_default_speed
#	worm_speed = worm_default_speed
