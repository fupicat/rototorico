extends Control


func _on_br_pressed() -> void:
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	TranslationServer.set_locale("pt")

func _on_en_pressed() -> void:
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	TranslationServer.set_locale("en")

func _on_jogar_pressed() -> void:
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	$Fade/AnimationPlayer.play("out")
	await $Fade/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main.tscn")


func _on_instrucoes_button_pressed() -> void:
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	$Instrucoes.show()


func _on_voltar_pressed() -> void:
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	$Instrucoes.hide()
