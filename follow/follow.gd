class_name Follow
extends PathFollow2D

const SPEED := 500
var carro: Carro

func _process(delta: float) -> void:
	progress += SPEED * delta
