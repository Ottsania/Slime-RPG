extends AnimatedSprite2D

#func front_idle():
	#play("front_idle")
#
#func side_idle():
	#play("side_idle")
#
#func back_idle():
	#play("back_idle")
#
#func front_walk():
	#play("front_walk")
#
#func side_walk():
	#play("side_walk")
#
#func back_walk():
	#play("back_walk")
#
#func front_attack():
	#play("front_attack")
	#await get_tree().create_timer(0.8).timeout
	#play("front_idle")
#
#func side_attack():
	#play("side_attack")
	#await get_tree().create_timer(0.8).timeout
	#play("side_idle")
#
#func back_attack():
	#play("back_attack")
	#await get_tree().create_timer(0.8).timeout
	#play("back_idle")
#
#func death():
	#play("death")
