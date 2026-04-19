extends ColorRect


func _ready() -> void:
	hide()

func _on_button_pressed() -> void:
	Brabeza.brabeza = 0.0
	$"../Fade/AnimationPlayer".play("out")
	await $"../Fade/AnimationPlayer".animation_finished
	get_tree().reload_current_scene()

func game_over() -> void:
	$AnimationPlayer.play("go")
	show()
