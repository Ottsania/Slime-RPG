extends Area2D

@export var player: Player


func take_damage(_damage, _enemy):
	if Glo.phase == "cactus":
		player.mana += 20
		
		#should mana generation have a turn limit?
		#player.damage_count += 1
		#if player.damage_count >= 3:
		#	player.cactus_attacked.emit()
