extends CharacterBody2D

@export var speed: float = 6000.0
@export var max_health: int = 100
@export var projectile_scene: PackedScene
@export var max_bullets: int = 30

var health: int = 100
var bullets: int = 30

@onready var health_bar = get_tree().get_first_node_in_group("health_bar")
@onready var animated_sprite = $AnimatedSprite2D
@onready var muzzle = $Muzzle
@onready var bullet_label = get_tree().get_first_node_in_group("bullet_count")
@onready var death_screen = get_tree().get_first_node_in_group("death_screen")


func _ready() -> void:
	animated_sprite.play("Idle")
	health = max_health
	AudioManager.music.stream = preload("res://SFX/RR_backgroundSong_transfer_2026-11-24_170743.mp3")
	AudioManager.music.play()
	update_bullet_ui()
	animated_sprite.animation_finished.connect(_on_animation_finished)


func _physics_process(_delta: float) -> void:
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * speed
	move_and_slide()

	if input_dir.length() > 0.1:
		rotation = input_dir.angle()


func shoot() -> void:
	if bullets <= 0:
		return

	bullets -= 1
	update_bullet_ui()

	if projectile_scene == null:
		return

	animated_sprite.play("Shoot")

	var proj = projectile_scene.instantiate()

	# Force le script
	var bullet_script = load("res://Bullet.gd")
	proj.set_script(bullet_script)

	get_tree().current_scene.add_child(proj)

	proj.global_position = muzzle.global_position
	proj.move_dir = Vector2.RIGHT.rotated(rotation)
	proj.rotation = rotation

	# Force la CollisionShape
	for child in proj.get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", false)

	proj.set_deferred("monitoring", true)
	proj.set_deferred("monitorable", true)


func _on_texture_button_pressed() -> void:
	if bullets > 0:
		shoot()
		AudioManager.play_sfx(preload("res://SFX/shoot.mp3"))


func take_damage(amount: int) -> void:
	health -= amount
	health = clamp(health, 0, max_health)

	if health_bar:
		var tween = create_tween()
		tween.tween_property(health_bar, "value", health, 0.3)
		print("Vie restante : ", health)

	if health <= 0:
		die()


func die() -> void:
	print("T’es mort mon reuf 💀")
	if death_screen:
		death_screen.visible = true
		get_tree().paused = true


func update_bullet_ui() -> void:
	if bullet_label:
		bullet_label.text = str(bullets)


func _on_animation_finished() -> void:
	if animated_sprite.animation == "Shoot":
		animated_sprite.play("Idle")


func _on_ui_shoot_pressed() -> void:
	_on_texture_button_pressed()
