extends Area2D

@export var speed: float = 900.0
var move_dir: Vector2 = Vector2.RIGHT
var dir: Vector2 = Vector2.RIGHT

func _ready():
	print("=== PROJECTILE PRÊT ===")
	body_entered.connect(_on_body_entered)
				# Force le process au cas où
	set_physics_process(true)
	set_process(true)
						
func _physics_process(delta):
								# Version ultra forcée
	global_position += move_dir * speed * delta
										# print("je bouge") # décommente si tu veux spammer la console
										
func _process(delta):
												# Backup au cas où physics_process ne tourne pas
	global_position += move_dir * speed * delta
													
func _on_body_entered(_body):
	queue_free()
