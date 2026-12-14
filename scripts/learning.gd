extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Main.level_total_items = 2
	Main.current_level = 0

	Main.game_over = false
	Main.level_win = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Main.player_bagged_items == Main.level_total_items:
		Main.current_level = 1
		get_tree().change_scene_to_file("res://scenes/level_score.tscn")
		# change scene to game score scene
