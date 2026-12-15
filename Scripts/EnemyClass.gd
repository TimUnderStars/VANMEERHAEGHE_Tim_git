extends StaticBody2D

class_name Enemy

@export var type: String = "Enemy"
@export var damages_dealt: int = 1
@export var speed: int = 10

func _init(p_type: String = "Enemy", p_damages: int = 1, p_speed: int = 10) -> void:
	type = p_type
	damages_dealt = p_damages
	speed = p_speed

func print_type() -> void:
	print(type, " : ", damages_dealt, " DMG ; ", speed, " SPD ")

func _physics_process(delta: float) -> void:
	position.x -= speed * delta
	
	
