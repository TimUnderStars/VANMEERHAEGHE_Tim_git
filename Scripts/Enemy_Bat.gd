extends StaticBody2D

func _ready():
	var bat = Enemy.new("Bat", 3, 20)
	bat.print_type()
	
