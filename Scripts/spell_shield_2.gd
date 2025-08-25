extends StaticBody2D

@onready var player = get_node("/root/Main/Player")

var enter: bool = true
var shield_speed: float = 0

func _physics_process(delta: float) -> void:
	if enter:
		enter = false
		global_position = player.global_position
		on_enter()
	
	
	shield_speed += delta * 1
	
	$AnimatedSprite2D.scale.x = lerp(0.7, 3.5, shield_speed)
	$CollisionShape2D.scale.x = lerp(1, 5, shield_speed)
	$AnimatedSprite2D.scale.y = lerp(0.7, 3.5, shield_speed)
	$CollisionShape2D.scale.y = lerp(1, 5, shield_speed)

	if Glo.phase == "paused":
		queue_free()
		# is this right?

func take_damage(_damage, _enemy):
	if Glo.phase == "cactus":
		pass
	
func on_enter():
	await get_tree().create_timer(1).timeout
	queue_free()
