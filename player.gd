extends Sprite2D

var speed = 300.0
var velocity = Vector2.ZERO
var acceleration = 1000.0

func _process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var target_velocity = direction * speed
	velocity = velocity.move_toward(
		target_velocity,
		acceleration * delta
	)
	position += velocity * delta
	
