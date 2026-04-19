extends Node2D


func _input(event: InputEvent) -> void:
	if not $Curto.deu_curto:
		if event.is_action_pressed("left"):
			$Caminho/Button.button_pressed = not $Caminho/Button.button_pressed
		if event.is_action_pressed("up"):
			$Caminho2/Button.button_pressed = not $Caminho2/Button.button_pressed
		if event.is_action_pressed("right"):
			$Caminho3/Button.button_pressed = not $Caminho3/Button.button_pressed
		if event.is_action_pressed("down"):
			$Caminho4/Button.button_pressed = not $Caminho4/Button.button_pressed
