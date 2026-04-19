class_name Pedestre
extends Area2D


const SPEED = 300
var direcao: Vector2
var estado := Estados.ANDANDO
@onready var raio := $RayCast2D
var esta_atravessando := false
var brabeza := 0.0
signal galinaceos()
@onready var anim := $AnimationPlayer

enum Estados {
	ESPERANDO,
	ANDANDO,
	CORRENDO,
}

func _ready() -> void:
	global_rotation = 0.0
	raio.target_position = direcao * 70
	print(direcao)
	if direcao.is_equal_approx(Vector2.UP):
		anim.play("cima")
	if direcao.is_equal_approx(Vector2.DOWN):
		anim.play("baixo")
	if direcao.is_equal_approx(Vector2.RIGHT):
		anim.play("direita")
	if direcao.is_equal_approx(Vector2.LEFT):
		anim.play("esquerda")


func _process(delta: float) -> void:
	match estado:
		Estados.ESPERANDO:
			if anim.is_playing():
				anim.pause()
			brabeza += delta
			Brabeza.brabeza += delta
			if not raio.is_colliding():
				estado = Estados.ANDANDO
		Estados.ANDANDO:
			if not anim.is_playing():
				anim.play()
			brabeza -= delta
			global_position += direcao * SPEED * delta
			if raio.is_colliding() and raio.get_collider().get_parent() == get_parent():
				estado = Estados.ESPERANDO
		Estados.CORRENDO:
			anim.speed_scale = 4
			global_position += direcao * SPEED * 4 * delta


func _on_area_entered(area: Area2D) -> void:
	if estado == Estados.ANDANDO and area.name == "NaoPedestrar":
		$Got.show()
		estado = Estados.CORRENDO
	if area.name == "Galinheiro":
		galinaceos.emit()
