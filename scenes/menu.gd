extends Control

@export var main : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/Jugar.pressed.connect(_jugar, CONNECT_ONE_SHOT)
	$VBoxContainer/Cargar.pressed.connect(_cargar, CONNECT_ONE_SHOT)
	$VBoxContainer/Salir.pressed.connect(_salir, CONNECT_ONE_SHOT)
	
	
func _jugar() -> void:
	General.reset()
	ControladorDatos.guardar()
	get_tree().change_scene_to_packed(main)
	
	
func _cargar() -> void:
	ControladorDatos.cargar()
	get_tree().change_scene_to_packed(main)
	
	
func _salir() -> void:
	get_tree().quit()
