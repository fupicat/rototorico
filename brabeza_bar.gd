extends ProgressBar

var perdeu := false


func _process(delta: float) -> void:
	if perdeu:
		return
	value = Brabeza.brabeza
	if value == 100.0:
		perdeu = true
		$"../GameOver".show()
		$"../Tempo".parado = true
