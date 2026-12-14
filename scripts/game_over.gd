extends Node


func _ready() -> void:
	Main.player_sus_level = 0 

func _physics_process(_delta: float) -> void:
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://scenes/level" + str(Main.current_level) + ".tscn")
