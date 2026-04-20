extends Node

func _ready() -> void:
	var player := AudioStreamPlayer.new()
	add_child(player)
	player.volume_db = -5
	player.stream = load("res://ZOOTATORIA 2026-04-19 1931.ogg")
	player.play()
