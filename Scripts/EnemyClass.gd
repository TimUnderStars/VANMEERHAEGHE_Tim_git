extends Node

class_name Enemy

@export var type: String = "Enemy"
@export var damages: int = 1
@export var speed: int = 10

func _init(p_type: String, p_damages: int, p_speed: int) -> void:
	type = p_type
	damages = p_damages
	speed = p_speed

func print_type() -> void:
	print(type, " : ", damages, " DMG ; ", speed, " SPD ")
