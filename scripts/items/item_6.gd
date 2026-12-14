extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D
var available_to_bag: bool = true

func _ready() -> void:
	sprite_2d.hide()

func _process(_delta: float) -> void:
	if !available_to_bag:
		sprite_2d.show()


func _enter_tree() -> void:
	Global.Item8 = self

func _exit_tree() -> void:
	Global.Item8 = null
