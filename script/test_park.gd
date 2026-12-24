extends Node

var fact1 = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(Singleton.return_value())
	$park_label.set_text(str(Singleton.return_value()))
	$Fact1Panel.hide()
	

func _on_fact_1_area_entered(area: Area2D) -> void:
	if fact1:
		Singleton.add_value()
		$park_label.set_text(str(Singleton.return_value()))
		$Fact1.hide()
		$Fact1Panel.show()
		fact1 = false
	else:
		pass
	
func _on_button_pressed() -> void:
	$Fact1Panel.hide()
