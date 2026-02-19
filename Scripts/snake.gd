class_name Snake extends Node2D
const CELL_SIZE = 40
const GRID_WIDTH = 28
const GRID_HEIGHT = 19

var inputs = {"right": Vector2.RIGHT,
			"left": Vector2.LEFT,
			"up": Vector2.UP,
			"down": Vector2.DOWN}
var is_moving := false
var last_dir 
@export var speed : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = 0.35
	last_dir = null
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("up") and last_dir != "down":
		last_dir = "up"
		move("up")
	elif Input.is_action_pressed("down") and last_dir != "up":
		last_dir = "down"
		move("down")
	elif Input.is_action_pressed("left") and last_dir != "right":
		last_dir = "left"
		move("left")
	elif Input.is_action_pressed("right") and last_dir != "left":
		last_dir = "right"
		move("right")
	move(last_dir)
	
	pass

func move(dir):
	if is_moving or !dir: return
	is_moving = true
	
	var target_pos = position + inputs[dir] * CELL_SIZE
	var tween = create_tween()
	tween.tween_property(self, "position", target_pos, speed)\
		.set_trans(Tween.TRANS_LINEAR)\
		.set_ease(Tween.EASE_IN_OUT)
	
	tween.finished.connect(func(): is_moving = false)
