extends CharacterBody2D

const SPEED = 2.5
var maxTop: float
var maxBottom: float

func reset():
	position.y = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	maxTop = -227.5 + 60
	maxBottom = 227.5 - 60

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var ballPos = $"../Ball".position
	var ballVec = $"../Ball".velocity
	if ballVec.x < 0:
		var newYPos = lerp(position.y, ballPos.y, SPEED * delta)
		position.y = clamp(newYPos, maxTop, maxBottom)
