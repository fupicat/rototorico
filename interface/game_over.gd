extends ColorRect


signal perdeu()


func _ready() -> void:
	hide()

func _on_button_pressed() -> void:
	Brabeza.brabeza = 0.0
	$"../Fade/AnimationPlayer".play("out")
	$AudioStreamPlayer.play()
	await $"../Fade/AnimationPlayer".animation_finished
	get_tree().reload_current_scene()

func game_over() -> void:
	perdeu.emit()
	$AnimationPlayer.play("go")
	show()
