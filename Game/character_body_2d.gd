extends CharacterBody2D


@export var SPEED = 300.0
@export var jump_speed = -600.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_speed

	move_and_slide()
