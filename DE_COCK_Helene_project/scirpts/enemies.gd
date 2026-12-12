extends RigidBody2D

@onready var sprite: Sprite2D = $Sprite2D


var spin: float = randf_range(-2.0, 2.0)
var min_speed: float = 50.0
var max_speed: float = 150.0
var max_spin: float = 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var center: Vector2 = get_viewport_rect().size / 2
	var direction: Vector2 = global_position.direction_to(center).rotated(randf_range(-0.5, 0.5))
	linear_velocity = direction * randf_range(min_speed, max_speed)
	angular_velocity = randf_range(-max_spin, max_spin)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	sprite.rotation += spin * delta

func _on_body_entered(body: Node) -> void:
	if body.has_method("hit"):
		body.hit()

func hit():
	print('hit asteroid')
	# TODO: split into smaller asteroids, score, explosion...
