extends Area2D

var reload := true
var can_reload := true
var mouse_pos
var attacking := false
var flipped := false
var charging := false
var swing := "None"

signal wizard_axe_charge
signal wizard_axe_1 
signal wizard_axe_2 #unused
signal wizard_axe_3 #unsued

@onready var player = get_node("/root/Main/Wizard")

func _ready():
	Glo.wizard_turn.connect(wizard_turn)
	visible = true

func wizard_turn():
	await get_tree().create_timer(0.01).timeout
	if Glo.weapon == "Axe":
		reload = true
		can_reload = false
		await get_tree().create_timer(1.98).timeout
		can_reload = true

func _physics_process(delta):
	#$TestLabel.text = str(int($ChargeTimer.time_left))
	#$TestLabel.text = swing
	if $ChargeTimer.time_left < 0.5:
		$ChargeTimer.paused = true
	
	if Glo.weapon == "Axe" && Glo.phase == "Wizard" && attacking == false:
		mouse_pos = get_global_mouse_position()
		if mouse_pos.x < player.position.x:
			$Pivot/AxeStatic.flip_h = true
			$Pivot/AxeStatic.position.x = -16
			$Pivot/AxeStatic/SlashAnimation.flip_h = true
			$Pivot/AxeStatic/SlashAnimation.position.x = -16
			$Pivot/AxeStatic/SlashAnimation2.flip_h = true
			$Pivot/AxeStatic/SlashAnimation2.position.x = -29
			$Pivot/AxeStatic/SlashAnimation3.flip_h = true
			$Pivot/AxeStatic/SlashAnimation3.position.x = -50
			flipped = true
			
			if charging:
				if $ChargeTimer.time_left >= 4 || $ChargeTimer.time_left == 0:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(1,1)
					$Pivot/AxeStatic/SlashGuide.flip_h = true
					$Pivot/AxeStatic/SlashGuide.position.x = -16
				
				if $ChargeTimer.time_left < 4 && $ChargeTimer.time_left >= 2:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(2,2)
					$Pivot/AxeStatic/SlashGuide.flip_h = true
					$Pivot/AxeStatic/SlashGuide.position.x = -29
				
				if $ChargeTimer.time_left < 2:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(3,3)
					$Pivot/AxeStatic/SlashGuide.flip_h = true
					$Pivot/AxeStatic/SlashGuide.position.x = -50
		
		if mouse_pos.x >= player.position.x:
			$Pivot/AxeStatic.flip_h = false
			$Pivot/AxeStatic.position.x = 16
			$Pivot/AxeStatic/SlashAnimation.flip_h = false
			$Pivot/AxeStatic/SlashAnimation.position.x = 16
			$Pivot/AxeStatic/SlashAnimation2.flip_h = false
			$Pivot/AxeStatic/SlashAnimation2.position.x = 29
			$Pivot/AxeStatic/SlashAnimation3.flip_h = false
			$Pivot/AxeStatic/SlashAnimation3.position.x = 50
			flipped = false
			
			if charging:
				if $ChargeTimer.time_left >= 4 || $ChargeTimer.time_left == 0:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(1,1)
					$Pivot/AxeStatic/SlashGuide.flip_h = false
					$Pivot/AxeStatic/SlashGuide.position.x = 16
				
				if $ChargeTimer.time_left < 4 && $ChargeTimer.time_left >= 2:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(2,2)
					$Pivot/AxeStatic/SlashGuide.flip_h = false
					$Pivot/AxeStatic/SlashGuide.position.x = 29
				
				if $ChargeTimer.time_left < 2:
					$Pivot/AxeStatic/SlashGuide.scale = Vector2(3,3)
					$Pivot/AxeStatic/SlashGuide.flip_h = false
					$Pivot/AxeStatic/SlashGuide.position.x = 50
	
	if Glo.weapon == "Axe" && Glo.phase == "Wizard" && reload:
		$Pivot/AxeStatic.default()
	else:
		$Pivot/AxeStatic.hidden()


