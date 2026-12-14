extends Node2D

const ASTEROID = preload("res://instanceScenes/enemies.tscn")
const GAME_OVER = preload("res://instanceScenes/game_over_scene.tscn")

@export var max_asteroids : int = 10

@onready var gui = $Gui
@onready var ship = $ship
@onready var spawn_points = $SpawnPoints.get_children()
@onready var spawn_timer = $SpawnTimer


const MARGINSPAWN: int = 25


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = true
	# Show the starting values
	gui.update_lives(ship.lives)
	gui.update_score(ship.score)

	ship.hurt.connect(_on_player_lives_changed)
	ship.died.connect(_on_player_died)
	ship.hurt.connect(gui.update_lives)
	ship.score_changed.connect(gui.update_score)
	_on_player_lives_changed(ship.lives) # show the starting lives

	print(spawn_timer)
	print("test")
	spawn_timer.timeout.connect(spawn_asteroid)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_player_lives_changed(lives):
	print("Lives: %d" % lives)

func _on_player_died():
	var final_score: int = ship.score
	await get_tree().create_timer(1.5).timeout
	var game_over = GAME_OVER.instantiate()
	game_over.score = final_score   # ← passing the score
	get_tree().change_scene_to_node(game_over)


func spawn_asteroid():
	if get_tree().get_nodes_in_group("enemies").size() >= max_asteroids:
		return

	var marker: Marker2D = spawn_points.pick_random()
	var screen := get_viewport_rect().size
	var to_marker := marker.global_position - screen / 2
	var offset := Vector2.ZERO

	if abs(to_marker.x) / screen.x > abs(to_marker.y) / screen.y:
		# Left or right marker: spread up and down by half the screen height
		offset.y = randf_range(-screen.y / 2, screen.y / 2) - MARGINSPAWN
	else:
		# Top or bottom marker: spread left and right by half the screen width
		offset.x = randf_range(-screen.x / 2, screen.x / 2) - MARGINSPAWN

	var asteroid = ASTEROID.instantiate()
	asteroid.position = marker.global_position + offset
	add_child(asteroid)
