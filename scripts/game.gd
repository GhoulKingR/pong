extends Node2D

var gameover = false
enum Character { PLAYER, CPU }

func _process(_delta: float) -> void:
	if gameover:
		if Input.is_action_just_pressed("reset"):
			# then close the gameover screen and set gameover to false
			gameover = false;
			$Gamebar.reset()
			$Board/Player.reset()
			$Board/Ball.reset()
			$Board/CPU.reset()
			$Gameover.hide()

func _on_gamebar_timeup() -> void:
	# show gameover screen
	$Gameover.show()
	gameover = true
	
	var win = $Gameover/win
	var lose = $Gameover/lose
	
	var scores = $Gamebar.scores()
	if scores[Character.PLAYER] > scores[Character.CPU]:
		win.show()
		lose.hide()
	else:
		win.hide()
		lose.show()
		
	$Board/Ball.stop()
