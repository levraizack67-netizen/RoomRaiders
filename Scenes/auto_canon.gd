extends AnimatedSprite2D

@export var projectile_scene: PackedScene # Glisser projectile_canon.tscn ici dans l'Inspecteur
@export var fire_rate: float = 1.0        # Tirs par seconde
@export var projectile_speed: float = 2500.0
@export var projectile_damage: int = 15
@onready var AC = get_tree().get_first_node_in_group("AC")


@export var aim_at_target: bool = false
@export var target: Node2D

@onready var muzzle: Marker2D = $Muzzle

var _cooldown: float = 0.0

func _ready() -> void:
	if not is_playing() and sprite_frames:
		play()

func _process(delta: float) -> void:
	AC.play("AC_level3")
	if Global.projectile_ammo > 0:
		
		
		if projectile_scene == null or fire_rate <= 0.0:
			return
	
		_cooldown -= delta
		if _cooldown <= 0.0:
			AudioManager.play_sfx(preload("res://SFX/AutoCanon.mp3"))
			shoot()
			Global.projectile_ammo -= 1
			_cooldown = 1.0 / fire_rate
	else:
		AC.play("off")
		
func shoot() -> void:
	var bullet = projectile_scene.instantiate()
	
	var dir := Vector2.RIGHT
	if aim_at_target and is_instance_valid(target):
		var spawn_pos = muzzle.global_position if muzzle else global_position
		dir = (target.global_position - spawn_pos).normalized()
	else:
		dir = global_transform.x.normalized()
	
	bullet.move_dir = dir
	bullet.speed = projectile_speed
	bullet.damage = projectile_damage
	if "from_cannon" in bullet:
		bullet.from_cannon = true
	
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = muzzle.global_position if muzzle else global_position
