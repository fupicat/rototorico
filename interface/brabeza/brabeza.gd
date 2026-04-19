extends Node

var brabeza := 0.0:
	set(value):
		brabeza = clamp(value, 0, 100)


func _process(delta: float) -> void:
	brabeza -= delta * 2
