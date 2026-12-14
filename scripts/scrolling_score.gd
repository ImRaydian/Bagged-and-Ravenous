extends Label
var real_level

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Main.current_level == 999:
		real_level = 3
	else:
		real_level = Main.current_level - 1
	self.text = "Level: " + str(real_level) + "\nTime: " + str(Main.level_total_time) + "\nSuspicion: " + str(Main.player_sus_level)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if self.global_position.y <= 55:
		await get_tree().create_timer(3).timeout
		get_tree().change_scene_to_file("res://scenes/level" + str(Main.current_level) + ".tscn")
	
	else:
		self.global_position.y -= 2
