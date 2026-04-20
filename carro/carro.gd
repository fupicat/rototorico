class_name Carro
extends Node2D

var estado := Estados.ESPERANDO:
	set(value):
		indo_timer = 0.0
		estado = value
var indo_initial_pos: Node2D
var indo_target_pos: Node2D
var indo_timer := 0.0
const MAX_INDO_WAIT := 0.4
var procure_saida: Node2D
signal foi()
signal achou_saida()
var brabeza := 0.0:
	set(value):
		brabeza = clamp(value, 0, 20)
var is_ambulancia := false

enum Estados {
	ESPERANDO,
	INDO,
}

@export var texturas: Array[Texture]
@onready var coruja := $Coruja
@onready var sprite := $Sprite


func _ready() -> void:
	$Buzina.pitch_scale = randf_range(0.9, 1.2)
	$Buzina.play()
	if is_ambulancia:
		$Uou.pitch_scale = randf_range(0.9, 1.2)
		$Uou.play()
		$Sprite.hide()
		$AnimatedSprite2D.show()
	else:
		$Sprite.texture = texturas.pick_random()


func _process(delta: float) -> void:
	coruja.rotation = -rotation
	match estado:
		Estados.ESPERANDO:
			global_position = indo_target_pos.global_position
			global_rotation = indo_target_pos.global_rotation
			if procure_saida:
				var distancia := global_position.distance_to(procure_saida.global_position)
				if distancia < 200:
					brabeza += delta * (24 if is_ambulancia else 4)
					Brabeza.brabeza += delta * (24 if is_ambulancia else 4)
					achou_saida.emit()
			else:
				brabeza += delta * (4 if is_ambulancia else 1)
				Brabeza.brabeza += delta * (4 if is_ambulancia else 1)
		Estados.INDO:
			indo_timer += delta
			brabeza -= delta * 20
			global_position = lerp(indo_initial_pos.global_position, indo_target_pos.global_position, remap(indo_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
			global_rotation = lerp_angle(indo_initial_pos.global_rotation, indo_target_pos.global_rotation, remap(indo_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
			if indo_timer >= MAX_INDO_WAIT:
				estado = Estados.ESPERANDO
				foi.emit()
	var scale_scale := remap(brabeza, 0, 20, 1.0, 1.2)
	scale = Vector2(scale_scale, scale_scale)
	sprite.offset = lerp(sprite.offset, Vector2(randf_range(-brabeza / 2, brabeza / 2), randf_range(-brabeza / 2, brabeza / 2)), 0.5)
	coruja.offset = sprite.offset
	modulate = Color(1.0, remap(brabeza, 0, 20, 1.0, 0.0), remap(brabeza, 0, 20, 1.0, 0.0))
	
