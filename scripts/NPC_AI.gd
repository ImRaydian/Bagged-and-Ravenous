extends CharacterBody2D

@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var tv_bar: ProgressBar = $ProgressBar
const SPEED = 45

var at_target_tv: bool = false
var at_target_tv_count: int = 0

@export var Goals: Node = null
@export var tv_goal: Node = null
var Goal

func _ready() -> void:
	Goal = Goals.get_children().pick_random()
	nav_agent.target_position = Goal.global_position
	tv_bar.value = 0
	
func _physics_process(_delta: float) -> void:
	if Main.tv_active and at_target_tv:
		print('at')
		tv_bar.value += 1
		if tv_bar.value >= tv_bar.max_value:
			Main.tv_active = false
			at_target_tv = false
			tv_bar.value = 0

	if !nav_agent.is_target_reached():
		var nav_point_direction = to_local(nav_agent.get_next_path_position()).normalized()
		velocity = nav_point_direction.normalized() * SPEED
		if nav_point_direction.x > 0:
			anim.play("walk_right")
		elif nav_point_direction.x < 0:
			anim.play("walk_left")
		move_and_slide()
	else:
		if !Main.tv_active:
			Goal = Goals.get_children().pick_random()
		
func _process(_delta: float) -> void:
	if Main.tv_active:
		Goal = tv_goal

func _on_timer_timeout() -> void:
	if nav_agent.target_position != Goal.global_position:
		nav_agent.target_position = Goal.global_position
	$Timer.start()
