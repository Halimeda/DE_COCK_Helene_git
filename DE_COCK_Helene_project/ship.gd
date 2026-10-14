extends CharacterBody2D


@export var maxSpeed = 300.0

func _physics_process(delta: float) -> void:
	# Create a vector directly by checking individual keys manually
	var direction := Vector2.ZERO
	
	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")
	
	if Input.is_key_pressed(KEY_LEFT):  direction.x -= 1
	if Input.is_key_pressed(KEY_RIGHT): direction.x += 1
	if Input.is_key_pressed(KEY_UP):    direction.y -= 1
	if Input.is_key_pressed(KEY_DOWN):  direction.y += 1
	direction = direction.normalized()

	# Test print to output window (Look at your Output panel at the bottom!)
	if direction != Vector2.ZERO:
		print("Vector detected: ", direction)
		
	# Apply basic movement to test
	velocity = direction * 300.0
	move_and_slide()
