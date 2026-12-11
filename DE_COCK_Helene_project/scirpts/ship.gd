
extends CharacterBody2D

@export var speed: int = 400
var angular_speed: float = PI
var margin:= Vector2(24, 24)                 # half the player's size
var world_bounds: Rect2

func _ready() -> void:
	world_bounds = get_viewport_rect()

func _process(delta):
	var direction: int = 0
	if Input.is_action_pressed("ui_left"):
		direction = -1
	elif Input.is_action_pressed("ui_right"):
		direction = 1

	rotation += angular_speed * direction * delta

	if Input.is_action_pressed("ui_up") :
		velocity = Vector2.UP.rotated(rotation) * speed
	elif Input.is_action_pressed("ui_down"):
		velocity = Vector2.UP.rotated(rotation) * speed * -1

	position += velocity * delta
	
func _physics_process(delta):
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed * delta 
	move_and_slide()

	# Keep the player inside the world
	global_position = global_position.clamp(
		world_bounds.position + margin,
		world_bounds.end - margin
	)
