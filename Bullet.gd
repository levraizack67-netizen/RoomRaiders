extends Area2D

var speed: float = 7000.0
var move_dir: Vector2 = Vector2.RIGHT
var lifetime: float = 1.8
var damage: int = 25


func _ready():
	print("Bullet prêt - création collision")
	
	var shape = CircleShape2D.new()
	shape.radius = 20.0
	
	var col = CollisionShape2D.new()
	col.shape = shape
	add_child(col)
	
	# === IMPORTANT ===
	collision_layer = 4          # le bullet est sur le layer 4 (projectiles)
	collision_mask = 1 | 2       # il regarde le layer 1 (murs) ET le layer 2 (ennemis)
	
	monitoring = true
	monitorable = true
	
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func _physics_process(delta):
	global_position += move_dir * speed * delta

#func _on_body_entered(body):
	# On ignore le joueur
	#if body.is_in_group("player"):
		#return
	
	#print("Touché : ", body.name)
	
	#if body.is_in_group("enemy"):
		#if body.has_method("take_damage"):
			#body.take_damage(damage)
			
	
	#queue_free()
func _on_body_entered(body):
	if body.is_in_group("player"):
		return
	
	print("Touché : ", body.name)
	
	if body.is_in_group("doors"):
		Global.doors_hit += 1 
		print(Global.doors_hit)
	
	if body.is_in_group("enemy") and body.has_method("take_damage"):
		body.take_damage(damage)
	
	if body.is_in_group("bullet"):
		Global.doors_hit += 1
		print(Global.doors_hit)
	# Tremblement
	var cam = get_tree().get_first_node_in_group("camera")
	if cam and cam.has_method("shake"):
		cam.shake(50.0)
	
	# === PARTICULES ===
	var explosion_scene = load("res://Scenes/explosion.tscn")  # ou preload si le chemin est bon
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		explosion.emitting = true   # on force l’émission
		print("Explosion créée à : ", explosion.global_position)
		AudioManager.play_sfx(preload("res://SFX/impact_sfx.mp3"))
	else:
		print("ERREUR : Explosion.tscn pas trouvée")
	
	queue_free()
