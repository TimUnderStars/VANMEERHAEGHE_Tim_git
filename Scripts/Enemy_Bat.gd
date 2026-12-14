extends Enemy

func _ready():
	type = "Bat"
	damages_dealt = 1
	speed = 200
	print_type()

func _physics_process(delta: float) -> void:
	position.x -= speed * delta
