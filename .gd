extends Area2D

var speed: float = 900.0
var dir: Vector2 = Vector2.RIGHT

func _ready():
	print("BULLET SCRIPT OK")
	body_entered.connect(func(_body): queue_free())
			
func _physics_process(delta):
	global_position += dir * speed * delta
