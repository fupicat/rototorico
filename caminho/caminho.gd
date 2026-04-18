class_name Caminho
extends Node2D


const CARRO = preload("res://carro/carro.tscn")
const PEDESTRE = preload("res://pedestre/pedestre.tscn")

@onready var pos: Array[Pos] = [$Pos0, $Pos1, $Pos2, $Pos3, $Pos4]
@onready var rotatoria: Rotatoria = %Rotatoria
@onready var timer_carros := $TimerCarros
@onready var timer_pedestres := $TimerPedestres
@export var oposto: Caminho
var bloqueado := false
var pedestres: Array[Pedestre] = []


func _ready() -> void:
	timer_carros.wait_time = randf_range(0.3, 2.0)
	timer_carros.start()
	timer_pedestres.wait_time = randf_range(1.0, 2.0)
	timer_pedestres.start()


func _process(_delta: float) -> void:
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
	if pos[0].carro:
		await pos[0].liberou
	var carro = CARRO.instantiate() as Carro
	add_child(carro)
	carro.indo_target_pos = pos[0]
	pos[0].carro = carro
	carro.global_position = pos[0].global_position
	timer_carros.wait_time = randf_range(0.3, 2.0)
	timer_carros.start()


func _on_timer_pedestres_timeout() -> void:
	timer_pedestres.wait_time = randf_range(1.0, 2.0)
	timer_pedestres.start()
	if pedestres.size() > 10:
		return
	var pedestre = PEDESTRE.instantiate() as Pedestre
	pedestres.append(pedestre)
	add_child(pedestre)
	pedestre.global_position = $SpawnerPedestre.global_position
	pedestre.direcao = Vector2.UP.rotated(rotation)
	pedestre.tree_exiting.connect(func():
		pedestres.erase(pedestre)
	)


func _on_button_toggled(toggled_on: bool) -> void:
	bloqueado = toggled_on
	$NaoPedestrar/CollisionShape2D.disabled = toggled_on
