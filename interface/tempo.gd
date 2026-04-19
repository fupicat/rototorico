extends Label


var tempo := 0.0
var parado := false


func _process(delta: float) -> void:
	if parado:
		return
	tempo += delta
	@warning_ignore("integer_division")
	var minutos := int(tempo) / 60
	var segundos := int(tempo) % 60
	text = "%s:%s" % [str(minutos).pad_zeros(2), str(segundos).pad_zeros(2)]
