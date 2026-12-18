extends Node2D

var door_life: int = 0


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		print("affirmatif")
func _ready() -> void:
	$Doors/Doors_explosion.visible = false
	

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		print("affirmatif")
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("bullet"):
		print("aff")
func _process(_delta: float) -> void:
	if Global.doors_hit == 3:
		set_process(false) # Empêche de relancer l'explosion à chaque frame
		Doors_disabled()

func Doors_disabled() -> void:
	$Sprite2D.visible = false
	$Doors/Doors_explosion.visible = true
	$Doors/Doors_explosion.play("default")
	
	await $Doors/Doors_explosion.animation_finished
	queue_free()
