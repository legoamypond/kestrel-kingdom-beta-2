extends Area2D

@export var speed = 400 # How fast the player will move (pixels/sec).
var screen_size

func _ready() -> void:
	screen_size = get_viewport_rect().size



func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	
	position += velocity * delta
	#Player is clamped to keep them from going off screen
	#position = position.clampf(0, 500)
	
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0


func _on_farm_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_farm.tscn")
	
func _on_park_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_park.tscn")
	
func _on_city_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_city.tscn")

func _on_field_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_field.tscn")
