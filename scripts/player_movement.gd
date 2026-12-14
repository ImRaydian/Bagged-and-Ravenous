extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var raycast: RayCast2D = $RayCast2D
@onready var bag_progress: TextureProgressBar = $BagProgress
@onready var caught_progress: TextureProgressBar = $CaughtProgress
@onready var item_sfx: AudioStreamPlayer = $ItemSFX
@onready var nogo_sfx: AudioStreamPlayer = $NogoSFX
@onready var bag_label: Label = $BagProgress/Label

const BAG_SPEED = 3 #How many seconds to bag something
const SPEED = 60.0
const INTERACT_RANGE = 25 
var direction: Vector2 = Vector2.ZERO
var old_direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	Main.player_bagged_items = 0 
	Main.player_caught = false
	Main.player_sus_level = 0
	caught_progress.hide()
	bag_progress.hide()
	caught_progress.value = 0

func _physics_process(_delta: float) -> void:
	
	if direction != Vector2.ZERO:
		old_direction = direction

	direction = Vector2.ZERO

	if Input.is_action_pressed("move_up"):
		raycast.set_target_position(Vector2(0, -INTERACT_RANGE))
		anim.play("walk_up")
		direction.y -= 1
	if Input.is_action_pressed("move_down"):
		raycast.set_target_position(Vector2(0, INTERACT_RANGE))
		anim.play("walk_down")
		direction.y += 1
	if Input.is_action_pressed("move_left"):
		raycast.set_target_position(Vector2(-INTERACT_RANGE, 0))
		anim.play("walk_left")
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		raycast.set_target_position(Vector2(INTERACT_RANGE, 0))
		anim.play("walk_right")
		direction.x += 1
	
	velocity = direction.normalized() * SPEED
	
	if velocity == Vector2.ZERO:
		if old_direction != Vector2.ZERO:
			if old_direction.x == 1:
				anim.play("idle_right")
			elif old_direction.x == -1:
				anim.play("idle_left")
			elif old_direction.y == -1:
				anim.play("idle_up")
			elif old_direction.y == 1:
				anim.play("idle_down")

	move_and_slide()


	if Input.is_action_pressed("bag_item"):
		if raycast.is_colliding():
			if raycast.get_collider().name != "NOGO":
				if raycast.get_collider().available_to_bag:
					if raycast.get_collider().name == "TV":
						bag_label.text = "Hacking..."
					else:
						bag_label.text = "Bagging..."
					bag_progress.show()
					Main.player_getting_item = true
					bag_progress.value += 0.70 # Up the bar by 0.7%

					if bag_progress.value == bag_progress.max_value: #If bar is full
						raycast.get_collider().available_to_bag = false
						Main.player_getting_item = false
						Main.player_bagged_items += 1
						item_sfx.play()
						
						bag_progress.value = 0
						bag_progress.hide()
			else:
				if !nogo_sfx.playing:
					nogo_sfx.play()

		else:
			if bag_progress.value == 0:
				Main.player_getting_item = false
				bag_progress.hide()
			else:
				bag_progress.value -= 1.5 # Have progress drop very fast
			
	else:
		if bag_progress.value == 0:
			Main.player_getting_item = false
			bag_progress.hide()
		else:
			bag_progress.value -= 1.5 # Have progress drop very fast


	if Main.player_caught == true:
		if caught_progress.value == caught_progress.max_value:
			caught_progress.hide()
			Main.game_over = true
		else:
			caught_progress.show()
			caught_progress.value += 0.75
			Main.player_sus_level += 0.75


func _process(_delta: float) -> void:
	pass
