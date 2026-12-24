extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(Singleton.return_value())
	$park_label.set_text(str(Singleton.return_value()))
	

func _on_fact_1_area_entered(area: Area2D) -> void:
	Singleton.add_value()
	$park_label.set_text(str(Singleton.return_value()))
	$Fact1.hide()
	
