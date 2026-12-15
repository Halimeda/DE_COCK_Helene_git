class_name StartScreen

extends CanvasLayer

@onready var startButton: Button = $Button
@onready var ship: PlayerShip = $"../ship"
@onready var gui: CanvasLayer = $"../Gui"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startButton.pressed.connect(_on_start_pressed)
	startButton.grab_focus()

func _on_start_pressed() -> void:
	get_tree().paused = false
	ship.visible = true
	gui.visible = true
	queue_free()
