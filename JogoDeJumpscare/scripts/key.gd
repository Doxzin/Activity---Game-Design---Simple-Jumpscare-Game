extends Area2D

func _ready():
	add_to_group("keys")

func _on_body_entered(body):
	if body.name == "Player":
		body.collect_key()
		queue_free()
