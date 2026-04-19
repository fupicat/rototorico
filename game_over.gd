extends ColorRect


func _ready() -> void:
	hide()

func _on_button_pressed() -> void:
	Brabeza.brabeza = 0.0
	get_tree().reload_current_scene()
