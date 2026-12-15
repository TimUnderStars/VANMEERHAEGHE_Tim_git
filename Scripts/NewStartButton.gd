extends Button

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/jump_game.tscn")


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Credits.tscn")
