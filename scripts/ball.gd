extends CharacterBody2D

enum Character { PLAYER, CPU }
signal win(player: Character)
const SPEED = 400

var wait = false

func reset():
	# get vertices to send the ball off'
	var angle = randi_range(0, 180)
	angle = angle - 45 if angle < 90 else angle + 45
	
	velocity.x = SPEED * cos(angle * PI / 180)
	velocity.y = SPEED * sin(angle * PI / 180)
	
	wait = false
	position = Vector2(0, 0)

func stop():
	wait = true
	$Timer.stop()

func _ready() -> void:
	reset()
	$ContactTimer.start()

func _physics_process(delta: float) -> void:
	if not wait:
		var collision = move_and_collide(velocity * delta)
		
		if collision:
			match collision.get_collider().name:
				"cpu_lose":
					win.emit(Character.PLAYER)
					reset()
					wait = true
					$Timer.start()
					$ContactTimer.stop()
					$ContactTimer.start()
					
				"player_lose":
					win.emit(Character.CPU)
					reset()
					wait = true
					$Timer.start()
					$ContactTimer.stop()
					$ContactTimer.start()
				
				"Player", "CPU":
					$ContactTimer.stop()
					$ContactTimer.start()
					velocity = velocity.bounce(collision.get_normal())
					
				_:
					velocity = velocity.bounce(collision.get_normal())

func _on_timer_timeout() -> void:
	wait = false

func _on_contact_timer_timeout() -> void:
	reset()
	wait = true
	$Timer.start()
	$ContactTimer.start()
