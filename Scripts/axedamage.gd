extends Area2D

@export var player: Player

func _on_body_entered(body):
	if body.has_method("take_damage"):
		if player.swing_size == "small":
			body.take_damage(5,"axe")
		
		if player.swing_size == "medium":
			body.take_damage(10,"axe")
		
		if player.swing_size == "large":
			body.take_damage(20,"axe")
		
		if player.swing_size == "none":
			print("swing none error")
