class_name Rotatoria
extends Path2D


const QUANTAS_POS = 8
const FOLLOW = preload("res://follow/follow.tscn")

var follows : Array[Follow] = []


func _ready() -> void:
	for num in QUANTAS_POS:
		var follow := FOLLOW.instantiate()
		add_child(follow)
		follows.append(follow)
		follow.progress_ratio = 1.0 / QUANTAS_POS * num
	