func _input(event):
	if Glo.weapon == "Axe" && Glo.phase == "Wizard":
		if Input.is_action_just_pressed("left_click") && Glo.weapon == "Axe":
			if reload == true && Glo.stamina >= 3: #Axe Swinging
				charging = true
				$ChargeTimer.start(5)
				$ChargeTimer.paused = false
				wizard_axe_charge.emit()
				$Pivot/AxeStatic/SlashGuide.visible = true
				
				
		if Input.is_action_just_released("left_click") && Glo.stamina >= 3:
			if reload && charging:
				$Pivot/AxeStatic/SlashGuide.visible = false
				charging = false
				reload = false
				attacking = true
				#throw() ???
				wizard_axe_1.emit()
				
				if $ChargeTimer.time_left >= 4 || $ChargeTimer.time_left == 0:
					$ChargeTimer.stop()
					swing = "Small"
					$Pivot/AxeStatic/SlashAnimation.slash() #Plays the slash animation
					
					if !flipped:
						$Hitbox1.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox1.disabled = true
						$Hitbox2.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox2.disabled = true
						$Hitbox3.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox3.disabled = true
						$Hitbox4.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox4.disabled = true
						$Hitbox5.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox5.disabled = true
						$Hitbox6.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox6.disabled = true
						
					if flipped:
						$Hitbox1F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox1F.disabled = true
						$Hitbox2F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox2F.disabled = true
						$Hitbox3F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox3F.disabled = true
						$Hitbox4F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox4F.disabled = true
						$Hitbox5F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox5F.disabled = true
						$Hitbox6F.disabled = false
						await get_tree(). create_timer(0.0625). timeout
						$Hitbox6F.disabled = true
						
					swing = "None"
					$Pivot/AxeStatic/SlashAnimation.hidden()
					
					attacking = false
				
					await get_tree(). create_timer(1.625). timeout
					if can_reload:
						reload = true
				
				else: 
					if $ChargeTimer.time_left < 4 && $ChargeTimer.time_left >= 2:
						$ChargeTimer.stop()
						swing = "Medium"
						$Pivot/AxeStatic/SlashAnimation2.slash() #Plays the medium slash animation
						
						if !flipped:
							$Hitbox1M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox1M.disabled = true
							$Hitbox2M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox2M.disabled = true
							$Hitbox3M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox3M.disabled = true
							$Hitbox4M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox4M.disabled = true
							$Hitbox5M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox5M.disabled = true
							$Hitbox6M.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox6M.disabled = true
						
						if flipped:
							$Hitbox1FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox1FM.disabled = true
							$Hitbox2FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox2FM.disabled = true
							$Hitbox3FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox3FM.disabled = true
							$Hitbox4FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox4FM.disabled = true
							$Hitbox5FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox5FM.disabled = true
							$Hitbox6FM.disabled = false
							await get_tree(). create_timer(0.0625). timeout
							$Hitbox6FM.disabled = true
						
						swing = "None"
						$Pivot/AxeStatic/SlashAnimation2.hidden()
						
						attacking = false
						await get_tree(). create_timer(1.625). timeout # 2 Second Reload
						if can_reload:
							reload = true
					
					else:
						if $ChargeTimer.time_left < 2:
							$ChargeTimer.stop()
							swing = "Large"
							$Pivot/AxeStatic/SlashAnimation3.slash() #Plays the heavy slash animation
							
							if !flipped:
								$Hitbox1L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox1L.disabled = true
								$Hitbox2L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox2L.disabled = true
								$Hitbox3L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox3L.disabled = true
								$Hitbox4L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox4L.disabled = true
								$Hitbox5L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox5L.disabled = true
								$Hitbox6L.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox6L.disabled = true
						
							if flipped:
								$Hitbox1FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox1FL.disabled = true
								$Hitbox2FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox2FL.disabled = true
								$Hitbox3FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox3FL.disabled = true
								$Hitbox4FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox4FL.disabled = true
								$Hitbox5FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox5FL.disabled = true
								$Hitbox6FL.disabled = false
								await get_tree(). create_timer(0.0625). timeout
								$Hitbox6FL.disabled = true
							
							swing = "None"
							$Pivot/AxeStatic/SlashAnimation3.hidden()
							
							attacking = false
							await get_tree(). create_timer(1.625). timeout
							if can_reload:
								reload = true



func _on_body_entered(body):
	if body.has_method("take_damage"):
		if swing == "Small":
			body.take_damage(5,"Axe Swing")
		
		if swing == "Medium":
			body.take_damage(10,"Axe Swing")
		
		if swing == "Large":
			body.take_damage(20,"Axe Swing")
		
		if swing == "None":
			print("swing none error")
