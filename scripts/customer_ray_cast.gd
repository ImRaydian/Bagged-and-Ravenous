extends RayCast2D

@onready var player = $"../../Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	look_at(player.global_position)
		
	if is_colliding():
		if get_collider() == player and Main.player_getting_item:
			Main.player_caught = true
		else:
			Main.player_caught = false
