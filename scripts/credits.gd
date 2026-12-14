extends Label

func _ready() -> void:
	pass
	
func _physics_process(_delta: float) -> void:
	if self.global_position.y <= 55:
		await get_tree().create_timer(5).timeout
		Main.reset = true
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		
	else:
		self.global_position.y -= 2
