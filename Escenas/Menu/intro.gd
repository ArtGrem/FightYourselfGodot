extends Node2D

@export_file("*.tscn") var escena_menu: String
@export var duracion_logo := 3.0
@export var velocidad_escritura := 0.5

@onready var logo: TextureRect = %Logo
@onready var texto_saltar: Label = %TextoSaltar

var tween_logo: Tween
var puede_saltar : bool = false
var saliendo: bool = false

func _ready() -> void:
	tween_logo = create_tween()
	tween_logo.tween_property(logo, "modulate:a", 1.0, 0.8)
	tween_logo.tween_interval(duracion_logo)
	tween_logo.tween_callback(_ir_al_menu)
	
	#Espera 1 segundos antes de poder saltar
	await get_tree().create_timer(1.0).timeout
	if saliendo:
		return
	puede_saltar = true
	
	var tween_texto := create_tween()
	tween_texto.tween_property(texto_saltar, "visible_ratio", 1.0, velocidad_escritura)

func _unhandled_input(event: InputEvent) -> void:
	if not puede_saltar or saliendo:
		return
		
	if event.is_pressed() and not event.is_echo():
		_ir_al_menu()

func _ir_al_menu() -> void:
	if saliendo:
		return
	saliendo = true
	
	if tween_logo and tween_logo.is_valid():
		tween_logo.kill()
		
	Transicion.cambiar_escena(escena_menu)
