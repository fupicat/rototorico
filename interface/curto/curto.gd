extends TextureProgressBar

signal anao()
signal asim()

var deu_curto := false


func _ready() -> void:
	$"../Caminho".bloqueado_mudou.connect(_on_bloqueado_mudou)
	$"../Caminho2".bloqueado_mudou.connect(_on_bloqueado_mudou)
	$"../Caminho3".bloqueado_mudou.connect(_on_bloqueado_mudou)
	$"../Caminho4".bloqueado_mudou.connect(_on_bloqueado_mudou)


func _process(delta: float) -> void:
	value -= delta * 10
	if deu_curto and value == 0:
		$AnimationPlayer.play("RESET")
		deu_curto = false
		asim.emit()


func _on_bloqueado_mudou(_novo: bool) -> void:
	value += 10
	if value == 100:
		$Curto.play()
		$Boom.play()
		$AnimationPlayer.play("pulsar")
		deu_curto = true
		anao.emit()
