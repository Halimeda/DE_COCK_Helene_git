class_name GameController

extends Node2D

const ASTEROID: PackedScene = preload("res://instanceScenes/enemies.tscn")
const GAME_OVER: PackedScene = preload("res://instanceScenes/game_over_scene.tscn")

@export var max_asteroids: int = 10

@onready var gui: GameUI = $Gui
@onready var ship: PlayerShip = $ship
@onready var spawn_points: Array[Marker2D] = _get_spawn_points()
@onready var spawn_timer: Timer = $SpawnTimer


const MARGINSPAWN: int = 25


func _get_spawn_points() -> Array[Marker2D]:
	var points: Array[Marker2D] = []
	for child in $SpawnPoints.get_children():
		if child is Marker2D:
			points.append(child)
	return points


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = true
	# Show the starting values
	gui.update_lives(ship.lives)
	gui.update_score(ship.score)

	ship.died.connect(_on_player_died)
	ship.hurt.connect(gui.update_lives)
	ship.score_changed.connect(gui.update_score)
	ship.visible = false
	gui.visible = false
	spawn_timer.timeout.connect(spawn_asteroid)

func _on_player_died() -> void:
	var final_score: int = ship.score
	for child in get_tree().get_nodes_in_group("enemies"):
		child.queue_free()
	ship.visible = false
	await get_tree().create_timer(0.5).timeout
	var game_over: CanvasLayer = GAME_OVER.instantiate()
	game_over.score = final_score # ← passing the score
	get_tree().change_scene_to_node(game_over)


func spawn_asteroid() -> void:
	if get_tree().get_nodes_in_group("enemies").size() >= max_asteroids:
		return

	var marker: Marker2D = spawn_points.pick_random()
	var screen: Vector2 = get_viewport_rect().size
	var to_marker: Vector2 = marker.global_position - screen / 2
	var offset: Vector2 = Vector2.ZERO

	if abs(to_marker.x) / screen.x > abs(to_marker.y) / screen.y:
		# Left or right marker: spread up and down by half the screen height
		offset.y = randf_range(-screen.y / 2, screen.y / 2) - MARGINSPAWN
	else:
		# Top or bottom marker: spread left and right by half the screen width
		offset.x = randf_range(-screen.x / 2, screen.x / 2) - MARGINSPAWN

	var asteroid: Enemy = ASTEROID.instantiate()
	asteroid.position = marker.global_position + offset
	add_child(asteroid)
