extends Node

class_name Enemy

@export var type: String
@export var damages: int
@export var speed: int


func print_type() -> void:
	print(type, ":", damages, "DMG")
	
