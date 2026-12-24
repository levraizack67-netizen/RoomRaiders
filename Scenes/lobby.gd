extends Node2D

@onready var follow = $Path2D/PathFollow2D
@onready var sprite = $Path2D/PathFollow2D/AnimatedSprite2D
var vitesse = 0.10
var direction = 1
@onready var Crystal = get_tree().get_first_node_in_group("crystal")
@onready var lever = get_tree().get_first_node_in_group("lever")
@onready var R1 = get_tree().get_first_node_in_group("R1Door")
@onready var R1Collision = get_tree().get_first_node_in_group("R1Collision")


func _ready() -> void:
	$StaticBody2D/Button.text = "Close"
	R1.play("Idled")
	R1.visible = true
	



func _process(delta):
	$Path2D/PathFollow2D/AnimatedSprite2D.play("default")
	# On fait avancer le PathFollow le long du chemin
	follow.progress_ratio += vitesse * direction * delta

	# Aller-retour automatique
	if follow.progress_ratio >= 1.0:
		direction = -1
		sprite.flip_h = true # il se retourne
	elif follow.progress_ratio <= 0.0:
		direction = 1
		sprite.flip_h = false

	# Si tu veux qu'il tourne avec le chemin
		follow.rotates = false # mets true si tu veux qu'il penche dans les virages
	


func _on_button_pressed() -> void:
	#$StaticBody2D/MainDoor.play("Open")
	#$StaticBody2D/Open.disabled = true
	#$StaticBody2D/Button.text = "Close"
	if $StaticBody2D/Button.text == "Close":
		$StaticBody2D/Open.disabled = true
		$StaticBody2D/Button.text = "Open"
		$StaticBody2D/MainDoor.play("Open")
		AudioManager.play_sfx(preload("res://SFX/Sci-fi_Door_Open.mp3"))
		
		
	elif $StaticBody2D/Button.text == "Open":
		$StaticBody2D/Open.disabled = false
		$StaticBody2D/Button.text = "Close"
		$StaticBody2D/MainDoor.play("Close")
		AudioManager.play_sfx(preload("res://SFX/Sci-fi_Door_Open.mp3"))
		
		


func _on_crystal_animation_finished() -> void:
	if Crystal.animation == "Crystal_hit":
		Crystal.play("idle")
					


func _on_lever_btn_pressed() -> void:
	if lever.animation == "Off":
		lever.play("On")
	elif lever.animation == "On":
		lever.play("Max")
	elif lever.animation == "Max":
		lever.play("Off")
	
		


func _on_r_1_opened_btn_pressed() -> void:
	if R1.animation == "Idled":
		R1.play("Closed")
		#await R1.animation_finished
		R1Collision = false
		R1.visible = false
	elif R1 == false:
		#R1.play("Opened")
		#await R1.animation_finished
		R1Collision = true
		R1.visible = true
		R1.play("Idled")
		
