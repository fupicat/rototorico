class_name Caminho
extends Node2D


const CARRO = preload("res://carro/carro.tscn")
const PEDESTRE = preload("res://pedestre/pedestre.tscn")
const VERDE = preload("res://caminho/verde.png")
const VERMELHO = preload("res://caminho/vermelho.png")
const EXPLOSAO = preload("res://explosao/explosao.tscn")

@onready var pos: Array[Pos] = [$Pos0, $Pos1, $Pos2, $Pos3, $Pos4]
@onready var rotatoria: Rotatoria = %Rotatoria
@onready var timer_carros := $TimerCarros
@onready var timer_pedestres := $TimerPedestres
@onready var curto := $"../Curto"
@export var oposto: Caminho
@export var dificuldades: Array[DificuldadeTime]
var difa: int = 0
@onready var dificuldade_atual := dificuldades[0].dificuldade
@onready var time_to_proxima_dificuldade: float = dificuldades[1].tempo_necessario
signal bloqueado_mudou(novo: bool)
var bloqueado := false:
	set(value):
		bloqueado = value
		bloqueado_mudou.emit(value)
var pedestres: Array[Pedestre] = []
var max_pedestres := 3
var timer := 0.0


func _ready() -> void:
	timer_carros.wait_time = randf_range(dificuldade_atual.min_carros_tempo, dificuldade_atual.max_carros_tempo)
	timer_carros.start()
	timer_pedestres.wait_time = randf_range(dificuldade_atual.min_pedestre_tempo, dificuldade_atual.max_pedestre_tempo)
	timer_pedestres.start()
	curto.anao.connect(func():
		$Sinal/Sprite.hide()
		$Sinal/Quebrado.show()
		$Button.disabled = true
		$Sinal/Quebrado/AnimationPlayer.play("boing")
		await $Sinal/Quebrado/AnimationPlayer.animation_finished
		$Button.disabled = false
		$Sinal/Quebrado/AnimationPlayer.play("pulsar")
	)
	curto.asim.connect(func():
		$Sinal/Sprite.show()
		$Sinal/Quebrado.hide()
		$Sinal/AnimationPlayer.play("boing")
	)


func _process(delta: float) -> void:
	timer += delta
	if difa != dificuldades.size() - 1 and timer >= time_to_proxima_dificuldade:
		difa += 1
		dificuldade_atual = dificuldades[difa].dificuldade
		if difa != dificuldades.size() - 1:
			time_to_proxima_dificuldade = dificuldades[difa+1].tempo_necessario
		timer_carros.wait_time = randf_range(dificuldade_atual.min_carros_tempo, dificuldade_atual.max_carros_tempo)
		timer_carros.start()
		timer_pedestres.wait_time = randf_range(dificuldade_atual.min_pedestre_tempo, dificuldade_atual.max_pedestre_tempo)
		timer_pedestres.start()
	for i in range(pos.size()):
		var carro := pos[i].carro
		if carro and carro.estado == Carro.Estados.ESPERANDO and not pos[i+1].carro:
			if i == 2:
				for follow in rotatoria.follows:
					if bloqueado:
						break
					if follow.carro:
						continue
					var distancia := pos[2].global_position.distance_to(follow.global_position)
					if distancia < 230:
						pos[i].carro = null
						follow.carro = carro
						carro.indo_initial_pos = pos[i]
						carro.indo_target_pos = follow
						carro.estado = Carro.Estados.INDO
						carro.procure_saida = pos[i+1]
						carro.achou_saida.connect(func():
							if pos[i+1].carro or oposto.bloqueado:
								return
							carro.procure_saida = null
							follow.carro = null
							pos[i+1].carro = carro
							carro.indo_initial_pos = follow
							carro.indo_target_pos = pos[i+1]
							carro.estado = Carro.Estados.INDO
						)
						break
			else:
				pos[i].carro = null
				pos[i+1].carro = carro
				carro.indo_initial_pos = pos[i]
				carro.indo_target_pos = pos[i+1]
				carro.estado = Carro.Estados.INDO
				if i == 3:
					carro.foi.connect(func():
						pos[i+1].carro = null
						carro.queue_free()
					)


func _on_timer_carros_timeout() -> void:
	if pos[1].carro:
		await pos[1].liberou
	var carro = CARRO.instantiate() as Carro
	if randf() < dificuldade_atual.chance_ambulancia:
		carro.is_ambulancia = true
	add_child(carro)
	carro.indo_target_pos = pos[0]
	pos[0].carro = carro
	carro.global_position = pos[0].global_position
	timer_carros.wait_time = randf_range(dificuldade_atual.min_carros_tempo, dificuldade_atual.max_carros_tempo)
	timer_carros.start()


func _on_timer_pedestres_timeout() -> void:
	timer_pedestres.wait_time = randf_range(dificuldade_atual.min_pedestre_tempo, dificuldade_atual.max_pedestre_tempo)
	timer_pedestres.start()
	if pedestres.size() >= max_pedestres:
		return
	var pedestre = PEDESTRE.instantiate() as Pedestre
	if randf() < dificuldade_atual.chance_ladrao:
		pedestre.is_ladrao = true
	pedestres.append(pedestre)
	pedestre.direcao = Vector2.UP.rotated(rotation)
	pedestre.galinaceos.connect(func():
		$Pop.pitch_scale = randf_range(1.0, 2.0)
		$Pop.play()
		$Galinheiro/AnimationPlayer.stop()
		$Galinheiro/AnimationPlayer.play("entra")
		pedestre.queue_free()
	)
	pedestre.tree_exiting.connect(func():
		pedestres.erase(pedestre)
	)
	add_child(pedestre)
	pedestre.global_position = $SpawnerPedestre.global_position


func _on_button_toggled(toggled_on: bool) -> void:
	if curto.deu_curto:
		return
	$Click.pitch_scale = randf_range(0.8, 1.2)
	$Click.play()
	bloqueado = toggled_on
	$NaoPedestrar/Faixa/AnimationPlayer.play("in" if toggled_on else "out")
	$Sinal/AnimationPlayer.stop()
	$Sinal/Sprite.texture = VERDE if toggled_on else VERMELHO
	$Sinal/AnimationPlayer.play("boing")
	$NaoPedestrar/CollisionShape2D.disabled = toggled_on


func _on_game_over_perdeu() -> void:
	timer_carros.stop()
	timer_pedestres.stop()
	for child in get_children():
		if child is Carro or child is Pedestre:
			await get_tree().create_timer(0.2).timeout
			var explosao := EXPLOSAO.instantiate()
			explosao.scale = Vector2(0.5, 0.5)
			explosao.get_node("AudioStreamPlayer").volume_db = -5
			get_parent().add_child(explosao)
			explosao.global_position = child.global_position
			child.queue_free()
