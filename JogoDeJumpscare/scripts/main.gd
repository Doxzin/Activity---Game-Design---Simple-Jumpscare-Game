extends Node2D

@onready var player = $Player
@onready var ui_label = $UI/Label
@onready var level_label = $UI/LevelLabel
@onready var jumpscare = $UI/Jumpscare

var level_number = 1
var next_level = "res://scenes/level2.tscn"

func _ready():
	# Carregar metadados do nível se existirem
	if has_meta("level_number"):
		level_number = get_meta("level_number")
	if has_meta("next_level"):
		next_level = get_meta("next_level")
	
	# Contar chaves dinamicamente
	var keys = get_tree().get_nodes_in_group("keys")
	player.keys_needed = keys.size()
	
	# Ajustar velocidade dos inimigos baseado no nível
	var enemies = get_tree().get_nodes_in_group("enemies")
	for enemy in enemies:
		if enemy.has_meta("speed_multiplier"):
			enemy.speed_multiplier = enemy.get_meta("speed_multiplier")
	
	player.key_collected.connect(_on_key_collected)
	player.player_caught.connect(_on_player_caught)
	jumpscare.visible = false
	update_ui()

func _on_key_collected(total):
	update_ui()

func update_ui():
	ui_label.text = "Chaves: %d/%d" % [player.keys_collected, player.keys_needed]

func _on_player_caught():
	jumpscare.visible = true
	await get_tree().create_timer(2.0).timeout
	get_tree().reload_current_scene()
