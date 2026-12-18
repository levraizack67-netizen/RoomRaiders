extends CharacterBody2D

@onready var health_bar = get_tree().get_first_node_in_group("health_bar")
@export var speed: float = 7000.0
@export var max_health: int = 100
var health: int = 100
@onready var animated_sprite = $AnimatedSprite2D
@onready var muzzle = $Muzzle
@export var projectile_scene: PackedScene
@export var bullet_label: Label
var bullets: int = 10

func _physics_process(_delta):
		# Direction du joystick (et clavier si tu as mis des touches)
			var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
				
					# Mouvement
			velocity = input_dir * speed
			move_and_slide()
								
									# Rotation de la tête/bouche vers la direction
			if input_dir.length() > 0.1:
				rotation = input_dir.angle()

	
#func shoot():
		#if projectile_scene == null:
					#return
		# Joue l’animation
		#animated_sprite.play("Shoot")
	# Crée le projectile
		#var proj = projectile_scene.instantiate()
		#get_tree().current_scene.add_child(proj)
		#proj.global_position = muzzle.global_position
	# Direction dans laquelle le joueur regarde
		#proj.direction = Vector2.RIGHT.rotated(rotation)
		# Oriente la texture du projectile
		#proj.rotation = rotation
func shoot():
	if projectile_scene == null:
		return
						
	animated_sprite.play("Shoot")
	var proj = projectile_scene.instantiate()
	var bullet_script = load("res://Bullet.gd")
	proj.set_script(bullet_script)
												
# Définir la position et la direction AVANT add_child
	proj.global_position = muzzle.global_position
	proj.dir = Vector2.RIGHT.rotated(rotation)
	proj.rotation = rotation
																	
	get_tree().current_scene.add_child(proj)
																		


func _on_texture_button_pressed() -> void:
	shoot()
	take_damage(20)
	health -= 20
	if death_screen:
		death_screen.visibility = true
	#death_screen.visibility = true
func _ready() -> void:
	health = max_health v

#func take_damage(amount: int):
	#health -= amount
	#health = clamp(health, 0, max_health)
				
	#if health_bar:
	# Animation douce de la barre
		#var tween = create_tween()
		#tween.tween_property(health_bar, "value", health, 0.3)
													
		#print("Vie restante : ", health)
															
@onready var death_screen = get_tree().get_first_node_in_group("death_screen")
func take_damage(amount: int):
	health -= amount
	health = clamp(health, 0, max_health)
	
						
	if health_bar:
		var tween = create_tween()
		tween.tween_property(health_bar, "value", health, 0.3)
		print("Vie restante : ", health)
	if health <= 0:
		die()
func die():
	print("T’es mort mon reuf 💀")
	# On affiche l’écran de mort
	if death_screen:
		death_screen.visible = true
		# Optionnel : on arrête le joueur
		set_physics_process(false)
		
func update_bullet_ui() -> void:
	if bullet_label:
		bullet_label.text = str(bullets)
