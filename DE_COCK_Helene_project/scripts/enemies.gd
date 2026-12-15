class_name Enemy

extends RigidBody2D

enum Size {LARGE, MEDIUM, SMALL}

const SCALES: Array[float] = [2.0, 1.5, 0.9]
const SCORES: Array[int] = [50, 100, 150]

@export var large_textures: Array[Texture2D] = []
@export var medium_textures: Array[Texture2D] = []
@export var small_textures: Array[Texture2D] = []

@export var size: Size = Size.LARGE
@export var split_angle: float = 45.0
@export var split_speed_boost: float = 1.2

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

var spin: float = randf_range(-2.0, 2.0)
var min_speed: float = 100.0
var max_speed: float = 300.0
var max_spin: float = 2.0
var is_hit: bool = false
var start_velocity := Vector2.ZERO
var target_speed: float = 0.0


func _ready() -> void:
	add_to_group("enemies")

	# Pick a random texture from the matching size array
	var pool: Array[Texture2D] = []
	match size:
		Size.LARGE:
			pool = large_textures
		Size.MEDIUM:
			pool = medium_textures
		Size.SMALL:
			pool = small_textures

	if not pool.is_empty():
		sprite.texture = pool.pick_random()

	# Apply the size
	sprite.scale = Vector2.ONE * SCALES[size]
	collision.scale = Vector2.ONE * SCALES[size]

	if collision.shape is CircleShape2D and sprite.texture != null:
		collision.shape = collision.shape.duplicate()
		collision.shape.radius = (sprite.texture.get_width() * 0.25)


	# No slowing down in space
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_damp = 0.0
	angular_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	angular_damp = 0.0
	
	var mat: PhysicsMaterial = PhysicsMaterial.new()
	mat.bounce = 1.0
	mat.friction = 0.0
	physics_material_override = mat

	if start_velocity != Vector2.ZERO:
		# Piece from a split: use the direction given by the parent
		linear_velocity = start_velocity
	else:
		# New asteroid from a spawn point: fly toward the screen center
		var center: Vector2 = get_viewport_rect().size / 2
		var direction: Vector2 = global_position.direction_to(center).rotated(randf_range(-0.5, 0.5))
		linear_velocity = direction * randf_range(min_speed, max_speed)

	target_speed = linear_velocity.length()
	angular_velocity = randf_range(-max_spin, max_spin)


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length_squared() > 0.01:
		state.linear_velocity = state.linear_velocity.normalized() * target_speed
	else:
		state.linear_velocity = Vector2.RIGHT.rotated(randf() * TAU) * target_speed


func _process(delta: float) -> void:
	sprite.rotation += spin * delta
	# Destroy the asteroid once it's outside the screen
	if not get_viewport_rect().grow(100).has_point(global_position):
		queue_free()


func _on_body_entered(body: Node) -> void:
	if body.has_method("hit"):
		body.hit()


func hit() -> int:
	# Avoid adding the same score twice
	if is_hit:
		return 0
	is_hit = true
	if size != Size.SMALL:
		split()
	queue_free()
	return SCORES[size]

func next_size() -> Size:
	match size:
		Size.LARGE:
			return Size.MEDIUM
		Size.MEDIUM:
			return Size.SMALL
		Size.SMALL:
			return Size.SMALL
	return Size.SMALL

func split() -> void:
	var direction: Vector2 = linear_velocity.normalized()
	if direction == Vector2.ZERO:
		direction = Vector2.RIGHT
	var speed: float = target_speed * split_speed_boost

	for side in [-1, 1]:
		var piece_direction: Vector2 = direction.rotated(deg_to_rad(split_angle) * side)
		var piece: RigidBody2D = load(scene_file_path).instantiate()
		piece.size = next_size()
		piece.start_velocity = piece_direction * speed
		piece.position = global_position + piece_direction * 20.0
		get_parent().call_deferred("add_child", piece)
