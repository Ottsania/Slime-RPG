extends Area2D

var travelled_distance = 0
var speed := 80
const RANGE = 160


func _physics_process(delta):
	if Glo.phase == "paused":
		queue_free()
	
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta
	travelled_distance += speed * delta
	if travelled_distance > RANGE:
		queue_free()


func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(6, "firebolt")
