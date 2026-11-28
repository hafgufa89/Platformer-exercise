extends Node

signal death_update

var level := 1
var deaths := 0

func _change_level(new_level: int) -> void:
	level = new_level

func _add_death() -> void:
	deaths += 1
	death_update.emit()
	ControladorDatos.guardar()
	
	
func reset() -> void:
	level = 1
	deaths = 0
