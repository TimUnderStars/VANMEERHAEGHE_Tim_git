extends Marker2D


@onready var spawn_timer: Timer = $SpawnTimerBat
@export var scene_to_spawn = PackedScene

func _on_spawner_timeout() :
	spawn_enemybat()
	pass

func spawn_enemybat ():
	scene_to_spawn.instanciate()
	
