class_name SnakeHead extends Snake

var last_dir 
var tail : Snake
signal spawn_apple

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = 0.35
	last_dir = null
	tail = self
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
	if last_dir == "up" : self.rotation_degrees = 180
	elif last_dir == "down" : self.rotation_degrees = 0
	elif last_dir == "left" : self.rotation_degrees = 90
	elif last_dir == "right" : self.rotation_degrees = 270
	pass

func move(dir):
	if is_moving or !dir: return
	is_moving = true
	last_pos = global_position
	var target_pos = position + inputs[dir] * CELL_SIZE
	var tween = create_tween()
	tween.tween_property(self, "position", target_pos, speed)\
		.set_trans(Tween.TRANS_LINEAR)\
		.set_ease(Tween.EASE_IN_OUT)
	tween.finished.connect(func(): is_moving = false)
	pass

func grow():
	var body = snake_body.instantiate()
	body.parent_segment = tail
	tail = body
	body.last_pos = tail.position
	add_child(body)
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	print("ENTERED:", area.name, " TYPE:", area.get_class())
	if area is Apple:
		call_deferred("_eat_apple", area)
		
	pass # Replace with function body.

func _eat_apple(area:Apple):
	grow()
	spawn_apple.emit()
	area.kill()
