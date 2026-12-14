extends Label
var total_time: int = 0 # In seconds

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	Main.level_total_time = total_time


func _on_timer_timeout() -> void:
	total_time += 1
	text = "Time: " + str(total_time)
