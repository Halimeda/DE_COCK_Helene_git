extends CanvasLayer

@onready var lives_label = $LivesLabel
@onready var score_label = $ScoreLabel

func update_lives(lives: int):
	lives_label.text = "Lives: %d" % lives

func update_score(score: int):
	score_label.text = "Score: %d" % score
