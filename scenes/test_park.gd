extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(Singleton.return_value())
	$park_label.set_text(str(Singleton.return_value()))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
