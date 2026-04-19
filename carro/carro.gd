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
var brabeza := 0.0

enum Estados {
	ESPERANDO,
	INDO,
}

@export var texturas: Array[Texture]
@onready var coruja := $Coruja


func _ready() -> void:
	$Sprite.texture = texturas.pick_random()


func _process(delta: float) -> void:
	coruja.rotation = -rotation
	match estado:
		Estados.ESPERANDO:
			brabeza += delta
			Brabeza.brabeza += delta
			global_position = indo_target_pos.global_position
			global_rotation = indo_target_pos.global_rotation
			if procure_saida:
				if global_position.distance_to(procure_saida.global_position) < 200:
					achou_saida.emit()
		Estados.INDO:
			indo_timer += delta
			global_position = lerp(indo_initial_pos.global_position, indo_target_pos.global_position, remap(indo_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
			global_rotation = lerp_angle(indo_initial_pos.global_rotation, indo_target_pos.global_rotation, remap(indo_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
			if indo_timer >= MAX_INDO_WAIT:
				estado = Estados.ESPERANDO
				foi.emit()
	#if entrando:
		#entrando_timer += delta
		#global_position = lerp(caminho.posicoes[2].global_position, entrando.global_position, remap(entrando_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
		#global_rotation = lerp_angle(caminho.posicoes[2].global_rotation, entrando.global_rotation, remap(entrando_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
		#if entrando_timer >= MAX_INDO_WAIT:
			#entrou = entrando
			#reparent(entrando)
			#position = Vector2.ZERO
			#entrando = null
		#return
	#if saindo:
		#entrando_timer += delta
		#global_position = lerp(entrou.global_position, saindo.global_position, remap(entrando_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
		#global_rotation = lerp_angle(entrou.global_rotation, saindo.global_rotation, remap(entrando_timer, 0.0, MAX_INDO_WAIT, 0.0, 1.0))
		#if entrando_timer >= MAX_INDO_WAIT:
			#entrou = null
			#saindo = null
			#reparent(caminho)
			#var tween := create_tween()
			#tween.tween_property(self, "global_position", caminho.posicoes[3].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
			#tween.tween_property(self, "global_position", caminho.posicoes[4].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
			#await tween.finished
			#queue_free()
		#return
	#if entrou:
		#if global_position.distance_to(caminho.posicoes[3].global_position) < 200:
			#saindo = caminho.posicoes[3]
			#entrando_timer = 0.0
