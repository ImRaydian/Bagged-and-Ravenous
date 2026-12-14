extends CharacterBody2D

@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
const SPEED = 45

@export var Goals: Node = null
var Goal

func _ready() -> void:
	Goal = Goals.get_children().pick_random()
	nav_agent.target_position = Goal.global_position
	
func _physics_process(_delta: float) -> void:
	if !nav_agent.is_target_reached():
		var nav_point_direction = to_local(nav_agent.get_next_path_position()).normalized()
		velocity = nav_point_direction.normalized() * SPEED
		
		if nav_point_direction.x > 0:
			anim.play("walk_right")
		elif nav_point_direction.x < 0:
			anim.play("walk_left")
		
		move_and_slide()
	else:
		Goal = Goals.get_children().pick_random()


func _on_timer_timeout() -> void:
	if nav_agent.target_position != Goal.global_position:
		nav_agent.target_position = Goal.global_position
	$Timer.start()
