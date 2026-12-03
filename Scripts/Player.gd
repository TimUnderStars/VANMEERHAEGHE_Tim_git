extends CharacterBody2D


@export var SPEED = 300.0
@export var jump_speed = -600.0
@export var jump_cut_multiplier = 0.5
@export var health = 3

func _ready (): print(health, " hearts")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_speed

	if Input.is_action_just_released("ui_accept") and velocity.y < 0.0:
		velocity.y *= jump_cut_multiplier
	move_and_slide()
