extends ProgressBar

var perdeu := false
@onready var nv1 := $Eba
@onready var nv2 := $Erm
@onready var nv3 := $Huh
@onready var nv4 := $Grrrr
var qual_nivel := 1:
	set(value):
		qual_nivel = value
		$AnimationPlayer.play("pop")
const EXPLOSAO = preload("res://explosao/explosao.tscn")


func _process(delta: float) -> void:
	if perdeu:
		return
	value = Brabeza.brabeza
	nv1.hide()
	nv2.hide()
	nv3.hide()
	nv4.hide()
	if value < 25:
		nv1.show()
		if qual_nivel != 1:
			$Eba/AudioStreamPlayer.play()
			qual_nivel = 1
	elif value < 50:
		nv2.show()
		if qual_nivel != 2:
			$Erm/AudioStreamPlayer.play()
			qual_nivel = 2
	elif value < 75:
		nv3.show()
		if qual_nivel != 3:
			$Huh/AudioStreamPlayer.play()
			qual_nivel = 3
	else:
		nv4.show()
		if qual_nivel != 4:
			$Grrrr/AudioStreamPlayer.play()
			qual_nivel = 4
	if value > 75:
		nv4.offset = lerp(nv4.offset, Vector2(randf_range(remap(value, 75, 100, 0, -50), remap(value, 75, 100, 0, 50)), randf_range(remap(value, 75, 100, 0, -50), remap(value, 75, 100, 0, 50))), 0.5)
	if value == 100.0:
		perdeu = true
		$"../GameOver".game_over()
		$"../Tempo/Tempo".parado = true
		var explosao := EXPLOSAO.instantiate()
		get_parent().add_child(explosao)
		explosao.scale = Vector2(3, 3)
		explosao.global_position = nv4.global_position
		hide()
