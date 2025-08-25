extends Area2D

var travelled_distance = 0
var speed := 80
const RANGE = 80

var eruption = false


func _ready():
	Glo.worm_count += 1

func _physics_process(delta):
	
	if Glo.worm_count == 0 && eruption:
		queue_free()
	
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta
	travelled_distance += speed * delta
	if travelled_distance > RANGE:
		speed = 0
	
	if Glo.phase == "worm":
		if !eruption:
			$CollisionShape2D.disabled = true
			eruption = true
			worm_eruption()


func _on_body_entered(body):
	speed = 0
	#$BaitAnimation.invisible()
	if body.has_method("worm_baited"):
		body.worm_baited()
		queue_free()

func worm_eruption():
	$BaitAnimation.play("invisible")
	const WORM = preload("res://Scenes/worm.tscn")
	var new_worm = WORM.instantiate()
	new_worm.global_position = global_position
	add_child(new_worm)
	
