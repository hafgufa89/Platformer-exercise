extends Node2D

@export var niveles : Array[PackedScene]
var nivel_numero := 1
var nivel_actual : Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nivel_numero = General.level
	_crear_nivel()
	
	
func _crear_nivel() -> void:
	General._change_level(nivel_numero)
	nivel_actual = niveles[nivel_numero - 1].instantiate()
	nivel_actual.get_node("Monedas").collected_all.connect(_siguiente_nivel)
	
	#var personaje = get_tree().get_nodes_in_group("personaje")
	var hijos := nivel_actual.get_children()
	for i in hijos.size():
		if hijos[i].is_in_group("personaje"):
			hijos[i].die.connect(_reiniciar_nivel)
			break
			
	add_child.call_deferred(nivel_actual)
	
	
func _borrar_nivel() -> void:
	nivel_actual.queue_free()
	
	
func _reiniciar_nivel() -> void:
	nivel_actual.queue_free()
	_crear_nivel()
	
func _siguiente_nivel() -> void:
	nivel_actual.queue_free()
	nivel_numero += 1
	_crear_nivel()
	
