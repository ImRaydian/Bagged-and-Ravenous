extends Node2D


func _ready() -> void:
	Main.level_total_items = 4
	Main.current_level = 1

	Main.game_over = false
	Main.level_win = false

func _process(_delta: float) -> void:
	if Main.player_sus_level >= 100:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	elif Main.player_bagged_items == Main.level_total_items:
		Main.current_level = 2
		get_tree().change_scene_to_file("res://scenes/level_score.tscn")
