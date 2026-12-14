extends RigidBody2D

@onready var sprite: Sprite2D = $Sprite2D
@export var score: int = 50

var spin: float = randf_range(-2.0, 2.0)
var min_speed: float = 100.0
var max_speed: float = 300.0
var max_spin: float = 2.0
var is_hit: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var center: Vector2 = get_viewport_rect().size / 2
	var direction: Vector2 = global_position.direction_to(center).rotated(randf_range(-0.5, 0.5))
	linear_velocity = direction * randf_range(min_speed, max_speed)
	angular_velocity = randf_range(-max_spin, max_spin)
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_damp = 0
	angular_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	angular_damp = 0
	add_to_group("enemies")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	sprite.rotation += spin * delta
	# Destroy the asteroid once it's outside the screen
	if not get_viewport_rect().grow(100).has_point(global_position):
		queue_free()

func _on_body_entered(body: Node) -> void:
	if body.has_method("hit"):
		body.hit()

func hit():
	# Avoid add same score 2 times
	if is_hit:
		return 0
	is_hit = true
	print('hit asteroid')
	queue_free()
	return score
	# TODO: split into smaller asteroids, explosion...
