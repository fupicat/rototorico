class_name Carro
extends Node2D

@export var caminho: Caminho
var entrando: Follow
var entrando_posicao_inicial: Vector2
var entrando_timer := 0.0
const MAX_ENTRANDO_TIMER := 0.4
var entrou: Follow
var saindo: Pos


func _ready() -> void:
	global_position = caminho.posicoes[0].global_position
	if caminho.posicoes[1].carro:
		await caminho.posicoes[1].liberou
	var tween := create_tween()
	tween.tween_property(self, "global_position", caminho.posicoes[1].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	caminho.posicoes[1].carro = self
	await tween.finished
	if caminho.posicoes[2].carro:
		await caminho.posicoes[2].liberou
	tween = create_tween()
	tween.tween_property(self, "global_position", caminho.posicoes[2].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN_OUT)
	caminho.posicoes[1].carro = null
	caminho.posicoes[2].carro = self
	await tween.finished
	caminho.entre_aqui.connect(entre_aqui)


func entre_aqui(follow: Follow):
		caminho.posicoes[2].carro = null
		entrando = follow
		entrando_timer = 0.0
		follow.carro = self
		caminho.entre_aqui.disconnect(entre_aqui)


func _process(delta: float) -> void:
	if entrando:
		entrando_timer += delta
		global_position = lerp(caminho.posicoes[2].global_position, entrando.global_position, remap(entrando_timer, 0.0, MAX_ENTRANDO_TIMER, 0.0, 1.0))
		global_rotation = lerp(caminho.posicoes[2].global_rotation, entrando.global_rotation, remap(entrando_timer, 0.0, MAX_ENTRANDO_TIMER, 0.0, 1.0))
		if entrando_timer >= MAX_ENTRANDO_TIMER:
			entrou = entrando
			reparent(entrando)
			position = Vector2.ZERO
			entrando = null
		return
	if saindo:
		entrando_timer += delta
		global_position = lerp(entrou.global_position, saindo.global_position, remap(entrando_timer, 0.0, MAX_ENTRANDO_TIMER, 0.0, 1.0))
		global_rotation = lerp(entrou.global_rotation, saindo.global_rotation, remap(entrando_timer, 0.0, MAX_ENTRANDO_TIMER, 0.0, 1.0))
		if entrando_timer >= MAX_ENTRANDO_TIMER:
			entrou = null
			saindo = null
			reparent(caminho)
			var tween := create_tween()
			tween.tween_property(self, "global_position", caminho.posicoes[3].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
			tween.tween_property(self, "global_position", caminho.posicoes[4].global_position, 0.5).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
			await tween.finished
			queue_free()
		return
	if entrou:
		if caminho.bloqueado:
			return
		if global_position.distance_to(caminho.posicoes[3].global_position) < 200:
			saindo = caminho.posicoes[3]
			entrando_timer = 0.0
