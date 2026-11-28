extends CharacterBody2D

signal die

const SPEED = 120.0
const JUMP_VELOCITY = -280.0

@export var area_daño : Area2D
var muerto := false


func _init() -> void:
	add_to_group("personaje")


func _ready() -> void:
	area_daño.body_entered.connect(_on_area_2d_body_entered)


func _physics_process(delta: float) -> void:
	if muerto:
		return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if not is_on_floor():
		$AnimatedSprite2D.play("saltar")
	elif velocity.x != 0:
		$AnimatedSprite2D.play("correr")
	else:
		$AnimatedSprite2D.play("idle")
	if velocity.x != 0:
		$AnimatedSprite2D.flip_h = velocity.x > 0
	
	move_and_slide()


func _on_area_2d_body_entered(_body: Node2D) -> void:
	modulate = Color(1.0, 0.0, 0.0, 1)
	$AnimatedSprite2D.stop()
	muerto = true
	General._add_death()
	await get_tree().create_timer(0.5).timeout
	die.emit()
