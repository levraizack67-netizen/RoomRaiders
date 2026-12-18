extends Camera2D

var shake_strength: float = 0.0
var shake_decay: float = 5.0

func _process(delta):
	if shake_strength > 0:
		offset = Vector2(
			randf_range(-shake_strength, shake_strength),
			randf_range(-shake_strength, shake_strength)
		)
		shake_strength = lerp(shake_strength, 0.0, shake_decay * delta)
	else:
		offset = Vector2.ZERO

func shake(amount: float = 8.0, duration_decay: float = 5.0):
	shake_strength = amount
	shake_decay = duration_decay
