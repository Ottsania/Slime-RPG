extends CharacterBody2D

var enter = true

var worm_turn = true
var worm_full: bool = false

func _physics_process(_delta: float) -> void:
	
	if enter:
		enter = false
		on_enter()
	
	if Glo.phase != "worm":
		$Hurtbox/CollisionShape2D.set_deferred("disabled",true)
		worm_turn = false
	
	if !worm_turn:
		if Glo.phase == "worm":
			if !worm_full:
				$Hurtbox/CollisionShape2D.set_deferred("disabled", false)
			
			on_exit()

func _on_hurtbox_body_entered(body: Node2D) -> void:
	
	if !worm_full:
		if body.has_method("worm_eaten"):
			await get_tree().create_timer(0.2).timeout
			worm_full = true
			$Hurtbox/CollisionShape2D.set_deferred("disabled", false)
			body.worm_eaten()


func on_enter():
	await get_tree().create_timer(1.0).timeout
	$Hurtbox/CollisionShape2D.set_deferred("disabled", false)
	$CollisionShape2D.disabled = false

func on_exit():
	await get_tree().create_timer(3.8).timeout
	$WormSprite.play("burrow")
	await get_tree().create_timer(0.8).timeout
	$CollisionShape2D.set_deferred("disabled", true)
	await get_tree().create_timer(1).timeout
	Glo.worm_count -= 1
	queue_free()
