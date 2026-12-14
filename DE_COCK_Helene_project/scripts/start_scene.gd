extends CanvasLayer

@onready var startButton:Button = $Button

# Called when the node enters the scene tree for the first time.
func _ready():
	startButton.pressed.connect(_on_start_pressed)
	startButton.grab_focus()

func _on_start_pressed():
	get_tree().paused = false
	queue_free()
