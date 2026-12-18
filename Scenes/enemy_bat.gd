extends CharacterBody2D


@export var speed: float = 90.0
@export var damage: int = 20
@export var enemy_hp: int = 4

var player: Node2D = null
var player_in_damage_zone: bool = false

@onready var detection_area = $DetectionArea
@onready var damage_area = $damage_ring/dmg_ring_detectionn
@onready var timer = $Timer
@onready var anim = $enemy_animation

func _ready():
	# Configuration du timer de dégâts
	timer.wait_time = 0.5
	timer.one_shot = false
	timer.timeout.connect(_on_timer_timeout)
	
	# Connexion des zones de détection
	detection_area.body_entered.connect(_on_detection_body_entered)
	detection_area.body_exited.connect(_on_detection_body_exited)
	
	# Connexion des zones de dégâts
	damage_area.body_entered.connect(_on_damage_body_entered)
	damage_area.body_exited.connect(_on_damage_body_exited)

func _physics_process(_delta):
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		# Oriente le sprite vers le joueur
		if direction.x != 0:
			anim.flip_h = direction.x > 0
	else:
		velocity = Vector2.ZERO

# === Zone de poursuite ===
func _on_detection_body_entered(body):
	if body.is_in_group("player"):
		player = body

func _on_detection_body_exited(body):
	if body == player:
		player = null

# === Zone de dégâts ===
func _on_damage_body_entered(body):
	if body.is_in_group("player"):
		player_in_damage_zone = true
		timer.start()

func _on_damage_body_exited(body):
	if body.is_in_group("player"):
		player_in_damage_zone = false
		timer.stop()

func _on_timer_timeout():
	if player_in_damage_zone and player and player.has_method("take_damage"):
		player.take_damage(damage)

# === Gestion de la vie et de la mort ===
func take_damage(amount: int):
	enemy_hp -= amount
	if enemy_hp <= 0:
		die()

	# === COINS ===
	var explosion_scene = load("res://Scenes/coins.tscn")  # ou preload si le chemin est bon
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		print("Explosion créée à : ", explosion.global_position)
		AudioManager.play_sfx(preload("res://SFX/impact_sfx.mp3"))
	else:
		print("ERREUR : Explosion.tscn pas trouvée")

func die():
	queue_free() # Supprim
