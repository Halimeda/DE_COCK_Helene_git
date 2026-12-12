extends Area2D

@export var speed: float = 600.0

func _ready():
	add_to_group("bullets")
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	position += Vector2.UP.rotated(rotation) * speed * delta
	
func _on_body_entered(body):
	if body.has_method("hit"):
		body.hit()
	queue_free()
