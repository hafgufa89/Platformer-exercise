extends RigidBody2D

var _is_ready := false

func _ready() -> void:
	if $RayCast2D.is_colliding():
		print($RayCast2D.get_collision_point())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if $RayCast2D.is_colliding():
		if _is_ready:
			freeze = false
		else:
			$RayCast2D.target_position.y = $RayCast2D.get_collision_point().y - position.y
			$RayCast2D.collision_mask -= 1
			_is_ready = true
