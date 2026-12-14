extends Control

@onready var main_menu: Control = $"."

@onready var start_button: Button = $VBoxContainer/StartButton
@onready var quit_button: Button = $VBoxContainer/QuitButton

@onready var game_title: Label = $GameTitle
@onready var splash: Label = $GameTitle/Splash


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/learning.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_konami_code_success() -> void:
	get_tree().change_scene_to_file("res://scenes/debug_menu.tscn")
