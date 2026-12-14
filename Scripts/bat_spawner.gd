extends Marker2D


@onready var spawn_timer: Timer = $SpawnTimerBat
@export var scene_to_spawn : PackedScene
@export var min_spawn_time := 1.0
@export var max_spawn_time := 5

func _ready():
	set_random_timer()

func _on_spawner_timeout() :
	spawn_enemybat()
	set_random_timer()

func set_random_timer() -> void:
	spawn_timer.wait_time = randf_range(min_spawn_time, max_spawn_time)
	spawn_timer.start()

func spawn_enemybat():
	var new_bat = scene_to_spawn.instantiate()
	new_bat.global_position = global_position
	get_parent().add_child(new_bat)
	
