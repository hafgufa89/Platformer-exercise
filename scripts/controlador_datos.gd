extends Node

@export var datos : DatosPartida
const PATH = "res://datos.tres"

func _init() -> void:
	datos = DatosPartida.new()

func guardar() -> void:
	datos.nivel = General.level
	datos.muertes = General.deaths
	ResourceSaver.save(datos, PATH)
	
	
func cargar() -> void:
	var tres = ResourceLoader.load(PATH)
	if tres:
		datos = tres
		General.level = datos.nivel
		General.deaths = datos.muertes 
