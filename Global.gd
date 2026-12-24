extends Node

var health_add_amount: int = 0:
	set(value):
		health_add_amount = clamp(value, 0, 10)
@export var coins: int = 0
@export var doors_hit: int = 0
@export var projectile_ammo: int = 0


@onready var h_add = get_tree().get_first_node_in_group("h_add_amount")

func update_h_add():
	if h_add:
				h_add.text = str(health_add_amount)
				
func _process(_delta: float) -> void:
	update_h_add()
