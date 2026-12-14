extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_lid_1_success() -> void:
	get_tree().change_scene_to_file("res://scenes/level1.tscn")
func _on_lid_2_success() -> void:
	get_tree().change_scene_to_file("res://scenes/level2.tscn")
func _on_lid_3_success() -> void:
	get_tree().change_scene_to_file("res://scenes/level3.tscn")
func _on_lid_4_success() -> void:
	get_tree().change_scene_to_file("res://scenes/level4.tscn")
func _on_lid_999_success() -> void:
	get_tree().change_scene_to_file("res://scenes/level999.tscn")
