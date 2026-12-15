extends Sprite2D

@export var speed: float = 200.0

func _process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	position += direction * speed * delta
	position.x = clamp(position.x, 0.0, 640.0)
	position.y = clamp(position.y, 0.0, 360.0)