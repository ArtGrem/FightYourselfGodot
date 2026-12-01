extends CanvasLayer

@export var duracion_fade: float = 0.5
@export var tiempo_espera: float = 0.2

@onready var telon: ColorRect = $Telon
var en_transicion: bool = false

func cambiar_escena(ruta_escena: String) -> void:
	if en_transicion:
		return
	en_transicion = true
	
	var tween := create_tween()
	tween.tween_property(telon, "modulate:a", 1.0, duracion_fade)
	await tween.finished

	get_tree().change_scene_to_file(ruta_escena)
	await get_tree().create_timer(tiempo_espera).timeout
	
	var tween_entrada := create_tween()
	tween_entrada.tween_property(telon, "modulate:a", 0.0, duracion_fade)
	await tween_entrada.finished
	
	en_transicion = false
