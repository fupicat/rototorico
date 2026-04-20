class_name Pedestre
extends Area2D


const EXPLOSAO = preload("res://explosao/explosao.tscn")
const SPEED = 300
var direcao: Vector2
var estado := Estados.ANDANDO
@onready var raio := $RayCast2D
var esta_atravessando := false
var brabeza := 0.0:
	set(value):
		brabeza = clamp(value, 0, 20)
signal galinaceos()
@onready var anim := $AnimationPlayer
@onready var sprite := $Sprite
var is_ladrao := false
var correu := false

enum Estados {
	ESPERANDO,
	ANDANDO,
	CORRENDO,
}


func _ready() -> void:
	if is_ladrao:
		$AudioStreamPlayer2.pitch_scale = randf_range(0.9, 1.4)
		$AudioStreamPlayer2.play()
	else:
		$AudioStreamPlayer.pitch_scale = randf_range(0.9, 1.4)
		$AudioStreamPlayer.play()
	global_rotation = 0.0
	raio.target_position = direcao * 70
	if direcao.is_equal_approx(Vector2.UP):
		anim.play("cima" + ("_ladrao" if is_ladrao else ""))
	if direcao.is_equal_approx(Vector2.DOWN):
		anim.play("baixo" + ("_ladrao" if is_ladrao else ""))
	if direcao.is_equal_approx(Vector2.RIGHT):
		anim.play("direita" + ("_ladrao" if is_ladrao else ""))
	if direcao.is_equal_approx(Vector2.LEFT):
		anim.play("esquerda" + ("_ladrao" if is_ladrao else ""))
	if not is_ladrao:
		$Button.queue_free()


func _process(delta: float) -> void:
	match estado:
		Estados.ESPERANDO:
			if anim.is_playing():
				anim.pause()
			if not is_ladrao:
				brabeza += delta
				Brabeza.brabeza += delta
			if not raio.is_colliding():
				estado = Estados.ANDANDO
		Estados.ANDANDO:
			brabeza -= delta * 20
			if not anim.is_playing():
				anim.play()
			brabeza -= delta
			global_position += direcao * SPEED * delta
			if raio.is_colliding() and raio.get_collider().get_parent() == get_parent():
				estado = Estados.ESPERANDO
		Estados.CORRENDO:
			if not correu:
				$Whoosh.pitch_scale = randf_range(1.5, 3.0)
				$Whoosh.play()
				correu = true
			brabeza -= delta * 20
			anim.speed_scale = 4
			global_position += direcao * SPEED * 4 * delta
	var scale_scale := remap(brabeza, 0, 20, 1.0, 1.2)
	scale = Vector2(scale_scale, scale_scale)
	sprite.offset = lerp(sprite.offset, Vector2(randf_range(-brabeza / 2, brabeza / 2), randf_range(-brabeza / 2, brabeza / 2)), 0.5)
	modulate = Color(1.0, remap(brabeza, 0, 20, 1.0, 0.0), remap(brabeza, 0, 20, 1.0, 0.0))


func _on_area_entered(area: Area2D) -> void:
	if estado == Estados.ANDANDO and area.name == "NaoPedestrar":
		$Got.show()
		estado = Estados.CORRENDO
	if area.name == "Galinheiro":
		if is_ladrao:
			Brabeza.brabeza += 30
		galinaceos.emit()


func _on_button_pressed() -> void:
	var explosao := EXPLOSAO.instantiate()
	get_parent().add_child(explosao)
	var scale_scale := randf_range(0.4, 0.6)
	explosao.scale = Vector2(scale_scale, scale_scale)
	explosao.global_position = global_position
	queue_free()
	Brabeza.brabeza -= 30
