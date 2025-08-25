extends Area2D

var travelled_distance = 0
var speed := 40
const RANGE = 160
var looking: bool = false

@onready var player = get_node("/root/Main/Player")
var spine_rotation = rotation

func _physics_process(delta):
	if Glo.phase == "paused": queue_free()
	
	#var direction = Vector2.RIGHT.rotated(rotation)
	if !looking:
		looking = true
		await get_tree().create_timer(1).timeout
		look_at(player.global_position)
		await get_tree().create_timer(1).timeout
		looking = false
	
	#var player_direction = global_position.direction_to(player.global_position)
	var direction = Vector2.RIGHT.rotated(rotation)
	
	#rotation = global_position.direction_to(player.global_position)
	
	
	
	position += direction * speed * delta
	
	# max length for the projectile
	#travelled_distance += speed * delta
	#if travelled_distance > RANGE:
	#	queue_free()



func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(5, "spine")


func _on_area_entered(area: Area2D) -> void:
	
	if area.has_method("take_damage"):
		queue_free()
		area.take_damage(5, "spine")
