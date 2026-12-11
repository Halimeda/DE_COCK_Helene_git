extends Node2D

@onready var ship = $ship

func _ready():
	ship.hurt.connect(_on_player_lives_changed)
	ship.died.connect(_on_player_died)
	_on_player_lives_changed(ship.lives)   # show the starting lives

func _on_player_lives_changed(lives):
	print("Lives: %d" % lives)

func _on_player_died():
	print("Game over")
	
