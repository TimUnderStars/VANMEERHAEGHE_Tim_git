extends Marker2D


@onready var spawn_timer: Timer = $SpawnTimer
@export var scene_to_spawn : PackedScene
@export var min_spawn_time := 2
@export var max_spawn_time := 5

func _ready():
	set_random_timer()

func _on_spawner_timeout() :
	spawn_enemy()
	set_random_timer()

func set_random_timer() -> void:
	spawn_timer.wait_time = randf_range(min_spawn_time, max_spawn_time)
	spawn_timer.start()

func spawn_enemy():
	var new_enemy = scene_to_spawn.instantiate()
	new_enemy.global_position = global_position
	get_parent().add_child(new_enemy)
	
