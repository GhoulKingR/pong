extends Node

var timer = 120
var timerElement: Label
var scoreLabels: Array

enum Character { PLAYER, CPU }

signal timeup

func print_time():
	@warning_ignore("integer_division")
	timerElement.text = "%d:%02d" % [timer / 60, timer % 60]

func print_scores():
	for elem in scoreLabels:
		elem["label"].text = str(elem["score"])

func scores():
	return Vector2(
		scoreLabels[0]["score"],
		scoreLabels[1]["score"],
	)

func reset():
	timer = 120
	scoreLabels[0]["score"] = 0
	scoreLabels[1]["score"] = 0
	print_time()
	$ColorRect/Timer2.start()

func _ready() -> void:
	scoreLabels = [
		{
			"label": $"ScoreR",
			"score": 0,
		},
		{
			"label": $"ScoreL",
			"score": 0,
		},
	]
	
	timer = 120
	timerElement = $ColorRect/Timer
	print_time()

func _on_timer_2_timeout() -> void:
	timer -= 1
	print_time()
	
	if timer == 0:
		$ColorRect/Timer2.stop()
		timeup.emit()


func _on_ball_win(player: Character) -> void:
	scoreLabels[player]["score"] += 1
	print_scores()
