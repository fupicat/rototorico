extends Node2D


func _ready() -> void:
	$AudioStreamPlayer.pitch_scale = randf_range(0.6, 1.2)
	$AudioStreamPlayer.play()


func _on_audio_stream_player_finished() -> void:
	queue_free()
