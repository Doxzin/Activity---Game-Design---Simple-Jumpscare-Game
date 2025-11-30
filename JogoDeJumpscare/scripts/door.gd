extends Area2D

func _on_body_entered(body):
	if body.name == "Player" and body.has_all_keys():
		var main = get_node("/root/Main")
		if main.has_meta("next_level"):
			get_tree().change_scene_to_file(main.get_meta("next_level"))
		else:
			get_tree().change_scene_to_file("res://scenes/level2.tscn")
