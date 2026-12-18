extends Node

func _ready() -> void:
	#ScoreTracker.display_score()
	$Label2.set_text(str(Singleton.return_value()))

func _on_feild_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_field.tscn")
func _on_farm_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_farm.tscn")
	print(Singleton.return_value())
func _on_park_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_park.tscn")
	##ScoreTracker.update_score()
func _on_city_portal_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://scenes/test_city.tscn")


func _on_button_pressed() -> void:
	Singleton.add_value()
	$Label2.set_text(str(Singleton.return_value()))
