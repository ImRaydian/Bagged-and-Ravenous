extends Node


var player_getting_item: bool = false
var player_bagged_items: int = 0
var level_total_items: int = 999
var player_caught: bool = false # Is the player currently being seen bagging items
var player_caught2: bool = false # for level 3

var game_over: bool = false # Game over if caught for too long
var level_win: bool = false # Game win if all items bagged
var current_level: int = 0 # 0 is the tutorial

var level_total_time: int = 0
var player_sus_level: float = 0

var tv_active: bool = false

var reset: bool = false
var pixel_art_font: bool = true


func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if reset == true:
		player_getting_item = false
		player_bagged_items = 0
		level_total_items = 999
		player_caught = false # Is the player currently being seen bagging items

		game_over = false # Game over if caught for too long
		level_win = false # Game win if all items bagged
		current_level = 0 # 0 is the tutorial

		level_total_time = 0
		player_sus_level = 0

		reset = false
