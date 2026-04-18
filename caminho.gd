class_name Caminho
extends Node


const CARRO = preload("res://carro/carro.tscn")

@onready var posicoes: Array[Pos] = [$Pos0, $Pos1, $Pos2, $Pos3, $Pos4]
@onready var rotatoria: Rotatoria = %Rotatoria
var bloqueado := false

signal entre_aqui(follow: Follow)


func _ready() -> void:
	var carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout
	carro = CARRO.instantiate() as Carro
	carro.caminho = self
	add_child(carro)
	await get_tree().create_timer(1.0).timeout


func _process(_delta: float) -> void:
	for follow in rotatoria.follows:
		if follow.carro:
			continue
		var distancia := posicoes[2].global_position.distance_to(follow.global_position)
		if distancia < 200:
			entre_aqui.emit(follow)
			break
