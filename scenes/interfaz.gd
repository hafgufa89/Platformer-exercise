extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	General.death_update.connect(update_label)
	update_label()
	
func update_label() -> void:
	$Muertes.text = "Muertes: %s" % General.deaths
