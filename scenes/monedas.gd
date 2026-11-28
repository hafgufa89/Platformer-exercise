extends Node2D

signal collected_all

var monedas_recogidas := 0
var total_monedas : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var monedas = get_children()
	total_monedas = monedas.size()
	for moneda in monedas:
		moneda.recogida.connect(_sumar_moneda)


func _sumar_moneda() -> void:
	monedas_recogidas += 1
	if (monedas_recogidas >= total_monedas):
		collected_all.emit()
