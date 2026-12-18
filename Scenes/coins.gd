extends Area2D

@onready var coins_label = get_tree().get_first_node_in_group("gold_coins")

func update_coins_label():
	Global.coins += 1
	if coins_label:
		coins_label.text = str(Global.coins)


func coins_particles():
	
	# === COINS ===
	var explosion_scene = load("res://Scenes/coins_effect.tscn")  # ou preload si le chemin est bon
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		explosion.emitting = true
		print("Effet créé à : ", explosion.global_position)
		AudioManager.play_sfx(preload("res://SFX/Coins_receive.mp3"))
	else:
		print("ERREUR : coins_effect.tscn pas trouvée")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("affirmatif")
		update_coins_label()
		coins_particles()
		
		print(Global.coins)
		queue_free()
