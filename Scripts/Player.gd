extends CharacterBody2D


@export var SPEED = 300.0
@export var jump_speed = -600.0
@export var jump_cut_multiplier = 0.5
@export var health = 3
@export var hearts_list : Array[TextureRect]
var can_take_damages : bool = true

func _ready (): 
	print(health, " hearts")
	var hearts_parent = $"../Health_bar/HeartsContainer"
	for child in hearts_parent.get_children():
		hearts_list.append(child)
	print (hearts_list)

func take_damage(): 
	if health > 0: 
		health -= 1
		update_heart_display()
func update_heart_display():
	for i in range(hearts_list.size()):
		hearts_list[i].visible = i < health
	if health <= 0:
		print ("GAME OVER")
	

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_speed

	if Input.is_action_just_released("ui_accept") and velocity.y < 0.0:
		velocity.y *= jump_cut_multiplier
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var touched_enemy = collision.get_collider()
		if touched_enemy is Enemy and can_take_damages:
			health -= 1
			print ("Vie après DGT : ", health)
