extends Area2D

signal recogida

@export var audio : AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_recogida)
	_animaciones()

func _recogida(_body) -> void:
	audio.reparent(get_parent())
	audio.play()
	recogida.emit()
	queue_free()

func _animaciones() -> void:
	var tween := create_tween()
	tween.set_loops(0)
	tween.tween_property(self, "position:y", position.y - 5, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position:y", position.y + 0, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
