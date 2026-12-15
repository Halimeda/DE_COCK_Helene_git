class_name Bullet

extends Area2D

@export var speed: float = 600.0

var ship: Node = null

func _ready() -> void:
	add_to_group("bullets")
	body_entered.connect(_on_body_entered)

func _physics_process(delta) -> void:
	position += Vector2.UP.rotated(rotation) * speed * delta

	# Destroy the bullet once it's outside the screen
	if not get_viewport_rect().grow(100).has_point(global_position):
		queue_free()
	
func _on_body_entered(body) -> void:
		if body.has_method("hit"):
			var score: int = body.hit()
			# Ensure player still exist before adding score
			if is_instance_valid(ship) and score:
				ship.set_score(score)
		queue_free()
