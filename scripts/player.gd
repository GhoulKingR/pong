extends CharacterBody2D

const SPEED = 300

func reset():
	position.y = 0

func _physics_process(delta: float) -> void:
	velocity.x = 0
	
	if Input.is_action_pressed("ui_up"):
		velocity.y = -SPEED
	elif Input.is_action_pressed("ui_down"):
		velocity.y = SPEED
	else:
		velocity.y = 0
	
	move_and_collide(velocity * delta)
