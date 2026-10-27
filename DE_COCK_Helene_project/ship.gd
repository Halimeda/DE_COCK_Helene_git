
extends CharacterBody2D

@export var speed: int = 400
var angular_speed: float = PI


func _process(delta):
	var direction: int = 0
	if Input.is_action_pressed("ui_left"):
		direction = -1
	elif Input.is_action_pressed("ui_right"):
		direction = 1

	rotation += angular_speed * direction * delta

	var velocity: Vector2 = Vector2.ZERO
	if Input.is_action_pressed("ui_up") :
		velocity = Vector2.UP.rotated(rotation) * speed
	elif Input.is_action_pressed("ui_down"):
		velocity = Vector2.UP.rotated(rotation) * speed * -1

	position += velocity * delta
