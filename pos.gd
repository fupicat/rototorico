class_name Pos
extends Marker2D


signal liberou

var carro: Carro:
	set(value):
		carro = value
		if value == null:
			liberou.emit()
