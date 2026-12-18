extends CharacterBody2D

const SPEED = 400

var current_direction

enum direction{
	UP,
	UP_RIGHT,
	UP_LEFT,
	DOWN,
	DOWN_RIGHT,
	DOWN_LEFT,
	LEFT,
	RIGHT,
	IDLE
}

var KEY_UP = false
var KEY_DOWN = false
var KEY_LEFT = false
var KEY_RIGHT = false

func _process(_delta: float) -> void:
	get_input()
	set_direction()
	move()

func get_input():
	if Input.is_action_pressed("move_up"): KEY_UP = true
	else: KEY_UP = false

	if Input.is_action_pressed("move_down"): KEY_DOWN = true
	else: KEY_DOWN = false
	
	if Input.is_action_pressed("move_left"): KEY_LEFT = true
	else: KEY_LEFT = false
	
	if Input.is_action_pressed("move_right"): KEY_RIGHT = true
	else: KEY_RIGHT = false

func set_direction():
	if KEY_UP:
		if KEY_LEFT:
			current_direction = direction.UP_LEFT
		elif KEY_RIGHT:
			current_direction = direction.UP_RIGHT
		else: current_direction = direction.UP
	elif KEY_DOWN:
		if KEY_LEFT:
			current_direction = direction.DOWN_LEFT
		elif KEY_RIGHT:
			current_direction = direction.DOWN_RIGHT
		else: current_direction = direction.DOWN
	elif KEY_LEFT:
		current_direction = direction.LEFT
	elif KEY_RIGHT:
		current_direction = direction.RIGHT
	else: current_direction = direction.IDLE

func move():
	match current_direction:
		direction.UP: 
			self.velocity = Vector2(0, -SPEED)
			$AnimatedSprite2D.play("north")
		direction.DOWN: 
			self.velocity = Vector2(0, SPEED)
			$AnimatedSprite2D.play("south")
		direction.LEFT:
			self.velocity = Vector2(-SPEED,0)
			$AnimatedSprite2D.play("west")
		direction.RIGHT:
			self.velocity = Vector2(SPEED, 0)
			$AnimatedSprite2D.play("east")
		direction.UP_LEFT:
			self.velocity = cartesian_to_isometric(Vector2(-SPEED, 0))
			$AnimatedSprite2D.play("north_west")
		direction.UP_RIGHT:
			self.velocity = cartesian_to_isometric(Vector2(0, -SPEED))
			$AnimatedSprite2D.play("north_east")
		direction.DOWN_LEFT:
			self.velocity = cartesian_to_isometric(Vector2(0, SPEED))
			$AnimatedSprite2D.play("south_west")
		direction.DOWN_RIGHT:
			self.velocity = cartesian_to_isometric(Vector2(SPEED, 0))
			$AnimatedSprite2D.play("south_east")
		direction.IDLE: 
			self.velocity = Vector2(0, 0)
			$AnimatedSprite2D.play("idle")
		
	move_and_slide()

func cartesian_to_isometric(cartesian):
	return Vector2(cartesian.x - cartesian.y, (cartesian.x + cartesian.y) / 2)
#
#func _on_farm_portal_area_entered(area: Area2D) -> void:
	#get_tree().change_scene_to_file("res://scenes/test_farm.tscn")
	#print(Singleton.return_value())
#func _on_park_portal_area_entered(area: Area2D) -> void:
	#get_tree().change_scene_to_file("res://scenes/test_park.tscn")
	##ScoreTracker.update_score()
#func _on_city_portal_area_entered(area: Area2D) -> void:
	#get_tree().change_scene_to_file("res://scenes/test_city.tscn")
#
##func _on_feild_portal_area_entered(area: Area2D) -> void:
	#get_tree().change_scene_to_file("res://scenes/test_field.tscn")
#
#
#func _on_button_pressed():
	#$score_tracker.update_score()
	#
