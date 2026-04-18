class_name Pedestre
extends Area2D


const SPEED = 300
var direcao: Vector2
var estado := Estados.ANDANDO
@onready var raio := $RayCast2D
var esta_atravessando := false

enum Estados {
	ESPERANDO,
	ANDANDO,
	CORRENDO,
}


func _process(delta: float) -> void:
	match estado:
		Estados.ESPERANDO:
			if not raio.is_colliding():
				estado = Estados.ANDANDO
		Estados.ANDANDO:
			position += direcao * SPEED * delta
			if raio.is_colliding():
				estado = Estados.ESPERANDO
		Estados.CORRENDO:
			position += direcao * SPEED * 4 * delta
			if raio.is_colliding():
				estado = Estados.ESPERANDO


func _on_area_entered(_area: Area2D) -> void:
	if estado == Estados.ANDANDO:
		estado = Estados.CORRENDO
