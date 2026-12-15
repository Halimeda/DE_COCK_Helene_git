class_name GameOverScreen

extends CanvasLayer

var score: int = 0 # set by main.gd before this scene starts

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/Score.text = "Score: %d" % score
	$VBoxContainer/Restart.pressed.connect(_on_restart_pressed)
	$VBoxContainer/Restart.grab_focus()

func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://game-scene.tscn")
