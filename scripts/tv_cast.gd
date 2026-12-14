extends RayCast2D

@onready var customer: CharacterBody2D = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:	
	if is_colliding():
		if get_collider().name == "TV" and Main.tv_active:
			customer.at_target_tv = true
		else:
			customer.at_target_tv = false
