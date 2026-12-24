extends Area2D

var speed: float = 7000.0
var move_dir: Vector2 = Vector2.RIGHT
var lifetime: float = 1.8
var damage: int = 25

var from_cannon: bool = false

@export var shake_max_distance: float = 4200.0
@export var sound_max_distance: float = 4500.0

func _ready():
	print("Bullet prêt - création collision")
	
	var shape = CircleShape2D.new()
	shape.radius = 20.0
	
	var col = CollisionShape2D.new()
	col.shape = shape
	add_child(col)
	
	collision_layer = 4
	collision_mask = 1 | 2
	
	monitoring = true
	monitorable = true
	
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func _physics_process(delta):
	global_position += move_dir * speed * delta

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
		
	if body.is_in_group("CrystalDetect"):
		print("yes")
		var anim = get_tree().get_first_node_in_group("crystal")
		anim.sprite_frames.set_animation_loop("Crystal_hit", false)
		anim.play("Crystal_hit")

	# === DISTANCE AU JOUEUR ===
	var player = get_tree().get_first_node_in_group("player")
	var dist_to_player: float = 999999.0
	if is_instance_valid(player):
		dist_to_player = global_position.distance_to(player.global_position)
	print("Distance joueur : ", dist_to_player)

	# === TREMBLEMENT ===
	# Désactivé pour le canon (from_cannon) et uniquement si le joueur est dans shake_max_distance
	if not from_cannon and dist_to_player <= shake_max_distance:
		var cam = get_tree().get_first_node_in_group("camera")
		if cam and cam.has_method("shake"):
			cam.shake(50.0)
	
	# === PARTICULES ===
	var explosion_scene = load("res://Scenes/explosion.tscn")
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		explosion.emitting = true
		print("Explosion créée à : ", explosion.global_position)
	else:
		print("ERREUR : Explosion.tscn pas trouvée")
	
	# === SON ===
	# Ne joue que si le joueur est à portée (sound_max_distance)
	if dist_to_player <= sound_max_distance:
		AudioManager.play_sfx(preload("res://SFX/impact_sfx.mp3"))
	
	queue_free()
