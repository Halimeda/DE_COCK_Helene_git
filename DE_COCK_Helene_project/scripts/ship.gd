class_name PlayerShip

extends CharacterBody2D

const BULLET: PackedScene = preload("res://instanceScenes/bullet.tscn")

signal hurt(lives)
signal died
signal score_changed(score)

@onready var flame: Sprite2D = $Flame

@export var speed: int = 400
@export var max_lives: int = 5
@export var fire_rate: float = 0.25 # seconds between shots

var lives: int
var angular_speed: float = PI
var margin := Vector2(24, 24)
var world_bounds: Rect2
var is_cooldown: bool = false
var cooldown_time: float = 1.5
var can_shoot: bool = true
var score: int = 0


func set_lives(lives_number) -> void:
	lives += min(lives_number, max_lives)
	hurt.emit(lives)

func get_lives() -> int:
	return lives

func set_score(score_amount) -> void:
	score += score_amount
	score_changed.emit(score)

func get_score() -> int:
	return score

func _ready() -> void:
	world_bounds = get_viewport_rect()
	set_lives(max_lives)

func _physics_process(delta) -> void:
	movement(delta)
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot()


func movement(delta) -> void:
		var direction: float = Input.get_axis("ui_left", "ui_right")
		rotation += angular_speed * direction * delta

		var forward: Vector2 = Vector2.UP.rotated(rotation)
		var thrusting: bool = Input.is_action_pressed("ui_up")

		if thrusting:
			velocity = forward * speed
		elif Input.is_action_pressed("ui_down"):
			velocity = - forward * speed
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


func hit() -> void:
	if is_cooldown:
		return # ignore hits during invincibility
	set_lives(-1)
	if lives <= 0:
		collision_layer = 0
		died.emit()
		return
	start_coolddown()

func start_coolddown() -> void:
	is_cooldown = true
	#change alpha to signal invincibility moment
	var tween: Tween = create_tween().set_loops(int(cooldown_time / 0.5))
	tween.tween_property(self, "modulate:a", 0.2, 0.1)
	tween.tween_property(self, "modulate:a", 1.0, 0.1)
	await get_tree().create_timer(cooldown_time).timeout
	is_cooldown = false

func shoot() -> void:
	can_shoot = false
	var bullet: Area2D = BULLET.instantiate()
	bullet.ship = self
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = $Marker2D.global_position
	bullet.global_rotation = global_rotation
	await get_tree().create_timer(fire_rate).timeout
	can_shoot = true
