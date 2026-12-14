extends AnimatedSprite2D

func _ready() -> void:
	Main.tv_active = true

func _process(_delta: float) -> void:
	if Main.tv_active:
		play("static")
	else:
		play("off")


func _enter_tree() -> void:
	Global.TV = self

func _exit_tree() -> void:
	Global.TV = null
