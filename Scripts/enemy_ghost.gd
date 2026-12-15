extends Enemy


func _ready():
	type = "Ghost"
	damages_dealt = 1
	speed = 500
	print_type()
