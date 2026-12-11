
extends CharacterBody2D

@export var speed: int = 400
var angular_speed: float = PI
var margin:= Vector2(24, 24)
var world_bounds: Rect2

@onready var flame = $Flame

func _ready() -> void:
	world_bounds = get_viewport_rect()

func _physics_process(delta):
	var direction := Input.get_axis("ui_left", "ui_right")
	rotation += angular_speed * direction * delta

	var forward := Vector2.UP.rotated(rotation)
	var thrusting := Input.is_action_pressed("ui_up")

	if thrusting:
		velocity = forward * speed
	elif Input.is_action_pressed("ui_down"):
		velocity = -forward * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()

	# Keep the player inside the world
	global_position = global_position.clamp(
		world_bounds.position + margin,
		world_bounds.end - margin
	)

	flame.visible = thrusting
	if thrusting:
		flame.scale.y = randf_range(0.6, 1.5) 
