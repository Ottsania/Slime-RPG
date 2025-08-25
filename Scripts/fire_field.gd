extends Area2D

var enter: bool = true
var attacked: bool = false

func _physics_process(_delta: float) -> void:
	
	if enter:
		enter = false
		on_enter()
	
	if Glo.phase == "paused":
		$Timer.paused = true
	else: $Timer.paused = false
	
	var overlapping_enemies = get_overlapping_bodies()
	for enemy in overlapping_enemies:
		if enemy.has_method("player") && Glo.phase != "paused":
			if !attacked:
				attacked = true
				enemy.take_damage(1.25, "fire_field")
				await get_tree().create_timer(0.5).timeout
				attacked = false
	
	
func on_enter():
	$Timer.start(4)


func _on_timer_timeout() -> void:
	queue_free()
